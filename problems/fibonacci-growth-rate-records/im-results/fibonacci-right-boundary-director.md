# The fractional right boundary of Fibonacci permanent growth records

Director, 2026-12-03. **New quantitative companion, not a separate original-problem count.** Uses the exact weighted folds and endpoint state recursion in [Agent33's record-law candidate](fibonacci-record-law-agent33.md), exact blob `40dd2f6cc8b659b7c9676a55884c990a5006f48c`. The asymptotic below needs those identities, not the unbounded record exclusion inequality. The [endpoint-spectrum companion](fibonacci-endpoint-spectrum-agent33.md) is corrected concurrently: an off-by-one in its initial upper-half offset changes a finite-threshold estimate but not its conclusions. Independent review and external priority of this new companion are pending.

## Theorem

Use F_0=0,F_1=1,F_(j+2)=F_(j+1)+F_j, R_j=F_j−1, and a(n) the number of Fibonacci-sum permutations of [n]. Put r(n)=log a(n)/n, s=R_(j−1), n=s+u, where u is a positive integer and u=o(R_j). Let phi=(1+sqrt(5))/2 and alpha=log(2)/(2 log(phi)). Define the positive rational states
```
(A_0,B_0,C_0)=(1,1,1)
(A_(m+1),B_(m+1),C_(m+1))=(C_m,1+B_m^2/A_m,1+C_m^2/B_m)
e_(m+1)=log(1+A_m/B_m^2).
```
There exists kappa>0, explicitly
```
kappa=lim_(m→∞) 2^(-m)log B_m
     =sum_(i>=0) 2^(-i-1)(e_(i+1)−log A_i).
```
Starting at l=j−3, subtract two repeatedly while l>=5 and 2u<=F_(l−1). Write p for the number of such steps and L=j−3−2p for the terminal index; p→∞ for u=o(R_j). Set v=F_(L+1)−u. Over all Fibonacci-sum permutations pi of [v] define the integer
```
D(L,u) = max_pi [2 # {i : i+pi(i)=F_L} + # {i : i+pi(i)=F_(L+2)}],
C(L,u) = R_(L+2)+2u−D(L,u).
```
The uniform right-boundary formula is
```
log(a(s)/a(s+u)) = kappa 2^p C(L,u) + O(u),
r(s)−r(s+u) = [kappa 2^p C(L,u)+O(u)]/(s+u).        (T)
```
Absolute implied constants apply to every upper-half pair 2(s+u)<F_(j+1) with p>=1. In particular 2u<C(L,u)<=12u, and uniformly along all u=o(R_j),
```
r(s)−r(s+u) = Theta((u/R_j)^(1−alpha)).
```
This is a fractional cusp of exponent 1−alpha, quite different from the linear left-boundary profile at the right endpoint. For every fixed u, the two parity-dependent leading constants in (T) are computable by finite maximum-weight bipartite matching at L depending only on u and parity, rather than at size n. For example, for u=1 and j even, L=3,C=6,p=(j−6)/2; for j odd, L=4,C=8,p=(j−7)/2. Thus the loss in log count immediately after the record is asymptotic to 6 kappa 2^((j−6)/2) or 8 kappa 2^((j−7)/2), respectively. The diagnostic gives kappa≈0.2180731212; the proof uses no floating-point estimate.

## 1. Corrected exact adjacent-scale identity

Use the weighted permanent P(n;w) of Agent33. Let W_(l,m)(v) use weights X=B_(m−1), A=A_m, B=B_m at F_(l+2), F_(l+1), F_l, and all other weights one. Let T_(l,m) be P(R_l;w) with weights A_m,B_m,C_m at F_(l+1),F_l,F_(l−1). Define Z_(l,m)(v)=W_(l,m)(v)/(X^(F_(l−1)+1) T_(l,m)). The exact endpoint formula is
```
log T_(l,m)= R_l log B_m + S_(l,m),
S_(l,m)=sum_(q>=1,l−2q>=3) R_(l−2q)e_(m+q).
```
When v=R_(l+1)−delta and l>=5, 2(delta+1)<=F_(l−1), the lower fold gives the exact normalized ratio
```
Z_(l,m)(R_(l+1)−delta)
 = (A_m/B_(m−1))^(2+2delta) Z_(l−2,m+1)(R_(l−1)−delta).
```
This follows by dividing the exact two lower folds for W and T (see record-law proof §5): their residual weighted W state has weights X'=B_m, A'=C_m, B'=1+B_m^2/A_m, precisely state m+1, and their forced factors have ratio A^(2+2delta) X^(F_(l−1)−1−2delta); division by the normalization leaves (A/X)^(2+2delta).

For n=s+u in the upper half, the initial U-fold residual is F_j−n−1=F_(j−2)−u=R_(j−2)−(u−1). The preceding endpoint's L fold gives T_(j−3,1), and the competitor U fold gives W_(j−3,1) of this residual. Since B_0=1,
```
a(s+u)/a(s)=Z_(j−3,1)(F_(j−2)−u).
```
This fixes the one-unit error in the original endpoint-spectrum equation (6): its right-hand argument was R_(j−2)−u. The correct delta is u−1, and each eligible lower step contributes (A_m/B_(m−1))^(2u). Iterating p times yields
```
log(a(s)/a(s+u))
 = 2u sum_(m=1)^p (log B_(m−1)−log A_m)
   −log Z_(L,p+1)(v).                               (1)
```
The corrected second-best proof follows: for j>=16, 2<=u<=6 the first three folds are valid and A_3/B_2=3/5 gives the old bound (3/5)^4; for u=1 the fourth fold is valid, and A_4/B_3=28/135<1/4 gives a count ratio <1/16. All other A_m/B_(m−1)<=1. Thus the upper-half scaled gap is >2 also at u=1 (log 16>2), and the earlier u>=7 comparison and lower-half argument are unchanged. The bounded-gap exclusion likewise uses the corrected exponent 2u>=2, which still forces arbitrary divergence. These repairs use the prior weighted endpoint dominance Z<=1; (T) itself does not.

## 2. State growth and terminal tropical limit

Write b_m=log B_m. From the rational state recursion,
```
b_(m+1)=2 b_m+c_m,  c_m=e_(m+1)−log A_m.
```
The exact state bounds in the pinned record-law proof give A_m,C_m<=2 and B_m>=1000 for m>=5, with B_(m+1)>=B_m^2/2. For m>=7, A_m−1=C_(m−2)^2/B_(m−2)<=4/B_(m−2), and e_(m+1)<=2/B_m^2. Consequently sum |c_m| and sum log A_m converge. Iteration gives the displayed kappa series; b_(m+1)>=2b_m−log2 from m=5 gives kappa>=(b_5−log2)/32>0. Moreover
```
b_m−kappa 2^m = −sum_(i>=m)2^(m−i−1)c_i,
sum_(m>=0)|b_m−kappa 2^m| <= sum_(i>=0)|c_i| < infinity.
```
Hence the sum in (1) is kappa(2^p−1)+O(1), with an absolute constant.

If p>=1, the last accepted step gives 2u<=F_(L+1), and termination gives F_(L−1)<=2u (including L=3,4). Thus v>=F_(L+1)/2, v<=6u, F_(L+2)<=10u. The terminal matching exists by ordinary largest-Fibonacci reflection and induction on size; every matching using sum F_L uses at most R_L such edges, and the number of available sum F_(L+2) edges is at most max(0,2v−F_(L+2)+1)=max(0,F_(L−1)−2u+1)<=1. In particular D<=2R_L+1 and C>=F_(L−1)+2u>2u.

The total number of allowed entries of the unweighted v-square matrix is at most sum_(F_i<=2v,i>=3) F_i<=6v (sum of Fibonacci numbers is F_(h+2)−1<=3F_h). The number of matchings is at most the product of row degrees, so AM−GM gives a(v)<=6^v. At state p+1 the terminal weights have log X=b_p, log B=b_(p+1)=2b_p+O(1), log A=O(1). Thus the logarithm of each matching weight equals b_p times its integer objective in D, up to O(v), uniformly. A maximizing matching provides the lower bound on W, while the 6^v matchings give the upper bound. This proves
```
log W_(L,p+1)(v)=kappa 2^p D(L,u)+O(u).
```
Also S_(L,p+1)=O(R_L)=O(u), since the e_i sum converges, so the exact denominator of Z has log
```
(F_(L−1)+1)b_p + R_L b_(p+1)+S_(L,p+1)
 = kappa 2^p (F_(L−1)+1+2R_L)+O(u).
```
Substitute in (1); F_(L−1)+1+2R_L=R_(L+2). The error from replacing 2^p−1 by 2^p is O(u), proving the first (T), with C<=12u. The second follows from the identity (s+u)(r(s)−r(s+u))=log(a(s)/a(s+u))+u r(s) and 0<=r(s)<=log6.

For u=o(R_j), the upper-half domain holds eventually, and for each fixed number of folds the domain 2u<=F_(l−1) holds eventually, so p→∞. Binet's formula and F_(L−1)<=2u<=F_(L+1) give phi^L=Theta(u), 2^p=Theta((R_j/u)^alpha), and s=Theta(R_j). The O(u) term is negligible relative to 2^p u. For fixed u, L stabilizes on each parity. At u=1, L=3 gives v=2 and D=0 (unique sum-3 permutation); L=4 gives v=4 and D=1 (the two permutations have sum multisets 5,5,5,5 and 2,5,5,8). This proves all assertions.

## 3. Reproduction, priority, and remaining frontier

[Independent exact checker](../sims/fibonacci_right_boundary_director.py) implements the folds independently with rational arithmetic, checking 184 corrected initial offsets, 227 corrected lower-fold identities (including delta=0), and the finite u=1 repair and tropical constants. Local PASS. It also compares illustrative floating logarithms of exact counts at four offsets and four larger scales; convergence to (T) is diagnostic only. The finite terminal objective can be computed in polynomial time as a maximum-weight assignment problem with forbidden non-Fibonacci entries; the diagnostic uses subset DP for the tiny terminal sizes. The proof relies on exact fold and state identities, not on this finite test. Original Hughes Conj.8 remains an author candidate awaiting A/B; no additional verified count. New direction: characterize D(L,u) explicitly for all terminal u and obtain the full scaled-size rate profile; the fractional cusp already determines the order and exact parity constants on its right boundary.
