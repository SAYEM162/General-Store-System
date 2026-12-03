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
        price=$((q * 70))
        name="Rice x $q kg"

    elif ((choice == 2))
    then
        echo "How many litres of Soyabean Oil do you want?"
        read q
        price=$((q * 180))
        name="Soyabean Oil x $q litre"

    elif ((choice == 3))
    then
        echo "How many kg of Sugar do you want?"
        read q
        price=$((q * 130))
        name="Sugar x $q kg"

    elif ((choice == 4))
    then
        echo "How many kg of Salt do you want?"
        read q
        price=$((q * 45))
        name="Salt x $q kg"

    elif ((choice == 5))
    then
        echo "How many kg of Masoor Dal do you want?"
        read q
        price=$((q * 120))
        name="Masoor Dal x $q kg"

    elif ((choice == 6))
    then
        echo "How many kg of Flour (Atta) do you want?"
        read q
        price=$((q * 60))
        name="Flour (Atta) x $q kg"

    elif ((choice == 7))
    then
        echo "How many packs of Tea Leaf (500 g) do you want?"
        read q
        price=$((q * 250))
        name="Tea Leaf x $q pack"

    elif ((choice == 8))
    then
        echo "How many packs of Milk Powder (500 g) do you want?"
        read q
        price=$((q * 450))
        name="Milk Powder x $q pack"

    elif ((choice == 9))
    then
        echo "How many pieces of Bath Soap do you want?"
        read q
        price=$((q * 45))
        name="Bath Soap x $q piece"

    elif ((choice == 10))
    then
        echo "How many packs of Biscuits do you want?"
        read q
        price=$((q * 30))
        name="Biscuits x $q pack"

    else
        echo "Invalid choice! Please choose 0 to 10."
    fi

    if [ -n "$name" ]
    then
        total=$((total + price))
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
