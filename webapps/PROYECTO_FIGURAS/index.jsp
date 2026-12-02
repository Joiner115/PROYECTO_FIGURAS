<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <!-- Titulo y estilo de la interfaz -->
    <title>Calculadora de Figuras Geometricas</title>
    <style> body 
    {
            font-family: Arial, sans-serif;
            background: #f2f2f2;
            padding: 30px;
        }
        .caja 
        {
            max-width: 340px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border: 1px solid #ccc;
        }
        input 
        {
            width: 100%;
            padding: 6px;
            margin: 6px 0 12px 0;
            box-sizing: border-box;
        }
        button 
        {
            width: 100%;
            padding: 8px;
            background: #2b6cb0;
            color: #fff;
            border: none;
            cursor: pointer;
        }

    </style>
</head>
<body>
    <div class="caja">
        <!-- Textos del body de la interfaz -->
         
        <h2>Calculadora de figuras geometricas</h2>

        <p>Rellena los datos de las cajas de texto, puedes dejar espacios en blanco.</p>

        <!-- Revisa la accion y metodos -->
        <form action="procesarFigura.jsp" method="post">
            <label>Numero 1</label>
            <input type="number" step="any" name="numero_1">

            <label>Numero 2</label>
            <input type="number" step="any" name="numero_2">

            <label>Numero 3</label>
            <input type="number" step="any" name="numero_3">

            <label>Numero 4</label>
            <input type="number" step="any" name="numero_4">

            <button type="submit">Calcular y procesar figura</button>

        </form>
    </div>
</body>
</html>