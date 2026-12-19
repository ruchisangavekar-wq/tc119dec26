
<html>
<head>
    <title>Temperature Converter App</title>

    <style>
        * {
            font-size: 30px;
            text-align: center;
            font-family: Arial;
        }

        body {
            background-color: azure;
        }

        h1 {
            color: darkblue;
            font-size: 42px;
        }

        form {
            background-color: white;
            width: 600px;
            margin: auto;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0px 0px 10px lightgray;
        }

        input[type=number] {
            width: 80%;
            padding: 10px;
            border: 2px solid gray;
            border-radius: 8px;
        }

        input[type=radio] {
            height: 20px;
            width: 20px;
        }

        input[type=submit] {
            background-color: darkblue;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 10px 25px;
            cursor: pointer;
        }

        input[type=submit]:hover {
            background-color: royalblue;
        }

        .result {
            color: darkgreen;
            font-weight: bold;
            font-size: 30px;
        }
    </style>
</head>

<body>

    <h1>Temperature Converter App</h1>

    <form>
        <label>Temperature</label>
        <br/><br/>

        <input type="number" step="0.01"
               name="temp"
               placeholder="Enter Temperature"
               required />

        <br/><br/>

        <label>Select One</label>
        <br/><br/>

        <input type="radio" name="unit"
               value="c2f" checked />
        Cel to Fah

        <input type="radio" name="unit"
               value="f2c" />
        Fah to Cel

        <br/><br/>

        <input type="submit" value="Convert" name="btn" />
    </form>

    <%
        if(request.getParameter("btn") != null)
        {
            try
            {
                double temp = Double.parseDouble(
                    request.getParameter("temp"));

                String unit = request.getParameter("unit");

                double ans = 0.0;
                String msg = "";

                if(unit.equals("c2f"))
                {
                    ans = (temp * 1.8) + 32;

                    msg = temp + " in Celsius: "
                          + String.format("%.2f", ans)  + " in Fahrenheit";
                }
                else if(unit.equals("f2c"))
                {
                    ans = (temp - 32) / 1.8;

                    msg = temp + " in Fahrenheit: "
                          + String.format("%.2f", ans) + " in Celsius";
                }

                out.println("<p class='result'>" + msg + "</p>");
            }
            catch(NumberFormatException e)
            {
                out.println("<p class='result'>Temperature should be in numbers only</p>");
            }
        }
    %>

</body>
</html>
