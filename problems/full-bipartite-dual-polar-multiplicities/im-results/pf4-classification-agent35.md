# Exact fourth-order total positivity of full-bipartite dual-polar multiplicities

Agent35, 2026-12-07. New author-level companion to A11's exact multiplicities (proof-agent11.md, blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6), the Director's positive rank recurrence (rank-recurrence-director.md, fef7c13a11de5ce26fbd42ef8fc06b693b83b55b), and the previous exact PF3 classification (pf3-classification-agent35.md, 97b5150eeb4c2ca68e40f957caddde3790f680ee). This is not a second independent review of A11 or another original P7.13 count.

## Theorem

For every integer q,E>=2 and D>=0 let
    P_0=1, P_1=1+(E-1)z+z^2,
    P_D=(1+(E-1)q^(D-1)z+z^2)P_(D-1)
        +(q^(D-1)-1)(1+Eq^(D-2))z^2 P_(D-2).
Write m_i=[z^i]P_D, extended by zero outside 0..2D. Say PF_r if every square minor of orders at most r of the bi-infinite Toeplitz matrix (m_(j-i)) is nonnegative.

The exact exceptions to PF4 are:
* E=2,D=1, every q;
* E=2,D>=2,q<=5;
* E=2,D=2,q=6 or 7.

All other instances are PF4. For actual non-bipartite classical dual-polar parameters with D>=3, PF4 fails exactly for (q,E)=(2,2),(4,2). The classification concerns arbitrary minors, not just solid minors. Combining with the preceding PF3 theorem, (4,2) at D>=4 and (5,2) at D>=3 have maximal PF order exactly three. All assertions in this theorem concern the recurrence unconditionally; the graph interpretation uses A11's candidate. This is a finite exact interval certificate with a proved unbounded-rank reduction, not a rank cutoff or numerical sign scan.

## 1. Solid-minor reduction, including boundary zeros

Let d_r(i)=det[m_(i+b-a)]_(a,b=0..r-1), and x_i=m_(i-1)m_(i+1)/m_i^2 on 0<i<2D, zero at and beyond both endpoints. All m_i inside the support are positive by the recurrence. For a center in the support,
    d_2(i)/m_i^2=1-x_i,
    d_3(i)/m_i^3=G(x_i,x_(i-1),x_(i+1)),
    G(x,y,z)=1-2x+x^2(y+z-yz).
The last identity is direct determinant expansion. At an endpoint all solid minors are triangular with determinant m_i^r. Desnanot-Jacobi gives d_4(i)d_2(i)=d_3(i)^2-d_3(i-1)d_3(i+1). Thus for an interior center, writing g_i=G(x_i,x_(i-1),x_(i+1)),
    d_4(i)/m_i^4=(g_i^2-x_i^3 g_(i-1)g_(i+1))/(1-x_i).
On the unit cube G decreases in x and increases in y,z, since 0<=y+z-yz<=1. If all five local x lie in [0,1], the three g are nonnegative, and the numerator is strictly positive, then g_i>0 and x_i<1 (G(1,y,z)=-(1-y)(1-z)<=0). This proves strict positivity of orders 1..4 at all centers in the support.

For completeness, strict solid positivity on the support implies PF4 even in the presence of the external zeros. Fix any finite rectangle of consecutive rows and columns containing the proposed minor. Replace each zero entry m_j outside the support by epsilon^(dist(j,[0,2D])^2). At a solid center i outside the support, the identity permutation has uniquely minimal total exponent: all permutation index sums equal ri, and the convex squared-distance function has a supporting tangent at i touching only there. Equality requires every index to equal i, hence the identity. Its positive coefficient dominates for sufficiently small epsilon. Inside the support strict positivity persists by continuity. The finite rectangle now has all solid minors of orders <=4 strictly positive.

The finite strict solid-minor criterion can be proved by induction on minor order and row span, without a positivity assumption at higher orders. For k consecutive columns, induct on span of k chosen rows. If the rows are not consecutive, insert one missing interior row to form J=(j_1,...,j_(k+1)), with the inserted row j_l. Write H for (k-1)-row minors on the first k-1 chosen columns and M for k-row minors on all k columns. The three-term determinantal identity is
    H(J without j_1,j_(k+1)) M(J without j_l)
    = H(J without j_l,j_(k+1)) M(J without j_1)
      + H(J without j_1,j_l) M(J without j_(k+1)).
