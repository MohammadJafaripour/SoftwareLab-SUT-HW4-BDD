# درس چهارم - روش ایجاد مبتنی بر رفتار (BDD)

### تهیه کنندگان:

####  محمد جعفری‌پور   ۴۰۱۱۰۵۷۹۷

#### محمدامین حیدری   ۴۰۱۱۷۰۵۵۳

## سوال دوم

### ۱. موارد تستِ دارای مشکل

در این سناریو، تست‌هایی که شامل مقادیر ورودی منفی هستند با خطا مواجه می‌شوند. به طور مشخص، در جدول `Examples`ِ مربوط به Scenario Outline، ردیف دوم که حاوی مقدار منفی است (ورودی‌های `-1` و `6`)، این مشکل را بروز می‌دهد و اجرا نمی‌شود.

### ۲. علت بروز مشکل

علت اصلی این خطا در ساختار عبارت منظم (Regex) استفاده شده در کلاس `MyStepdefs` نهفته است. در متد `twoInputValuesAnd`، از الگوی `(\\d+)` برای خواندن و استخراج اعداد استفاده شده است. از آنجا که الگوی `\d` در عبارات منظم تنها نمایانگر ارقام مثبت (۰ تا ۹) است، سیستم قادر به تشخیص و درک علامت منفی (`-`) پیش از عدد نیست. در نتیجه، هنگام مواجهه با عدد `-1`، تطبیق الگو (Pattern Matching) با شکست مواجه شده و ابزار Cucumber به دلیل عدم شناسایی ساختار، خطای `UndefinedStepException` را صادر می‌کند.

### ۳. برطرف کردن مشکل با تغییر کد

برای رفع این خطا، ساختار عبارت منظم در متد مربوطه به گونه‌ای اصلاح گردید که قابلیت شناسایی اعداد منفی را نیز داشته باشد. بدین منظور، عبارت `?ـ` (که به معنای مجاز بودن وجود علامت منفی به صورت اختیاری است) به پیش از الگوی ارقام اضافه شد و الگو به `(-?\\d+)` تغییر یافت.

کد اصلاح‌شده‌ی کلاس `MyStepdefs` به شرح زیر می‌باشد:

```java

@Given("^Two input values, (-?\\d+) and (-?\\d+)$")

@Then("^I expect the result (-?\\d+)$")

```

_(نکته: در الگوهای متد `@Then` نیز این اصلاحیه برای پشتیبانی از نتایج منفیِ احتمالی در تست‌های آینده اعمال شده است)._

##  سوال سوم

## ۱. ساختار نهایی و مهندسی پکیج‌های پروژه

به منظور حفظ اصول معماری تمیز (Clean Architecture)، جداسازی وظایف (Separation of Concerns) و جلوگیری از Collision بین کدهای پایه و جدید، پروژه به دو پکیج کامل مجزا و مستقل تقسیم شده است. تمام فایل‌های سناریو (Feature Files)، تعاریف گام‌ها (Step Definitions) و کلاس‌های رانر (Runner Classes) به صورت کاملاً ایزوله پکیج‌بندی شده‌اند:

```text

swelab-hw4

├── src

│   ├── main

│   │   └── java

│   │       ├── calculator

│   │       │   └── Calculator.java

│   │       └── advanced

│   │           └── AdvancedCalculator.java

│   └── test

│       ├── java

│       │   ├── calculator

│       │   │   ├── MyStepdefs.java

│       │   │   └── RunnerTest.java

│       │   └── advanced

│       │       ├── AdvancedStepDefinitions.java

│       │       └── AdvancedRunnerTest.java

│       └── resources

│           ├── calculator

│           │   └── calculator.feature

│           └── advanced

│               └── advanced_calculator.feature

└── pom.xml


```

## پیاده سازی

در این فاز **ضرب (Multiplication)**، **تقسیم (Division)** و **توان رسانی (Power)** توسعه داده شد. در پیاده‌سازی این بخش، اصول عبارات منظم استخراج شده در سوال دوم (پشتیبانی کامل از اعداد منفی) نیز به طور کامل رعایت گردید.

### الف) مستندسازی سناریوهای رفتاری (`advanced_calculator.feature`)

این فایل با ساختار زبان Gherkin، نیازمندی‌های رفتاری سیستم را توصیف می‌کند. برای تست دقیق رفتار سیستم، حالت‌های مرزی و مقادیر منفی نیز در سناریوها گنجانده شده‌اند:

```gherkin

Feature: Advanced Calculator Operations

  Scenario: Basic Multiplication
    Given Advanced inputs 6 and 2
    When I choose the operator "*"
    Then The advanced result should be 12

  Scenario Outline: Dynamic Calculator Operations
    Given Advanced inputs <first> and <second>
    When I choose the operator "<opt>"
    Then The advanced result should be <result>

    Examples:
      | first | second | opt | result |
      | 6     | 2      | * | 12     |
      | -5    | 4      | * | -20    |
      | -3    | -3     | * | 9      |
      | 0     | 8      | * | 0      |
      | 6     | 2      | /   | 3      |
      | 12    | -4     | /   | -3     |
      | -20   | -5     | /   | 4      |
      | 0     | 5      | /   | 0      |
      | 6     | 2      | ^   | 36     |
      | 2     | 5      | ^   | 32     |
      | -3    | 3      | ^   | -27    |
      | -3    | 2      | ^   | 9      |
      | 7     | 0      | ^   | 1      |


```

### ب) پیاده‌سازی منطق محاسباتی (`AdvancedCalculator.java`)

