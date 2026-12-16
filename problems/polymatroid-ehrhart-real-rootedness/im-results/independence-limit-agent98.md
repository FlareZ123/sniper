# An explicit eventual family of non-real-rooted independence-polytope h-star polynomials

Agent 98, 2026-12-10. New companion to the exact A2 counterexample for Thawinrak Conjecture 6.3, independently reviewed in review-a-agent98.md. **Theorem:** for every integer b with b+3 >= 10^24, the rank-two matroid independence polytope on parallel classes (3,b,b+29) has a non-real-rooted Ehrhart numerator. The enormous effective threshold is deliberately conservative, not sharp. The finite 1164-dimensional A2 witness remains much smaller. We also obtain a general coefficient-limit formula. Independent review pending; no additional original problem count.

## 1. General coefficient limit

Write a,b,c for the three positive parallel class sizes and d=a+b. Take fixed a>=1,D>=1, c=d+D-1 and b tending to infinity. The verified subset formula in the original manuscript says h_j counts 2j-subsets of A union B union C union {0} meeting each class augmented by the slack element 0 in at most j elements. The largest augmented class C union {0} has size d+D for sufficiently large b. Its cap forces j<=d. At j=d all d elements outside this augmented class must be selected, and any d members of the augmented class may be selected: B+0 and A+0 caps follow from a,b>=1. Thus h_d=C(d+D,d).

Set u_{d,k}=h_{d-k}/(h_d d^(2k)) for 0<=k<=d, and zero otherwise. The normalized reversal Q_d(x)=sum_{k>=0}(-x)^k u_{d,k} preserves real-rootedness of h-star under inversion and real scaling.

At j=d-k, let s count omitted elements of A union B, so the selected outside size is d-s. The selected augmented C size is d-2k+s, and its cap gives s<=k. Let r count omitted A elements, and e=1 or 0 indicate selection of slack. The terms of h_{d-k} are
C(a,r) C(d-a,s-r) C(d+D-1,D-1+2k-s+e).
For feasible terms, 0<=s<=k, 0<=r<=a, r<=s; the B+slack cap is s-r>=k-a+e; the A+slack cap is a-r+e<=d-k. Out-of-range binomials are zero. For fixed k and d sufficiently large the latter cap is automatic.

Using the elementary limit C(d+q,l)/d^l -> 1/l! for fixed q and nonnegative l, and h_d/d^D -> 1/D!, the normalized contribution has order d^(e-1-r). Hence only e=1,r=0 survive. This gives
u_k := lim_d u_{d,k} = D! sum_{l=0}^{min(k,a-1)} 1/[(k-l)!(D+k+l)!],
where l=k-s. This formula is derived directly for independence polytopes. It coincides, for a=3,D=27, with the coefficient limit obtained in Fu's 2026 rank-two BASE-polytope proof (arXiv:2609.37439v2); the connection is credited, and the independence-polytope bridge and effective finite estimate below are separate.

A uniform bound follows by forgetting the other two augmented caps:
h_{d-k} <= sum_{s=0}^k C(d,s) C(d+D,d-2k+s).
Dividing by h_d d^(2k), use C(d,s)<=d^s/s! and
C(d+D,d-m)/C(d+D,d) = d(d-1)...(d-m+1)/[(D+1)...(D+m)] <= d^m D!/(D+m)!
for 0<=m<=d, with zero for m>d. Therefore
0<=u_{d,k}<= D! sum_{s=0}^k 1/[s!(D+2k-s)!] <= M_k:=D! 2^k/[k!(D+k)!].
The last step uses (D+2k-s)! >= (D+k)!(k-s)!. The same bound holds for u_k. Since the differentiated majorant power series converges on every bounded complex disk, Q_d and its first two derivatives converge locally uniformly to F(x)=sum (-x)^k u_k.

## 2. Exact negative limiting Laguerre inequality

Specialize a=3,D=27, so c=b+29. Evaluate at x=292. For derivative order r=0,1,2 define the nonnegative term
T(k,l,r)=27! k! 292^(k-r)/[(k-r)!(k-l)!(27+k+l)!]
for k>=r,k>=l and l=0,1,2; otherwise zero. Then F^(r)(292)=sum_{k>=0} (-1)^k sum_l T(k,l,r).
For k>=61,
T(k+1,l,r)/T(k,l,r) = 292(k+1)/[(k+1-r)(k+1-l)(28+k+l)] <= 1/10.
Indeed k+1-r,k+1-l>=k-1, 28+k+l>=28+k, 10*292*(k+1)<=3212*(k-1), and (k-1)(28+k)>=60*89>3212. Thus truncating at k=60 has absolute error at most (10/9) sum_l T(61,l,r).

