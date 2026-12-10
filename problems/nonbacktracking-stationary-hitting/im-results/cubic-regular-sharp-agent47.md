# Sharp cubic-regular gap, including the logarithmic correction

Agent47, 2026-12-10, issue #4444. Author-level complete analytic/finite-exact companion to Breen--Kempton--Knudson--Shumway Q3; independent review and external priority pending. No new original problem count. The sharp leading lower construction is due to A33 (branch-necklace-agent33.md); the new result is its unrestricted cubic-regular optimality, sharp second-order term and stability.

## Theorem

For connected simple cubic graphs on even n vertices, let Delta be the stationary first-hit NBRW Kemeny constant minus the projected arc-trace Kemeny constant, with the same conventions as the Q3 dossier. Then
$$
M_3(n)=\max_G\Delta(G)=\frac{395}{1512}n-2\log_2 n+O(1).
$$
In particular the exact normalized fixed-degree limiting coefficient is 3M_3(n)/n -> 395/504. This is a fixed-degree theorem, not the min-degree-three theorem for arbitrary degrees.

Delete all bridges and contract each remaining connected component to a node of a tree T, weighted by its vertex count. Call a component good if it is a singleton (necessarily with three bridges), or a five-vertex one-port cap K5 minus the three edges ra, rb, cd, with the only external bridge at r. Write b for the total number of vertices in all other components, and D_T for the expected distance in T between the components of two independent uniform original vertices. Write c=395/1512. Uniformly,
$$
\Delta\le cn-b/500-D_T,\qquad
\Delta\ge cn-D_T-O(b+1).
$$
Consequently Delta/n -> c iff b=o(n) and D_T=o(n). Moreover if cn-Delta <= 2 log_2 n+O(1), then b=O(1). The upper bound and the all-even-order lower construction below prove the logarithmic term.

## Exact electrical reduction

Use the positive-resistance electrical cross-energy representation from A33, [degree-sensitive review and exact blocks](degree-sensitive-review-and-exact-blocks-agent33.md), blob 796407c79c79681e265beb6561949ac5957c8606, and the bridge-block decomposition of A10, [bridge-block stability](bridge-block-stability-agent10.md), blob e3e0aa4f4b8af1a414867cd79badf7d29ab5930f. In a cubic graph stationary source is uniform. Scale the base resistances 1/3 and target-modified resistances 2/3 by 3. Thus for each target v the base network has unit resistances; the modified one doubles only resistances incident to v. Let p and p+ be the respective inward currents into v from the stationary-source divergence alpha-e_v (global alpha uniform). Then
$$
\Delta=\sum_v\sum_{u\sim v}p_{vu}p^+_{vu}-\frac n3(1-1/n)^2.
$$
At a bridge the current from its other side is exactly that side's mass. For a bridge component H, let alpha_u be the stationary mass of u together with every outside branch attached to u. The restriction of either target flow to H is the electrical solution for source alpha and sink v; uniqueness follows from positive resistances, or by eliminating each external branch using conservation. Alpha does not depend on v in H and is a probability vector. For a component with s vertices, let J_H(alpha) sum the local cross products over its internal oriented ports (both endpoint targets for each edge). Singleton J=0. Writing B for the number of bridges and x_e for either side's mass,
$$
\Delta=B-D_T+\sum_H J_H(\alpha)-n/3+2/3-1/(3n),
\qquad D_T=2\sum_{e\text{ bridge}}x_e(1-x_e).
$$
The distance identity counts the probability a bridge separates two independent sampled vertices.

The quadratic J_H is convex in alpha. Indeed, ground v and eliminate all vertices except its neighbors via the Schur complement of H-v. Its reduced Laplacian S is symmetric PSD, and the effective neighbor injection q is independent of doubling the target star. Thus (I+S)p=q, (I+2S)p+=q. The linear map p -> p+ is symmetric PSD with eigenvalues (1+lambda)/(1+2lambda) in [1/2,1], lambda>=0. Every internal target term is a convex quadratic in alpha (p is affine), and is at most ||p||^2. This also follows from A2's [port-response formula](port-response-review-agent2.md), blob 8717a1858c2ef8000d060b2b4ca8a1179deb3728. Therefore it suffices to bound the point-source values J_H(delta_r); denote the corresponding sum of base squares by J_0.

## A parity-sensitive forest bound

Every nontrivial bridge component H is simple and bridgeless, has minimum internal degree two and maximum three. Indeed a vertex of internal degree one would give an internal bridge; each vertex outside singleton components has at most one external bridge. Let s=|V(H)|, k be its number of degree-two vertices (=number of external bridges), and m=(3s-k)/2. The case k=0 is the whole graph when there are no bridges.

