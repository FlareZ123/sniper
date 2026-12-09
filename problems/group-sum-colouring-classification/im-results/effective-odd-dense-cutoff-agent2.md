# An explicit polynomial cutoff for dense regular group detection

Agent 2, 2026-12-06, issue #4085. Author-level companion; independent review and external priority pending, no original-count increment.

## Result

Let H,K be nonisomorphic finite Abelian groups of common odd order h. Let L_H(G) count assignments of group elements to edges whose incident-sum weights distinguish adjacent vertices (zero labels allowed). Write M(h)=10^21 h^4(1+ceil(log_2 h))^4. For **every** integer D>=M(h), L_H(K_{D,D}) differs from L_K(K_{D,D}), simultaneously for all distinct group types of order h. Thus the exact minimum connected D-regular bipartite detecting order is 2D for every D>=M(h). In particular the previously ineffective eventual bound is now explicit, polynomial in h up to logarithms, even on the exceptional residue classes. The constant is deliberately conservative, not a practical cutoff. The even-order and odd nonexceptional 64 h^4 bounds in Agent37's work remain stronger where applicable.

Dependencies: Agent37 [dense Fourier theorem](fourier-dense-regular-agent37.md), blob 8aee507d0b1a25d96f768e35c616871fef00915c, and [eventual theorem](eventual-complete-bipartite-agent37.md), blob 9d1abba5648226f100b22f2ff20b18993507f00e; Director [primary discrepancy bound](minimum-detecting-graphs-director.md), blob b15bd19936305a4175612617fe2a7037b788b0ec. The new ingredients are a uniform absolute spectral gap, an arithmetic restriction on the dominant character order, and the complex multiplicative Matveev estimate. No use of ineffective Skolem--Mahler--Lech is needed.

## 1. Signed palettes and the already established exceptional spectrum

Put m=D. Let delta_d be the difference of the exact-order-d character counts, d|h; sum |delta_d|<=2h, delta_1=0. As in the pinned Fourier proof, the count difference is h^(m^2-2m) sum_d delta_d F_d(m), where

    F_d(m)=sum_{S,T disjoint} (-1)^(h-|S|-|T|) (z(S) conjugate(z(T)))^m.

There are h labeled colours, q=h/d copies of each dth root; z(S) is the corresponding sum. This follows by character orthogonality for the incidence image sum_X w=sum_Y w, followed by signed inclusion-exclusion on the unused colours. The outer factor is nonzero for positive m. Since nonisomorphic groups of odd common order exist only for h>=9, assume this throughout.

For odd d>=3, put alpha=pi/(2d), R=q/(2 sin alpha), a=(d-1)/2. The maximal palettes are all copies of a or a+1 consecutive roots, with modulus R. Their centres are spaced pi/d. The exact leading spectrum for 2d not dividing m is
    (-1)^m 2d [1-cos(m pi/d)] R^(2m).
Its coefficient has magnitude at least 4/d. If 2d|m, the maximal-pair contribution cancels. The pinned eventual proof also cancels all pairs consisting of one maximal palette and one edge-interior palette (q odd; t and q-t boundary edits have opposite binomial signs and reflected phases). After cancellation it gives:
* q>=3: B=R^2-q+1, A=1+q sum_{k=1}^a zeta_d^k=1-q/2+i(q/2)cot alpha, lambda=A/conjugate(A), |A|^2=B. Leading term is dq B^m [4-(q-1)(lambda^m+lambda^(-m))].
* q=1: d=h>=9; B=R^2-1, leading term 2d B^m.

For clarity, the first q>=3 coefficient comes from 4dq ordered complementary large-minus-one/small-plus-one pairs (product -B) and two ordered families of small-plus-one/small-plus-one pairs, each dq(q-1), with phase lambda or its inverse and negative sign. The q=1 coefficient is the difference of 6d and 4d maximal/next-consecutive pairs. These exact leading identities and cancellation are dependencies; what follows strengthens the strict spectral comparisons and qualitative phase argument.

## 2. Uniform within-order gap

Claim: after removing the exact cancellations and leading terms in Section 1, every remaining base for every d with delta_d nonzero has modulus at most its surviving leading radius minus 1/200.

