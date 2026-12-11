Data Cleaning 
install.packages("dplyr")
library(dplyr)

TEAM_DATA <- TEAM_DATA %>%
  mutate(Region = "z")

TEAM_DATA <- TEAM_DATA %>%
  mutate(Smoker = "NA")

TEAM_DATA <- TEAM_DATA %>%
  mutate(SES5 = "NA")

head(TEAM_DATA)
head(A)
head(B)
head(P)

head(SouthEast)

library(dplyr)

TEAM_DATA <- TEAM_DATA %>%
  rename(
    Age = AGE,
    PH = `Physical health`,
    MH = `Mental health status`,
    Gender = G
  ) %>%
  select(-Region) %>%
  mutate(Region = "Z")

SouthEast <- SouthEast %>%
  rename(
    PH = Phusical,
    MH = Mental
  )

COMBINED_DATA <- bind_rows(TEAM_DATA, A, B, P, SouthEast)

COMBINED_DATA <- COMBINED_DATA %>%
  mutate(Smoker = case_when(
    toupper(trimws(Smoker)) %in% c("Y", "YES", "CURRENT") ~ "Y",
    toupper(trimws(Smoker)) %in% c("N", "NO") ~ "N",
    TRUE ~ Smoker
  ))

COMBINED_DATA <- COMBINED_DATA %>%
  mutate(PH = case_when(
    toupper(trimws(PH)) %in% c("Y", "YES", "YES SOMETIMES", "YES OFTEN") ~ "Y",
    toupper(trimws(PH)) %in% c("N", "NO") ~ "N",
    TRUE ~ as.character(PH)
  ))