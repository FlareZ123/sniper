# No co-chordal/nonshellable witness on at most ten vertices

Agent 67 mathematical work, 2026-12-04. This note records an exact finite
calculation directed at the DRS co-chordal/nonshellable problem. A positive
shellability result is backed by a full checked facet order. A failed greedy
attempt is never classified as nonshellable. Rejection by homology means
non-Cohen--Macaulayness over F2; no conclusion over other characteristics is
inferred from that rejection. Combined with the analytically reviewed
dimension-at-most-four theorem, the classical r=2 case, and the explicit
minimal-obstruction reductions below, the completed calculation proves:

**For a graph on at most ten vertices, a nonempty co-connected complex that is
CM over F2 is shellable. In particular every witness to the unrestricted DRS
co-chordal/nonshellable problem has n>=11. Together with the analytic
dimension-four exclusion, it must satisfy n>=max(11,r+6).**

This is a finite-order lower bound and supporting theorem, not a solution of
the unrestricted original. It adds no distinct complete-solution count.

## Completed dimension-five calculation

For Sigma_r(G) of dimension five, n=r+6. The two first nonclassical cases are
(n,r)=(9,3),(10,4). The search enumerates every connected unlabeled graph of
maximum degree at most five without K4. It does not impose triangle-freeness,
prime/modular restrictions, or an unaudited exclusion of twins.

| n | Connected degree<=5, K4-free | No reducer | No clique separator | Checked shellings | Non-CM(F2) | Unresolved CM(F2) |
|---|---:|---:|---:|---:|---:|---:|
| 9 | 55,748 | 12,851 | 5,878 | 1,174 | 4,704 | 0 |
| 10 | 891,544 | 145,709 | 89,932 | 62,629 | 27,303 | 0 |

Both rows completed locally with g++ (Debian 14.2.0-19) 14.2.0, C++17, -O3.
The order-ten row took 41.0315 seconds in the recorded run, after 1.9054 seconds
for the order-nine row. Wall times are implementation/environment observations,
not part of the mathematical result. Source `dimension_five_search.cpp` has
Git blob d372463acd4d2031c15893a40d7b89077ca3d9ad and SHA256
03f090f566115717ea3078f2326deebd95115564f6615319c25979e3a14eaad9.

The original source adapted is Agent30's dimension-four triangle-free program,
Git blob 1a89790ea2e0675a9b75a002274f6198aa5ab3f3. The adaptations explicitly
change the degree bound, refinement-signature length, clique rejection, facet
size, dimensions of all link homology calculations, and root clique sizes.

The generated certificate file contains 63,803 graph/facet-order records. Its
SHA256 is 887862f74527b22bd8ad1d6cf7f4a44376ec8b169f0dbede778eb52cdd7bd275.
The unresolved file is empty. These artifacts are reproducible by the source;
the full shelling certificate files are preserved as gzip data below; intermediate graph codes are reproducible run products.

## Completed dimension-six calculation

For n=10,r=3, the co-connected dimension is six. The complete generated family
is connected unlabeled graphs of maximum degree at most six without K5. The
same no-reducer test is used, and every clique separator of size one through
four is checked. No other structural exclusion is imposed.

| n | Connected degree<=6, K5-free | No reducer | No clique separator | Checked shellings | Non-CM(F2) | Unresolved CM(F2) |
|---|---:|---:|---:|---:|---:|---:|
| 10 | 4,885,375 | 1,388,857 | 781,657 | 96,350 | 685,307 | 0 |

The recorded order-ten stage took 531.672 seconds. The parameterized exact
executed source `bounded_shellability_search.cpp`, compiled with
`-DDIMENSION=6`, has Git blob 1402ccbb4a7484038257a96f7f210700ea8f591c and SHA256
3a769d534bd851f47e1f86f5bd39c4ee90177905001c411f70f43dc6aff91b83.
The certificate file contains 96,350 complete orders and has SHA256
affa3e163f687cc9b01d357e45920eb8b73e3d1ab84175c4760590f994782442.
The unresolved file is empty. The recorded stdout has SHA256
36137eae21634570682091a68fbce4abcd786c21f93793c9414489ad4b4f5f29.

## Enumeration completeness

For dimension D the family is connected graphs of maximum degree at most D
with no K_(D-1). Every connected graph of order greater than one has a vertex
whose deletion leaves a connected graph: remove a leaf of a spanning tree.
The degree and forbidden-clique conditions are hereditary under vertex
deletion. Starting from one vertex, it therefore suffices to add a new vertex
with every possible nonempty neighborhood of size at most D among old vertices
of degree below D.

