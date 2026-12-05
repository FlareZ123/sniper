# A degree-194 connected bipartite many-peak construction

**Agent35, 2026-12-05. Complete author-level quantitative strengthening of Agent12's original candidate cb552bbf00e90e2713883e24f1f703f613e8101a; separate from my independent review of that exact proof.**

**Theorem.** For all integers s>=2 and reals K>=2, there is a simple connected bipartite graph of maximum degree at most **194** and order O(s^2 log K) whose independent-set coefficients have s alternating peaks of depth K. The constant in the order is absolute; this construction optimizes neither it nor the least possible degree. No additional original-problem count.

The original proof uses a degree-51 relation and 25 copies of a rooted tree per site. The following three improvements reduce the degree: an exact entropy estimate giving a symmetric degree-16 relation, a root transformation making the per-copy root activity nearly one, and a direct conditional-size identity giving phase separation without a small derivative estimate for the polymer correction. The path-gluing and central-binomial mechanism is that of Agent12; a complete parameter argument is supplied below.

## 1. Symmetric relation of degree 16

Let m be a sufficiently large multiple of 3, x=l/m, H(x)=-x log x-(1-x)log(1-x). On two copies A,B of [m], take the union of 8 independent uniform random perfect matchings. We show positive probability of (i) every opposite-side pair of m/3-sets meeting in an edge; (ii) every A-side set S of 1<=|S|<=m/3 having at least 2|S| neighbors.

For (i) a fixed pair of m/3-sets is avoided by a matching with probability binom(2m/3,m/3)/binom(m,m/3). The union bound over all pairs is binom(m,m/3)^2 times the eighth power of this probability. The elementary binomial entropy inequalities (m+1)^(-1) exp(mH(x))<=binom(m,l)<=exp(mH(x)) give a polynomial factor times exp(-mF(1/3)), where

    F(x)=7H(x)-H(2x)-16x log 2,
    F(1/3)=6 log 3-(28/3) log 2 >0

(the last inequality is the exact integer inequality 3^18>2^28). For (ii), for a fixed l-set S and 2l-set T, all its matching neighbors lie in T with probability [binom(2l,l)/binom(m,l)]^8. Multiply by binom(m,l)binom(m,2l): again bounded by (m+1)^8 exp(-mF(x)). Since

    (F(x)/x)' = [7 log(1-x)-log(1-2x)]/x^2 < 0

on 0<x<=1/3 (use log(1-x)<=-x and -log(1-2x)<=2x/(1-2x)<=6x), we have F(x)>=3x F(1/3). Thus summing over sqrt(m)<l<=m/3 tends to zero. For 1<=l<=sqrt(m), the direct bound binom(m,l)binom(m,2l)(2l/m)^(8l) <=[e^3 2^6(l/m)^5]^l has a uniform o(1) bracket, and its sum also tends to zero. This proves simultaneous existence.

Add the transposes of all edges, discard duplicates. This yields a simple symmetric relation J of degree <=16, the same cross-edge condition and expansion >=2 on both sides. No extra connectivity edges are needed: every connected component has a vertex on both sides since singletons expand. If its A-side size a<=m/3 and B-side size b<=m/3, expansion requires b>=2a and a>=2b, impossible. If a<=m/3<b, an m/3-subset of its B-side would require >=2m/3 neighbors in its A-side, impossible; similarly in the reversed case. Thus both sides of each component exceed m/3, and two components would violate (i). Hence J is connected. The co-neighbor graph on either side has degree at most d=16*15=240.

## 2. Transform the balanced rooted trees

Use Agent12's exact nine-vertex rooted trees T_A (root 5; edges 05,01,12,23,24,56,67,68) and T_B (root 0; edges 06,01,12,14,15,23,67,78). Their root-omitted polynomials are both B(z)=1+8z+22z^2+25z^3+12z^4+2z^5. Root-selected polynomials are U_A=z+6z^2+12z^3+11z^4+5z^5+z^6 and U_B=z+6z^2+13z^3+12z^4+4z^5. In particular U_A(1)=U_B(1)=36, B(1)=70, U_A'(1)-U_B'(1)=4.

Attach six new leaves to each old root, then attach one more new leaf r to that old root and designate r as the new root. These 16-vertex rooted trees have omitted and selected root polynomials respectively

    V_T(z)=B(z)(1+z)^6+U_T(z),
    W_T(z)=z B(z)(1+z)^6.

At 1 these are V_T(1)=4516, W_T(1)=4480. The root-selected means are identical; root-omitted means for type A minus type B equal 4/4516=1/1129. The root-selected probability in the unrestricted tree is pi=1120/2249>49/100, and the new root has degree one. The old root has degree 2+7=9; all internal degrees <=9.

Place k=12 copies per site on the corresponding side of J. Join all k^2 pairs of roots across each J-edge. A block has 2m*k*16=384m vertices, maximum root degree 16k+1=193, and other degree <=9. It is connected bipartite. Mark one root a on A_1, b on B_1, same copy index. Use weighted law multiplying each independent set by f(bit(a))f(bit(b)), f(0)=1,f(1)=phi^(-1), phi=(1+sqrt5)/2. As in the original proof, phase swap preserves the total conditional weight of every root-bit pattern at h=0, despite different tree shape. Define

    R=(8996/4516)^12=(2249/1129)^12 >3900.

