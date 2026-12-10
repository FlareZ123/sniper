# Agent 13: prime-power, cyclic and high-valuation obstructions for the (3,5) cone

Author-level companion to Breen et al. Q1 and issue #4426, 2026-12-10. This strengthens the earlier [7-adic obstruction](q1-cone-rank-agent13.md); it does not assert that the residual profile is impossible. No new original-problem count. Independent review requested.

## 1. Setup and conclusions

Use the A94 reduction: a noncomplete locally uniform cone of maximum base degree at most six has, if irregular, only base degrees 3 and 5, with neighbor-degree multisets (3,3,5) and (3,3,5,5,5), respectively. Put |L|=4u, |H|=2u, u>=4. L induces disjoint simple cycles (no triangle); H induces a simple cubic graph J. Every L vertex has one private-pair parent in H, and each H vertex has two L children. Let R be the 4u by 2u incidence matrix of the parent map, A_L and A_J the two adjacency matrices. A denotes the 4-regular multigraph formed by contracting the stars (one H vertex and its two private L vertices) in the L-cycle graph.

The hub-grounded precision B, and its inverse P, satisfy
```
t=1/(6u), h=1/(17u), x=1/4, y=1/6, c=12/7,
c_L=12u/(9u-2), c_H=6u/(5u-1),
B = [ L0       -cR     ],
    [ -cR^T    H0      ],
L0=(c_L+40/7)I-2 A_L,
H0=(c_H+111/14)I-(3/2) A_J.
D(z)=(1-t-z)(z+t-h),
U(z,w)=(1-2t)(t-h/2)+(z-t)(w-t).
```
For a base vertex i of reciprocal cone degree z, P_ii=D(z); on every base edge ij, P_ij=U(z,w). The row equations at a low-degree vertex i, with two distinct low-degree neighbors a,b and parent j, force
```
T=P_ab=(3213u^3+11286u^2-5700u+616)/(17136u^2(9u-2)),
V=P_aj=P_bj=(153u^3+1023u^2-436u+44)/(1224u^2(9u-2)).
```
These follow from 4V=(c_L+40/7)U(x,y)-cD(y) and 2T=(c_L+40/7)U(x,x)-2D(x)-cV.

**Theorem.** Every surviving (3,5) profile satisfies all the following necessary conditions.

* For any prime p>=5, p!=7, and r=v_p(5u-1)>=1, define alpha=(-11+6 sqrt(2))/7, and let o be its multiplicative order modulo p^r in the unramified quadratic extension (or in Q_p if sqrt(2) exists). There are at least two distinct L cycles with lengths divisible by o. In particular o<=2u.
* For any prime p>=5, p!=7, and r=v_p(9u-2)>=1, put epsilon=1 for p=17 and 0 otherwise. The integral Schur complement K_H=H0-c^2 R^T L0^(-1)R has at least four elementary-divisor valuations >=3r+epsilon. In particular v_p(det K_H)>=4(3r+epsilon); the integer cubic quotient 93I-7A_J has at least four elementary divisors divisible by p^r.
* If r=v_7(u)>=1, the contracted-star quotient Q=2 Lap(A)+(3/2)Lap(J) modulo 7 has nullity >=4. Its integral Schur lift K0 (as in the earlier proof) has at least three elementary-divisor valuations >=r+1 and v_7(det K0)>=3r+4.
* There is no L cycle of length 4; for u>=7 there is no L cycle of length 5.

The first two conditions hold also at p=17 with the special valuations used below. They are necessary, not sufficient, and impose no unproved assertion about the multiplicative orders being generically maximal.

## 2. A prime dividing the H spoke denominator

Fix p>=5, p!=7 dividing 5u-1, r=v_p(5u-1). The integer u and 9u-2 are p-adic units: 5(9u-2)-9(5u-1)=-1. Work over the valuation ring O of Q_p (or an unramified extension containing sqrt(2)). The H diagonal c_H has valuation -r, so H0^(-1) is in p^r M(O) by factoring out c_H and using the geometric inverse expansion. Thus K_L=L0-c^2 R H0^(-1)R^T is integral, and
```
K_L == L_* = -(44/7)I-2 A_L  (mod p^r).
P_LL = K_L^(-1),
P_HH = H0^(-1)+c^2 H0^(-1)R^T K_L^(-1)R H0^(-1).
```
Here c_L at u=1/5 is -12. Set epsilon=1 if p=17 and 0 otherwise. U(y,y) at u=1/5 is -2/153. For p=17, multiply U by 17 before reduction; this has nonzero reduction at 1/5. For all other primes under consideration the ordinary value is a unit. Hence every H-H edge entry of P has valuation -epsilon. If e is the greatest elementary-divisor valuation of K_L, the second block identity forces e>=2r+epsilon.

