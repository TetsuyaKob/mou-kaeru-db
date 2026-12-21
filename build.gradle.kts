plugins {
    base
    `maven-publish`
}

group = "io.github.tetsuyakob"
version = providers.gradleProperty("version").getOrElse("0.1.0-SNAPSHOT")

tasks.register<Jar>("jar") {
    archiveBaseName.set("mou-kaeru-db-migrations")
    from("src/main/resources")
}

tasks.named("assemble") {
    dependsOn("jar")
}

publishing {
    publications {
        create<MavenPublication>("migrations") {
            artifact(tasks.named("jar"))
            artifactId = "mou-kaeru-db-migrations"
        }
    }
    repositories {
        maven {
            name = "GitHubPackages"
            url = uri("https://maven.pkg.github.com/TetsuyaKob/mou-kaeru-db")
            credentials {
                username = providers.environmentVariable("GITHUB_ACTOR").orNull
                password = providers.environmentVariable("GITHUB_TOKEN").orNull
            }
        }
    }
}
