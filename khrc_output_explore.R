library(tidyverse)

demand_summaries <- read_csv("/Users/lewiswhite/CHAP_columbia/demand_study/tercile_missing_imputed_cross_summary_KHRC.csv")

demand_summaries %>% 
  mutate(na_hhsize = ifelse(is.na(mean_hh_size), 1, 0)) %>%
  count(na_hhsize)

demand_summaries %>% 
  count(hh_size_imputed)

village_hh_counts <- demand_summaries %>% 
  group_by(village) %>% 
  summarise(n_households = sum(n_households)) %>%
  arrange(desc(n_households))

write_csv(village_hh_counts, "/Users/lewiswhite/CHAP_columbia/demand_study/village_hh_totals.csv")


village_hh_counts %>% filter(village %in% demand_coms)
