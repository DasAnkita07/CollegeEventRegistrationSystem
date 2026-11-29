FROM tomcat:10.1-jdk17-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY . /usr/local/tomcat/webapps/ROOT/

RUN javac -cp /usr/local/tomcat/webapps/ROOT/WEB-INF/lib/* \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes \
    /usr/local/tomcat/webapps/ROOT/WEB-INF/classes/utils/DBConnection.java

EXPOSE 8080