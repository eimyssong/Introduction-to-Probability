nsim = 20000

xi = rgamma(nsim, 4, 1)
yi = rgamma(nsim, 3, xi)
  
xmean = sum(xi) / nsim 
ymean = sum(yi) / nsim

xvar = (sum(xi^2) - 2*xmean*sum(xi) + nsim*(xmean^2)) / (nsim-1)
yvar = (sum(yi^2) - 2*ymean*sum(yi) + nsim*(ymean^2)) / (nsim-1)

xymean = sum(xi*yi) / nsim
xycov = xymean - xmean*ymean
xycorr = xycov / ((xvar)^(1/2)*(yvar)^(1/2))

xmean; ymean; xvar; yvar; xycorr
