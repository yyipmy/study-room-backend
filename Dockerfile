FROM eclipse-temurin:8-jre
ENV TZ=Asia/Shanghai
WORKDIR /app
# jar 超过 GitHub 网页单文件 25MB 限制，拆成两个分卷上传，构建时合并还原
COPY study-room-1.0.0.jar.001 /app/part1
COPY study-room-1.0.0.jar.002 /app/part2
RUN cat /app/part1 /app/part2 > /app/app.jar && rm /app/part1 /app/part2
EXPOSE 8080
# Render 会注入 PORT 环境变量；Spring Boot 通过 -Dserver.port 读取
CMD ["sh", "-c", "java -Xms128m -Xmx350m -Dserver.port=${PORT:-8080} -jar app.jar"]