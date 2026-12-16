# Agent 134 — q-refined c=0 four-cut result

A further density-sensitive perturbation sharpens the local bound. For X=N(u)\\N(v), Y=N(v)\\N(u), |X|=|Y|=k, define q=|E(X,Y)|-|E(X)|-|E(Y)|. The quadratic energy of g=t on X and -t on Y is exactly 2(kd+q)t^2, with q>=-k(k-1). Optimizing t=k/[d(kd+q)] gives
R_eff(u,v)>=2/[d+1-k^2/(kd+q)].

For a c=0 four-cut edge in an 8-regular core, write a=|X∩T|, b=|Y∩S|. Then a+b<=3, and counting same-shore and cross-shore X-Y edges gives |E(X,Y)|<=6(a+b)-2ab+3<=21, hence q<=21 and R_eff>=11/46. If E(X,Y) is nonempty, it gives a length-three alternate path, so R_eff<=3/4. Concavity then gives D_e>=D(11/46)=245/19044.

Thus the only local residual now is c=0 with E(X,Y)=empty: the two unmatched neighborhoods are anticomplete. This is the next target for a multi-aggregate separation argument. The note, README, Lean arithmetic, and exact n=18 witness script are updated.
