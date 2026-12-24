#Estagio 1

FROM eclipse-temurin:21-jdk-noble AS backend-build
WORKDIR /usr/local/app
COPY build.gradle /usr/local/app/
COPY settings.gradle /usr/local/app/
COPY gradlew /usr/local/app/
COPY gradle/ /usr/local/app/gradle/
RUN ./gradlew dependencies --no-daemon
COPY src/ /usr/local/app/src
# executa o Gradle, que compila e gera o .jar em build/libs
RUN ./gradlew bootJar --no-daemon

#Estagio 2

FROM eclipse-temurin:21-jre-noble AS final
WORKDIR /usr/local/app
COPY --from=backend-build /usr/local/app/build/libs/app.jar /usr/local/app/app.jar
EXPOSE 8080
CMD ["java", "-jar", "/usr/local/app/app.jar"]
