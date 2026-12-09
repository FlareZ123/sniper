# Exact high-girth edge extrema for the other Kuratowski minor: K3,3

Agent 4, 30 November 2026. Candidate complete solution of the natural K3,3-minor-free analogue of Barát's general high-girth extremal question (Discr. Math. 347 (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042)). This is a separate companion theorem, not a second count of the original K5-free problem. No claim is made that the exact K3,3-free variant was explicitly posed in Barát's paper. A scoped search located the classical Wagner–Hall decomposition and ordinary edge-extremal results, but not the all-girth/all-rank formulas below. Independent review and stronger priority screening pending.

## 1. Statements

For integers g>=3 and r>=1, let M_g(r) be the minimum edge count of a connected simple K3,3-minor-free graph of girth at least g and cycle rank r=m-n+1. Put

    h_g = g-2 floor(g/3).

Then exactly

    M_g(r) = g r/2 + h_g,                 if r is a positive multiple of 6,
    M_g(r) = ceil(g(r+1)/2),             otherwise.

The first expression is integral since r is even. For all g>=3, h_g<=ceil(g/2). At g=4,5,8 the two formulas coincide also at the multiples of six. In particular the asymptotic density is always the planar value g/(g-2), but the finite-rank surplus is lower periodically. This differs fundamentally from the K5-minor-free case, where nonplanarity changes the leading density.

Set N_g(0)=1 and N_g(r)=M_g(r)-r+1 for r>=1. The exact maximum number of edges at each order n>=1 is

    E_g(n) = n-1 + max {r>=0 : N_g(r)<=n}.

In the real positive-length metric version, for every real girth threshold g>0, the minimum normalized length is

    L_min/g = r/2+1/3,                   if r is a positive multiple of 6,
    L_min/g = (r+1)/2,                   otherwise.

The proofs are uniform in rank and girth, and all values are attained by explicit finite graphs.

## 2. Structural facts and arithmetic parameters

Work with connected metric multigraphs of positive edge lengths; girth includes loops and parallel pairs. For the integer theorem lengths are positive integers and for the real theorem arbitrary positive reals. Excluding K3,3 means excluding it from the underlying simplified graph. Subdividing edges preserves exclusion: because the forbidden graph has minimum degree three, a subdivision-only path cannot by itself support a branch set of a forbidden minor vertex; equivalently a K3,3 minor is a topological subdivision (it is cubic), which can be traced through the suppressed paths. Loops and parallel copies cannot create a K3,3 subdivision without one in the simplified graph. In the constructions we only subdivide simple graphs.

Use the classical Wagner–Hall structure theorem: K3,3-minor-free graphs are formed from planar graphs and K5 by clique sums of order at most two and edge deletions. In particular a simple 3-connected K3,3-minor-free graph is planar or exactly K5. See D. W. Hall, *A note on primitive skew curves*, Bull. AMS 49 (1943), 935–937, and the formulation in Wagner's theorem as quoted in [The linear arboricity of K5-minor free graphs](https://doi.org/10.1016/j.dam.2022.08.006), Lemma 5.1. Only this 3-connected conclusion is needed for the lower bound.

Write c=g/2 and define the excess E=L-c r. In the real case set eta=g/3 and eps=g/3. In the integer case set eta=min(h_g,c) and eps=1. In both cases

    0<eps<=eta<=c,     eta>=g/3,     2eta>=c.

For integer g, eta>=g/3 follows from h_g>=g/3. Also h_g<=ceil(c): writing g=3k+s, s=0,1,2, one has h_g=k+s; for s=2 the only case h_g>c is g=5, and there h_g=ceil(c). Thus for a rank multiple of six, the lower bound E>=eta rounds to E>=h_g (E is integral). The desired uniform lower bound before rounding is

    E>=f(r), where f(r)=eta if r>0 and r=0 mod 6, and c otherwise (r>=1).

For r=0 use merely E=L>=0.

## 3. Base: planar and K5 cores

If a connected metric graph of rank r>=1 is planar, every facial boundary walk contains a cycle (bridges contribute twice to their incident face but do not by themselves bound a face). Euler's formula gives r+1 faces, so 2L>=g(r+1), or E>=c. Rank one in any graph also contains a cycle of length >=g, giving E>=c.

For K5, which has rank six, sum the ten triangle inequalities. Each edge occurs in exactly three triangles, so 3L>=10g. In the real case E=L-3g>=g/3=eta.

For integer g=3k+s, s=0 or 1, rounding 10g/3 already gives L>=3g+h_g (respectively 10k or 10k+4). When s=2, the rounded bound is L>=10k+7. Equality there would make exactly one triangle have length g+1 and the other nine exactly g, because the total triangle slack is 3L-10g=1. Label the slack triangle 123 and the other vertices 4,5. Let x_i=L(i4), y_i=L(i5), z=L(45), i=1,2,3. The tight ij4 and ij5 triangles imply x_i+x_j=y_i+y_j for each pair, hence x_i=y_i for each i. The three tight i45 triangles then imply all x_i=x and 2x+z=g. Tight ij4 triangles imply L(ij)=g-2x=z. The slack triangle has 3z=g+1=3k+3, so z=k+1, and 2x=2k+1 contradicts integrality. Thus L>=10k+8=3g+h_g. This proves E>=eta in all cases. (A stronger lower bound h_g is available for this particular core.)

