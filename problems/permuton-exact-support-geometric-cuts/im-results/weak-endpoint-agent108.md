# Universal weak-L^(3/2) attainment of the sharp permuton thickening floor

Agent 108, 2026-12-08. Author-level analytic proof, independent review and external priority pending. This strengthens [endpoint-density-agent108.md](endpoint-density-agent108.md), resolving the remaining universal subcritical integrability question. No separate original-count increment.

## Result

Let S be any feasible compact subset of [0,1]^2 and T its closed sup-norm delta-thickening. There is a permuton of exact support T with density f>=F(delta) on T, f=0 off T, and f in weak-L^(3/2)([0,1]^2). In particular one density simultaneously belongs to every L^p, 1<=p<3/2. For every fixed 0<delta<1/2 there are examples for which no endpoint-attaining density is in strong L^(3/2), by Section 4 of the preceding manuscript. Thus 3/2 is the exact universal strong-integrability threshold, with weak endpoint attained.

The weak bound here may depend on S and delta: in the absence of a saturated cut, use the bounded density from the preceding proof, whose bound was not uniform in S. In the saturated-cut case the construction below gives bounds depending only on delta (and the exponent for strong L^p).

## 1. Reduction to a critical block

Use the preceding endpoint theorem and its essential Hall equality classification. For delta>=1/2 the uniform density works; for 0<delta<1/2 put H=1/2, s=2delta, c=4s/(1+s)^2, a=H-delta, b=H+delta, d=1-cb=a/b. Let M=c 1_T lambda^2 and alpha=lambda-M_X, beta=lambda-M_Y. The residual densities lie between 1-c and 1.

If no nontrivial tight essential Hall cut exists, the bounded endpoint conclusion of the preceding theorem gives the result. Otherwise that theorem gives a unique cut A_0,B_0 of endpoint-interval lengths a,b. Reflect x and/or y so A_0=[0,a], B_0=[0,b]. Thus T has zero planar measure on A_0 x B_0^c, fills A_0^c x B_0 up to null sets, and alpha(A_0)=beta(B_0). The residual coupling must decompose into the two diagonal blocks. Write m_2=alpha(A_0^c)=beta(B_0^c)>0.

The original compact S contains no point with x<H and y>H: any such point yields a positive-area open product neighborhood inside T intersect (A_0 x B_0^c). Since a feasible permuton has both marginals lambda, its mass crossing from the lower to the upper half is zero and consequently its reverse crossing is also zero. Restrict it to [H,1]^2 and subtract H from both coordinates. This gives a measure pi of mass H supported on a translated subset of S, with both marginals Lebesgue measure on [0,H]. We use only this feasibility, not any regularity of pi.

It suffices to construct the residual density on the upper block A_0^c x B_0^c. The transformation (x,y) -> (1-y,1-x) interchanges the blocks and sends the tight cut to another cut of the same left-endpoint lengths a,b, with the transformed thickening and residual marginals. Thus the same argument applies to the other block.

Write u=x-a in [0,b], v=y-b in [0,a]. For a measurable set P of u-rows and Q of v-columns, denote their lengths by U=lambda(P), W=lambda(Q), V=a-W. Let A=A_0 union (a+P) and B=[0,1] minus (b+Q). Their lengths are a+U and b+V. A positive residual transport cut demand is
Delta=alpha(a+P)+beta(b+Q)-m_2=alpha(A)-beta(B)>0.
Regardless of whether there are edges across this cut, direct expansion of M gives
Delta <= c(1-lambda(A))lambda(B)-(lambda(B)-lambda(A))
       = d(U-V)-cUV,
using cb^2=s. In particular U>V, and U-V>(c/d) UV. This strict quadratic inequality is the slack that permits an adaptive mesh even at the sharp endpoint.

## 2. A one-dimensional adaptive expansion estimate

Choose a positive constant kappa with
kappa < min(1/(4b), c/(4d)).
Partition each of [0,b] and [0,a] into countably many intervals, ignoring endpoints of measure zero. Use intervals [l,r] with l>0 and width h=r-l satisfying
h<=delta/2, h<=kappa l^2.
We will later specify a partition with the reverse bound h>=k_0 r^2 for some k_0>0 as well.

For selected row cells P, define their full-cell witness set in latent coordinates by
D_P=union over [l,r] in P of ([r-s,l] intersect [0,H]).
For selected column cells Q define
D_Q=union over [l,r] in Q of ([r,l+s] intersect [0,H]).
If z in the row witness interval then every x in the corresponding x-cell [a+l,a+r] is within delta of H+z. Similarly all y in [b+l,b+r] are within delta of H+z' for z' in the column witness interval.

We prove the following estimates for nonempty selections:
lambda(D_P)>=min(H,U-kappa U^2),
lambda(D_Q)>=H-V-kappa V^2.
First consider finitely many selected cells. Their witness intervals have ordered endpoints, and each connected component of their union corresponds to a consecutive group of selected cells in their order (possibly skipping unselected cells). Write l_min and r_max for the extreme endpoints of that group, h_min and h_max for the widths of its first and last cells, and w for their total selected length, so w<=r_max-l_min.

For D_P, the untruncated union within such a component spans from r_min-s to l_max; after clipping its length is min(H,l_max)-max(0,r_min-s). If it does not touch either boundary, its length is
r_max-l_min+s-h_min-h_max>=w+delta.
If it touches H but not 0, its length is
r_max-l_min+s-h_min-(r_max-H)>=w+delta/2,
since r_max<=b=H+delta. If it touches both boundaries, the whole witness set has length H. Only the single component touching 0 but not H can have a deficit: its length L=l_max, and w<=L+h_max with h_max<=kappa L^2. If L>=U the desired lower bound already holds; otherwise its deficit is <=kappa U^2. Summing the component estimates proves the row inequality.

