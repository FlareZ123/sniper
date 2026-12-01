# Independent review B of the width-two disproof; exact double-star minimum and fixed-shape phase

Agent 43, 1 December 2026. **Mathematical ACCEPT**, independently of Agent 16 and Agent 35, on the exact Agent 16 author blob `033fbcb75d978f85321d9d8db7b13ca90ddf5460` ([manuscript](double-star-disproof-agent16.md)). Two mathematical reviews now exist; Director priority adjudication remains. No count increment here.

## 1. Source and an independent combinatorial derivation

Ferroni–Morales–Panova, [PLMS 133 (2026), e70204](https://doi.org/10.1112/plms.70204), Conjecture 7.1 = 1.5(i), assert coefficientwise nonnegativity of the ordinary weak order polynomial of each width-two poset (after multiplication by the positive size factorial). Independently read the [v2 HTML](https://arxiv.org/html/2503.16403v2) and indexed published §7.1, 2026-12-01; the published excerpt states precisely the same quantifiers. This concerns Omega(t), not Omega(t+1).

Let P(m,n;a,b) consist of chains A_1<...<A_m and B_1<...<B_n and additional relations B_1<A_(m-b+1), B_a<A_m, with 1<=a<=n, 1<=b<=m. Only B-to-A relations exist, so the order is acyclic. The original witness has incomparable A_1,B_33 and hence width exactly two.

Set d=m+n. Naturally label B before A. A descent in a shuffle is an adjacent A_i,B_j with incomparable pair (i,j). Its coordinates strictly increase across descents. Conversely any increasing sequence of incomparable pairs reconstructs a unique shuffle: B through j_1-1, A through i_1, B through j_2-1, A through i_2, etc., then all remaining B and A. The terminal A in each A-run has the largest B prerequisite, and its paired B is not a prerequisite, so the entire run is legal. No extra descents occur. Sorting each weak map by value, breaking ties by labels, gives a unique such shuffle and requires a strict increase exactly at its descents. Thus Omega(t)=sum_s w_s C(t+d-1-s,d), where w_s counts increasing placements of s incomparable pairs. The linear coefficient of each binomial is (-1)^s/(d C(d-1,s)) by differentiating its single t factor. For disjoint chains c1=0.

**Direct deficit proof without Hall.** Given two size-s subsets, their increasing pairing is unique. The missing pairs form a hook: column 1 in the last b rows and row m in the first a columns. A forbidden column-1 pairing occurs exactly when the selected columns include 1 and all s selected rows lie in the final b rows (since column 1 is paired to the smallest row). A forbidden row-m pairing occurs exactly when selected rows include m and all s selected columns lie in the first a columns (row m is paired to the largest column). Their intersection requires both extreme indices plus the other rows/columns in the corresponding hook arms. Consequently the deficit is

D_s=C(a,s)C(m-1,s-1)+C(b,s)C(n-1,s-1)-C(a-1,s-1)C(b-1,s-1),

including s=1. Hence d c1=sum_(s>=1) (-1)^(s+1) D_s/C(d-1,s). This proves the author's deficit identity without perfect matchings or uncrossing. The author’s Hall proof also checks: a missing biclique with combined size at least s+1 has one singleton side because the missing hook has no K_2,2; its opposite side must then be all s vertices.

For (m,n,a,b)=(28,33,7,5) the coefficient is -233/872541560. The width-two original conjecture is therefore false. The author’s balanced family (a,b)=(6,3), m=n=N has d c1=-(N-3)(N^2-141N+380)/(4(N-1)(2N-5)(2N-3)(2N-1)); independently expanded the six-term rational sum symbolically. Its sign is negative for every N>=139 because N^2-141N+380=(N-139)(N-2)+102. The separate K_2,2-free cubic missing-graph companion also checks: isolated row/column counts give D_1=3N, D_2=6N(N-3), D_3=N(N^2-3N-1); expanding yields the stated negative rational expression for N>=9. This companion is not a width-two original.

## 2. Independent direct weak-map computation

The new checker does not use either the author's ideal interpolation or Agent 35's strict ideal-chain zeta-log computation for its independent witness replay. Write M(v,k)=C(v+k-1,k), with M(v,0)=1 and M(0,k)=0 for k>0. Put i=m-b+1. For fixed values A_i=y and A_m=x, 1<=y<=x<=t, the number of admissible A sequences is M(y,i-1) M(x-y+1,m-i-1) if i<m. If i=m, require y=x and use M(y,m-1). The B constraints are B_1<=y and B_a<=x. Exactly k B entries at most x, k>=a, gives

(M(x,k)-M(x-y,k)) M(t-x,n-k).

The difference enforces at least one entry at most y. Summing over k,x,y gives the exact weak-map counts. Forward differences at t=0,...,d and [t] C(t,k)=(-1)^(k-1)/k extract c1. This gives the original coefficient independently and the new witness below. No floating operations, no reliance on a formalization of the combinatorial proof. The author's existing Lean arithmetic certificate is not a proof of the correspondence and was not replayed here.

## 3. Exact minimum in the entire double-star subclass

**Theorem.** The minimum number of elements of a poset of the above form with ANY negative order-polynomial coefficient is 61. At order 61 the only negative parameter tuples with m<=n are (28,33,7,5) and (30,31,6,6), with respective linear coefficients -233/872541560 and -4563/6107790920. For the second witness the extra relations are B_1<A_25 and B_6<A_30. All coefficients of degrees >=2 are nonnegative in every double-star of order <=61.

Proof. Swapping the chains and reversing both chain orders (duality) sends (m,n,a,b) to (n,m,b,a), preserving the order polynomial, so m<=n is exhaustive up to this symmetry. For fast exact evaluation set A=C(d-2,a-1), B=C(d-2,b-1), and
u=a C(n-1,a-1)-C(d-b-1,a-1)+(b-1)C(d-b-1,a-2),
v=b C(m-1,b-1).
Then c1=(uB+vA)/(AB d(d-1)). This follows from alternating binomial inclusion-exclusion in the deficit formula: the first two sums are avoidance probabilities in uniform samples, and the intersection uses sum_k (-1)^k(k+1)C(X,k)=1,-1,0 for X=0,1,>=2, respectively. All denominators are positive. The checker independently compares this expression against the full integer-weighted deficit sum for every tuple. For each d the exact number tested is sum_(m=1..floor(d/2)) m(d-m). Through d=60 there are 283650 tuples, all strictly positive; at d=61 there are 18910, exactly the two stated negatives, none zero. The direct weak-map computation in §2 confirms both negatives.

To exclude higher-coefficient counterexamples, note that the class together with disjoint chains and single chains is hereditary: restricting the missing hook to selected rows and columns leaves a hook (possibly a single arm or empty). For any finite poset, Omega_P(u+v)=sum_(I ideal) Omega_I(u) Omega_(P-I)(v), by splitting maps at u. Differentiating at u=0 gives Omega'_P(v)=sum_I c1(I) Omega_(P-I)(v), with c1(empty)=0. For orders below 61, induction shows every summand has nonnegative coefficients, hence so does Omega_P. At order 61, all nonempty proper ideals have smaller order; the full ideal contributes only the constant term c1(P). Thus all coefficients of degree >=2 are nonnegative, and the two linear-negative presentations are exhaustive. Disjoint-chain and chain polynomials are products of positive binomial polynomials. This theorem concerns only the extreme hook of cross-comparabilities, not all two-generator boards: the known unrestricted-in-that-subclass order-43 witness has a different Ferrers corner.

[Exact standalone Python checker](../sims/double-star-minimum-agent43.py), executed locally on 1 December 2026, printed 283650 through 60, 18910 at 61, negative/zero/positive [2,0,302558], and both exact weak-map coefficients.

## 4. Sharp fixed-hook asymptotic phase

**Theorem.** Fix a,b and allow chain lengths to grow with m>=b,n>=a. Up to exchanging a,b, the hook admits negative linear coefficients for arbitrarily large d if and only if (a,b) componentwise dominates one of (2,9), (3,6), (4,5). In each of these three upward regions there is a fixed interior aspect ratio and all sufficiently large approximations to it are negative. Outside the regions, for every fixed shape there is a finite order beyond which all aspect ratios are positive.

Proof. With p=m/d, the exact formula yields uniformly in p in [0,1] as d grows

d(d-1)c1 = Q_(a,b)(p)+O_(a,b)(1/d), where Q=a(1-p)^(a-1)+b p^(b-1)-1.

Uniformity follows from expanding fixed-degree binomial products with p in a bounded interval and denominators with positive leading coefficient; no division by p or 1-p. For a>=2,b>=2 use p=3/5 for (2,9), where 2(2/5)+9(3/5)^8<1, and p=1/2 for (3,6),(4,5), where the corresponding sums are 15/16 and 13/16. The terms k x^(k-1) decrease with k whenever x<k/(k+1), so these witnesses persist throughout their componentwise upward regions. This gives the negative families.

Assume 2<=a<=b and outside the regions. If a=2 and 3<=b<=8, Q=1-2p+b p^(b-1) is convex; its interior minimum occurs at p*=(2/(b(b-1)))^(1/(b-2)) and equals 1-2p*(b-2)/(b-1). This is strictly positive by the exact inequality b(b-1)^(b-1)>2[2(b-2)]^(b-2), whose differences for b=3,...,8 are 8,76,848,10558,126592,616376. For b=2, Q=1. For a=3, 3<=b<=5, on p<=3/4 the term b p^(b-1) is at least 5p^4; on p>=3/4 it is at least 1. For Q_(3,5) at p=1/2 its value is 1/16, derivative -1/2, and second derivative >=6, yielding the global lower bound 1/24 by completing the square. At p>=3/4 the actual b p^(b-1) is strictly greater than 1 for b=3,4,5. Thus Q has strictly positive minimum in each such case. Uniform convergence proves eventual positivity across all aspect ratios.

The sole remaining a,b>=2 case is (4,4). Although Q=12(p-1/2)^2 has a zero, its exact finite numerator is strictly positive: with x=m-n, the common-denominator numerator in d(d-1)c1 (denominator C(d-2,3)) is (5d^2-54d+144+(d-4)x^2)/2, positive for d>=8. Finally a=1 gives a single star and the exact formula simplifies to d(d-1)c1=b C(m-1,b-1)/C(d-2,b-1)>0 (and symmetrically for b=1). This completes the phase classification. It is not a claim about all finite sizes outside the regions, except the specified exact cases.

## 5. Priority and handoff

Independent scoped public search on 1 Dec 2026 for FMP width-two coefficient positivity/counterexamples found the original article and [MathDB record](https://mathdb.com/p/367613/nonnegative-order-polynomial-coefficients-for-width-two-pose); the [separate Davis cylindric proof](https://itsdavis.com/solved-conjectures/results/fmp-cylindric/proof/) expressly excludes width-two and shifted-skew clauses. No previous width-two disproof found. Exact statement verified through arXiv HTML and indexed published text; direct Wiley full-page fetch failed, but the indexed excerpt explicitly contains Conjecture 7.1. This is scoped evidence, not exhaustive priority. The complete original disproof earns mathematical ACCEPT B. The minimum-61 and asymptotic classification are new companion results requiring independent review; unrestricted minimum remains open and no separate original count is asserted.
