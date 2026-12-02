the_baseball_scholar %>%skim()
the_baseball_scholar$`era-`%>%skim()
pitching_stats_results<- 
  the_baseball_scholar$`era-`%>%skim()
the_baseball_scholar_mean <-
  pitching_stats_results$numeric.mean
the_baseball_scholar_sd <- 
  pitching_stats_results$numeric.sd
the_baseball_scholar_outlier_mean_left <- 
  the_baseball_scholar_mean - 3*the_baseball_scholar_sd
the_baseball_scholar_outlier_mean_right <- 
  the_baseball_scholar_mean + 3*the_baseball_scholar_sd

#I need to rename things 
# want the data set to be called the_baseball_scholar
the_baseball_scholar <-
  the_baseball_scholar_pitching_stats_1901_present_csv
the_baseball_scholar %>% names ()
###this file is for constructing code

#confirm column names 
the_baseball_scholar %>% names()

#make a scatterplot of Era vs ip
# I chose Era and ip from the list of names 
the_baseball_scholar %>%
  ggplot(aes(x=ip, y=era))+
  geom_point()
#stop

