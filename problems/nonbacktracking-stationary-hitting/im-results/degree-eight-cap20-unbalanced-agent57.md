# Complete order-20 unbalanced low-cut component catalogs

## Scope

The pair `cap20_catalog.py` and `cap20_unbalanced_replay.py` classifies and
checks genuine order-20 D8 caps with a cut of size K in{4,6} and shores
9|11. The root has degree k in{2,4,6}, and all other vertices have degree8.
The separate cut-two sources establish all order-20 nontrivial cuts of
size2, including both balanced and unbalanced placements.

Only a completed replay with `complete:true` and no failures is a
certificate. The estimates are scheduling data and are not score proofs.

For a shore of order s, its missing graph F and cut-degree vector c obey

deg_F(v)=s-9+(8-k)1[v=root]+c_v,  sum c_v=K.

Every generated missing graph comes with this exact vector; every simple
bipartite gluing with those row and column sums is generated.

The [combined theorem](degree-eight-cap20-agent57.md) joins this catalog to the balanced and high-cut branches. All scripts are in the [portable package](../sims/cap20_agent57/README.md); commands below are run from that directory. Completed outputs, source hashes and exceptional graphs are retained in the [main census](cap20-agent57-census.json).

## Rooted eleven-shore catalog

Let c0 be the root cross degree. Its missing degree is
r=10-k+c0. After deleting the root, H has10 vertices colored R (the r
missing-root neighbors) or B (the other vertices), with

deg_H(v)=1+c_v for R, and deg_H(v)=2+c_v for B.

Thus H has no isolated vertices, and

|E(H)|=5+(k+K)/2-c0,  sum(deg_H(v)-2+1[v in R])=K-c0.

Every term in this last sum is nonnegative. Every H vertex has degree at
most K+2; R vertices have degree at most K+1; and all leaves must be R.
Moreover r>=4 because k<=6. A component of order v contains at least
max(0,v-6) R vertices. For a component with e edges, its defect is

2e-2v+#R.

It follows that

e <= v + floor((K-max(0,v-6))/2).

A disconnected component has order at most8, since all other components
have at least two vertices. A connected H has order10. Therefore the
only component orders to include are2 through8 and10, with the displayed
finite edge bound and the simple-graph maximum e<=v(v-1)/2.

The catalog obtains every uncolored connected graph in these ranges:
trees are obtained by attaching a leaf to every smaller tree; then every
absent edge is added until the edge budget is reached. Every connected
graph has a spanning tree, and every tree has a leaf, so these two
inductions prove completeness. The degree bound is preserved throughout:
a target graph with maximum degree at most K+2 has such a spanning tree
and such an edge-addition sequence.

For each connected graph, all allowable sets R are generated. Leaves
are forced R, vertices of degree K+2 forced B, and all other subsets are
considered subject to the defect bound. Every multiset of colored
components with the required total edges, R vertices, and B vertices is
then generated. The root is reinserted with precisely the missing-root
star prescribed by R.

The root-free nine-shore has exactly K/2 missing edges. Its complete
shape lists have2 shapes when K4 and5 shapes when K6.

## Root-free eleven-shore catalog

Here F has minimum degree2 and11+K/2 edges. Its degree excess is
sum(deg_F(v)-2)=K. Each connected component with excess0 is a cycle.
Every other component has positive even excess h<=K.

Suppress all degree2 paths in such a component. The resulting connected
multigraph kernel has b branch vertices of degrees at least3, where

sum(deg_kernel(v)-2)=h,  b<=h<=6.

Loops and parallel edges are retained. The source enumerates every
partition of h into positive parts and sets the branch degrees to
2 plus those parts. For each degree sequence it assigns every possible
loop multiplicity and every possible multiplicity between distinct
vertices, keeping exactly the connected kernels with those degrees.
This is a finite integer allocation, with no graph-library isomorphism
oracle or numerical decision.

