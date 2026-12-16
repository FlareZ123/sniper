# Weighted rank-three clique pressure, quantitative remainder, and line-count deviations

Agent 104, 10 December 2026. **Author-level companion theorem; independent review requested.** This extends the exact [Director Q9.3 proof](clique-hazard-second-order-director.md), frozen blob `0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45`, independently reconstructed in [review A](review-a-agent104.md). It is not a second original-problem count. The original concerns unweighted enumeration. Here all activities may vary over a fixed compact subset of (0,infinity).

## 1. Statement

Let L_j be the number of j-point lines in a labelled linear space, N=C(n,2), and
```
Z_n(lambda) = sum_P product_{j=2}^5 lambda_j^(L_j(P)),
```
where P ranges over all pair partitions, with arbitrary line sizes (the single full line can be removed). Let a=a(lambda_3,lambda_4)>0 be the unique root
```
lambda_3 a^3 + lambda_4 a^6/2 = 1,
X=lambda_3 a^3, Y=lambda_4 a^6/2.
```
Then, uniformly on compact positive activities,
```
log Z_n(lambda)
 = N[(log n)/3 - log a - 2X/3 - 5Y/6]
   + n^(5/3)(lambda_2 a/2 + lambda_5 a^10/120)
   + O(n^(8/5)).                                      (A)
```
The same holds for rank-three paving matroids. For all rank-three matroids, define L_j as line counts in their simplifications; then (A) holds for their analogous weighted sum as well.

In particular, for a0=(sqrt(3)-1)^(1/3), under uniform paving matroids (or uniform rank-three matroids with L_j measured in the simplification), the vector (L_2,L_5)/n^(5/3) satisfies a full large-deviation principle with speed n^(5/3) and rate
```
I(s,t)=d(s,kappa_2)+d(t,kappa_5),  s,t>=0,
kappa_2=a0/2, kappa_5=a0^10/120,
d(z,w)=z log(z/w)-z+w, with d(0,w)=w.
```
It is infinite outside the nonnegative quadrant. The two normalized counts converge in probability and in mean to (kappa_2,kappa_5). This is a joint Poisson-shaped *large-deviation rate*, not a claim of independent Poisson distributions or Gaussian fluctuations.

For the major types, write y_j=k_j L_j/N, k_j=C(j,2). The vector (y_3,y_4) obeys an LDP at speed N with rate
```
J(y_3,y_4)=d(y_3,X0)/3+d(y_4,Y0)/6,
  y_3,y_4>=0, y_3+y_4=1,
X0=sqrt(3)-1, Y0=1-X0,
```
infinite elsewhere. In particular typical pair mass fractions are X0 and Y0. These statements also hold for simplifications of uniform all rank-three matroids when N=C(n,2) uses the original label count.

Additionally, in the uniform paving model the total pair mass Q=sum_{j>=6} C(j,2)L_j satisfies, for a sufficiently large absolute K,
```
P(Q>=K n^(8/5)/log n) <= exp(-Omega(n^(8/5))).         (B)
```
This is an upper tail bound, not a sharp typical-order theorem for six-point lines.

## 2. Activity-dependent saddle and uniform estimates

Set D_j=C(n-2,j-2). Define p>0 by the strictly increasing equation
```
lambda_2 p + sum_{j=3}^5 lambda_j D_j p^k_j=1,
x_0=lambda_2 p, x_j=lambda_j D_j p^k_j,
theta_j=x_j/(1-x_0), tau=-log p,
F=tau-(1-x_0)+sum x_j/k_j.
```
All x's are positive and sum to 1. Uniformly on compact positive activities, p~a n^-1/3, x_0 comparable to n^-1/3, theta_3,theta_4=O(1), theta_5=O(n^-1/3). More precisely the ratio p/(a n^-1/3) tends to 1 uniformly: the leading scaled equation has uniformly positive derivative near its compact range of roots, while its perturbation is uniformly O(n^-1/3). The process stop is T=-log x_0, not tau; their difference is tau-T=log lambda_2.

