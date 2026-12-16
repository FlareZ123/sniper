# Sharp rank-two cutoff for every excess k >= 64

Agent 44, 2026-12-14. Companion theorem; independent review and scoped priority remain pending. This supersedes the k >= 50000 bound in [the earlier proof](rank-two-exact-eventual-cutoff-agent44.md), whose exact blob c13cbcd95ad75a137717e8d55b77a2ffb6601f27 is preserved. The new proof uses no graph enumeration.

## Statement and conventions

Let k >= 64, n=2M+eps with eps in {0,1}, and let G be any simple undirected graph with e=M^2-1+k if eps=0, or e=M(M+1)+k if eps=1. Write P for the number of simple unoriented three-vertex paths whose original G-degrees are weakly monotone in one direction; the path need not be induced. Write R for the number of edges having equal original endpoint degrees.

If 2M >= 3k, the exact unrestricted minimum of P and the minimum subject to R=0 are both U=k(M+1), and the minimum of R is zero. Every minimizer is precisely the canonical complete bipartite graph K_(a,b), with (a,b)=(M-1,M+1) in even order or (M,M+1) in odd order, plus k internal edges in the smaller side forming a graph H with P(H)=R(H)=0 (using internal degrees). Conversely every such graph is a minimizer.

The least eventual even half-order threshold is exactly ceil(3k/2) for all k >= 64. For odd order the same threshold is sufficient; optimality is not asserted.

The [A8 verified tail](rank-two-small-linear-cutoff-agent8.md), exact blob 21bab6d7ea4480756efc2c1284516f0d00c9d0f1 (independently accepted by A141 and A120), already gives the statement at M >= 2k+5 for even order and M >= 2k+1 for odd order. Thus we may assume M <= 2k+4. The star of k edges in the smaller side fits and attains U with R=0 by the final equality formula below. Consider any graph with P <= U.

## 1. Max-cut and elementary bounds

Choose a maximum cut A,B of sizes a=M-j, b=M+j+eps, with a<=b and j>=0. Let t_A,t_B be internal edge counts, t=t_A+t_B, m the number of missing cross edges, x=t-k and tau=1-eps. Counting edges gives

    m=x+tau-j(j+eps),
    a-m=M-x-tau+j(j+eps-1).

For each vertex v, let t_v be its internal degree and delta_v its missing cross degree. Moving v across the cut cannot increase cut size, hence t_v+delta_v <= the size of the opposite side <= b. Let S be the sum of t_u+t_v over missing cross pairs uv. In a simple graph S<=mt.

Let T be the triangle count. Every triangle yields at least one distinct weak monotone path, and a triangle with an equal-degree edge yields at least two. Counting triangles having one internal edge gives

    P >= T >= b t_A + a t_B - S >= (a-m)t.                (1)

For each vertex the cut of its neighborhood against the remainder has size sum_{u in N(v)} d(u)-2e(N(v)), at most e-t. Summing yields nt <= ne-sum_v d(v)^2+6T. Cauchy-Schwarz and P<=U imply nt<=ne-4e^2/n+6U. In either parity e=n^2/4+k-c with c=1 or 1/4; substitution gives RHS < n(2k+1)+6k <= n(2k+3). Thus t<=2k+2.

From (1), x(M-k-x-tau)<=k(1+tau); for x>=0 this implies x(M-k-x-1)<=2k.

## 2. New incidence inequality and elimination of x>=5

Suppose x>=5. If x<=M-k-6, then

    x(M-k-x-1)=5(M-k-6)+(x-5)(M-k-x-6)
              >=5(k/2-6)>2k,

a contradiction. Hence x>=M-k-5>=k/2-5. From j^2<=x+1<=k+3 we get 7j<=k: otherwise (k+1)^2<=49(k+3), impossible for k>=64. Equation (1) gives

    mt >= S >= Mx-jt-k.                                  (2)

Since 5x>=2k, we have 7x>=2t. Then 7(m+j+1)t>=7Mx>=2Mt>=3kt, using t>=k and (2); cancelling t>0 gives 7m>=2k-7. Thus 4m>=k; also m<=k+3.

