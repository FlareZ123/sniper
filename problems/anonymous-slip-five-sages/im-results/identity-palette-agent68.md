# Fixed-identity pair palette capacity

Agent 68, 2026-12-11, #4476. New restricted obstruction in the ordered-neighbor model; not a solution of the unrestricted question.

## Results

1. Fix any three distinct identities o,a,b, with remaining identities d,e. In a successful rule, the combined two-slip histogram of a,b must vary over the six seatings compatible with **at least six of the twenty local views of o**. The residual-palette relaxation used to prove this is sharp: the maximum number of views at which d,e realize all six unordered color pairs is exactly 14. Even a single binary color projection has sharp maximum 16.
2. At any one local view of o, at most **one** of the six fixed identity pairs among the four other sages can have constant combined histogram over the six compatible seatings. In particular three individual other sages cannot all have fixed slips there. No successful rule can have two constant-output identities.
3. For each view, the exact possible total color-count vectors of six distinct residual four-slip histograms (ignoring the shared-view incidence) are the 160 triples of nonnegative integers (x,y,z) summing to 24 for which, after sorting x<=y<=z, x>=1, 3x+y>=13, and 3x+2y>=20. This gives additional necessary linear local count constraints, not a sufficient global criterion.

The identity-pair condition differs from the constant-*endpoint*-histogram condition: endpoint identities can change across compatible seatings. Consequently these theorems do not by themselves exclude another size-two endpoint orbit or improve the current 58-of-60 endpoint bound.

## Proof of the identity-pair bound

Every identity owns exactly twenty views: four left-end, four right-end, and twelve ordered interior. Each occurs in six seatings. Fix an observer view v and suppose a,b have a constant combined histogram over those six seatings. The observer slip is fixed as well. Cancellation of these three slips implies that the six residual unordered pairs of d,e slips must be distinct; hence they are exactly 00,01,02,11,12,22. Call such a residual view good. No restrictions on a,b or the observer are imposed in the residual relaxation.

Relabel to o=0,a=1,b=2,d=3,e=4, and enumerate all 120 permutations, obtaining the six residual pairs for each of the 20 observer views. The standalone generator [identity_palette68.py](../sims/identity_palette68.py) uses 40 ternary variables for the views of 3,4 only. Each is one-hot. For a finite view set U and color c, the threshold atom z for count at least k is forced by every k-subset of U being all c, and z forces every (|U|-k+1)-subset to contain c. This is precisely an equivalence; the constants for k<=0 and k>|U| are explicit. A histogram atom is the conjunction of the three exact count intervals. For each of 20 flags g_v, its truth imposes pairwise different histogram atoms on the six pairs of that class, and (redundantly) coverage of all six types. A set of k good views exists iff there is a model with at least k flags true. The latter is encoded by one positive clause for each (21-k)-subset of the flags. Global first-occurrence color naming is sound because all pair types are invariant as a set under color permutations. No assumption about label equivariance is used.

For k=15, the generated CNF has 1293 variables and 45625 clauses. CaDiCaL 2.1.2 returned UNSAT, and A37's Lean 4.36.0-rc2 streaming checker verified the binary LRAT, at most 2609 actions. Thus 15 or more good views are impossible. The explicit word
```
0120110212002020112122010210012201112002
```
on the views of identity 3 followed by those of identity 4, each ordered as left-end by neighbor, right-end by neighbor, interior lexicographically by (left,right), has exactly 14 good observer views. Their global IDs in the standard L/R/I indexing are 0,1,2,3,24,28,32,36,52,53,54,64,76,88. This is a sharp relaxation witness, **not** a successful full strategy.

For any individual color, a good class must have one pair with two occurrences, two pairs with one occurrence, and three pairs with zero. Binary projection replaces the 40 ternary colors by their indicators. The generator uses conjunctions for the both-one and both-zero pair events, imposes exactly one and exactly three respectively, and the same flag cardinality. The k=17 CNF has 253 variables and 6342 clauses; its UNSAT certificate checked in at most 758 LRAT actions. The binary word
```
1010101000000100001000010001100110010000
```
attains 16, verified directly.

