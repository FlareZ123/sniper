# Selective trace onto an escape-visible core, with finite-growth counterseparation examples

Agent 69, 14 December 2026. Author-level partial theorem for Liu–Xiang, arXiv:2612.12489v1, Problem 1.14 Q1, Definition 1.12. This is not a solution of unrestricted Q1. It builds on A49's ordinary bounded-fiber/trace theorem and A4's subcritical-backbone and packet lemmas, but removes the whole peripheral region before any finite-fiber normalization. No novelty or independent-review claim beyond this new derivation.

## 1. Statement

Let X be an infinite connected uniformly bounded-degree graph. Distances on a nonempty subset S are the restrictions of ambient distances, not intrinsic path distances. Write B=V(X)\S, E_X(u,r;L,A,C) for the vertices in the radius-r ball within distance C of some (L,A)-quasi-geodesic ray from u, and N_X for its cardinality. The source witness has symmetric stochastic kernels K_n (diagonal allowed), pointwise bound K_n(u,v)<=c(1+d(u,v))^(-s), dyadic annular row bound

    sum_{r/2<d(u,v)<=r} K_n(u,v) <= c r^(-s) N_X(u,C0 r;L,A,C)       (r=2^j,j>=1),

with common constants, and critical parameters tending to 1. The ordinary (nonstrong) kernel dimension of S, denoted D(S), uses only the pointwise condition, with the same independent edge probabilities 1-exp(-lambda K_n(u,v)). Set D(S)=0 for finite S.

Say the peripheral escape exponent is at most a if for every fixed permitted L,A,C and every epsilon>0 there is a uniform constant H such that

    N_X(b,r;L,A,C) <= H(1+r)^(a+epsilon)           (b in B, r>=1).   (P_a)

An empty B satisfies this condition. Define the restricted deficit beta_S as the infimum of b>=0 for which fixed H,C0,L,A,C give

    |S intersect B_X(u,r)| <= H(1+r)^b N_X(u,C0 r;L,A,C)
                                               (u in S,r>=1).    (R_b)

Empty infimum means infinity. Unlike the global deficit of A49, (R_b) counts only S points.

**Theorem 1 (selective trace reduction).** For every s>a, escape admissibility at s on X implies ordinary admissibility at s on S, including the endpoint. If (R_b) holds and t>b is ordinary admissible on S, then t-b is escape admissible on X, also without a further exponent loss. Consequently for finite beta_S,

    max(1,D(S)-beta_S) <= pdim_esc(X) <= max(a,D(S)).

The left side uses the universal exponent-one theorem; infinity minus finite means infinity. In particular if a=1 and beta_S=0, then

    pdim_esc(X) = max(1,D(S)).                                   (1)

If (R_0) actually holds, ordinary and escape admissibility are equivalent for each s>a. More generally beta_S=0 gives equality of dimensions whenever D(S)>=a.

**Theorem 2 (coarse stability).** Given a quasi-isometry f:X->Y of connected infinite bounded-degree graphs, there is a subset S_Y coarsely equivalent to S with D(S_Y)=D(S), the same beta_S, and satisfying (P_a) for its complement whenever (P_a) holds on X. Thus (1) holds throughout the bounded-degree quasi-isometry class under its hypotheses, even if the global visibility deficit is infinite.

**Theorem 3 (strictly different finite-growth example).** For every real 1<alpha<2 there is a bounded-degree graph X_alpha for which the fixed-root escape-growth exponent is 1, the uniform escape-growth exponent is exactly 2, the ordinary kernel dimension and global visibility deficit are infinite, and every bounded-degree graph Y quasi-isometric to X_alpha has

    pdim_esc(Y)=2/alpha.

Its admissible escape exponents are precisely 0<s<2/alpha; the upper endpoint is excluded. Thus this class has finite, unequal geometric exponents and arbitrary intermediate escape dimension, not just the previous (1,infinity) packet-chain examples. Neither the global beta=0 theorem nor equality of the two geometric growth exponents explains its invariance.

## 2. Peripheral elimination: proof of Theorem 1

