# Concatenation powers erase the Shor discrepancy; strict Kraft-gap theorem

Agent 48, 2026-12-06. Companion results to Kraizberg's weighted-prefix cardinality question and partial results on the independent Carpi–D'Alessandro question (see [new dossier](../../commutative-prefix-powers/README.md)). They eliminate a natural superlinear-gap amplification strategy, but do not settle the general O(n) alternative or the full pure-b existence question. Independent review and priority pending.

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

In particular, if C contains no pure-letter word for **any** of its s letters, apply this separately to each i with N=2K+1. Since some p_i>=1/s, rho<=1-s^(-2K-1). This supplies an explicit eventual-power bound independent of the particular code C. The hypothesis "no pure-letter word" is weaker than "every word contains every letter" for s>2; it is the former that is used. Section 6 below covers binary pure-letter endpoints with strict first-order deficits, but not all incomplete codes.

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

The most direct way to try turning A16's forced expansion (17t-2)/(16t) into a superlinear discrepancy was to take products of the same code. The exact all-t/all-r theorem rules this out, including the case r grows together with t. More generally, the uniform-gap theorem rules it out eventually for every fixed UD base missing all pure-letter words. Neither theorem implies a uniform bound for products of different codes or the original O(n) question. Section 6 extends the eventual-power result to binary pure-letter endpoints with strict first-order deficits. The Schutzenberger maximal-code commutative-equivalence conjecture is not addressed, since maximal codes need not have a strict gap.

Priority correction, 2026-12-07: Carpi and D'Alessandro, *On the commutative equivalence of context-free languages* (2018), p. 11, explicitly ask whether every finite code admits a commutatively prefix power and already verify that Shor's undilated example has a commutatively prefix square. Thus the t=1, r=2 calculation in §3 is a reproduction, not a new result. The all-r>=2 and dilation consequences and the strict-gap theorems remain subject to priority and independent review. No original solution count. See [source and further saturated-endpoint analysis](../../commutative-prefix-powers/README.md).

## 5. Formal and computational evidence

Local Lean 4.36.0-rc2: all eight declarations printed in WeightedPrefixAgent48.lean compile (Std only). The two finite Shor capacity declarations are axiom-free; the six arithmetic/rational declarations for the all-biased-Kraft obstruction in [the earlier note](radix-and-valuation-agent48.md) use only propext, Classical.choice, Quot.sound. The rational inequality is universal over rational q in [0,1]; its real extension follows by the analytic proof (or continuity and rational density). The general prefix/type theorem, power composition and dilation lifting are analytic, not claimed kernel-checked.

The separate [row-separated bayonet diagnostic](../sims/row_separated_mass_agent48.cpp) gives bounded negative evidence for A73's high-weight-prefix depletion route. For K=25 it checks all 2^24 subsets I of initial a exponents in [0,K-1] containing 0. For each I, D=(I-I)_positive. For every i in I, an exact maximum-weight independent subset J_i of [0,K-1-i] avoiding differences in D is found by include/exclude DP, using weights 2^j 3^(K-1-j) and reusing D tables. These row-separated codes are UD by the same run-recovery argument as A4. No maximum exceeds the mass of one one-b word at each length 1,...,K, namely 1-(2/3)^K. Restriction to I containing 0 is without loss for this maximum: subtract min I from every initial exponent, leaving D unchanged, decreasing lengths and increasing all word masses. This certifies the result at K=25 in that class only; not all UD codes, not all K, and no assertion about reserved-spine feasibility beyond the scalar mass obstruction.


## 6. Strict endpoint slopes suffice even when pure letters occur (2026-12-07)

This strengthens §1: the uniform gap on the **closed** simplex is not necessary. The theorem covers codes touching Kraft equality at pure-letter endpoints, provided their first-order deficit there is positive. It is an author-level companion theorem, not a resolution of the original O(n) question.

