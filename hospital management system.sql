CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    gender VARCHAR(10),
    city VARCHAR(50),
    age INT
);

INSERT INTO patients VALUES
(1,'Ali Raza','Male','Lahore',32),
(2,'Sara Khan','Female','Karachi',28),
(3,'Ahmed Malik','Male','Islamabad',45),
(4,'Ayesha Noor','Female','Lahore',35),
(5,'Bilal Hussain','Male','Karachi',50),
(6,'Hina Iqbal','Female','Lahore',26),
(7,'Usman Tariq','Male','Islamabad',41),
(8,'Noor Fatima','Female','Karachi',30),
(9,'Zain Abbas','Male','Lahore',38),
(10,'Maham Ali','Female','Islamabad',29),
(11,'Faisal Ahmed','Male','Karachi',47),
(12,'Rabia Shaikh','Female','Lahore',34),
(13,'Kamran Riaz','Male','Islamabad',52),
(14,'Sana Javed','Female','Karachi',31),
(15,'Danish Khan','Male','Lahore',44),
(16,'Hassan Rafiq','Male','Karachi',36),
(17,'Laiba Noor','Female','Lahore',27),
(18,'Noman Ali','Male','Islamabad',40),
(19,'Mehwish Tariq','Female','Karachi',33),
(20,'Salman Akhtar','Male','Lahore',55)

CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50)
);

INSERT INTO doctors VALUES
(1,'Dr. Imran','Cardiologist'),
(2,'Dr. Sana','Dermatologist'),
(3,'Dr. Usman','Orthopedic'),
(4,'Dr. Hina','Neurologist'),
(5,'Dr. Kamal','General Physician')

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

INSERT INTO appointments VALUES
(1,1,1,'2024-01-05','Completed'),
(2,2,5,'2024-01-06','Completed'),
(3,3,1,'2024-01-07','Completed'),
(4,1,1,'2024-01-20','Completed'),
(5,4,4,'2024-02-01','Completed'),
(6,2,2,'2024-02-05','Completed'),
(7,1,3,'2024-02-10','Completed'),
(8,5,3,'2024-02-15','Cancelled'),
(9,6,5,'2024-02-20','Completed'),
(10,1,1,'2024-03-01','Completed'),
(11,3,1,'2024-03-05','Completed'),
(12,7,5,'2024-03-10','Completed'),
(13,8,2,'2024-03-15','Completed'),
(14,9,5,'2024-03-18','Completed'),
(15,1,4,'2024-03-20','Completed'),
(16,10,5,'2024-03-25','Completed'),
(17,11,1,'2024-04-01','Completed'),
(18,12,5,'2024-04-05','Completed'),
(19,2,1,'2024-04-08','Completed'),
(20,13,3,'2024-04-10','Completed'),
(21,14,2,'2024-04-12','Completed'),
(22,1,1,'2024-04-15','Completed'),
(23,15,5,'2024-04-18','Completed'),
(24,16,1,'2024-04-20','Completed'),
(25,17,5,'2024-04-22','Completed')

CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_name VARCHAR(50),
    cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

INSERT INTO treatments VALUES
(1,1,'ECG',5000),
(2,3,'Angiography',20000),
(3,4,'ECG',5000),
(4,5,'MRI',15000),
(5,7,'X-Ray',3000),
(6,10,'Heart Checkup',8000),
(7,11,'ECG',5000),
(8,15,'Brain Scan',18000),
(9,17,'ECG',5000),
(10,19,'Heart Checkup',8000),
(11,20,'Bone Therapy',6000),
(12,22,'ECG',5000),
(13,24,'ECG',5000),
(14,2,'General Checkup',2000),
(15,9,'Blood Test',1500)

CREATE TABLE medicines (
    medicine_id INT PRIMARY KEY,
    medicine_name VARCHAR(50),
    price DECIMAL(10,2)
);

INSERT INTO medicines VALUES
(1,'Panadol',50),
(2,'Brufen',100),
(3,'Antibiotic',300),
(4,'Vitamin D',200),
(5,'Aspirin',80),
(6,'Insulin',500),
(7,'Pain Killer',150),
(8,'Calcium',180),
(9,'BP Tablet',220),
(10,'Cholesterol Med',350)


CREATE TABLE prescriptions (
    prescription_id INT PRIMARY KEY,
    appointment_id INT,
    medicine_id INT,
    quantity INT,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id),
    FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id)
);

INSERT INTO prescriptions VALUES
(1,1,1,10),
(2,1,5,5),
(3,3,9,30),
(4,4,1,15),
(5,7,2,10),
(6,10,9,30),
(7,11,5,10),
(8,15,4,8),
(9,17,1,20),
(10,19,9,30),
(11,22,1,10),
(12,24,9,25),
(13,2,7,5),
(14,9,8,10),
(15,14,1,5)


