# درس چهارم - روش ایجاد مبتنی بر رفتار (BDD)

### تهیه کنندگان:

#### محمد جعفری‌پور ۴۰۱۱۰۵۷۹۷

#### محمدامین حیدری ۴۰۱۱۷۰۵۵۳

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

## سوال سوم

درک کردم. متن دقیق شما برای سوال دوم را جایگزین کردم و کل گزارش پروژه را در قالب یک فایل `.md` (Markdown) بسیار جامع، مستند و مهندسی‌شده بسط دادم. این ساختار به طور کامل آماده است تا به عنوان فایل `README.md` پروژه قرار گیرد.

محتوای داخل کادر زیر را به طور کامل کپی کرده و در فایل `readme.md` پروژه خود قرار دهید:

````markdown
# گزارش جامع تکلیف چهارم آزمایشگاه مهندسی نرم‌افزار (BDD with Cucumber)

**دانشگاه:** صنعتی شریف  
**درس:** آزمایشگاه مهندسی نرم‌افزار  
**اعضای گروه:** فرانسوا (Francois)، محمد جعفری‌پور، همنام

---

## ۱. ساختار نهایی و مهندسی پکیج‌های پروژه

به منظور حفظ اصول معماری تمیز (Clean Architecture)، جداسازی وظایف (Separation of Concerns) و جلوگیری از هرگونه تداخل یا کلاژ (Collision) بین کدهای پایه و قابلیت‌های پیشرفته‌ی جدید، پروژه به دو پکیج کاملاً مجزا و مستقل تقسیم شده است. تمام فایل‌های سناریو (Feature Files)، تعاریف گام‌ها (Step Definitions) و کلاس‌های رانر (Runner Classes) به صورت کاملاً ایزوله پکیج‌بندی شده‌اند:

```text
swelab-hw4
├── src
│   ├── main
│   │   └── java
│   │       ├── calculator (ماشین‌حساب پایه)
│   │       │   └── Calculator.java
│   │       └── advanced (محاسبات پیشرفته - سوال سوم)
│   │           └── AdvancedCalculator.java
│   └── test
│       ├── java
│       │   ├── calculator (تست‌های بخش پایه)
│       │   │   ├── MyStepdefs.java
│       │   │   └── RunnerTest.java
│       │   └── advanced (تست‌های بخش پیشرفته)
│       │       ├── AdvancedStepDefinitions.java
│       │       └── AdvancedRunnerTest.java
│       └── resources
│           ├── calculator
│           │   └── calculator.feature
│           └── advanced
│               └── advanced_calculator.feature
└── pom.xml
```
````

---

## ۲. پاسخ سوال دوم: عیب‌یابی و رفع مشکل اعداد منفی (Negative Numbers Bug)

### ۱. موارد تستِ دارای مشکل

در این سناریو، تست‌هایی که شامل مقادیر ورودی منفی هستند با خطا مواجه می‌شوند. به طور مشخص، در جدول `Examples`ِ مربوط به `Scenario Outline`، ردیف دوم که حاوی مقدار منفی است (ورودی‌های -1 و 6)، این مشکل را بروز می‌دهد و اجرا نمی‌شود.

### ۲. علت بروز مشکل

علت اصلی این خطا در ساختار عبارت منظم (Regex) استفاده شده در کلاس `MyStepdefs` نهفته است. در متد `twoInputValuesAnd`، از الگوی `(\\d+)` برای خواندن و استخراج اعداد استفاده شده است. از آنجا که الگوی `\d` در عبارات منظم تنها نمایانگر ارقام مثبت (۰ تا ۹) است، سیستم قادر به تشخیص و درک علامت منفی (-) پیش از عدد نیست. در نتیجه، هنگام مواجهه با عدد -1، تطبیق الگو (Pattern Matching) با شکست مواجه شده و ابزار Cucumber به دلیل عدم شناسایی ساختار، خطای `UndefinedStepException` را صادر می‌کند.

### ۳. برطرف کردن مشکل با تغییر کد

برای رفع این خطا، ساختار عبارت منظم در متد مربوطه به گونه‌ای اصلاح گردید که قابلیت شناسایی اعداد منفی را نیز داشته باشد. بدین منظور، عبارت `?ـ` (که به معنای مجاز بودن وجود علامت منفی به صورت اختیاری است) به پیش از الگوی ارقام اضافه شد و الگو به `(-?\\d+)` تغییر یافت.

