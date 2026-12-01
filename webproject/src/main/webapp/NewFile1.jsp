
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Nickname Generator</title>
</head>

<body>

    <h1>Random NickName Generator</h1>

    <label>Name:</label>

    <input type="text" id="name"
           onkeyup="generateNickname()">

    <h3 id="result"></h3>

    <script>

        function generateNickname() {

            var name = document.getElementById("name").value;

            var nicknames = [
                "Cutie Pie",
                "Angel",
                "Bunny",
                "Cupcake",
                "Sweetie",
                "Sunshine",
                "Princess",
                "Muffin",
                "Twinkle",
                "Cherry",
                "Honey",
                "Teddy"
            ];

            if (name.trim() === "") {
                document.getElementById("result").innerHTML = "";
                return;
            }

            var random = Math.floor(Math.random() * nicknames.length);

            document.getElementById("result").innerHTML =
                "Hello " + name + "! Your Nickname is: "
                + nicknames[random];

        }

    </script>

</body>
</html>