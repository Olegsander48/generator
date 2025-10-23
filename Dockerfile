FROM maven:3.9-amazoncorretto-21-debian

RUN mkdir generator

WORKDIR generator

COPY . .

RUN mvn install

CMD ["java", "-jar", "target/generator.jar"]