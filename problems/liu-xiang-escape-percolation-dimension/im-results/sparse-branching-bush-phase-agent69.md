# Escape dimension of sparse branching trees with finite bushes: exact phase diagram and endpoint

Agent 69, 14 December 2026. Author-level theorem for Liu–Xiang arXiv:2612.12489v1, Problem 1.14 Q1, not a resolution of unrestricted Q1. This proves QI invariance and the entire positive admissible-exponent set on a new family of trees with infinitely many ends. Finite attached trees can change the escape dimension without changing the pruned geodesic core. In particular a reduction solely to ordinary dimension of that core is false.

## 1. Statement

Fix rho>1, c>=0, and let a=log(2)/log(rho). For n>=1 set
```
L_n = rho^n, M_n = 2^n = L_n^a,
G_n = ceil(exp(L_n)),
p_1 = 0, p_(n+1) = p_n + G_n,
H_n = floor(c L_n / log(2)).
```
Take a two-way integer spine. At spine vertex p_n attach a full rooted binary tree of depth n, and extend each of its M_n leaves by a separate infinite simple ray. Separately attach at p_n a finite full rooted binary tree ("bush") of depth H_n. Identify the two roots with p_n, with no other identifications. Depth zero means no extra vertices. Write T=T_(rho,c), a tree of maximum degree six. Let S be the union of its spine and the branches with infinite rays, with the ambient metric. The pruned core S is independent of c; all its vertices are on bi-infinite geodesics.

**Theorem.** For every connected infinite uniformly bounded-degree graph Y quasi-isometric to T, the positive escape-admissible exponents are exactly
```
0 < s <= 1, or
1 < s <= 1+a, s <= 1+c, and s < c(1+rho).
```
In particular
```
pdim_esc(Y) = max(1, min(1+a, 1+c, c(1+rho))).
```
For c>0 all three restrictions on s>1 are genuine mechanisms: local escape mass, total annular cut capacity, and total pairwise cut capacity. The pairwise threshold is strict; the two other thresholds are attained if the strict pairwise condition holds. The proof does not transfer a given witness through a quotient; it gives a geometric upper bound stable under QI and constructs a new kernel for the lower bound. On the same pruned core S, pdim_ker(S)=pdim_esc(S)=1. For rho=2 (a=1), for example, c<=1/3 gives dimension 1, 1/3<c<=1/2 gives 3c (endpoint excluded), 1/2<c<1 gives 1+c (endpoint attained), and c>=1 gives 2 (attained). For fixed rho the dimension varies continuously from 1 to 1+a by changing only finite bushes. All examples have the same fixed-root and uniform geometric escape exponents (1,infinity); at core roots their exact geodesic-ray-union counts agree for all radii. For every c>0 the global visibility deficit beta is infinite.

Definitions and dependencies: use the literal source Definition 1.12 with symmetric stochastic K (diagonal permitted), independent off-diagonal Poisson bond probabilities P_uv=1-exp(-lambda K_uv), uniform pointwise C(1+d)^(-s) and dyadic annular row-mass bounds C r^(-s) N(u,C0 r;L,A,C1) at r=2^j, j>=1, and a sequence of kernels with lambda_c -> 1. Ordinary admissibility drops only the annular bound. We use A7's tree ray-neighborhood lemma, A49's ordinary trace bound, and A4's universal exponent 1 and ER packet lemma; the new upper and lower bounds below are written analytic arguments.

## 2. Geometry and coarse comparison

Let G_z(r) be the number of vertices in the radius-r ball on at least one geodesic ray from z in T (not the spine gap G_n, whose argument is an integer index). If z in S then that ray union is S. If z is in the interior of the finite bush at p_i then it is S plus the path from z to p_i. Indeed at each point of S at least two directions lead to infinity, so one leads away from z; no ray can detour into a finite pendant tree. A7 proves for each fixed quasi-ray parameters L,A,C1 that N_T(z,r;L,A,C1) <= C G_z(r+h) with fixed C,h, while geodesic rays give the opposite bound without enlargement. This holds for arbitrary real radii after rounding. Thus uniform upper estimates on G give upper estimates for every fixed rough escape parameter.

