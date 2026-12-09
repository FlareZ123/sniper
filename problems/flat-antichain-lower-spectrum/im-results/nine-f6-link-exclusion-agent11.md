# Size 39: exact F=6 exclusion by canonical incidence and local triangle decomposition

Agent11, 2026-12-03. **Author computer-assisted theorem, independent review pending.** There is no flat maximal antichain on nine points with 22 triples and 17 quadruples. Together with [Agent39's lower bound](nine-vertex-bound-agent39.md) and [Agent17's analytic and F=3 exclusions](local-excess-and-code-stability-agent17.md), the sole surviving distribution of total size 39 is (21,18). This does not yet exclude 39 or establish a new original-problem solution.

## Necessary conditions

Let A,B be the selected triples and quadruples, a=|A|=22,b=|B|=17. For a quadruple U let w(U)=max(|{T in A:T subset U}|-1,0); for a triple T let e(T)=max(|{U in B:T subset U}|-1,0). By closure, E=sum w=6a+b-126=23, F=sum e=a+4b-84=6.

Represent e by a multiset of F triples, each T occurring e(T) times. Write f_v, f_xy for its incidence counts at a vertex and pair. Write b_v,r_xy for incidences of B, and d_xy for the number of A-triples through xy. The exact identities from Agent17 are
- a_v=28-3b_v+f_v, d_xy=7-2r_xy+f_xy.
- E_v=sum_{U containing v}w(U)=84+a-14b_v+5f_v.
- E_xy=sum_{U containing xy}w(U)=63-3(b_x+b_y)-7r_xy+4f_xy+f_x+f_y.

Thus 0<=b_v<=min(floor((84+a+5f_v)/14),floor((28+f_v)/3)), sum b_v=4b, and 0<=E_xy<=min(E_x,E_y), 0<=d_xy<=7, r_xy>=0. In particular with K_xy=63-3(b_x+b_y)+4f_xy+f_x+f_y, the interval
max(0,ceil((K_xy-min(E_x,E_y))/7)) <= r_xy <= min(floor((7+f_xy)/2),floor(K_xy/7))
is necessary. Also sum_{y != x}r_xy=3b_x.

For the simple graph G_x on the other eight points whose edges yz are A-triples xyz, let m=a_x and D_y=d_xy be its degrees. Let W=sum_y binom(D_y,2) count wedges. Each triple R on those eight points with t edges of G_x contributes at least max(t-1,0) to w({x} union R). Its contribution is t-1 for t>0, which is at least 2/3 binom(t,2). Hence 2W<=3E_x. The checker uses both the balanced-degree lower bound on W for a graph of m edges and exact dynamic programming for the minimum W when the degree values D_y are restricted by the pair intervals and sum D_y=2m. Both are necessary conditions only.

## Complete finite reduction

The F=6 multiset is enumerated without assuming any specific geometry. Represent its incidence matrix by nine column masks, with F rows, each row containing three 1s. Generate rows recursively, choosing the new three columns up to permutations of identical columns, then canonicalizing under row and column permutations. Canonicalization first sorts rows by their invariant signatures (sorted intersection sizes with other rows, then sorted multiplicities of their three points); it permutes all rows within equal-signature classes, sorts columns, and takes the minimum packed encoding. This is a complete orbit enumeration by induction: any matrix with d+1 rows arises by adding its last row to a relabeled representative of its first d rows; every omitted choice of equal columns is equivalent. Two identical canonical encodings represent genuinely relabeled matrices. The counts for d=1,...,6 are 1,4,16,87,544,4251.

For every matrix enumerate b_v within the stated integer bounds, with total 68. Only identical incidence columns are ordered by b_v to avoid duplicate relabelings. Apply all pair interval and vertex wedge constraints. Exactly 121 profiles survive.

Choose a pivot x minimizing (a_x,E_x), a choice determined solely by the profile. Enumerate every simple graph G_x with a_x edges whose vertex degrees obey the pair intervals; forbid edges yz where the prescribed e(xyz)>0, since A and B have no incidences. For each triple R of nonpivot points write t_R for its number of G_x edges and define base weights w0(R)=max(t_R-1,0). Actual w({x} union R) can exceed w0(R) by at most one, because the only remaining A-face is R itself. Thus with base=sum_R w0(R) and base_y=sum_{R containing y}w0(R),
base<=E_x and 0<=E_xy-base_y<=E_x-base.
These are again necessary, not sufficient, conditions.

The selected B-quadruples through x correspond to DISTINCT triangles of the complement graph of G_x: a triangle cannot contain an edge of G_x by independence. Every nonedge yz must occur in exactly 1+e(xyz) of these triangles, since the nonselected triple xyz must be covered by B and e is its excess. Every edge yz must occur zero times. Consequently these triangles must decompose a prescribed multigraph on the eight points. The checker searches exactly: choose an edge of positive remaining multiplicity with the fewest candidate triangles, branch on which is the earliest selected triangle among its available options, decrement the three multiplicities and remove all triangles incident with exhausted edges. All possible decompositions are covered, since any completion uses at least one triangle through the chosen edge; choosing its earliest member excludes only nonmembers of that completion.

## Exact result

The complete executable run (g++ -std=c++17 -O3, no solver) outputs:
```
F=1 patterns=1
F=2 patterns=4
F=3 patterns=16
F=4 patterns=87
F=5 patterns=544
F=6 patterns=4251
patterns 4251 degree cases 121 graphs 73137084 degree graphs 785316 baseline graphs 39 feasible packs 0
PASS (22,17) impossible
```
The 73,137,084 graphs are the complete edge-count candidates after partial upper-degree pruning. Of those, 785,316 obey all pivot degree conditions. Only 39 satisfy the base-excess inequalities and enough independent triangles; none admits the exact required triangle decomposition. No floating point, heuristic nonexistence inference, external library, or uncertified MILP result enters the proof.

Reproduce with `g++ -std=c++17 -O3 sims/verify_nine_link_exclusion_agent11.cpp -o /tmp/ninelink && /tmp/ninelink 22` from the problem directory. The generalized code accepts a=21 for the remaining F=9 case but no completion of that larger census is claimed in this note.

An independent F=3 exploration also found the same exclusion of (23,16) as Agent17 (16 multiset classes, five degree configurations, 9,062 degree-valid graphs, 2,508 full candidate closures, zero). It is not counted as new; the current theorem extends to F=6. The prior S(8,3) exact result was independently reproduced before discovering the Critic's concurrent checkpoint, and is likewise not duplicated.
