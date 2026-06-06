package advanced;

import io.cucumber.java.Before;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.junit.Assert;

public class AdvancedStepdefs {
    private AdvancedCalculator calculator;
    private int value1;
    private int value2;
    private int result;

    @Before
    public void before() {
        calculator = new AdvancedCalculator();
    }

    @Given("^Advanced inputs (-?\\d+) and (-?\\d+)$")
    public void advancedInputsAnd(int arg0, int arg1) {
        value1 = arg0;
        value2 = arg1;
    }

    @When("^I choose the operator \"([^\"]*)\"$")
    public void iChooseTheOperator(String opt) {
        result = calculator.compute(value1, value2, opt);
        System.out.print("Result: " + result + "\n");
    }

    @Then("^The advanced result should be (-?\\d+)$")
    public void theAdvancedResultShouldBe(int arg0) {
        Assert.assertEquals(arg0, result);
    }
}