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

## 4. Exact fixed-hook phase, monotone threshold, and sharp large-arm order

**Theorem.** A fixed double-star shape (a,b), allowing all m>=b,n>=a, admits ANY negative order-polynomial coefficient iff, up to exchange, it componentwise dominates (2,9), (3,6), or (4,5). In each negative shape there is a unique minimum order d0, with a negative linear coefficient at some aspect ratio at every order d>=d0. At order d0 all higher coefficients are nonnegative. At any fixed order the chain-length choices with negative linear coefficient form one integer interval.

### 4.1 Exact positive beta correction

Set r=a-1,s=b-1,X=m-b,Y=n-a,L=X+Y=d-a-b. All are nonnegative. Normalize the formula in §3 by P0=C(L+r,r)/C(L+r+s,r)>0, the probability of avoiding a fixed s-subset in a uniform r-subset, also equal to C(L+s,s)/C(L+r+s,s). The intersection's single-hit probability divided by P0 is rs/(L+1). Cancellation gives

d(d-1)c1 / P0 = J_L(X),

J_L(X)=a C(Y+r,r)/C(L+r,r)+b C(X+s,s)/C(L+s,s)-1+rs/(L+1).

Let P have beta density with parameters X+1,Y+1 and Q(p)=a(1-p)^r+b p^s-1. From the beta integral E[P^s]=(X+1)_s/(L+2)_s, using rising factorials, and likewise E[(1-P)^r]=(Y+1)_r/(L+2)_r. Taking denominator ratios yields

J_L(X)=E[Q(P)]+(ar E[(1-P)^r]+bs E[P^s]+rs)/(L+1).

This correction is strictly positive when r+s>0; r=s=0 gives J=1. Hence Q>=0 on [0,1] rules out negative c1 at ALL sizes. Conversely the fixed-degree binomial expansion gives d(d-1)c1=Q(m/d)+O_(a,b)(1/d), uniformly for m/d in [0,1], so any negative interior Q yields negative linear coefficients for large approximations to that ratio.

### 4.2 Classification of Q

Assume a<=b by exchanging chains and duality. If a=1, Q=b p^(b-1)>=0. For (2,9), take p=3/5: 2(2/5)+9(3/5)^8<1; for (3,6),(4,5), take p=1/2, giving respective sums 15/16,13/16. The term k x^(k-1) decreases on increasing k when x<k/(k+1), proving all their upward regions negative. The remaining shapes are positive or boundary: a=b=2 gives Q=1; a=2,3<=b<=8 gives convex Q=1-2p+b p^(b-1), with minimum 1-2p*(b-2)/(b-1)>0 at p*=(2/(b(b-1)))^(1/(b-2)). The equivalent integer inequality b(b-1)^(b-1)>2[2(b-2)]^(b-2) has differences 8,76,848,10558,126592,616376 for b=3,...,8. For a=3,3<=b<=5, at p<=3/4 the b term is at least 5p^4; at p>=3/4 it is >1. For Q_(3,5) at 1/2 its value is 1/16, derivative -1/2, and second derivative >=6, giving lower bound 1/24 by completing the square. Finally Q_(4,4)=12(p-1/2)^2>=0. Even here the exact beta correction is strictly positive at finite size; direct expansion also gives positive numerator (5d^2-54d+144+(d-4)(m-n)^2)/2 over C(d-2,3).

### 4.3 Strict padding, convex interval, all-coefficient threshold

Pad X by one with probability (X+1)/(L+2), or Y otherwise. The mixture of beta(X+2,Y+1) and beta(X+1,Y+2) with these probabilities is beta(X+1,Y+1), since the weighted densities are p and 1-p times the original density. Thus all three expectations in the correction identity are unchanged on average, but its positive denominator grows from L+1 to L+2. The average new J is STRICTLY less than old J when r+s>0. At least one integer successor has smaller J, so any nonpositive witness extends by one vertex to a strictly negative witness of the same shape. The minimum J over X is strictly decreasing with L. For fixed L the sequence J_L(X) is convex because the second differences of C(X+s,s) are C(X+s,s-2), or zero for s<2, and likewise for C(L-X+r,r). Hence its negative entries form an interval. Binary search on first differences locates a smallest minimizer; doubling and binary search on L locate the first negative minimum.

Exact threshold/predecessor certificates:

| (a,b) | d0 | minimizing (m,n) | min J at d0 | min J at d0-1 |
|---|---:|---|---|---|
| (2,9) | 272 | (164,108) | -714736904/11550224339819 | 532877657/3735574414737 |
| (3,6) | 184 | (101,83) | -1427/10339219 | 27960/72374533 |
| (4,5) | 104 | (54,50) | -716/470547 | 3141/3612280 |
| (5,7) | 61 | (33,28) | -4893/3221075 | 33041/2869685 |
| (6,6) | 61 | (30,31) | -39/9010 | 300/44149 |

For full coefficientwise positivity below the LINEAR threshold of a fixed shape, note the following closure. Every ideal containing A_m must contain B_a, and is a same-shape hook; if it omits A_m it is a single-column star or disjoint/single chains. Every complementary filter containing B_1 is a same-shape hook, because the removed A-prefix cannot contain the last b A's; otherwise it is a single-row star or disjoint/single chains. Single stars are positive by the beta correction and closed under ideals/filters. Apply the splitting derivative of §3 inductively to this lower/upper ideal-closed class. Below d0 every coefficient is nonnegative; at d0 only the full ideal can contribute a negative constant term to the derivative, so higher coefficients stay nonnegative. Outside the three upward regions the induction works at all sizes. This proves the claimed all-coefficient threshold.

### 4.4 Large arm lengths

The exact J expression requires L+1>rs for negativity, giving d0(a,b)>=ab+1. For balanced a=b=k>=14 this is EXACT: d0(k,k)=k^2+1. Put r=s=k-1,L=r^2,X=floor(L/2),Y=ceil(L/2). Each binomial ratio is <=((Y+r)/(L+r))^r<=2^(-r)(1+1/r)^r. The sum of both terms in J is <2e(r+1)2^(-r)<1/(r^2+1) for r>=14: at r=14 use e<11/4 and the polynomial (r+1)(r^2+1) grows by a factor <2 thereafter. At r=13 the exact signed integer (r+1)(L+1)[C(X+r,r)+C(Y+r,r)]-C(L+r,r)=-1011854479790246820<0. Since the threshold 1-r^2/(L+1)=1/(r^2+1), this proves sharpness. For any fixed a>=3, also d0(a,b)=ab+1 for all sufficiently large b. At L=rs choose Y=ceil(3 log b/log(1+1/r)),X=L-Y. The b-term is at most b(L/(L+s))^Y<=b^(-2), by C(L-Y+s,s)/C(L+s,s)=(L falling Y)/(L+s falling Y). The a-term is O_a((log b/b)^r)=o(1/b) for r>=2. Their sum is eventually below 1/(rs+1).

For a=2 the different sharp asymptotic is d0(2,b)=2b+4 log_2 b+O(1). Put s=b-1,r=1,L=s+h,X=L-Y. Multiplying J<0 by L+1 gives

h+1>2(Y+1)+(L+1)b R(Y), R(Y)=C(L-Y+s,s)/C(L+s,s)=product_(j=0..Y-1)(L-j)/(L+s-j).

For an upper bound choose Y=ceil(2 log_2 b),h=2Y+6. Then h,Y=O(log b) and R=2^(-Y)(1+O((log b)^2/b)), uniformly by multiplying Y factors 1/2+O(log b/b). Thus (L+1)b R<=4 for large b, proving h_min<=4 log_2 b+O(1). At a minimum witness this bound and the positive 2(Y+1) term force h,Y=O(log b). Uniformly there (L+1)b R>=(1/2)b^2 2^(-Y). With z=Y-2 log_2 b the lower bound on the right is 4 log_2 b+2+2z+(1/2)2^(-z), whose last two terms are bounded below over real z. Thus h_min>=4 log_2 b-O(1), and d=2b+1+h proves the asymptotic.

The beta normalization, strict padding, exact convexity, threshold table and r=13 base passed 5824 additional exact rational comparisons. The identities and all-size proofs, not these tests, establish the theorem.

## 5. Priority and handoff

Independent scoped public search on 1 Dec 2026 for FMP width-two coefficient positivity/counterexamples found the original article and [MathDB record](https://mathdb.com/p/367613/nonnegative-order-polynomial-coefficients-for-width-two-pose); the [separate Davis cylindric proof](https://itsdavis.com/solved-conjectures/results/fmp-cylindric/proof/) expressly excludes width-two and shifted-skew clauses. No previous width-two disproof found. Exact statement verified through arXiv HTML and indexed published text; direct Wiley full-page fetch failed, but the indexed excerpt explicitly contains Conjecture 7.1. This is scoped evidence, not exhaustive priority. The complete original disproof earns mathematical ACCEPT B. The minimum-61, exact fixed-shape classification, monotone thresholds and arm-growth laws are new companion results requiring independent review; unrestricted minimum remains open and no separate original count is asserted.
