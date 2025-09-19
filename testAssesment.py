students = {
    "S001": {
        "name": "Alice",
        "marks": {
            "Math": 88,
            "Science": 92,
            "English": 85
        }
    },
    "S002": {
        "name": "Bob",
        "marks": {
            "Math": 75,
            "Science": 78,
            "English": 80
        }
    },
    "S003": {
        "name": "Charlie",
        "marks": {
            "Math": 95,
            "Science": 34,
            "English": 90
        }
    },
    "S004": {
        "name": "Diana",
        "marks": {
            "Math": 95,
            "Science": 34,
            "English": 90
        }
    }
}



average_marks={student_detail["name"]:(sum(student_detail["marks"].values()) / len(student_detail["marks"])) for student_detail in students.values()}
ranked_students=sorted(average_marks.items(),key=lambda x:x[1], reverse=True)

student_ranking={}
rank = 1
previous_average = None

for index, (student_name, average) in enumerate(ranked_students):
    student_ranking[student_name] = rank
    previous_average = average
    if index < len(ranked_students) - 1 and ranked_students[index][1] != ranked_students[index + 1][1]:
        rank = index + 2
        

  # if average != previous_average:
    #     student_ranking[student_name] = rank
    # else:
    #     student_ranking[student_name] = rank
    # previous_average = average
    # if index < len(ranked_students) - 1 and ranked_students[index][1] != ranked_students[index + 1][1]:
    #     rank = index + 2
print(student_ranking)
# rank=list(lambda x: if )
# print(rank)
# f1=[]
# for student_detail in students.values():
#     # print(list(filter(lambda x: x > 35, list(student_detail["marks"].values()))))
    
#     for item in list(student_detail["marks"].values()):
#         print(item)
#         if item>=35:
#             print(list(student_detail["marks"].values()))
#     # sum(student_detail["marks"].values()) / len(student_detail["marks"])
    # f1.append(list(filter(lambda x: x > 35, list(student_detail["marks"].values()))))
# print(f1)
# for item in f1:
#     if len(student_detail["marks"]) == len(item):
#         print(item)
    # l1=[i for i in student_detail["marks"].values() ]
    # print(list (i for i in student_detail["marks"].values()) )
    # for i,v in enumerate(l1):
    #     if l1[i]>=35:
    #         print(l1)

    
    
    
    
    # print(f'{student_id}and {student_detail}')
    # print(student_detail["name"])
    # print(sum(student_detail["marks"].values()))
    # for subject,marks in student_detail["marks"].items():
    #     print("marks",marks)
        # print(f"sum{sum(marks)}")
    # print(value.values())

    # print(sum(value.values())/len(value))













# marks: {
#             "Math": 82,
#             "Science": 88,
#             "English": 79
#         }

# stu_rank={"stu_id":"///","stu_name":"//////","Rank":123}

# all(mark for mark in marks.values() if mark>=35)
# avg=sum(marks)/len(marks)
# stu_rank={"student_name":0,"Rank":0,"avg":avg}
# for student_id,student_detail in students.items():
#     print(student_detail[1])
#     for name, marks in student_detail[1].items():
#         print(marks)
#         if all(marks):
#             print(sum(marks)/len(marks))
# students_rank = {
#     name: {name}
    
#     for student_id,student_detail in students.items() for name, marks in student_detail.items() 
# }
# for stu_id in students:
#     # print(students[stu_id])
#     # print(students[stu_id]["marks"])
#     if all(mark>=35 for mark in students[stu_id]["marks"].values()):
#         print(sum(students[stu_id]["marks"].values())/len(students[stu_id]["marks"]))
        
        
# print("avg",avg)     
    # for stu_marks,values in students[stu_id]["marks"].items():
    