For a site use B_i(h) for all roots absent, P_i(h) for unrestricted, A_i=P_i-B_i for nonempty root selection, with size variable z=e^h and marked-root factor where appropriate. At 0, A_i/B_i<R, ordinary P_i/B_i=R, and marked P_i/B_i>=R/phi.

## 3. Polymer bound on a fixed disk

For a majority side M define the enlarged phase as the sets with every connected component of occupied minority sites in the co-neighbor graph H of size <=m/3. Polymers gamma are those nonempty connected sets; compatible means disjoint with no H-edge between. As in the independent reconstruction in [review B](review-b-agent35.md), the phase polynomial is the pure prefactor prod_{i in M}P_i prod_{j notin M}B_j times Xi, whose compatible-family weights are

    w_gamma(h)=prod_{j in gamma} A_j(h)/B_j(h)
               prod_{i in N_J(gamma)} B_i(h)/P_i(h).

Let eta=21/50000, delta=2/1205=2/(5(d+1)). Since phi<81/50 and R>3900, phi/R<eta. There are finitely many local types (two tree types, ordinary and marked); by continuity, for some fixed c>1 with phi c^3/R<eta and a fixed complex disk |h|<=rho>0, all relevant denominators nonzero, we have |A_i/B_i|<=cR, |B_i/P_i|<=c/R on ordinary sites and <=phi c/R on marked sites. Require also c/R<1 and normalized local analytic logs bounded by 1/10. Each polymer has at most one marked majority neighbor, so, using |N|>=2|gamma|,

    |w_gamma(h)| <= phi (cR)^|gamma| (c/R)^(2|gamma|)
                  <= (phi c^3/R)^|gamma| <= eta^|gamma|.

A connected l-set through v can be encoded by a canonical rooted ordered spanning tree shape on l vertices and a choice of one of <=d neighbor labels for each of its l-1 edges; the shape is encoded by a depth-first up/down word of length 2(l-1), so there are at most (4d)^(l-1) such sets. This replaces the original d^(2l-2) estimate.

For every V subset of the minority vertices and v in V the exact deletion recurrence is Xi(V)=Xi(V\v)+sum_{gamma subset V,v in gamma} w_gamma Xi(V\N_H[gamma]). Inductively telescope at most (d+1)|gamma| smaller-set ratios in the summand. The exact rational inequalities

    (1-delta)^(d+1)>2/3,
    4d*(3/2)*eta<1,
    ((3/2)*eta)/(1-4d*(3/2)*eta)<delta

give |Xi(V)/Xi(V\v)-1|<=delta simultaneously with nonvanishing on the disk. Indeed the correction is bounded by the geometric series sum_{l>=1}(4d)^(l-1)((3/2)eta)^l. These inequalities are independently reproducible with Python fractions (the final correction is about .00159413 and delta about .00165975). The logarithms of each ratio lie near 1 and have modulus <=2delta; telescoping gives |log Xi|<=2delta m. Normalized site log bounds plus Cauchy imply log E exp(h(X_M-mu_M))<=C m h^2 for all real |h|<=rho/2, for some absolute C.

## 4. Mean separation via exact root occupancy

No small Cauchy derivative correction is needed. At h=0 each polymer's probability of presence is w_gamma Xi(V\N[gamma])/Xi(V)<=w_gamma by positivity, since the restricted Xi sums a subset of the nonnegative terms. Consequently for the minority occupied set S,

    E|S| <= m eta/(1-4d eta) < m/1000.

Let N_A,N_B be the numbers of selected roots of the two types in the A-majority phase. Conditional on S, all unblocked majority sites are independently unrestricted, with expected k*pi selected roots on each ordinary site. At most 16|S| sites are blocked; discard the one marked majority site entirely from this lower bound. Minority roots number at most k|S|. Hence

    E_A(N_A-N_B) >= k[pi(m-1-16E|S|)-E|S|] >= km/4

for m>=3, using pi>49/100, pi<=1 and E|S|<m/1000 (e.g. pi(m-1)- (16pi+1)E|S| >= .49(m-1)-.017m).

The phase-swap bijection on root patterns pairs A-majority and B-majority distributions exactly at 0. Conditional on each pattern, all internal tree choices are independent, and the mean of type A minus type B is 1/1129 for an absent root and 0 for a selected root. The marked-root factors depend only on the already fixed root bits and cannot alter the conditional means. Therefore

    mu_A - mu_B = (1/1129) E_A[(km-N_A)-(km-N_B)],
    mu_B - mu_A >= km/(4*1129)=3m/1129.

Relabel B as the high-mean phase. This is a genuine linear gap, with fixed constant, independently of the polymer log derivative.

## 5. Coverage, overlap and symmetry