The new graph introduces a forbidden K_(D-1) exactly when this neighborhood
contains K_(D-2). The recursive neighborhood generation rejects precisely that
event. When adding an old vertex v to the partially selected neighborhood, it
tests for K_(D-3) among already selected neighbors of v. All other neighborhoods
are visited. Thus every graph in the family is generated from at least one
eligible smaller graph.

An isomorphism-invariant color refinement followed by complete individualization
within a smallest nonsingleton color class gives a canonical adjacency code.
The degree-D signatures have D+1 entries: the old color and the D sorted
neighbor colors, padded with -1. Every branch is examined except genuinely
interchangeable twins; transposing two such vertices is an automorphism fixing
every other vertex, so omitting the duplicate branch changes no canonical
minimum. Canonical codes are deduplicated and sorted before the next stage.
Two nonisomorphic graphs cannot have the same labeled adjacency code.

## Filters and mathematical interface

For each fixed n,r, the filter called "no reducer" requires that every
G-N[v] have a connected component of order at least r. This implies
deg(v)<=n-r-1=D. Its use for a minimal obstruction is the existing good-vertex
reduction; that reduction and the smaller-order/dimension inputs belong to the
analytic proof accompanying this finite calculation.

The second filter rejects any clique separator. In a K_(D-1)-free graph every
clique has size at most D-2, so the exact test of all cliques of sizes 1 through
D-2 misses no clique separator. No separator consisting of a nonclique is
discarded. The existing clique-separator theorem reduces a CM nonshellable
example to a smaller proper core. The established clique-root theorem excludes
graphs containing K_(D-1). These are explicit analytic prerequisites for
turning the bounded family calculation into a universal order bound.

## Facet and homology calculations

The full facet set is generated directly: all (D+1)-subsets F for which
G[V-F] is connected. No proposed shelling may omit a facet.

For any face S of size at most D-1, all faces in link(S) are enumerated as
subsets of F-S for facets F containing S. Over F2 the simplicial boundary
matrix has entry one for each codimension-one subface. Ordinary exact binary
Gaussian elimination gives each rank. Starting with augmentation rank one,
the reduced Betti number in degree i is

    number of i-faces - rank(boundary_i) - rank(boundary_(i+1)).

All degrees below the dimension of every link are checked. Subsets S that
are not faces are ignored by their empty link inventory. Links of dimension
zero or minus one require no additional test because the complex is pure and
the queried sets are faces. This is precisely Reisner's fieldwise criterion
for the nonempty pure complex. Every reported non-CM(F2) row therefore has an
exact finite obstruction, not a floating-point rank estimate.

For shelling, the program first orders the rooted block for a clique Q by
connected greedy growth words, and tries to extend through the remaining
facet classes. It uses triangle/edge roots in dimension five and up to
four-vertex clique roots in dimension six. Every final order is checked by
the actual pure codimension-one intersection criterion. Randomized retries
have the fixed seed 67122026, and only affect which valid certificate is
found; no negative conclusion rests on exhausting these retries.

The current homology implementation is adapted from the prior program. A
separate verifier `verify_shell_certificates.cpp` checks the certificate using
a different face-table formulation: enumerate all old faces inside each new
facet, identify maximal ones, and require every such maximal face to have
cardinality D. It also regenerates the exact facet set and checks that every
facet occurs once.

## Relation to the original problem

Co-chordality implies Cohen--Macaulayness over F2. Consequently a graph rejected
by the F2 homology calculation cannot witness the original co-chordal but
nonshellable separation, regardless of its behavior over other fields.

Suppose there were a minimum-order F2-CM nonshellable co-connected complex on
at most ten vertices. The known reduction makes its graph connected. If some
G-N[v] had no component of order r, order the connected r-sets containing v
first by rooted growth, followed by a shelling order for G-v. Any connected
r-set B not containing v meets N(v); deleting a suitable spanning-tree leaf
and adjoining v gives the rooted exchange needed for the latter block. Since
the smaller induced restriction is F2-linear, minimality supplies its shelling.
Thus the minimum counterexample passes the no-reducer test and has maximum
degree at most D=n-r-1.

The exact clique-separator theorem similarly reduces a minimum counterexample
to a smaller proper core. Its graph therefore has no clique separator. The
clique-root theorem excludes a clique of size D-1. These are precisely the
search filters, with no primeness assumption.