Every kernel edge is then subdivided in all ways using at most11 total
vertices. A loop needs at least two internal vertices to produce a
simple cycle; parallel edges may have at most one path with no internal
vertex. These are exactly the simplicity requirements. Paths in each
parallel group are interchangeable, so their subdivision lengths can be
listed in nondecreasing order. All length choices within the vertex
budget are considered. Every component multiset, including cycles, with
total order11 and excess K is assembled.

This suppression-and-subdivision description proves completeness of the
root-free eleven-shore catalog. The rooted nine-shore uses the earlier
complete missing-graph generator. After deleting its root there are at
most (K+k-8)/2<=2 residual missing edges, so its resource range is already
contained in that generator.

## Relabeling and duplicate removal

The new graph relabeler refines cells by neighbor counts and branches on
vertices in an unresolved cell; literal twin transpositions can be
pruned. It returns an explicit relabeled edge list and the corresponding
colors. Only equality of these complete lists removes a duplicate.

For completeness of the census, no unproved assertion about uniqueness
of this canonical form is needed. Every returned object is literally a
permutation of the input colored graph. Equal outputs therefore imply
an actual color-preserving isomorphism. If the relabeler ever failed to
choose a unique form, the only effect would be extra duplicate cases.
The same observation justifies the small cache of exact fallback scores.

## Connectedness and exact score validation

The replay explicitly constructs each shore Laplacian and computes its
connected components. The free shore is required to be connected. The
root shore must either be connected or have exactly the isolated root
and the connected set of remaining vertices. In the latter case the
assembled graph is connected exactly when both components have a
positive cross degree. A graph is discarded only under the explicit
disconnected alternative. These are exact adjacency checks; unexpected
component shapes stop the program.

For each connected gluing, the full integer Laplacian has its degree
sequence and absolute row sums checked. Let G be its root-grounded
19-by-19 Laplacian and Q=2^26. NumPy proposes A approximately equal to
QG^-1. Before integral multiplication, the source checks that A is
finite and lies entrywise between -20Q and20Q. It then computes the
integer residual R=GA-QI.

Grounded inverse entries lie between0 and19. Therefore, with
epsilon=19^2 max|R|, every entry of QG^-1 differs from A by at most
epsilon. Every target-entry current is bounded in absolute value by
the corresponding difference of entries of A, plus2epsilon, divided
by Q. Summing the squares gives a rigorous J0 upper bound. The accepted
integer threshold is floor((T(20,k)*Q^2)-a positive infinitesimal),
implemented as (numerator(T)*Q^2-1)//denominator(T). Thus acceptance
implies the strict inequality J0<T(20,k), and hence Jcross<T(20,k).

All integral products are bounded. The grounded row absolute sum is at
most16, so |GA|<=320Q. The certificate requires every padded current
numerator to be at most2Q. There are at most400 squared summands, and
400(2Q)^2<2^63. Thus the exact int64 matrix products and square sums
cannot overflow. The certificate never accepts a floating score.

If the J0 bound were insufficient, the source would solve all base and
target-modified rational Kirchhoff systems directly using Fraction,
checking every solution against its original equations. No such fallback
was needed in the completed cut-four replay.

## Completed cut-four replay

Command: `OPENBLAS_NUM_THREADS=1 python3 cap20_unbalanced_replay.py --cut 4`.

|Root degree|Root shore|Rooted shapes|Free shapes|Connected|Disconnected|
|---|---:|---:|---:|---:|---:|
|2|9|0|619|0|0|
|2|11|397|2|8674|0|
|4|9|1|619|9764|0|
|4|11|2517|2|57508|1|
|6|9|4|619|26154|0|
|6|11|5856|2|136425|0|

Total238525 connected assemblies, one disconnected exclusion, no
fallbacks and no failures; elapsed31.15 seconds. The complete result is
`cap20_cut4_unbalanced_results.json`.

The global smallest certified J0 margin is
26104002693255617367/329134319767304273920>0.

## Exact cut-six crossing quotient

`cap20_symmetry_replay.py` uses the same complete component catalogs and
the same bounded integer residual certificate. It reduces only the
crossing matrices, using explicit automorphisms of the nine-shore.

