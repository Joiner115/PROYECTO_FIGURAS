<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">
    <title>Resultado</title>
      <!-- Decoracion de la interfaz -->
    <style> body {font-family: Arial, sans-serif;
            background: #f2f2f2;
            padding: 30px;}

        .caja {max-width: 360px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border: 1px solid #ccc;
            line-height: 1.5;}

        a {display: inline-block;
            margin-top: 15px;
            color: #2b6cb0;}

    </style>
</head>
<body>
    <div class="caja">
        <h2>Resultado</h2>
        <%
            // Lectura de los numeros 

            String s1 = request.getParameter("numero_1");
            String s2 = request.getParameter("numero_2");
            String s3 = request.getParameter("numero_3");
            String s4 = request.getParameter("numero_4");

            // Guardar los numeros y contar cuantos numeros detecta

            double n1 = 0, n2 = 0, n3 = 0, n4 = 0;
            int cant = 0;
            boolean error = false;

            if (s1 != null && !s1.trim().isEmpty())
             {
                n1 = Double.parseDouble(s1.trim());
                if (n1 <= 0) error = true;
                cant++;
            }
            
            if (s2 != null && !s2.trim().isEmpty())
             {
                n2 = Double.parseDouble(s2.trim());
                if (n2 <= 0) error = true;
                cant++;
            }

            if (s3 != null && !s3.trim().isEmpty())
             {
                n3 = Double.parseDouble(s3.trim());
                if (n3 <= 0) error = true;
                cant++;
            }

            if (s4 != null && !s4.trim().isEmpty())
             {
                n4 = Double.parseDouble(s4.trim());
                if (n4 <= 0) error = true;
                cant++;
            }

            // Acomoda los valores sin importar en cual caja fueron ingresados los numeros

            double v1 = 0, v2 = 0, v3 = 0, v4 = 0;
            int idx = 0;
            if (s1 != null && !s1.trim().isEmpty()) { idx++; if (idx==1) v1=n1; else if (idx==2) v2=n1; else if (idx==3) v3=n1; else v4=n1; }
            if (s2 != null && !s2.trim().isEmpty()) { idx++; if (idx==1) v1=n2; else if (idx==2) v2=n2; else if (idx==3) v3=n2; else v4=n2; }
            if (s3 != null && !s3.trim().isEmpty()) { idx++; if (idx==1) v1=n3; else if (idx==2) v2=n3; else if (idx==3) v3=n3; else v4=n3; }
            if (s4 != null && !s4.trim().isEmpty()) { idx++; if (idx==1) v1=n4; else if (idx==2) v2=n4; else if (idx==3) v3=n4; else v4=n4; }

            // Mensaje en caso de que los numeros ingresados no sean positivos
            if (error) 
            {
                out.print("Por favor ingrese numeros mayores a 0.");
            }    
             else if (cant == 1) 
            {
                // Calculo de la figura del circulo con v1
                double area = Math.PI * v1 * v1;
                double perimetro = 2 * Math.PI * v1;
                out.print("Figura: Circulo<br>");
                out.print("Area: " + String.format("%.2f", area) + "<br>");
                out.print("Perimetro: " + String.format("%.2f", perimetro));
             }   
             else if (cant == 3) 
             {
                // Calculo del triangulo y validacion con heron
                if (v1 + v2 > v3 && v1 + v3 > v2 && v2 + v3 > v1) {
                    double s = (v1 + v2 + v3) / 2.0;
                    double area = Math.sqrt(s * (s - v1) * (s - v2) * (s - v3));
                    double perimetro = v1 + v2 + v3;
                    out.print("Figura: Triangulo<br>");
                    out.print("Area: " + String.format("%.2f", area) + "<br>");
                    out.print("Perimetro: " + String.format("%.2f", perimetro));
                } 
                else 
                {
                    // Mensaje en caso de que los 3 datos introducidos no formen un triangulo
                    out.print("Esos 3 lados no forman un triangulo.");
                }
            } 
            else if (cant == 4) 
            {
                // Calculo para que el cuadrado sean 4 datos iguales y el rectangulo sean 2 y 2
                if (v1 == v2 && v2 == v3 && v3 == v4) {
                    double area = v1 * v1;
                    double perimetro = 4 * v1;
                    out.print("Figura: Cuadrado<br>");
                    out.print("Area: " + String.format("%.2f", area) + "<br>");
                    out.print("Perimetro: " + String.format("%.2f", perimetro));
                } 
                else if (v1 == v2 && v3 == v4 && v1 != v3) {
                    double area = v1 * v3;
                    double perimetro = 2 * (v1 + v3);
                    out.print("Figura: Rectangulo<br>");
                    out.print("Area: " + String.format("%.2f", area) + "<br>");
                    out.print("Perimetro: " + String.format("%.2f", perimetro));
                } 
                else if (v1 == v3 && v2 == v4 && v1 != v2) {
                    double area = v1 * v2;
                    double perimetro = 2 * (v1 + v2);
                    out.print("Figura: Rectangulo<br>");
                    out.print("Area: " + String.format("%.2f", area) + "<br>");
                    out.print("Perimetro: " + String.format("%.2f", perimetro));
                } 
                else if (v1 == v4 && v2 == v3 && v1 != v2) {
                    double area = v1 * v2;
                    double perimetro = 2 * (v1 + v2);
                    out.print("Figura: Rectangulo<br>");
                    out.print("Area: " + String.format("%.2f", area) + "<br>");
                    out.print("Perimetro: " + String.format("%.2f", perimetro));
                } 
                else {
                    // TMensaje en caso de que los 4 valores no formen ni un cuadrado ni un rectangulo
                    out.print("Con esos 4 valores no se forma cuadrado ni rectangulo.");
                }
            } 
            else 
            {
                // Mensaje en caso de que las cantidades sean incorrectas
                out.print("Debes poner 1, 3 o 4 numeros. Pusiste " + cant + ".");
            }
        %>
        <br>
        <!-- Mensaje de volver al inicio -->
        <a href="index.jsp">Inicio</a>
    </div>
</body>
</html>