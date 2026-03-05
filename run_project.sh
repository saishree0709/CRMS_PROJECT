#!/bin/bash

# Define paths
TOMCAT_DIR="apache-tomcat-9.0.86"
CLASSPATH="$TOMCAT_DIR/lib/servlet-api.jar:$TOMCAT_DIR/lib/mysql-connector-j-8.0.33.jar"
APP_DIR="$TOMCAT_DIR/webapps/ROOT"

# Create classes directory inside Tomcat's ROOT app deployment
mkdir -p "$APP_DIR/WEB-INF/classes"

# 1. Compile Java Servlets
echo "Compiling Java Servlets..."
javac -cp "$CLASSPATH" -d "$APP_DIR/WEB-INF/classes" src/com/crms/*.java

if [ $? -ne 0 ]; then
    echo "Compilation failed! Please check your Java code."
    exit 1
fi

# 2. Copy Web Files (HTML, JSP, CSS, JS) to ROOT app
echo "Deploying web files..."
cp -r webapp/* "$APP_DIR/"

# 3. Start Tomcat Server
echo "Starting Tomcat Server..."
chmod +x "$TOMCAT_DIR/bin/catalina.sh"
"$TOMCAT_DIR/bin/catalina.sh" start

echo "====================================================="
echo "✅ Server successfully started!"
echo "👉 Go to: http://localhost:8080/home.html"
echo "====================================================="