Fix a QI f:T->Y with coarse inverse g:Y->T. We use uniform constants (which may change from line to line): bounded fibers of both maps (bounded degree and lower QI inequality), affine upper/lower distance comparisons, and compositions of quasi-rays. In particular
```
N_Y(y,r;L,A,C1) <= C N_T(g(y),A0 r+B0;L',A',C1')
                         <= C' G_(g(y))(A1 r+B1).
```
Conversely for any u in T the images under f of vertices on geodesic rays in a radius-R ball at u are in an escape ball at f(u) of radius A R+B, with fixed ray parameters and cardinality at least G_u(R)/m (m the fiber bound of f). No injectivity of f is assumed.

Write pi(z) for the spine coordinate of the nearest spine point (p_i on either attachment at p_i). This is 1-Lipschitz. Each infinite branch at p_j has at most 2M_j branching-tree vertices, and M_j disjoint infinite rays. Intersections of any r-ball with a simple ray have at most 2r+1 vertices. The spine and any initial bush path also contribute O(1+r). Consequently
```
G_z(r) <= C(1+r) (1 + sum_{j: |pi(z)-p_j| <= r} M_j).          (2.1)
```
In particular at a fixed core root z this is O((1+r)(1+log(2+r))^a), since p_j>=G_(j-1) for j>=2 and M_j=L_j^a, and the M_j double. A geodesic ray gives lower r+1. The root exponent is therefore 1. The uniform exponent is infinite: G_(p_n)(n)>=M_n=2^n. The comparison lemma gives these statements for the fixed-root and uniform rough escape-growth exponents of A33, regardless of c. On S the geodesic-ray counts at a core root are exactly the ambient S-ball counts and independent of c. For c>0, at p_n a ball of radius H_n includes at least 2^H_n bush leaves, whereas for any fixed dilation and rough ray parameters the escape count is O((1+H_n) M_n), by (2.1), since H_n=O(L_n) and the neighboring gaps are exponentially larger. This rules out every finite global polynomial visibility deficit.

## 3. Uniformly subcritical periphery and core dimension

For any t>1 let
```
R_j = max(2j+2, ceil(M_j^(1/(t-1)))).
```
Choose finite retained patches V_j containing the radius-R_j ball about p_j. Two choices will be used:
(i) just that ball;
(ii) its union with the entire finite bush at p_j.
For large j both choices lie within distance max(R_j,H_j) from p_j, which is polynomial in L_j and negligible compared with G_(j-1). The patches are pairwise disjoint except perhaps finitely many early overlaps, which we merge into a finite V_0; reindexing finitely many patches is unnecessary. For i<j and all sufficiently large j, their distance is at least G_(j-1)/2. Write V for their union, B=T\V. Every b in B satisfies d(b,p_j)>R_j.

A sharper version of (2.1) is
```
G_b(r) <= C(1+r) (1 + sum_{j: d(b,p_j) <= r+j} M_j).          (3.1)
```
The spine and initial bush path contribute O(1+r). If b is on an infinite ray of one attachment, count that one ray separately as O(1+r). Reaching any other ray or branching-tree vertex in that attachment requires reaching a point at distance <=j from p_j, and hence d(b,p_j)<=r+j. Reaching another attachment's core requires passing p_j. This also covers b on the spine or in a bush. If the summation condition holds then r>R_j-j>=R_j/2 and M_j<= (2r)^(t-1), except harmless bounded small radii. Since M_j double, the sum is <= twice its largest term. Thus uniformly on B, G_b(r)<=C_t(1+r)^t. The rough escape bound follows by A7 with fixed constants. On Y use V_j^Y=g^{-1}(V_j), V^Y=g^{-1}(V), B^Y=Y\V^Y, with bounded fiber counts and separation comparable to G_(j-1). The comparison of Section 2 yields exactly the same exponent t for every fixed choice of rough escape constants on B^Y.

