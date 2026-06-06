package advanced;

import io.cucumber.junit.Cucumber;
import io.cucumber.junit.CucumberOptions;
import org.junit.runner.RunWith;

@RunWith(Cucumber.class)
@CucumberOptions(
        features = "src/test/resources/features/advanced_calculator.feature",
        glue = "advanced"
)
public class AdvancedRunnerTest {
}