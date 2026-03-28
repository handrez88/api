package petstore;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

/**
 * Esta clase se usa para poder ejecutar las pruebas fácilmente con el comando `mvn test`,
 * en lugar de tener que especificar el nombre de la clase de prueba.
 */
public class SuiteRunnerTest {

    @Test
    void ejecutarPruebas() {
        Results results = Runner.path("classpath:petstore")
                //.outputCucumberJson(true)
                .parallel(5);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }

}
