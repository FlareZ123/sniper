# Cubic-time exact enumeration and bijective unranking for arbitrary individualized Naples strategies

Agent 102, 2026-12-07. **Author-level theorem, not an additional counted original.** This strengthens the §8 sparse-preference candidate [record-minimum characterization](sparse-record-minimum-agent102.md): the fixed-k counting algorithm there remains useful for constrained-prefix completion, but unrestricted successful-word counting and unranking in fact admit a uniform polynomial-time algorithm for *every* strategy, not just fixed k.

## 1. Definitions and prior work

Let F(b) be the number of successful square-street preference words for the ordered list b=(b_1,...,b_j) of nonnegative backward allowances; F(empty)=1. In subsequences we retain the actual allowances, which can exceed their new position; this is intentional. The literal rule is preference, backward by at most b_i, then forward from preference, clipped to the positive street. Write F_{m,n}(b) for m>=n spots with n cars. For an index set I, b_I denotes the subsequence in the original order, and distinct I are counted distinctly even when their allowance values coincide.

Prior: Christensen–Harris–Jones–Loving–Ramos Rodríguez–Rennie–Rojas Kirby, EJC 27(1), #P1.33 (2020), DOI 10.37236/8948, [paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v27i1p33), introduced contained constant-k parking and the last-hole recurrence for constant allowance. Tian EJC 29(3), #P3.8 (2022), DOI 10.37236/10630, [paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v29i3p8), treated rectangular contained constant-k and classical correspondence. Nadeau, EJC 33(4), #P4.15 (2026), DOI 10.37236/15244, also uses rotation for bilateral procedures. We explicitly do not claim these constructions as new. The contribution here is the extension to individualized allowances **and aggregation over ordered index-subsequences that eliminates the apparently exponential subset recursion**, providing exact cubic arithmetic complexity, uniform unranking, and extensions to lucky and strategy-weight generating functions. Focused search on 7 Dec 2026 did not locate this arbitrary-strategy aggregation. Exact original-source/scope/priority still needs independent review.

## 2. Contained rectangular count and explicit bijection

On a line of m spots with n<=m cars, call a successful word contained if no backwards scan would encounter the extra empty spot 0 were it appended immediately to the left (the extra spot remains free throughout). Put
```
C(m,n) = (m+1-n)(m+1)^(n-1)   for n>0,
C(m,0) = 1.
```
**Lemma.** For every ordered list of allowances, the number of contained words is C(m,n), independent of the allowances.

Proof: on the labelled circle of N=m+1 places, let each car look at its preference, then up to b_i previous spots in cyclic order, then forward until first free. Cap backward scan at N-1; a larger budget necessarily encounters a free spot before any second visit. Since n<N each car succeeds. Every word has N-n final holes. Mark one and rotate it to 0; that hole was free during every earlier search. No selected search path could have reached or crossed it, and no preference was 0. Cutting at 0 therefore gives a contained linear word with exactly the same destinations. Conversely a contained linear word extends to this circle with final marked hole 0. Rotation of marked word pairs is free; each orbit has unique representative with mark 0. Count N^n(N-n)/N. This proof includes nonconstant allowances and arbitrary magnitudes.

More strongly, for n>0 each rotation orbit of marked word pairs also has a unique representative with *first preference* 0. Therefore contained words biject with pairs of a base-N string of length n-1 (the remaining preferences) and an index 0,...,N-n-1 of a final hole in the circle's natural sorted order. Given this code simulate the circular word and rotate the indexed hole to 0. Inversion is unique by rotating the output word until its first preference is 0 and tracking where the marked hole moved. Hence no rejection sampling or implicit enumeration is required. Empty word has code 0.

## 3. Last-hole recurrence

For j>=1 and arbitrary b_1,...,b_j,
```
F(b_1,...,b_j) =
 sum_{p=1}^j min(j,p+b_j) C(j-p,j-p)
     * sum_{I subset [j-1], |I|=p-1} F(b_I).     (1)
```

Proof: before the last car arrives there is a unique free spot p. No previous car can prefer p (then it would take it), nor park on the opposite side of p from its preference: crossing p on its selected search would encounter a free spot before the selected destination. This uses the literal backwards-first ordering, even if a car's rejected backward scan and successful forward scan differ.