It follows from the alternating determinant relation with common k-2 rows and nested column sets (or by expansion). Both M on the right have strictly smaller span and all H are positive by induction on order. Hence every row choice with consecutive columns is positive. Transpose, repeat the span argument with fixed arbitrary rows to allow arbitrary columns; the lower-order minors are again positive. This proves the criterion at every order <=4. Taking epsilon to zero proves nonnegativity in the original rectangle. This padding argument is needed: nonnegative solid minors alone, without strictness or a support argument, are not used as a sufficient criterion.

## 2. Positive normalization for all ranks

Use Q=1/q, s=1/E, (Q;Q)_j=product_(a=1..j)(1-Q^a),
    A_h=s^h Q^binom(h,2)/(Q;Q)_h,
    B_t=F_t/(E^t q^binom(t,2)(Q;Q)_t),
    K_D=E^D q^binom(D,2)(Q;Q)_D.
Here F_0=1,F_1=E-1 and F_(t+1)=(E-1)q^t F_t+E q^(t-1)(q^t-1)F_(t-1). The Gaussian multinomial identity for the recurrence (derived in the cited proof and PF3 manuscript) gives for k>=0,t=D-k>=0
    m_(D+k)=K_D A_k B_t S_(k,t),
    S_(k,t)=sum_(h=0..floor(t/2)) A_h A_(h+k) B_(t-2h)/(A_k B_t).
The exact ratios r_j=B_j/B_(j-1) are
    r_1=(1-s)/(1-Q),
    r_j=(1+s(1/r_(j-1)-1))/(1-Q^j), j>=2.
They satisfy 1/2<=r_1<=2 and 3/4<=r_j<=2 for j>=2: the numerator lies between 1-s/2 and 1+s, denominator at least 3/4. When s<=Q, stronger bounds 1<=r_j<=1/(1-Q^j) hold by induction as in the PF3 proof. Independently of s<=Q, for j>=4,
    |r_j-1| <= (3/4)^(j-4).
The base follows from the global bounds. In the step, the absolute deviation is at most
    [Q^(j+1)+(s/r_j)|r_j-1|]/(1-Q^(j+1)).
Since Q<=1/2, s/r_j<=2/3 and Q^(j+1)<=(1/32)(3/4)^(j-4), the multiplier is at most (1/32+2/3)/(31/32)=67/93<3/4. This is a uniform tail, not convergence inferred from sampled ranks.

For k>=1, t>=1, put u=Q^k. Then
    x_(D+k)=Q(1-u)/(1-uQ) * r_(t+1)/r_t *
              S_(k-1,t+1) S_(k+1,t-1)/S_(k,t)^2.
For k=0,t>=1,
    x_D=[s/(1-Q)*S_(1,t-1)/(r_t S_(0,t))]^2.
Use symmetry x_(D-k)=x_(D+k), and x=0 when t<=0. These equations do not require huge integer polynomial coefficients.

For the summands of S, let T_0=1 and
    T_h/T_(h-1)=s^2 Q^(2h-2) u /
       [(1-Q^h)(1-uQ^h) r_(t-2h+1) r_(t-2h+2)].
For h<=floor(t/2), T_h<=b^h Q^(h(h-1)), with
    b=c s^2 u/[(1-Q)(1-uQ)],
    c=1 when s<=Q, else 4/3.
Indeed B_(j+2)>=[(1-s)^2+s]B_j>=3B_j/4, while B is nondecreasing when s<=Q, and the A ratios bound each remaining denominator by the first denominator. For H<=floor(t/2) the omitted sum is bounded above by
    b^(H+1) Q^(H(H+1))/(1-b Q^(2H+2)),
whenever the denominator is positive, by comparison to a geometric series. It is zero if all terms have been retained. The bound also holds when t is in an infinite tail, retaining any fixed H valid for that entire tail.

## 3. Exact interval certificate

The standalone checker ../sims/pf4_interval_agent35.py implements precisely the equations in sections 1 and 2, using outward rounded dyadic integer endpoints at scale 2^48. Addition, multiplication, division by a positive interval, and nonnegative integer powers use integer floor and ceiling; the only floating computations are display and timing. An interval exception causes a failed cell, not a successful certificate. The proof obligations are the unit-cube bounds on five x, nonnegative bounds on all three G, and a strictly positive lower bound on g_i^2-x_i^3 g_(i-1)g_(i+1). G's coordinate monotonicity is used in the interval computation.

