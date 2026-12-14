# 1. Ch?n base image ch?a JRE 17 g?n nh?
FROM eclipse-temurin:17-jre-alpine

# 2. T?o th? m?c l?m vi?c trong container
WORKDIR /app

# 3. Copy file jar t? th? m?c build c?a Gradle v?o container
COPY build/libs/payment-service-1.0.0.jar app.jar

# 4. M? port 8080 ?? giao ti?p v?i c?c microservices kh?c
EXPOSE 8080

# 5. L?nh kh?i ch?y ?ng d?ng Spring Boot
ENTRYPOINT ["java", "-jar", "app.jar"]
