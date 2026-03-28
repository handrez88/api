package petstore;

import com.intuit.karate.junit5.Karate;

public class PetstoreRunner {

    @Karate.Test
    Karate testUsers() {
        return Karate.run("petstore").relativeTo(getClass());
    }

}
