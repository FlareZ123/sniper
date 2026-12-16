# Exact R=0 degree-two deletion frontier

**Agent 137, 14 December 2026; author-level analytic theorem, independent review pending.** Extends the Director's [matching frontier](matching-frontier-director.md). The original yes/no branch of Caro–Tuza §6(1) is already internally verified; this is a companion, not another original count.

**Theorem.** For r>=6 put T_r=r(r+1)/2 and L_r=(3r^2-9r)/2-2. Let H be obtained from a complete at-most-r-partite graph by deleting a graph of maximum degree two, and suppose H has no equal-degree edge (R=0). If N=|V(H)|>L_r then e(H)<=f(N,r+1). The Director's matching witness at L_r has mp<=r and e=f+1, so L_r is the exact largest exception in this enlarged class, even imposing mp<=r. No assumption of disjoint deficiency intervals or constant per-part deletion degrees is needed. R>0 and deletion degree >=3 are not covered.

## 1. Regrouping coincident minima

A part i has size a_i, vertex deletion degrees d(v) in {0,1,2}, and minimum d_i. Write b_i=a_i+d_i, D=sum d_i, P=sum_v(d(v)-d_i). Vertex deficiency N-deg_H(v)=a_i+d(v); thus

    sum b_i=N+D, C=N^2-2e(H)=sum b_i^2-sum d_i b_i+P. (1)

Suppose several parts share their minimum label b. Every cross edge between their minimum vertices must be deleted, by R=0. None of these minima can be zero.

* If all d_i=2, all vertices have the same deficiency b and size a=b-2 per part. For k sharing parts, (k-1)a<=2. Merge them into one independent part, preserving H and the minimum label; its new deletion degree is 2-(k-1)a.
* If some d_i=1, precisely two parts share b, and the other minimum class is a singleton. If both minima are one, both minimum classes are singletons and both sizes equal a=b-1. The other a-1 vertices in each part have deletion degree two, deficiency b+1, so all cross edges between these two sets are deleted and a<=3. At a=1 merge the two singletons. At a=2,3 repartition into the independent pair of minimum vertices and the independent set of all 2(a-1) other vertices. Original cross mixed edges are present (the original minima used their sole deletion on each other); new cross nonedges are the original within-part mixed pairs. The new deletion degrees are a-1 and 2-(a-1)+1=4-a, both <=2, and the labels are b,b+1. No outside part can have minimum b+1: at a=3 there are four equal-deficiency vertices; at a=2 an outside minimum of degree 0 or 1 cannot delete both such vertices, and an outside minimum of degree 2 would have a full size-two part, requiring each original high-deficiency vertex to delete two additional edges after deleting its counterpart. Thus no new duplicate minimum is created.
* For minima one and two, the second part is a singleton (b-2<=1), so b=3 and sizes are 2,1. If all their cross edges are absent merge them. Otherwise the size-two part consists of a minimum-one vertex x and degree-two-deletion vertex y, with singleton z of deletion degree two, xz deleted and yz present. Their deficiencies are (3,4,3), and they contribute precisely 10 to C. Leave this exceptional pair. There is at most one, as a minimum-one vertex cannot delete two equal-deficiency cross edges.

All regroupings preserve H itself, deletion degree <=2, outside labels and do not increase p, the number of parts. Hence we can resolve every other collision, leaving either distinct minima, or the one exceptional pair and distinct remaining minima.

## 2. Canonical packed-label inequality

For N>=T_p let F_p(N) be the minimum squared sum of p distinct positive integers totaling N. Write N=T_p+pq+t, 0<=t<p. As in the Director's theorem, the unique sorted minimizer is c_i=q+i+1{i>p-t}, and

    F_p(N)=N^2/p+p(p^2-1)/12+(p+1)t(p-t)/p. (2)

For any fixed positional weights in [0,2], sum b_i^2 minus the weighted sum is minimized at c(N+D) over increasing distinct tuples totaling N+D; any noncanonical tuple costs at least two more. Indeed b_i-i is nondecreasing. When its spread is >=2, increase the last minimum and decrease the first maximum, preserving strict order. The moved labels differ by >=3, so squared sum drops >=4 while the linear weighted sum changes by <=2. Iterate.

Let W_D(b) pack weights two on the top floor(D/2) labels and one on the next if D odd, which maximizes the weighted sum for any assignment d_i in {0,1,2} summing to D. For D<=p let P_D=sum_{j=0}^{D-1}floor(j/2), M_D=D(q-p+D+1)+P_D. Exact increment accounting gives

    Delta_D=F_p(N+D)-F_p(N)-W_D(c(N+D))
           =M_D+2D(p-D-t)                          if t<=p-D,
           =M_D+2w(p+1-D)-min(D,2w), w=t+D-p>0     otherwise. (3)

At t=p-D the D increments affect the lowest D coordinates, adding D(2q+D+2), and the packed top weight in the resulting consecutive tuple is D(q+p+1)-P_D. For smaller t shift all D increment indices upward by p-D-t; the packed top weight is unchanged because all its coordinates have received the increment. For larger t replace the highest w of the low D increments by w highest indices at the next q, changing cost by 2w(p+1-D), and exactly min(D,2w) top weight units receive an extra one. Both corrections are nonnegative.

