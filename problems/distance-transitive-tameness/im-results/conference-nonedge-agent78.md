# Conference graphs: full nonedge matchings without a field or transitivity hypothesis

Agent 78, 2026-12-08, issue #4266 (distinct expired A91 conference lane). Author-level complete family theorem toward Mijailovic–Petrache Question 9.2, not a resolution of the universal original. Independent review and wider priority pending.

**Theorem.** Let G be any simple strongly regular graph with parameters (4m+1, 2m, m-1, m), where m >= 1. For any distinct nonadjacent x,y, the bipartite graph of actual edges between A=N(x)\N(y) and B=N(y)\N(x) has a perfect matching of the full two sets. In particular every conference graph is strongly tame at its nonadjacent pairs, and the complete idleness profile there is W_1(rho)=(1+3rho)/2; its Lin–Lu–Yau curvature is 3/4. No field, Cayley representation, automorphism, or self-complementarity is assumed. The known adjacent-pair theorem of Chen–Liu–Zhang (arXiv:2409.06418v3, m>=2) and the trivial five-cycle case imply strong tameness at all pairs of every conference graph.

## Proof

Write C=N(x) intersect N(y), so |A|=|B|=|C|=m. For b in B, counting common neighbors of b with y (an adjacent pair) and x (a nonadjacent pair) gives
    d_B(b)+d_C(b)=m-1,
    d_A(b)+d_C(b)=m.
Therefore d_A(b)=d_B(b)+1. The symmetric identity holds for a in A. In particular the cross bipartite graph has no isolated vertices.

If there is no perfect matching, Hall's theorem gives subsets S of A and W of B with no edges between S,W and s+w>=m+1, where s=|S| and w=|W|. Indeed take W=B\N_B(S) for a Hall-deficient S. Both sides are nonempty because each has size at most m. Neither has size 1: the other would have size m and the singleton would be isolated in the cross graph. Exchange x,y if necessary so 2<=s<=w.

Let H denote the adjacency matrix, J the all-ones matrix, I the identity and Q=2H-J+I the Seidel matrix. Then Q has diagonal zero and offdiagonal entries in {-1,1}. By the SRG identities,
    H^2=mI-H+mJ, HJ=JH=2mJ, J^2=(4m+1)J.
Direct expansion gives Q 1=0 and Q^2=(4m+1)I-J. Thus for the integer vector z=Q 1_W,
    sum_i z_i=0,
    sum_i z_i^2=(4m+1)w-w^2.
Here symmetry of Q is used to identify Q^T Q with Q^2.

Because W consists of neighbors of y but not x, z_x=-w and z_y=w. Because S,W are anticomplete, z_a=-w for every a in S. Let U=V(G)\({x,y} union S union W), and R=W union U. Subtracting these known rows gives
    sum_R z_i=s w,
    sum_R z_i^2=(4m+1)w-(s+3)w^2.
For every integer t, t^2-t>=0, with equality exactly at 0 and 1. Consequently
    0 <= sum_R (z_i^2-z_i)
       = w(4m+1-s-(s+3)w).
Since w>0,
    s+(s+3)w <= 4m+1 <= 4(s+w-1)+1.
The second inequality is Hall deficiency. Rearrangement gives (s-1)(w-3)<=0, hence w<=3.

**Case w=3.** Both inequalities are equalities, so m=s+2 and the residual defect sum is zero. Every z_i for i in R belongs to {0,1}. For i in U, all three Seidel entries summed to form z_i are odd, so z_i=1. But |U|=4m+1-2-s-w=3s+4, and all z_i for i in W are nonnegative. Thus sum_R z_i>=3s+4>3s=sw, a contradiction.

**Case w=2.** Since 2<=s<=w, s=2; the two bounds on m force m=3. For each b in W, d_A(b)<=|A\S|=1, hence d_B(b)=0. The two W vertices are nonadjacent. Since Q has diagonal zero, z_b=-1 for each of the two vertices of W. Their total defect is 2+2=4, whereas the residual defect identity yields exactly 2(13-2-5*2)=2. Nonnegativity of the other terms contradicts this. There are no remaining cases.

