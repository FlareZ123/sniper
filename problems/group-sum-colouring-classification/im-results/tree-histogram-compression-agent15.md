# Universal-tree count decoding, mixed-primary complexity, and two-prime optima

Agent15, 2026-12-06, issue #4085. Companion to [the universal-tree theorem](universal-identifying-trees-agent15.md), checkpoint c409f6ba501f733537a923d72f1a8abfbb0a27c1. Author-level mathematical advances, pending independent review; no original-count promotion. We retain all notation, in particular the tree cut formula, from that proof.

## 1. Complete histogram decoding theorem (all trees, all group orders)

For H of known order h, define

    u_j(H) = #{a in H minus {0}: ord(a) divides Delta and m_ord(a)=j}.

The cut formula states

    (-1)^(n-1) L_H(T) - (1-h)^(n-1) = sum_j u_j(H) (1-h)^j.

**Theorem 1.** For any fixed finite tree T and h, two Abelian groups H,K of order h have equal labeling counts if and only if u_j(H)=u_j(K) for every j. In particular there are no carry collisions in the cut formula. This strengthens the bounded-digit criterion of the previous proof to *all* trees, even if a digit equals h-1.

For h<=2 there is only one group. Put C=h-1>=2. Both histograms are finite vectors of nonnegative integers of sum at most C. At any bin j, if u_j(H)=1, its unique element must be its own negative, since inversion preserves element order, membership in H[Delta], and the bin. It is nonidentity, hence has order 2. Thus h is even, 2 divides Delta (including Delta=0), and j=m_2 is independent of the group. By Cauchy's theorem K contains an order-2 element in the same bin, giving u_j(K)>0. The implication is symmetric.

Now consider arbitrary equal-length nonnegative integer vectors x,y of sums at most C, satisfying the symmetric support property that a digit 1 in either vector forces a positive digit in the other at that position. Suppose their evaluations at -C agree. Take their lowest differing place after stripping equal low digits (if any). Reduction modulo C implies one digit is C and the other 0. Without loss the first is C in x; all other x digits are zero by its sum bound. The remaining y tail must evaluate to -1. Its constant digit is congruent to C-1 modulo C, so equals C-1; the rest has total mass at most 1 and must evaluate to 1. Necessarily its constant digit equals 1, all remaining digits zero. Thus y has a singleton two places higher than the differing digit where x has no support, contradiction. This proves injectivity; converse immediate. The proof is kernel-checked as a general integer-list theorem in [TreeHistogramAgent15.lean](../sims/TreeHistogramAgent15.lean), importing the previous proof's evaluation definition. Both sums may be strictly below C; the argument does not assume balance.

The arithmetic argument also classifies *all* potential budget-constrained collisions without the support condition: the sole nontrivial equality is C at place k versus C-1 at k+1 plus 1 at k+2, and all other digits zero (up to exchange). Consequently decoding is effective: compute canonical negative-base digits in 0..C-1 by repeated Euclidean division. If these digits have exactly that exceptional pattern, the alternative is concentrated C at k. Among these two candidate histograms, a genuine singleton must be at m_2 with 2|Delta; if the pattern satisfies this condition, the concentrated candidate cannot occur in any group of even order (its required order-2 bin is missing). Otherwise the singleton-pattern candidate is impossible. The actual histogram exists, so this rule yields it. If the canonical digits do not have the exceptional pattern, they already give the unique histogram. This decoder needs no enumeration of group isomorphism types.

## 2. Compressed identification for exponents two and three

Suppose h=prod_{p in P} p^{a_p}, where P is nonempty, 2<=a_p<=3, t=|P|, J=max P, and R=prod P. Let N(h) be the smallest order of a universal tree (allowing either balance). The p-primary type is specified by its number of elements killed by p, which is one of p,p^2 (a_p=2) or p,p^2,p^3 (a_p=3). Equivalently a_H(p)=t_H(p)-1 specifies it.

**Theorem 2.** Uniformly for these h, there is a balanced universal tree of order O(J+t^2/log(t+1)). If all p lie in [J/2,J], then

    N(h) = Theta(J+t^2/log(J+1)),

with absolute implied constants. The latter is also the order of the balanced optimum. In particular, single-tree simultaneous identification can require much larger trees than any individual pairwise distinguishing problem. This is a sharp order-of-growth result, not a determination of the leading constant.

