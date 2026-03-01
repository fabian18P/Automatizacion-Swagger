package examples.stores;
import com.intuit.karate.junit5.Karate;

public class StoresRunner {
    @Karate.Test
    Karate testStores() {
        return Karate.run("stores").relativeTo(getClass());
    }
}