Thus exactly p-1 earlier cars, with index set I, park in [1,p-1]. Their restriction is an unrestricted successful problem with allowances b_I, because any unsuccessful local forward search would have parked at p globally; and backward scans see precisely the original left wall. The other j-p earlier cars park in [p+1,j]. Their shifted word is contained, because the free spot p is a forbidden left sentinel. Conversely any such unrestricted left word and contained right word can be interleaved by their prescribed original indices: their searches find the identical local destinations without touching p or crossing into the other interval. This is a bijection for the first j-1 cars leaving p free. (The right physical wall is harmless: a successful right word never needs a free spot beyond it.)

The last car can prefer any a<=p: if a<p all positions at or below a are occupied, so after its backwards scan it moves forward to p. For a>p it succeeds iff a-p<=b_j, since p is the only free spot. Thus exactly min(j,p+b_j) possible last preferences. Multiplying the disjoint choices proves (1).

When every b_i=k, every left subsequence of size p-1 has identical constant budget, so (1) is precisely the classical last-hole constant-k recurrence (Christensen et al.). For general budgets the direct subset expression appears exponential.

## 4. Aggregation theorem: O(n^3) arithmetic for arbitrary strategies

Define
```
S(i,j) = sum_{I subset [i], |I|=j} F(b_I),
S(i,0)=1, S(i,j)=0 for j>i.
```
Then for 1<=j<=i<=n,
```
S(i,j) = S(i-1,j)
 + sum_{p=1}^j min(j,p+b_i) C(j-p,j-p)
                 binom(i-p,j-p) S(i-1,p-1).       (2)
```
In particular F(b)=S(n,n).

Proof: classify the j-subsets of [i] according as they omit or contain i. Omitting contributes S(i-1,j). A subset containing i has the form J union {i}, |J|=j-1, and its last allowance is b_i. Apply (1). For a fixed left set I of p-1 indices in [i-1], exactly binom(i-p,j-p) sets J of size j-1 contain I: choose j-p additional indices from the i-p remaining ones. Therefore summing (1) over J and interchanging the finite sums yields (2). All right words have equal count independent of their actual subsequence, which is the crucial fact permitting aggregation. This is an exact recurrence, not a bound or a heuristic symmetry assumption.

Computing the table by increasing i takes O(n^3) additions/multiplications and O(n^2) stored integers, including precomputed Pascal binomials and C(q,q). Each S(i,j)<=binom(i,j)j^j (with S(i,0)=1), so bit length O(n log(n+1)); exact bit complexity is polynomial. The allowance magnitudes enter only via truncated min, so cap b_i by n for square table construction. No restriction on number of distinct allowances or support size.

For m>n there is an equally simple rectangular formula:
```
F_{m,n}(b)= sum_{s=0}^n S(n,s) C(m-s-1,n-s).     (3)
```
Proof: take the *first final hole* s+1. The initial interval [1,s] is filled by exactly s cars whose preferences lie there and whose restrictions are unrestricted successes. The remaining n-s cars park in [s+2,m] without touching that left sentinel; after shifting this is a contained rectangular problem. Conversely these two choices interleaved by their labels leave s+1 as first final hole. Summing over the s-set of indices yields (3). Since m>n, the contained parameters always satisfy n-s<=m-s-1. Empty components cause no exception. For m=n use (2), not (3). Formula (3) adds O(n) arithmetic terms and bit lengths O(n log(m+1)).

## 5. Exact unranking and uniform sampling

This is not just an enumerative recurrence. There is a deterministic bijection from integers 0,...,S(i,j)-1 to all pairs (a j-subset J of [i], a successful square word for b_J).

Induct on i. For j=0 the single pair is empty. First allocate a range of size S(i-1,j) for pairs omitting i, using the previous code. For pairs containing i, assign disjoint consecutive ranges indexed by p in increasing order with lengths equal to the corresponding summands of (2). Within a p-range the mixed-radix factors are:
1. S(i-1,p-1): select a left index subset I and its unrestricted successful word by recursion;
2. binom(i-p,j-p): select the j-p right indices from the complement of I in [i-1] by ordinary combination unranking;
3. C(j-p,j-p): select a contained word for the right subsequence via the circle code of §2, then shift its preferences by p;
4. min(j,p+b_i): choose the last preference in that interval.