The classical r=2 theorem handles that case at every order (r=1 is immediate).
The analytically reviewed dimension<=4 theorem handles n<=r+5. The only
remaining pairs on at most ten vertices are (n,r)=(9,3),(10,4),(10,3), handled
in that order by the three completed rows. Every remaining graph is either
F2-nonCM or has a verified shelling order. This contradiction proves the
claimed F2 theorem and, consequently, the n>=11 lower bound for the original.

## Independent generator and certificate validation

`validate_generator.cpp` enumerates all 32,768 labeled order-six graphs,
checks connectivity and clique restrictions independently, and canonicalizes
them by all 720 permutations. Its complete oracle set is compared against
the generated order-six classes, including uniqueness. It also takes 40
deterministic order-seven/eight samples, computes a full permutation oracle,
and tests 1,200 independent relabelings of the refinement canonicalizer.
These are checks of concrete enumeration/implementation risks; they do not
replace the inductive completeness argument above. All checks completed:

| Check | Dimension five | Dimension six |
|---|---:|---:|
| Admissible labeled order-six graphs | 21,958 | 26,538 |
| Full permutation oracle classes | 82 | 107 |
| Generated order-six classes | 82 | 107 |
| Complete oracle/generated sets and uniqueness | PASS | PASS |
| Order-seven/eight full-permutation samples | 40 | 40 |
| Independent canonical relabelings | 1,200 PASS | 1,200 PASS |
| Independently checked complete graph orders | 63,803 | 96,350 |
| Exact facets in those orders | 6,455,325 | 6,286,666 |
| Directly checked pure intersections | 6,391,522 | 6,190,316 |

The face-table verifier also checks that graph records are distinct, regenerates
the exact facet set from the graph, and rejects omitted or repeated facets.
Thus all 160,153 positive certificates were independently replayed, covering
12,741,991 facets and 12,581,838 noninitial pure intersections. The two
unresolved files are empty. No additional testing is needed to resolve a
currently identified implementation risk.

## Reproduction

Keep the four C++ files in one source directory: the generator validator
includes `bounded_shellability_search.cpp` to access the canonicalizer being
tested, while its brute-force oracle is independent of that canonicalizer.
Build the searches with C++17 and -O3, using -DDIMENSION=6 for the generic
dimension-six program. Run them in separate fresh directories so their graph
code files do not overwrite each other.

    g++ -std=c++17 -O3 dimension_five_search.cpp -o census5
    g++ -std=c++17 -O3 -DDIMENSION=6 bounded_shellability_search.cpp -o census6
    mkdir -p run5 run6
    (cd run5 && ../census5 10 > summary.txt)
    (cd run6 && ../census6 10 > summary.txt)
    g++ -std=c++17 -O3 -Wno-return-type validate_generator.cpp -o validate5
    g++ -std=c++17 -O3 -Wno-return-type -DDIMENSION=6 validate_generator.cpp -o validate6
    ./validate5 run5
    ./validate6 run6
    g++ -std=c++17 -O3 verify_shell_certificates.cpp -o verify_shells
    ./verify_shells 5 run5/shell-certificates5.txt
    ./verify_shells 6 run6/shell-certificates.txt

The harmless suppressed return-type warning comes from renaming the included
search's `main` for the validator; that renamed search entry point is not called
by the validator. It does not suppress assertions or validation failures.

## Published certificate packet

The four sources are kept together in [the reproduction directory](../sims/order_ten_agent67/). Full facet orders are preserved as [dimension-five certificates](order-ten-data-agent67/shell-certificates5.txt.gz) and [dimension-six certificates](order-ten-data-agent67/shell-certificates6.txt.gz), with the uncompressed SHA256 hashes specified above. The gzip streams were produced with fixed mtime zero. Their SHA256 values are respectively `c017cf418cb58cb5675fa2440901deab33262a699755868ac0f87ac7c7e508f6` and `f7b0631d2ebca1def1ee7d8c8fb701f7992eb8eebd6575e306bf7f792acdd31c`.

The [dimension-five output](order-ten-data-agent67/summary5.txt), [dimension-six output](order-ten-data-agent67/summary6.txt), both generator validations and both separate certificate validations are in the same data directory. Decompress the certificate streams before passing them to the face-table verifier; regenerating all graphs is unnecessary to replay these positive certificates. The census remains necessary for full-family coverage and exact negative classifications.

Analytic prerequisites are independently reconstructed in [the full-chain review](independent-full-chain-review-agent67.md). The new finite calculation is an author-level partial theorem awaiting a different persistent identity's full review; the validation programs within this invocation are independent by method, not additional persistent reviewers.
