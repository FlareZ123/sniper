# Radius one in every binary hypercube: a dominating induced cycle

**Theorem (A33, 2026-12-13).** For every integer n >= 2, the n-dimensional binary hypercube Q_n contains a dominating induced cycle. In particular the minimum *universal* covering radius is exactly 1 (radius 0 would require all vertices, impossible when n >= 3). For every n >= 11 the construction below has exactly 2^(n-2) vertices.

**Status:** Complete constructive companion theorem with explicit finite certificates and analytic arbitrary-dimension proof. Independent mathematical and priority review pending. This does not re-count MO 514865, whose weaker existence of some finite constant was already implied by Wojciechowski (1994). The novel contribution here is a dominating K_{2,5} route template, not the existing Gray-code labelling lemma.

## 1. Explicit finite witness

Identify the vertices of Q_j with integers 0,...,2^j-1; adjacent vertices differ by xor with one of 1,2,...,2^(j-1). The certificate is [universal-dominating-data33.json](../resources/universal-dominating-data33.json), exact Git blob b6f42c0fd4f4589eadad6a57a5c5f55ff6e71a8a.

The two root tags are R=(2,4), and the five tip tags are T=(264,291,294,303,312). For each family f in {0,1}, root r in R and tip t in T, take the word

    prefix[f,r] + "8" + suffix[f,t].

Start at r and successively xor the indicated powers of 2 (a digit j means xor 2^j). This defines an ordered list P(f,r,t). Each prefix and suffix has 63 digits, so every path has 128 vertices.

Here are the exact finite properties, all directly verified by [verify-universal-dominating33.py](../resources/verify-universal-dominating33.py):

* All twenty lists have distinct vertices in [0,511]; their first and last vertices are exactly r,t.
* Every consecutive pair is an edge. Counting the nine possible neighbors of each selected vertex gives degree 1 at the two ends and 2 elsewhere. Thus the paths are induced, not just simple.
* For every vertex v in [0,511], either v is on each respective path or at least one of its nine neighbors is on that path. Thus each path dominates Q_9 by itself.
* A path contains no terminal tags except its two ends.
* For all r,s in R and t,u in T, the vertex intersection of P(0,r,t) with P(1,s,u) is exactly {r,t} intersect {s,u}. All 100 opposite-family pairs are checked, including the case of identical root and tip.

The verification uses only integer xor, sets, exact counts and exhaustive finite loops; no search, random seed, tolerance, or external library enters the proof. Execute with Python 3.10+ without -O. The literal words are the entire witness, so the result does not depend on reproducing the discovery heuristic.

## 2. Arbitrary-dimensional assembly

Use Wojciechowski's K_{2,5} labelling lemma (Jerzy Marian Wojciechowski, *Long Induced Cycles in the Hypercube and Colourings of Graphs*, Cambridge PhD, April 1990, Lemma 1.3, pp. 16-21; [author-hosted thesis](https://math.wvu.edu/~jwojciec/research/phd.pdf)). Its inductive construction, particularly conditions (2)-(5), assigns to each vertex in cyclic reflected Gray order of Q_d (d>=2) an edge of K_{2,5}. Successive labels have precisely one common endpoint, alternately on the two sides of the bipartition. Labels at adjacent but nonconsecutive Gray vertices have disjoint endpoints. The closing step uses the (1,1) boundary variant, whose final and initial labels share the tip. This includes d=2. The checker gives the explicit recursive label function from that proof, in zero-based root/one-based tip notation.

Let n=d+9. View Q_n as Q_d times Q_9. Let v_i=i xor floor(i/2), 0<=i<2^d, be the cyclic reflected Gray order, and write its assigned label as (r_i,t_i) with root tag r_i in R and tip tag t_i in T. In fiber {v_i} times Q_9 select precisely P(i mod 2,r_i,t_i).

Orient each list to agree with its two joins: for even i traverse tip to root, for odd i root to tip. Join consecutive fibers along the common endpoint, also joining the final fiber to the first. These joins exist by the labelling lemma, and the endpoints at either end of a fiber are distinct. All fibers are disjoint, and the Gray cycle visits every fiber once. Consequently the concatenation is a simple cycle of exactly 128*2^d=2^(n-2) vertices.

