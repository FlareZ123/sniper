# Cancellation of the mixed hyperplane denominator: sharper crossover upper bounds

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1. Independent review and external priority pending; no verified-count increment.

## Theorem

With U and U_ns as in [residual volume](residual-volume-upper-agent2.md) and [mixed-rank compression](mixed-rank-compression-upper-agent2.md),
```
limsup tau_n log n <= U-84/10000 = 1.27580692816...,
limsup tau_n^ns log n <= U_ns-618/100000 = 1.09883348377....
```
The latter holds in every residue and applies to the unrestricted crossover on n!=1 mod4. These supersede the earlier mixed-rank upper bounds 1.28030692816... and 1.10231348377.... The unrestricted and nonsingular subsequence lower bounds 1.2716121330... and 1.0914611314... are now within .004195 and .007373 respectively. All-order lower bounds are unchanged.

## 1. Exact denominator cancellation

Use the hypotheses and notation of [mixed-rank compression](mixed-rank-compression-upper-agent2.md), §§1–3. In particular write z=ca for the critical mixed threshold, h for the scalar slack, x,y for the largest positive and negative parts of the residual scaled logs. That proof showed that a fine cutoff epsilon with e=c epsilon satisfying
```
max(2x, h/(exp(z/2)-1)) < e < z/2,   e+y<z                 (1)
```
forces the retained template to have r=1,s0=1 and two or three canonical classes, by the symmetric weighted rank bound and exclusion of r=3,s0=0 by the extra mixed-pair Phi cost.

Recall the exact clique and mixed Schur pivots of §3:
```
2L-1,   P=[[d,2V Bbeta],[2V Bbeta,b]],
L,V^2>=n^(a-o(1)),  Bbeta=||beta||>=1,
|d|<=1, |b|=O(Bbeta^2), Bbeta^2=O(k),
k<=n^(epsilon+o(1)).
```
Their product of absolute eigenvalues is not merely >=n^(2a-o(1)), as used previously, but exactly Theta(L V^2 ||beta||^2). The integer hyperplane compression K_0 of M=B_C-2 alpha alpha^T to beta-perpendicular has pseudo-determinant >=1/||beta||^2 and nullity at most one. The preceding product comparison using the rank-two perturbation F of norm n^(epsilon-a+o(1)) and e+y<z gives
```
product of all residual R_0 magnitudes except its smallest
 >= ||beta||^(-2) n^(-y/c-o(1)).
```
This retains the actual denominator instead of replacing it by n^epsilon. There is at most one remaining factor with possible negative exponent; if q=2 or the hyperplane compression is nonsingular, none is needed. If the pseudo-determinant comparison omits the smallest K_0 singular value, that singular value tends to zero as proved previously, so the inequality still holds. The congruence preserves consecutive products up to 1+o(1), by bounded-rank near-identity shears. Unit twin differences contribute one.

Multiplication cancels ||beta||^2 completely. We obtain the improved determinant-volume inequality
```
liminf p log(product of all B magnitudes except its smallest)
 >= 2z-y.                                                (2)
```
This no longer charges either the finer cutoff exponent e or the positive residual exponent x.

## 2. Near-extremal scalar budgets with larger gaps

For the unrestricted case set Delta=.0084 and c=U-Delta. For the nonsingular case set Delta=.00618 and c=U_ns-Delta. Suppose infinitely many counterexamples at p=c/log n. The setup of mixed-rank compression §1 (canonical twin classes, isolate reduction, critical scale) is unchanged. Let z_0 denote the previous scalar optimizer, g(z)=4+3z-exp(z)-2exp(z/2) in the unrestricted case, and f_c(z)=c-3z-4+(1+exp(-2c))exp(z)+2exp(z/2) in the nonsingular case. Put h=g(z)-c or h=-f_c(z), respectively.

The global curvature estimate first gives 0<=h<=Delta-(3/4)(z-z_0)^2. The exact scalar checks imply z>.42 in the unrestricted case, z>.36 in the nonsingular case, and the same lower bounds for the respective z_0. On the interval between z and z_0 the magnitude of the unrestricted negative second derivative is >=exp(.42)+exp(.21)/2>2.1, and the nonsingular positive second derivative is >=(1+exp(-2*1.0989))exp(.36)+exp(.18)/2>2.1, since 1.0988<c<1.0989. Thus in both cases
```
0<=h<=Delta-A(z-z_0)^2,   A=1.05.                        (3)
```
Rank>=2 complex thresholds are still excluded: extra two-large-mode excess (exp(z/2)-1)^2>(.36/2)^2>Delta. The same three large magnitudes are forced by rank-one mixed thresholds. The residual Phi budget implies every residual scaled log has absolute value <.135, since Phi(-.135)>.0084. Here Phi(u)=exp(u)-1-u, and on this range
```
Phi(u)>=(1/2-.135/6)u^2=.4775 u^2.
```
Write K=.4775. In particular Phi(x)+Phi(-y)<=h and x^2/2<=h by the stronger positive-side Taylor bound. For the nonsingular case the transfer of residual exponents from D to B and deleted-product pairing are exactly as in mixed-rank compression §1: the scalar checks ensure a=z/c<.6, so a fixed simple threshold a' between a and .6 bounds full near-zero motion by o(n^(-.3)), negligible relative to residual magnitude n^(-.135/c+o(1)). The unique negative tiny B mode is therefore the smallest magnitude. In the unrestricted case the same residual budget is on B directly.

