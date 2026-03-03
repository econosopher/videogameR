# R/zzz.R

# Define the core packages we want to attach when library(videogameR) is called
core_packages <- c("VideoGameInsightsR", "SensorTowerR", "FortniteR")

.onAttach <- function(libname, pkgname) {
    # 1. Identify which packages aren't attached yet
    search_path <- paste0("package:", core_packages)
    to_load <- core_packages[!search_path %in% search()]

    if (length(to_load) == 0) {
        return(invisible())
    }

    # 2. Attach the missing packages silently
    suppressPackageStartupMessages(
        lapply(to_load, function(pkg) {
            # Use require to avoid failure if standard library doesn't find it immediately,
            # though it should be installed via Imports
            library(pkg, character.only = TRUE, warn.conflicts = FALSE)
        })
    )

    # 3. Print a tidyverse-style startup message
    startup_message(to_load)
}

startup_message <- function(packages) {
    # We use the 'cli' package to make it look just like tidyverse

    # Fallback version checking
    pkg_version <- tryCatch(utils::packageVersion("videogameR"), error = function(e) "0.1.0")

    cli::cli_rule(
        left = cli::style_bold("Attaching videogameR core packages"),
        right = paste0("videogameR ", pkg_version)
    )

    for (pkg in packages) {
        version <- tryCatch(as.character(utils::packageVersion(pkg)), error = function(e) "unknown")
        cli::cli_bullets(c("v" = "{.pkg {pkg}} {.val {version}}"))
    }
}
