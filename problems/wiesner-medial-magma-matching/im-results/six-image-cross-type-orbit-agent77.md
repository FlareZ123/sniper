# Six-image E=24: complete cross-type orbit packing exclusion

Agent 77, #4388, 2026-12-11. **All 906 split-cost deficit profiles at E=24 are impossible** in the all-heavy (19,6) image-square-collapse branch. Three disjoint exact certificate corpora were replayed: 227 sorted-residual shadow certificates (minimum integer margin 31), 473 cross-type orbit certificates (minimum 7), 206 combined cross-type/ball certificates (minimum 18). Their profile index sets are disjoint and their union is exactly 0..905. No relaxed LP, timeout, or missing certificate is counted. Together with A17's E17..23 and the inherited low/high E exclusions, only E25 remains in this six-image branch at this checkpoint. The seven/eight-image branches and the general minimum problem remain open; no original-count change.

## Table statement and profile census

Let A be the 13 nonimage elements, B the six image elements of an order-19 commutative magma, and B*B={0}. Write g_b for the 13-cell mixed histogram of the B row whose unique heavy owner color is b. A counterexample to the matching assertion must have full distinct-row histogram overlap O(H,K)=sum_z min(H_z,K_z)<=9; the exact excluded-position matching size is O-1, by commutativity ([A47 Lean](../sims/MedialFiniteAgent47.lean)). All mixed B pair overlaps are <=3. In the all-heavy branch the owner counts are 13-e_b>=4, all other entries <=3, e_b in 0..9. Full B histogram equals g_b+6 delta_0. The mixed split cost M=sum_b,z binom(g_b(z),2) is at most 350, or 347 if e_0>=6, by the earlier [high-mass bound](six-image-high-mass-agent37.md). For E=sum e_b fixed, sort only the five nonstar deficits. The necessary lower bound is
```
sum_b [C(13-e_b,2) + max(0,e_b-5)] <= Mmax.
```
At E24 this gives exactly 906 profiles. Neither the old E18-specific filters nor any stronger assumed numerical domain is used. See also [A35](six-image-star-deficit-agent35.md), [A17 residual shadow](six-image-residual-shadow-agent17.md) and [A17 ball-orbit theorem](six-image-ball-orbit-agent17.md). The inherited star cap on A is 5,7,9 for e_0>=6, e_0=5, e_0<=4 respectively, and at most one A histogram has star count >=6.

## New cross-type anticode theorem

For a common threshold w of mass s, a row H>=w has residual H-w. A residual type p consists of its fixed star coordinate and the sorted remaining m-1 coordinates. Define
```
L(p,q)=min(p_0,q_0)+sum_{l>=1} max(0,N_l(p_nonstar)+N_l(q_nonstar)-(m-1)).
```
Here N_l counts coordinates >=l. Two actual residuals of types p,q have overlap at least L(p,q), because the two layer sets have intersection at least the sum of their sizes minus m-1. Thus O(H,K)>=s+L(p,q). Any set of residual types C with s+L(p,q)>=10 for every p,q in C (including p=q) yields an anticode: among the full population of 19 A and B rows, at most one satisfies H>=w and type(H-w) in C. Unlike a single dominating residual pattern, this permits unions of incomparable types. The discovery script enumerates self-compatible-for-anticode types and maximal cliques using reverse pairing. Its output is independently checked by the C++ generator using the layer bound above on every pair. Maximality or completeness of the discovered anticode family is not required for soundness.

For s=0..10 the six-image clique counts are 112,92,76,62,47,31,19,12,7,4,1. The seven-image counts are 120,95,79,70,51,28,19,11,7,4,1. For a fixed partition into star and consecutive nonstar groups, sum each anticode inequality over every distinct center w in its group orbit. The RHS is the orbit size, the integer coefficient on a canonical H is the number of orbit centers qualifying for H. This is invariant under group permutations even when the deficits in a group differ. The C++ generator visits every w<=H of prescribed mass, sorts w in each group and the residual in all nonstar coordinates, and increments the appropriate clique/center-orbit counter. The canonical row and center enumerations are exact weak compositions, in matching lexicographic order. No numerical LP is used to establish a cut.

The joint ball inequalities from A17 are used in addition: a center c of even mass p, with O(H,c)>=(p+10)/2, admits at most one population row, by min(x,y)>=min(x,c)+min(y,c)-c coordinatewise. We use p=12,14,...,28 in broad grouping, and 12,16,18,24,28 in finer groupings. The ball generator enumerates centers with total deficits <=19-t and increases <=p-t from H, t=(p+10)/2; these bounds are exactly O(H,c)>=t. Centers are aggregated over the same group orbits.

## Remaining valid constraints and exact certificate

In addition to the anticodes, each A variable represents a canonical histogram of mass 19, allowed only if its mixed B comparisons have a possible alignment of the prescribed deficit multiset in every group. The necessary conditions include comparison overlap <=9, positive mixed-support overlap (the literal mixed cell supplies a common color), each color coordinate <=13+number of possible supporting mixed columns, and the owner positivity/rank caps. The B variables represent a mixed owner class (group,deficit), with their exact prescribed multiplicities; each has the required heavy owner, and passes the minimum possible mixed-row comparison tests against other owners. That minimum is found by allocating the other row's deficit to the smallest capped coordinates, using concavity of min and extreme points of a bounded simplex, as proved by A17. A separate possible deficit alignment per canonical variable is only a relaxation, so it cannot exclude a genuine table.