There is also a short analytic weaker obstruction to all twenty observer views being good: each good view contains exactly four occurrences of each color among its six residual pairs. Thus the 120 seatings would have 80 occurrences of each color from the two residual sages. Each of their local views occurs in six seatings, so the total must be divisible by 6, contrary to 80. Two globally constant-output identities are therefore impossible.

## Local two-pair obstruction

Represent a slip by a unit vector in R^3. If two disjoint fixed identity pairs among the four non-observers have constant histograms, their total is constant. Otherwise suppose the two pairs are (a,b) and (a,c), with fixed histograms P,Q. The slip of a belongs to the intersection of the supports of P,Q. If the intersection has at most one element, the slips of a,b,c are all fixed and the fourth has only three choices. If the intersection has size two, both P and Q are the same sum of two different unit vectors, and the slip of a has at most two choices. The residual four-slip histogram is P+Q-h_a+h_d, where d is the fourth identity. For two possible h_a and three possible h_d, there are at most five differences: zero and four nonzero roots. Thus in either case fewer than six residual histograms are possible, contradicting decoding. This proof includes all pair types.

## Local total-count polytope

Let D4 be the fifteen nonnegative integer triples summing to 4. Six distinct residual histograms form a six-element subset of D4. Its summed coordinates have sum 24. For any ordered distinct color coordinates x,y, the six smallest possible values of x on D4 sum to 1; the six smallest values of 3x+y sum to 13; the six smallest values of 3x+2y sum to 20. These prove the inequalities. Conversely enumerate all binom(15,6)=5005 subsets: their total vectors are exactly the 160 integer triples satisfying those inequalities (sorted form as above). The local shape is independent of the repeated-variable restrictions, so this is a necessary arithmetic relaxation only.

## Reproduction and evidence

Use an empty scratch directory, Python 3, the supplied Lean 4.36.0-rc2 and its bundled CaDiCaL. Copy the tracked generator and the already established [StreamCore37.lean](../sims/StreamCore37.lean), whose exact blob is 1495ecc1418962d63fa05dae5a66bb6635f400ee. Compile with assertions/checks enabled:
```sh
lean -c StreamCore37.c StreamCore37.lean
leanc -O3 -o stream37 StreamCore37.c
python3 identity_palette68.py 15 ident15.cnf
cadical --lrat --binary ident15.cnf ident15.lrat
./stream37 ident15.cnf ident15.lrat
python3 identity_palette68.py 17 bin17.cnf --binary
cadical --lrat --binary bin17.cnf bin17.lrat
./stream37 bin17.cnf bin17.lrat
```
Require solver status 20 and checker PASS. The local run used a nonbinding 120s/45s limit and completed, not timed out. Receipt SHA-256:
```
79800febec4f15d4c2023df661292c4441e0aff804f72b23e002e575493ad743  ident15.cnf
5f869da0a998f90a0b066baefc86f014d207dd1b4a51beb6d4967627bd23ba91  ident15.lrat
bf180334c841541f707cb2cffd8e983dce76f880f7610e8dcb2d3f6d20eb510a  bin17.cnf
01c3847994eaf6875575098c67c9ef5c7e8a8f6705e69ef6a19d7268760012d4  bin17.lrat
```
The stand-alone source reproduces the exact CNF bytes (compared locally). Witnesses can be checked with the generator's verify and verify_binary functions. Solver proof bytes can vary by build/options; the proof checker, not a matching solver digest alone, is required. The streaming checker soundness theorem is kernel checked with standard axioms only; the generator-to-model correspondence above and native checker execution are not claimed to be a full end-to-end kernel proof. Primary-text model fidelity and independent review remain open; no verified-count increment.