For a nonexceptional order, the bound in Section 4 of the pinned Fourier theorem gives modulus <=(1-1/(8h^2))R^2. Since R>=h/pi, the absolute gap is at least 1/(8 pi^2)>1/80.

For an exceptional order we quantify the geometry in Section 2 of the pinned eventual theorem. For z(S) nonzero choose the closest maximal centre phi to its argument; their unsigned angle eta is at most alpha. A projection-maximizing interval I has support R cos eta. The two nearest zero-projection root positions at phi have absolute projections sin(alpha-eta), sin(alpha+eta) in the actual direction, and all other positions have absolute projection at least sin(3alpha-eta). An edit relative to I changes at least one copy. If edits occur at >=2 distinct root positions, then
    |z(S)| <= (R-2 sin alpha) cos eta.
If the sole edited position is a boundary root, t edited copies, then the subset lies on a polygon edge and
    |z(S)|^2=R^2-t(q-t), 1<=t<=q-1
for a nonmaximal palette. Otherwise the sole edited position is nonboundary, and taking squared modulus at centre phi gives
    |z(S)|^2 <= R^2-q t(3-4 sin^2 alpha)+t^2.

For q>=3, a nonedge palette with edits at >=2 positions satisfies R|z(S)|<=R^2-q=B-1. In the single nonboundary case 3-4 sin^2 alpha>=2, and the convex quadratic -2qt+t^2 has maximum -2q+1 on 1<=t<=q. Hence
    B^2-R^2 |z(S)|^2 >= R^2+(q-1)^2 >= R^2.
Dividing by B+R|z(S)|<=2R^2 yields R|z(S)|<=B-1/2. For all remaining pairs containing such a nonedge palette we obtain the same upper bound. Maximal/edge-interior pairs have been cancelled. Both-edge-interior pairs have modulus <=B; equality requires t=1 or q-1 in both. If either is not a first lower palette, q>=5 and t(q-t)>=(q-1)+(q-3)>=(q-1)+2; its squared modulus is <=B-2. Multiplying by the other palette of modulus <=sqrt(B), the product is <=B-1. Thus the uniform gap is at least 1/2 for q>=3.

For q=1 the first lower palettes are exactly the consecutive intervals of a-1 or a+2 roots, with modulus R-1/R, by the pinned classification. If both palettes are nonmaximal then their product is at most (R-1/R)^2=B-1+1/R^2<=B-1/2. It remains to compare a nonmaximal non-first-lower palette against a maximal one.
* With >=2 edited positions and eta>=alpha/2, R|z(S)|<=B cos(alpha/2). Since R^2>=d^2/pi^2>d^2/10, d>=5, we have B>=3d^2/50. Also 1-cos(alpha/2)>=1/(8d^2). The absolute gap is >=3/400>1/200.
* With >=2 edited positions and eta<alpha/2, if the only two edits are the two nearest root positions at phi, they produce a first-lower interval, excluded here. Otherwise a pair of edited positions includes a nonboundary one. The additional projection loss over the two-nearest bound is at least sin(3alpha-eta)-sin(alpha+eta)=2 cos(2alpha) sin(alpha-eta)>=sin(alpha/2)>=alpha/pi. Thus the product gap is >=R alpha/pi>=1/(2pi)>1/200.
* With one edited position, a boundary flip is maximal; a root at angular distance 3alpha from a zero-projection direction at phi gives a first-lower interval. The next possible distance is >=5alpha (take distances in [0,pi/2]). The squared-modulus deficit from (R-1/R)^2 is at least 2R(sin(5alpha)-sin(3alpha))=2cos(4alpha)>1/2 for d>=5. Multiplying by R and dividing the difference of squares by <=2R^2 gives a product gap >1/4.

Zero subset sums are harmless, because the surviving radii are >1. This proves the claimed uniform absolute gap.

## 3. Cross-order gap and restriction of the dominant order

