mvn -version

mvn archetype:generate  -DgroupId=com.example  -DartifactId=Calculator  -DarchetypeArtifactId=maven-archetype-quickstart  -DinteractiveMode=false


cd Calculator/

mvn exec:java -Dexec.mainClass="com.example.App"


mvn clean verify sonar:sonar   -Dsonar.projectKey=Calculator   -Dsonar.projectName='Calculator'   -Dsonar.host.url=http://localhost:9000   -Dsonar.token=sqp_56fbff597ba44668671f5ea90e0a753b250c1819


sonar-scanner \
  -Dsonar.projectKey=my-experiment-project \
  -Dsonar.sources=src \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=sqp_56fbff597ba44668671f5ea90e0a753b250c1819



//build automation maven

mvn archetype:generate -DgroupId=com.example.demo -DartifactId=simple-demo \
-DarchetypeArtifactId=maven-archetype-quickstart -DinteractiveMode=false


update pom.from the origin

cd simple-demo
mvn clean package



//ci cd pipeline

first time tools

JDK17
/usr/lib/jvm/java-17-openjdk-amd64

Maven3
/usr/share/maven


create new item
select maven
source management as git
enter git url
select main branch
build now
# dev-ops