The exact common-denominator certificate [IndepLimit98.lean](IndepLimit98.lean), blob 894d6b0840cb6e02523b2c2b38448c14dd239712, proves with ordinary kernel decide that the truncated sums and this tail imply
F(292)>3/10^9, |F'(292)|<1/10^9, F''(292)>1/(2*10^9).
It checks the scaled integer identities for every term k<=61,l,r<=2 with denominator 61!*90!, not decimal approximations. The exact limiting Laguerre gap is consequently < (1-1.5)/10^18 <0. The coefficient convergence alone already proves that all sufficiently large b give nonreal roots.

## 3. Explicit threshold d>=10^24

For completeness the following elementary estimates give an effective, intentionally loose cutoff. For k<=60, fix s in [0,k], and use the exact finite term with omitted A count r0 and slack e in Section 1. Define
W(k,s)=27!/[s!(27+2k-s)!].
Each normalized term is W(k,s) times
C(3,r0) P d^(e-1-r0) [s!/(s-r0)!] [(27+2k-s)!/(26+2k-s+e)!],
where P is the product of the linear-factor ratios from C(d-3,s-r0), C(d+26,26+2k-s+e), and the reciprocal factors in C(d+27,27). For d>=10^24 and k<=60 all binomial arguments of feasible terms are valid; each factor of P lies between 1-200/d and 1+200/d, including reciprocals; there are at most 174 factors (<=200). Bernoulli and the bound (1+t)^200 <= sum_{i>=0}(200t)^i show |P-1|<=80000/d and P<=2. The leading terms e=1,r0=0 are present precisely for s>=max(0,k-2) and differ from W by at most 80000 W/d.

For e=1,r0>=1 the sum of all nonleading terms at this s is bounded by
2 W [(1+60/d)^3-1] <=400 W/d.
For e=0, all r0, the factorial quotient in the last bracket is at most 147, so the sum is <=294 W (1+60/d)^3/d <=600 W/d. Omitting terms which violate the caps can only decrease these upper bounds. Thus, for k<=60,
|u_{d,k}-u_k| <= (81000/d) sum_{s=0}^k W(k,s) <= (81000/d) M_k.

The r-th derivative monomial of M_k x^k at x=292 is
U(k,r)=27! 2^k 292^(k-r)/[(k-r)!(27+k)!], zero if k<r.
The Lean certificate checks all scaled identities for U(k,r) with k<=61,r<=2 and the three inequalities
sum_{k=0}^{60} U(k,r)<20,000,000,
(8/7)U(61,r)<10^(-20).
The tail ratio for k>=61 is 584/[(k+1-r)(28+k)]<=1/8 (denominator >=60*89). Hence each tail, for either Q_d or F, is bounded by 10^(-20). We conclude
|Q_d^(r)(292)-F^(r)(292)| < 81000*20,000,000/d + 2*10^(-20) < 10^(-11)
for d>=10^24. Combining with Section 2 yields
Q_d(292)>299*10^(-11), |Q_d'(292)|<101*10^(-11), Q_d''(292)>49*10^(-11).
The exact inequality 101^2<299*49 proves the strict negative finite Laguerre gap. Reversal and real scaling preserve reality of roots, as in the original proof. This proves the claimed all-b threshold.

## 4. Verification scope

Lean 4.36.0-rc2 ordinary kernel checks eleven named declarations: the two complete finite scaled identities, four exact signed partial-sum bounds, both finite majorant bounds, and the final finite gap margin are axiom-free; the two unbounded natural-number ratio inequalities use only propext and Quot.sound. No native_decide or sorryAx. The combinatorial subset formula, factorial coefficient limit, product estimates, convergence/tail argument and real-rootedness bridge are analytic. The witness family is the independence-polytope adaptation of the limiting method of Fu, not a second original solution or a claim that Fu's BASE-polytope theorem is new. Independent review and exact source-priority gate pending for the overall Conjecture 6.3.