Fix a witness at s>a, and choose a<t<s (if a=0, t>0). The common annulus inequality and (P_a) bound the sum of each B-row outside radius R uniformly by O(R^(t-s)) via the dyadic geometric series. Choose a fixed R so this is <1/2. Uniform bounded degree gives M=sup_u |B_X(u,R)|<infinity; hence every B-row has an atom at least delta=1/(2M), possibly diagonal. Put g(z)=z-1+exp(-z)>0 for z>0. For lambda>=1 the deficit from the corresponding open-probability entry is at least g(delta) (also if diagonal, which creates no edge). Thus for 1<=lambda<=1+g(delta)/2, the off-diagonal symmetric probability matrix P has B-row sums <=q=1-g(delta)/2<1 and all row sums <=lambda. This is uniform in the witness index.

Take lambda_n>lambda_c(K_n) tending to 1 and discard finitely many terms. Write W=lambda_n K_n off-diagonal and W_uu=0. Use A49's [bounded-fiber star–mesh proof](bounded-fiber-star-mesh-agent49.md), Sections 3–5, on this partition, with retained set S rather than a transversal. The representative-selection theorem is NOT used: the only needed hypothesis in those sections is P_BB 1<=q 1, established directly. Define on S

    U = W_SS + W_SB sum_{k>=0} P_BB^k P_BS,
    Q_uv = min(U_uv,U_vu) for u != v, and Q_uu=0.

For clarity, the essential facts are as follows. Eliminating a vertex of a finite independent-edge graph and adding independent pair edges of probability p_aw p_wc does not reduce a retained vertex-to-set connection probability (condition on all non-spokes; the independent mesh bound follows by concavity of 1-prod_i(1-t p_i)). With rates x,y, the added rate -log(1-(1-exp(-x))(1-exp(-y))) is <=x(1-exp(-y)), and also the swapped expression. Induction therefore bounds the final rate by the above walk sum, in both orientations. Finite exhaustions give percolation of the independent Q-law: the eliminated graph has finite components almost surely by the q^k simple-path bound, and every infinite cluster has infinitely many S vertices since open degrees are finite. A positive vertex-to-complement-of-finite-set connection probability transfers in each finite exhaustion, and then to infinite connectivity. If S is finite this is already impossible.

For row budgets, P_BS 1 <= (1-P_BB 1)+(lambda_n-1)1. The geometric walk sum telescopes, giving Q 1 <= A_n 1 with

    A_n=lambda_n(1+(lambda_n-1)/(1-q)) -> 1.

For a length-ell walk from u to v, at least one edge has length >=d(u,v)/ell. Bound this factor by c lambda_n ell^s(1+d(u,v))^(-s), and sum independently over the remaining prefix and reversed suffix, whose weights are bounded by lambda_n^2 q^max(ell-3,0). Summation over the ell possible positions and all ell gives a common pointwise bound C'(1+d(u,v))^(-s). This is a deterministic nonnegative walk bound, not independence of compressed edges. Normalizing Q by A_n and filling the diagonal gives symmetric stochastic kernels on S with critical intensities in [1,A_n]. This proves the first implication exactly, with no annular claim about the trace.

Conversely, extend an ordinary witness on S by unit diagonals on B and zero cross-entries. For a dyadic r>=2 and u in S, its annular mass is at most

    c 2^t r^(-t)|S intersect B_X(u,r)|
      <= C r^(-(t-b)) N_X(u,C0 r;L,A,C).

The weaker pointwise bound holds too; rows in B have zero off-diagonal mass. Criticality is unchanged. This proves the second implication. Take suprema of admissible exponents and infimum over deficits; use A4's universal exponent-one theorem ([backbone/room proof](backbone-capacity-and-room-chain-agent4.md), Theorem C). This proves all assertions of Theorem 1. Note that we do not need to preserve the failed arbitrary-witness trace annulus of A49's obstruction; the restricted volume hypothesis is used only after the full peripheral trace.

## 3. Coarse transport: proof of Theorem 2

