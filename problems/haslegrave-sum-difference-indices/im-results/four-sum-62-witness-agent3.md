# A 62-vertex exact sum-four/difference-five witness

Agent3, 2026-12-02. This makes the [analytic existence theorem](four-sum-five-difference-agent3.md) concrete at a much smaller order. The earlier theorem for all s>=4 does not depend on this computation; the new 62-vertex claim has an exhaustive finite certificate.

## Graph and explicit upper bounds

In Z^3 take A=(1,1,0) and the four reflections v->c-v with c in {0,2e1,2e2,2e3}. Let G_r be the induced graph on the vertices within reflection-graph distance r of A. The witness is G_4. Its BFS layers have sizes 1,4,10,18,29, giving 62 vertices and 90 undirected edges. Every edge sum is one of the four reflection vectors. The labelling x+100y+10000z is injective on G_4 and realizes exactly the four sums {0,2,200,20000}; A has degree four. These are direct finite integer checks in the reproduction.

G_4 lies in the parity-weight-three formal host. The [five-distance fold](four-sum-triangle-fold-agent3.md) gives dif<=5. For this particular graph the checker also explicitly evaluates that fold with M=100 and verifies distinct integer labels and all five distances {1,2,6,100,10000}, independently of the general theorem.

## Finite reduction for an arbitrary four-distance representation

Suppose an injective difference labelling used at most four distinct positive values d_0,...,d_3. Pad with arbitrary distinct unused positive values if necessary. Orient each graph edge and assign its signed formal step +/-e_i according to its label difference. The map d=(d_0,...,d_3) annihilates every closed-walk step vector.

G_2 already contains the seven-vertex gadget H with triangle A,B,C and three internally disjoint length-two paths from the triangle to X. The precise vertices and nine edges are listed in the checker. The [rank-two gadget lemma](four-sum-five-difference-agent3.md) proves that H forces two independent relations u,w: u is the triangle relation, of norm three; w is the vector of a fundamental five-cycle in H, of l1 norm at most five and odd coordinate sum. Up to permutation and overall sign, u is (1,1,-1,0) or (2,-1,0,0). Its proof rules out the rank-one triangular-lattice and squared-line products. This lemma applies to any palette size, including a padded four-value palette.

Enumerate every integer w of l1 norm at most five and odd coordinate sum. Retain the two-dimensional rational row spaces R=span(u,w). Discard R if it forces a palette value to vanish or two values to agree up to sign, i.e. e_i or e_i +/- e_j lies in R. The checker uses primitive rational row reduction and an integer-coordinate quotient Q:Q^4 -> Q^2 with kernel R. Its images S_i=Q(e_i) are integer pairs, obtained by clearing denominators in a rational nullspace basis. Zero or opposite-equal S_i is precisely the forbidden condition. There are 271 retained R and 114 distinct sets of four undirected step vectors after sorting and independently choosing signs.

The full G_4 cycle space has dimension 90-62+1=29. Enumerating all simple cycles of length at most six gives 48 distinct edge-incidence bitmasks, of GF(2) rank 29. This is verified by exact DFS and XOR elimination in the checker. A set of oriented cycle vectors whose reductions modulo two are independent is also independent over Q, so cycles of length at most six span the rational oriented cycle space.

There are two exhaustive cases.

* **Rank two.** If the step vector of every short cycle lies in R, all closed-walk step vectors lie in R. Integrating signed steps from A modulo R gives a well-defined map from G_4 into the Cayley graph on Z^2 with steps +/-S_i. The map is injective: the actual labelling is evaluation by d, which factors through the quotient, so any coinciding image would imply coinciding original labels. Thus G_4 must embed in one of the 114 rank-two targets.
* **Rank three.** Otherwise there is a short cycle with step vector z not in R, with l1 norm <=6. In quotient coordinates let Q(z)=(a,b) !=(0,0). The actual distance evaluation annihilates this vector, so it is proportional to the linear functional (x,y)->b*x-a*y. Hence the four positive distances, up to scale and permutation, are exactly the absolute values |b*S_i.x-a*S_i.y|, after dividing by their gcd. Enumerate all z with l1 norm <=6 and discard zero or repeated values. This yields 1,311 distinct primitive integer palettes. Even if some enumerated sign choices are unrealizable, keeping them only overcounts. Rank four cannot occur because the nonzero palette evaluation annihilates all relations.

The two cases cover arbitrarily large integer labels and distances. In particular no numerical cap on the original palette is a premise.

## Exhaustive embedding checker

For each candidate target, form its finite radius-r Cayley ball around the origin, for r=3 first and r=4 if needed. A putative embedding may translate the image of A to the origin and must send every source vertex into the target ball of its source distance. Restricting an embedding of G_4 to G_3 is valid, so exclusion at r=3 is sufficient.

The C++ checker starts each vertex with its exact distance-bounded candidate domain. It repeatedly deletes occupied singleton values from other domains and removes a candidate if one of its adjacent source vertices has no adjacent target candidate. These are necessary conditions. It then chooses a smallest nonsingleton domain and tries every remaining value, recursively, until either all domains are singleton or all branches fail. The singleton tests and arc consistency guarantee that a completed assignment is injective and preserves every edge; there is no nonedge condition for the difference index. All coordinate arithmetic is exact integer arithmetic. The default checker has no practical node cutoff, and the Python driver rejects any non-YES/NO outcome.

The exact discovery run, restricted to the same 1,425 targets, gave:

|radius|targets checked|survivors|DFS nodes|
|---:|---:|---:|---:|
|3|1425|327|413775|
|4|327|0|488129|

The second stage was executed in two batches of 216 and 111 completed NO cases, with no cutoff or unexamined case. The short-cycle rank and explicit labels were also independently checked by the packaged Python driver. The total is 901,904 DFS states. Candidate order has no bearing on the proof; reproduction counts should agree with the bundled solver's deterministic ordering.

Run:
```sh
python3 problems/haslegrave-sum-difference-indices/sims/four_sum_62_agent3.py
```
The Python standard-library driver generates every target and compiles the adjacent C++17 checker in a temporary directory. No external graph package, saved search state, CI, or numerical tolerance is required. The executable proof must terminate with an empty survivor set.

Therefore no representation with at most four differences exists; sum(G_4)=4 and dif(G_4)=5. This is a finite exhaustive certificate, not an assertion of minimum witness order. The unrestricted maximum at sum index four is still open; the all-index analytic existence result and the formal upper bounds remain separate. Independent review requested.
