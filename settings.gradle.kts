pluginManagement {
    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "NanoStudent"

include(":app")
include(":core:common")
include(":core:domain")
include(":core:data")
include(":feature:agents")
include(":feature:ai")
include(":feature:ui")
