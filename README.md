# CS 141 · hw9

This repository is your workspace for Homework 9. It holds the files you edit and the build,
and nothing else; the assignment itself is the Homework 8 & 9 handout on the course site.

## Build and test

```
make                      # compile src/MainClass.java (Java 8) into build/classes
make run                  # run 141OS in run/ with one user, disk and printer: java MainClass -1 -1 -1
make run ARGS="-4 -2 -3"  # 4 users (run/USER0 … run/USER3), 2 disks, 3 printers
make test                 # compile and run your JUnit tests in junit/
make clean                # remove build output and run/PRINTER*
```

## Layout

- `src/MainClass.java` – 141OS: every class in one file, in the default package (graded)
- `run/USER0` – a sample user's commands; add `USER1`, … for more users. Printers write
  `run/PRINTER0`, …
- `junit/StudentTests.java` – your JUnit 5 tests
- `Makefile` – the build; `javac --release 8 -d build/classes src/MainClass.java` does what `make` does

## Submit

Commit and push your work to this repository, then submit it on Gradescope. Gradescope reads
what is pushed to GitHub, not what is on Openlab.
