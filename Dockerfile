FROM eclipse-temurin:21-jdk

COPY target/employee-app-1.0.jar app.jar

ENTRYPOINT ["java","-jar","/app.jar"]