The cutoff (1) is still feasible. From (3),
```
h < z^2/32,
```
because the minimum over real z of z^2/32+A(z-z_0)^2 equals A z_0^2/(32A+1), strictly greater than Delta in each case by the rational certificate. Hence 2x<=sqrt(8h)<z/2. Also h/(exp(z/2)-1)<=2h/z<z/16. Choose e strictly between their maximum and z/2. Then e+y<z since y<.135<z/2. This verifies all hypotheses of the mixed-case compression for the enlarged range. No need to send e to its lower endpoint.

## 3. Charge the residual mode against its own budget

In the unrestricted case, write the smallest B scaled log as -cs, s>=1-a, and d=lim log|det B|/log n>=0. As in the preceding proof,
```
c d+Phi(-cs)-Phi(-c+z)+R+E <=h,
```
where R is the residual Phi sum and E is the excess of the three large modes beyond Phi(z)+2Phi(z/2). Now use R>=Phi(-y), E>=0. The scalar checks give c-z>.65, so the derivative of Phi(-u) for u>=c-z is at least 1-exp(-.65)>1/2.1. Thus
```
c[d+s-(1-a)] <= 2.1 (h-Phi(-y)).
```
The left side of (2) is c(d+s); combining gives
```
3z-c <= y+2.1(h-Phi(-y)).                                (4)
```

In the nonsingular case, the previous paired-product inequality gives ell >= the left side of (2), where ell is the scaled log product excluding the matched last negative B index in D. The nonsingular budget with J(t)=t+exp(-c-t)-1 gives
```
J(ell)-J(c-z)+R_D+E<=h,   ell>=c-z.
```
Here R_D>=Phi(-y) by residual exponent transfer, and J'(t)>=1-exp(-c)>1/2.1 for t>=c-z. Therefore ell-(c-z)<=2.1(h-Phi(-y)), and (2) again gives (4).

Let y_h>=0 be the unique root of Phi(-y_h)=h (zero for h=0). Since h<=.0084, y_h<.135. We have 0<=y<=y_h. The right side of (4), viewed as a function of y on this interval, is increasing: its derivative is 1-2.1(1-exp(-y)) >=1-2.1*.135>0. Its maximum at y=y_h is exactly y_h. Therefore
```
3z-c <= y_h <= sqrt(h/K),       K=.4775.                 (5)
```
Combining (3) and (5) with Cauchy–Schwarz yields
```
3z_0-c <= sqrt((9/A+1/K)Delta).
```
For c=U-.0084 the left side equals T-1+.0084, with T=(sqrt(13)-1)/2. For c=U_ns-.00618 the left side exceeds 3*.452-1.0989=.2571. Both strictly exceed the respective right sides, as certified by exact rational arithmetic. Contradictions establish both strict exclusions at the stated fixed c; the single-crossover theorem yields the limsup bounds.

## 4. Replay and remaining gap

[Exact scalar replay](../sims/verify_volume_cancellation_agent2.py) uses rational arithmetic and exponential Taylor intervals. It proves the nonsingular c bracket by F(1.10498)<0 and F(1.10508)>0, and z_0 in (.452,.453); the unrestricted bracket uses T in (1.3027,1.3028), z_0 in (.528,.530). It certifies the strengthened curvature, cutoff feasibility and final strict inequalities.

The determinant cancellation relies on the analytic mixed-rank compression already proved, not on finite graph sampling. The remaining penalty y can arise only in the q=3 and singular hyperplane-compression case. Thus to close the limsup gaps, the most direct next obligation is to control the unique residual factor in this case, e.g. by exploiting the exact three-class clique/independent balance and the localization of the near-zero eigenvector in the hyperplane kernel. A further obstruction outside the present near-optimal range is the cutoff condition h<z^2/32. This is not a full Q5.2 solution; independent review and external priority remain pending.