CREATE TABLE bills (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    bill_date DATE,
    amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO bills VALUES
(1,1,'2024-01-05',5500,'Paid'),
(2,3,'2024-01-07',20500,'Paid'),
(3,1,'2024-01-20',5200,'Paid'),
(4,4,'2024-02-01',15000,'Unpaid'),
(5,1,'2024-02-10',3000,'Paid'),
(6,1,'2024-03-01',8000,'Paid'),
(7,3,'2024-03-05',5000,'Paid'),
(8,8,'2024-03-15',3200,'Paid'),
(9,1,'2024-03-20',18000,'Unpaid'),
(10,11,'2024-04-01',5200,'Paid'),
(11,2,'2024-04-08',8200,'Paid'),
(12,1,'2024-04-15',5000,'Paid'),
(13,16,'2024-04-20',5100,'Paid'),
(14,17,'2024-04-22',2000,'Paid'),
(15,20,'2024-04-25',9000,'Unpaid')

1 Sab patients ki list nikalo jo Lahore se hain.

select * from Patients
where City = 'Lahore'

2 Doctors ki list dikhao specialization ke sath.

select * from doctors

3 Total patients ki count nikalo

select count(Patient_ID) from Patients

4 Kitne male aur female patients hain?

select Gender , count(Gender) from Patients
group by Gender

5 Sab medicines aur unki prices dikhao.

select * from Medicines

6 Patient name ke sath unke appointment dates dikhao.

select p.Patient_Name , a.Appointment_ID 
from Appointments a
join
Patients p
on a.Patient_ID = p.Patient_ID
group by p.Patient_Name , a.Appointment_ID 

or 

SELECT 
    p.Patient_Name,
    STRING_AGG(a.Appointment_Date::TEXT, ', ' ORDER BY a.Appointment_Date) AS Appointment_Dates
FROM Appointments a
JOIN Patients p
ON a.Patient_ID = p.Patient_ID
GROUP BY p.Patient_Name;


7 Patient + Doctor + Appointment date ek hi result mein dikhao.

select p.Patient_Name , a.Appointment_ID ,d.Doctor_Name
from Appointments a
join
Patients p
on a.Patient_ID = p.Patient_ID
join Doctors d
on d.Doctor_ID = a.Doctor_ID

SELECT 
    p.Patient_Name,
    STRING_AGG(
        a.Appointment_Date || ' (' || d.Doctor_Name || ')',
        ', '
        ORDER BY a.Appointment_Date
    ) AS Visit_History
FROM Appointments a
JOIN Patients p ON a.Patient_ID = p.Patient_ID
JOIN Doctors d ON d.Doctor_ID = a.Doctor_ID
GROUP BY p.Patient_Name;

8 Kis patient ne kis doctor se kitni appointments li hain?

select p.Patient_Name,d.Doctor_Name,a.Appointment_Date
from Doctors d
join Appointments a
on d.Doctor_ID = a.Doctor_ID
join Patients p
on p.Patient_ID = a.Patient_ID
group by p.Patient_Name

SELECT 
    p.Patient_Name,
    string_agg(d.Doctor_Name, ', ') AS Doctors,
    string_agg(a.Appointment_Date::text, ', ') AS Appointment_Dates
FROM Doctors d
JOIN Appointments a
    ON d.Doctor_ID = a.Doctor_ID
JOIN Patients p
    ON p.Patient_ID = a.Patient_ID
GROUP BY p.Patient_Name;

9 Doctors ke sath total appointments count karo.

select d.Doctor_Name,count(a.Doctor_ID) as total_appointments from Doctors d
join 
Appointments a 
on a.Doctor_ID = d.Doctor_ID
group by d.Doctor_ID

10 Wo patients dikhao jinhone kabhi appointment nahi li

select Patient_Name,Patient_ID from Patients 
Where Patient_ID not in (select Patient_ID from Appointments)

11 Sab se zyada busy doctor ka naam batao.

select d.Doctor_Name,count(a.Doctor_ID) as total_appointments from Doctors d
join Appointments a
on a.Doctor_ID = d.Doctor_ID
group by  d.Doctor_ID
order by 2 desc
limit 3;

12  Top 3 repeat patients most appointments.

select p.Patient_Name,count(a.Patient_ID) as appointments from Patients p
join
Appointments a
on a.Patient_ID  =  p.Patient_ID
group by p.Patient_ID
order by 2 desc
limit 3

13 Har doctor ka average patient age nikalo.

select d.Doctor_Name,round(avg(p.Age)) as Average_age  from Doctors d
join Appointments a
on a.Doctor_ID = d.Doctor_ID
join Patients p
on p.Patient_ID = a.Patient_ID
group by d.Doctor_Name

14 Kis city ke patients sab se zyada appointments lete hain

select p.City , count(a.Patient_id) as total_patients from Patients p
join 
Appointments a
on p.Patient_ID = a.Patient_ID
group by  p.City
order by 2 desc
limit 1;

15 Cancelled appointments ka total count nikalo.

select * from Appointments

select count(Appointment_ID) as Total_Cancelled_Appointments
from Appointments
where status = 'Cancelled'

16 Har patient ka total treatment cost nikalo.

select a.Patient_ID,p.Patient_Name,sum(t.Cost) as Total_Treatment_cost, 
string_agg(t.Appointment_ID::text, ', ') AS Appointment_ID,p.City
from Patients p
join Appointments a
on a.Patient_ID = p.Patient_ID
join Treatments t
on t.Appointment_ID = a.Appointment_ID
group by p.Patient_Name, a.Patient_ID,p.City

17 Sab se mehnga treatment konsa hai

select 	t.treatment_Name, Cost as treatment_cost from Treatments t
where cost = (select max(cost) from Treatments )

18 Kis doctor ne sab se zyada treatment cost generate ki

select d.Doctor_ID,d.Doctor_Name,sum(t.Cost) as Treatments_cost_generation from Doctors d
join Appointments a
on d.Doctor_ID = a.Doctor_ID
join Treatments t
on t.Appointment_ID = a.Appointment_ID
group by d.Doctor_ID
order by 3 desc
limit 1;

19 Wo patients dikhao jinhone treatment nahi karwaya.

SELECT p.Patient_ID, p.Patient_Name
FROM Patients p
WHERE NOT EXISTS (
    SELECT 1
    FROM Appointments a
    JOIN Treatments t 
        ON t.Appointment_ID = a.Appointment_ID
    WHERE a.Patient_ID = p.Patient_ID
);

20 Har month ka total treatment revenue nikalo.

SELECT 
    DATE_TRUNC('Month', a.Appointment_Date) AS Month,
    SUM(t.Cost) AS Total_Revenue
FROM Treatments t
JOIN Appointments a
    ON a.Appointment_ID = t.Appointment_ID
GROUP BY DATE_TRUNC('Month', a.Appointment_Date)
ORDER BY Month;

21 Sab se zyada prescribed medicine ka naam batao.

select m.Medicine_ID,m.Medicine_Name,sum(quantity) as total_quantity from Medicines m
join Prescriptions p
on p.Medicine_ID = m.Medicine_ID
group by m.Medicine_ID 
order by 3 desc
limit 1

22 Har medicine ki total quantity soldnikalo.

select m.Medicine_ID,m.Medicine_Name,sum(quantity) as total_quantity,
string_agg(p.Appointment_ID::text, ', ') AS Appointment_ID from Medicines m
join Prescriptions p
on p.Medicine_ID = m.Medicine_ID
group by m.Medicine_ID 
order by 3 desc

23 Kis patient ko sab se zyada medicines prescribe hui

select p.Patient_ID , p.Patient_Name , sum(pp.quantity) as total_medicenes,
string_agg(a.Appointment_Date::text, ', ') AS Appointment_date ,string_agg(pp.Appointment_ID::text, ', ') AS Appointment_ID from Patients p
join Appointments a
on a.Patient_ID = p.Patient_ID
join prescriptions pp
on pp.Appointment_ID = a.Appointment_ID
group by p.Patient_ID,p.Patient_Name
order by 3 desc
limit 1;

24 Wo medicines dikhao jo sirf 1 dafa prescribe hui hain.

select m.Medicine_ID,m.Medicine_Name , count(m.Medicine_ID) as total_prescriptions from Medicines m
join Prescriptions p
on m.Medicine_ID = P.Medicine_ID
group by m.Medicine_ID
having count(m.Medicine_ID) = 1
order by 3;

25 Total medicine cost per appointment nikalo.

select p.Prescription_ID,a.Appointment_ID,pp.Patient_ID,m.Medicine_Name,p.Quantity,m.Price,(p.Quantity * Price) as Total_Cost_per_appointmnet from Appointments a
join Prescriptions p
on p.Appointment_ID = a.Appointment_ID
join Medicines m
on m.Medicine_ID = P.Medicine_ID
join Patients pp 
on pp.Patient_ID = a.Patient_ID

26  Unpaid bills walay patients ke naam dikhao.

select b.Patient_ID,p.Patient_Name from Bills b
join Patients p
on p.Patient_ID = b.Patient_ID
where b.Payment_Status = 'Unpaid'

27 Har patient ka total bill amount nikalo.

select p.Patient_ID,p.Patient_Name,Sum(b.Amount) from Bills b
join Patients p
on p.Patient_ID = b.Patient_ID
group by p.Patient_ID

28  Kis patient ne hospital ko sab se zyada revenue diya

select p.Patient_ID,p.Patient_Name,Sum(b.Amount) from Bills b
join Patients p
on p.Patient_ID = b.Patient_ID
group by p.Patient_ID
order by 3 desc
limit 1;

29 Paid vs Unpaid bills ka percentage nikalo.

SELECT
    Payment_Status,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS percentage
FROM Bills
GROUP BY Payment_Status;

30 Wo patients dikhao jinhone appointment li lekin bill generate nahi hua.

select p.Patient_ID,p.Patient_Name FROM Patients p
join Appointments a
on a.Patient_ID = p.Patient_ID
where not exists 
(select 1 from Bills b
where  b.Patient_ID = p.Patient_ID)
GROUP BY p.Patient_ID

