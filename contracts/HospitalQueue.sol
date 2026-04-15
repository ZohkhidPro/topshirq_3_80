// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title HospitalQueue
 * @dev Shifoxonada navbat olish va to'lovlarni boshqarish smart-kontrakti.
 */
contract HospitalQueue {
    address public owner;
    address public treasury;
    uint256 public minConsultationFee = 0.01 ether;
    uint256 public emergencyFee = 0.05 ether;

    mapping(address => uint256) public userBalances;
    mapping(address => bool) public hasAppointment;

    event PaymentReceived(address indexed user, uint256 amount, string appointmentType);
    event FundsWithdrawn(address indexed owner, uint256 amount);
    event EmergencyRedirected(address indexed user, uint256 amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Faqat kontrakt egasi buni qila oladi");
        _;
    }

    constructor(address _treasury) {
        owner = msg.sender;
        treasury = _treasury;
    }

    /**
     * @dev Navbat olish uchun to'lov qilish.
     * @param isEmergency Shoshilinch holatmi yoki yo'q.
     */
    function bookAppointment(bool isEmergency) public payable {
        // Shart: To'lov miqdorini tekshirish
        uint256 requiredAmount = isEmergency ? emergencyFee : minConsultationFee;
        require(msg.value >= requiredAmount, "Mablag' yetarli emas");

        // Foydalanuvchi balansini mapping orqali saqlash
        userBalances[msg.sender] += msg.value;
        hasAppointment[msg.sender] = true;

        if (isEmergency) {
            // If/Else: Shoshilinch holatda mablag'ni darhol boshqa adresga (g'aznaga) o'tkazish
            (bool success, ) = payable(treasury).call{value: msg.value}("");
            require(success, "G'aznaga o'tkazishda xatolik");
            emit EmergencyRedirected(msg.sender, msg.value);
        } else {
            // Oddiy holatda tranzaksiya holatini qayd etish
            emit PaymentReceived(msg.sender, msg.value, "Regular");
        }
    }

    /**
     * @dev Faqat kontrakt egasi pul yechib olishi mumkin bo'lgan funksiya.
     */
    function withdrawAll() public onlyOwner {
        uint256 amount = address(this).balance;
        require(amount > 0, "Kontraktda mablag' yo'q");
        
        (bool success, ) = payable(owner).call{value: amount}("");
        require(success, "Pul yechishda xatolik");
        
        emit FundsWithdrawn(owner, amount);
    }

    /**
     * @dev G'azna adresini o'zgartirish (Faqat owner).
     */
    function updateTreasury(address _newTreasury) public onlyOwner {
        treasury = _newTreasury;
    }

    /**
     * @dev Kontrakt balansini ko'rish.
     */
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