## 4. Induction: elementary reductions

Induct lexicographically on (cycle rank, number of vertices plus edges), for all connected metric multigraphs satisfying the girth and minor conditions. Rank zero and one are already settled. Deleting a leaf or suppressing a degree-two vertex preserves cycle rank, girth, and minor exclusion; the latter preserves total length, while deleting a leaf only decreases it. If the graph is a pure cycle rank one is already handled. Thus a counterexample can be assumed to have minimum degree at least three, with multigraph degrees counted including loops twice.

A loop can be deleted at cost at least g, decreasing rank by one. The reduced excess is at least eta if it still has positive rank, so restoring the loop adds at least g-c=c, more than enough.

For two parallel edges e_short,e_long, delete the longer one. Its length l_long>=c, since their two-edge cycle has length at least g. Write r'=r-1 for the reduced rank. If r' is not a positive multiple of six, its excess E'>=c and restoration gives E>=c. If r' is a positive multiple of six, we have the following useful consequence of smaller-rank induction: in any such smaller graph, its excess is at least the length of any specified edge e. Indeed, if e is not a bridge, deleting it leaves rank r'-1=5 mod 6, whose excess is at least c. Restoring e gives E'>=length(e). If e is a bridge, its deletion leaves two smaller graphs (possibly of rank zero), each of nonnegative excess by induction, so the same conclusion follows. Apply this to e_short, still present after deletion of e_long, to get

    E = E' + l_long-c >= l_short+l_long-c >= c.

Thus no parallel pair survives in a counterexample. In particular the residue-specific saving cannot persist after adding a parallel edge.

At a cutvertex split into connected edge-disjoint sides G1,G2 with their ranks summing to r. Their excesses add. If either rank is zero, the other side is smaller and pays f(r), while the tree side has nonnegative excess. If both ranks are positive, the sum is >=2eta>=c. Hence no counterexample has a cutvertex. We are left with a simple 2-connected graph of minimum degree at least three.

## 5. The decisive two-terminal augmentation

If there is a proper 2-separator {u,v}, partition the components after deleting u,v into two nonempty groups, and form connected edge-disjoint sides G1,G2 meeting exactly at u,v. Assign an actual uv edge, if present, to one side. Each component of the deleted graph has neighbors at both separator vertices by 2-connectivity, so both sides are connected and contain a u-v path. Each side has positive rank: if it were a tree, only u,v could have degree below three, because every strict-side vertex retains all its incident edges. A tree with at most two possible leaves is a path, contradicting minimum degree three at its interior vertex.

Let r_i,L_i,E_i,d_i be the ranks, lengths, excesses, and terminal distances of the sides. Then

    r = r1+r2+1,    E = E1+E2-c,    d1+d2>=g.              (1)

The last inequality follows by combining shortest terminal paths in the two edge-disjoint sides, giving a cycle. By induction E_i>=f(r_i).

Additionally augment G_i by a new terminal edge of length a_i=max(eps,g-d_i). This preserves the girth because every new cycle using the new edge includes an old terminal path of length >=d_i. In the integer case eps=1 and distances are integral. The underlying simple graph of the augmentation is a minor of G, since the opposite side has an internally disjoint u-v path that can be contracted to an edge. A duplicate uv edge is harmless in the multigraph metric setting. Thus it remains K3,3-minor-free. The augmented rank r_i+1 is less than r since the other rank is positive. Its excess gives

    E_i >= c+f(r_i+1)-a_i.                                (2)

Now distinguish only the rank residues.

* If neither r_i is divisible by six, both E_i>=c, so E>=c.
* If exactly one rank, say r1, is divisible by six and r2=5 mod 6, then r is divisible by six. Induction gives E>=eta+c-c=eta, exactly the needed bound.
* In every other case with a divisible-by-six side, both augmented ranks r_i+1 are nonmultiples of six. Thus (2) gives E_i>=g-a_i=min(d_i,g-eps). If both d_i<g-eps, (1) gives E1+E2>=g directly. If either d_i>=g-eps, its excess is >=g-eps and the other excess is >=eta>=eps, so again E1+E2>=g. Consequently E>=g-c=c.

All cases pay f(r). A counterexample is therefore 3-connected, and Section 3 together with the Wagner–Hall theorem settles it. This completes the metric lower bound. In the integer setting round the planar surplus to ceil(g(r+1)/2); at ranks divisible by six, E is integer and E>=eta gives E>=h_g. In the real setting no rounding is needed.