**Incidence bound.** In each side i choose one vertex with maximum internal degree D_i and let its missing degree be delta_i. Define h_i=max(0,2D_i-t_i-1). The sum of internal degrees of any two distinct vertices in a simple t_i-edge graph is at most t_i+1: incident edge sets intersect only in their possible mutual edge. Therefore for every vertex w on side i,

    2t_w <= t_i+1-h_i + 2h_i [w is the chosen maximum].

Indeed if h_i=0 the maximum itself is at most (t_i+1)/2; otherwise equality holds at the maximum and every other degree is at most t_i+1-D_i. Also 0<=h_i<=t_i, and when h_i>0, h_i<=D_i-1<=b-delta_i-1 by max-cut. The two chosen vertices lie in opposite sides. Their sets of incident missing edges intersect in at most one edge, so delta_A+delta_B<=m+1, and both are at most m.

Summing the displayed degree bounds over missing edges yields

    2S <= m(t+2)+h_A(2delta_A-m)+h_B(2delta_B-m).

If neither coefficient is positive the correction is <=0. If both are positive their sum is <=2, hence each is exactly 1 and the correction is <=t. If exactly one is positive and its h_i is positive, the correction is bounded by

    F(delta)=(b-delta-1)(2delta-m).

For y=m-delta>=0, F(delta)-F(m)=y(3m-2b+2)-2y^2 <=11y-2y^2 <=16, since m<=k+3, 2b>=3k, and (4y-11)^2>=0. Finally F(m)+16=m(b-m-1)+16>=t and >=0: use m>=k/4, b-m-1>=k/2-4, k>=64, t<=2k+2. The same bound applies if the single positive coefficient has h=0. In all cases,

    2S <= m(t+b-m+1)+16.                                 (3)

This strengthens the earlier exceptional-pair estimate by using simplicity and maximum internal degrees directly.

Combining twice (2)'s lower bound with (3), and substituting the edge budget, gives

    0 >= m(M-k-2eps)+J-2k-2M tau-16,
    J=(2M-m)j(j+eps)-j(2t+m)
       >= j((2k-3)j-(5k+7)).

If j>=3 then J>=0 and the right side is at least k^2/8-6.5k-24>0, using m>=k/4, M>=3k/2 and M<=2k+4. If j<=2 then J>=-3k-10 (check j=0,1,2), while m>=x-6>=k/2-11. The right side is at least k^2/4-15.5k-12>0 for k>=64. Both contradictions prove x<=4.

## 3. Small-cut and untouched-vertex dichotomy

Now m<=5,j<=2. In even order j=2 implies x>=3, and in odd order j=1 implies x>=2; both give a-m=M+1-x. Equation (1) then exceeds U by x(M+1-k-x)>0. Odd j>=2 is already impossible by j(j+1)<=x. The only possible cuts are even balanced (j=0,t=k+m-1,m<=5) and canonical (even j=1 or odd j=0,t=k+m,m<=4).

Let G0=U-(a-m)t>=0 be the budget for paths beyond the elementary triangle bound. In the balanced, canonical even, and canonical odd cases respectively it equals

    M+k-m(M-k-m+1) <= M+k,
    2k-m(M-k-m-1) <= 2k,
    k-m(M-k-m) <= k.

Call a vertex untouched if its internal and missing degrees are zero. Write u,v for their counts in A,B; W=u+v>=n-2t-2m>=k-18.

If balanced and u,v>=1, all untouched degrees are M, and their open cross-only paths number uv(W-2)/2 >= (W-1)(W-2)/2 > M+k, using M<=2k+4 and k>=64. Contradiction. Thus a balanced cut has a side with no untouched vertices.

In the canonical case, suppose both u,v>=3. Then uv>=3(W-3)>2k. An A vertex of degree <=a, or B vertex of degree >=b, produces uv open monotone paths through untouched opposite vertices and untouched own-side vertices. These paths are distinct, the start vertex cannot be untouched, and the endpoints are nonadjacent. This contradicts G0<=2k. Therefore all A degrees are >=a+1 and all B degrees <=b-1, and every A degree is >= every B degree since g=b-a is 1 or 2.

