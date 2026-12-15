# `make` compiles src/MainClass.java for Java 8 into build/classes, `make run` runs 141OS in run/
# (it reads run/USER0 … and writes run/PRINTER0 …; `make run ARGS="-4 -2 -3"` chooses users,
# disks and printers), `make test` builds and runs your JUnit tests in junit/, `make clean`
# removes the build and the PRINTER files.
JAVAC     := javac --release 8
CLASSES   := build/classes
ARGS      ?= -1 -1 -1
# JUnit 5's console launcher; set JUNIT_JAR=/path/to/junit-platform-console-standalone.jar if
# it is somewhere else on your machine.
JUNIT_JAR ?= $(firstword $(wildcard \
  /usr/share/java/junit-platform-console-standalone.jar \
  lib/junit-platform-console-standalone*.jar))

.PHONY: all build run test clean

all: build

build:
	@mkdir -p $(CLASSES)
	$(JAVAC) -d $(CLASSES) src/MainClass.java

run: build
	cd run && java -cp ../$(CLASSES) MainClass $(ARGS)

test: build
	@test -n "$(JUNIT_JAR)" || { echo "JUnit 5 not found: run make test JUNIT_JAR=/path/to/junit-platform-console-standalone.jar"; exit 1; }
	@mkdir -p build/junit
	javac -d build/junit -cp $(CLASSES):$(JUNIT_JAR) junit/*.java
	java -jar $(JUNIT_JAR) --class-path $(CLASSES):build/junit --scan-class-path build/junit

clean:
	rm -rf build run/PRINTER*