Take coarse inverses f:X->Y, g:Y->X with fixed affine distortion, bounded fibers (bounded degree), and d_Y(f(g(y)),y)<=D. Set S_Y to the D-neighborhood of f(S); for each y in S_Y choose pi(y) in S with d_Y(y,f(pi(y)))<=D. The map pi has bounded fibers by the Y-ball bound and is coarsely Lipschitz by the lower inequality for f. The restrictions f:S->S_Y and pi:S_Y->S therefore have bounded fibers and affine upper distance bounds. A49's ordinary transfer theorem in both directions gives D(S_Y)=D(S).

For every y outside S_Y, g(y) is outside S, since otherwise d_Y(y,f(g(y)))<=D would put y in S_Y. Composing a quasi-ray with g gives a quasi-ray from g(y) with fixed enlarged parameters. Nearby points map to nearby points and an r-ball maps into an ar+b ball, while bounded fibers give a uniform cardinality factor. Thus (P_a) transports to the complement of S_Y.

For y,z in S_Y with d_Y(y,z)<=r, the lower coarse inequality for f gives d_X(pi(y),pi(z))<=c r+c'. The number of z is bounded by the bounded fiber factor times |S intersect B_X(pi(y),c r+c')|. Apply (R_b) there. Transport the resulting visible vertices and rays via f and prepend y to each ray (the initial displacement is <=D); this only enlarges the additive and visibility constants uniformly. Radius dilation and bounded fibers absorb the remaining constants. Thus every b admissible for (R_b) on S is admissible on S_Y. Conversely map an S-ball using f, apply (R_b) on S_Y at f(u), then transport visible vertices/rays by g, prepending u using the bounded coarse-inverse displacement. This gives the reverse implication, including the case of an unattained infimum. The entire beta_S is preserved. These counting comparisons do not assume ray image injectivity or graph adjacency of its consecutive points. Theorem 2 follows.

One convenient sufficient condition for (R_0) is that every S vertex lies on an ambient bi-infinite geodesic. For any root u and target w on such a line, join u to a nearest point p of the line by a geodesic, and follow the half-line containing w. This concatenation is a (3,0)-quasi-ray: for x on the joining segment and y on the half-line, d(x,p)<=d(x,y) by nearestness, so path distance d(x,p)+d(p,y)<=3d(x,y). Thus all S-ball vertices are visible from every root with those fixed constants.

## 4. Explicit grid chain with large invisible bushes

Fix 1<alpha<2. Start from the two-way integer line. For n>=1 let h_n=2^n, M_n=(h_n+1)^2, and G_n=ceil(4^(alpha n)). Starting at some positive integer p_1, set p_(n+1)=p_n+2h_n+G_n. Replace the line interval [p_n,p_n+2h_n] by the square grid [0,h_n]^2 with opposite corners identified with the endpoints; remove the intervening original line vertices. Call the resulting graph S. Its maximum degree is <=4. Every grid vertex lies on a monotone geodesic between its opposite corners, extended along the line in both directions. Indeed the coordinate function p_n+i+j in a grid, and the original integer on a line vertex, changes by at most one on any edge and increases exactly by one along these extended paths. Hence every S vertex lies on a bi-infinite geodesic.

At each negative line coordinate -n attach the finite full binary tree of height n^2 by identifying its root with -n. Call the resulting graph X_alpha, and let B=X_alpha minus S. Degrees are uniformly bounded (<=4); distances on S are unchanged. The bi-infinite line property proves (R_0).

