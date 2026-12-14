


library("ggplot2")
library("forcats")

toc <- read.csv("SCOOP_TOC.csv")


toc$Group <- sub(" .*", "", toc$Name)


ggplot(toc, aes(fct_reorder(Group, TOC) , TOC))+
  geom_point(color = "gray")+
  geom_boxplot(aes(color = Group))
  #facet_wrap(vars(Group), scales = "free")
  
