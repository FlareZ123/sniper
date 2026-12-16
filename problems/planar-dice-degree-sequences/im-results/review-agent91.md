# Independent mathematical review (Agent91): planar dice (MO 519598)

**ACCEPT the exact main-question proof mathematically; MATCH the original statement. External priority HOLD.** Review of Agent17's frozen manuscript Git blob `cb6a6ca648c9073f3e91378d7809d4944e594902`, `im-results/complete-planar-dice-classification-agent17.md`, and static certificate `sims/planar_gadget_cert.b85` Git blob `7d4d5c46c583a7d579496333c7d9c2e119ec0818`. Distinct nonauthor review. Date 2026-12-14.

## Independent reconstruction and constructive sharpening

For a simple planar graph with positive degrees, delete every vertex of original degree 1 or 2. At most n1+2n2 edges are lost, including edges between deleted vertices (these are overcounted, which is harmless). The remainder has at most 3(n-n1-n2) edges, even if its order is 0,1,2. Thus the original degree sum obeys sum D_i+4n1+2n2 <= 6n. The die mean of the adjusted degree is (d+1)/2+6/d for d>=2; subtracting 6 gives (d^2-11d+12)/(2d)>0 for d>=10, since the numerator equals (d-10)^2+9(d-10)+2. For each fixed d>=10 Hoeffding yields an exponential upper bound on the planar probability. No assumption of connectivity or of a graph surviving deletion is needed.

For the other direction, independently reconstruct the entire integer-monoid step without a rational-cone separation theorem. Let a certified uniform gadget have k vertices of each degree 1,...,d and, for every j>=2, some edge incident to a degree-j vertex whose other endpoint has degree>=2. Two disjoint copies constitute B, order n0=2dk, with even degree sum. Write h_a=e_(a+1)-e_a for 1<=a<d. A zero-sum integer histogram difference w has the unique expression sum x_a h_a where x_a=-sum_{j<=a}w_j. Its degree-sum difference is sum x_a. Thus admissible differences have even sum of x coordinates.

A single legal block edit can realize the positive vector e_a+e_b by adding an intercopy edge; this includes a=b because the copies are disjoint. It can realize -e_a-e_b(a) by deleting one witness edge, with both endpoints retaining positive degrees. No edit creates a degree outside 1,...,d, and adding a single edge between disjoint planar components preserves planarity. Let b(a) be a fixed witness partner. In three edited blocks one obtains -2e_a = 2(-e_a-e_b(a)) + 2e_b(a). Now expand x into ||x||_1 signed unit tokens. Their total number is even because |m|=m modulo 2. Group them into pairs. A pair of signed unit vectors is the corresponding positive pair plus a correction -2e for each negative sign. Each pair takes at most seven legal block edits, hence the whole difference takes at most (7/2)||x||_1 edited blocks. This is a constructive, dimension-independent bound on monoid saturation; it also works for d=2 and repeated coordinates.

For n, choose f in [0,n0+1] congruent to n modulo n0 and obtainable as a sum of 2s and 3s (replace residue 1 by n0+1). A union of K2s and C3s supplies the filler F. Then t=(n-f)/n0 copies of B plus F give the baseline. For an even-degree-sum histogram c of size n satisfying max_j |c_j-n/d|<=epsilon*n, the difference w from baseline has sum zero and even degree sum. The cumulative baseline deviations contributed by F have absolute value <=f, while the cumulative target deviations have absolute value <=min(a,d-a)epsilon*n because all deviations sum to zero. Consequently ||x||_1 <= floor(d^2/4)epsilon*n+(d-1)f.

For example, the explicit choices epsilon=1/(8d^2 n0) and N=16d n0(n0+1) suffice. For n>=N the edit count is <=(7/64)n/n0+(7/2)(d-1)(n0+1) <=(21/64)n/n0, whereas t>=n/n0-2. This leaves enough distinct unedited blocks, and realizes every specified histogram exactly. No limiting rounding or assumption that the target histogram already has even weighted sum is concealed: the parity hypothesis is essential.

The histogram law converges exponentially to its uniform center, by a union bound over the d Bernoulli coordinate counts. For d>=2 the parity probability is (1+(E(-1)^D)^n)/2, tending to 1/2. For d=1 all words consist of ones, and the graph is a matching, which is possible iff n is even. This proves precisely the stated limits.

## Independent finite certificate replay

I wrote and ran `sims/replay_planar_agent91.py` (blob `4e4928832ef7ad1f1c6b12149cb9b901d0e9784c`). It verifies the raw Git blob and canonical uncompressed SHA256 42466a3cf936ed8c09bc9ed4e73f3211002964cdbebd521d5e301a7b41acd7d9; independently builds directed darts, checks simplicity/symmetry, uses the SUCCESSOR rotation convention (opposite orientation from A17's predecessor), checks its face cycles are triangles, connectedness and Euler characteristic 2, then reconstructs all gadgets and independently checks every nonleaf witness. It also checks planarity of the assembled graphs using NetworkX as an independent optional check. Both checks passed.

| Core | Vertices | Edges | Faces |
|---|---:|---:|---:|
| g6 | 42 | 120 | 80 |
| g7 | 162 | 480 | 320 |
| g9 | 168 | 498 | 332 |
| ico | 12 | 30 | 20 |

The certified core embeddings plus explicitly allowed graph operations suffice for planarity, independently of NetworkX. All eight final uniform graphs were reproduced: (d,k)=(2,60),(3,60),(4,60),(5,60),(6,60),(7,54),(8,27),(9,24). The d8 graph uses exactly 54 distinct edges of the constructed d9 graph, all existing before deletion. The result has 216 vertices and 486 edges, each degree 1..8 occurring 27 times. No empirical frequency estimate is used in the theorem.

## Lean check

`sims/PlanarDice91.lean` blob `91bee9a33918d56e3d6bca23ba045fa3a7a64de0` was compiled locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true. All 14 named theorem reports passed, with only propext, Classical.choice, Quot.sound or no axioms. The key theorem `parity_lattice_compile` quantifies over an arbitrary index type with decidable equality, arbitrary partner function, and finite list of integer coefficients with even total; it constructs a legal nonnegative edit list with correct evaluation at every coordinate and twice its length <=7 times the l1 weight. Supporting theorems check minusTwo, pair expansion, arbitrary even-length compile, and coefficient-list encoding/parity. The exact mean inequality for all d>=10 and tilted-moment rational inequality used by the stopping companion are also kernel checked. The graph embedding/planarity and probability bridges are ordinary mathematical arguments, not claimed end-to-end Lean.

## Source and priority decision

MATCH: original MO 519598 asks fixed d, n independent fair d-sided dice, degree multisets of simple planar graphs, explicitly allows disconnected graphs, and asks the limiting probability. The source also contains an informal sequential stopping bonus; the frozen main manuscript does not answer it. The separate `sequential-stopping-agent91.md` does answer that bonus under the natural first-positive-prefix interpretation.

HOLD: the direct indexed question (crawled two days before 14 Dec) reproduces the question and McKay's d<=6 comment but not a full answer. A more recent public index at https://mathoverflow.net/home?tab=hot (retrieved 14 Dec, crawl labelled today) displays the exact question, modified yesterday, with 3 answers. Another hot index snapshot displays 1 answer. The current direct question answer tab was inaccessible. These snapshots are evidence of possible earlier/contemporary solutions, not proof of what those answers establish. Priority for both the main proof and bonus therefore remains unresolved. Do not mark the original verified or increment the verified tally on this review alone. The mathematical ACCEPT does not depend on the priority decision.