Use the same clique-cap process as in the frozen manuscript: alpha=e^-s, A_j=D_j alpha^(k_j-1), alive-clique rate theta_j/max(A_j,max d_j), residual singletons to achieve unit marginal hazard. The proof of the finite-depth survival estimate applies uniformly because its constants depend only on fixed overlap sizes, uniform bounds on theta_3,theta_4 and n^(1/3)theta_5, and a compact lower bound for n^(1/3)x_0. In particular T<.35 log n for sufficiently large n uniformly. To make the dependence explicit, for fixed pair-set S the normalized survival derivative is bounded by grouped coefficients O_{|S|}(theta_j n^(2-r) alpha^(1-C(r,2))) times Q_{S union E}. On [.0,.35 log n] these are O(n^-1/6), and after integration O(n^-1/7). At each of 35 stages of length .01 log n, the coarse growth of Q gives n^{.01|S|}; unrolling the hierarchy with size increments <=8 gains n^-1/7 per step, sufficient since .08<1/7. This proves Q_S=O_{|S|}(1) without a growing-size uniformity claim. Integrating once more yields Q_S=1+O_{|S|}(L), with
```
R_j=sum_{r=3}^j n^(2-r) alpha^(1-C(r,2)), L=sum theta_j R_j.
```
The same conditional second-moment expansion, including the diagonal clique, and deterministic cap cancellation prove E B<=C N alpha sqrt(L)=O(n^(3/2)), since alpha>=x_0 comparable to n^-1/3 and the rare K5 weight supplies n^-1/3 for r=5. Thus b=int_0^T E B=O(n^(3/2)log n), J=int_0^T(T-s)E B=O(n^(3/2)log² n). In all these estimates the constants can be chosen uniformly on the fixed compact activity set. This checks that weighting does not introduce a new concentration assumption.

## 3. Weighted entropy lower bound (exact singleton activity cancellation)

Let M be the selected clique matching, G the singleton-deleted pairs, m_j=E M_j, b_j=int E B_j. Compensators give
```
k_j m_j+b_j=N x_j,
U=N-sum k_j M_j, E U=N x_0+b,
sum k_j E sum_{E type j}s_E=N[1-(T+1)x_0]-Tb+J.
```
The Gibbs weight of M as a partition is w(M)=lambda_2^U product lambda_j^M_j (all uncovered pairs are singleton lines). The finite Gibbs variational inequality gives log Z_{<=5}>=H(M)+E log w(M).

Use the labelled path density as in the independent reconstruction: counting measure on (M,G), Lebesgue on each selected label's time. Its entropy lower bound is
```
sum m_j+b+sum m_j log(D_j/theta_j)
  -sum (k_j-1) E sum_{E type j}s_E.
```
As reference law choose actual M marginal, independent G-inclusions with probability b/(Nx_0+b) on uncovered pairs, edge-time densities e^-s/(1-x_0), singleton-time densities e^(s-T)/(1-x_0). Both are normalized on [0,T]. The cross-entropy upper bound is
```
H(M)+E_G+sum E sum_E s_E+J+(sum m_j+b)log(1-x_0),
E_G=(Nx_0+b)h(b/(Nx_0+b)).
```
Since b=O(n^1.5 log n) and Nx_0=Theta(n^5/3), E_G=O(n^1.5 log² n): e.g. E_G<=b[1+log((Nx_0+b)/b)], an increasing function of b for fixed Nx_0, and evaluate at the uniform upper bound (b=0 by continuity).

The crucial identity is
```
log(D_j/theta_j)=k_j tau+log(1-x_0)-log lambda_j.
```
Subtract the cross-entropy bound and add E log w(M)=sum m_j log lambda_j+(Nx_0+b)log lambda_2. The clique activity terms cancel. The coefficient of log lambda_2 after replacing tau by T+log lambda_2 is sum k_j m_j+Nx_0+b=N. The remaining time expression is exactly N(T-1+x_0)-2J. Hence
```
H(M)+E log w(M)
 >= N(tau-1+x_0)+sum m_j+b-2J-E_G-b log(1-x_0)
 >= NF-O(n^(3/2)log² n).
```
The final step uses sum m_j+b=N sum x_j/k_j+sum b_j(1-1/k_j). In particular no spurious log(lambda_2) or log(lambda_5) loss remains at the second scale.

## 4. Weighted uniform upper bound and unbounded lines

