package cooking_system;

import org.junit.runner.RunWith;
import io.cucumber.junit.Cucumber;
import io.cucumber.junit.CucumberOptions;

@RunWith(Cucumber.class)
@CucumberOptions(
    features = "cases", // Path to feature files
    glue = "cooking_system",  // Package containing step definitions
    plugin = { "pretty", "html:target/cucumber-reports.html" }, // Generate HTML report
    monochrome = true // Clean console output
)
public class test {
}

