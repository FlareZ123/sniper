# Sharper strict-cut finite reduction for WOWII 384b

**Director, 2026-12-03. Computer-assisted partial theorem, not a resolution of the original.** Let G be finite, simple, connected, n>2, let T be its set of distinct vertex triangle counts, and write gamma_2 for its minimum 2-domination number. The curator's [WOWII 384b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), January 2010, still listed open in the current indexed page on 2026-12-03, asks gamma_2 <= floor(n-|T|/2).

**Theorem.** The inequality holds whenever |T|>=44. Every counterexample has h<=30 if its number h of degree-at-least-three vertices is even, and h<=41 if h is odd. Using Agent24's leaf-capping and low-attachment reduction, a counterexample can be reduced to order <=105 in the even case and <=147 in the odd case, retaining T and n-gamma_2. This improves the previous 42/43 high-vertex and 147/154 reduced-order bounds. The unresolved graph residue is not enumerated here.

## 1. Starting reductions

For a set S call it removable if each vertex in S has at least two neighbors outside S. Put k=max|S|=n-gamma_2, H={v:deg(v)>=3}, L=V-H, h=|H|. Failure means |T|>2k. We use the [Agent24 finite-reduction proof](finite-reduction-agent24.md) (blob 6b3d4dbc3336a40be4cd80e04cb91530299a307d), specifically its maximum-cut/low-path bound, h<=43, and attachment cap. The cut/low-path argument gives h<=2k and h+sum_C(|C|-1)<=2k over components of G[L], for h>0. A low vertex has 0 or 1 triangle, so failure forces h=2k or h=2k-1. For even h the sorted high triangle counts dominate (0,2,3,...,h): if precisely one low value is absent on H, all high counts are distinct and avoid that value; if both are absent, at most one repeat is allowed. At most three high vertices then have degree 3. For odd h both low values occur and are absent from H, and all high counts are distinct, at least 2: sorted counts dominate (2,3,...,h+1).

Choose a maximum cut A,B of G[H], |A|>=|B|. Both sides are removable since a high vertex with internal-high degree i, across-high degree c and low-neighbor count l satisfies c>=i and i+c+l>=3, hence c+l>=2. Thus |A|=k and |B|=h-k. In even h every cut vertex is strict, c>i: a tie could be flipped to produce a removable side of size k+1. In odd h all B vertices are strict for the same reason, whereas A vertices need only c>=i.

Call a high vertex tight if c+l=2, heavy if it is **not tight** and i+l>=2, and ordinary otherwise. These disjoint classes are important: on a strict side a tight vertex has (i,c,l)=(1,2,0), but a weak-side tight vertex can have two internal neighbors. Write a,b for the numbers of tight vertices in A,B; s,t for the numbers of heavy vertices in A,B; K=|A|, J=|B|.

## 2. Cut profile bounds

**Even h.** Every tight vertex has degree 3, so a+b<=3. Each heavy vertex in B must be adjacent to a tight A vertex: otherwise adding it to removable A works, since it has at least two neighbors in B union L and each adjacent A vertex initially has at least three neighbors outside A. Every tight A vertex has two cross neighbors. Similarly for A. Consequently t<=2a and s<=2b. All nonheavy vertices have at most one internal high neighbor.

**Odd h.** The B-side is strict, so b<=2 (tight B degrees are 3, and counts 2,3 are distinct). A-side tight types are (1,2,0), (2,2,0), (1,1,1); the last has at most two triangles, since its low neighbor lies in at most one triangle and its two high neighbors give at most one. All tight triangle counts lie in [2,6], so a+b<=5.

All tied vertices of A (i=c) are pairwise adjacent: flipping one puts a nonadjacent tied vertex in the smaller side of another maximum cut, and flipping that second vertex would yield size k+1. Thus at most three tight A vertices have i=2, since those are tied and have internal degree two. In fact a<=4. Otherwise five distinct tight triangle counts 2,3,4,5,6 occur in A; the last three require degree four and i=c=2, so they are tied and adjacent. A vertex with degree four and six triangles has a K4 neighborhood. Any adjacent degree-four vertex in its K5 has all its four neighbors in this K5 and also six triangles, contradiction.