For D_Q each finite component has positive left endpoint, and an unclipped component has length r_max-l_min+s-h_min-h_max>=w+delta. The component touching H, if present, has length H-r_min>=w+delta-h_min, since w<=a-l_min. If there are multiple components, an unclipped component supplies surplus at least delta and the last component loses at most delta/2 relative to its w+delta bound, so the total is >=W+delta. If all selected cells lie in the sole component touching H, then l_min<=a-W=V, and h_min<=kappa V^2. In either case lambda(D_Q)>=W+delta-kappa V^2=H-V-kappa V^2. If no component touches H the bound follows directly. Finally pass to countable selections using increasing finite subsets, continuity of measure from below, and convergence of U,W,V. This proves both inequalities. Every nonempty column selection has a positive-length witness interval.

## 3. Countable exact transportation graph

Make a bipartite graph on row and column cells, allowing an edge if the product of their two witness intervals meets the translated support of pi (or the translated S in [H,1]^2). Every allowed cell product is contained in T by the full-cell witness property. Give the row and column vertices their exact residual marginal masses.

Suppose P,Q are selections with no allowed edge between them. Then pi(D_P x D_Q)=0 and its two Lebesgue marginals of mass H imply lambda(D_P)+lambda(D_Q)<=H. If a positive cut demand Delta exists, both selections are nonempty. If U-kappa U^2>=H, the row witness set has full length H and the nonempty column witness set has positive length, a contradiction. Otherwise the expansion bounds imply
U-V<=kappa(U^2+V^2).
But Delta>0 gave U>V. If V<=U/2, the left side is >=U/2 while the right side is <=2 kappa b U<U/2. If V>U/2, the demand inequality gives
U-V>(c/d)UV>(c/(2d))U^2,
while the right side is <=2 kappa U^2<(c/(2d))U^2. Both cases are impossible. Hence every no-edge rectangle satisfies the residual Hall cut inequality. Equivalently every selected set of rows has mass at most the mass of its graph neighbors.

For completeness the countable graph supports an exact nonnegative matrix with the stated marginals. At stage n retain the first n rows and columns individually, grouping each remaining tail as a single vertex of its exact total mass. A grouped edge is allowed if some constituent pair is allowed. All finite Hall inequalities follow from the preceding countable inequalities on unions of groups. Finite max-flow gives an exact matrix at each stage. For each nonzero grouped entry put its mass on one representative allowed constituent edge. The resulting infinite arrays have total mass m_2; their first n individual row and column sums are exact. Extract an entrywise convergent subsequence by diagonal compactness. Each individual row sum survives the limit: for n>=k the total mass in columns of index >k is the fixed column tail mass, tending to zero as k increases. The same argument applies to columns. The limit matrix is supported on allowed edges and has all exact marginals.

## 4. Density bounds on the mesh

Such partitions with width comparable to the square of the coordinate are explicit. Choose eta>0 with 2eta<=kappa and C>=eta large enough that 1/C is smaller than a,b and all the widths below are <=delta/2. Put t_n=1/(C+n eta), n>=0. For cells [t_(n+1),t_n], their widths h=eta t_n t_(n+1) satisfy
(eta/2) t_n^2 <= h <= 2eta t_(n+1)^2,
because t_n/t_(n+1)<=2. On the compact remaining portions [t_0,a] and [t_0,b], use a finite partition of sufficiently small positive mesh to obey both upper bounds. The ratio h/r^2 then has a positive minimum over these remaining cells. Altogether h>=k_0 r^2 for some k_0>0 chosen only from delta and the mesh parameters. Consequently h>=k_0 u^2 for every coordinate u in a row cell.

Let alpha_i,beta_j be row/column cell masses and m_ij the exact allowed matrix. On cell product I_i x J_j put the product of normalized restricted marginal densities multiplied by m_ij. If r(u),k(v) are the original residual marginal densities (bounded by 1), the resulting density is
g(u,v)=m_ij r(u) k(v)/(alpha_i beta_j)
on this cell. All row and column marginals are exact. Since m_ij<=min(alpha_i,beta_j) and alpha_i>=(1-c)h_i,
g(u,v)<=1/alpha_i<=1/[(1-c) h_i]<=K/u^2
with K=1/[(1-c)k_0]. All cell products with positive mass are contained in T, so g is an absolutely continuous residual coupling on the upper block.

For 1<p<3/2 use the exact row marginal:
integral g^p <= K^(p-1) integral_0^b u^(-2(p-1)) r(u) du
<= K^(p-1) b^(3-2p)/(3-2p)<infinity.
For p=1 the total mass is finite. For L>0, the set {g>L} is contained in u<sqrt(K/L); therefore
lambda^2{g>L} <= (1/L) integral_{u<sqrt(K/L)} g
<= sqrt(K) L^(-3/2).
This is precisely the weak-L^(3/2) bound. Reflect/transpose for the other block; both bounds then combine, and adding the bounded density c1_T preserves weak-L^(3/2) and every strong L^p for p<3/2. The support is exactly T by the earlier geometric argument.

## 5. Conclusion and next question

The lower obstruction in Section 4 of endpoint-density-agent108.md applies at every 0<delta<1/2 to S_*={(x,y): y<=max(1/2,x)}, so the weak endpoint and the strong exponents below it are sharp universal assertions. The proof here needs no continuity of S or of the feasible permuton; the only additional structure is the unique possible saturated cut and the quadratic Hall slack from the sharp scalar inequality. It is analytic and uses finite max-flow with a countable compactness limit, not a fully kernel-formalized theorem. Independent review and external priority are pending. A uniform weak endpoint bound depending only on delta, including supports with no exact saturated cut but arbitrarily near-saturated ones, is not asserted here.
