<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<style>
    /* --- Global page background ------------------------------------------------ */
    body {
        margin: 0;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        background: radial-gradient(circle at 30% 20%, #f5faff 0%, #dce8ff 100%);
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    /* --- Panel that contains the form ------------------------------------------ */
    form {
        /* “credit‑card” look */
        background: #ffffff;
        padding: 2.5rem 2rem 2rem;
        width: 340px;
        border-radius: 1rem;
        box-shadow: 0 14px 32px rgba(0, 0, 0, 0.15);
        display: flex;
        flex-direction: column;
    }

    /* --- Heading --------------------------------------------------------------- */
    h1 {
        margin: 0 0 1.6rem;
        font-size: 1.85rem;
        line-height: 1.3;
        text-align: center;
        color: #0d47a1;        /* deep banking blue */
        text-shadow: 0 1px 3px rgba(0, 0, 0, 0.15);
    }

    /* --- Text & number inputs -------------------------------------------------- */
    input[placeholder] {          /* selects both amount & account number boxes */
        width: 100%;
        padding: 0.7rem 0.85rem;
        margin-bottom: 1rem;
        font-size: 1rem;
        border: 1px solid #b9c6df;
        border-radius: 0.5rem;
        background: #f7faff;
        box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.05);
        transition: border-color 0.25s ease, box-shadow 0.25s ease;
    }

    input[placeholder]:focus {
        outline: none;
        border-color: #1e88e5;
        box-shadow: 0 0 0 3px rgba(30, 136, 229, 0.25);
        background: #ffffff;
    }

    /* Show a subtle ₹ or $ icon inside the amount box, without changing HTML */
    input[name="amount"] {
        background-position: 10px center;
        background-repeat: no-repeat;
        background-size: 18px 18px;
        padding-left: 2.2rem;                /* room for icon */
        background-image: url("data:image/svg+xml;base64,PHN2ZyBmaWxsPSIjYm9sZCIgd2lkdGg9IjE2IiBoZWlnaHQ9IjE2IiB2aWV3Qm94PSIwIDAgMjQgMjQiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHBhdGggZD0iTTE3Ljk4IDcuNDhIMTMuNjVBNC4yNzQgNC4yNzQgMCAwIDAgMTEuNzIgNkgxMC4wNWMuNTc2LS42OSAxLjA2NS0xLjI4IDEuNjUxLTEuNzVIMTcuOXYtMnYtLjAwMS0uMDAxYy0yLjUgMS4yMjItNC4xODggMy4yNS00Ljc2IDUuNzVIMTBjLTEuODQgMC0zLjI3IDEuNi0zLjI3IDMuNzd2LjExN2gzLjQ4YzAuOTc1IDAgMS43NjcuNzc1IDEuNzY3IDEuNzZ2LjExNmMwIC45OS0uNzkyIDEuNzY3LTEuNzY3IDEuNzY3SDYuNzN2Mi4wMDFoNS4xOThjMi41Ny0uMzM3IDQuMTktMi4xMjYgNC43OS00LjVNMSAxOEgxN3YyeiIvPjwvc3ZnPg==");
    }

    /* --- Submit button --------------------------------------------------------- */
    input[type="submit"] {
        margin-top: 0.3rem;
        padding: 0.8rem 1rem;
        font-size: 1rem;
        font-weight: 600;
        border: none;
        border-radius: 0.5rem;
        color: #fff;
        background: #1e88e5;
        cursor: pointer;
        box-shadow: 0 6px 14px rgba(30, 136, 229, 0.4);
        transition: transform 0.15s ease, box-shadow 0.15s ease;
    }

    input[type="submit"]:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 18px rgba(30, 136, 229, 0.45);
    }

    input[type="submit"]:active {
        transform: translateY(0);
        box-shadow: 0 6px 14px rgba(30, 136, 229, 0.35);
    }
</style>

<body>
<h1>Credit page</h1>
<form action="creditrequest">
<input placeholder="Enter the amount" name="amount">
<br>
<input placeholder="Enter the accountnumber" name="accountnumber">
<br>
<input type="submit">
</form>
</body>
</html>