Let X=p^e K_L^(-1), integral with nonzero reduction Z modulo p. Because K_L X=p^e I, the congruence L_* X=0 mod p^r holds. On an L cycle of length ell, each column of X satisfies the recurrence
```
7 z_(i-1)+22 z_i+7 z_(i+1)=0 (mod p^r).
```
Its two characteristic roots alpha and alpha^(-1) are distinct units modulo p (discriminant 288), so each solution has the form a alpha^i+b alpha^(-i), by the invertible initial-value matrix. Periodicity gives (alpha^ell-1)a=(alpha^(-ell)-1)b=0 modulo p^r. If o does not divide ell, both factors have valuation strictly below r, forcing both coefficients divisible by p. Consequently Z vanishes in the rows of every nonqualifying cycle. For any cycle C, Z_CC=0: the prescribed diagonal and consecutive entries of P_LL have valuation >=-epsilon, while e>epsilon, so each column indexed by C has two consecutive zero entries in Z on C. The recurrence modulo p then forces the whole column restricted to C to vanish. Symmetry gives the same row conclusion. Since Z is nonzero, at least two different cycles must qualify. Their total length is <=4u.

A useful further restriction: if low vertices i,j share a parent h, the block identity P_LH=c K_L^(-1)R H0^(-1) implies
```
p^(e-r) P_LH == nonzero scalar * ZR (mod p).
```
The entries indexed (i,h) and (i+1,h) are prescribed U(x,y) and V, respectively, and have valuation >=-epsilon. Since e-r>epsilon, (ZR) vanishes there. Subtract the identically zero same-cycle column Z_C(i),i; the recurrence forces Z_C(i),j=0. Symmetrically Z_C(j),i=0. In particular a rank-two leading cross-block between qualifying cycles forbids a shared private-pair parent across those cycles, since a nonzero modal solution with two consecutive zeros is zero and an invertible modal pairing has no zero column at an evaluation vector.

The order is computed exactly in (Z/p^r Z)[X]/(X^2-2) by modular powering; it divides (p-chi)p^(r-1), chi=Legendre(2,p), because the mod-p root has norm one and each successive p-power lift multiplies the order by at most p. In the split case the two components are inverse roots and have equal orders. The companion script gives, for example, u=4,p=19,o=10>8 and u=7,p=17,o=16>14. The simple o>2u test alone excludes 1101 integers 4<=u<=10000 (overlaps with previous obstructions allowed). This finite count is not a classification of the remaining orders.

## 3. A prime dividing the L spoke denominator

Now fix p>=5, p!=7 dividing 9u-2, with r=v_p(9u-2). Then u and 5u-1 are units. L0^(-1) is p^r-integral, and the integral Schur complement satisfies
```
K_H = H0-c^2 R^T L0^(-1)R
    == (3/14)(93I-7 A_J) (mod p^r),
P_LL=L0^(-1)+c^2 L0^(-1)R K_H^(-1)R^T L0^(-1).
```
Indeed c_H at 2/9 is 12. Let e_j be the elementary-divisor valuations of K_H. An integral symmetric nonsingular matrix over the odd-p valuation ring admits a diagonalization by integral invertible congruence with diagonal entries p^(e_j) times units: select a minimum-valuation entry, using a sum of basis vectors if it is off-diagonal (2 is a unit), split off the diagonal pivot, and induct. Its inverse is therefore a sum of symmetric rank-one terms with respective denominator valuations e_j.

Use epsilon=1 if p=17 and 0 otherwise. The displayed T formula gives (9u-2)T at u=2/9 equal to -7/102, so v_p(T)=-r-epsilon. D(x) and U(x,x) have valuations >=-epsilon. Therefore M=p^(r+epsilon-1) P_LL, restricted to any L cycle, has integral diagonal and consecutive entries, but every distance-two entry is nonintegral. In its Schur expansion all terms arising from e_j<=3r+epsilon-1 are integral, because each L0^(-1) supplies a factor p^r. By the cyclic rank lemma in the previous manuscript (integral Gram pairings in rank <=3 via intersecting invariant-lattice subtrees), at least four nonintegral rank-one summands are needed. This proves e_j>=3r+epsilon for at least four j. The determinant bound follows. Congruence modulo p^r preserves the numbers of elementary divisors of valuation >=j for j<=r (equivalently, the sizes of the kernels modulo p^j), so 93I-7A_J has at least four elementary divisors divisible by p^r. This is stronger than a single determinant-divisibility test and allows arbitrarily high poles.