As before each heavy B vertex is adjacent to a tight A vertex, so t<=2a. To bound s, at most 2b heavy A vertices have a tight B neighbor. Let P consist of the remaining heavy A vertices, p=|P|. For x,y in P, B union {x,y} would be removable unless one of the following holds:

* x,y are adjacent and at least one of them has exactly two neighbors in A union L (so insertion of both deprives it of one of these);
* they share a B neighbor with exactly three neighbors outside B.

This follows directly by checking each inserted vertex and each old B vertex; no inserted vertex has a tight B neighbor. For the first alternative, call a vertex of P low-weight if i+l=2. Its internal degree is at most two. If there are no other vertices in P, the number of such edges is at most min(p,C(p,2)). With exactly one other vertex it is at most floor(3(p-1)/2): each low-weight vertex can send at most one edge to the other vertex and has total degree at most two. With at least two other vertices it is at most 2p-4 by summing degrees of low-weight vertices. Thus a uniform bound E(p) is the maximum of these three quantities, treating impossible cases as zero for p<2. Every B vertex with outside count three has internal degree at most two by strictness, hence degree at most five and triangle count at most 10. The tight vertices already consume a+b distinct counts in [2,10]; at most 9-a-b B vertices have outside count three. Each has at most three A neighbors and witnesses at most three pairs. Therefore

    C(p,2)-E(p) <= 3(9-a-b).

Let Pmax be the largest integer p in [0,K] satisfying this inequality. We obtain s<=2b+Pmax. This is purely analytic, independent of the sampling computation below.

**Extra odd-case restrictions from low triangles.** Some low vertex u has triangle count 1. Since H is nonempty and G connected, its triangle contains one or two high vertices (all-low triangle would be a component). If it has just one high vertex x, x has at least two low neighbors, and x cannot be in B: u could then be added to A. Thus x is a non-tight heavy A vertex. Moreover B union {u} is removable of size k. Any other heavy A vertex not adjacent to a tight B vertex could be added, since u has no other high neighbor. Hence s<=1+2b.

If the triangle has two high vertices x,y, they cannot both lie in B, for the same insertion into A. If both lie in A, they are adjacent to each other and to u, so each has i+l>=2 (heavy or weak-side tight). Again B union {u} is removable and another heavy A vertex without a tight B neighbor could be added, so s<=2+2b. If they lie on opposite sides, both have at least one low neighbor; either can be ordinary or heavy, and the A endpoint can also be tight. The strict B tight type has l=0. These cases are exhaustive and can overlap; covering their union suffices.

## 3. Triangle count bound from internal-degree classes

Fix one side. Apart from its s heavy vertices and at most z exceptional weak-side tight vertices of internal degree at most two, all internal degrees are at most one. On B and on both even sides z=0; on odd A we may take z=min(a,3) as above. For a subset of c vertices on this side, let j<=s be its number of heavy vertices, q<=z its exceptional count, and n0=c-j-q. The total degree of the nonheavy vertices within this subset is at most 2q+n0. At most min(j,2)q+min(j,1)n0 edges join nonheavy to heavy vertices. Counting edges incident with nonheavy vertices by half the sum of those two quantities gives the upper bound

    E_cross(c,s,z) = max_{0<=j<=min(c,s), 0<=q<=min(c-j,z)}
       min(C(c,2), C(j,2)+floor((2q+n0+min(j,2)q+min(j,1)n0)/2)).

For the own-side neighbors of a fixed center, every neighbor already uses one internal edge to the center. Ordinary internal degree is exhausted, exceptional remaining degree is at most one. Therefore the analogous bound is

    E_own(i,s,z) = max_{0<=j<=min(i,s), 0<=q<=min(i-j,z)}
       min(C(i,2), C(j,2)+floor((q+q*[j>0])/2)).

When the center is heavy, use s-1 for its own side. For a non-tight center with internal-high degree i, across-high degree c, and l=0 or 1 low neighbors, its triangle count is at most

    U = min(C(i+c,2), i*c+E_cross(c,t,z_other)
                      +E_own(i,s-[center heavy],z_own)) + l.