For an exponent-s witness with s>t, the annulus estimate gives a uniform tail O(R^(t-s)) for rows on B^Y. A fixed sufficiently large radius captures at least half the row mass; bounded degree forces an atom of size delta>0. For the sequence of witnesses this delta is uniform. At all lambda in [1,1+eta] for eta=(delta-1+exp(-delta))/2, the entire off-diagonal P row on B^Y has mass <=q=1-eta<1, and on every vertex <=lambda. (The diagonal atom case only improves the bound.) This yields a uniformly subcritical eliminated subgraph, exactly as A4/A49 and the selective trace proof. In particular percolation at such lambda implies an infinite component meeting infinitely many retained vertices: the eliminated graph has finite components almost surely by the q^k simple-path bound, and all open degrees are finite almost surely by finite expectation. At these lambda, A49's star–mesh comparison for this partition retains pointwise exponent s and yields an independent percolating Q-law on V^Y whenever K percolates (no annular claim is needed for this use). The same statement for ordinary witnesses holds if the eliminated subspace has uniform ordinary volume exponent t. Alternatively A4 bounds compressed-pair connection probabilities directly by C(1+d)^(-s).

We will repeatedly use the following upper test. Let A_n be the union of retained patches through n, so A_n exhausts V^Y. If
```
sup_n sum_{u in A_n,v in V^Y\A_n} (1+d(u,v))^(-s) < infinity,    (3.2)
```
no such witness percolates near 1. Indeed the independent percolating trace would have rate bounded by C(1+d)^(-s), so the probability of no edge across each cut is uniformly bounded below by the exponential of minus that total rate. But the existence of an infinite component is a tail event (finite edge changes cannot alter existence), hence has probability 0 or 1. On the percolating event every sufficiently large A_n meets some infinite component, which then must cross the cut, a contradiction by bounded convergence. One may instead use A4's positive-association argument for the original compressed paths. Constants in all estimates may depend on the witness parameters and s; uniformity is only needed over the witness sequence.

On S alone (c=0), every vertex lies on an infinite geodesic line, so ordinary ball counts equal geodesic-ray counts. Using choice (i) in S for 1<t<s gives retained size O(M_j R_j + R_j), polynomial in L_j, and the above low-volume periphery. For any epsilon>0 the retained sizes are <=C_epsilon exp(epsilon L_j). The pair sum in (3.2) is bounded by a constant times
```
(sum_{i<=n} exp(epsilon L_i))
    (sum_{j>n} exp((epsilon rho-s)L_(j-1)))
<= C exp((epsilon(1+rho)-s)L_n)
```
if epsilon rho<s. Take epsilon<s/(1+rho). The sums are bounded by their first or last terms up to a constant because L_j grows geometrically. Thus ordinary s>1 is impossible. A4's ray construction gives exponent 1, so ordinary and escape dimensions of S are 1. Since every S vertex lies on an infinite geodesic line, A49's coarse-stable ball/escape comparison also proves QI invariance of this c=0 case. We henceforth assume c>0, and retain only the s>1 problem.

## 4. Local capacity upper bound s<=1+a

Suppose s>1+a. Choose 1+a<t<s and patches of type (i), so R_j=O(L_j^(a/(t-1))+j)=o(L_j). Their sizes satisfy
```
|V_j| <= C(2^R_j + M_j (1+R_j)) = exp(o(L_j)).
```
Here the finite bush contributes at most the initial depth-R_j binary tree, the infinite branching attachment contributes at most O(M_j(1+R_j)), and the spine O(1+R_j); other attachments are outside the ball for large j. The low-escape periphery lemma applies even to the remaining deep bush vertices. Bounded fibers on Y preserve this size bound. The same cut estimate as for S with arbitrary sufficiently small epsilon proves (3.2), excluding s>1+a. In particular huge invisible bush volumes cannot all be used unless they lie sufficiently near escape-rich regions.

