SELECT country, COUNT(DISTINCT customer.customer_id) AS customer, SUM(payment.amount) AS total_amount
    FROM customer
    JOIN address ON customer.address_id = address.address_id
    JOIN city ON address.city_id = city.city_id
    JOIN country ON city.country_id = country.country_id
    JOIN payment ON customer.customer_id = payment.customer_id
    GROUP BY country