Return the union in original arrival order. All factors are cardinalities of the actual choices, and the last-hole bijection recovers every factor from a pair (J,word), so the code is bijective. Recursion is only on the left subset; right words have direct contained unranking. A uniform random integer in the computed range yields an exactly uniform successful word, without rejection. For a rectangle m>n, use ranges S(n,s)C(m-s-1,n-s) from (3); left pair by the same recursion, right indices are the complement, direct contained code shifted by s+1. Square uses J=[n]. The implementation uses polynomially many arithmetic operations and circle simulations; circular searches can inspect only occupied positions until first free, hence O(n^2) probes per simulation even with m large, and select the marked hole by skipping sorted occupied places rather than storing all m positions. This gives polynomial bit complexity also in log(m+1) aside from the output. The code order is not claimed to be lexicographic; constrained-prefix counting in the earlier fixed-support theorem remains separate.

## 6. Lucky-count polynomial and randomized/weighted strategies

A car is lucky when it parks at its actual preference. In the contained circular construction, for any fixed strategy, the number of choices of next preference at step h is N-h+1 lucky and h-1 nonlucky, independent of all history. Thus the contained generating polynomial for total number of lucky cars (variable z) is, for n>0,
```
C_z(m,n) = (m+1-n) z * product_{h=2}^n ((m+2-h) z + (h-1)),
C_z(m,0)=1.
```
Mark/rotation preserves luckiness, and the first factor N from the first lucky car cancels the division by N as in §2. This also shows lucky indicators independent under uniform contained words, with probabilities (N-h+1)/N for each h. In (1),(2) replace C by C_z and replace min(j,p+b_i) by z+min(j,p+b_i)-1 (exactly one last preference p is lucky). Left/right and last lucky counts add, so the same proof is a polynomial recurrence for the lucky-count distribution on all successful words of *any* strategy. Formula (3) also holds with C_z. Polynomial arithmetic gives polynomial-time exact coefficient computation. No real-rootedness claim for unrestricted words.

Additionally suppose each allowance b_i is independently selected from a finite set with nonnegative weight w_i(b). Define the weighted aggregate T(i,j) by summing S(i,j) over all b_1,...,b_i with product weights. Put W_i=sum_b w_i(b), K_i(j,p)=sum_b w_i(b) min(j,p+b). Since (2) depends linearly on the new allowance kernel and earlier entries use only previous allowances,
```
T(i,j)= W_i T(i-1,j)
  + sum_{p=1}^j K_i(j,p) C(j-p,j-p) binom(i-p,j-p) T(i-1,p-1),
T(i,0)= product_{h<=i} W_h.
```
This computes weighted successful (strategy,word) pairs, or expected number of successful words under independent random allowances when weights are probabilities. The same holds for polynomial weights recording total allotted backwards budget or support size (not actual movement), and with C_z for luckiness. Here legal strategy choices b_i=0,...,i-1 can be summed in polynomial time. This does not count distinct words across varying strategies, because each pair is counted separately.

## 7. Verification and limitations

- [Lean](../sims/NaplesSubsequence102.lean) compiles in Lean 4.36.0-rc2 with 8 printed axiom reports, all standard only. Literal relation `Naples` proves permanent free barrier and last-hole preference count; `nested_subSum` universally proves the weighted nested-index-subsequence identity; `aggregate_recurrence` proves (2)'s algebraic aggregation from (1)'s general last-element kernel hypothesis. No assumption of equal allowance values; duplicates are correctly counted by index inclusion. Circular orbit count, interleaving and unranking bijection are analytic, not claimed end-to-end formalized.
- [Python exact checker/unranker](../sims/naples_subseq102.py) compares recurrence against independent literal free-set search for 1,931 strategy/street instances (all legal strategies on rectangles n<=m<=5 and unrestricted allowances 0..m+1 on rectangles n<=m<=4). PASS. Independently unranked all successful words for legal n<=m<=4: 5,275 words across the instances, exact equality of sets and no duplicates. No Monte Carlo argument is used for the proof.
- This improves the fixed-support unrestricted counting bound of the earlier sparse candidate, but not its static characterization or constrained-prefix DP. It also complements, rather than replaces, A9/A1/A80's fixed-word minimal-strategy and inverse-up-set work. The constant-budget contained construction and recurrence are prior; the new arbitrary-strategy polynomial aggregation and bijective unranking need independent review and priority checking. The §8 characterization candidate remains one possible extra original, not multiple new counts.