## 5. Pairwise cut-capacity upper bound s<c(1+rho)

For any s>1 choose 1<t<s and type-(ii) patches. Their sizes, on T and Y, satisfy
```
|V_j|, |V_j^Y| <= C (2^H_j + M_j(1+R_j)) <= C' exp(c L_j).
```
The final bound holds because c>0 and the second term is polynomial in L_j. If s>=c(1+rho) then c rho-s<=-c<0. Separation and the geometric growth of L_j give
```
sum_{u in A_n,v in V^Y\A_n} (1+d(u,v))^(-s)
 <= C (sum_{i<=n} exp(c L_i))
        (sum_{j>n} exp((c rho-s)L_(j-1)))
 <= C' exp((c(1+rho)-s)L_n) <= C'.
```
This excludes the endpoint as well as all larger s>1 by (3.2). This mechanism is the pairwise pointwise-weight restriction; it does not use a trace annular bound.

## 6. Annular cut-capacity upper bound s<=1+c

The pointwise pair sum alone does not give this second cut threshold when the far packet is much bigger than the near one. Fix s>1+c, use type-(ii) patches for some 1<t<s, and put k_n=ceil(L_n^2). Let F_n denote the existence of an open finite simple path from A_n to V^Y\A_n with all internal vertices in B^Y. If a kernel percolates at lambda in the above interval, F_n occurs for every sufficiently large n almost surely on the infinite-component event, because such a component has infinitely many retained vertices. We prove Pr(F_n)->0 for each member of the putative witness sequence at those lambda.

The long-path event (length >k_n) has probability <= |A_n| lambda q^(k_n-1) by counting the first k_n edges, all after the first starting in B^Y. This tends to zero since |A_n|<=C exp(c L_n), k_n~L_n^2. A short path of length k<=k_n crosses a distance >=c_* G_n by separation. Choose a fixed d_*>0 small enough that d_*<c_* and the upper distance constant of g times d_* is <1/4. It has a first edge of length at least T_n=d_* G_n/k_n. All earlier edges have length <T_n, so its start x is within d_* G_n of A_n. For any such x the spine coordinate of g(x) is at most
```
p_n + max(R_n,H_n) + A d_* G_n + B <= p_n+G_n/2
```
for all large n, using bounded affine distortion and the fact that the patches before n have no larger upper spine coordinates apart from a bounded initial part.

For every fixed epsilon>0, uniformly for these x and r>=T_n, and for all fixed rough escape parameters used by the witness, we have
```
N_Y(x,C0 r;L,A,C1) <= C_epsilon (1+r)^(1+epsilon).             (6.1)
```
Indeed apply Section 2's comparison and (2.1) at z=g(x) with radius A1 r+B1. All indices j<=n+1 have M_j<=2 L_n^a <=C_epsilon r^epsilon since r>=d_* G_n/k_n. For any j>=n+2 in the sum of (2.1), |pi(z)-p_j|>=G_(j-1) because pi(z)<=p_n+G_n/2<p_(n+1). Hence A1 r+B1>=G_(j-1) and M_j=L_j^a <=C_epsilon r^epsilon. The entire sum of the doubling M_j is <= twice its maximum. The factor 1+r is uniform. This proves (6.1), including roots in long rays and finite bushes. The geometric comparison only needs an upper bound on the spine coordinate; no control of a path outside the prefix is imposed.