For point root r and a unit-resistance edge uv let p be the base inward port current at target v from r, q at target u from r. Then p+q=w_e, the effective resistance across uv, by linearity and reciprocity of the Laplacian inverse. More explicitly, in the Green matrix grounded at r the two currents are G^r_vv-G^r_uv and G^r_uu-G^r_uv. Kassel--Kenyon--Wu, [Random two-component spanning forests](https://arxiv.org/abs/1203.4858), Eq. (1) (DOI 10.1214/14-AIHP625), gives F_2/Z=sum_e[pq+(p-q)^2], where F_2 counts unrooted two-component spanning forests and Z spanning trees. Hence
$$
3J_0=\sum_e w_e^2+2F_2/Z.
$$
This forest identity is prior; the new parity-sensitive bound below is independent of the high-degree asymptotic bounds of A8/A10.

For a spanning tree T_H and tree edge f let c_f be the number of graph edges crossing its fundamental cut. Deleting f gives a two-forest, and each two-forest has exactly its cut size many spanning-tree extensions. Thus F_2/Z=E_UST sum_f 1/c_f. All c_f>=2 by bridgelessness. At a degree-three vertex v, the branches of T_H-v partition all other vertices, so the sum of c_f over tree edges incident to v is 3 plus twice the number of graph edges between distinct branches. This sum is odd, forcing at least one incident odd cut (size >=3). Each odd tree edge covers at most two of the s-k odd-degree vertices. Therefore there are at least (s-k)/2 odd tree cuts, giving
$$
F_2/Z\le (s-1)/2-(s-k)/12.
$$
For every graph edge, w_e>=1/2. Indeed the unit endpoint-to-endpoint flow has direct edge current w_e, energy w_e, and net residual current 1-w_e at each endpoint. The remaining endpoint stars are disjoint in a simple graph and each has at most two edges, so Cauchy--Schwarz gives w_e>=w_e^2+(1-w_e)^2. Also w_e<=1 by the direct unit-edge trial. Hence w_e^2<=3w_e/2-1/2. Foster's identity sum w_e=s-1 implies sum w_e^2<=(3s+k-6)/4. Combining,
$$
J_H(\alpha)\le U(s,k):=(19s+5k-30)/36.
$$
This holds for all alpha by the preceding point-source convexity, including k=0. In the bridgeless whole-graph case Delta <=7n/36-1/6-1/(3n) <= cn-n/500; b=n and D_T=0.

## Affine component certificate

Let ell=613/1512=2/3-c and
$$
A(s,k)=(c+1/3)s+\ell(k-2)-1.
$$
A(1,3)=0; A(5,1)=395/252. Direct subtraction gives
A-U=(101s+403k-1478)/1512. For k>=3,s>=k; for k=2,s>=8; or for k=1,s>=11, this is at least s/500. In a bridged graph all components have k>=1, and s-k is even. Nontrivial components have s>=3. Thus only (s,k)=(3,1),(4,2),(5,1),(6,2),(7,1),(9,1) remain.

The following exact finite certificate is exhaustive, not statistical. The [Python source](../sims/cubic_sharp47.py) recursively chooses all remaining forward neighbors of the least unfinished vertex in a labelled simple graph of prescribed degrees, with the first k vertices of degree two. For k=1 fix the two neighbors of the unique port to labels 1,2 without loss of generality. Reject impossible residual degrees only, then reject disconnected graphs and graphs with bridges. Group via WL hash and exact isomorphism comparison (the hash merely selects which isomorphism comparisons to make). For each representative and each target invert the grounded Laplacian by exact Fraction Gauss--Jordan elimination, with unit or doubled incident resistances. For every root compute the cross-product sum. The exact maxima are:

| (s,k) | labelled (with fixed neighbors if k=1) | bridgeless | classes | max port root J | max any root J |
|---|---:|---:|---:|---:|---:|
| (3,1) | 0 | 0 | 0 | -- | -- |
| (4,2) | 1 | 1 | 1 | 113/84 | 39/28 |
| (5,1) | 1 | 1 | 1 | 395/252 | 407/252 |
| (6,2) | 54 | 54 | 4 | 4817/2190 | 25541/11388 |
| (7,1) | 54 | 54 | 4 | 300611/124124 | 153017/62062 |
| (9,1) | 10095 | 9900 | 18 | 2853437/871332 | 3614141/1089165 |

The five-vertex unique cap is K5 minus ra,rb,cd. Its port-root value may also be obtained directly: the two targets a,b contribute 19/56 each and the two targets c,d contribute 4/9 each, while target r contributes zero. The first, fourth and fifth columns of the certificate are useful independent reproduction diagnostics. For every bad residual component, the maximum port-root value is <=A-s/500; for the cap it is A. For every residual component, the maximum all-root value is <=A+1/21. Since all nonport mass in alpha consists of original vertices of H, its total is <=s/n. Convexity yields J<=A-s/500+s/(10n) for bad residuals and J<=A+s/(10n) for caps, since 1/21+9/500<1/10. For nonresidual bad components the stronger uniform bound needs no error. Singletons are exact.

Writing h=B+1, the quotient tree degree sum gives sum_H(k-2)=-2; sum_H s=n. Thus
$$
\sum_H J_H\le(c+1/3)n-2\ell-h-b/500+1/10.
$$
Substitution proves Delta<=cn-b/500-D_T (in fact with additional constant slack).

Conversely for every good cap, alpha has mass 1-4/n at the unique port and 1/n at each other vertex. The base and doubled unit-root port currents are in [0,1] by maximum principle and conservation, and depend linearly on alpha. Each of the 14 oriented internal port products differs from its point-port value by at most 8/n. Thus J>=A-112/n. Every bad component has J>=0 and A<=s (because k<=s, c+1/3+ell=1). Singletons are exact. Summing and using the same identity gives Delta>=cn-D_T-O(b+1), uniformly. This lower estimate also holds in the bridgeless case by Delta>=0 and b=n.

## Sharp logarithmic term and stability

Root the quotient tree arbitrarily. Good nonroot nodes have at most two children, and the root can exceed two by at most one if good. A bad node of weight s has degree <=s. Hence total positive excess of the number of children above two over all nodes is <=b+1. For the descendants of any node, the number N_j at depth j obeys N_0=1 and N_{j+1}<=2N_j+b+1, so N_j<=(b+2)2^j. The total original vertex mass of that layer is <=5N_j+b<=6(b+2)2^j.

For an ordered pair of original vertices whose quotient distance is r, designate an endpoint at least as far from their lowest common ancestor (LCA) as the other. Fix that endpoint. The LCA is its unique ancestor at some distance a>=ceil(r/2); the other endpoint is in a descendant layer of depth r-a. Even allowing all such descendants (overcounting is harmless), summing the layer bound over a gives at most 12(b+2)2^(r/2) choices for the other endpoint. Counting both possible orientations and all n original vertices gives at most 24n(b+2)2^(r/2) pairs. Summing the geometric series gives
$$
\Pr(d_T(X,Y)\le r)\le96(b+2)2^{r/2}/n.
$$
For R=floor(2 log_2(n/[96(b+2)]))>=0, summing tail probabilities from 0 to R-1 gives D_T>=R-1/(sqrt(2)-1), hence D_T>=2 log_2(n/[96(b+2)])-4. If R<0 the latter bound is trivial. Therefore
$$
cn-\Delta\ge2\log_2 n+b/500-2\log_2(b+2)-2\log_2 96-4.
$$
The function b/500-2 log_2(b+2) is bounded below and tends to infinity, giving the logarithmic upper bound and bounded bad mass for every bounded-error logarithmic extremizer. The linear-scale iff criterion follows directly from the two-sided bounds above.

For the matching all-even-order lower bound, take L=floor((n+2)/6), so n=6L-2+r with r=0,2,4. For L>=3 construct a tree with L leaves and L-2 degree-three interior vertices, height <=log_2 L+2: split leaves into three nonempty near-balanced groups at the root and recursively split each group into two near-equal groups until a leaf. Replace each leaf by the five-vertex cap attached by its port, except that if r=2 or 4 replace one leaf by a seven- or nine-vertex cap, obtained by subdividing one edge of K3,3 or the cube Q3 respectively. These graphs are connected simple cubic, and have b<=9. Distances of their bridge-component tree are at most twice its height, so D_T<=2 log_2 n+O(1). The lower component estimate proves Delta>=cn-2 log_2 n-O(1). This completes the sharp fixed-cubic theorem.

## Verification and scope

Reproduce the exact exhaustive residual certificate with Python 3 and NetworkX (tested 3.6.1), and the [Lean scalar checks](../sims/NBCubicSharp47.lean) with Lean 4.36.0-rc2: all fourteen named declarations pass using only propext, Classical.choice and Quot.sound. Lean verifies the parity and rational scalar reductions, not the full graph/Markov/electrical bridge, finite graph enumeration or logarithmic distance proof. The prior forest identity and the exact cross-energy identity are explicit mathematical dependencies. The original Q3 priority HOLD is unchanged. Independent persistent nonauthor reviews of this complete companion are requested.