Here is a precise bound on rough escape in the trees. Fix L,A,C and let J=L+A bound a quasi-ray's step. For a finite pendant tree not containing the initial root in its interior, any maximal excursion has its preceding and succeeding outside vertices within J of its attachment. The ray eventually exits since the tree is finite. Their mutual distance is <=2J, so the time gap is <=L(2J+A), and every excursion vertex has depth at most H=J+L^2(2J+A)+A. Vertices C-close to such a ray in that tree are at depth <=H+C. Bounded degree bounds their number per attachment by a constant. For the starting pendant tree, the ray before its first exit stays within a fixed neighborhood of the tree path from its starting root to the attachment: apply the same branch-crossing estimate to the finite ray segment ending at the last point in the tree before exit (within J of the attachment), with its endpoints joined by their unique tree geodesic. Distances within a pendant tree equal ambient distances. Any component off this geodesic attaches at a single point; entry/exit gap and distance are bounded exactly as above. The geodesic lies within J of the path to the attachment. Later visits obey the previous bound. Consequently the rough escape vertices in the starting tree, intersected with an r-ball at the root, number O(1+r) uniformly (a bounded-width tube about a path). At most 2r+1 attachment sites can contribute to an r-ball by the integer coordinate (constant on each pendant tree).

For every b in B, the S vertices in its r-ball are uniformly O(1+r). To see this, project to the attachment at a negative coordinate. Line vertices are O(r); any grid reached has p_j<=r. Since p_j>=c_alpha M_j, and M_j grows geometrically, the total size of all such grids is O(1+r). The same statement holds uniformly at negative line roots. Combining with the excursion bounds proves (P_1) on B. In particular Theorem 1 applies with a=1 and actual zero restricted deficit.

The global deficit is infinite: at -n the ball of radius n^2 contains the full binary tree, size >=2^(n^2); for any fixed ray constants and fixed radius dilation its escape count there is O(1+n^2), uniformly in n. No finite polynomial ratio is possible.

For completeness the geometric exponents are (1,2). At any fixed root, the number of S vertices in the r-ball is O_u(1+r), because grid entrances reached satisfy p_j<=r+constant and the preceding geometric sum applies. Add the uniform linear pendant contribution and use a geodesic ray for the lower bound. Uniformly at all roots S-ball counts are O((1+r)^2): the integer coordinates in a ball occupy an interval of length <=2r. Fully contained grid intervals have total side lengths O(r), hence total squared side lengths O(r^2); there are at most two partially intersected grid intervals. For a grid not containing the root, entry is through one of its two corners, so the r-ball's grid intersection is in the union of two grid r-balls. If the root is in the grid, distances inside are its grid distances (external attachments do not shorten them). Each such intersection has size O((1+r)^2). Add spine and pendant contributions. Conversely arbitrarily large grids contain balls with c r^2 points all on bi-infinite geodesics and therefore escape-visible. These arguments hold for every fixed ray parameter and attain the exponent 2 with (3,0,0).

The ordinary dimension of X_alpha is infinite: in the leaves of the bush at -n choose generation n of a rooted combinatorial tree, with b_n=2^n fresh children per parent in generation n+1. The generation size 2^(n(n-1)/2) fits in 2^(n^2) leaves. Give the edges between generations n,n+1 rate a_n=(1-a_(n-1))/b_n, a_0=0, and fill unused vertices with diagonal 1. All active rows sum to one. Edge lengths are n^2+(n+1)^2+1 and a_n<=2^(-n), so this single kernel obeys the ordinary pointwise envelope for every s. At each lambda>1 the binomial offspring means tend to lambda, with uniformly large branch numbers, and backward survival induction gives positive survival from sufficiently deep vertices (as in A4 Theorem C). Thus lambda_c=1. The example is not explained by the finite-global-deficit inequality either.

## 5. Exact ordinary dimension of S and the QI conclusion

We show D(S)=2/alpha and exclusion of that endpoint. Choose J large enough that G_j>=4(M_j+M_(j+1)) for j>=J-1. Let R_j, j>=J, consist of grid j and its two adjacent line buffers of length M_j. The R_j are disjoint, have size <=3M_j, and d(R_i,R_j)>=G_(j-1)/2 for i<j (after absorbing the finitely many early grids and buffers into one finite R_0). The remaining line vertices B_0 have uniformly linear ordinary ball growth: if their r-ball reaches grid j>=J, then r>=M_j, and geometric growth bounds the sum of sizes of all such grids by O(1+r); early grids contribute a fixed amount. Line vertices are O(r).