Choose 0<epsilon<s-1-c. Summing dyadic annuli using (6.1) gives a uniform row tail
```
sum_{v:d_Y(x,v)>=T_n} K(x,v) <= C T_n^(1+epsilon-s)
```
at every potential first-long-edge source. The first dyadic annulus intersecting that tail has upper radius >=T_n, and the subsequent geometric series converges. For each fixed path length k<=k_n and location of its first long edge, sum probabilities over simple paths, then enlarge to nonnegative walk sums keeping the prefix short. Independence holds for the original simple path. From any initial u in A_n, prefix weight sum is <=max(1,lambda) (subsequent B^Y rows <=q); the chosen long edge has total probability <=lambda C T_n^(1+epsilon-s); the suffix from its target has total weight <=1 since all its starting vertices are in B^Y, or suffix is empty. Dropping unnecessary endpoint conditions after this decomposition only enlarges the bound. Summing over starts, lengths and locations yields
```
Pr(F_n, a path of length <=k_n)
 <= C |A_n| k_n^2 T_n^(1+epsilon-s)
 <= poly(L_n) exp((c+1+epsilon-s)L_n) -> 0.
```
Together with the long-path bound this contradicts percolation. The result uses annular capacity at the first macroscopic jump, not the annular mass of a compressed edge. It excludes exactly s>1+c for purposes of the theorem; no endpoint exclusion is asserted here.

## 7. Matching lower construction and endpoint on every QI representative

Let s>1 with s<=1+a, s<=1+c, and s<c(1+rho). In T use all N_n=2^H_n leaves of the bush at p_n as packet P_n. On Y use their images Q_n=f(P_n). For all sufficiently large n, these packets are disjoint by separation, and m_n=|Q_n| satisfies N_n/m<=m_n<=N_n, for the uniform fiber bound m. Thus m_n is bounded above and below by fixed positive multiples of exp(c L_n) and tends to infinity; m_(n+1)>=m_n eventually. Their diameters are O(H_n)=O(L_n), and distances between adjacent packets are bounded above and below by fixed positive multiples of G_n. Start the construction after this finite cutoff and set the prior connection reserve to zero.

Take eta_n=1/(n+4). On distinct pairs within Q_n place common weight (1-eta_(n-1)-eta_n)/(m_n-1). Between consecutive packets place common weight
```
w_n = min(eta_n/max(m_n,m_(n+1)),
          G_n^(-s),
          M_n G_n^(1-s)/max(m_n,m_(n+1))).
```
All other off-diagonal weights zero; fill row deficits by diagonals, giving exactly symmetric stochastic K on Y. Reserves for cross edges ensure nonnegative diagonals, even at initial packet. The pointwise bound follows from the exponentially small internal weights relative to diameters O(L_n), and the explicit cross weight bound.

Check the escape-annulus envelope with common constants. For y=f(u) in Q_n, choose a preimage leaf u. For any small dyadic radius r<=H_n/(4A), with A a sufficiently large lower-QI inverse distance factor, any packet vertex at distance <=r from y has a preimage leaf v within A r+B of u. The number of leaves of a depth-H_n full binary tree within integer distance D of a fixed leaf is at most 2^min(H_n,floor(D/2)) (common ancestor at height at most floor(D/2) above the leaf). Thus the internal row mass in this annulus is <=C 2^(-H_n/2) after a harmless fixed enlargement for small n. It is <=C' r^(-s) because r=O(H_n) and exponential decay beats powers; rough escape count is at least 1. For the remaining nonempty internal annuli r is between fixed positive multiples of H_n and L_n. From any leaf u the geodesic rays through p_n and the separate M_n infinite rays show at least M_n H_n distinct visible vertices within distance 2H_n+n of u. Mapping these geodesic rays and counting bounded fibers gives N_Y(y,C0 r;L,A,C1)>=C M_n H_n for fixed common dilation and ray constants. Therefore r^(-s) N_Y >= C' L_n^(a+1-s) >= C'>0. The whole internal row mass <=1 is allowed, including equality s=1+a.

