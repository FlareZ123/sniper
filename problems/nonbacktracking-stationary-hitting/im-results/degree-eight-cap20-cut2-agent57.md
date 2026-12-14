# Order-20 genuine caps with a 9|11 cut of size two

## Theorem and scope

Let G be a connected simple graph on20 vertices. Its root a has degree
k in{2,4,6}; every other vertex has degree8. If G has a cut of size2 with
shores of orders9 and11, then

Jcross(G,a) < T(20,k),

where T(n,k)=(n-1)(1/8+1156379/17539800)
+(k/2)(-4172173/26309700).

The source `cap20_cut2_unbalanced.py` proves this finite statement. It does
not classify cuts of size4 or6, and does not by itself settle balanced
10|10 cuts. It reuses the already complete connected-component generator,
bipartite gluer, exact graph validator, and integer residual J0 certificate
from `lowcut19.py`; the latter source was not modified.

The scripts and retained outputs are in the [portable package](../sims/cap20_agent57/README.md) and [consolidated census](cap20-agent57-census.json). Commands below are run from that package directory. The combined [order-twenty theorem](degree-eight-cap20-agent57.md) also closes the cut-four and cut-six branches.

## Complement reduction

For a shore S of order s and its internal missing-edge graph F, write c_v
for the number of cut edges at v. Then

deg_F(v)=s-9+(8-k)1[v=a]+c_v.

The sum of c_v on each shore is2. This determines all permitted missing
graphs and their cross-degree vectors. The program generates every simple
bipartite graph realizing the two vectors. Thus no decision about the
placement of cut edges is made heuristically.

### Root in the 11-shore

Let c_0 in{0,1,2} be its cross degree and
r=10-k+c_0 its degree in the missing graph. Remove the root from F to get
H on10 vertices; mark the r former missing neighbors R and the other
10-r vertices B. Then

- an R vertex has deg_H=1+c_v;
- a B vertex has deg_H=2+c_v;
- H has e=6+k/2-c_0 edges and no isolated vertices;
- the total cross defect sum_v(deg_H(v)-2+1[v in R]) is2-c_0.

For a connected component with cyclomatic number g=e-v+1 this defect is
2g-2+#R. Since every vertex defect is nonnegative, every component defect
is at most2. Consequently the only component types are:

- a tree with two, three, or four R vertices;
- a unicyclic graph with at most two R vertices;
- a bicyclic graph with no R vertices.

Every leaf is R. R vertices have degree at most3; B vertices at most4.
Also r>=4. A disconnected component has at most8 vertices, because all
remaining vertices belong to components of order at least2. A bicyclic
component, having no R vertices, has at most10-r<=6 vertices and at most7
edges. Unicyclic components have at most8 vertices and8 edges. If H is
connected, e<=9 forces it to be a tree on10 vertices.

This proves completeness of the component catalog used by the source:
all connected graphs through7 edges/eight vertices, additional unicyclic
graphs on8 vertices, and trees on9 and10 vertices. The extra unicyclic
graphs are obtained by adding each possible absent edge to every
eight-vertex tree; every unicyclic graph has such a spanning tree. Trees
on9 and10 vertices are obtained by attaching a leaf to every preceding
tree; deleting a leaf proves inductive completeness. Degree bounds
preserve both constructions. All admissible choices of R are generated,
canonicalized by literal color-and-degree preserving permutations, and
combined in every component multiset with the required resource totals.

The root-free nine-shore is uniquely K9 minus one edge.

### Root in the 9-shore

The complete rooted-nine missing-graph generator gives no graph for k2
or k4 and one missing graph for k6: a two-edge star centered at the root.
The root has cross degree0 and the two leaves have cross degree1.

The root-free eleven-shore has a missing graph with minimum degree2 and
12 edges. Its total degree excess above2 is exactly2. Thus all but one
of its components are cycles, and the exceptional component has either
one degree4 vertex or two degree3 vertices. Suppress every degree2 chain.
The first case is two cycles sharing a vertex (a figure-eight). In the
second case there are either three internally disjoint paths joining the
degree3 vertices (a theta graph), or a cycle at each degree3 vertex and
a connecting path (a dumbbell).

