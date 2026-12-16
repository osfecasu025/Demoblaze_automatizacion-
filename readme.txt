PRUEBAS DE SERVICIOS REST - SIGNUP Y LOGIN
=========================================

Herramienta: Karate 1.5 (JUnit 5) + Maven

1. REQUISITOS
   - Java JDK 21
   - Maven 3.9 o superior (o el panel de Maven de IntelliJ IDEA)

2. CLONAR EL PROYECTO
   git clone https://github.com/osfecasu025/Demoblaze_automatizacion-.git
   cd Demoblaze_automatizacion-

3. EJECUTAR LAS PRUEBAS
   mvn clean test

   Para ejecutar solo un servicio:
   mvn test -Dtags=@signup
   mvn test -Dtags=@login

4. VER EL REPORTE
   Reporte generado en la ejecución: target/karate-reports/karate-summary.html
   Evidencias de la última ejecución (reporte, respuestas y consola): carpeta evidencias/
   Para ver el reporte: abrir evidencias/Reporte_Evidencia.html en el navegador

5. ESTRUCTURA
   src/test/java/demoblaze/DemoblazeRunner.java     Ejecuta todos los features
   src/test/resources/karate-config.js              URL base de la API
   src/test/resources/demoblaze/
     signup/signup.feature                          Casos de registro
     login/login.feature                            Casos de inicio de sesión
     common/crear-usuario.feature                   Crea un usuario reutilizable (@ignore, lo llaman los demás)
   postman/Demoblaze-karate.postman_collection.json Colección de Postman con los mismos casos y sus tests

6. CASOS CUBIERTOS
   Signup: crear un usuario nuevo / intentar crear un usuario ya existente
   Login:  usuario y password correctos / usuario existente con password incorrecto / usuario no existente

7. PRUEBAS CON POSTMAN (alcance adicional)
   Colección: postman/Demoblaze-karate.postman_collection.json
   Contiene los mismos casos de signup y login, cada uno con sus tests (status, mensaje esperado
   y tiempo de respuesta).

   Nota: las peticiones se ejecutan en orden, porque el usuario creado en el primer signup
   se reutiliza en los casos siguientes.
