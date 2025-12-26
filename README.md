Solution-1:

Joined the three tables (users, vehicles and bookings) to retrieve customer name and vehicle name. Because on the output we needed to show customer name and vehicle name which are not available on the booking table, so we had to use join to join 3 tables together. And then simply retrieved the required information that we needed.

Solution-2:

Firstly, we separated those vehicle_id(s) which exists on the bookings table and then by using "NOT EXISTS" we filtered out required information. The information was coming descending sorted, that's why used the ascending sort using order by to get data like the sample output.

Solution-3:

Selected all from the vehicles table using "WHERE" clause, where type is 'car' and status is 'available' (taken the type and status from given sample. It will work also for other types and status).

Solution-4:

Joined the vehicle table and bookings table by using "vehicle_id" and then made group them by using "group by" and then applied the required condition by using the "Having" clause.