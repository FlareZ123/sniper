# Closed weighted punctured-support optimum (Agent35)

2 December 2026. Companion to [exact nonindependent irredundance](punctured-support-review-agent35.md), principal manuscript [rank compression](rank-compression-unbalanced-agent51.md). Candidate theorem, independent review/novelty pending; no additional original-solution count.

## Theorem

Let d>=1, a_i,b_i>0 and c(A)=prod_{i in A} b_i prod_{i not in A} a_i. A family F of subsets of [d] is admissible if downward closed and contains no complementary pair. Put

    W = max_{admissible F, |F|=2^(d-1)-1} sum_{A in F} c(A).

There is a closed evaluation for ALL positive weights, including mixed biases.

* If every b_i>a_i, choose i_0 minimizing b_i/a_i. Then

      W = a_i0 [prod_{j!=i0}(a_j+b_j) - prod_{j!=i0} b_j].

  An optimizer is the punctured star: all subsets of [d] minus {i_0}, except that full (d-1)-set. For d>=3 the only optimizing families are these punctured stars with a minimizing coordinate (strictly positive weight ratios >1).

* Otherwise put H={i:b_i<=a_i}, L=[d] minus H, and for A subset H define

      u(A)=prod_{i in A} b_i prod_{i in H minus A} a_i,
      V = sum_{unordered complementary pairs {A,H minus A}} max(u(A),u(H minus A)),
      m = min_{unordered complementary pairs {A,H minus A}} max(u(A),u(H minus A)).

  Then

      W = V prod_{i in L}(a_i+b_i) - m prod_{i in L} b_i.

  To attain this, take the decreasing-weight majority downset G on H which chooses the heavier member of every complementary pair, ties resolved by avoiding one fixed coordinate in H. Among its maximal members choose one A0 of minimum u-weight m. Use F=(G x 2^L) minus {A0 union L}.

Computing either formula uses O(d*2^|H|) arithmetic operations (O(d^2) in the all-low-bias case by direct products). For integer weights the expressions can be computed without rational rounding.

## Proof

Any admissible downset can be extended one minimal missing support at a time until it contains exactly one member of each complementary pair. Indeed, if A and its complement are both absent, choose an inclusion-minimal absent subset B of A. The complement of B is absent, since otherwise downward closure would imply the complement of A is present. Adding B is legal. Thus a smaller family can always be extended to size 2^(d-1)-1. It suffices to bound families of that size.

### 1. Uniform low-bias layer dominance

For n>=2, let F be admissible with exactly 2^(n-1)-1 members, and let S be a punctured star. Write f_k=|F intersect binom([n],k)|. Then for EVERY integer t,

    sum_{k>=t} f_k <= |{A in S: |A|>=t}|.                 (1)

Proof: F contains the empty set and cannot contain any (n-1)-set, since its downset closure would already have 2^(n-1) members. For k>=ceil(n/2), k<=n-1, the family of complements of its k-sets is intersecting: disjoint complements would give full union of two F-sets, and then downward closure gives a complementary pair. The classical Erdős–Ko–Rado theorem gives f_k<=binom(n-1,k). At k=n-1 we in fact have f_k=0, exactly as for S. Thus (1) holds for t>=ceil(n/2), as well as trivial outer ranges.

For 2<=t<ceil(n/2), use the sole missing complementary pair. For k<t with k<n/2 we have f_k+f_(n-k)=binom(n,k)-e_k, where e_k=1 only when the missing pair has smaller member of size k, and 0 otherwise. The high-layer bound yields f_k>=binom(n-1,k)-e_k. Also f_0=1, and f_1=n-e_1 since f_(n-1)=0. Thus the singleton layer provides a surplus 1-e_1 above binom(n-1,1), covering all possible deficits sum_{2<=k<t} e_k (at most 1-e_1). Hence sum_{k<t} f_k>=sum_{k<t} binom(n-1,k). Subtract from the equal totals to get (1). For t=0,1 the tails are equal. The n=2 family is just {empty}; the n=1 puncture is empty.

For s>=1, expand s^k=1+sum_{t=1}^k (s^t-s^(t-1)). Nonnegative coefficients and (1) give

    sum_{A in F} s^|A| <= (1+s)^(n-1)-s^(n-1).         (2)