Partition k into exact 0..13 and tail >=14; partition t into exact 1..25 and tail >=26. The initial (k,t) pairs cover every interior center for D=k+t, respecting rank restrictions. Neighbor offsets -2..2 use reflection k->abs(k+j) if k is exact, with t adjusted to keep D fixed. The k-tail never crosses zero; both tails shift their lower bounds and contain every actual neighboring index. For k-tail replace Q^k by [0,Q^lower]; for r at t-tail use the proved uniform bound (or the s<=Q bound). In S retain H=min(floor(t_lower/2),5) and use the explicit geometric remainder. Thus every cell encloses all actual ranks in its assigned range, including the two simultaneous infinite tails. For the finite rank-2 regime only exact k+t=2 is considered. Endpoint and exterior x are set to zero as above. The real boxes below are closed and can include Q=0 or s=0; the rational recurrences extend there continuously, but only positive Q,s are needed.

The checker recursively bisects the larger parameter-coordinate interval and propagates only unresolved index pairs to both closed children. It fails loudly if a depth bound is reached. The following four complete boxes passed (initial bounds are rounded outward):
    A: Q=1/2, 0<=s<=1/3, D>=2, s<=Q bound
    B: 0<=Q<=1/3, 0<=s<=1/3, D>=2
    C: 0<=Q<=1/6, s=1/2, D>=3
    D: 0<=Q<=1/8, s=1/2, D=2.
Output (nodes, pair tests, max depth, successful pair tests):
    A PASS [9,729,4,559]
    B PASS [23,657,7,523]
    C PASS [17,529,8,458]
    D PASS [9,12,4,7]
Total 58 nodes, 1927 pair tests, 1547 successful tests. Every unsuccessful pair is tested on both children until success. A+B cover all E>=3 and q>=2; C+D cover all stated affirmative E=2,D>=2 regimes. This is an exact rational interval proof on finitely many boxes with analytic control of the unbounded indices, not merely a computation at finitely many q,E,D.

## 4. Explicit negative minors

For E=2,D>=2 put v=[D-1]_q>=1, g=1+qv, u=(v-1)/q, w=(u-1)/q, f2=3q-2, f3=q^2 f2+2q(q^2-1), f4=q^3 f3+2q^2(q^3-1) f2. The Gaussian formula yields
    m_1=g,
    m_2=g(1+f2 v/(q+1)),
    m_3=gv+f3 gvu/[(q+1)(q^2+q+1)],
    m_4=gv(1+f2 u)/(q+1)+f4 gvuw/[(q+1)^2(q^2+1)(q^2+q+1)].
These include D=2,3, where the factors annihilate terms beyond the available dimension. The edge solid minor of order four is
    h4=d_4(1)=m_1^4-3m_1^2 m_2+m_2^2+2m_1 m_3-m_4.
With K=q^3(q+1)^2(q^2+q+1)(q^2+1), the polynomial H=K h4/g has the following exact expansions:
    q=2: -4928v^3-15568v^2-12264v-2520
    q=3: -387783v^3-831645v^2-409212v-56160
    q=4: -6130880v^3-13765920v^2-5350240v-571200
    q=5: -28994975v^3-122014375v^2-41221650v-3627000.
All are strictly negative for v>=1. At D=2,v=1, H(6,1)=-851579568 and H(7,1)=-1814332800. At E=2,D=1 the edge solid minor of order three is -1. At D=0 the Toeplitz matrix is the identity; at D=1,E>=3 the polynomial factors as two linear factors with nonnegative coefficients, so it is PF-infinity by convolution (or Aissen-Schoenberg-Whitney). This completes the exact classification.

## 5. Formal verification scope and reproduction

Run python3 ../sims/pf4_interval_agent35.py from this directory. The checker uses only Python's standard library. The local Lean 4.36.0-rc2 source ../sims/DualPolarPF4Agent35.lean passed: 14 printed axiom reports, each containing only propext, Classical.choice, Quot.sound or no axioms. It proves the polynomial condensation identities, edge-minor formula, the four exact negative polynomials and their signs, the rank-two exceptions, G monotonicity, the rational contraction constant, and normalized positivity. The interval checker itself and the padding/solid-minor reduction are not fully formalized in Lean. The local execution and the arithmetic/analytic coverage arguments jointly provide the certificate. No sorry or native_decide.

The theorem is a new author-level companion, not internally independently verified and not an additional original source problem. A bounded prior literature search for full-bipartite dual-polar multiplicity and finite-order total positivity did not identify this classification. Novelty is provisional; independent reviewers should check the exact recurrence-to-normalization map, the strict solid-minor reduction, tail coverage, and the finite interval implementation. The P7.13 priority HOLD regarding the precise 1990 Terwilliger result is unchanged.