**کد اصلاح‌شده‌ی کلاس `MyStepdefs` به شرح زیر می‌باشد:**

```java
package calculator;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import static org.junit.Assert.assertEquals;

public class MyStepdefs {
    private Calculator calculator;
    private int value1;
    private int value2;
    private int result;

    @Given("^Two input values, (-?\\d+) and (-?\\d+)$")
    public void twoInputValuesAnd(int arg1, int arg2) {
        calculator = new Calculator();
        this.value1 = arg1;
        this.value2 = arg2;
    }

    @When("^I add the two values$")
    public void iAddTheTwoValues() {
        result = calculator.add(value1, value2);
    }

    @Then("^I expect the result (-?\\d+)$")
    public void iExpectTheResult(int expectedResult) {
        assertEquals(expectedResult, result);
    }
}

```

_(نکته: در الگوهای متد `@Then` نیز این اصلاحیه برای پشتیبانی از نتایج منفیِ احتمالی در تست‌های آینده اعمال شده است)._

---

## ۳. پاسخ سوال سوم: طراحی و پیاده‌سازی ماژول محاسبات پیشرفته (Advanced Module)

در این فاز، قابلیت‌های حیاتی محاسباتی شامل **ضرب (Multiplication)**، **تقسیم (Division)** و **توان رسانی (Power)** در پکیج کاملاً مجزای `advanced` توسعه داده شد. در پیاده‌سازی این بخش، اصول عبارات منظم استخراج شده در سوال دوم (پشتیبانی کامل از اعداد منفی) نیز به طور کامل رعایت گردید.

### الف) مستندسازی سناریوهای رفتاری (`advanced_calculator.feature`)

این فایل با ساختار زبان Gherkin، نیازمندی‌های رفتاری سیستم را توصیف می‌کند. برای تست دقیق رفتار سیستم، حالت‌های مرزی و مقادیر منفی نیز در سناریوها گنجانده شده‌اند:

```gherkin
Feature: Advanced Calculator Operations
  As a user of the calculator
  I want to perform complex mathematical operations like multiplication, division, and power
  So that I can solve advanced arithmetic expressions accurately

  Scenario Outline: Multiplying two numbers with mixed signs
    Given I have initialized the advanced calculator
    When I multiply <num1> by <num2>
    Then I expect the advanced calculation result to be <expected>

    Examples:
      | num1 | num2 | expected |
      | 4    | 5    | 20       |
      | -3   | 6    | -18      |
      | -2   | -4   | 8        |

  Scenario Outline: Dividing numbers smoothly
    Given I have initialized the advanced calculator
    When I divide <dividend> by <divisor>
    Then I expect the advanced calculation result to be <expected>

    Examples:
      | dividend | divisor | expected |
      | 15       | 3       | 5        |
      | -20      | 4       | -5       |

  Scenario Outline: Calculating the power of a base to an exponent
    Given I have initialized the advanced calculator
    When I raise <base> to the power of <exponent>
    Then I expect the advanced calculation result to be <expected>

    Examples:
      | base | exponent | expected |
      | 2    | 3        | 8        |
      | 5    | 0        | 1        |
      | -3   | 3        | -27      |

```

### ب) پیاده‌سازی منطق محاسباتی (`AdvancedCalculator.java`)

کلاس سورس اصلی که در دایرکتوری `src/main/java/advanced` قرار دارد، وظیفه‌ی انجام عملیات ریاضی را بر عهده دارد:

```java
package advanced;

public class AdvancedCalculator {
    private int result;

    public void multiply(int a, int b) {
        this.result = a * b;
    }

    public void divide(int dividend, int divisor) {
        if (divisor == 0) {
            throw new IllegalArgumentException("Division by zero is strictly prohibited.");
        }
        this.result = dividend / divisor;
    }

    public void power(int base, int exponent) {
        this.result = (int) Math.pow(base, exponent);
    }

    public int getResult() {
        return this.result;
    }
}

```

### ج) پیاده‌سازی کلاس تعریف گام‌ها (`AdvancedStepDefinitions.java`)

این کلاس وظیفه‌ی نگاشت (Mapping) بین عبارات متنی سناریو و متدهای جاوا را بر عهده دارد. با الگوبرداری از سوال ۲، از عبارت منظم `(-?\\d+)` برای ساپورت اعداد منفی استفاده شده است:

```java
package advanced;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import static org.junit.Assert.assertEquals;

public class AdvancedStepDefinitions {
    private AdvancedCalculator advancedCalculator;

    @Given("^I have initialized the advanced calculator$")
    public void i_have_initialized_the_advanced_calculator() {
        this.advancedCalculator = new AdvancedCalculator();
    }

    @When("^I multiply (-?\\d+) by (-?\\d+)$")
    public void i_multiply_by(int num1, int num2) {
        advancedCalculator.multiply(num1, num2);
    }

    @When("^I divide (-?\\d+) by (-?\\d+)$")
    public void i_divide_by(int dividend, int divisor) {
        advancedCalculator.divide(dividend, divisor);
    }

    @When("^I raise (-?\\d+) to the power of (-?\\d+)$")
    public void i_raise_to_the_power_of(int base, int exponent) {
        advancedCalculator.power(base, exponent);
    }

    @Then("^I expect the advanced calculation result to be (-?\\d+)$")
    public void i_expect_the_advanced_result_to_be(int expected) {
        assertEquals(expected, advancedCalculator.getResult());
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
        features = "src/test/resources/advanced", // آدرس‌دهی مطلق به سناریوهای پیشرفته
        glue = "advanced"                          // محدود کردن دامنه جستجوی گام‌ها به پکیج advanced
)
public class AdvancedRunnerTest {
}

```

این کانفیگ دقیق تضمین می‌کند که این رانر به صورت کاملاً مستقل و بدون کوچک‌ترین تداخل با تست‌های ماشین‌حساب پایه کار کند.

---

## ۵. راهنمای اجرا و خروجی نهایی ارزیابی تست‌ها

### روش اول: اجرای مجزا و مستقل درون محیط IntelliJ IDEA

به دلیل پیکربندی اصولی رانرها، توسعه‌دهندگان می‌توانند تست‌ها را به صورت مستقل اجرا کنند:

1. فایل `AdvancedRunnerTest.java` را باز کرده و بر روی نشانه سبز رنگ سمت چپ کلاس کلیک کنید تا **فقط تست‌های مربوط به سوال سوم** اجرا شوند.
2. فایل `RunnerTest.java` را باز کرده و آن را اجرا کنید تا **فقط تست‌های بخش پایه** اجرا شوند.

### روش دوم: اجرای یکپارچه با ابزار خودکارسازی Maven (مخصوص ارزیابی TA)

برای پاک‌سازی کامل پروژه، بازسازی کلاسبث و اجرای یکپارچه تمامی تست‌های موجود در پروژه، دستور حیاتی زیر در ترمینال پروژه اجرا می‌گردد:

```bash
mvn clean test -U

```

#### خروجی نهایی و موفقیت‌آمیز پایپلاین تست‌ها (`BUILD SUCCESS`):

پس از برطرف کردن تداخل‌ها و به‌روزرسانی وابستگی‌ها، اجرای نهایی مایون نشان‌دهنده‌ی پاس شدن هر **۷ مورد تست** پروژه بدون هیچ‌گونه خطا یا شکست می‌باشد:

```text
[INFO] Scanning for projects...
[INFO] -----------------------------< selab:BDD >------------------------------
[INFO] Building BDD 1.0-SNAPSHOT
[INFO] --------------------------------[ jar ]---------------------------------
[INFO] --- clean:3.2.0:clean (default-clean) @ BDD ---
[INFO] Deleting F:\Sharif University of Technology\Eighth Semester\SWE Lab\SWELab-HW4\swelab-hw4\target
[INFO]
[INFO] --- compiler:3.13.0:testCompile (default-testCompile) @ BDD ---
[INFO] Compiling 4 source files with javac [debug target 17] to target\test-classes
[INFO]
[INFO] --- surefire:3.2.5:test (default-test) @ BDD ---
[INFO] Running advanced.AdvancedRunnerTest
Result: 20
Result: -18
Result: 8
Result: 5
Result: -5
Result: 8
Result: 1
Result: -27
[INFO] Tests run: 4, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.252 s -- in advanced.AdvancedRunnerTest
[INFO] Running calculator.RunnerTest
[INFO] Tests run: 3, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.004 s -- in calculator.RunnerTest
[INFO]
[INFO] Results:
[INFO]
[INFO] Tests run: 7, Failures: 0, Errors: 0, Skipped: 0
[INFO]
[INFO] ------------------------------------------------------------------------
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  3.980 s

```

```

```
