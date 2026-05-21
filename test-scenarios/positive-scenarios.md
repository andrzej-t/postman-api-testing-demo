# Positive Test Scenarios — NBP Web API

## 1. Currency Exchange Rate (Current Data)

### Test Case: Get USD exchange rate

**Request:**
```
GET /exchangerates/rates/a/usd/
```

**Expected Results:**
- Status code: 200
- Response contains currency code "USD"
- Rates array is not empty
- Mid value is greater than 0

---

## 2. Currency Exchange Rate (EUR)

### Test Case: Get EUR exchange rate

**Request:**
```
GET /exchangerates/rates/a/eur/
```

**Expected Results:**
- Status code: 200
- Currency code is "EUR"
- Response structure is valid JSON

---

## 3. Historical Exchange Rates

### Test Case: Valid date range request

**Request:**
```
GET /exchangerates/rates/a/usd/2026-01-01/2026-01-10/
```

**Expected Results:**
- Status code: 200
- Response contains multiple rate entries
- Each entry includes valid date and rate value

---

## 4. Gold Price Endpoint

### Test Case: Get gold prices

**Request:**
```
GET /cenyzlota/
```

**Expected Results:**
- Status code: 200
- Response is a non-empty array
- Each item contains valid price value

---

## 5. Data Integrity Validation

### Test Case: Validate numeric values

**Expected Results:**
- All exchange rate values are numeric
- No null or missing fields in response