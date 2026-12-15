package demoblaze;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class DemoblazeRunner {
    @Test
    void ejecutarPruebas() {
        Runner.Builder builder = Runner.path("classpath:demoblaze");
        String tags = System.getProperty("tags");
        if (tags != null && !tags.isBlank()) {
            builder.tags(tags);
        }
        Results results = builder.parallel(5);
        assertEquals(0, results.getFailCount(), results.getErrorMessages());
    }
}