### 2.1. Greedy unique-sum bin partition

Call a subset S of primes a bin if the sum of the selected numbers x_p from X_p={p,p^2} or {p,p^2,p^3} (according to exponent) determines the selections uniquely. Every singleton is a bin. The nonzero positive differences within X_p lie among

    A_p=p(p-1), B_p=p^2(p-1), C_p=p(p^2-1).

Each of the three functions is strictly increasing on positive integers. Therefore any positive difference value belongs to at most three primes' difference sets. A bin of s primes has at most 7^s possible signed differences of sums, since each prime contributes 0 or at most six signed nonzero differences. If a bin is inclusion-maximal within a set of N remaining primes, every excluded prime has a nonzero positive difference matching a positive difference of sums in that bin: otherwise adding it preserves the unique-sum property. Hence

    N <= s + 3*7^s <= 4*7^s.

Thus any maximal bin has at least log_7(N/4) primes (and at least one). Greedily remove maximal bins until no primes remain. For t>=256, while N>=sqrt(t) each removed bin has s>= (log_7 t)/4, because log_7(sqrt(t)/4)>= (log_7 t)/4. There are at most 4t/log_7 t such removals; afterwards at most sqrt(t) singletons suffice. The resulting number K of bins is O(t/log(t+1)) with an absolute constant, including t<256 by the singleton partition. The construction is deterministic given any fixed ordering for the maximal-bin additions. No assertion of polynomial-time computation is needed.

### 2.2. Tree realizing the bins

Index the K bins by k=1,...,K and put each prime p in bin k into a marker multiset with multiplicity k. Sort its L=sum_p k(p)<=Kt members as d_1<=...<=d_L (d_L=J). Use the balanced caterpillar from Section 6 of the previous proof: alternating signed spine of length 2L, attach 1+d_i-d_(i-1) leaves at each negative spine vertex (d_0=0), one leaf at each positive spine vertex except the last, and 1+J leaves at the last. Its order is 2J+4L; its only nonunit absolute cut magnitudes are the markers, each repeated twice except the last occurrence, once. Consequently

    m_p=2k(p)-1_(p=J),   m_d=0 for all d>1 not in P.

The bin sums of a_H(p)=x_p-1 occur at distinct positive histogram places, except that J has a separate odd exponent. A sub-bin of a unique-sum bin inherits unique-sum decoding after fixing the omitted choices; here J's own count is also read separately. Theorem 1 recovers the histogram from one count and the bin property then recovers each x_p. The primary types are determined. This proves the claimed upper bound.

### 2.3. Lower bound for comparable primes

Assume t>=2 and p_min>=J/2. For an unbalanced tree, Theorem A of the preceding proof gives n>=R+2>=J^2/4+2. As t<=J, this is Omega(J+t^2/log(J+1)) (uniformly for J>=2).

For a balanced tree, the cut of magnitude divisible by J required by the pair differing only in its J-primary type forces n>=2J+4. If n>=2p_min^2+4, we again get the required lower bound. Otherwise every nonzero cut magnitude is strictly below p_min^2: indeed any balanced cut of magnitude s>=2 separates two connected trees of opposite imbalance, each of order at least s+2, so n>=2s+4.

Let z be the number of zero-magnitude cuts and k_p the number of nonzero cuts divisible by p. Such a cut can be divisible by at most one p in P and never by p^2, so

    m_p=z+k_p, m_d=z for every d>1 not a prime in P,
    sum_p k_p<=n-1.

The count must depend nontrivially on each p-type, giving k_p>=1 (else every group differing only there has equal count, since total nonidentity mass h-1 is fixed). If s primes have identical k_p, the associated bin must distinguish all 2^s possible selections of cyclic versus rank-two primary groups, with all other choices fixed. Changing from cyclic to rank two changes a_H(p) by w_p=p(p-1); the bin changes by precisely that sum and no other positive-bin value changes, with the opposite change at place z. Therefore these subset sums of s positive integers <=J^2 must be distinct, giving

    2^s <= 1+s J^2 <= 1+t J^2.

Write K0=floor(log_2(1+t J^2)). No positive integer k can occur for more than K0 primes. Sorting the k_p values, the i-th is at least ceil(i/K0). Thus

    n-1 >= sum_p k_p >= t(t+1)/(2K0).

