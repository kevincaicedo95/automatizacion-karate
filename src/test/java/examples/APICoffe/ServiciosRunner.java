package examples.APICoffe;

import com.intuit.karate.junit5.Karate;

public class ServiciosRunner {
    @Karate.Test
    Karate creacionCoffe(){
        return Karate.run("servicios").relativeTo(getClass());
    }
}
