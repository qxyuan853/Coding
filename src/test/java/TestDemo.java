import org.junit.Test;

import java.io.IOException;

public class TestDemo {
    @Test
    public void testSomething() throws IOException {
        Runtime runtime = Runtime.getRuntime();
        runtime.exec("open /System/Applications/Calculator.app");
    }
}