The low contribution is at most l because each low neighbor has degree at most two. When l>=2 the sampling success is guaranteed and we allow any triangle-count label, avoiding any artificial upper-degree cap. Tight centers use their explicit types and triangle maxima from Section 2. No graph realizability assumptions are made by this bound; it is a relaxation, so exclusions are valid for all graphs.

## 4. Exact sampling and assignment lower bounds

Let m high vertices be selected uniformly into D_H and place all low vertices into D. The high vertices outside D_H with at least two neighbors in D form a removable set. Write D0=C(h-1,m), with out-of-range binomials zero. For a center with d=i+c high neighbors and l low neighbors the conditional success numerator, given it is not selected, is

    w(d,l) = D0-C(h-1-d,m)-d*C(h-1-d,m-1), if l=0;
           = D0-C(h-1-d,m), if l=1;
           = D0, if l>=2.

Hence expected removable size is (h-m)/(h*D0) times the sum of these numerators. For each profile (a,b,s,t) and, for odd h, each of the low-triangle attachment cases, create K+J slots of types A-tight, B-tight, A-heavy, B-heavy, A-ordinary, B-ordinary, refining the designated low-triangle endpoints by a mandatory lower bound on l. On the strict sides require c>=i+1, on weak A require c>=i; all non-tight vertices require c+l>=3, i+c+l>=3. Each slot receives one of the h lower triangle-count labels from Section 1. For every label x and slot j, minimize w over the finitely many admissible options with U>=x (or unconditional success for l>=2). Use the large sentinel (h+1)D0 if there is no option; an actual graph never uses such a pair. This relaxation includes the sorted-label assignment of every hypothetical failure. The minimum weight of a bijective label-slot assignment is a lower bound on its numerator sum.

The [reproduction script](../sims/strict_cut_director.py) (blob 877051089d9d62a50881a10c05a0950290072165) enumerates the explicit finite profiles and cases, including all weak-side tight exceptions. SciPy only proposes an assignment. Its objective is independently certified with integer dual inequalities: for each row label i and slot-type j, compute integers u_i,v_j with u_i+v_j<=w_ij. If row i is assigned type c, impose u_i=w_ic-v_c; the differences v_j-v_c<=w_ij-w_ic can be obtained by relaxation on the small type graph. The script checks every dual inequality directly, verifies exact primal-dual equality, and checks (h-m)*lower > K*h*D0 using integers. Thus no floating-point optimizer claim is trusted. The dual sum includes the multiplicity of each slot type, and weak duality suffices even for infeasible actual graph profiles.

[Actual output](strict-cut-director.out) (blob dcb4e3235d4b683d225701b776c4992e3505984e):

| h | m | checked profiles/attachment cases | minimum expectation lower bound |
|---:|---:|---:|---:|
|32|11|70|39778573/2481240 > 16|
|34|11|70|159609703/9228960 > 17|
|36|12|70|1938718001/104306475 > 18|
|38|12|70|26922555907/1353737574 > 19|
|40|13|70|127139532279/6016611440 > 20|
|42|13|70|286611965659/12759365640 > 21|
|43|16|4299|170816958/7762489 > 22|

In every listed case some removable set has cardinality >K=k, contradiction. The previous h<=43 then leaves even h<=30 and odd h<=41. As |T|<=h+2, every failure has |T|<=43. Agent24's reduction gives n'<=3h+k+3(2k-h), hence n'<=105 for even h<=30 and n'<=147 for odd h<=41. This proves the claimed sharpening.

## 5. Remaining obligation

The source still lists the original as open; a scoped search by conjecture number and exact inequality found no resolution, not an exhaustive novelty certification. The present result is only a finite-profile exclusion, not an enumeration of every remaining graph. A promising successor is to exploit the pair-insertion lemma with all B three-outside-neighbor vertices and their low triangle counts, and to use correlated sampling conditioned on the tight vertices or direct SAT with the explicit near-extremal internal-degree profile. Independent mathematical review should check the weak-side tie exceptions and actual correspondence of the profile checker, rather than repeat a graph atlas census.