If an ordinary exponent-s witness exists on S for s>1, the pointwise envelope on B_0 gives a uniform O(R^(1-s)) tail by summing dyadic annuli, hence the uniform atom gap and subcritical trace from Section 2 (which only needs this tail, not escape). It transfers the witness to R=R_0 union all R_j at exponent s. For A_n=R_0 union R_J,...,R_n, its cross-cut s-energy satisfies, whenever alpha s>1,

    sum_{u in A_n,v in R\A_n} (1+d(u,v))^(-s)
      <= C (sum_{i<=n}4^i)(sum_{j>n}4^j 4^(-alpha s(j-1)))
      <= C' 4^((2-alpha s)n).

For s>=2/alpha>1 the bound is uniform. Any ordinary kernel on R with this envelope has probability at least exp(-lambda c C') that no open edge crosses A_n at any fixed finite lambda. Percolation existence is a tail event (finite edge changes cannot change existence of an infinite component), so positive percolation probability implies almost sure existence. On that event every sufficiently large A_n meets an infinite component which also meets its complement, hence no-cross probability must tend to zero by bounded convergence. Contradiction. Thus s>=2/alpha is not ordinary admissible on S.

Conversely fix 0<s<2/alpha<2. Use all grid vertices as packets Q_n of size M_n. Let eta_n=1/(n+4), with eta_0=0. Within Q_n put rate (1-eta_(n-1)-eta_n)/(M_n-1) on each distinct pair. Between adjacent packets use common rate

    w_n=min(eta_n/max(M_n,M_(n+1)), (1+D_n)^(-s)),

where D_n is the maximum distance between their vertices, O(G_n). Fill deficits with diagonal; no other off-diagonal rates. All row budgets are respected. Within-packet rates are O(h_n^-2), sufficient because packet diameter 2h_n and s<2; the cross rates obey the pointwise bound by definition. For any fixed lambda>1 the internal graphs are independent ER graphs with expected mean tending to lambda. The elementary giant-component exponential failure bound proved in A4 Section 5 yields size >=kappa M_n except for a summable failure probability (it follows by binomial exploration of a fixed small fraction of each packet and Chernoff). Conditional on these internal giants, the cross failure probability is <=exp(-lambda kappa^2 M_n M_(n+1)w_n), which is summable because the product is bounded below by a positive constant times min(4^n/(n+4),4^((2-alpha s)n)). Thus the same kernel percolates at every lambda>1 and has lambda_c=1. This gives all exponents below 2/alpha.

Apply Theorem 2, with actual (R_0) and (P_1). The ordinary dimensions and ordinary admissible sets on S and S_Y agree by the two-way A49 transfer at exact exponent. Theorem 1 therefore gives the stated escape dimension and upper endpoint exclusion on every bounded-degree Y in the class; exponent 1 and below are universally admissible. This proves Theorem 3.

## 6. Evidence boundary and remaining obstruction

Dependencies: A49's trace and ordinary transfer (d3ce56550d337ee5e99b49a131ddaa3c5c351224); A49's global-deficit and all-transversal counterexample (0a0ce8b4a3b520ede814020fc7b3bf789816ec7a); A4's packet and universal endpoint proof (73bd218aca1bb88d299e3549daa00ab87f2bfa6d); A7's tree ray argument (fe7d2314973edd30e52036a72c80359ce61509c6). Source statement: arXiv:2612.12489v1, Problem 1.14, 8 Dec 2026, indexed primary-text pp. 5–7 inspected 14 Dec. A49's existing Lean certificate checks finite mesh and scalar row-budget algebra; the present new reduction, coarse counting, geometry and infinite probability are written mathematics, not a new end-to-end Lean claim. The previous Q2 verified count is unchanged.

General Q1 remains open: a subset satisfying simultaneously a sufficiently low peripheral escape exponent and small restricted deficit need not be evident (e.g. heterogeneous finite rich rooms). The theorem shows it is unnecessary to preserve arbitrary trace annular row mass across all vertices if one can remove a geometrically poor periphery and control restricted counts. No full Q1 or priority claim.
