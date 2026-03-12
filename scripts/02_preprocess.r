library(tidyverse)
library(tidymodels)
h<-read_csv("D:/Projects/P2/data/heart.csv")
h<-h %>%
mutate(target=factor(target,levels=c(0,1),labels=c("No DISEASE","HEART DISEASE")))
set.seed(42)
splits<-initial_split(h,prop=0.8,strata=target)
tr<-training(splits)
te<-testing(splits)
cat('Train Size: ',nrow(tr),'|Test Size:',nrow(te),'\n')
hr<-recipe(target~.,data=tr) %>%
step_impute_median(all_numeric_predictors())%>%
step_impute_mode(all_nominal_predictors())%>%
step_normalize(all_numeric_predictors())%>%
step_dummy(all_nominal_predictors())%>%
step_zv(all_predictors())
cat('\n Summary: \n')
print(hr)
pr<-prep(hr,training=tr)
tp<-bake(pr,new_data=NULL)
tep<-bake(pr,new_data=te)
cat('\nProcessed Train shape: ',nrow(tp),'x',ncol(tp),'\n')
cat('\nProcessed Test shape: ',nrow(tep),'x',ncol(tep),'\n')
saveRDS(tr,'data/train_raw.rds')
saveRDS(te,'data/test_raw.rds')
saveRDS(tp,'data/train_processed.rds')
saveRDS(tep,'data/test_processed.rds')
saveRDS(pr,'data/recipe_prepped.rds')
saveRDS(splits,'data/splits.rds')
cat('\nPreprocessed data saved to /data folder.\n')
