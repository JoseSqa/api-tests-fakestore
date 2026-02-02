package runner;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

public class ApiReportRunnerTest {

  @Test
  void generateReportEvenIfThereAreFailures() {
    Results results = Runner.path("classpath:features/products")
        .reportDir("target/karate-reports")
        .parallel(3);

    System.out.println("Karate report generated at: target/karate-reports");
    System.out.println("Fail count: " + results.getFailCount());
    System.out.println(results.getErrorMessages());
  }
}