## 4. The previously untreated class u=0 modulo 7

Fix r=v_7(u)>=1. Both c_L,c_H have valuation >=r. In the star basis of the earlier manuscript (one star-constant vector per H vertex followed by the private L unit vectors), the transformed precision has blocks
```
[ Qlift  F  ]
[ F^T    C  ],  C=(12/7)I+G,
Qlift=(2c_L+c_H)I+2 Lap(A)+(3/2)Lap(J),
```
where F,G are integral. C^(-1) is 7-integral. The integral Schur K0=Qlift-F C^(-1) F^T has residue Q=2 Lap(A)+(3/2)Lap(J). The block inverse and the integral star basis express P as an integral symmetric matrix plus the integral congruence of K0^(-1); its nonintegral summands have rank at most the number of positive elementary-divisor valuations of K0.

Write w for the all-ones vector on the full base, beta=11/(612u), and M=uP+beta ww^T. The following exact identities follow by substitution:
```
u D(x)+beta=(153u+32)/816,
u U(x,x)+beta=(51u+44)/816,
u T+beta=(1071u^2+3762u-976)/(5712(9u-2)).
```
For 7|u the first two are integral and the last has valuation -1 (numerator is a unit, denominator has precisely one factor of 7). The cyclic rank lemma thus applies to M on each L cycle. If K0 has N_>r elementary divisors of valuation >r, uP is integral plus symmetric rank <=N_>r, and beta ww^T has rank one. Necessarily N_>r>=3.

For the stronger ordinary nullity conclusion, write P=E+F0 with E integral and F0 symmetric of rank at most N_>0. The vector a=(Bw)/u is integral because Bw consists of the spoke conductances c_L,c_H. Set v=uF0 a. Since uP a=w, v=w-uE a is integral and congruent to w mod 7^r. Consequently beta(ww^T-vv^T) is integral, and M is integral plus uF0+beta vv^T, of rank at most N_>0 (the column v lies in the image of F0). Again the cyclic rank lemma yields N_>0>=4. In particular v_7(det K0)>=3(r+1)+1=3r+4. This covers the 7-divisible class that was not treated in the earlier manuscript.

## 5. Real short-cycle exclusions

For any subset C, P_CC^(-1) is the Kron reduction of B to C and has off-diagonal entries <=0: the eliminated principal block is positive definite with nonpositive off-diagonals and entrywise nonnegative inverse. Take C to be a whole L cycle, and put d=D(x), v=U(x,x), q=T.

For length 4, P_CC is circulant with first row (d,v,q,v). Its positive eigenvalues are d+2v+q, d-q (twice), d-2v+q. The opposite off-diagonal of its inverse has sign equal to that of 2v^2-q(d+q). This numerator has the expression
```
(1147041u^5-2216970u^4-143334u^3+817548u^2-259352u+23408)
/(4078368u^3(9u-2)^2).
```
After u=a+4, the coefficients of the numerator in descending powers of a are 1147041,20723850,147911706,520374660,900069160,609919056, all positive. Thus the forbidden positive precision entry occurs for all u>=4.

For length 5, P_CC has first row (d,v,q,q,v). Its distance-two inverse entry equals
```
-(v^2+vq-q^2-qd)/[(d+2v+2q)(v^2-3vq+vd+q^2+qd-d^2)].
```
The second denominator factor is minus the product of the two distinct-index nonconstant eigenvalues (counted once each), hence negative; the first factor is positive. The entry thus has the sign of
```
(1147041u^5-8334522u^4+2251080u^3+1367760u^2-585264u+56672)
/(16313472u^3(9u-2)^2).
```
After u=a+7 its numerator coefficients are 1147041,31811913,330934554,1532641602,2684735157,102231269, all positive. This excludes every length-five L cycle for u>=7. Neither argument uses a graph search.

## 6. Status and next steps

The exact symbolic and finite modular-order checks are supplied in the companion script. The valuation, recurrence, symmetric congruence and rank arguments are analytic; they are not claimed to be fully formalized in Lean. These restrictions leave high-nullity residuals and many admissible arithmetic orders. The next step is to couple the qualifying cycles through the private-pair map and to handle the small primes 2 and 3. No solution of the full (3,5) profile or external-priority promotion is asserted.
