
FROM eclipse-temurin:21-jdk

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y maven && mvn clean package -DskipTests

EXPOSE 8082

CMD ["java", "-jar", "target/hospital-management-system-1.0.0.jar"]

