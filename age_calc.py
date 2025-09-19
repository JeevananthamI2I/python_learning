# #conditional flow control


# age =[21,12,15,18,30,35]

# for i in age:
#     if i > 18:
#         print(f"your is valid age ::{i}")
#     elif i==18:
#         print(f"your age is equal::{i}")
#     else:
#         print(f"Invalid age::{i}")


# #Get user input for variables Meghna, if Meghna==Died
# #print "Surya meets priya"     else"surya weds meghna"

# sample = int(input("Choose Optionn 1.Died\n 2.Alive::"))
# if sample==1:
#     print("Surya meets Priya")
# elif sample==2:
#     print("Surya weds Magna")
# else:
#     print("Priya and Magna friends")

# while True:
#      input1 = int(input("choose option 1.Mark status/n 2.exit"))
#      if input1==1:
#          mark=int(input("Enter your mark:::"))
#          if mark>35:
#              print(f"Your pass::{mark}")
#          elif mark==35:
#              print(f"your average pass ::{mark}")
#          elif mark<35:
#              print(f"Fail ::{mark}")
#          else:
#              print("mark is negative")
#      elif input1==2:
#           print("Thank you Visit")
#           break
    


#count = 1

#while count <= 5:
#    print(f"Dancer {count} entered the studio 💃")
#    count =count+ 1

#for i in range(0,10,2):
#    print(i)

person = {"name": "Arya", "age": 24}

for key,value in person.items():
    print(key, "->", value)


for i in range(5):
    if i == 3:
        break
    print(i)
else:
    print("Loop finished")  # Won't run because of break





