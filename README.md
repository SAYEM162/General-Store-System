# 🛒 My General Store Billing System Using Bash Shell Scripting

![Bash](https://img.shields.io/badge/Language-Bash-green?logo=gnubash)
![Platform](https://img.shields.io/badge/Platform-UNIX%20%2F%20Linux-blue)
![Project](https://img.shields.io/badge/Project-UNIX%20Shell%20Scripting-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

## 📌 Project Overview

**My General Store Billing System** is a command-line application developed using UNIX Bash Shell Scripting. Customers can select grocery products, enter quantities, and receive an automatically calculated bill and shopping receipt in Bangladeshi Taka (BDT).

## 📑 Table of Contents

- [Abstract](#-abstract)
- [Introduction](#-introduction)
- [Objectives](#-objectives)
- [Features](#-features)
- [Technologies Used](#-technologies-used)
- [Available Products](#-available-products)
- [Methodology and Algorithm](#-methodology-and-algorithm)
- [Installation and Execution](#-installation-and-execution)
- [Source Code](#-source-code)
- [Sample Shopping Session](#-sample-shopping-session)
- [Project Screenshots](#-project-screenshots)
- [Conclusion](#-conclusion)
- [Future Improvements](#-future-improvements)

## 📖 Abstract

This project is a simple General Store Billing System developed using UNIX Bash Shell Scripting. It allows customers to select grocery items from a predefined list and enter the required quantities. The system calculates individual item prices and the total bill, then generates a receipt showing the purchased items and total amount payable.

## 📚 Introduction

The system displays 10 daily grocery products with their unit prices. Customers select products by entering the corresponding item number and specify the required quantity. The program calculates each item's price and adds it to the running total. Customers can continue shopping until they select the Finish and Pay option.

This project demonstrates variables, loops, conditional statements, user input, and arithmetic operations in Bash.

## 🎯 Objectives

1. Understand the fundamentals of UNIX Bash Shell Scripting.
2. Use variables and arithmetic operations.
3. Apply conditional statements for product selection.
4. Use loops for repeated shopping operations.
5. Calculate item prices and the total bill.
6. Generate a shopping receipt.

## ✨ Features

- Displays 10 predefined grocery products and prices.
- Accepts product selection and quantity from the customer.
- Calculates individual item prices.
- Maintains a running bill total.
- Allows multiple product selections.
- Displays an invalid-choice message.
- Generates a final shopping receipt.

## 🛠 Technologies Used

| Technology | Purpose |
|---|---|
| UNIX / Linux / macOS | Operating environment |
| Bash Shell | Programming language |
| VS Code | Source code editor |
| Terminal | Program execution |
| Git and GitHub | Version control and project hosting |

## 🛍 Available Products

| No. | Product Name | Unit | Price (BDT) |
|---:|---|---|---:|
| 1 | Rice | 1 kg | 70 |
| 2 | Soyabean Oil | 1 litre | 180 |
| 3 | Sugar | 1 kg | 130 |
| 4 | Salt | 1 kg | 45 |
| 5 | Masoor Dal | 1 kg | 120 |
| 6 | Flour (Atta) | 1 kg | 60 |
| 7 | Tea Leaf | 500 g pack | 250 |
| 8 | Milk Powder | 500 g pack | 450 |
| 9 | Bath Soap | 1 piece | 45 |
| 10 | Biscuits | 1 pack | 30 |

Enter `0` to finish shopping and display the final bill.

## ⚙ Methodology and Algorithm

1. Initialize `total = 0`, `receipt = ""`, and `choice = 1`.
2. Display the welcome message and grocery item list.
3. Read the customer's item choice.
4. Use `if-elif-else` statements to identify the selected product.
5. Read the required quantity.
6. Multiply the quantity by the unit price.
7. Add the item price to the running total.
8. Store the item details in the receipt.
9. Repeat until the customer enters `0`.
10. Display the final receipt and total bill.

## ▶ Installation and Execution

### 1. Clone the repository

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
```

### 2. Open the project directory

```bash
cd YOUR-REPOSITORY
```

### 3. Run the Bash script

Save the program as `general_store.sh`, then run:

```bash
bash general_store.sh
```

Alternatively:

```bash
chmod +x general_store.sh
./general_store.sh
```

## 💻 Source Code

Create a file named `general_store.sh` and add the following code:

```bash
#!/bin/bash

echo ">>>>>>>>>>> Welcome to My General Store <<<<<<<<<<<"
echo " "
total=0
receipt=""
choice=1

while ((choice != 0))
do
    echo "Item List:"
    echo "-------- Item Name --------- Unit -------- Price ----------"
    echo "1)           Rice             1 kg         70 Taka "
    echo "2)        Soyabean Oil        1 litre     180 Taka "
    echo "3)           Sugar            1 kg        130 Taka "
    echo "4)           Salt             1 kg         45 Taka "
    echo "5)        Masoor Dal          1 kg        120 Taka "
    echo "6)       Flour (Atta)         1 kg         60 Taka "
    echo "7)         Tea Leaf           500 g pack  250 Taka "
    echo "8)        Milk Powder         500 g pack  450 Taka "
    echo "9)        Bath Soap           1 piece      45 Taka "
    echo "10)        Biscuits           1 pack       30 Taka "
    echo "0)     Finish and Pay Bill"
    echo " "

    echo "Which Item Do You want? (1-10, or 0 to finish)"
    echo " "
    read choice
    name=""

    if ((choice == 0))
    then
        echo " "

    elif ((choice == 1))
    then
        echo "How many kg of Rice do you want?"
        read q
        price=$(expr "$q" \* 70)
        name="Rice x $q kg"

    elif ((choice == 2))
    then
        echo "How many litres of Soyabean Oil do you want?"
        read q
        price=$(expr "$q" \* 180)
        name="Soyabean Oil x $q litre"

    elif ((choice == 3))
    then
        echo "How many kg of Sugar do you want?"
        read q
        price=$(expr "$q" \* 130)
        name="Sugar x $q kg"

    elif ((choice == 4))
    then
        echo "How many kg of Salt do you want?"
        read q
        price=$(expr "$q" \* 45)
        name="Salt x $q kg"

    elif ((choice == 5))
    then
        echo "How many kg of Masoor Dal do you want?"
        read q
        price=$(expr "$q" \* 120)
        name="Masoor Dal x $q kg"

    elif ((choice == 6))
    then
        echo "How many kg of Flour (Atta) do you want?"
        read q
        price=$(expr "$q" \* 60)
        name="Flour (Atta) x $q kg"

    elif ((choice == 7))
    then
        echo "How many packs of Tea Leaf (500 g) do you want?"
        read q
        price=$(expr "$q" \* 250)
        name="Tea Leaf x $q pack"

    elif ((choice == 8))
    then
        echo "How many packs of Milk Powder (500 g) do you want?"
        read q
        price=$(expr "$q" \* 450)
        name="Milk Powder x $q pack"

    elif ((choice == 9))
    then
        echo "How many pieces of Bath Soap do you want?"
        read q
        price=$(expr "$q" \* 45)
        name="Bath Soap x $q piece"

    elif ((choice == 10))
    then
        echo "How many packs of Biscuits do you want?"
        read q
        price=$(expr "$q" \* 30)
        name="Biscuits x $q pack"

    else
        echo "Invalid choice! Please choose 0 to 10."
    fi

    if [ -n "$name" ]
    then
        total=$(expr "$total" + "$price")
        receipt="$receipt\n$name ........ $price Taka"
        echo " "
        echo "Added to cart: $name = $price Taka"
        echo "Your bill so far: $total Taka"
        echo " "
    fi
done

echo "Thanks for Your Order"
echo " "
echo "-------------- Your Items --------------"
echo -e "$receipt"
echo "----------------------------------------"
echo "Your total bill is: $total Taka"
echo "Please pay the bill and collect your items from the counter"
echo "Thanks for Visiting My General Store"
echo "Good Bye"
```

## 🧾 Sample Shopping Session

Example: the customer purchases 2 kg of Rice and 1 kg of Sugar.

```text
Rice x 2 kg ........ 140 Taka
Sugar x 1 kg ........ 130 Taka
----------------------------------------
Your total bill is: 270 Taka
```

## 📸 Project Screenshots

The following screenshots are from the Bash source code in the VS Code editor. They show the product list, selection prompts, item calculations, bill update logic, and receipt-generation code.

### 1. Source Code — Main Program and Menu

![Source code: main program and menu]![image alt](https://github.com/SAYEM162/General-Store-System/blob/main/source-code-1.png?raw=true)

### 2. Source Code — Product Selection and Price Calculation (Items 1–5)

![Source code: items 1 to 5]![image alt](https://github.com/SAYEM162/General-Store-System/blob/main/source-code-2.png?raw=true)
### 3. Source Code — Product Selection and Price Calculation (Items 6–10)

![Source code: items 6 to 10] ![image alt](https://github.com/SAYEM162/General-Store-System/blob/main/source-code-3.png?raw=true)

### 4. Updated Bill and Final Receipt — Source Code

![Source code: updated bill and final receipt logic]![image alt]([screenshots/source-code-4.png](https://github.com/SAYEM162/General-Store-System/blob/main/source-code-4.png?raw=true)

### 5. Grocery Item List — Source Code

![Source code: grocery item list]![image alt](https://github.com/SAYEM162/General-Store-System/blob/main/grocery-item-list-code.png?raw=true)

> **Screenshot note:** These uploaded images show the program code, including the menu and receipt logic. Add separate terminal screenshots of an actual run if your report requires proof of the displayed grocery list, quantity input, updated bill, and final receipt.

## 🎓 Learning Outcomes

Through this project, I gained practical knowledge of:

- Bash shell scripting fundamentals.
- Variables and data initialization.
- `echo` and `read` commands.
- `if-elif-else` conditional statements.
- `while` loops.
- Arithmetic calculations using `expr`.
- String handling and receipt generation.
- Command-line program development.

## ✅ Conclusion

This project successfully demonstrates a basic General Store Billing System using UNIX Bash Shell Scripting. It calculates product prices, maintains a running total, and generates a shopping receipt automatically. The project improved my understanding of variables, loops, conditional statements, user input, and arithmetic operations in UNIX.

## 🚀 Future Improvements

- Customer information management.
- Product stock and inventory management.
- Discount and promotional facilities.
- Saving receipts in separate files.
- Product addition, deletion, and price updates.
- Improved input validation and error handling.
- Daily and monthly sales reports.

## 👨‍💻 Project Information

- **Project Title:** My General Store Billing System Using Bash Shell Scripting
- **Project Type:** UNIX Code Implementation
- **Programming Language:** Bash Shell Scripting
- **Currency:** Bangladeshi Taka (BDT)

---

⭐ If you find this project useful, feel free to star this repository!

**Thank you for visiting my project!**