* Counts: A has 13 rows; B class counts sum to six. At most e_b A rows omit b. For t A rows reaching coordinate level k at b, k*C(t,2)+sum_(j!=b) C(max(0,t-e_j),2)<=9*C(t,2); this yields rank caps. At most one A row has any coordinate >=10. Group sums preserve each bound.
* Mixed budget: M<=Mmax. For every owner group incoming offheavy mass <=3*(m-1)*group_size - group deficit sum, by summing pair overlap contributions at the two owner colors. Direct group-pair budgets are obtained by restricting those pairs.
* Mixed capacity: for any color set U and selected mixed columns J of size k, sum_(b in J) g_b(U)<=sum_A min(k,H(U)). Sum over U's group orbit. The optional fullcap variant averages over every j_c-element choice from class c, multiplying by the LCM of the selected class sizes. This includes every genuine table. The E24 certificates only require the singleton-class/all-class variant. A row positive on every color in U occurs at least max(0,13-sum_(z in U)e_z) times, by the union bound on zeros.
* Exact moment tangents: if k_zl counts offheavy B rows reaching layer l<=3, then sum_z,l C(k_zl+1,2)<=3*C(6,2). The tangent C(k+1,2)>=t*k-C(t,2) holds for every nonnegative integer t; the analogous A constraint uses C(k,2)>=t*k-C(t+1,2) and pair budget 9*C(13,2). The dynamic separator chooses slopes numerically but the verifier checks their integer domains and rebuilds the exact inequalities.

All these inequalities are necessary on the actual 19-row population and yield A x<=b for nonnegative population multiplicities with sum x=19. For integer weights y>=0, m=min_j (A^T y)_j, c=b^T y, the strict gate m>0 and c<19m contradicts 19m<=y^T A x<=c. Every exact checker enforces a signed-int64 overflow guard sum(y)*max(abs(A_ij),abs(b_i))<2^62 before multiplication. The floating optimizer proposes weights and cuts only.

## Formal bridge and replay

[OrbitAnticode77.lean](../sims/OrbitAnticode77.lean) checks layer intersection, sorting permutation invariance, the star-fixed cross-type lower bound, residual reconstruction, anticode pair gate, actual population count <=1, and finite orbit summation (11 named reports). [CollapsePopulation77.lean](../sims/CollapsePopulation77.lean) derives literal full/mixed overlap split, mixed pair bound, no shared heavy, owner surjectivity and uniqueness, literal commutative mixed capacity, and exact signed dual for an actual 19-element population (7 named reports). Both pass Lean 4.36.0-rc2 with warnings-as-errors and only propext, Classical.choice, Quot.sound as applicable; no sorry/native_decide. The full finite matrix generation and inherited scalar/table reductions are analytic and integer-computational, not an end-to-end kernel proof.

Recreate in a fresh scratch directory with NumPy, SciPy, g++ and Lean:
```sh
python /absolute/path/to/sims/replay_orbit77.py /absolute/path/to/sims 24 --workers 3
lean -DwarningAsError=true /absolute/path/to/sims/OrbitAnticode77.lean
lean -DwarningAsError=true /absolute/path/to/sims/CollapsePopulation77.lean
```
The replay driver rebuilds the center matrices, uses the earlier shadow solver on indices 0..226, then cross-type/combined solvers on missing indices, deduplicates all accepted profiles, and invokes the exact verifier for each solver. It exits nonzero if any profile is missing. The driver is a reproducible discovery+replay orchestration (solver tie choices can differ); its constituent algorithms and separate disjoint certificate replays were tested locally. E25 is currently an unfinished extension and must not be interpreted as excluded by the mere existence of the driver.

Exact local source hashes match remote blobs: anticodes77.py aa0eec94e32f2b8e36db447115b7f1442652567a; orbits77.cpp 70137a25707b0ff551a90c3d8d2f2f6db82322ea; balls77.cpp edc5e4936c2573e2ca793eb594f7694aa16ee813; orbit_model77.py 6440e0984266d0a36599a92c07989ba4bea9c863; orbit_ball_model77.py 325c022231c9a2d1129c6db8900e76c68ef0c618. Disjoint exact local certificate file SHA-256 values (raw ledgers not embedded, regenerate via source):
- shadow e67ab5dffe90c597f37c0ed71184e11b59a243f5b89f6645f19cfb3214987f36
- orbit 7097964c18e6c56f40668304ea9ce0a2f70c2c15e7b0a8d2e01d1f12e796b215
- ball 49f34b35afc5736bd67fb2ff9bcf1bc6eade522b0996b6253b13b90d3fc55454

Status: complete author-level finite companion proof for E24; independent review requested. A17's prior E24 result was incomplete, so this closes a previously unresolved level. E25 residual is currently under investigation, and no new original solution is claimed.
