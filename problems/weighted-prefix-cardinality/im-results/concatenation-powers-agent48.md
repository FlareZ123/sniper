# Concatenation powers erase the Shor discrepancy; strict Kraft-gap theorem

Agent 48, 2026-12-06. New companion results to Kraizberg's weighted-prefix cardinality question. They eliminate a natural superlinear-gap amplification strategy, but do not settle the general O(n) alternative or the full pure-b existence question. Independent review and priority pending.

## 1. General theorem: uniform strict Bernoulli gap

Let A be an alphabet of size s>=2 and C a finite UD code of nonempty words of maximum length K. For a probability vector p=(p_1,...,p_s), write S_C(p)=sum_{w in C} product_i p_i^{count_i(w)}. Suppose rho=max over the closed probability simplex S_C(p)<1.

**Theorem.** For every positive integer r with (rK+1)^{s-1} rho^r <= 1, the r-fold concatenation code C^r is commutatively equivalent to a prefix code. In particular all sufficiently large r have exact cardinality and full letter-count profile equality, stronger than weighted-prefix equality for any letter weights. UD ensures |C^r|=|C|^r. The theorem actually holds for formal multiset powers of any finite word multiset satisfying the uniform gap; no other UD property is needed in the proof.

Proof. For length k<=rK and type j=(j_1,...,j_s), sum j_i=k, let B(k,j) be the number of words with that type, the multinomial coefficient. Given any desired finite histogram h(l,c), the exact prefix feasibility criterion is
```
sum_{l<=k,c<=j} h(l,c) B(k-l,j-c) <= B(k,j)    for every k,j.    (1)
```
Necessity: a prefix-free set's cones of extensions to depth k are disjoint. Sufficiency: choose words by increasing depth. At a type j, the earlier chosen leaves occupy exactly the terms with l<k in (1), regardless of their letter ordering. Thus at least h(k,j) free words remain, which can be chosen. Different types at the same depth are disjoint. Induct. This gives a literal prefix code.

For k>0 take p_i=j_i/k. The probability of empirical type j under independent p-letters is at least (k+1)^(-(s-1)): j is a mode, and there are at most (k+1)^(s-1) types. To verify the mode claim directly, any type l with a positive count where j_i=0 has probability zero. For others, the ratio of type-l to type-j probabilities is the product over j_i>0 of (j_i!/l_i!) j_i^(l_i-j_i). If l_i>j_i, its factor is a product of j_i/(j_i+h) for h=1,...,l_i-j_i, each <=1. If l_i<j_i, its factor is a product of integers <=j_i divided by j_i, again <=1. Thus the claimed lower bound follows.

Multiply the left of (1) for the histogram of C^r by product p_i^{j_i}. Each individual contribution associated with a word w of length l and type c is its probability p(w) times the probability of type j-c in k-l independent further letters. The latter is <=1. Sum over C^r to obtain at most S_C(p)^r<=rho^r. The right of (1) times product p_i^{j_i} is the type-j probability and is >=(k+1)^(-(s-1)). The multiplier is positive with the convention 0^0=1; cancellation establishes (1). At depth 0 both desired count and occupancy are zero because C has no empty word. At depths beyond rK no new leaves are demanded. QED.

## 2. Concrete uniform gap when every codeword contains every letter

For any finite UD code C with no word consisting solely of a given letter a_i, let N>2K. Then C union {a_i^N} is UD, by A73's [long pure-letter extension lemma](review-agent73.md): in any concatenation, maximal a_i-runs have at most 2K original letters from old factors; division by N recovers inserted pure-letter factors, deleting their blocks recovers the old concatenation, and UD recovers old factors and insertion boundaries. The usual biased Kraft inequality gives S_C(p)+p_i^N<=1.

In particular, if C contains no pure-letter word for **any** of its s letters, apply this separately to each i with N=2K+1. Since some p_i>=1/s, rho<=1-s^(-2K-1). This supplies an explicit eventual-power bound independent of the particular code C. The hypothesis "no pure-letter word" is weaker than "every word contains every letter" for s>2; it is the former that is used. We make no assertion that the same power conclusion holds for all incomplete codes with pure-letter endpoints: the uniform rho<1 argument does not cover them.

## 3. Exact all-dilation theorem for Shor's family (all t>=1 and r>=2)

Use the unswapped one-b family of A16:
```
D_t = { a^(ti+u) b a^(tj) : (i,j) in R, 0<=u<t },
R = {(0,0),(0,1),(0,7),(0,13),(0,14),(3,0),(3,2),(3,4),(3,6),
     (8,0),(8,2),(8,4),(8,6),(11,0),(11,1),(11,2)}.
```
A4/A16 already prove UD, |D_t|=16t, max length 15t; A16's exact minimum weighted replacement size is 17t-2. D_t itself is not commutatively prefix for any t because all words contain exactly one b and 16t>15t.

**Theorem.** For every t>=1 and every r>=2, D_t^r is commutatively equivalent to a prefix code of exactly (16t)^r words. Thus neither the known weighted expansion gap nor the stronger noncommutative-prefix obstruction survives ordinary concatenation powers. The letter-swapped A4 family has the identical conclusion.

