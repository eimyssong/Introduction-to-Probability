nsim = 1000000
bx = c(rep("w", 28), rep("b", 21)); bx = sample(bx)
whiteball = rep(0, 22)

for (i in 1:nsim){
  d = sample(1:6, 2, replace = T)
  
  if (sum(d)%%3 == 0){
    s1 = sample(bx, 21, replace=T)
    n1 = sum(s1=="w")
    whiteball[n1+1] = whiteball[n1+1] + 1
  }
  if (sum(d)%%3 != 0){
    s2 = sample(bx, 21, replace=F)
    n2 = sum(s2=="w")
    whiteball[n2+1] = whiteball[n2+1] + 1
  }
}

sim_prob = rep(0, 22)
theo_prob = rep(0, 22)

for (x in 0:21){
  sim_prob[x+1] = whiteball[x+1] / sum(whiteball)
  theo_prob[x+1] = (1/3)*choose(21,x)*((4/7)^x)*((3/7)^(21-x)) + (2/3)*(choose(28,x)*choose(21,21-x))/choose(49,21)
}

sim_prob
theo_prob

sim_mean = 0
sim_x2mean = 0
for (x in 0:21){
  sim_mean = sim_mean + sim_prob[x+1] * x
  sim_x2mean = sim_x2mean + sim_prob[x+1] * (x^2)
}
sim_mean; sim_x2mean

prob = sim_x2mean - 11*sim_mean - 12; prob; 26/7
