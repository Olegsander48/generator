# Этап 1 - сборка проекта в jar
FROM maven:3.9-amazoncorretto-21-debian AS maven
WORKDIR /generator
COPY . /generator
RUN mvn install

# Этап 2 - указание как запустить проект
FROM amazoncorretto:21
WORKDIR /generator
COPY --from=maven /generator/target/generator.jar generator.jar
CMD ["java", "-jar", "generator.jar"]