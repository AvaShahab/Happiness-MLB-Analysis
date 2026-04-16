# ============================================================
# PART 1: World Happiness Data
# ============================================================


library(tidyverse)
library(janitor)
data_2015 <- read_csv('2015.csv')
head(data_2015)
names(data_2015)
glimpse(data_2015)
data_2015 <- clean_names(data_2015)
data_2015
happy_df <- data_2015 %>%
  select(country, region, happiness_score, freedom)
happy_df
top_ten_df <- happy_df %>% slice(1:10)
no_freedom_df <- happy_df %>% filter(freedom < 0.20)
best_freedom_df <- happy_df %>% arrange(desc(freedom))
data_2015 <- data_2015 %>%
  mutate(gff_stat= family+freedom+generosity)
regional_stats_df <- happy_df %>% 
  group_by(region) %>%
  summarize(country_count= n(), mean_happiness= mean(happiness_score, na.rm= TRUE), 
            mean_freedom= mean(freedom, na.rm= TRUE)
  )
    

# ============================================================
# PART 2: Baseball Data
# ============================================================


baseball <- read_csv('baseball.csv')
baseball <- baseball %>% filter(AB > 0)
baseball <- baseball %>%  mutate(BA= H/AB)  
baseball <- baseball %>% mutate(OBP= (H + BB) / (AB + BB))
strikeout_artist <- baseball %>% arrange(desc(SO)) %>%
  slice(1:10)                
eligible_df <- baseball %>% filter(AB >= 300 | G >= 100)
ggplot(eligible_df, aes(x = BA)) +
  geom_histogram(binwidth = 0.02, fill = "green", color = "white") +
  labs(title = "Batting Average Distribution (Eligible Players)",
       x = "Batting Average", y = "Count") +
  theme_minimal()

eligible_df %>% arrange(desc(OBP)) %>% select(Last, First, HR, RBI, BA, OBP) %>% slice(1:10)
eligible_df %>% arrange(desc(HR))  %>% select(Last, First, HR, RBI, BA, OBP) %>% slice(1:10)
eligible_df %>% arrange(desc(RBI)) %>% select(Last, First, HR, RBI, BA, OBP) %>% slice(1:10)