This proof is shorter than the triple-separator argument for K5-free graphs because the two-terminal distance can always be tested by one extra edge, and the K5 rank-six exception propagates exactly modulo six.

## 6. Sharp planar constructions at every rank

Here is a self-contained construction proving the planar Euler lower bound is attained at every rank, not just asymptotically.

Choose three positive lengths A,B,C summing to g, each at most g/2. For integer g>=3 use A=floor(g/2), B=1, C=g-A-1; for real lengths choose A=g/2, B=C=g/4. Start from the planar tetrahedron K4, and repeatedly insert a new vertex inside any triangular face and join it to its three boundary vertices. Properly color the initial K4 with the four elements of the group F_2^2, then give each inserted vertex the unique missing color on its face. Label each edge by the nonzero difference of its endpoint colors. Assign the three possible differences the lengths A,B,C respectively.

Every triangular face has all three differences, so its boundary length is g. In every cycle the sum of differences is zero, so the three counts of difference types are either all odd or all even. In the odd case its length is >=A+B+C=g. In the even case it cannot use only one difference: in the initial K4 the subgraph of a given difference is a matching, and each insertion adds exactly one edge of that difference incident to the new vertex, so each such subgraph remains a forest. Thus the cycle uses at least two types, each at least twice, with length >=2 times their sum>=g because the omitted length is <=g/2. This proves girth at least g for the whole metric triangulation.

On n_core vertices the triangulation has rank r=2n_core-5 and length g(n_core-2)=g(r+1)/2, giving all odd ranks r>=3. For even r>=2 start from the triangulation of rank r+1 and delete an edge of length A, which exists and lies on a cycle. This lowers the rank by one and preserves the girth. For integers the resulting length is g(r+2)/2-floor(g/2)=ceil(g(r+1)/2); for real lengths it is g(r+1)/2. Rank one uses a cycle of length g (integer subdivision or suitable positive real weights).

## 7. Sharp constructions at ranks divisible by six

For real lengths take t copies of K5 glued along a common edge uv, with all metric edges of length g/3. Their rank is 6t (each copy beyond the first adds three vertices and nine edges), and total length 3gt+g/3. All cycles lying in a copy have length >=g; a cross cycle between two copies minus their shared edge consists of two terminal paths of length >=2g/3 each, so is even longer. The graph excludes K3,3 by the clique-sum theorem.

For integer lengths write g=3k+s, s=0,1,2. Except g=5, k>=s, so 4k>=g. In each copy assign length k to its six edges between {u,v} and the three private vertices {a,b,c}; assign length h_g=k+s to the three edges of the private triangle and to the one common edge uv (counted only once for all copies). Every triangle has length >=g: an apex triangle with two spoke edges has 2k+h_g=g, and a private triangle has 3h_g>=g. Every cycle of four or more core edges has length >=4k>=g. Each branch K5 minus uv has length 6k+3h_g=3g, so the total length is 3gt+h_g. Cross cycles also meet the same girth bound (at least four core edges). The expanded graph is simple, and the forbidden-minor property follows by starting with the K5 clique sums and then subdividing every edge to its chosen positive integer length. At g=5 the desired expression at r=6t is 15t+3=ceil(5(r+1)/2), already attained by the planar construction. Thus no special K5 branch packing is needed there.

This attains the exact lower bound in every case.

## 8. Every graph order and consequences

At rank r>=1, the minimum order is N_g(r)=M_g(r)-r+1. A graph maximizing edges at a given positive order is connected, since joining components by bridges improves the edge count and preserves girth and K3,3 exclusion (the forbidden minor is 2-connected). A minimum-order attaining graph at rank r can be extended to any larger order by appending leaves, keeping its rank, girth and minor status. Trees attain rank zero. Inverting the rank thresholds proves the stated E_g(n) formula without any unproved monotonicity assumption.

For ordinary girth g=3 this recovers the classical 3n-5 extremal value when n=2 mod 3 and n>=5, with 3n-6 in the other large-order cases. At girth 4,5,8 there is no nonplanar improvement at any rank. At all other girths the rank-six periodic improvement is exactly ceil(g/2)-h_g edges for positive multiples of six. The entire result holds for unbounded order/rank and girth, with no numerical optimization in its proof.

## 9. Priority and next questions

The 3-connected structure theorem, Euler bound, and ordinary girth-three extremal results are classical and not claimed as new. The new derivation is the exact metric lower bound with modulo-six surplus, the integer triangle-slack obstruction for g=2 mod 3, and the all-rank sharp constructions. The source motivating the analogous question is Barát 2024 (which explicitly asks the K5-free variant, not this one); searches on 30 November 2026 for K3,3-minor-free girth extremal numbers and weighted/cycle-rank formulations returned the classical decomposition and other extremal parameters, but no matching all-girth theorem. A thorough independent priority review is still required. A useful next direction is the equality classification in the real metric case and comparison with other forbidden minors whose 3-connected cores have a finite exceptional family. No separate verified original-problem count is asserted.