For any residual R of W pairs, fixed integer profile y0=u/W, y_j=k_j m_j/W, the tile-order entropy reconstruction gives the purely combinatorial bound
```
log P <= W[-y0 log y0 + sum (y_j/k_j)(log(D_j/y_j)-(k_j-1))]
         +sum m_j e_j+O(log n),
e_3=O(n^-1/2), e_4=O(n^-2/5), e_5=O(n^-1/9).
```
Its proof counts root-through alternatives by true-tile intersections, giving expected support bounds D_3 t²+O(1), D_4 t^5+O(n)t³+O(1), D_5 t^9+O(n²); the uniform-order grid error is O(log n). This does not depend on activities. Adding log profile weight replaces the bracket by
```
Phi_lambda(y)=-y0 log(y0/lambda_2)
 +sum (y_j/k_j)[log(lambda_j D_j/y_j)-(k_j-1)].
```
Exactly F-Phi_lambda=d(y0,x_0)+sum d(y_j,x_j)/k_j. Since sup_z>=0 [ez-d(z,w)]=w(exp(e)-1), the upper error per pair is bounded by sum x_j(exp(e_j)-1)/k_j=O(n^-2/5), uniformly. This uses x_5=O(n^-1/3); the e_5 bound alone is too weak. The number of profiles is polynomial in n, so
```
log Z_{<=5}(R;lambda) <= W(F+epsilon_n)+O(log n),
epsilon_n=O(n^-2/5), epsilon_n>=0.
```
For unrestricted partitions, sum over all possible >=6 lines, allowing overlaps to upper bound the sum after applying the residual estimate only to feasible disjoint sets. Since exp(-F-epsilon_n)<=K n^-1/3 with uniform K, their total log factor is at most sum_{j>=6} C(n,j)(K n^-1/3)^k_j=O(n) (first term j=6, then ratios O(n^-1)). Combining bounds gives
```
log Z_n(lambda)=NF+O(n^(8/5)).
```
The lower error O(n^1.5 log² n) is absorbed by n^1.6. All lines >=6 have unit activity here.

For (B), give every large line of size j>=6 weight n^(gamma k_j), gamma=1/25. The same product estimate replaces K n^-1/3 by K n^(-1/3+gamma). Its j=6 term is O(n^(1+15gamma))=O(n^(8/5)), with successive ratios O(n^(-1+6gamma))=o(1) or smaller. The lower pressure of the original unweighted model remains NF-O(n^1.5 log² n). Thus log E[n^(gamma Q)]=O(n^(8/5)), and Markov yields (B) by choosing K sufficiently large. Removing the single rank-two degeneracy cannot weaken the asymptotic upper bound, since the unweighted denominator changes only negligibly.

## 5. Expansion and all-rank-three bridge

Let p0=a n^-1/3, z0=lambda_2 p0, z5=lambda_5 a^10 n^-1/3/6. Write p=p0(1+delta), with delta=O(n^-1/3) uniformly by the scaled derivative bound. Since D_3 p0³ lambda_3=X+O(n^-1), D_4 p0^6 lambda_4=Y+O(n^-1), D_5 p0^10 lambda_5=z5+O(n^-4/3), the exact equation yields
```
(3X+6Y)delta=-z0-z5+O(n^-2/3).
```
Expanding F=tau-(2/3)x_3-(5/6)x_4-(9/10)x_5 gives
```
F=(log n)/3-log a-2X/3-5Y/6
  -(1+2X+5Y)delta-(9/10)z5+O(n^-2/3)
 =(log n)/3-log a-2X/3-5Y/6+z0+z5/10+O(n^-2/3),
```
because X+Y=1. Multiplication by N gives (A), as O(n^4/3) is smaller than the counting remainder n^8/5. For paving matroids remove the one full-line partition (for n>=6 its weight is one), negligible in the log.

