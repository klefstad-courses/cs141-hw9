// Your own JUnit 5 tests. `make test` compiles them against your src/MainClass.java and runs
// them. They are in the default package, like your classes, so they can use Disk, Printer,
// DirectoryManager and the rest directly. One example is given; it needs only the
// DirectoryManager and FileInfo the handout defines.
// https://junit.org/junit5/docs/current/user-guide/#writing-tests

import static org.junit.jupiter.api.Assertions.assertSame;

import org.junit.jupiter.api.Test;

class StudentTests {

    @Test
    void directoryFindsAFileByAnEqualName() {
        DirectoryManager directory = new DirectoryManager();
        FileInfo info = new FileInfo();
        directory.enter(new StringBuffer("notes"), info);
        // A different StringBuffer holding the same characters, as a PrintJobThread would have.
        assertSame(info, directory.lookup(new StringBuffer("notes")));
    }

    // ADD YOUR TESTS HERE: a Disk write then read of one sector; the ResourceManager handing out
    // every index once before it blocks; a whole run, by writing USER0 into a temporary
    // directory, running your program there, and reading PRINTER0 back.
}