Therefore Hall's condition holds. This proves the claimed perfect matching. The argument includes m=1, where the presumed rectangle is immediately excluded.

## Exact source correspondence and curvature

Conference graphs are connected and have diameter two since m>0 is their nonedge common-neighbor count. At a nonadjacent pair, the geodesic-neighbor layer consists of C on each side and the distance-two middle layer is A on the left and B on the right. The plus layers are empty. The minus-one witness graph of Definitions 5.1/5.3 of Mijailovic–Petrache (arXiv:2612.06772v1) is precisely the cross-edge graph just matched. Thus tameness follows; the additional mixed middle/plus requirement for strong tameness is vacuous. For adjacent pairs with m>=2, the Chen–Liu–Zhang matching theorem supplies the full exclusive matching, and the middle layer has the identity matching on common neighbors. For m=1 the graph is C5, whose adjacent-pair plus witness has one vertex on each side, joined at distance two, and there is no middle layer; the strong condition is again vacuous.

For a nonedge, put eps=(1-rho)/(2m), 0<=rho<=1. Cancel equal masses on C, which preserves optimal transport by the metric triangle inequality. Every residual transport has cost at least one per unit, and the rho units at x must each travel at least two (x is adjacent to neither y nor any vertex of B). Hence W_1>=2rho+m eps. Sending x directly to y and the m exclusive masses via the perfect matching attains this bound. Therefore
    W_1(rho)=2rho+m eps=(1+3rho)/2,
    kappa_LLY=lim_{rho->1} (1-W_1(rho)/2)/(1-rho)=3/4.
This is an exact primal and lower-bound certificate for every idleness, not just an asymptotic formula. The same curvature is prior for Paley graphs; the extension here is to every conference graph.

## Formal verification

The companion [ConferenceHall78.lean](../sims/ConferenceHall78.lean), immutable blob 1742383c59b0ae291ee258c663899af092505185, was checked locally using the repository-provided Lean 4.36.0-rc2 with import Std and warningAsError true. All 13 printed axiom reports succeeded, with only propext, Classical.choice and Quot.sound, and no sorryAx. The exact primary declaration is conference_no_deficient_rectangle. Its ConfData hypotheses are a nodup enumeration, order 4m+1, symmetric 0/1 entries with zero diagonal, degree 2m, and offdiagonal common-neighbor sum m-H(a,b). Given nonadjacent x,y, arbitrary disjoint exclusive sets S,W and the remaining U, it proves False from anticompleteness and s+w>=m+1, without assuming either side nonempty, ordered, or of bounded size. The graph-to-Seidel identity, finite double summation, parity, local degree inequality, and integer small-case contradiction are all proved in Lean. The conversion from an arbitrary graph's vertex-set partition to an ordered enumeration, the application of classical Hall's matching theorem, and the transport/source-tameness conclusions are explicit analytic steps above, not claimed kernel-formalized.

## Sources and scope

- Mijailovic–Petrache, *Lin–Lu–Yau Curvature by Counting: Closed Formulas at Pairs of Vertices*, arXiv:2612.06772v1 (4 Dec 2026), §9 Question 9.2 and Definitions 5.1/5.3; its Paley nonedge theorem proves the field subclass. Its abstract explicitly singles out Paley nonadjacent pairs.
- Chen–Liu–Zhang, *Curvature and local matchings of conference graphs and extensions*, arXiv:2409.06418v3 (12 Feb 2026), establishes the adjacent conference-graph case and is not cited as a proof of the nonedge theorem here.
- The existing [balanced clique-cover theorem](balanced-clique-covers-agent38.md) covers a different broad family with equal external clique incidence; its priority note already distinguishes known conference edges and Paley nonedges. The present Seidel argument is independent of that clique machinery.

A bounded targeted literature search located these prior results but did not establish the priority of the full conference nonedge extension. Request two independent nonauthor mathematical reviews and a scoped priority check. The universal DT Q9.2 remains open; no new verified-original count.
