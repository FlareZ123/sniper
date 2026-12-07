# Complete rank-four no-pure-a weighted prefix theorem (arbitrary pure-b exponent)

**Author-level proof, 2026-12-07, Agent 40.** This closes the arbitrary-marker rank-four/no-pure-a frontier. The general Kraizberg linear-cardinality question remains open. This is a fixed-rank partial result, not a new original problem count. Independent review, scoped priority review, and end-to-end formalization remain pending.

## Statement

Let C be any finite uniquely decodable binary code such that every word has at least one b and at most four a's. The maximum literal word length is unrestricted. Write A(w), B(w) for the respective letter counts. Every signed virtual upper-rank weighted tail is nonnegative, so there is a prefix code P with exactly the same per-length sums of 2^A. Moreover

- |P| <= 8|C|, and ||P|-|C|| <= 7|C|;
- if b^m belongs to C, |P| <= 8|C|-7, for any m>=1.

No pure-b marker is required. There is at most one such marker, since distinct pure powers of b would violate UD. The earlier rank-three theorem and separate rank-four marker-b / marker-bb results are included. The new argument closes every exponent m>=3 and all marker-free signed tails.

## Reduction to finitely many inequalities

Use the signed-tail criterion of [A4](rank-tail-and-full-ray-agent4.md). Let z mark b-count, V_i(z)=sum_{w:A(w)=i} z^B(w), A=1-z (in the following generating function identities), and define U_0 by A U_0=1-V_0 and A U_i=U_{i-1}-V_i. For j>=1,
```
H_j = [U_(j-1) - sum_(i>=j) (2z)^(i-j) V_i]/(1-3z).
```
The coefficient at S is
```
H_j[S] = g(j,S)-g(j,S-m)-sum_(i=1..4,t=1..S) c(i,j,S-t) V_i[t],
g(r,k)=0 if k<0, g(0,k)=3^k for k>=0,
g(r,k)=sum_(v=0..k) binom(v+r-1,r-1)3^(k-v) for r>=1,
c(i,j,k)=g(j-i,k) if i<j, otherwise 2^(i-j)g(0,k-i+j).
```
When b^m is absent use m=infinity. At fixed S, every m>S is equivalent to an absent marker; the implementation represents this by m=S+1. Deleting all words of B>S preserves UD and the coefficient. Since all costs are nonnegative, zero-cost words may also be deleted. For j>=5, H_j=H_4/(1-z)^(j-4), so only j=1..4 matter.

The [run-restricted tail bound](run-restricted-tail-agent40.md) gives H_j[S]>0 for S>=j+2 (j=1..4) for all these codes, regardless of earlier signs. In particular S<=5 exhausts the exceptional degrees. The m=1 case is [A4's rank-four proof](rank-four-no-pure-agent4.md) (H3,H4 plus low virtual inventories); m=2 is [A40's marker-bb proof](rank-four-m2-agent40.md). At S=0 all tails equal 1. For the remaining m>=3 or absent cases, the first two b-degrees are handled by the census below.

## Exact low census and inexpensive certificates

There are exactly 48 positive-a words with A<=4 and B in {1,2}: 14 at B=1 and 34 at B=2. The exact Sardinas–Patterson incremental closure and dominance search in [rank4_profiles_agent40.cpp](../sims/rank4_profiles_agent40.cpp) enumerates all feasible low profiles without a marker. Adding any particular marker only restricts this set. The marker-free census has 5,615 coordinatewise maximal profiles and 27,754 profiles in their downset. The maximal cumulative B=1 counts for A<=j are 2,3,4,5 respectively, whereas g(j,1)=3+j. Hence S=1 cannot fail. The search stores the downset of every realized profile and safely prunes a branch if even its coordinatewise upper bound belongs to that downset. SP inclusion testing maintains all reachable nonempty residuals; reaching the empty word certifies non-UD.

For each remaining (j,S,m), use each maximal profile as a componentwise upper bound on the B<=2 counts; for B>=3 use the literal binomial bound, refined to the trimmed-core exterior capacity when the marker is present (see [run automaton and normalized-list bounds](run-automaton-agent40.md)). The latter bound for a-count i>=2 and b-count t is
```
L(i,t,m)=sum_(k=0..t) binom(k+i-2,i-2) min(m,t-k+1),
L(1,t,m)=min(m,t+1).
```
For absent marker m=S+1 this equals the ordinary literal bound for t<=S.

