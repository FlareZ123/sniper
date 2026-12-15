# Adaptive primary projections for graph-restricted sums: complete least-prime-7 theorem

Agent39, 2026-12-15. **Author-level proof; independent review pending.** This strengthens the exact local logarithm/Hermite graph transfer in [mixed-prime-graph-transfer-agent39.md](mixed-prime-graph-transfer-agent39.md), blob `f93e3286d4786e1306afca3c89c9b0dbfc1a470d`. In particular it closes the remaining least-prime-7 mixed-torsion odd-cycle bound unconditionally. No extra original-problem count: the unequal-list general conjecture is already disproved in even length.

## 1. Statements

Let G be an abelian group, p its least finite nonidentity order (infinity for torsion-free), and A_1,...,A_n finite lists (sets) of sizes at least 2. Let E=sum(|A_i|-2). For p odd define K(p) by the following guaranteed caps:

| Least prime p | Guaranteed cap K(p) |
| --- | ---: |
| 3,5,7 | p |
| 11,13 | 9 |
| 17,19,23 | 10 |
| 29 through 53 | 11 |
| 59 through 71 | 12 |
| 73 or larger | 13 |

Then the circular image C and path image L satisfy
```
|C| >= max(0,min(K(p), E-2)).
|L| >= min(K(p), p-1, E+1).
```
In particular the full original odd-cycle bound holds in every group with least prime 3,5,7, regardless of mixed-prime torsion, and every even cycle with E>=p+2 has at least p sums for these primes. For larger p the explicit cap is a lower bound, not a purported optimum. The prior arbitrary-group p=2 and torsion-free results remain separate.

More generally, for a target size c<p, compute the first bad-degree threshold b_q for each prime q>=p: the least t<=c for which a nonzero integer coefficient of
```
Q_{H,t}(X)=(sum_i X_i)^t product_{ij in E(H)}(X_i-X_j)
```
is divisible by q, where H ranges over disjoint unions of paths and cycles (length-two cycle has the doubled edge). If no such t exists, put b_q=infinity. Thresholds for arbitrary lengths are finitely computable by the zero-variable elimination, component splitting and M(1)^2=I compression in the preceding manuscript. For this range q>t the disconnected multinomial coefficient adds no new prime divisor.

Sort the thresholds b_q<=c-1 into b_1<=...<=b_l (one entry per distinct prime, not per coefficient). The following sufficient condition guarantees the complete integer-Hermite obstruction to any cover by c target sums:
```
k*c - b_{k-1} - (k-1)*b_k <= c-2, for every 2<=k<=l.  (H)
```
The condition is vacuous for l<=1. It is substantially weaker than requiring at most one bad prime in the entire group. One may restrict the thresholds to actual prime components, when known.

## 2. Local transfer principle (dependency)

Use the exact local nilpotent-logarithm lemma of the preceding manuscript. At a primary projection to a q-group, aggregate input weights in each fiber; for each projected tuple keep the subgraph of edges with equal projections and restrict the target to the corresponding sum fiber. If each such local weighted graph polynomial is zero in its characteristic-zero monomial box, then the global leading homogeneous graph polynomial Q_{H,t} is zero modulo q in the box of total input weights. If q is t-good (t<b_q), this is also zero over Q. The argument applies to arbitrary positive integer input weights and nonnegative target weights; here the target elements in the full group carry unit weights. Their projections can coincide, giving target-fiber weights. On fixing previous projections, the remaining target points are still distinct.

To make the precise inductive assertion, suppose for every actual input tuple a the graph polynomial formed by the equal-coordinate edges and the matching target weight is zero over Q in the box with individual input weights at a. Call this the local vanishing hypothesis. It passes to the fiber subproblems on any primary projection: an edge can be fully equal only if its projected endpoints are equal, and a target can match only within the fixed sum fiber. This does not depend on the input support sizes or exponent caps. An ordinary restricted-sum cover gives this hypothesis immediately in the unit-weight local boxes, since every tuple either has a forbidden equal edge or its sum is a target.

## 3. Bad subsets and adaptive integer tameness

Decompose a finite abelian G into its distinct primary components. For a finite set S of distinct target elements define D(S) to be the set of primes where the projection of S is nonconstant. If |S|>=2 then D(S) is nonempty. Call S bad when |S|>=2 and b_q<=|S| for every q in D(S). This is only a potential coefficient obstruction, not a counterexample.

**Lemma (integer tameness).** Under the local vanishing hypothesis, if the unit-weight target set T contains no bad subset, the global polynomial Q_{H,|T|} is zero over Q in the box of total input weights.

Proof by induction on the number of primary components. For empty/singleton T, every odd q is good for t<=1 (the exact spectra, or elementary orientation coefficients), so take any component. Otherwise, since T itself is not bad, choose q in D(T) with b_q>|T|. For each projected sum, the target fiber T_s is a proper subset, still distinct on the remaining components; any subset of T_s has the same distinguishing primes before and after removing q, because q is constant there. Therefore no fiber has a bad subset. The local hypothesis passes to the fiber subproblems, and induction gives integer vanishing for each. The primary transfer gives global vanishing mod q, and goodness for |T| gives integer vanishing. If no components remain, the single tuple in the trivial group is exactly the local box, so the assertion is the hypothesis. This proves the lemma, including target-empty fibers. Choices of primary component may differ between fibers.

**Corollary (one outer component).** For the original target C of size c, if there exists a primary prime q0 that belongs to D(S) for every bad subset S of C, project first to q0. All target fibers have no bad subset, because q0 is constant there. Apply the lemma to each and then the primary transfer at q0. No goodness is required at q0 itself; the resulting global Q_{H,c} vanishes mod q0. If there are no bad subsets, use any primary prime. This reduces the group problem to finding a common distinguishing prime.