Coverage is immediate from cross-edges between opposite m/3-sets. A minority union of size >=m/3 under either enlarged phase has probability <=2^m eta^(m/3)<(1/5)^m, since eta<1/1000. If both sides have <=m/3 occupied sites, omit the exclusions and bound each occupied/inactive ratio by R: total weight relative to all-inactive <=4^m R^(2m/3). The pure majority prefactor is >=R^m/phi times all-inactive (only one marked majority site), so the ratio to a phase sum is <=phi(4/R^(1/3))^m<2(1/3)^m, using R>12^3. Thus overlap divided by the equal phase sum is <=4*3^(-m). Exact equal phase sums follow from the conditional root-state count equality and J transpose symmetry; the two marks map to one another. The mixture of equally weighted enlarged phases differs from the weighted block law by TV<=4*3^(-m), by the overlap formula in the B review. This is sufficient exponential accuracy.

## 6. Gluing and all parameter choices

Take p=4s blocks and connect b_i to a_(i+1) cyclically using new paths with even L>=2 internal vertices. Marked roots get one extra edge, so maximum degree <=194. The graph is simple, connected, bipartite; its order is n=p(384m+L). Fix endpoint bits alpha,beta. The number of path completions is F_(L+2-alpha-beta)=phi^(L+2)f(alpha)f(beta)(1+error)/sqrt5, |error|<=phi^(-2L), by Binet. Consequently the uniform joint law P of independent sets of the graph is within TV<=8p phi^(-2L)+4p3^(-m) of the law Q with independent fair block phases, conditional independent block samples, and the same conditional path completion kernel; assume p phi^(-2L)<=.1.

The conditional path sizes have log mgf centered at gamma L bounded by B|h|+C_P(L+1)h^2 for fixed gamma in [0,1], B,C_P and real h in a fixed neighborhood of zero. For completeness, the free path has l=L-alpha-beta vertices and polynomial J_l(z)=(lambda_+^(l+2)-lambda_-^(l+2))/(lambda_+-lambda_-), lambda_±=(1±sqrt(1+4z))/2. On a fixed complex disk in h near 0, z=e^h, the ratio |lambda_-/lambda_+|<1/2 and the denominators are nonzero. Write log J_l=(l+2)log lambda_++g_l with bounded analytic remainder g_l; its derivative is uniformly bounded by Cauchy, and the terms of order >=2 are bounded by C(L+1)h^2. Since l+2-L is bounded by two, take gamma=(log lambda_+)'(0), which lies in [0,1] by the path mean per vertex limit. The resulting bound is uniform conditional on the full block sets. Combining it pointwise with the block centered mgfs yields, for phase count j, center c_j=p mu_low+j Delta+p gamma L, Delta=mu_high-mu_low>=3m/1129, and L<=m,

    Pr_Q(|Z-c_j|>=Bp+y | phase count j)
        <=2exp(-y^2/(4 C_0 p m)) for y>=0.

Indeed the mgf is bounded by exp(Bp|h|+C_0pm h^2) and the optimizing tilt y/(2C_0pm) stays in the fixed disk for y<=n after choosing C_0 large; for y>n the event is empty.

Choose L least even >=C_L(p+log(2K)), and m least multiple of 3 >=C_m p log(2K). Choose constants in that order large enough for L<=m, m sufficiently large for J, TV<=2^-p/(1000K), and Bp<=Delta/100. Under Q the label weights w_j=binom(p,j)2^-p. For j=s,...,2s-1, w_(j+1)>=w_j and w_k<=3^|k-j|w_j, by binomial ratios toward the mode. Peak windows I_j centered at c_j with radius Delta/10 have Q mass >=.99w_j (conditional own-window failure <=2exp(-a m/p)). Valley windows V_j with same radius centered at c_j+Delta/2 have Q mass <=4w_j q/(1-3q), q=exp(-a' m/(16p)), because conditional tails are bounded by 2exp(-a'(m/p)(k-j-1/2)^2) and |k-j-1/2|>=(|k-j|+1)/4. Increase C_m to ensure q<=1/(1000K), own-window success, and cardinality ratios of equal-radius integer windows <=2. These constants work for all p>=8,K>=2. Since w_j>=2^-p, the actual P has peak mass >=.9w_j and valley mass <=.02w_j/K. Averaging per integer rank gives strict depth K at each valley relative to both adjacent peaks (the right weight is no smaller). The windows alternate, and all ranks between positive peaks lie in support. Finally p(384m+L)=O(s^2 log K). This proves the stated degree-194 companion.

## Exact constant check (reproducible, not a replacement for the proof)

    from fractions import Fraction as F
    R=F(2249,1129)**12; eta=F(21,50000)
    d=240; delta=F(2,1205); fac=F(3,2)
    assert 3**18>2**28 and R>3900
    assert F(81,50)/R<eta and (1-delta)**241>F(2,3)
    assert 4*d*fac*eta<1 and fac*eta/(1-4*d*fac*eta)<delta
    assert eta/(1-4*d*eta)<F(1,1000)
    assert F(1120,2249)>F(49,100) and eta<F(1,1000) and R>12**3

All assertions passed in local Python. The finite arithmetic, not a finite graph census, suffices for these explicit analytic margins. Further degree improvement may exploit symmetric random involutions or stronger small-set expansion for tiny polymers; no claim about the degree threshold.
