# Shifoxona Navbat Tizimi (Task 3)

Ushbu loyiha shifoxonada navbat olish va to'lovlarni boshqarish uchun mo'ljallangan smart-kontraktdir.

## Bajarilgan vazifalar:
1.  **Payable funksiya**: `bookAppointment` funksiyasi orqali to'lovlar qabul qilinadi.
2.  **Minimal to'lov**: `require` yordamida minimal to'lov miqdori (Regular: 0.01 ETH, Emergency: 0.05 ETH) tekshiriladi.
3.  **Mapping**: Foydalanuvchilarning to'lov balanslari mapping orqali saqlanadi.
4.  **If/Else mantiqi**: Shoshilinch (Emergency) va oddiy holatlar uchun alohida tranzaksiya mantiqi yozilgan.
5.  **Mablag'larni o'tkazish**: Shoshilinch holatda to'lov darhol shifoxona g'aznasiga yo'naltiriladi.
6.  **Withdrawal**: Faqat kontrakt egasi (owner) uchun `withdrawAll` funksiyasi yaratildi.
7.  **Events**: To'lov va yechib olish jarayonlari uchun `emit` orqali eventlar chiqariladi.

## Kontrakt Funksiyalari:
- `bookAppointment(bool isEmergency)`: Navbat olish.
- `withdrawAll()`: Pullarni yechib olish (faqat owner).
- `getContractBalance()`: Kontakt balansini tekshirish.

## Texnologiyalar:
- Solidity ^0.8.19
- Hardhat
- JavaScript
