# 🛒 My General Store Management System Using Bash Shell Scripting

![Bash](https://img.shields.io/badge/Language-Bash-green?logo=gnubash)
![Platform](https://img.shields.io/badge/Platform-UNIX%20%2F%20Linux-blue)
![Project](https://img.shields.io/badge/Project-UNIX%20Shell%20Scripting-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

## 📌 Project Overview

**My General Store System** is a simple command-line application developed using UNIX Bash Shell Scripting.

The main purpose of this project is to make shopping calculations easier and faster. It allows customers to select grocery products from a predefined list, enter the required quantities, and automatically calculate individual item prices and the total bill.

Finally, the system generates a shopping receipt containing all purchased items and the total amount payable in Bangladeshi Taka (BDT).

## 📑 Table of Contents

- [Abstract](#-abstract)
- [Introduction](#-introduction)
- [Objectives](#-objectives)
- [Features](#-features)
- [Technologies Used](#-technologies-used)
- [Available Products](#-available-products)
- [Methodology](#-methodology)
- [Algorithm](#-algorithm)
- [Installation and Execution](#-installation-and-execution)
- [Source Code](#-source-code)
- [Sample Output](#-sample-output)
- [Screenshots](#-screenshots)
- [Conclusion](#-conclusion)
- [Future Improvements](#-future-improvements)

## 📖 Abstract

This project is a basic General Store System developed using UNIX Bash Shell Scripting. It allows customers to select different grocery items from a predefined list and enter the required quantities.

The system automatically calculates individual item prices and the total bill. Finally, it generates a simple receipt showing all purchased items and the total amount payable in Taka.

## 📚 Introduction

The General Store System is a command-line application designed to simplify basic shopping calculations.

The system displays a list of 10 daily grocery products with their unit prices. Customers can select products by entering the corresponding item number and specify the required quantity.

The program calculates the price of each selected item and adds it to the total bill. Customers can continue selecting products until they choose the Finish and Pay option.

This project demonstrates the practical use of UNIX commands, variables, loops, conditional statements, user input, and arithmetic operations.

## 🎯 Objectives

1. To understand the fundamentals of UNIX Bash Shell Scripting.
2. To implement variables and arithmetic operations.
3. To use conditional statements for product selection.
4. To apply loops for repeated shopping operations.
5. To calculate individual product prices and the total bill.
6. To generate a shopping receipt automatically.

## ✨ Features

- Displays 10 predefined grocery products.
- Allows customers to select products using item numbers.
- Accepts product quantities from users.
- Calculates individual item prices automatically.
- Maintains a running total of purchased items.
- Supports multiple product selections.
- Handles invalid product selections.
- Generates a final shopping receipt.
- Displays the total payable amount in Taka.

## 🛠 Technologies Used

| Technology | Purpose |
|---|---|
| UNIX / Linux | Operating environment |
| Bash Shell | Programming language |
| VS Code | Source code editor |
| Terminal | Program execution |
| Git & GitHub | Version control and project hosting |

## 🛍 Available Products

The system contains the following 10 grocery products:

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

**Special Option:** Enter `0` to finish shopping and generate the final bill.

## ⚙ Methodology

### 1. Problem-Solving Steps

1. Start the Bash script and initialize the total bill to zero.
2. Display the General Store welcome message.
3. Display the available grocery items with their unit prices.
4. Ask the customer to select an item using its item number.
5. Ask for the required quantity.
6. Calculate the item price by multiplying quantity by unit price.
7. Add the calculated price to the total bill.
8. Store the selected item name, quantity, and price in the receipt.
9. Repeat the process until the customer selects option `0`.
10. Display the final receipt and total bill.

### 2. Algorithm

1. Start.
2. Initialize `total = 0`, `receipt = ""`, and `choice = 1`.
3. Display the welcome message.
4. Repeat while `choice != 0`:
   - Display the item list.
   - Read the customer's choice.
   - Check the selected item using conditional statements.
   - Read the quantity.
   - Calculate the item price.
   - Add the price to the total bill.
   - Store the item details in the receipt.
5. If the customer enters `0`, terminate the shopping loop.
6. Display the purchased items.
7. Display the final total bill.
8. Display the thank-you message.
9. End.

## 💻 Installation and Execution

### Prerequisites

- A UNIX/Linux-based operating system or macOS.
- Bash Shell.
- VS Code or any text editor (optional).

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
```

### Step 2: Open the Project Directory

```bash
cd YOUR-REPOSITORY
```

### Step 3: Run the Bash Script

Save the source code as `general_store.sh` and execute:

```bash
bash general_store.sh
```

Alternatively, give execution permission:

```bash
chmod +x general_store.sh
./general_store.sh
```

## 📝 Source Code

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
        price=$(expr $q \* 70)
        name="Rice x $q kg"

    elif ((choice == 2))
    then
        echo "How many litres of Soyabean Oil do you want?"
        read q
        price=$(expr $q \* 180)
        name="Soyabean Oil x $q litre"

    elif ((choice == 3))
    then
        echo "How many kg of Sugar do you want?"
        read q
        price=$(expr $q \* 130)
        name="Sugar x $q kg"

    elif ((choice == 4))
    then
        echo "How many kg of Salt do you want?"
        read q
        price=$(expr $q \* 45)
        name="Salt x $q kg"

    elif ((choice == 5))
    then
        echo "How many kg of Masoor Dal do you want?"
        read q
        price=$(expr $q \* 120)
        name="Masoor Dal x $q kg"

    elif ((choice == 6))
    then
        echo "How many kg of Flour (Atta) do you want?"
        read q
        price=$(expr $q \* 60)
        name="Flour (Atta) x $q kg"

    elif ((choice == 7))
    then
        echo "How many packs of Tea Leaf (500 g) do you want?"
        read q
        price=$(expr $q \* 250)
        name="Tea Leaf x $q pack"

    elif ((choice == 8))
    then
        echo "How many packs of Milk Powder (500 g) do you want?"
        read q
        price=$(expr $q \* 450)
        name="Milk Powder x $q pack"

    elif ((choice == 9))
    then
        echo "How many pieces of Bath Soap do you want?"
        read q
        price=$(expr $q \* 45)
        name="Bath Soap x $q piece"

    elif ((choice == 10))
    then
        echo "How many packs of Biscuits do you want?"
        read q
        price=$(expr $q \* 30)
        name="Biscuits x $q pack"

    else
        echo "Invalid choice! Please choose 0 to 10."
    fi

    if [ -n "$name" ]
    then
        total=$(expr $total + $price)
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

## 🖥 Sample Output

The following example demonstrates a shopping session where the customer purchases 2 kg of Rice and 1 kg of Sugar.

```text
>>>>>>>>>>> Welcome to My General Store <<<<<<<<<<<

Item List:
-------- Item Name --------- Unit -------- Price ----------
1)           Rice             1 kg         70 Taka
2)        Soyabean Oil        1 litre     180 Taka
3)           Sugar            1 kg        130 Taka
4)           Salt             1 kg         45 Taka
5)        Masoor Dal          1 kg        120 Taka
6)       Flour (Atta)         1 kg         60 Taka
7)         Tea Leaf           500 g pack  250 Taka
8)        Milk Powder         500 g pack  450 Taka
9)        Bath Soap           1 piece      45 Taka
10)        Biscuits           1 pack       30 Taka
0)     Finish and Pay Bill

Which Item Do You want? (1-10, or 0 to finish)

1

How many kg of Rice do you want?
2

Added to cart: Rice x 2 kg = 140 Taka
Your bill so far: 140 Taka

Which Item Do You want? (1-10, or 0 to finish)

3

How many kg of Sugar do you want?
1

Added to cart: Sugar x 1 kg = 130 Taka
Your bill so far: 270 Taka

Which Item Do You want? (1-10, or 0 to finish)

0

Thanks for Your Order

-------------- Your Items --------------
Rice x 2 kg ........ 140 Taka
Sugar x 1 kg ........ 130 Taka
----------------------------------------
Your total bill is: 270 Taka

Please pay the bill and collect your items from the counter
Thanks for Visiting My General Store
Good Bye
```

## 📸 Screenshots

Add your actual project screenshots in the following section.

### 1. Source Code

![Source Code](screenshots/source-code.png)

### 2. Grocery Item List

![Grocery Item List](screenshots/item-list.png)

### 3. Item Selection and Quantity Input

![Item Selection](screenshots/item-selection.png)

### 4. Updated Bill

![Updated Bill](screenshots/updated-bill.png)

### 5. Final Shopping Receipt

![Final Receipt](screenshots/final-receipt.png)

> **Note:** Replace these screenshot paths with your actual uploaded image files. Create a folder named `screenshots` in your repository.

## 🎓 Learning Outcomes

Through this project, I gained practical knowledge of:

- Bash Shell Scripting fundamentals.
- Variables and data initialization.
- `echo` and `read` commands.
- `if-elif-else` conditional statements.
- `while` loops.
- Arithmetic calculations using `expr`.
- String handling and receipt generation.
- Command-line program development.

## ✅ Conclusion

In conclusion, this project successfully demonstrates the implementation of a basic General Store Management System using UNIX Bash Shell Scripting.

It helps calculate product prices, maintain a running total, and generate a shopping receipt automatically.

This project improved my understanding of variables, loops, conditional statements, user input, and arithmetic operations in UNIX.

## 🚀 Future Improvements

The system can be enhanced with the following features:

1. Customer information management.
2. Product stock and inventory management.
3. Discount and promotional facilities.
4. Saving receipts in separate files.
5. Product addition, deletion, and price updates.
6. Better input validation and error handling.
7. Daily and monthly sales reports.

## 👨‍💻 Author

**Project:** My General Store System Using Bash Shell Scripting

**Project Type:** UNIX Code Implementation

**Language:** Bash Shell Scripting

**Currency:** Bangladeshi Taka (BDT)

---

⭐ If you find this project useful, feel free to star this repository!

**Thank you for visiting my project!**