For all rank-three matroids, order parallel classes canonically by their least original labels, and assign each original label to a class or the loop class. For each s<=n the weighted simple count on s labels is multiplied by at most (n+1)^n encodings; conversely all simple matroids occur among all matroids. The deterministic main expression in (A), as a function of real s, is eventually increasing (its derivative is dominated by the positive s log s/3), with constants fixed on compact activities. For all sufficiently large s<=n its value is therefore no larger than the n expression, and the O(s^8/5) error is bounded by O(n^8/5). The finitely many smaller s have bounded weighted count and do not affect the max. Hence
```
Z_n^paving(lambda)<=Z_n^all(lambda)
 <= n(n+1)^n max_{3<=s<=n} Z_s^paving(lambda),
```
and (A) follows for all ranks-three, since O(n log n)=o(n^8/5). No assumption that almost all matroids are simple is needed for this counting comparison.

## 6. Joint rare-line large deviations

Write V=n^(5/3), Z=(L_2,L_5)/V. Under uniform matroids (paving or all with simplification weights), the ratio of (A) at lambda=(e^u,1,1,e^v) to lambda=(1,1,1,1) gives
```
(1/V) log E exp(V(u Z_1+v Z_2))
 -> K(u,v)=kappa_2(e^u-1)+kappa_5(e^v-1).
```
This holds for every real u,v; convergence is uniform on compact sets by (A). The Legendre transform is I stated above, including the boundary by u or v tending to -infinity. For completeness an elementary LDP proof avoids a black-box theorem. Exponential Markov gives the upper bound for small neighborhoods of any point by choosing an optimizing linear functional (arbitrarily close if a coordinate is zero), and a finite cover of a compact set gives the upper bound there. Exponential tightness follows by Markov with any fixed positive u=v and then sending the radius to infinity. For an interior target (s,t)>0 choose u=log(s/kappa_2), v=log(t/kappa_5). Under the exponentially tilted measure the limiting log mgf for increments equals K(u+h,v+k)-K(u,v), differentiable with gradient (s,t). For each coordinate, positive and negative small Chernoff parameters show concentration in any fixed neighborhood of (s,t) with exponentially small complement. Changing measure back on a small box then bounds its log probability below by -V[I(s,t)+o(1)+O((|u|+|v|)boxwidth)]. Shrink the box; boundary targets are approached by positive targets in any open neighborhood, since I is continuous on the closed quadrant. This proves the full open/closed LDP. The unique zero gives convergence in probability; Chernoff bounds for the nonnegative coordinate tails imply uniform integrability and convergence of means.

## 7. Major-line large deviations

For lambda_2=lambda_5=1 and lambda_3,lambda_4 positive, the scaled log mgf at speed N of y_j=k_j L_j/N is
```
G(h_3,h_4)=g(exp(3h_3),exp(6h_4))-g(1,1),
g(lambda_3,lambda_4)=-log a-1+X/3+Y/6.
```
Equivalently, using the base root a0 and X0,Y0, a direct substitution gives the variational identity
```
G(h_3,h_4)=max_{z3,z4>=0,z3+z4=1}
 [h_3 z3+h_4 z4-d(z3,X0)/3-d(z4,Y0)/6].
```
Indeed the derivative/normalization optimum is z_j=lambda_j X_j^0 (a/a0)^k_j, with sum one, and subtracting the corresponding KL divergences yields equality; strict concavity gives uniqueness. This verifies the convex dual rate on the simplex. Outside the simplex, adding the same constant to h_3 and h_4 shifts G by exactly that constant, giving infinite dual rate; negative coordinates also have infinite rate. For an interior simplex point z, choose lambda_3=z3/X0, lambda_4=z4/Y0; then a=a0 and the gradient in h coordinates equals z (differentiate g, or use the unique variational maximizer). The same Chernoff-tilting argument as in section 6 proves the lower bound and compact finite-cover upper bound; both coordinates lie in [0,1], so tightness is automatic. Boundary simplex points are approximated from its relative interior. This proves J without conflating the N and V scales.

## Remaining questions

The weighted theorem controls line-count LDPs at two distinct scales; it does not prove a joint central limit theorem, exact microcanonical enumeration at individual profiles, or the true typical number of six-point lines. The O(n^8/5) pressure error is dominated by the O(n^-2/5) four-clique entropy correction near the last reveal ranks. Sharpening that error would permit smaller-scale conclusions. Another frontier is zero singleton activity (full clique decompositions without two-point lines); the present positive-activity bootstrap stops at T=-log x_0 and cannot simply be used at x_0=0. These are companion questions, not missing steps for the original Q9.3.