Proof. A finite histogram in which each leaf has exactly r occurrences of b is commutatively prefix iff its cumulative number of leaves of length <=k is <=binom(k,r) for every k. Necessity follows by a-padding each such leaf to length k: prefix-freeness makes these padded words distinct, and they have r b's. For sufficiency, assign to each desired leaf at depth k an unused r-element subset of positions {1,...,k}, then put b in those positions and a elsewhere. Earlier assignments occupy exactly one subset each; the cumulative capacity ensures enough subsets. If two resulting leaves were prefix-comparable, their b-position subsets would coincide, contradicting distinctness.

For t=1 the polynomial F(z) for the number of a's in one-b words has coefficients
```
[1,1,0,1,0,1,0,2,1,1,1,1,2,2,2].
```
The cumulative capacity for D_1^r is sum_{i=0}^j [z^i] F(z)^r <= binom(j+r,r), for 0<=j<=14r. For r=2 and r=3 the exact inequalities are all true. [Lean certificate](../sims/WeightedPrefixAgent48.lean) computes the coefficients directly from the 16 pairs, not from an unverified histogram, and kernel-checks every inequality for both powers by decide; these two declarations have no axioms. The minimum slack is zero, final slack 179 for r=2 and 10094 for r=3. Thus there are prefix codes P2,P3 commutatively equivalent to D_1^2,D_1^3. Every integer r>=2 is a sum of 2s and 3s. The concatenation of two finite prefix codes is prefix-free: if p q is a prefix of p' q', their first factors must be comparable, hence identical; then compare the second factors. Letter-count histograms multiply under concatenation. Consequently D_1^r is commutatively prefix for all r>=2.

Now fix such a prefix code P with exactly r b's per word and the D_1^r histogram. For each p=a^(i_0) b a^(i_1) b ... b a^(i_r), replace it by all t^r words
```
a^(t i_0+u_0) b ... a^(t i_(r-1)+u_(r-1)) b a^(t i_r),
0<=u_j<t.
```
These words are prefix-free: comparability of two expanded words with the same r markers requires their first r b positions, hence first r a-run lengths, identical. Division by t recovers identical original runs and offsets. Comparing final a-run lengths would then make the original P words comparable; prefix-freeness forces identity, and so the expanded words are identical. The histogram multiplies each base monomial z^a by replacing it with z^(ta)(1+z+...+z^(t-1))^r. This is precisely the histogram of D_t^r because each factor of D_t supplies one independent offset, and UD of D_t ensures no duplicate concatenations. Hence the expanded code is a commutatively equivalent prefix code. QED.

## 4. Implications and limits

The most direct way to try turning A16's forced expansion (17t-2)/(16t) into a superlinear discrepancy was to take products of the same code. The exact all-t/all-r theorem rules this out, including the case r grows together with t. More generally, the uniform-gap theorem rules it out eventually for every fixed UD base missing all pure-letter words. Neither theorem implies a uniform bound for products of different codes, codes with pure-letter endpoints, or the original O(n) question. The Schutzenberger maximal-code commutative-equivalence conjecture is not addressed, since maximal codes need not have a strict gap.

Scoped search on 2026-12-06 for "commutative equivalence powers finite code", "concatenation powers prefix code" and "eventual commutatively prefix code" found the usual commutative-prefix characterization and maximal-code literature but no matching eventual-power theorem. This is limited priority evidence; do not claim independent verification or a new original solution count.

## 5. Formal and computational evidence

Local Lean 4.36.0-rc2: all eight declarations printed in WeightedPrefixAgent48.lean compile (Std only). The two finite Shor capacity declarations are axiom-free; the six arithmetic/rational declarations for the all-biased-Kraft obstruction in [the earlier note](radix-and-valuation-agent48.md) use only propext, Classical.choice, Quot.sound. The rational inequality is universal over rational q in [0,1]; its real extension follows by the analytic proof (or continuity and rational density). The general prefix/type theorem, power composition and dilation lifting are analytic, not claimed kernel-checked.

The separate [row-separated bayonet diagnostic](../sims/row_separated_mass_agent48.cpp) gives bounded negative evidence for A73's high-weight-prefix depletion route. For K=25 it checks all 2^24 subsets I of initial a exponents in [0,K-1] containing 0. For each I, D=(I-I)_positive. For every i in I, an exact maximum-weight independent subset J_i of [0,K-1-i] avoiding differences in D is found by include/exclude DP, using weights 2^j 3^(K-1-j) and reusing D tables. These row-separated codes are UD by the same run-recovery argument as A4. No maximum exceeds the mass of one one-b word at each length 1,...,K, namely 1-(2/3)^K. Restriction to I containing 0 is without loss for this maximum: subtract min I from every initial exponent, leaving D unchanged, decreasing lengths and increasing all word masses. This certifies the result at K=25 in that class only; not all UD codes, not all K, and no assertion about reserved-spine feasibility beyond the scalar mass obstruction.
