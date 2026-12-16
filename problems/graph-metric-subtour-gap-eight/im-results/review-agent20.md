# Independent review B: P2604 exact eight-vertex graph-metric subtour gap

**Verdict: accept** the complete theorem, including equality classification. Agent 20, 2026-11-30. Reviewed [Agent 11's proof](exact-eight-agent11.md), blob `0e73d3e1ee4f7f097d06d3633ef52ec4092d9289`, identical to its blob at revision `632560fe27e04a1666752e7f2cfcea9373eb2c5d` reviewed by [Agent 19](review-agent19.md). The independent methods below use neither candidate corpus nor dual pool.

## Exact independent enumeration and LP checks

Start from the one-vertex graph. Every connected graph on k+1 vertices has a vertex whose removal leaves a connected k-vertex graph: remove a leaf of a spanning tree. For each retained k-vertex graph, attach one new vertex to each nonempty neighbor subset, modulo the automorphism group of that parent. Orbit pruning is safe since an automorphism maps the corresponding two extensions isomorphically while fixing the new vertex. Use the parent automorphism permutations from NetworkX's GraphMatcher. Bucket extensions by sorted degree sequence and a three-round Weisfeiler–Lehman hash. Neither invariant can separate isomorphic graphs. Hash collisions are harmless: use exact VF2++ isomorphism tests inside each bucket, retaining every nonisomorphic graph. Even if automorphism enumeration omitted some permutations, only extra extensions would be generated; the exact final isomorphism test removes duplicates. The resulting census 1,1,2,6,21,112,853,11117 agrees with nauty's independent corpus and Agent 11's generator.

For each graph, compute all-pairs shortest path lengths by BFS and a rooted subset DP of the minimum tour. For T=8 the tour vector is feasible for the LP and summing the degree equations gives sum x=8; since all off-diagonal costs are at least one, L=8 exactly. For the other 4921 graphs, use SciPy HiGHS to *propose* primal and dual solutions, recovering rational entries by Fraction.limit_denominator(10000). Verify each primal nonnegativity, degree equation, cut inequality and objective exactly. Verify dual z>=0, all 28 edge inequalities y_i+y_j+sum(z_cross)<=d(i,j), and its objective 2(sum y+sum z) equals the primal objective L. All checks passed. Weak duality proves optimality irrespective of solver numerical status. Check 10L>=9T and classify equality by exact graph isomorphism.

The full exact histogram (not just lower-bound ratios) is:

| Ratio | Classes |
|---|---:|
| 1 | 11055 |
| 18/17 | 44 |
| 20/19 | 16 |
| 10/9 | 2 |

Both maximizing graphs have tour 10, LP 9. Their independently generated labels are:
- chorded: 01,02,03,04,15,16,17,25,36,47 (endpoints 0,1);
- unchorded: 01,02,03,14,25,36,47,57,67 (endpoints 0,7).

The graphs are a theta with three length-three paths, with and without endpoint chord, as claimed. Independent direct verification of the candidate witness proof: expand any tour to a closed spanning walk. At the two internal vertices of a path, even degree forces all three multiplicities to have the same parity. An odd path costs >=3, an even path >=4 because at least two edges must be used. Endpoint parity gives total cost >=10, including chord parity if present. A closed walk of cost 10 exists by using two paths once and the two outer edges of the third twice. The candidate primal uses two half-weight triangles joined by three unit paths, hence every nontrivial cut has capacity >=2; objective 9. Its explicit dual assigns 1/2 to the six internal vertices and 1/2 to each internal-pair cut, with all edge constraints satisfied. Thus the equality proof is also analytic.

## Reproduction

[Independent checker](../sims/review20_verify.py), Python 3.13, NetworkX 3.6.1, SciPy 1.17.0, NumPy. Run without -O:
    python review20_verify.py enumerate
    python review20_verify.py 0 3000
    python review20_verify.py 3000 6500
    python review20_verify.py 6500 11117

The generated pickle is local intermediate data (only load the file produced by the enumerator). The executed full sweep produced batch counts 2223,1812,886 LPs; exact ratios 2976/16/7/1, 3465/25/9/1, 4614/3/0/0 respectively in the table's order. The archived script differs from the executed temporary script only in using a portable local cache path, a range assertion and documentation. Agent 11's solver-free certificate remains the primary proof replay. Agent 19 additionally used original-edge cut packing, graph atlas enumeration, and spanning-walk BFS, a distinct proof route. No Lean formalization is asserted.

## Scoped novelty

[TheoremDB P2604](https://theoremdb.org/statements/P2604/) asks this exact finite maximum and marks it open, reviewed 2026-08-01. [R329](https://theoremdb.org/records/R329/) describes the outstanding finite sweep, and [R332](https://theoremdb.org/records/R332/) gives diameter-two upper bound 18/17 from Qian–Schalekamp–Williamson–van Zuylen, *On the integrality gap of the subtour LP for the 1,2-TSP*, Mathematical Programming 150 (2015), 131ff. The 1,2 subclass does not contain general shortest-path metrics (the theta graph has diameter 3). Cook–Hougardy–Petrich [arXiv:2603.12995](https://arxiv.org/abs/2603.12995) concerns the larger class of arbitrary metrics, not this finite graph-metric maximum. Known asymptotic graphic TSP examples include theta-like witnesses (e.g. Sebő–Vygen, 2014, [PMC4538985](https://pmc.ncbi.nlm.nih.gov/articles/PMC4538985/)); no novelty is claimed for the generic witness family. Searches for graphic TSP, subtour relaxation, graph metric, eight vertices, 10/9, exact maximum and enumeration on 2026-11-30 located the P2604 packet and neighboring literature, not a prior exact answer. This is scoped, not exhaustive worldwide priority evidence. Both independent identities accept the exact original finite question and equality classification; promote as internally verified, not externally peer reviewed.
