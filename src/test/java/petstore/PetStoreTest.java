package petstore;

import static org.junit.jupiter.api.Assertions.assertTrue;

import io.karatelabs.core.Runner;
import io.karatelabs.core.SuiteResult;
import org.junit.jupiter.api.Test;

class PetStoreTest {

    @Test
    void runPetStoreFlow() {
        SuiteResult results = Runner.path("classpath:petstore")
                .outputCucumberJson(true)
                .outputJunitXml(true)
                .outputDir("target/karate-reports")
                .parallel(1);

        assertTrue(results.isPassed(), String.join(System.lineSeparator(), results.getErrors()));
    }
}