The source generates every integer length choice with at most11 total
vertices, and appends every partition of the remaining vertices into
cycle lengths at least3. Theta paths have positive lengths and at most
one has length1, which is exactly the simplicity condition. Figure-eight
and dumbbell cycle lengths are at least3, and the dumbbell joining path
has positive length. This gives60 free eleven-shore templates; any
duplicate arising from an automorphism is harmless.

## Exact score certificates

For every assembled graph the source checks the exact simple-graph
degree sequence and connectedness. Most cases use Jcross<=J0 and the
integer residual upper certificate documented in [the order-nineteen proof](degree-eight-cap19-agent57.md).
NumPy supplies an inverse proposal; only an exact integer upper bound
is accepted. This bound is valid for n20 as well as n19: inverse entries
of a grounded unit-conductance connected graph lie between0 and n-1,
and the Laplacian row absolute sum is at most16.

Two k4 assemblies are not settled by J0. For each, the program directly
solves the rational Kirchhoff equations for every target, first with
all conductances1 and then with conductances6/7 on that target's star.
These are the conductances corresponding to resistance7/6. Gaussian
elimination uses Python Fraction throughout, and every returned vector
is checked against the original rational linear equations. The sum of
the products of the two target-entry currents is exactly Jcross. This
fallback does not depend on the target-star contraction identity.

## Replay result

Command: `OPENBLAS_NUM_THREADS=1 python3 cap20_cut2_unbalanced.py`.

|Root degree|Root shore|Rooted templates|Free templates|Connected assemblies|Disconnected|
|---|---:|---:|---:|---:|---:|
|2|9|0|60|0|0|
|2|11|39|1|68|1|
|4|9|0|60|0|0|
|4|11|181|1|328|0|
|6|9|1|60|109|0|
|6|11|377|1|688|0|

Total:1193 connected assemblies, one disconnected exclusion, no unresolved
case. The completed replay took19.83 seconds. Counts are generator
representatives, not an assertion of pairwise nonisomorphism.

The two exact Jcross fallbacks are:

|Jcross|T(20,4)-Jcross|
|---|---|
|486142935542417/149832637177080|6074034426847243/92147071863904200|
|8840851002465158/2723234911692295|1287000745125823459/20097473648289137100|

Both gaps are strictly positive. Every generated edge list needing the
fallback is included in `cap20_cut2_unbalanced_results.json`, together
with the exact scores, exact J0 values, and all per-case counts.

This is new order-20 progress beyond the complete order-19 theorem.

## Completion: every nontrivial order-20 cut of size two

The companion source `cap20_cut2_balanced.py` removes the remaining
10|10 possibility, without imposing any hypothesis on other cuts.
It uses `rooted_missing(10,k,2)` and `free_missing(10,2)` from the complete
order-19 component catalog, but glues them into a new20-vertex graph.
Thus it classifies balanced shores afresh at order20; it does not reuse
any order-19 score.

For clarity, the root-free missing graph has10 vertices, six edges, and
minimum degree1. The rooted missing graph has10-k/2 edges; after deleting
its root, at least9-k former root neighbors are R and the residual graph
has at most1+k/2<=4 edges. R may be isolated; B has minimum degree1.
These are precisely the generator's proved exhaustive resource bounds.

The unrestricted balanced replay passes109 connected assemblies:

|Root degree|Rooted templates|Free templates|Connected|Disconnected|
|---|---:|---:|---:|---:|
|2|6|3|22|2|
|4|10|3|41|0|
|6|11|3|46|0|

The two k4 exact fallback values are the same as those displayed above.
Replay time was2.86 seconds; complete results are in
`cap20_cut2_balanced_results.json`.

No nonsingleton shore of size2 through8 can have boundary2 in this degree
class. For a root-free shore of size s its boundary is at least s(9-s),
which is at least8 for2<=s<=8. If it contains the root, subtract8-k from
this bound and add2max(0,s-1-k), accounting for the internal root edges
that the complete graph would require beyond the available k. The
result is still at least8 for k2/4/6 and2<=s<=8. Thus every nonsingleton
size-two cut at order20 has shores9|11 or10|10.

Consequently, **every genuine order-20 cap with a nontrivial two-edge
cut satisfies Jcross<T(20,k)**. The two complete replays cover1302
connected generator representatives and exclude three disconnected
assemblies. A singleton root cut when k2 is not a nontrivial cut and
is not claimed to give this reduction.