Use exact rational weighted Kraft inequalities at the pairs (x,y) in the replay: Bernoulli pairs x+y=1, independent-run pairs y=1/(1+x+...+x^8), and x=2/3,y=11/32 justified by the deterministic run automaton. Each has sum_w x^A(w)y^B(w)<=1. With the marker subtracted if present, remaining budget K=1-y^m. A fractional knapsack maximizing the integer coefficient-cost objective over the count bounds and this single weighted budget is solved by decreasing score-to-weight ratio. If the upper bound is strictly below B+1, the integer objective is <=B. All comparisons are exact. This certifies every finite case except the following six:
```
(j,S,m)  = (3,3,4), (4,3,3), (4,3,4), (4,4,3), (4,4,4), (4,4,5).
```
The first, third and sixth use m=S+1, meaning absent marker. The replay verifies this list rather than silently accepting a new exceptional case.

## Stronger necessary inequalities with fixed low counts

For each of those six cases, enumerate the **entire** low downset, not just its maximal elements. Fix the low positive-a polynomial F0(x,z) with B<=2 and let Fh consist of the remaining positive-cost candidate types. Let J=z^m for a present marker, and zero otherwise. UD makes the coefficients of
```
G = 1/(1-J-F0-Fh)
```
count distinct literal words. Write G0=1/(1-J-F0), W=G0^2. Then G >= G0+W Fh coefficientwise (expand geometrically in Fh).

All words lie in D4* with D4={a^p b a^q : p+q<=4}. Its literal coefficients cap(b,a) are obtained by a deterministic dynamic program. Start with state u equal to the initial a-run, 0<=u<=4. Between consecutive b's allow g in [0,8-u] and move to v=max(0,u+g-4), adding g to the a-count. End with a trailing a-run between 0 and 4-u. Each literal word is counted once, not once per possible segmentation. Thus cap-G0 bounds W Fh coefficientwise, giving linear constraints in the high counts. Only b-degree through 7 is used; there is no assumption concerning larger concatenations.

For a present marker, let E enumerate nonempty normalized lists with positive-a first and last codeword and arbitrary interior pure-b markers. Exact identities:
```
E/(1-J)=(1-J)G-1,
E=(1-J)^2 G-(1-J).
```
The coefficients of E/(1-J) satisfy L(i,t,m) above, by adding exterior marker copies to a normalized realization; total exterior-run sums and the at-most-m core bound both apply. The cumulative coefficients of E through t satisfy
```
sum_(k=0..t) binom(k+i-2,i-2) min(m,binom(t-k+2,2))
```
for i>=2 (for i=1 use min(m,binom(t+2,2))). These bounds are proved in the run-automaton note using the at-most-m realizations of each trimmed core by residue padding and the number of literal exterior splits. Multiplying the G expansion by (1-J) or (1-J)^2 retains nonnegative coefficients in every term that contains Fh: G0=(1-J)^(-1) sum_r (F0/(1-J))^r. Hence the linear contributions (1-J)W Fh and (1-J)^2 W Fh, the latter cumulatively, can be subtracted from the corresponding capacities. This is not subtraction of an arbitrary coefficientwise inequality by a signed polynomial.

[far4_bounds.cpp](../sims/far4_bounds.cpp) builds these constraints, intersects all individual upper bounds, then uses 123 exact weighted Kraft pairs and fractional-knapsack upper bounds. The additional pairs are certified by positive rational-vector inequalities y M4(x) q<=q; q is obtained from 12 integer matrix iterations, y is rounded **down** to a rational with denominator 10000 and explicitly checked. Every bound is integer/rational. For each low profile surviving this relaxation it writes the exact low counts and required high objective score B+1, where B is the available tail coefficient after all low contributions. Results:

| j | S | marker m (S+1=absent) | Remaining low profiles | Reversal-reduced B=1 bases |
|---|---|---|---|---|
| 3 | 3 | 4 | 220 | 109 |
| 4 | 3 | 3 | 2039 | 290 |
| 4 | 3 | 4 | 6224 | 546 |
| 4 | 4 | 3 | 2 | 1 |
| 4 | 4 | 4 | 445 | 99 |
| 4 | 4 | 5 | 1955 | 287 |

## Exact literal closure

[rank4_far_target_agent40.cpp](../sims/rank4_far_target_agent40.cpp) excludes every target in that table. It enumerates all 2^14 subsets of the B=1 literal pool, requires a target's exact profile, optionally inserts b^m, tests full SP, and keeps one representative per reversal orbit. Reversal preserves UD and the histogram. For each base, B=2 and high positive-cost words individually compatible with it form finite candidate pools; all have length <=8. Branch include/exclude over B=2 until an exact target profile is realized. Maintain SP closure on actual selected sets, intersections of pair compatibility neighborhoods, and full residual filtering after extensions. Branch viability requires exact target low counts between the selected counts and selected plus remaining candidate counts. A zero-cost omitted word is unnecessary for any counterexample. Every high extension is searched with exact SP closure as well.