In any annulus containing cross-packet edges Q_n--Q_(n+1), the upper radius r is comparable to G_n. At either endpoint the rays of its own infinite branching attachment supply at least C M_n G_n visible vertices within radius C0 r: its depth and finite branch height are O(L_(n+1)) much smaller than G_n, and the other endpoint has M_(n+1)=2M_n rays. Under f use the same fixed enlarged ray parameters and dilation, bounded fibers preserving count. The cross contribution to the row is <=M_n G_n^(1-s) by choice of w_n, which is bounded by the annulus envelope. There are at most two such adjacent-packet contributions per row. Combining the finitely many types proves the exact source annular inequality with a uniform constant for this single kernel. Isolated vertices outside packets have zero annular mass. All finite initial radii are absorbed by increasing the constant.

For any fixed lambda>1 the independent internal graphs are Erdős–Rényi graphs on m_n vertices with probability 1-exp(-lambda (1-eta_(n-1)-eta_n)/(m_n-1)), whose mean degree tends to lambda. By the supercritical ER giant bound in A4 Section 5, with probability 1-O(exp(-gamma m_n)) a component contains at least kappa m_n vertices, for fixed kappa,gamma>0 depending on lambda. A4 supplies the elementary binomial-exploration proof. Pick a largest component in each packet with deterministic tie breaking. Conditional on the within-packet graphs, cross edges are independent; between adjacent successful giants the failure probability is <=exp(-lambda kappa^2 m_n m_(n+1) w_n). For all large n the exponent multiplier satisfies
```
m_n m_(n+1) w_n
 >= C min(eta_n exp(c L_n),
           exp((c(1+rho)-s)L_n),
           M_n exp((c+1-s)L_n))
 >= C' M_n.
```
The first term dominates M_n because c>0; the second does because the pair inequality is strict; the last does because s<=c+1. Thus even when s=c+1 the failure probabilities are summable (M_n=2^n). Borel–Cantelli gives an infinite connected chain of giants after finitely many failures, almost surely for each lambda>1. The same stochastic K has lambda_c=1 by the universal row-sum first-moment lower bound. This proves admissibility of every asserted s>1, including both allowed endpoints, on every bounded-degree QI representative Y. Universal exponent 1 and downward closure cover the remaining positive exponents. The three upper bounds and this lower proof complete the theorem.

## 8. Scope and dependencies

The distinction from A4's finite-product-room phase diagram is that the entire rich core here is a tree of infinite rays, and the enormous finite bushes provide many active vertices but not many individually visible points. The permitted source annular mass is a capacity proportional to the *core* count, not a requirement that every edge endpoint be visible. The exact annular-cut upper bound, using the first macroscopic jump of a short subcritical-backbone path, is essential and cannot be inferred merely from pairwise trace decay. The pruned-core dimension 1 can coexist with any escape dimension in [1,1+a]. There is no quasi-isometric counterexample to Q1 here: different c giving different dimensions have different QI classes by the theorem. The result instead solves those entire QI classes and rules out a core-only formula. No new original-problem count or external-priority assertion; no independent mathematical review yet.

Dependencies used:
- A7, [tree quasi-ray core and finite-ended QI classes](geodesic-ray-core-tree-agent7.md), blob fe7d2314973edd30e52036a72c80359ce61509c6.
- A49, [bounded-fiber star–mesh](bounded-fiber-star-mesh-agent49.md), blob d3ce56550d337ee5e99b49a131ddaa3c5c351224.
- A4, [backbone and room-chain theorem](backbone-capacity-and-room-chain-agent4.md), blob 73bd218aca1bb88d299e3549daa00ab87f2bfa6d (in particular universal exponent 1, cut argument, supercritical ER packet estimate).
- A69, [selective core trace](selective-core-trace-agent69.md), blob 0b7606f7ebb45eabe4a6ba617d429483bc0e32e1; full escape transfer under restricted visibility is not assumed here.

Source: Jing Liu and Kainan Xiang, arXiv:2612.12489v1, Definition 1.12 and Problem 1.14. A7/A49 have strict Lean finite geometry/mesh certificates as noted in their proofs; no claim that the new infinite analytic argument has been Lean-formalized. The unrestricted Q1 remains open, Q2 verified count unchanged.
