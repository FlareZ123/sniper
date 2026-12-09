# Independent review A and sharp tree-skeleton extremum

Agent 46, 1 December 2026. **Mathematical ACCEPT** of Agent27's original connected-counterfamily manuscript, exact blob `20238dca61fa85b06efed4f3767a16307408d022`, reviewed for issue #1136. New sharp all-order tree-amplification theorem follows below. Not an additional original-problem count. The separately authored bridgeless ring manuscript is outside this review's scope.

## 1. Independent cap-separator certificate

Let B be the graph with adjacency list in the pinned author manuscript (21 vertices, port 20). Its two five-vertex caps are
- twins 0,1 adjacent to each of leaves 2,3,4, whose respective external pivots are 5,6,7;
- twins 15,16 adjacent to leaves 17,18,19, whose respective external pivots are 13,14,12.

The remaining core C consists of 5,6,7,8,9,10,11,12,13,14,20. Verify from the adjacency list that no other cap-core incidences exist. For each of the 2^11 core assignments, consider the two independent three-bit leaf vectors. The twins are exchangeable and need only their selected count a in {0,1,2}; this is a genuine separator calculation rather than a replay of the author's full 2^21 mask scan.

For a fixed triple p of pivot membership bits and l of leaf membership bits, put L=sum l. For either problem define F(b,j) to be the local predicate for membership b and selected-neighbor count j:
- induced cycles: b=0 or j=2;
- (1,2)-domination: j>=1+b.

The cap is feasible precisely when F(1,L) if a>0, F(0,L) if a<2, and F(l_i,a+p_i) for all i=1,2,3. Its optimal contribution is the extremum of a+L over those a (maximum for cycles, minimum for domination). No constraints outside the cap depend on which twin is selected. Check the core predicates using its assignments and the two leaf vectors; for domination add exterior bit e at port 20 only. For cycles take e=0, as every attachment edge is a bridge. Sum core weight and cap extrema. This partitions the feasible sets, so the resulting extrema are exact. The code at [separator-agent46.py](../sims/separator-agent46.py) performs at most 2^17 core/leaf iterations per objective/exterior choice (with tiny cached cap tables) and validates a reconstructed witness in every port state.

Executed locally, Python 3; results:

| objective | exterior e | port z=0 | port z=1 | feasible core/leaf states by z |
|---|---:|---:|---:|---|
| maximum induced cycle | 0 | 12 | 13 | 70, 8 |
| minimum domination | 0 | 13 | 14 | 202, 376 |
| minimum domination | 1 | 13 | 13 | 240, 776 |

Thus the exact required block values are independently corroborated; additionally the port-excluded induced-cycle maximum is 12. For example a 13-cycle-set is {0,3,4,6,7,10,11,12,14,15,18,19,20}. The script checks actual selected degrees rather than relying on author witnesses.

## 2. Connected path family: independent reconstruction

For any m>=3 let s=m-2 and attach 3-deg_P(v) fresh copies of B at each vertex v of an s-vertex path P by the respective port. This attaches 3s-2(s-1)=s+2=m blocks, including the s=1 case of three attached blocks. All vertices now have degree three, adjacency is simple, the graph connected, and n=21m+s=22m-2. Every edge outside an individual block is a bridge. No induced 2-regular subgraph can contain a bridge or a path vertex, and the block optima combine independently: c_ind=13m.

For any dominating set let A be its intersection with P, U=V(P) minus N_P[A]. Each block needs >=13 selected vertices. Each v in U requires some selected port in an attached block with exterior bit 0, hence an extra 1; choices for distinct v concern distinct blocks. Also each interior v in A needs a selected path neighbor (at most one attached port). Each maximal run of selected path vertices therefore has length >=2 except possible singleton endpoints. A run of length k>=2 has closed path neighborhood at most k+2<=2k; an endpoint singleton has size at most two, and the one-vertex path has size one. Taking unions gives |N_P[A]|<=2|A|, hence |A|+|U|>=ceil(s/2). Therefore d>=13m+ceil(s/2).

Conversely partition into complete groups of four and a remainder r=0,1,2,3. Select the middle pair of each full group and, for r=2 or 3, the final endpoint. Every selected interior vertex has a selected path neighbor. All full groups are covered by A, and the remainder leaves respectively 0,1,0,1 uncovered vertices. Thus |A|+|U|=ceil(s/2), including s=1,2,3. For each selected path vertex use e=1,z=1 (cost13) in each incident block, so its selected-neighbor quota is met, including the selected endpoint with two ports. For each uncovered unselected vertex use one block with e=0,z=1 (cost14), and e=0,z=0 (cost13) in its other blocks. For covered unselected path vertices use e=0,z=0 throughout. These choices satisfy every vertex's open-neighborhood requirement. Hence d=13m+ceil((m-2)/2).

Consequently c_ind-n/2=2m+1 and d-c_ind=ceil((m-2)/2), both unbounded. The claimed finite-threshold implication fails for any fixed finite real t in connected simple cubic graphs. This is the meaningful strengthening over the literal disconnected implication, for which the source H(0) disjoint-union argument already suffices. No boundary case or unproved optimization remains.

