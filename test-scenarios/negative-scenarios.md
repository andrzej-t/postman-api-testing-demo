# Negative Test Scenarios — NBP Web API

## 1. Invalid Currency Code

### Test Case: Non-existent currency

**Request:**
```
GET /exchangerates/rates/a/xyz/
```

**Expected Results:**
- Status code: 404
- Error message returned

---

## 2. Invalid Date Format

### Test Case: Wrong date format

**Request:**
```
GET /exchangerates/rates/a/usd/2026-99-99/
```

**Expected Results:**
- Status code: 400
- API returns validation error

---

## 3. Unsupported Endpoint

### Test Case: Invalid endpoint

**Request:**
```
GET /exchangerates/rates/a/
```

**Expected Results:**
- Status code: 404

---

## 4. Out-of-Range Date Query

### Test Case: Exceed API date range limit

**Request:**
```
GET /exchangerates/rates/a/usd/2020-01-01/2026-01-01/
```

**Expected Results:**
- Status code: 400
- API rejects request due to limit violation

---

## 5. Invalid HTTP Method

### Test Case: Using POST instead of GET

**Request:**
```
POST /exchangerates/rates/a/usd/
```

**Expected Results:**
- Status code: 405 (Method Not Allowed) or 404