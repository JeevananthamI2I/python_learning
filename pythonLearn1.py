###########List In build methods
my_list=[1,2,3,4,5,"Hi",[6,7]]
######## 0,1,2,3,4,5   ,6
print("my List:::::",my_list[0])
print("my List:::::",my_list[-3])

print("my List:::::",my_list[2:4])


#.append(x) → adds to the end
list2=[6,7,8,9,10]
my_list.append(list2)
print(my_list)


#.extend([x, y]) → adds multiple elements
list3= [1,2,3,4,5,6]
my_list.extend(list3)
print(my_list)

#.insert(i, x) → inserts at a specific index
my_list.insert(2,"jeeva")
print(my_list)

#.remove(x) → deletes first matching value
my_list.remove(1)
print(my_list)

#.pop(i) → removes and returns the item at index
demo = my_list.pop(4)
print(demo)
print(my_list)

#.sort() → sorts in-place
list4=["Orange","Apple","Gova"]
list4.sort()
print(list4)
#.reverse() → flips the list
list4.reverse()
print(list4)

#.copy
list12=[1,2,4,5,6,7,8]
list11=list12.copy()
print(list11)



###############Tuble
#immutable 
tuble1=(12,13,14)
tuble2=(12)
print(tuble1[0])
print(type(tuble1))
print(type(tuble2))
tuble3=(1,2,3,[4,5])
tuble3[3][0]= "hi"
print(tuble3)

a, *b= (1, 2,3,4,5,6,7)
print("a:::",a)
print("b:::",b)


#range 
#range(1,10,2)

#enumerate
list111=[1,2,3,4]
for i,val in enumerate(list111):
    print(i,val)

#set
list5=[1,2,3,4,1,2,3,4]
demo = list(set(list5))
print(demo)
my_set = {1, 2, 3, 2, 1,5,6,7,5}  # result: {1, 2, 3}
print(my_set)

#dictionary

student= {
"A101": {"name": "Aryan", "grade": "A"},
"A102": {"name": "Kavi", "grade": "B"},}

print(student.get("A102","Keys are invalid"))
print(student.get("A102")["name"])
print(student.keys())
print(student.values())
print(student.pop("A101"))
for key, value in student.items():
    print(key,value["name"])

user_profile = {
    "username": "ak_dancer24",
    "email": "ak@example.com"
}

update_data = {

    "email": "ak_new@example.com",
    "verified": True,
    "followers": 1200
}

user_profile.update(update_data)
print(user_profile)




def gen():
    for i in range(5):
        yield i
       
for i in gen():
	print(i)
for i in gen():
	print(i)