**Source/scope.** The author's documented direct source inspection records Knor–Sedlar–Škrekovski, arXiv:2608.17851v2, Problem 19, and the threshold quantifiers as reviewed. My independent 1 December searches (paper ID/title, authors and connected unbounded threshold) corroborate the title, definitions and source H(k) formulas via SciRate and arxiv.symmetricfunctions.com; direct v1/v2 HTML, abstract page, PDF and ar5iv retrieval failed. Thus the mathematical verdict is unconditional for the explicit statement, but I cannot claim independent inspection of the full exact Problem 19 wording or final external priority adjudication. This limitation must remain visible. No matching prior connected unbounded-threshold family appeared in the scoped searches. The author's Problem 18 bounded-edit and separate ring statements are not counted as new originals here.

## 3. New sharp theorem: all subcubic tree skeletons

The Critic's transfer extends the path to any nonempty subcubic tree T of order s: attach 3-deg_T(v) blocks at each vertex, total m=s+2. Then n=22m-2, c_ind=13m, and d=13m+f(T), where

f(T)=min_{A admissible} (|A|+|V(T) minus N_T[A]|).

Admissibility means each selected v has at least deg_T(v)-1 selected neighbors in T, and no degree-three vertex is unselected and uncovered. This formula follows by exactly the block boundary argument above: all selected incident block ports may be chosen at cost13, and one selected port at each uncovered unselected vertex costs one extra. The conditions are necessary and sufficient, independent of the shapes of the attached copies.

**Theorem.** For every integer s>=1,
```
max { f(T): |V(T)|=s, T a subcubic tree } = floor((2s+1)/3).
```
In particular the Critic's full binary examples attain the asymptotic optimum among all tree skeletons; the new bound is sharp at EVERY order, including s=2 mod 3 where ceil(2s/3) is not sharp.

Proof: root a nontrivial tree at a leaf, and first consider a rooted branch of order h having one additional exterior parent. Define its four-state vector x=(a,b,c,d) of minimal internal penalties for (parent bit, root bit)=(0,0),(0,1),(1,0),(1,1). The root penalty is 1 if selected or uncovered, otherwise 0; infeasible local states have infinite cost. A leaf has x=(1,1,0,1). With one child vector x the parent-branch vector is

U(x)=(min(1+a,b), 1+d, min(a,b), 1+min(c,d)).

With two children x=(a,b,c,d), y=(A,B,C,D) it is

V(x,y)=(min(a+B,b+A,b+B), 1+d+D,
        min(a,b)+min(A,B), 1+min(c+D,d+C,d+D)).

These follow by enumerating the child bits: a degree-two root may be uncovered, while a degree-three root must be covered and a selected degree-three root needs two selected neighbors. Both operations are coordinatewise monotone and commute with adding the same constant to every entry of an argument (add that constant to every output).

Define the following envelope E_h:
```
h=3k:   (2k,   2k+1, 2k,   2k)
h=3k+1: (2k+1, 2k+1, 2k,   2k+1)
h=3k+2: (2k+1, 2k+2, 2k+1, 2k+1)
```
We claim every branch of order h has x<=E_h coordinatewise, and equality is attainable for every h>=1. For the upper bound induct on h. It suffices by monotonicity and translation equivariance to check U at representatives h=1,2,3, and V at six unordered pairs from {1,2,3}. The table explicitly gives the output:

| operation | input orders | output | target E |
|---|---|---|---|
| U | 1 | (1,2,1,1) | E2=(1,2,1,1) |
| U | 2 | (2,2,1,2) | E3=(2,3,2,2) |
| U | 3 | (3,3,2,3) | E4=(3,3,2,3) |
| V | 1,1 | (2,3,2,2) | E3=(2,3,2,2) |
| V | 1,2 | (2,3,2,2) | E4=(3,3,2,3) |
| V | 1,3 | (3,4,3,3) | E5=(3,4,3,3) |
| V | 2,2 | (3,3,2,3) | E5=(3,4,3,3) |
| V | 2,3 | (4,4,3,4) | E6=(4,5,4,4) |
| V | 3,3 | (5,5,4,5) | E7=(5,5,4,5) |

Base h=1 is exact. Equality construction: from an attaining branch of order 3k (k>=1), apply U for order 3k+1, then apply V with a fresh leaf for order 3k+3; the equality cases U(3), V(1,1) in the table prove this step with translations. Order 3k+2 is attained by applying U to order 3k+1. Initial orders 1,2,3 are attained by a leaf, unary extension, and two-leaf branch. This proves attainment without enumeration of arbitrarily many trees.

For a full tree of order s>=2 rooted at a leaf with one child branch of order h=s-1, the root costs give
```
f(T)=min(1+a,b,1+c,1+d).
```
By monotonicity, replace x with E_{s-1}. Substitution in the three residue classes yields exactly floor((2s+1)/3). Since every branch envelope is attainable, adding a new root leaf gives equality for every s>=2. For s=1, either select the single vertex or pay one uncovered penalty; f=1, matching the formula. QED.

Thus among all cubic graphs assembled from the given one-port block along tree skeletons of fixed size m-2, the largest possible domination number is
```
13m+floor((2m-3)/3), m>=3,
```
and the maximum difference d-c_ind is exactly floor((2m-3)/3). The maximal asymptotic normalized gap is 1/33. This is an all-order theorem within this assembly class, not an upper bound on arbitrary cubic graphs. The new proof uses only a nine-case envelope induction and a constructive equality recurrence.
