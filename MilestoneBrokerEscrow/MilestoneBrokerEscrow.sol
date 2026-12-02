// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MilestoneBrokerEscrow {
    address public buyer;
    address payable public seller;
    address payable public broker;

    string public dealReference;
    uint256 public totalAmount;
    uint256 public releasedAmount;

    bool public milestone1Paid; // DP 30%
    bool public milestone2Paid; // Pelunasan 70%
    bool public isCancelled;

    uint256 public constant BROKER_FEE_PERCENT = 5; // Komisi maklar 5%

    bool private locked;
    modifier noReentrant() {
        require(!locked, "Sedang memproses transaksi");
        locked = true;
        _;
        locked = false;
    }

    event DealFunded(address indexed buyer, string dealReference, uint256 totalAmount);
    event MilestoneReleased(uint8 milestoneNumber, uint256 sellerPayout, uint256 brokerFee);
    event DealRefunded(address indexed buyer, uint256 refundedAmount);

    constructor(address payable _seller, string memory _dealReference) {
        require(_seller != address(0), "Alamat penjual tidak valid");
        broker = payable(msg.sender);
        seller = _seller;
        dealReference = _dealReference;
    }

    function fundDeal() external payable {
        require(totalAmount == 0, "Dana sudah terkunci sebelumnya");
        require(!isCancelled, "Transaksi sudah dibatalkan");
        require(msg.value > 0, "Nominal harus lebih dari 0");

        buyer = msg.sender;
        totalAmount = msg.value;

        emit DealFunded(msg.sender, dealReference, msg.value);
    }

    function releaseMilestone1() external noReentrant {
        require(totalAmount > 0 && !isCancelled, "Status deal tidak aktif");
        require(!milestone1Paid, "Milestone 1 (DP) sudah dicairkan");
        require(msg.sender == buyer || msg.sender == broker, "Hanya pembeli/maklar yang berhak");

        milestone1Paid = true;

        uint256 m1Total = (totalAmount * 30) / 100;
        uint256 brokerFee = (m1Total * BROKER_FEE_PERCENT) / 100;
        uint256 sellerPayout = m1Total - brokerFee;

        releasedAmount += m1Total;

        (bool okBroker, ) = broker.call{value: brokerFee}("");
        require(okBroker, "Gagal kirim komisi maklar");

        (bool okSeller, ) = seller.call{value: sellerPayout}("");
        require(okSeller, "Gagal kirim dana penjual");

        emit MilestoneReleased(1, sellerPayout, brokerFee);
    }

    function releaseMilestone2() external noReentrant {
        require(totalAmount > 0 && !isCancelled, "Status deal tidak aktif");
        require(milestone1Paid, "Cairkan Milestone 1 (DP) terlebih dahulu");
        require(!milestone2Paid, "Milestone 2 (Pelunasan) sudah dicairkan");
        require(msg.sender == buyer || msg.sender == broker, "Hanya pembeli/maklar yang berhak");

        milestone2Paid = true;

        uint256 m2Total = totalAmount - releasedAmount;
        uint256 brokerFee = (m2Total * BROKER_FEE_PERCENT) / 100;
        uint256 sellerPayout = m2Total - brokerFee;

        releasedAmount += m2Total;

        (bool okBroker, ) = broker.call{value: brokerFee}("");
        require(okBroker, "Gagal kirim komisi maklar");

        (bool okSeller, ) = seller.call{value: sellerPayout}("");
        require(okSeller, "Gagal kirim dana penjual");

        emit MilestoneReleased(2, sellerPayout, brokerFee);
    }

    function refundRemaining() external noReentrant {
        require(totalAmount > 0 && !isCancelled, "Tidak ada dana aktif");
        require(!milestone2Paid, "Semua dana sudah dicairkan");
        require(msg.sender == buyer || msg.sender == broker, "Hanya pembeli/maklar yang berhak");

        isCancelled = true;
        uint256 remaining = totalAmount - releasedAmount;
        require(remaining > 0, "Sisa dana 0");

        (bool okRefund, ) = payable(buyer).call{value: remaining}("");
        require(okRefund, "Gagal mengembalikan dana");

        emit DealRefunded(buyer, remaining);
    }
}