## 4. A quantitative intersection lemma

Assume a finite nonempty family of bad subsets has empty intersection of its distinguishing-prime sets. Choose an inclusion-minimal such family S_1,...,S_k, k>=2; each D(S_j) is nonempty. No S_j is the full C, since D(C) contains every other D(S_i) and would be redundant. Reorder so s_1=|S_1|<=s_2<=...<=s_k<=c-1.

By minimality, for each j there is q_j in every D(S_i) for i≠j but not in D(S_j). These q_j are distinct: q_j lies in D(S_h) for h≠j, whereas q_h does not. In particular q_2,...,q_k are in D(S_1), hence their thresholds are <=s_1. All k thresholds are <=s_2 (q_1 lies in D(S_2)). Sorting all possible thresholds <=c-1 gives
```
s_1 >= b_{k-1},    s_2 >= b_k,
sum_j s_j >= b_{k-1}+(k-1)b_k.
```
On the other hand, the intersection of the actual subsets S_j can contain at most one element: two distinct elements in it would differ in some primary projection, giving a prime in every D(S_j). The union bound on their complements in C yields
```
c-1 <= sum_j (c-s_j) <= k*c-b_{k-1}-(k-1)b_k.
```
Condition (H) contradicts this. Hence all bad subsets have a common distinguishing prime, as required. This argument bounds the actual finite family without enumerating target-set configurations. It also explains why only thresholds strictly below c matter: the full C cannot occur in a minimal contradictory family, and every other subset has size at most c-1.

## 5. Exact thresholds and consequences

The earlier compressed-matrix enumeration gives b_11=5, b_19=6, b_7=6, with no other prime>=7 at t<=6. In particular at c<=6 and p>=7 there is at most one threshold <=c-1 (11, at c=6). Thus (H) is vacuous and every cover by c<=6 has global Q vanishing modulo some primary prime. This proves the complete least-prime-7 theorem after the final coefficient contradiction below.

For larger caps we enumerate thresholds through t=12 using [the exact finite checker](../sims/adaptive_graph_thresholds39.py). The connected positive-exponent enumeration is a complete enumeration up to pair compression, not a graph-size cutoff. It independently uses the literal coefficient crosschecks from the preceding checker. For clarity the threshold sets needed through t=11 for q>=11 are:

| First degree t | Primes q>=11 with b_q=t |
| ---: | --- |
| 0..4 | none |
| 5 | 11 |
| 6 | 19 |
| 7 | 13,29 |
| 8 | 17,23,37,41,43 |
| 9 | 31 |
| 10 | 47,53,59,61,67,71,73,109,127,137,193 |
| 11 | 79,89,149 |

For p=11 and c<=8, (H) holds; for p>=13 the same conclusion follows by removing the prime 11, which only increases the sorted thresholds. For p>=17 and c<=9 it holds; p>=29 and c<=10; p>=59 and c<=11; p>=73 and c<=12. Verification is the displayed elementary inequality for every k from 2 to the number of thresholds <=c-1. Thus all c<K(p) and c<p satisfy (H). Only the threshold degrees through 11 are needed for the guaranteed cap 13. The t=12 enumeration is supplementary. The checker prints the first failure of this sufficient criterion when examined; failure of (H) is not evidence that the sumset bound is false.

## 6. Contradiction for a putative small sumset

Let c=|C|<min(K(p),E-2), or c=|L|<min(K(p),p-1,E+1) for the path. Since c<p and (H) holds, the original cover by its own restricted image gives Q_{H,c} zero in the full box modulo some primary prime q>=p by sections 2–4.

If a list has size >=p+1, the prior weighted-recoloring argument handles the circular and path bounds directly; in the circular saturated regime it uses a second list of size>=3 or one of size>=p+2. Otherwise all original exponent caps d_i=|A_i|-1 are <p<=q. For cycles shrink them to E'=c+3; by the earlier exact-three-layer theorem when E' is q,q+1,q+2, and the at-most-three reduction when E'<=q-1, one obtains a nonzero coefficient Q_{H,t} with c<=t<q in a subbox. For paths shrink to E'=c; A62's endpoint reduction gives c<=t<=c+1<q. These are precisely the prior polynomial nonvanishing steps, not an appeal to embedding the entire mixed-prime group into a field. In either case Q_{H,t}=(sum X_i)^(t-c) Q_{H,c}; hence the latter cannot vanish in the larger box. Contradiction.

For an arbitrary abelian group, restrict to the finitely generated subgroup of all list elements, then reduce its free part modulo a sufficiently large good prime preserving the finite lists and relevant sums. Such a prime exists by the finite threshold spectrum. Its addition does not create a bad threshold or damage (H). The resulting finite group has all prime divisors >=p (if the original least prime is finite). Proper projected tuples lift to proper original tuples. The bound follows in the original group. If the subgroup is entirely torsion-free the prior torsion-free theorem suffices directly.

## 7. Remaining work and evidence

This is a proof of the complete p=7 odd-cycle bound, not another finite-length search. It also gives the uniform higher-prime cap table independently of the number of primary components or ranks. The exact local logarithm interpolation depends on the earlier primary formal-group embedding and the pinned graph-transfer proof; independent reviewers should check both. The threshold enumeration has exact integer arithmetic; no randomness or empirical extrapolation. General mixed-prime saturation at p>=11 remains open. Condition (H) may fail for abstract target configurations even without any actual sumset cover (e.g. at p=11, c=9, four primary coordinates with thresholds 5,6,7,7 and two distinct coordinate outliers in each plus a common zero). Thus further progress requires geometry of actual fibers, not just repeating the prime spectra or trying more fixed projection orders.