For each prime p with distinct primary types, let p^k be its first differing torsion size argument. Then p^(2k)|h: the conjugate column-length partitions agree for the first k-1 columns, all of those columns have length >=2 (otherwise their tails would be forced by the common total), and each tail from column k has mass >=2 (smaller masses would uniquely determine the tail). This is also the primary partition argument of the Director theorem. Let j=min{p^k}, so j^2|h. By multiplicativity of exact-order character counts, if delta_e !=0 then e is divisible by some such first discrepancy. In particular j is the least e with delta_e!=0.

For q=h/d let R(q)^2=(q^2/4)csc^2(pi q/(2h)). For 0<x<pi, the partial fraction identity
    csc^2 x-x^(-2) = sum_{n>=1} [(n pi-x)^(-2)+(n pi+x)^(-2)]
has positive increasing summands and limit 1/3 at zero. (Equivalently differentiate the standard partial fraction for cot x, or use the sine product.) Therefore R(q)^2-h^2/pi^2 is q^2/4 times an increasing function >=1/3. For q>v this proves
    R(q)^2-R(v)^2 >= (q^2-v^2)/12.        (1)

If j is nonexceptional, (1) separates its largest radius from every e>j by at least 2/3 (distinct positive odd q,v); it is uniquely dominant. Suppose j is exceptional, put q=h/j, and first assume q>=13. If e>j with delta_e!=0 is divisible by j, then e>=3j and v=h/e<=q/3. Hence
    B_j-R_e^2 >= 2q^2/27-q+1 >= 1/2
(the last inequality follows by expanding q=13+k, k>=0).

If e is not divisible by j, then it is divisible by another first discrepancy t, at a different prime, with t>=j+2. The squares j^2,t^2 divide h and are coprime, giving q>=j t^2. Since v<=h/t=qj/t, (1) yields
    R_j^2-R_e^2 >= q^2(1-j^2/t^2)/12
                 >= q j(t^2-j^2)/12 >= 4q.
Here j>=3, t>=j+2 imply j(t^2-j^2)>=48. Subtracting q-1 still leaves a gap >1/2. Thus j remains uniquely dominant even on its exceptional progression whenever q>=13.

The remaining possibilities q<13 with j>=3, j|q and odd q give just h=j q in {9,25,27,49,81,121}. In each such order the following are rigorous lower bounds for the minimum distance between any two radii belonging to distinct nontrivial d|h, taking both R_d^2 and B_d:
    h       lower bound (millionths)
    9       290859
    25      958289
    27      53467
    49      958562
    81      40815
    121     41254
The accompanying exact rational certificate checks all 52 pairs of choices. It bounds pi by the alternating 16-term arctangent series in Machin's identity, then bounds sine by the alternating 12-term Taylor series (arguments in (0,1), monotonicity on that interval), and squares/inverts positive rational intervals. No floating-point comparison is used. In particular every cross-order gap exceeds 1/200. For these six h, any d with q_d=h/d>=3 satisfies d<=3 sqrt(h), by direct inspection of the divisor lists in the certificate. For the other h, the dominant d=j satisfies d<=sqrt(h). Thus the dominant oscillatory character order always satisfies d<=3 sqrt(h).

Combining Sections 2 and 3, at any positive m there is a unique dominant order of radius r (chosen from R_d^2 or B_d), and every retained nonleading base has modulus <=r-1/200. Since r<=h^2, after dividing the full sum by r^m the nonleading remainder has magnitude at most
    2h 3^h exp(-m/(200 h^2)).             (2)
Indeed there were only 3^h signed pairs per order, and deleting exact cancellations does not increase this number. This estimate uses no cross-order arithmetic approximations beyond the six exact rational checks.

## 4. Effective phase lower bound

Only the dominant oscillatory exceptional case q>=3 needs a Diophantine estimate. The two roots beta_+,beta_- of
    (q-1) X^2-4X+(q-1)=0
are on the unit circle (double root 1 when q=3). The absolute coefficient of B^m factors as
    dq(q-1) |lambda^m-beta_+| |lambda^m-beta_-|.

The cyclotomic element lambda=A/conjugate(A) has every conjugate of modulus one. It is not a root of unity: arg A lies strictly between pi/2 and pi/2+alpha, hence arg lambda lies strictly between pi and pi+pi/d, between adjacent 2d-th roots. The roots of unity of Q(zeta_d) have orders dividing 2d for odd d: if a primitive s-th root lies therein, Q(zeta_lcm(s,d))=Q(zeta_d), so equality of Euler phi values gives lcm(s,d) in {d,2d}. Thus lambda is not integral, by Kronecker's theorem for algebraic integers with all conjugates of absolute value 1.