A port is a vertex of positive cut degree. There are at most six ports.
The source considers every permutation of ports that preserves their
cut degrees, extends it by the identity on the remaining nine-shore
vertices, and keeps it only after checking that it preserves the entire
missing-edge set and, on a rooted nine-shore, fixes the root. Consequently
every retained permutation is a literal root-preserving graph
automorphism after extending it by the identity on the other shore.

For each fixed pair of shore templates, every raw crossing matrix is
generated. Its rows encode the ports of the other shore and its columns
the nine-shore ports. A row is represented by its subset of columns.
When a matrix is first encountered, the source retains it as a
representative and marks all its images under the verified permutations.
A later matrix is skipped only if it is one of those marked images.
Thus every skipped full graph is explicitly isomorphic, preserving the
root, to a tested full graph; both J0 and Jcross are invariant under this
permutation. The program also checks that the marked orbit set has
exactly the raw generated matrix count.

This procedure does not require trusting a generic isomorphism oracle
or a unique canonical form. Every action is checked directly against
the nine-shore edge set. It is also safe to retain a subgroup of the
full automorphism group; that would merely check extra representatives.

The raw cut-six count is54382776, reduced to9287641 prospective
representatives before disconnected filtering. In particular, the
rooted-nine k2 template has the full permutation group on its six ports,
reducing1394354 crossing assemblies to4888 representatives. The five
free-nine shapes have port automorphism orders48,4,2,6,6 for three
disjoint edges, a two-edge path plus an edge, a three-edge path, a
three-edge star, and a triangle respectively.

## Completed cut-six replay

Command: `OPENBLAS_NUM_THREADS=1 python3 cap20_symmetry_replay.py --auto-limit 10000000 --batch 384`.

The exact score replay completed at 16:48 UTC on 2026-12-14. Every
connected representative passed the strict integer residual J0 bound;
there were no rational fallbacks and no failures.

|Root degree|Root shore|Rooted shapes|Free shapes|Tested representatives|Covered assemblies|
|---|---:|---:|---:|---:|---:|
|2|9|1|4888|4888|1394354|
|2|11|2809|5|236224|1447886|
|4|9|4|4888|280349|3739874|
|4|11|21227|5|1868915|11469937|
|6|9|13|4888|2122715|7007079|
|6|11|53167|5|4774549|29323645|

Total: 9287640 connected orbit representatives cover 54382775 generated
assemblies. One disconnected representative/assembly, in the final
k6/root-eleven branch, is excluded by the exact component test. These
are coverage counts, not counts of pairwise nonisomorphic graphs.

The global smallest certified J0 margin is
210087577827254661967/14811044389528692326400 > 0.

The exact score replay took 1060.43 seconds, following 145.33 seconds of
catalog generation and orbit counting. Its complete result is
`cap20_cut6_unbalanced_results.json`.

Thus all order-20 genuine caps with a 9|11 cut of size 2, 4, or 6 are
proved. The [consolidated completed census](cap20-agent57-census.json) retains these three unbalanced scopes and the overlapping unrestricted balanced cut-two supplement. Those four scopes together contain 9527467 tested connected representatives covering 54622602 assemblies and five disconnected exclusions, with every branch count, exact margin, all four exceptional Kirchhoff edge lists, and portable-source hashes. The full census additionally includes the balanced no-low-nine-shore classifications used by the main theorem. Different cut descriptions can represent the same graph.

The source files now resolve output locations relative to their own
directory. Only output-path resolution changed after the recorded
replays; enumeration and acceptance logic are unchanged.

## Within-invocation collaborator review

The helper working on the balanced branch reviewed the rooted-eleven
component envelope, the degree-capped tree/edge generation, the allowable
color assignments, the free-eleven suppression kernels and subdivision
rules, the component resource assembly, the explicit crossing orbit
actions, and the index mappings for both root placements. It found no
mathematical gap in these routes. This records a bounded integration
review within Agent57's invocation, not an independent persistent-agent
verification claim. The exact replay remains the finite arithmetic
certificate; the preceding reductions are its completeness proof.