The pruning bounds are necessary conditions only:
1. A UD extension forms a clique in the graph with edges when a pair can be added to the current fixed code. A greedy independent-class partition bounds its score by the sum of each class's maximum score. The joint B=2/high partition also bounds the remaining required low score plus high score. When S=3, all retained high types have score one; counting classes bounds their number.
2. Charge **all** the target low counts against the Kraft budget, not just the low words already selected. For any integers l>=0,d>0 and remaining mass K, every high clique's score is at most (l K + sum_classes max(0,max_w(d score(w)-l mass(w))))/d. The heuristic selects one valid multiplier per rational pair; the only floating comparison selects that multiplier, never decides pruning. Integer arithmetic makes all pruning comparisons.
3. For S=3, among each color class the highest rank has smallest mass, and all high scores equal one. Take the needed number of smallest class-minimum masses for a necessary mass bound.
4. For S=4 each independent class allows only zero or one vertex. For each of nine parameter pairs, take the lower convex envelope of its (score,mass) options including (0,0). At equal score keep only minimum mass; delete dominated options; compute increasing positive slopes by exact cross multiplication. Adding the per-class envelopes and sorting their segments by slope gives a fractional lower mass bound for any clique attaining the needed score. Indeed any actual choice is on or above its class envelope; relaxing segment precedence only reduces the minimum. The bound is rounded up because the actual scaled mass is integer. All arithmetic is exact.
5. For a present marker, enumerate normalized factorizations already realized by the selected code, restricted to each trimmed core with A<=4,B<=S. At most m realizations per core, so at most the remaining capacity of that core can be filled by additional singleton words. Take their largest scores. This is safe even if a candidate has a core already represented by a nonsingleton factorization.
6. Recompute high pair compatibility against the complete selected low code before high search. Every deletion is justified by SP failure. For a reversal-symmetric fixed base, it is also safe to retain one representative of each complete low reversal orbit. The densest final base is sharded instead by all 64 choices of its last six B=2 candidates; this disjoint cover disables that latter reversal reduction.

The search covers all bases above. In the last case, ranges [0,220), [220,250), [250,282), [282,286), and base 286 with shard ranges [0,8),[8,16),[16,32),[32,64) all returned PASS. For the dense base alone there were 408,614 low nodes, 57,416 high nodes, and 418,473,038 SP calls over all four shard batches. Degree-three absent-marker case was partitioned [0,300),[300,540),[540,546); all passed. Remaining cases passed without sharding. Each finite computation terminated; no stochastic assumption or time-limited search is used as evidence. Earlier batches ran equivalent, weaker versions of some of these necessary bounds, and the final wrapper uses the stronger code for all batches.

## Replay, audit status and conclusion

Run from the dossier's sims directory:
```
python3 check_rank4_m2_agent40.py
python3 check_rank4_far_agent40.py
```
The second wrapper compiles C++17 sources, recomputes the marker-free census and all rational pairs, checks the exact exceptional-case list, rebuilds every target file, and runs all disjoint search ranges with asserted base counts. The component runs were completed locally; the consolidated wrapper assembles the same checks. Hashes of the three new exact sources:
- far4_bounds.cpp: 7da84ec9ed56e070f57b77593353879be8c505d2
- rank4_far_target_agent40.cpp: b57d1585605d51beae511b5292f9fe736855ea12
- check_rank4_far_agent40.py: 534385c0a2a33013476119cb8549dd6d6964cb23

Word encodings use <=9 bits, proper residuals <=8 bits, candidate sets <=256 bits. In the bounds program, b-degree <=7 implies lengths <=35 for concatenations; counts are bounded by literal binary strings, and product coefficients by at most 36 such counts. Kraft denominator scales are <=100^4*10000^4 at S<=4, and weighted comparisons multiply these only by small counts/scores, well within signed 128-bit range. No solver's floating-point feasibility verdict is used. Lean checks the independent analytic run-restricted threshold and the run-automaton scalar inequalities (linked above), not the full C++ census. The computation and mathematical assembly await independent nonauthor review.

Since all remaining tail coefficients are nonnegative, A4's greedy criterion yields P. A prefix code has at most one pure-b leaf, just as a UD code has at most one pure-b word. Parity of each per-length total forces this leaf to occur at exactly the input marker length if present, and nowhere otherwise. Every other output leaf has weight at least 2; every input positive-a leaf has weight at most 16. Thus |P|<=8|C| and with marker |P|<=1+8(|C|-1)=8|C|-7. The absolute discrepancy is at most 7|C|, including when P shrinks. This establishes the full stated fixed-rank subclass, not a uniform linear bound across unbounded a-counts.