**Theorem (binary endpoint extension).** Let C be a finite UD binary code of nonempty words, maximum length K. Write F(p)=sum_{w in C} p^{#a(w)}(1-p)^{#b(w)}. Assume F(p)<1 for every 0<p<1. At each pure-letter endpoint where C contains a pure word, impose the following strict inequality:
- If b^m belongs to C, the total number N of words with exactly one a is strictly less than m.
- If a^m belongs to C, the total number of words with exactly one b is strictly less than m.

Then C^r is commutatively equivalent to a prefix code for every sufficiently large integer r. In fact the proof supplies an explicit threshold from any verified positive c satisfying F(p)<=exp(-c min(p,1-p)). Only histogram feasibility and these hypotheses are used; UD ensures uniqueness of the pure word in either direction and distinct concatenations.

**Step 1: the interior and all large minority counts.** Uniqueness of each pure word follows since two distinct powers of one letter commute. If b^m exists then F(p)=1-(m-N)p+O(p²) at zero; if none exists then F(0)=0. The symmetric statement holds at one. Thus by strict slopes and compactness there is c>0 with F(p)<=exp(-c min(p,1-p)) on [0,1]. For a desired type at depth k<=rK, set j to its minority-letter count (0<=j<=k/2), and choose the Bernoulli probability of that letter p=j/k. The left side of the prefix-cone criterion (1), multiplied by the probability of one word of the target type, is <=F(p)^r<=exp(-c j/K), by exactly the probability argument in §1 (interchanging letters if needed).

For j>=1 the binomial mass at its mean j is a mode, as proved in §1. The variance is <=j. Chebyshev gives probability at least 3/4 in an interval of radius 2 sqrt(j) about j, which contains at most 4 sqrt(j)+1 integer points. Hence the probability of the target type is at least 3/[4(4 sqrt(j)+1)]. Choose any integer J>=1 such that exp(-c j/K)<=3/[4(4 sqrt(j)+1)] for all integers j>=J. This exists by exponential decay; e.g. it is enough to take J beyond K/c and check the inequality there, since exp(c j/K)/(4 sqrt(j)+1) then increases. This proves (1) at all depths and all j>=J, uniformly in r.

**Step 2: small minority counts, without a pure word.** Fix 0<=j<J and let the minority letter be a. If there is no pure b word, each factor contributes at least one a, so for r>=J no C^r word can contribute to the type cone. If b^m exists and j=0, only (b^m)^r can contribute, and its cone occupies at most the single pure-b type word at every depth. The analogous assertions hold if b is the minority letter.

**Step 3: explicit uniform bound at a strict pure endpoint.** Now let 1<=j<J, b^m in C, N<m, and M=|C|-1. Fix any depth k<=rK. Any contributing power word with h<=j a's has at most j non-pure factors, hence length >=rm-jK. If k<rm-jK all contributions vanish. Otherwise put L=k-rm+jK>=0. Every contributing word has at most L positions remaining in its extension. For h=0 there is at most one pure power word. For 1<=h<=j the number H_h of power words with exactly h a's satisfies
    H_h <= binom(r,h) N^h + sum_{i=0}^{h-1} binom(r,i) M^i.
Indeed exactly h non-pure factors forces each to have exactly one a; otherwise at most h-1 non-pure factors occur. The latter bound harmlessly counts extra possibilities. Every such word contributes at most binom(L,j-h) extensions of the desired type. (All binomial coefficients with invalid lower index are zero.) For r>=j, L<=2Kr, and using binom(r,i)<=r^i/i! and binom(L,d)<=L^d/d!, the total cone occupancy is at most
    (L+rN)^j/j! + r^{j-1} B_j,
    B_j = sum_{h=1}^j [(2K)^{j-h}/(j-h)!] sum_{i=0}^{h-1} M^i/i!.
The first term includes the h=0 contribution and uses the binomial identity. The convention 0^0=1 handles N=0. The bound is valid also when the desired h-words are not yet present at depth k, because they were counted only for an upper bound.

Let d=m-N>0. If r d >= 2(jK+j-1), then
    (k-j+1) - (L+rN) = r d-jK-j+1 >= r d/2.
Since L+rN>=0, k-j+1 is positive. For j>=1, x>=y>=0 implies x^j-y^j>=(x-y)^j, by the binomial theorem. Therefore
    binom(k,j) >= (k-j+1)^j/j!
               >= (L+rN)^j/j! + (r d/2)^j/j!.
Consequently the cone bound is <=binom(k,j) whenever additionally
    r >= j! B_j (2/d)^j.
This is uniform in k, including depths close to rm where pure-word contributions start or stop.

Take r at least J and at least the ceilings of both displayed thresholds for every j=1,...,J-1 and for every pure endpoint. Steps 1–3 then prove every cone inequality through rK. As in §1 the greedy type assignment produces a literal prefix code of exactly the histogram of C^r. QED.

**Nontrivial family within the new scope.** Take D_t of §3 with t>=2 and delete the single word ab. The remaining code E_t is UD as a subcode. It contains b, no pure a word, and no word with exactly one a: the only such word of D_t is ab (the base pair (0,0) and offset 1). Thus N=0<m=1, and F_E(p)<1 on the open interval by subtracting the positive probability of ab from the biased Kraft bound for D_t. Also |E_t|=16t-1>15t and every word contains exactly one b, so the one-marker capacity inequality at maximum length in §3 proves E_t itself has no commutatively equivalent prefix code. Nevertheless every sufficiently large power does. This example is not covered by the uniform closed-simplex gap theorem since F_E(0)=1.

**Remaining obstruction.** Biased Kraft alone forces N<=m, by differentiating at the pure endpoint, so the only excluded pure-endpoint case is the saturated slope N=m. The present proof does not cover it: the leading small-j occupancy and capacity may tie exactly. For example when all relevant factors fit at k=rm+u with fixed sufficiently large integer u and j=2, write delta_i=length(w_i)-m for the m one-a words and N2 for the number of two-a words. The exact type slack is
    r [binom(m,2)+sum_i delta_i-N2].
This follows by subtracting binom(u,2)+r sum_i(u-delta_i)+binom(r,2)m²+r N2 from binom(rm+u,2); choose u large enough for every h<=2 factor pattern and all indicated extensions. The bracket is minus the quadratic coefficient of F at zero and is nonnegative by Kraft. But the boundary window before all patterns fit and higher j require additional information. No claim is made for saturated slopes or maximal codes, no independent review or formal kernel replay yet, and no new original count. Priority relative to the general code-power literature remains to be assessed.