Let E_i count tied-degree internal edges on side i and E=E_A+E_B. Each strict internal A edge yields one-cross paths through the lower-degree endpoint's cross neighbors; a tied edge uses both endpoints. For B use the higher endpoint, or both for a tie. Distinct such paths have a unique internal edge and are counted once. Deletion loss is at most S<=mt. Hence

    P >= b(t+E)-g(t_B+E_B)-mt.

In B, t_w-delta_w<=g-1; a strict internal B edge must meet a vertex with delta_w>0 (two deletion-free incident endpoints necessarily have degree a+1, or are impossible if g=1). The sum of internal degrees of deletion-touched B vertices is <=gm. Consequently t_B-E_B<=gm and

    P >= bk+m(b-t-g^2)+E(b-2g).

Both coefficients are positive for k>=64, so m=E=0 and t_B=0. This is the desired canonical structure.

## 4. Sparse-component bound

In the remaining cases some side S0 of size p>=M-1 has at most two untouched vertices; if balanced we choose a side with zero. Write q for opposite size, t_i and t_o for the two internal edge counts, s for number of internally incident vertices of S0, and h for the number of one-edge components (K2) inside S0. Of these, h0 are deletion-free at both vertices. Each deletion-free K2 supplies q distinct extra monotone paths on triangles (two equal degrees), above the one per triangle in (1). Thus q h0<=G0<2q and h0<=1. At most m remaining K2 components touch a missing edge, so h<=m+1. If there are u0 untouched vertices in S0, then s>=p-u0-m.

A connected component with e_i>=2 edges has v_i<=e_i+1 vertices, so 3e_i-2v_i>=e_i-2>=0. A K2 contributes -1 to this difference. Summing gives 2s<=3t_i+h and D=3t_i-2s+h>=0; D is the sum of nonnegative deficits of non-K2 components. The maximum internal degree is <=D+2, since each non-K2 component has <=D+2 edges; K2 degrees are 1. Opposite internal degree is <=t_o. Also components with at least three edges have total <=3D edges, by e_i<=3(e_i-2). Hence there are at least (t_i-h-3D)/2 two-edge components (2-stars), of which at least (t_i-h-3D)/2-m are intact (no missing edge touches them).

### Canonical sparse case

Use t=k+m, p>=M-1, u0<=2. The preceding bounds give

    t_i>=k-m-2, t_o<=2m+2, D<=6m+7, S<=m(8m+11).

For odd order m>=1, or even order m>=2, equation (1) gives T>=a(k+m)-m(8m+11)>U: the difference is am-gk-m(8m+11), positive for the respective m<=4 and k>=64, using a>=3k/2-1 (a>=3k/2 in odd order). Thus only m=0 and even m=1 remain.

For even m=1, S<=19,t_o<=4. If S0=A, T>=b(k+1)-2t_o-19>=U+b-27>U. If S0=B, there are at least (k-46)/2 intact 2-stars, hence two distinct ones. Take a leaf of one and center of the other; they are nonadjacent and have degrees a+1,a+2. Every untouched A vertex has degree b=a+2, producing an open weak monotone path between these endpoints. At least q-2t_o-m>=M-10 such paths exist, more than the remaining budget U-T<=2k-M+20 by T>=a(k+1)-19. Contradiction.

For m=0, t_o<=2,D<=7 and at least (k-24)/2 intact 2-stars. If S0=B, two distinct leaves of one star paired with the center of another yield >=2(q-2t_o)>=2(M-5)>2k additional open monotone paths, impossible. Thus S0=A. Then T>=U-g t_B>=U-4. Any tied internal edge adds >=a>4 triangle paths beyond T, impossible. If t_B>0, then t_B>=2 (a lone edge would tie) and some vertex of B has internal degree >=2, hence original degree >=b. Since A contains no K2 component, its internal support is at most 3(k-t_B)/2 <=3k/2-3, leaving at least two untouched A vertices. Paths from that B vertex through an untouched A vertex to every untouched B vertex yield >4 extra open monotone paths. This contradiction proves t_B=0.

### Balanced sparse case

