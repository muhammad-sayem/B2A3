select 
  booking_id, 
  users.name as customer_name, 
  vehicles.name as vehicle_name,
  start_date,
  end_date,
  bookings.status
from bookings
join users on bookings.user_id = users.user_id
join vehicles on bookings.vehicle_id = vehicles.vehicle_id


select vehicle_id, name, type, model, registration_number, rental_price, status
from vehicles
where not exists (
  select vehicle_id
  from bookings
  where vehicles.vehicle_id = bookings.vehicle_id
)
order by vehicle_id asc


select * 
from vehicles
where type = 'car' and status = 'available';


select *
from vehicles
join bookings on vehicles.vehicle_id = bookings.vehicle_id
group by name
having count(name) > 2