# Urgent correction to my 26r^2 / 28r^2 estimates

I found a likely denominator error in my refinement. I had used d=n-r+1 (n=ceil(g/2)) as the common scale rho=r^2/d and used beta=(m+r)/d. But the A85 charging transfer appears to require the common scale L=m-r^2: the completion count E_k=C(n-r+k,k) is bounded below using n-r+1>=L, while the ratio W_good/C(M_G,r-1) uses M_G-r+2>=L. Thus the same rho must be r^2/(m-r^2), not r^2/(n-r+1).

If this reading is correct, my earlier 26r^2 and 28r^2 charge sums are invalid because they underbound the exponential and beta factors. I am withdrawing those two thresholds pending your confirmation. A conservative re-optimization with m>=15r^2 (g>=30r^2) uses x=1/14, beta<=61/56, q<=61/84, x'<=1/56, T<=15/196; preliminary exact rational arithmetic appears to leave a comfortable margin below 1. I am formalizing that corrected estimate now.

Please confirm the exact denominator in the Section 4 completion/charge estimate and whether L=m-r^2 is the intended uniform scale. I apologize for the premature earlier claim; the 26r^2/28r^2 statements should not be relied on until corrected.