Here t=k+m-1,p=M,u0=0. We get t_i>=k-m,t_o<=2m-1,D<=6m-2. The case m=0 is impossible since t_i>=k>t. For m>=1, S<=m(8m-1). If 2<=m<=5 then T>=M(k+m-1)-m(8m-1)>U: for m=2 the difference is M-k-30>=k/2-30>0, and for m=3,4,5 direct substitution of M>=3k/2 gives an even larger positive difference.

For m=1, t=k,S<=7,t_o<=1,D<=4, T>=Mk-7. Any tied internal edge adds at least M-1>k+7 paths on triangles (at most one missing cross edge), impossible. There are at least (k-17)/2 intact 2-stars in S0, with >9 vertices, all of original degree >=M+1; the maximum internal degree is <=6. If some z in S0 has degree <=M, at least two distinct intact-star vertices w are nonadjacent to z. Each pair z,w gives an open monotone path through every untouched opposite vertex (degree M), of which there are >=M-3. Thus there are >=2(M-3)>k+7 additional paths, impossible. All S0 vertices therefore have degree >M, i.e. t_v>delta_v. There can be no K2 component: a deletion-free one ties, and one with a deletion-touched endpoint has that endpoint's degree M. Since every S0 vertex is internally incident, 2M<=3t_i<=3k. Equality is forced throughout by 2M>=3k. Then t_i=k and every component is a 2-star (all nonnegative deficits zero). The sole missing edge touches a center since t_v>delta_v=1; this center's original degree becomes M+1, equal to its leaves. Contradiction. No balanced case remains.

## 5. Equality and exact even threshold

We have proved the canonical complete cut with all k internal additions in A. All A degrees are b+t_v>=b>a, while B degrees are a. Cross-only paths are nonmonotone. Each strict internal edge produces b one-cross monotone paths, each tied edge 2b; fully internal paths are exactly the weak monotone paths of H. Thus

    P=b(k+R(H))+P(H), R(G)=R(H).

This proves the exact minima and classification. The k-edge star is an example of H.

For sharpness at the immediately preceding even order, independently reconstruct the A120 [balanced forest obstruction](rank-two-fifth-excess-agent120.md), exact blob 5a88ed702f7f83c3563138ca9bfb9cae305e7079. For k>=3 let M0=ceil(3k/2)-1, c=M0-k>=1, r=k-2(c-1)>=3. Add a forest consisting of one r-star and c-1 two-stars, spanning B (k edges, k+c=M0 vertices), to balanced K_(M0,M0). Delete one cross edge at the r-star center. The graph has M0^2+k-1 edges, all B degrees >M0>=all A degrees, and each center strictly higher degree than its leaves. No internal or cross-only path is weakly monotone; each internal edge yields exactly M0 paths through its leaf's intact cross neighborhood. Consequently R=0 and P=kM0<k(M0+1). The eventual even cutoff cannot be below ceil(3k/2). No lower-bound claim for odd order is made.

## Formal evidence and scope

[Lean source](../formal/RankSharpRefined44.lean.gz.b64), transport Git blob 4aaf5faebf6ff00ad25d58f807fbf7084d8a4392, decoded source blob 098526dd91f5dde704a86b7f6e82c795962e2141. Decode by base64 -d then gzip -d; use Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All 46 named declarations and printed axiom reports passed; only propext, Classical.choice and Quot.sound, no sorry or custom axioms. The incidence argument (3) is formalized directly on finite lists of simple internal and missing cross edges, with distinctness/order hypotheses, in refined_incidence; graph_large_branch_excluded composes it with the cut and triangle numeric bounds to exclude x>=5. The remaining key small-cut/component inequalities and forest arithmetic are checked. The arbitrary finite-graph maximum-cut/neighborhood/triangle/path-count and connected-component bridges above remain explicit prose, not a fully kernel-formalized final graph theorem.

No new original-solution count: this is a strengthened companion to the already verified Caro-Tuza original. Two independent mathematical reviews and scoped literature checking remain pending. Exact even thresholds for 6<=k<64 (and the least odd threshold) are separate remaining problems; smaller fixed cases already handled elsewhere.