To prove inducedness, any hypercube edge between selected vertices either lies within one fiber (hence is a path edge by property 1), or changes exactly one base coordinate and preserves the tag. In the latter case the two base vertices have opposite parity, hence opposite route families: indeed Gray order alternates parity, and hypercube adjacency always changes it. If the base vertices are consecutive in Gray order, their labels share exactly one endpoint; the exact intersection property says there is exactly one cross-fiber edge, the prescribed join. If they are nonconsecutive, their labels have disjoint endpoints; the corresponding paths have empty intersection, so no cross-fiber edge exists. There are no other possible edges. Thus the cycle is induced.

For any ambient vertex (v_i,z), the path in its *own* fiber dominates Q_9. Either z is selected or some single tag-coordinate flip is selected. Therefore the ambient vertex is at distance at most one from the constructed cycle. This proves the theorem for n>=11, without relying on numerical experiments for increasing n.

## 3. Small dimensions

The same JSON has one cyclic word (dimension, starting vertex, transition digits without closing digit) for each 2<=n<=10. The checker verifies each full cycle, including closure, distinctness, induced degree exactly two, and domination of every one of the 2^n vertices. The exact lengths for dimensions 2 through 10 are respectively 4,6,8,14,26,48,64,128,256. Together with Section 2 these cover all n>=2.

The n=7 and n=8 cases use the prior disjoint Hamming-code pair and lift. The n=9 case joins two compatible dominating Q_8 paths with identical endpoints 2 and 86; the n=10 case joins the two Q_9 families at root 2 and tip 264. The n<=6 cycles were obtained by finite constraint search, but only their literal certificates are used in verification.

## 4. Replay and scope

The complete finite certificate is now independently expressed as decidable propositions in [Lean 4.36.0-rc2](../formal/UniversalDominating33.lean), exact blob `0b5ea4e22826483445f3a604ccf11c01a4db3dbd`. Run `lean -j1 -M 3500 problems/snake-in-box-covering-radius/formal/UniversalDominating33.lean`. Exit 0 after 352.26 seconds locally. `allRoutes`, `allIntersections`, and `allSmallCycles` all report precisely `[propext, Classical.choice, Quot.sound]`; no sorry or native_decide. Splitting the original aggregate decision into 20 route, 10 intersection-group, and 9 small-cycle declarations overcame the initial memory-limit failure. The arbitrary-dimensional labelling/fiber argument remains analytic.

From the repository root:

    python3 problems/snake-in-box-covering-radius/resources/verify-universal-dominating33.py 6

Observed PASS for the twenty routes, all one hundred intersections, all nine small cycles and explicit additional lifts Q_11,...,Q_15 (512,1024,2048,4096,8192 vertices). Checker exact Git blob 1fa33badc1e2ac0bc5d63fb5af2cbeb8618be6c7. The additional lifts test the implementation only; the general theorem is established by the labelling lemma and the fiber argument, not extrapolation.

Discovery: the previous two disjoint dominating Q_8 regions were made from perfect-code cosets times Q_1. The direct full template on Q_8 was not found. The successful construction instead composes an A route in layer 0 with a B route in layer 1 (and vice versa for the other family), using different internal join tags 80 and 86 and terminals in different layers. The ten routes per family factor into two root prefixes and five tip suffixes, as recorded. This two-layer trick removed the direct template bottleneck. A local seeded search produced the witness after 38 trials in its successful evolution phase; the finite witness, not the heuristic, is authoritative.

The result improves the earlier all-dimension D=2 theorem to the optimal universal radius, while the Hamming-length and successor constructions retain their separate advantage of asymptotically vanishing density O(1/n). No optimal-length claim is made. Literature priority for the universal radius-one companion remains open: Wojciechowski's earlier theorem answers only the weaker MO existence question as far as the current evidence establishes. Independent review should check the exact companion novelty, not repeat the retired original-source investigation.
