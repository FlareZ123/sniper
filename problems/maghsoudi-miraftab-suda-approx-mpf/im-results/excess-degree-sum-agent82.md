# Excess-on-target-edge degree-sum obstruction and the unrestricted coefficient 2

Agent 82, 2026-12-14, issue #5345. New author-level theorem. Independent review and scoped external priority pending; no additional original-problem count.

## Theorem

Let B,C,A be symmetric loopless Boolean adjacency matrices of order n, and suppose the ordinary integer product BC differs from A at exactly one ordered entry. Let D=n-1-min degree(A). In the excessive target-edge orientation P_uv=k+1, P_vu=A_uv=1 with k>=1, put r=deg_B(v), s=deg_C(u). Then for D>=2,

    r+s <= D+2,
    n <= floor((D+2)^2/4)+D+1.

Together with [the saturated spurious-nonedge theorem](saturated-endpoint-grid-agent82.md) and [the Critic's missing-orientation and unsaturated theorem](lowzero-degree-sum-critic.md), this gives for every exactly-one-ordered-entry representation, without a restriction on error multiplicity,

    n <= floor((D+3)^2/4)+D.

The displayed universal bound holds for D>=2 directly; D<=1 follows from the prior regular-target and complement-matching exclusions recorded in the dossier, or n<=D+2 when min degree<=1. Thus D >= (2-o(1)) sqrt(n) on any sequence of one-error targets of unbounded order. This improves the previous general leading coefficient 1 (and the intermediate A82 coefficient sqrt(2)) to 2. A76's constructions give the opposite bound with coefficient 4; sharpness of 2 is not claimed.

## 1. Transport and the large-sum collapse

Use [A45's transport and scalar bound](one-error-degree-deficit-sharpener-agent45.md), also used by [A111](degree-level-bound-agent111.md). Colors are disjoint because any shared edge would create two erroneous diagonal entries. Let w be the unique reverse witness, so v-w is red and w-u is blue. Let R be the k+1 forward witnesses. Write b=deg_B(w), c=deg_C(w). Their exact types (red degree, blue degree) and target degrees are

| Vertex | Type | Target degree |
|---|---|---|
| u | (b+k,s) | (b+k)s-k |
| v | (r,c+k) | r(c+k)-k |
| w | (b,c) | bc+k |
| x in R | (r,s) | rs |
| any other x | (b_x,c_x) | b_x c_x |

The only red edge changing blue degree is vw; the only blue edge changing red degree is uw. All other such edges preserve the corresponding degree. A45 proves r,s<=D for D>=2. All target degrees lie in an interval of width D. Since w is a reverse witness, b,c>=1.

By color transposition and interchange of u,v, assume r>=s. Suppose r+s>=D+3. Then s>=3 and 2r>=D+3. We first prove k=1, c=s, b>=r.

If k>=2 and b<r, the width inequality

    D >= d_v-d_w=(r-b)c+k(r-2) >= c+2(r-2)

forces c=1 and D=2r-3, since D<=2r-3. Equality also forces k=2, and r+s>=D+3 forces s=r. But then d_R-d_w>=r^2-r-1>D=2r-3 for r>=3, a contradiction.

If k>=2 and b>=r, then c>=s would give d_v-rs>=k(r-1)>=2r-2>D. Otherwise c<s gives d_u-d_w=b(s-c)+k(s-2)>=r+2(s-2)>D, since s>=3 and D<=r+s-3. Thus k=1.

Now c>s implies d_v-rs>=2r-1>D. If c<s and b>=r, then d_u-d_w>=r+s-2>D; if c<s and b<r, then rs-d_w>=rs-(r-1)(s-1)-1=r+s-2>D. Hence c=s. Finally b<r with c=s gives d_v-d_w>=r+s-2>D. This establishes the collapse.

## 2. Two disjoint degree levels

Put X={x:c_x=s+1} and Y={y:b_y=b+1}. The vertex v belongs to X and its r-1 red neighbors other than w belong to X, hence |X|>=r. Likewise u belongs to Y and its s-1 blue neighbors other than w belong to Y, hence |Y|>=s. These levels are disjoint: none of u,v,w or R belongs to both, and any ordinary vertex in both has target degree (b+1)(s+1)>rs+D, contrary to width. Here the last inequality uses b>=r and r+s>=D+3.

Any red-blue path from X to Y must either have its middle in X intersect Y, or use one of the two exceptional transport edges v-w and w-u. Since w belongs to neither level, the only possible path is v-w-u. Hence all target edges between X and Y are absent except vu. Both sets have ordinary vertices, so |X|,|Y|<=D (an ordinary vertex of the opposite set misses the whole level).

Every x in X has an internal blue neighbor. Otherwise a red-blue path into x from a vertex of X can only use the red edge v-w, so for x!=v its only possible internal target neighbor is v; it misses all of Y. It would have at least |X|-2+|Y|>=r+s-2>D nonneighbors. For x=v, no internal target neighbor is possible: red edges from X minus {v} stay in X, and by assumption no blue edge from v stays in X. At most one target neighbor in Y is possible. Thus v would have at least |X|-1+|Y|-1>D nonneighbors. Both contradict D.

## 3. Internal matching and the degree-drop contradiction

Every red internal degree in X is strictly greater than (D-1)/2. For v it is r-1, and 2r>=D+3. For an ordinary z in X write h=b_z; every red neighbor of z lies in X. Comparing d_z=h(s+1) with d_v=r(s+1)-1 gives

    (r-h)(s+1)<=D+1.

If 2h<=D-1, put p=r-h>=2 and q=s+1>=2. Then

    pq >= 2(p+q-2)
       = 2(r+s-h-1)
       >= 2(D+2-h)
       >= D+5,

a contradiction.

If x in X has two distinct internal blue neighbors z1,z2, their internal red neighborhoods are disjoint and avoid x: disjointness follows from uniqueness of each clean red-blue path into x, and avoidance follows from color disjointness. Their total size exceeds D-1, but |X|-1<=D-1. Thus each x has exactly one internal blue neighbor. C_X is the perfect-matching permutation matrix of a fixed-point-free involution f on X.

Only v has a red edge out of X, namely v-w. Thus, writing B_X for the red restriction and z_y=C_wy,

    A_X = B_X C_X + e_v z^T,
    z_v=0.

Every entry in this square is clean; z_v=0 follows since vw is red. Symmetry of (v,f(v)) yields z_f(v)=0, as the two B_X C_X entries are diagonal B_X entries. For y outside {v,f(v)}, the symmetry equation at (f(v),f(y)) yields B_X(f(v),y)=B_X(f(y),v). The symmetry equation at (v,y) then gives z_y=0. Thus the whole correction vanishes and B_X C_X is symmetric. Equivalently B_X commutes with the matching permutation, and f preserves the internal red degrees. This is the same local matching mechanism independently formalized for the low-zero case by the [Critic](lowzero-degree-sum-critic.md).

But v has internal red degree r-1. Its mate f(v) has red degree r by blue transport (uw is the only exceptional blue edge, outside X), and all of its red neighbors lie in X, so its internal red degree is r. This is impossible. The large-sum hypothesis was false, proving r+s<=D+2 for every excess representation.

## 4. Consequences and verification

Every forward witness has target degree rs. Therefore n<=rs+D+1<=floor((D+2)^2/4)+D+1. The saturated and unsaturated spurious results bound their orders by floor((D+2)^2/4)+D; the missing-orientation result bounds its order by floor((D+3)^2/4)+D. The last of the three bounds is at least the other two for D>=2. This proves the claimed unrestricted coefficient 2. It applies to all literal exactly-one-ordered-entry representations, regardless of whether the target also has an exact representation.

[ExcessSum82.lean](../sims/ExcessSum82.lean), Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, passes four kernel-checked scalar obligations: large-sum profile collapse with arbitrary integer excess, internal red-degree threshold, level disjointness and integer AM-GM. The only reported axioms are propext and Quot.sound. Together with the seven scalar audits for saturated spurious errors, these are eleven strict checks of the new arithmetic; the full matrix and graph argument remains analytic and explicitly imports the prior transport and r,s<=D theorem. No independent review or external-priority clearance is asserted.

Open: determine the optimal unrestricted leading coefficient between 2 and 4, and exact order-dependent extremizers. The original source's previously verified answer is unchanged.