For D>=p+1 use (2). The weighted centered arithmetic component i-(p+1)/2 of the canonical labels is at most p^2/4 for weights in [0,2]; the weighted residue component delta_i-t'/p is at most 2t'(1-t'/p)<=p/2. Thus W_D<=D(N+D)/p+p^2/4+p/2. As the variance residue in (2) is in [0,p(p+1)/4],

    Delta_D>=DN/p-p^2/2-3p/4>0                      (4)

for D>=p+1 and N>=T_p. In particular (3),(4) show the relaxed inequality sum b_i^2-sum d_i b_i>=F_p(N) for any distinct tuple of sum N+D if q>=p-1, without any graph realizability or degree-balance premise.

## 3. Distinct minimum labels, N>L_p

For p>=6, N>L_p=T_p+p(p-5)-2 means either q>=p-5 or q=p-6,t=p-1. D=0 is immediate. If exactly one part has positive minimum d in {1,2}, its incidences all meet outside vertices counted in P, so P>=d(b_i-d), and C>=F_p(N+d)-d^2>F_p(N), since each squared increment is >=3.

For D>=p+1 use (4); for 4<=D<=p and q>=p-5, M_D>=D(D-4)+P_D>=0. For q=p-6,t=p-1, M_D>=0 if D>=5; the exact wrapped costs for D=2,3,4 are 2p-10,4p-16,6p-24, all nonnegative. Only D=2,3 at q>=p-5 remain.

D=2: the remaining distribution is (1,1) on labels u<v. At least v-1 deleted incidences in the larger part must meet the smaller or outside, whose combined incidences are at most u-1+P. Hence P>=v-u, and

    C>=sum b_i^2-2u>=sum b_i^2-2b_(p-1).

The canonical lower difference F_p(N+2)-F_p(N)-2c_(p-1)(N+2) equals 2q-2p+8+4(p-2-t) when t<=p-2 and 2q-2p+8+2(p-1) when t=p-1. Only q=p-5,t=p-2 can be negative, and there it equals -2. Noncanonical tuples cost >=2 more. In the canonical consecutive tuple the smaller selected label must be the second-largest (otherwise lose >=2); the selected top two differ by one. Then (1) gives C-F_p(N)=-3+P. Since P>=1 and this difference is even (both terms congruent to N mod 2), strict excess requires P=1.

This lone extra incidence cannot be in the last (larger selected) part because its demand already exceeds the other and no outside excess could balance it. If in any earlier part, it creates a vertex of deficiency b_i+1, the next consecutive label. Every vertex of the next part has that minimum deficiency, since the only extra lies in part i. The next part has minimum zero (so cannot delete any edges), or is selected with size >=3. Neither permits the extra vertex to be nonadjacent to all those equal-degree vertices with deletion degree <=2. Contradiction.

D=3: by (3), the only negative packed cost is at q=p-5,t=p-3, where Delta_3=-2 (minimum 3(q-p+4)+1, below-minimum residue penalty >=6, positive wrap corrections >=6). Noncanonical tuples cost >=2 more. In the consecutive canonical tuple only minimum two on the largest label v and minimum one on its predecessor u=v-1 attain the packed top weight. Any other assignment loses >=1, and C-F_p(N)>=-1 is even, hence nonnegative. For the optimal assignment the incidence imbalance forces P>=|2(v-2)-(u-1)|=v-2>=2. Thus no strict excess.

For p<=5,N>=26 we have q>=p-3. Equations (3),(4) exclude D>=2 directly, D=1 is the single-positive-part case, D=0 immediate. (For p=1 the graph has no edges.)

## 4. Exceptional pair

If the one unrepartitioned pair survives, it has size three and cost 10. The remaining s=p-2 parts have distinct minima and total actual size N'=N-3. Their cost is >=F_s(N') by the relaxed scalar conclusion whenever N'>=T_s+s(s-1). For p>=6,N>L_p,

    N-3-T_(p-2)-(p-2)(p-3)>=2p-11>0.

For 3<=p<=5,N>=26 it holds directly; p<=2 cannot have the pair at such N. Hence C>=10+F_(p-2)(N-3), whose difference from F_p(N) by (2) is at least

    J_p(N)=10+(N-3)^2/(p-2)-N^2/p-(p-1)^2/2-p(p+1)/4.

J_p increases for N>3p/2. For p>=6 let N_0=L_p+1=(3p^2-9p)/2-1. Then

    4p(p-2)J_p(N_0)
     =15p^4-135p^3+278p^2+56p+8
     =15x^4+225x^3+1088x^2+1772x+632>0, x=p-6.

At p=3,4,5 direct substitution N=26 gives positive J_p(26). Thus this exceptional pair is also excluded.

## 5. Fewer parts and sharpness

For r>=6,N>L_r, the regrouped p<=r meets the hypotheses above, since L_p increases for p>=6. If p=r, C>=F_r(N). Otherwise put k=r-p and mu=N/r. Formula (2) gives

    F_p(N)-F_r(N)>=k(mu^2-r^2/2)>0.

The mean-square increase is >=k mu^2; cubic variance decrease <=k r(r-1)/4 and residue loss <=r(r+1)/4<=k r(r+1)/4. Also N>=13r^2/18 for r>=6 and (13/18)^2>1/2. This proves the claimed upper bound.

The Director's matching witness at L_r selects labels r-2,r-1 and has one extra deleted incidence in the largest part; its exact edge count f(L_r,r+1)+1 and mp<=r follow from the linked proof. It belongs to the enlarged class. This proves the exact restricted largest exception. The unrestricted E_r remains open.

## Reproduction

[Lean scalar core](../sims/DegreeTwo137.lean), Lean 4.36.0-rc2 with warningAsError: fourteen named declarations, standard axioms only, PASS. [Exact diagnostic](../sims/degree_two137.py): 516,479 residue/scalar rows through p=60, exceptional pair and fewer-part comparisons through 500 PASS. These certify scalar calculations, not an end-to-end formal graph theorem; the regrouping and analytic proof are above. Independent review requested. No new original count.
