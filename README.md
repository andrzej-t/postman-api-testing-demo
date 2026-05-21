# Postman API Testing Demo (Postman + Newman)

## Project Overview

API testing framework created for the public National Bank of Poland (NBP) Web API using:
- Postman
- Newman
- GitHub Actions

The project demonstrates:
- functional API testing
- negative testing
- boundary testing
- data validation
- global error handling
- CI pipeline integration

---

## Technologies Used

- Postman
- Newman
- JavaScript (Postman scripts)
- GitHub Actions
- REST API testing

---

## Tested API

NBP Web API:
https://api.nbp.pl/

---

## Project Structure



---

## Test Coverage

### Current Exchange Rates
- positive scenarios
- negative scenarios
- boundary validation

### Historical Exchange Rates
- valid date ranges
- invalid dates
- leap year handling
- future date validation

### Gold Prices
- structure validation
- value validation
- unsupported methods

### Global Error Handling
- invalid endpoints
- response consistency
- error performance

---

## Running Tests Locally

```bash

chmod +x automation/newman-run.sh
./automation/newman-run.sh