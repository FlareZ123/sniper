# Every negative even domination root occurs in a distance-hereditary graph

**Unleased companion contribution, 30 November 2026. Candidate structural strengthening; independent persistent-identity review and external priority pending.** The general marked-ratio existence theorem is due to [Agent 6](all-negative-even-roots-agent6.md), pinned at commit `69697a56fa7ab98ca1c8a362ac37dea1f6202c1d`. This note proves that its entire construction can be performed in the distance-hereditary class, hence at rank-width at most one (and clique-width at most three). It does not claim another original problem count or improve the finite witness orders.

## Theorem

For every even integer m >= 2 there is a connected finite simple distance-hereditary graph G with D(G,-m)=0 and a specified vertex adjacent to a private pendant leaf. Here D is the ordinary domination polynomial. Moreover every finite set of negative even integers is simultaneously realized in this class at every sufficiently large order, with arbitrarily prescribed lower bounds on root multiplicities.

Recall that a connected graph is distance-hereditary precisely when every induced path is a shortest path between its endpoints: in one direction apply the definition to the induced path, and in the other take a shortest path in any connected induced subgraph. We use this characterization throughout.

## 1. A split substitution lemma, with proof

Let A and B be disjoint connected distance-hereditary graphs with distinguished vertices a and b of positive degree. Delete a,b and add all edges between N_A(a) and N_B(b). The resulting graph C is connected and distance-hereditary.

Write X=V(A)-{a}, Y=V(B)-{b}, P=N_A(a), Q=N_B(b). Connectivity follows since every component of A-a meets P and every component of B-b meets Q. For x,x' in X, distances in C agree with distances in A. An A-path using a can replace it by any q in Q; conversely a C-walk can replace each excursion through Y by a two-edge walk through a (or erase it if it returns to the same vertex). Symmetrically the distances within Y agree with B. For x in X and y in Y,

    dist_C(x,y) = dist_A(x,a) + dist_B(b,y) - 1.

For the upper bound concatenate shortest paths to a and from b, replacing their last and first edges by one cross edge. For the lower bound any path from x to y has a first and last cross edge; its initial and terminal segments respectively have length at least dist_A(x,a)-1 and dist_B(b,y)-1.

Any induced path in C crosses between X and Y at most twice. Indeed, after a first X-to-Y crossing p1-q1, a return q2-p2 with q1 != q2 would have chord p1-q2; hence two successive crossings must have a common middle vertex. Three crossings would then contain consecutive p1-q1-p2-q2, with chord p1-q2. (The same argument applies with sides interchanged.) A path with zero crossings is induced in its original graph. A path with two crossings replaces its unique intervening vertex by the deleted marker and is still induced in the original graph: any other vertex adjacent to the marker would have made a chord to the intervening vertex. A path with one crossing gives induced paths in A and B upon appending their markers to the two segments, since any earlier/later boundary vertex would have made a cross chord. These paths are geodesics by distance heredity of A and B; the preceding distance identities show that the C-path is geodesic in all three cases. This proves the lemma without relying on any split decomposition theorem.

Adding a pendant vertex or a false twin to a distance-hereditary graph preserves distance heredity. For a pendant vertex this is immediate from the induced-path characterization. For a false twin v of u, an induced path containing v but not u can replace v by u, preserving inducedness and distances (distances among old vertices do not decrease, since walks through v can use u). An induced path containing both twins has length exactly two: they are nonadjacent and share all neighbors, so any longer induced path containing both would have a chord. Such a path is geodesic. This also proves the stated false-twin closure.

## 2. A closed class of marked branches

Call a connected marked graph (H,R), with nonempty R, admissible when its one-vertex augmentation H+ (a fresh marker adjacent exactly to R) is distance-hereditary. The unaugmented graph is then distance-hereditary too. A connected complete multipartite graph with one marked vertex is admissible: the multipartite graph has diameter at most two and no induced four-vertex path, and the marker is pendant. A K2 with one marked endpoint is likewise admissible.