کلاس سورس اصلی که در دایرکتوری `src/main/java/advanced` قرار دارد، وظیفه‌ی انجام عملیات ریاضی را بر عهده دارد:

```java
package advanced;

public class AdvancedCalculator {
    public int compute(int a, int b, String opt) {
        switch (opt) {
            case "*":
                return a * b;
            case "/":
                if (b == 0) {
                    throw new ArithmeticException("Division by zero is not allowed!");
                }
                return a / b;
            case "^":
                return power(a, b);
            default:
                throw new IllegalArgumentException("Unsupported operator: " + opt);
        }
    }

    private int power(int base, int exponent) {
        int res = 1;
        for (int i = 0; i < exponent; i++) {
            res *= base;
        }
        return res;
    }
}


```

### ج) پیاده‌سازی کلاس تعریف گام‌ها (`AdvancedStepDefs.java`)

این کلاس وظیفه‌ی نگاشت (Mapping) بین عبارات متنی سناریو و متدهای جاوا را بر عهده دارد. با الگوبرداری از سوال ۲، از عبارت منظم `(-?\\d+)` برای ساپورت اعداد منفی استفاده شده است:

```java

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


```

---

## ۴. جداسازی و مکانیسم ایزوله‌سازی رانرها (Test Runner Isolation)

یکی از چالش‌های فنی مهم در کواکامبر، پدیده Glue Collision یا تداخل گام‌هاست. اگر چندین رانر در پروژه‌ای وجود داشته باشند و مسیر دقیق کدهای پیاده‌سازی (Glue) برای آن‌ها مشخص نشود، کواکامبر به طور پیش‌فرض کل پکیج‌های پروژه را اسکن کرده و به دلیل شباهت گام‌ها، خطاهای ناسازگاری صادر می‌کند.

برای دستیابی به **ایزوله‌سازی کامل**، کلاس‌های رانر با مشخص کردن دقیق پارامترهای `features` و `glue` پیکربندی شدند:

### کلاس رانر محاسبات پیشرفته (`AdvancedRunnerTest.java`):

```java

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

```

این کانفیگ دقیق تضمین می‌کند که این رانر به صورت کاملاً مستقل و بدون کوچک‌ترین تداخل با تست‌های ماشین‌حساب پایه کار کند.

---

## ۵. خروجی نهایی تست‌ها

#### خروجی نهایی تست‌ها (`BUILD SUCCESS`):

پس از برطرف کردن تداخل‌ها و به‌روزرسانی وابستگی‌ها، اجرای نهایی مایون نشان‌دهنده‌ی پاس شدن هر **۷ مورد تست** پروژه بدون هیچ‌گونه خطا یا شکست می‌باشد:

```text

D:\IntelliJ IDEA 2026.1.2\plugins\maven\lib\maven3\bin\mvn.cmd -Didea.version=2026.1.2 -Dmaven.ext.class.path=D:\IntelliJ IDEA 2026.1.2\plugins\maven\lib\intellij.maven.rt\maven-event-listener.jar -Djansi.passthrough=true -Dstyle.color=always -Dmaven.repo.local=C:\Users\francois\.m2\repository test -f pom.xml
[INFO] Scanning for projects...
[INFO]
[INFO] -----------------------------< selab:BDD >------------------------------
[INFO] Building BDD 1.0-SNAPSHOT
[INFO]   from pom.xml
[INFO] --------------------------------[ jar ]---------------------------------
[INFO]
[INFO] --- resources:3.3.1:resources (default-resources) @ BDD ---
[WARNING] Using platform encoding (UTF-8 actually) to copy filtered resources, i.e. build is platform dependent!
[INFO] skip non existing resourceDirectory F:\Sharif University of Technology\Eighth Semester\SWE Lab\SWELab-HW4\swelab-hw4\src\main\resources
[INFO]
[INFO] --- compiler:3.13.0:compile (default-compile) @ BDD ---
[INFO] Nothing to compile - all classes are up to date.
[INFO]
[INFO] --- resources:3.3.1:testResources (default-testResources) @ BDD ---
[WARNING] Using platform encoding (UTF-8 actually) to copy filtered resources, i.e. build is platform dependent!
[INFO] Copying 2 resources from src\test\resources to target\test-classes
[INFO]
[INFO] --- compiler:3.13.0:testCompile (default-testCompile) @ BDD ---
[INFO] Nothing to compile - all classes are up to date.
[INFO]
[INFO] --- surefire:3.2.5:test (default-test) @ BDD ---
[INFO] Using auto detected provider org.apache.maven.surefire.junit4.JUnit4Provider
[INFO]
[INFO] -------------------------------------------------------
[INFO]  T E S T S
[INFO] -------------------------------------------------------
[INFO] Running advanced.AdvancedRunnerTest
Result: 12
Result: 12
Result: -20
Result: 9
Result: 0
Result: 3
Result: -3
Result: 4
Result: 0
Result: 36
Result: 32
Result: -27
Result: 9
Result: 1
[INFO] Tests run: 14, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.268 s -- in advanced.AdvancedRunnerTest
[INFO] Running calculator.RunnerTest
1354[INFO] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.002 s -- in calculator.RunnerTest
[INFO]
[INFO] Results:
[INFO]
[INFO] Tests run: 17, Failures: 0, Errors: 0, Skipped: 0
[INFO]
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  1.530 s
[INFO] Finished at: 2026-06-06T12:11:29+03:30
[INFO] ------------------------------------------------------------------------



```