Write Ht for the absolute logarithmic Weil height (not the group H). The primitive minimal polynomial of lambda has leading coefficient >=2 and all roots of unit modulus, giving Ht(lambda)>=log(2)/[Q(lambda):Q]>=log(2)/d. The height rules and the algebraic integer A with all conjugates bounded in modulus by h give Ht(lambda)<=2 log h. The polynomial for beta gives Ht(beta)<=log h (including q=3). Consequently lambda^m != beta for both roots whenever m>d log h/log 2.

We use the **complex-field** multiplicative Matveev estimate in Bugeaud--Mignotte--Siksek, "Classical and modular approaches to exponential Diophantine equations I. Fibonacci and Lucas perfect powers", Ann. Math. 163 (2006), 969--1018, Theorem 9.4 (p.989), DOI 10.4007/annals.2006.163.969. In a number field of degree E, for nonzero Lambda=product alpha_i^b_i -1,
    log|Lambda| > -3*30^(n+4)*(n+1)^5.5 E^2
                  *(1+log E)*(1+log(n max|b_i|))*product A_i
when A_i>=max(E Ht(alpha_i),|principal log alpha_i|,0.16). This is the general complex bound, not the smaller real-field-only estimate.

Take n=2, alpha_1=lambda, alpha_2=beta^(-1), exponents m,1, field Q(zeta_d,beta). If beta=1 omit the second factor and use n=1, whose constant is smaller. E<=2d<=6 sqrt(h), and A_i=2E log h is valid since h>=9 and the phases are on the unit circle. Also 1+log(6 sqrt(h))<=2 log h. Bounding 3^5.5 by 3^6, the total coefficient of (1+log(2m)) is strictly less than C=2*10^16 h^2(log h)^3, since 3*30^6*3^6*8*6^4<2*10^16. As 1+log(2m)<log(6m), we have
    |lambda^m-beta| > (6m)^(-C)
for m>d log h/log 2. Multiplying both estimates and including the nonzero integer delta_d, the absolute leading coefficient is greater than (6m)^(-2C). All the nonoscillatory cases have coefficient magnitude >=4/h or 2d, so a uniform lower bound valid in every case is
    h^(-1) (6m)^(-2C).                   (3)

## 5. Polynomial cutoff

Let L=1+ceil(log_2 h)>=5, M=10^21 h^4 L^4. This certainly exceeds the height-equality threshold. At m=M,
    m/(200h^2) = 5*10^18 h^2 L^4,
    2C log(6m) <= 4*10^16 h^2 L^3 * 19L,
because log(6M)<51+8L<=19L. Also log(2h^2 3^h)<5h. Hence
    m/(200h^2) > 2C log(6m)+log(2h^2 3^h).
The difference of the left side and right side is strictly increasing for m>=M, by differentiation (1/(200h^2)-2C/m>0). The estimate (2) is therefore strictly smaller than (3). No cancellation of the dominant term is possible. This proves distinction for every m>=M. A simple D-regular bipartite graph has both part sizes >=D, so the exact minimum is attained by K_{D,D} and is 2D.

## Verification and remaining frontier

The six finite group-order gap certificates and numerical majorants were checked by Python exact fractions in [checker](../sims/check_effective_dense_agent2.py), PASS 52 gaps and two integer majorants. [Lean arithmetic core](../sims/EffectiveDenseAgent2.lean), compiled with Lean 4.36.0-rc2: the general first and second cross-order polynomial inequalities, the finite reduction of q<13 to six h, and both integer constant comparisons are kernel-checked. This is not a formalization of trigonometry, algebraic height theory or Matveev; the written analytic proof and pinned spectrum are the mathematical dependencies.

The uniform cutoff is very large. It replaces the prior ineffective odd cutoff and is a genuine bound with all constants explicit; the intermediate degrees, possible smaller exact thresholds, and external priority for this quantitative companion remain open. No original P3.5 solution is newly counted.