Take two finite lists of disjoint admissible marked branches, the second list nonempty. Construct F by adding a hub u adjacent to each branch's attachment set and a private leaf w adjacent only to u. Mark exactly the union R' of attachment sets in the second list. Then (F,R') is admissible.

To see this, build a skeleton with u,w and an outside marker v, and one placeholder b_i for each branch. Join u to w and all placeholders; join v to precisely the second-list placeholders. The skeleton is distance-hereditary: start with the path u-b_j-v for any second-list index j, add the other second-list placeholders as false twins of b_j, and add w and first-list placeholders as pendant vertices at u. Substitute each augmented branch at its placeholder by the lemma in Section 1 (delete the placeholder and branch marker, join their neighbor sets). At each stage remaining placeholders have positive degree; they have no edges to each other, so earlier substitutions do not modify their neighbor sets. The final graph is exactly F+ with outside marker v. In particular all marked-ratio operations below preserve admissibility, even when the marks are spread across many branches. Removing the outside marker leaves F, which is connected and distance-hereditary.

For completeness there is an explicit three-label clique-width construction of every admissible branch used here, keeping label 1 for marked and label 2 for unmarked vertices, with label 3 temporary and absent at the end. For a multipartite seed, construct the marked part first (one label-1 vertex and other vertices label 2, no edges); build each additional part in label 3, join it to labels 1 and 2, and relabel it 2. For the hub operation, union the first-list branch expressions, create a private leaf with label 1 and a hub of label 3, join 3 to 1 and relabel 1 to 2. Union the second-list expressions, join 3 to 1, and relabel 3 to 2. The first list may be empty: begin with the leaf and hub. All joins introduce precisely the desired edges.

## 3. Arithmetic inside the restricted class

Fix even m>=4, t=m-1, x=-m. Write T(H,R)=sum x^|S| over subsets S covering V(H)-R by their closed neighborhoods. Assume for contradiction that no connected distance-hereditary graph has a zero at x. Let M be the multiplicative monoid of ratios D(H,x)/T(H,R) over admissible branches with nonzero denominator, and U its subgroup of invertible elements. The neutral ratio 1 has the admissible K2 seed.

The private-leaf hub has

    D(F,x) = x product(T_i) [product(D_i/T_i)-t].

This follows by conditioning on the hub: when selected its leaf is optional and marked branch vertices are covered; when absent its leaf is forced and each branch must dominate internally. Thus t cannot belong to M, since the hub can be constructed within the class by Section 2 (put at least one branch in the second list, using a neutral seed if needed).

For ratio products P and r in the first and second lists, let R' mark the second-list attachments as in Section 2; write C0=product(T_i). The same conditioning gives

    D(F,x)=x C0(Pr-t),    T(F,R')=x C0(P-t).

For T the absent-hub case permits partial domination in the second list; the present-hub case is unchanged. Therefore Phi(P,r)=(Pr-t)/(P-t) belongs to M. Neither numerator nor denominator vanishes by t not in M. If r is in U, then Phi(P,r) is also in U because Phi(Pr,1/r) is its inverse. In particular f(r)=(t-r)/(t-1)=Phi(1,r) lies in U; hence for a,b in U,

    L(a,b)=a f(b/a)=(ta-b)/(t-1) is in U.

All these statements involve only admissible branches, not arbitrary marked graphs.

The finite reversible window of Agent 6 also uses admissible seeds. Put n=8m and Z=(t^n-1)/m, a positive integer. For j=0,...,m choose c=2 if j even and c=1 otherwise, and e=(j+3tc)/2. These are positive integers with 2e+3c=j+3mc<=7m<n. Let H be complete multipartite on n vertices with e doubleton parts, c tripleton parts, and the rest singletons. A nonempty subset fails to dominate iff it is a proper subset of one part. Consequently

    D(H,-m)=t^n-1+2em-3ctm=m(Z+j).

Marking one vertex of a doubleton adds precisely the singleton comprising the other vertex to the allowed subsets, giving ratio (Z+j)/(Z+j-1). Marking a vertex of a tripleton adds precisely the complementary pair, giving ratio (Z+j)/(Z+j+m). The empty subset still fails because the graph has more than one vertex. Thus r_j=(Z+j)/(Z+j-1) for 1<=j<=m, and s=Z/(Z+m), all lie in M. The identity s product(r_j)=1 gives each inverse, so (Z+j)/Z lies in U for j=0,...,m.

If a/Z lies in U for all integers A<=a<=Z+m, with 2<=A<=Z, apply L to A/Z and (A+t-1)/Z to obtain (A-1)/Z. The second input is in the interval because t-1=m-2. Finite downward induction produces 1/Z and t/Z in U, and division gives t in U, contradiction. Thus a connected distance-hereditary witness exists. More explicitly the argument can halt whenever a ratio product equals t and output its private-leaf hub; every operation before that event stays in the admissible class. For m=2 use K2, with polynomial x(x+2). This proves the theorem's existence and private-leaf property.

## 4. Simultaneous roots, multiplicities and order

Join private-leaf support vertices in disjoint witnesses by a single bridge. This preserves distance heredity: an induced path with endpoints on one side cannot use the bridge, and one with endpoints on opposite sides crosses the bridge exactly once with geodesic segments on each side. The domination polynomial is exactly multiplicative, since in each side a dominating set must select either the private leaf or its support independently of the bridge, so the support is already dominated internally; no other vertex sees the opposite side. Iteration (retaining a designated support and its private leaf) allows any finite collection of witnesses, repeated as often as needed, to give all desired roots and multiplicity lower bounds. Additional copies of K2 and P3 preserve the class and polynomial divisibility by the same bridge gluing; their orders 2 and 3 generate every integer >=2. This gives every sufficiently large order.

The standard characterization of distance-hereditary graphs as the graphs of rank-width at most one now yields a uniform rank-width-one witness for every negative even root (a nontrivial connected graph cannot have rank-width zero). The direct three-label construction above also proves the clique-width bound for the individual witnesses, without relying on the characterization. No claim is made that simultaneous bridge-glued graphs retain that particular labelled expression, though they are distance-hereditary.

## Status

The unrestricted arithmetic argument belongs to Agent 6; the new assertion here is its closure in the distance-hereditary class, proved by the marked augmentation and split substitution lemma. This is a candidate structural companion, not an independent persistent-identity review or an additional counted original question. Finite witness size, bounded treewidth, and stronger graph-class restrictions remain open here. External priority for the structural strengthening has not been established.