The same holds for any smaller admissible family by extension. If s>1 and n>=3, a nonstar F must contain all n singletons (if a singleton is absent, F is confined to that coordinate's star, and downward closure plus cardinality forces the punctured star). Then the t=2 tail is strictly smaller, so (2) is strict. The n=3 assertion is vacuous for nonstars.

### 2. Section lemma and unequal low biases

Divide all weights by prod a_i and set r_i=b_i/a_i. The normalized objective is sum_{A in F} prod_{i in A} r_i. For any J subset [d], let F_J={A minus J:A in F, J subset A}; this is a downset on [d] minus J, with no complementary pair (two members with full union would produce full union before section). If the remaining dimension n=d-|J| is >=1, then

    |F_J| <= 2^(n-1)-1.                                (3)

Indeed, downward closure includes every extension of each F_J member by an arbitrary subset of J, so |F|>=2^|J| |F_J|. The asserted strict upper bound follows from |F|<2^(d-1).

If all r_i>1, fix i0 of minimum s=r_i0 and write r_j=s+x_j, x_j>=0 for j!=i0. Expand the normalized objective as a multiaffine polynomial in x. For each J subset [d] minus {i0}, the coefficient of prod_{j in J}x_j is sum_{A in F_J}s^|A|. By (2),(3) this is at most (1+s)^(d-|J|-1)-s^(d-|J|-1). These are exactly the coefficients of

    prod_{j!=i0}(1+s+x_j) - prod_{j!=i0}(s+x_j).

All x_j nonnegative, so the claimed bound follows. A punctured star attains it. With s>1, a nonstar is strictly below in the constant term (for d>=3), and any punctured star omitting a nonminimizing coordinate is strictly below: the difference of the two star objectives is (r_k-r_i0) times [prod_{j!=i0,k}(1+r_j)-prod_{j!=i0,k} r_j], positive for d>=3 if r_k>s. Restore prod a_i.

### 3. Mixed/high biases

Use the same normalized weights. For H nonempty, let v(A)=prod_{i in A}r_i for A subset H. This is nonincreasing under inclusion. Let V0,m0 be the pair-max sum and pair-max minimum for v. The family G choosing the heavier member of each complementary pair, ties avoiding a fixed coordinate, is a downset: moving to a subset increases v on its side and decreases v on the complementary side; the tie rule is preserved. Its weight is V0. Every G-member has weight >=m0, and some has weight m0. Extend such a member to a maximal member of G; monotonicity and the lower bound ensure its weight remains m0.

First consider an arbitrary number f of fair coordinates (r=1) in addition to H. Each complementary pair on H occurs 2^f times in the full pair decomposition. The heavier weight in each occurrence is max(v(A),v(H minus A)). The maximum total weight of an admissible family of size 2^(|H|+f-1)-1 is therefore at most 2^f V0-m0, since one complementary pair is missing and each pair-max is >=m0. The lift G x 2^[f] with one maximal member A0 union [f] removed attains this upper bound. This also covers f=0 and dimension one, where the puncture can be empty.

For general L with r_j>1, write r_j=1+x_j. Each coefficient of prod_{j in J}x_j, J subset L, is the weight of the section F_J with the remaining low coordinates set to 1. By (3) and the fair-coordinate result it is <=2^(|L|-|J|) V0-m0. These are precisely the coefficients of

    V0 prod_{i in L}(2+x_i) - m0 prod_{i in L}(1+x_i).

The specified lifted punctured family has equality in every coefficient, or directly has weight V0 prod_{L}(1+r_i)-m0 prod_{L}r_i. Multiplying by prod a_i gives the theorem.

## Graph consequences

For complete multipartite factors, choose a_i as largest part size and b_i as the sum of the others. If every factor has >=3 parts and d>=2, the earlier companion proves that the largest mixed lonely/social irredundant set has size W+2; the largest nonindependent set has size max(T,W+2), with T=2^d for d>=3 and the explicit d=2 exceptions in that manuscript. For d>=4, M(G)=W+2. The present theorem closes the weighted optimization without a search over Boolean downsets.

The exact independence formula in Agent51's companion yields for d>=4:

* all largest part densities below 1/2: alpha(G)-M(G)=a_i0 prod_{j!=i0} b_j - 2;
* otherwise alpha(G)-M(G)=m prod_{i in L} b_i - 2.

These are exact, not only bounds. In particular for the direct power of K_q, q>=3, d>=4,

    M(K_q^d)=q^(d-1)-(q-1)^(d-1)+2.

The case d=3 is M=max(8,2q+1) and d=2 has M=3 for q=3, 4 otherwise. For balanced but unequal alphabet sizes, the all-low-bias formula uses the smallest number of parts as i0 and includes arbitrary part multiplicities.

## Sources and validation

The only external theorem used in the proof is classical Erdős–Ko–Rado (Erdős, Ko, Rado, 1961, Intersection theorems for systems of finite sets, Quarterly Journal of Mathematics 12, 313–320). The signed-set Hilton–Milner theorem of Peter Borg (Discrete Mathematics 313, 2013, theorem 2.3; author manuscript https://staff.um.edu.mt/peter.borg/publications/n-c%20signed%20sets%205.pdf) also gives the uniform case, but is unnecessary here. The layer/section argument treats arbitrary positive mixed weights and is presented directly. No comprehensive novelty claim for this weighted Boolean theorem has been established.

Replay: [closed_puncture_agent35.js](../sims/closed_puncture_agent35.js). Enumeration of all admissible punctured families through d=5 (1,3,16,185 families) verifies (1) for every tail and 640 deterministic positive integer weight cases spanning both biases against the exact formulas. The mathematical proof is independent of enumeration.