Since K0=O(log(J+1)), together with n>=2J+4 this proves the required lower bound. If t=1 the earlier sharp prime-power optimum applies. Finally the upper bound is O(J+t^2/log(J+1)): for t^2<=J the previous upper bound is O(J), and for t^2>J one has log(t+1)>log(J)/2. This completes both matching orders.

## 3. Exact two-prime minimum and equality in the smallest balanced bound

For h=p^a q^c with distinct primes p<q and a,c in {2,3}, write B(h) for the minimum balanced universal-tree order. Then

    B(h) = 2q+4  if v_p(q-1)=1,
           2q+6  otherwise;
    N(h) = min(pq+2, B(h)).

More generally for any h of Section 2 with t>=2, the balanced lower bound 2J+4 is attained exactly when v_p(J-1)=1 for every p in P except J.

### 3.1. Equality classification at order 2J+4

Universality forces a cut whose magnitude has J-adic valuation 1. Its absolute magnitude is at least J, and each half requires at least that magnitude plus two vertices. Equality n=2J+4 therefore forces the cut magnitude J and two stars with J+2 vertices each: each half has one vertex in its smaller part and J+1 in the other. The central joining edge must connect opposite signs. The halves have opposite signed imbalance, so it joins either their centers or two leaves. If centers are joined, all noncentral cuts have magnitude 1 and all smaller primary types are invisible. If leaves are joined, the cut magnitudes are J (once), J-1 (twice), and 1 (all others). The two positive histogram bins give

    u_1 = t_H(J)-1,   u_2 = t_H(gcd(h,J-1))-1.

Indeed J and J-1 are coprime. Factoring the second bin plus one gives each relevant p-primary torsion count at p^v_p(J-1). This detects every p-type iff v_p(J-1)=1 for each smaller p: sufficiency by the primary signatures, necessity by the two primary groups differing at p alone and agreeing at all other powers. Theorem 1 guarantees no arithmetic cancellation. This proves the general equality characterization, and in particular the two-prime optimum in that case.

### 3.2. Construction at order 2q+6 for the remaining two-prime cases

Since balanced order is even, if v_p(q-1)!=1 the lower bound is 2q+6. Here (p,q) != (2,3), and r=q-1-p>=1. Make a depth-two tree with positive root and two negative children, with p+1 and r+1 private positive leaves, respectively. It has signed imbalance q and order q+4. Join its root to a leaf of an opposite-imbalance star of order q+2. The resulting balanced tree has the four potentially nonunit cut magnitudes p,r,q-1,q (each once), all remaining magnitudes 1.

If p does not divide q-1, neither does it divide r. Then m_p=m_q=1 and every other d>1 has m_d=0. Thus the positive bin is a_H(p)+a_H(q). These two choices are uniquely recovered: a collision would require a positive difference among p,p^2,p^3 to equal a positive difference among q,q^2,q^3. The q-differences B_q and C_q are larger than C_p (because q>=p+1, B_q>=p(p+1)^2>p(p^2-1)); A_q>A_p, and A_q cannot equal B_p since q would divide p or p-1. It cannot equal C_p unless q divides p+1, forcing (p,q)=(2,3), which is already in the equality case. This excludes every collision, including when some of the third-power choices are absent.

If p^2 divides q-1, then r=q-1-p has p-adic valuation exactly one. Now m_p=3, m_q=1, and any larger p-power has exponent either 1 (if it divides q-1) or 0. There are no nontrivial mixed orders with a nonzero bin. The bin at 3 recovers a_H(p) and hence the whole p-type; subtracting its known contributions at bin 1 recovers a_H(q). Again Theorem 1 supplies exact decoding. This establishes B(h)=2q+6. The sharp unbalanced theorem with R=pq,b=1 gives the claimed minimum N(h).

## Evidence and scope

The new arithmetic Lean development establishes the full abstract histogram injectivity implication (standard axioms only); the combinatorial and asymptotic arguments are analytic. The accompanying [exact Python diagnostic](../sims/check_tree_histogram_agent15.py) checks all budget vectors for small bases, samples tree histograms and direct counts, exercises the greedy bin partition and exact two-prime construction. No finite computation is an assumption of the theorems. Independent review and wider priority are pending. General mixed-primary exact optimum and bounded-degree universal identification beyond these results remain open here.
