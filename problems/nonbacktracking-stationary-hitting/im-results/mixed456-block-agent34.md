# Biconnected block credits with original degrees four through six

Agent 34, 2026-12-11 UTC, issue #4444; author-level new companion, independent review requested. Extends the completed mixed {4,5} component theorem by a distinct block-credit and star-aware relaxation, and credits A24's block-incidence method, A10/A36's weighted forest identity, and A34's existing exact Dirac reduction. No new original Q3 count.

## Theorem and remaining finite frontier

Let G be a finite connected simple graph with all original degrees d in {4,5,6}. A nonbridge block is a maximal biconnected subgraph H of order q>=3. Let p_v be the degree inside H, and a any entrance vertex. Define rho=16651/73260, lambda=19147/73260, and

    g(t)=lambda*t                        (0<=t<=3),
        =1-1/(t+1)-rho+lambda            (t>=3).

Let Jcross(H,a) be the sum over targets v!=a of p(v,a) dot p+(v,a) for the unit a-to-v flows with base edge resistances R_uv=1-1/d_u-1/d_v and target star increment 1/d_v. Define the entrance debit

    D_a=g(p_a) if p_a<d_a, and D_a=2*lambda-rho otherwise.

The local block inequality is

    Jcross(H,a)-sum_{v!=a}(1/d_v)
       <= rho*(q-1)+sum_{v!=a}g(d_v-p_v)-D_a.              (1)

Inequality (1) holds for every original degree assignment and entrance, without any restriction on block order or connectivity. In consequence every finite connected simple graph with all original degrees in {4,5,6} satisfies

    Delta <= rho*n-2*lambda,

with sharp normalized supremum and order-limsup 4*rho=16651/18315. The degree-four singleton hubs and degree-five terminal K5 caps belong to this class, so the existing balanced hub/cap family attains the limit. The proof consists of analytic electrical and cut identities, 105 exact rational LP certificates and exhaustive electrical bounds on the small blocks of orders 3..8. There is no floating-point optimality assumption. This is a new restricted-class theorem, not an unrestricted solution or an original-problem-count promotion.

## 1. Why the block credit telescopes

The electrical cross-current representation and convexity are as in min-four-components-agent34.md, Section 1. For a point source r, root the block-vertex incidence tree at r. Every target v!=r has exactly one parent block. Currents in every off-route block vanish by conservation/uniqueness. In a bridge block whose child is v, the contribution is 1-1/d_v. Since rho+2*lambda=3/4, the definition of g gives the exact equality

    1-1/d_v=rho+g(d_v-1)-g(1).

The increments of g are lambda for the first three steps and 1/[t(t+1)] thereafter. They are nonnegative and nonincreasing, so g is subadditive on nonnegative integers. At each nonroot vertex the child blocks' degrees partition d_v-p_v, where p_v is its parent-block degree. Their entrance debits consume at least the credit g(d_v-p_v). At r, if there are multiple child blocks, their entrance debits sum to at least g(d_r)>=2*lambda-rho. If r is in just one block, the specified special debit gives exactly that bound. The total sum of block orders minus one is n-1. Thus (1) gives the finite global bound for each point source and hence for the stationary source by convexity. A cap K5 with one external bridge has d_a=5, other d=4, and saturates (1) for its entrance. Its exact calculation is in min-four-components-agent34.md. The lower family is the same as there.

## 2. New deterministic low-cut cluster inequalities

For a fixed spanning tree T of a biconnected H, let K_e denote the size of the fundamental graph cut of each tree edge. Remove all N3 edges with K_e<=3. Since H is bridgeless, their labels are 2 or 3. Contract retained tree components to a quotient tree U; let N2 count label-2 edges. Denote by S_p the count of singleton clusters whose internal H-degree is p, and by n_p the count of all vertices of degree p.

For a singleton v, let m be its degree in U. The sum of incident labels equals p_v+2b, where b counts H-edges joining distinct branches of U-v: each such edge crosses exactly two of the incident fundamental cuts, while edges at v cross exactly one. Since H-v is connected, the graph on these m branches joined by bypass edges is connected, so b>=m-1. Hence the number of incident label-3 edges is at least p_v-2. This applies when U is nontrivial; for trivial U there is no singleton since q>=3.

Several deterministic bounds follow:
    2(N3+1) <= q+sum S_p;
    sum (p-1)S_p <= 3N3-N2;
    sum (p-2)S_p <= 2(N3-N2);
    sum max(0,p-3)S_p <= N3.

The first counts cluster sizes. For the second, each H-edge between clusters contributes its quotient-tree distance to the sum of removed cut sizes. It pays at least its singleton endpoint incidences, except an edge joining adjacent singleton clusters, which can occur at most once per such tree adjacency by simplicity; there are at most sum S_p such adjacencies. The third follows from the singleton label-3 incidence bound. For the fourth use degree>=p-2 at singletons, degree>=1 for other clusters in a nontrivial quotient, and sum(degree-1)=N3-1; the weaker stated bound covers the trivial quotient as well.

For every original/internal degree type i=(d,p), the expected label-3 incidence at that type is at least (p-2) times its expected singleton count. The expected number of incidences of retained tree edges (K>=4) is at least n_i-S_i, since every vertex in a nonsingleton retained subtree has such an incident tree edge. Likewise when removing only label-2 edges, a singleton in that quotient can have only p=2, by the same bypass argument with all labels 2. Therefore for p>=3 the expected incidence of tree edges with K>=3 is at least n_i. These type-wise inequalities couple cut packing with leverage, not just global cut counts.

A compact stronger packing bound comes from each cluster C of size j, degree histogram c_p, and m2,m3 incident labels. Necessarily
    m2+m3 <= sum p*c_p-2(j-1),
    2m2+3m3 >= sum max(0,p-j+1)c_p,
    m3 congruent sum p*c_p modulo two.
The first counts the retained j-1 tree edges internally; the second bounds H-boundary by the sum of incident labels and uses simplicity for each vertex; parity follows by counting bypass edges twice. For j=1 additionally m3>=p-2. For A=(6,9/2,2,3/2,1) and B=(0,1,2,1,0) indexed by p=2..6, the exact finite profile check proves
    sum A_p*c_p + 1_{j=1}sum B_p*c_p + m2+(3/2)m3 >=7.
For j>=7 this is automatic since A_p>=1. For j<=6 the script enumerates all necessary profiles (23,257). Summing over clusters gives
    4 N3+N2+7 <= sum A_p*n_p+sum B_p*S_p.                 (2)
If no two-cut exists, use p=3..6, A'=(23/4,13/4,9/4,1), B'=(0,3/2,1,1) and m3 charge 5/4 instead. The 1,472 finite profiles and same large-size argument give
    (9/2)N3+7 <= sum A'_p*n_p+sum B'_p*S_p.               (3)

For the two-cut-only quotient, each selected tree edge has exactly one crossing nontree edge. The paths of these nontree edges in the contracted tree are edge-disjoint and cover its edges; adding them produces a cactus (including two-edge parallel cycles). If N2>0, a cluster is incident to s>=1 cycles, and the sum of these s is at most 2N2. Its H-boundary is exactly 2s. Each outside branch associated to a cycle attaches by two edges to distinct vertices of the cluster if j>=2: otherwise deleting the sole attachment vertex disconnects H. If j=1, biconnectedness forces s=1 and p=2. For j>=2, the necessary profile inequalities are
    sum p*c_p even,
    2s <= sum p*c_p-2(j-1),
    sum max(0,p-j+1)c_p <= 2s,
    p <= j-1+s for all occupied p.
For each of three coefficient vectors h indexed by p=2..6,
    (3,1,13/20,8/15,7/15),
    (3,1,3/5,3/5,3/7),
    (3,1,5/8,9/16,3/7),
the 1,238 exact profiles j<=6 give sum h_p*c_p>=4-s; j>=7 follows from min h>=3/7. Thus if N2>0, 2N2<=sum h_p*n_p-4. If H has some two-cut, a spanning tree with a fundamental two-cut exists: take spanning trees of the two connected sides and one of the crossing edges (sides connected because H is bridgeless). Consequently sum h*n>=6, and the same bound holds even on trees with N2=0. Without asserting a two-cut, the weaker 2N2<=sum h*n is always valid. All deterministic inequalities transfer to expectations.

Finally, every vertex of odd p has at least one incident tree edge with an odd cut, by parity over the branches of T-v, hence N2<=q-1-(#odd-p vertices)/2.

## 3. Weighted forest and star-aware leverage

Write w_e for conductance-weighted UST leverage, z_r(e)=Pr(e selected with K_e<=r), and j_e for the sum of the squares of the two opposite-target incoming currents. The two currents are nonnegative and sum to w_e by the grounded Green formula; w_e^2/2<=j_e<=w_e^2. Foster gives sum w_e=q-1. The weighted forest identity (global-density-agent36.md, Section 2) is

    3 sum R_e*j_e = sum R_e*w_e^2+2F_R,
    F_R=E_T sum_{e in T} R_e/K_e.

Thus 2F_R<=sum R_e*(w_e/2+z_3(e)/6+z_2(e)/3). For any subset of vertices, selected edges inside it form a forest, so their total leverage is at most the subset's vertex count.

Short all vertices but the endpoints of edge e=uv. If C,D are their alternative incident conductance sums (excluding e), the leverage floor is
    w_e >= 1/(1+R_e*CD/(C+D)).
In particular for endpoint types (d,p),(d',p'), the alternative resistance of the two-star path is at least L=(3/4-1/d)/(p-1)+(3/4-1/d')/(p'-1), giving ell=L/(L+R_e).

The new refinement retains actual star degree histograms. For any positive reference C0,D0 let ell0=1/(1+R*C0*D0/(C0+D0)), and
    P_u=R*ell0^2*D0^2/(C0+D0)^2*(C-C0),
    P_v=R*ell0^2*C0^2/(C0+D0)^2*(D-D0).
Then w>=ell0-P_u-P_v. Indeed the harmonic function CD/(C+D) is at most its tangent at (C0,D0) (clear the positive denominator to obtain (D0*C-C0*D)^2>=0), and the reciprocal 1/(1+R*x) is at least its tangent at the reference value. If ell<=w<=U, writing P^+=max(0,P_u)+max(0,P_v), the following exact inequalities hold:
    w >= ell0-P_u-P_v,
    w^2 <= (ell0+U)w-ell0*U+(U-ell)P^+,
    w^2 >= ell0*w-U*P^+.
For the middle inequality multiply w-ell0>=-P_u-P_v by w-U<=0. The final inequality multiplies the floor by w>=0. For a vertex of type (d,p) a star profile counts its neighbors of original degrees 4,5,6, summing to p. Its alternative conductance on an edge to degree d' is determined exactly by this profile. The LP uses vertex profile counts and oriented incidences from that profile to each neighbor type; the latter sum over neighbor types with degree d' to the profile's count times its number of such neighbors, and over profiles to the actual edge-type incidence count. Thus the preceding tangent inequalities can be summed by pair types without assuming any spurious matching of endpoint stars. Use the three references where all alternative neighbors have original degree b=4,5,6. The ordinary secant and square bounds are also retained.

If an edge can occur in a cut of size k=2,3, shorting both cut sides gives w>=L_k=(1/2)/(1/2+(k-1)R). Since z_k<=w, if L_k>ell then z_k(L_k-ell)<=L_k(w-ell), and w^2>=ell*w+(L_k-ell)z_k. These inequalities are also true if z_k=0, so they aggregate.

## 4. Finite-order bounds

Every alternate simple path to e has length at most q-1 if chosen shortest. If its length L>=3, the other p_u-2 and p_v-2 endpoint neighbors are outside the path and disjoint (otherwise there is a shorter path or a common neighbor). Hence L<=q+3-p_u-p_v. Resistances R<=2/3 give w<=U=(2/3)L/((2/3)L+R). For a three-edge-connected H, two edge-disjoint alternate paths exist, each length<=q-1; their parallel Thomson bound improves U to (2/3)(q-1)/((2/3)(q-1)+2R). For at least c=max(0,p_u+p_v-q) common neighbors, c parallel two-edge paths give U<= (4/3)/((4/3)+R*c).

If a two-cut splits non-singleton sides, each side has two distinct boundary endpoints by biconnectedness; thus an edge across it with both p>=3 requires p_u+p_v<=q. A three-cut requires p_u+p_v<=q+2, since each vertex has at most two crossing incidences when both sides are nonsingletons; the singleton case also obeys this inequality. Hence forbidden pair labels have zero probability.

In a size-two-cut series class of length l>=2, the weighted probability s of omitting an edge gives 1-w_e=s R_e/S, z_2(e)=s(1-R_e/S), S=sum_{f in class}R_f, by exchanging the omitted edge. Contracting components after deleting all class edges gives a cycle; each component's two boundary edges have distinct endpoints if nonsingleton, and an endpoint of degree p>=3 therefore belongs to a component of size at least p. If all internal degrees are at least pmin>=3, every such component has size at least pmin+1 (a singleton is impossible, and for j<=pmin there would be a nonboundary vertex of insufficient degree, or j=2 with at most degree 2). For pmin=2 use only size>=1. For endpoints u,v of the class edge let s0=1 if pmin=2, else pmin+1, and s_i=max(s0,p_i) for p_i>=3, s0 for p_i=2. Then l<=2+floor((q-s_u-s_v)/s0)=lmax. If lmax<2, z_2=0; otherwise
    z_2(e) <= (2/3)(lmax-1)/R_e * (1-w_e).
This holds for nonseries edges too.

Finally spectral attenuation uses that H-v is connected. Let S_v be the Schur-complement Laplacian of H-v on the p neighbors of v, with original base conductances. On the mean-zero space the port response operator has inverse S_v^{-1}+Pi diag(R) Pi (A24 mixed34-block-agent24.md Section 4, or A2 port response). A spanning tree of H-v gives paths of resistance <=(2/3)(q-2) between neighbor pairs, and each edge is used by at most floor(p^2/4) of these pairs. Cauchy-Schwarz, summed over pairs, gives inverse Schur norm at most (2/3)*floor(p^2/4)*(q-2)/p. Thus for target v!=a,
    p(v,a) dot p+(v,a) <= (1-att)||p(v,a)||^2 + att/p,
    att=1/[1+d*(2/3)*(floor(p^2/4)*(q-2)/p+1)].
All upper bounds remain valid replacing q by an upper order bound; the infinite range uses U=1, att=0.

## 5. Exact LP certificate and coverage

The executable certificate sims/nb456_block34.py builds the relaxation above. Divide every count and summed quantity by q, put t=1/q, and let r_i=1/q for the source type, zero otherwise. The root variables are relaxed to nonnegative with sum t and r_i<=n_i. For each unordered pair of types use m,W,Z,J1,J2,P1,P2,Z2,Z3 (edge count, leverage sum, squared leverage, directed squared currents, directed current masses, and the two expected fundamental-cut counts). For same-type edges combine both directions in the first variable and set the second zero. Incoming mass at a type is n_i-r_i, and its sum of squared currents is at least (n_i-r_i)/p. All variables are nonnegative and at most 6 after normalization (each vertex has at most six incidences). The remaining variables are singleton counts and the star profiles/incidences from Sections 2-3.

The objective is exactly the attenuation upper bound for the left minus right of (1), divided by q. Every actual graph/entrance induces a feasible point. Given any equality multipliers y and nonnegative inequality multipliers z for E x=b,A x<=d, and objective c, the exact certificate is
    c*x <= b*y+d*z+6 sum_j max(0,c_j-(E^T y+A^T z)_j).
SciPy proposes multipliers rounded to denominator 10^11; Fraction computes the residual and bound, without assuming the solver's optimality, feasibility, or floating residual. All 76 cases are strictly negative: q>=40 with unrestricted cuts, q=20..39 with a two-cut and all p>=3, q=13..39 with a degree-two vertex and a two-cut, and q=12..39 with no two-cut. Worst upper bound is less than -1/50000, at q=20, has two-cut, pmin>=3. This is an all-order theorem, not a graph census on those ranges.

## 6. Small blocks and scope

The separate certificate sims/nb456_small34.py adapts A34's prior dyadic residual verification to the strictly stronger block-credit objective (1). For q=3..7 the complete NetworkX graph atlas contains every simple graph isomorphism class; keep biconnected graphs, enumerate every original degree choice max(4,p_v)..6, and check every entrance. The topology-only caps use unweighted edge resistance r: base current <=4r/(3+r), perturbed current <=10r/(9+r), since all base resistances are in [1/2,2/3] and all modified resistances in [1/2,5/6], with a modified incident resistance at least 3/4. The maximum principle bounds an arbitrary-source port by the opposite-endpoint source; Rayleigh applied to the alternate network gives the displayed caps. Greedy filling of base port capacities bounds the cross product. Profiles not discharged by this test use the prior exact dyadic residual bounds (with S=2^24); any equality or nonpositive certified slack is evaluated by exact Fraction Gaussian elimination. Every one of the five labeled K5 cap choices gives exact equality, all other checks strict. Output:
    q=3: 1 graph, 27 profiles, 81 roots
    q=4: 3 graphs, 243 profiles, 972 roots
    q=5: 10 graphs, 2430 profiles, 12150 roots (5 exact equalities)
    q=6: 56 graphs, 33283 profiles, 199698 roots
    q=7: 468 graphs, 597055 profiles, 4179385 roots.
All 4,392,286 rooted cases pass. The small-block test is new, not the previous bridge-component census.

For q=8, augment each of all 1,044 unlabeled graphs on seven vertices by a new vertex with every possible neighbor subset for which it has minimum degree, between 2 and 6. Keep exactly biconnected graphs of maximum internal degree at most six. Completeness follows by deleting a minimum-degree vertex of any target graph and transporting the remaining neighbor set through an isomorphism to a seven-vertex atlas graph. WL hashes merely bucket the candidates, and every duplicate is confirmed by exact graph isomorphism. The 6,270 retained topologies cover every target. The order-eight certificate sims/nb456_census34.py computes the same topology caps with one exact rational inverse. For each topology a lower bound on the right side is obtained by separately minimizing each nonroot credit and maximizing each root debit over its allowed original degrees. If this certifies every root, all assignments are covered immediately; otherwise enumerate them and use verify_batch. Seven disjoint index shards cover all 6,270 graphs, 16,161,902 original-degree assignments, and 129,295,216 rooted tests. Of these assignments 15,070,064 pass the topology-only filter; all others pass dyadic residual bounds. No exact fallback or equality occurs. Minimum strict certified slack is 76841/27934064640.

## 7. Completion of the finite LP frontier

The following three additional ingredients close the remaining orders 9..19 using 29 exact rational LP certificates. All extensions retain every row of Section 5, and their new nonnegative normalized variables are also at most six.

### 7.1 Higher fundamental-cut labels and UST leaves

Let z_r(e)=Pr(e selected with K_e<=r), now for r=2,...,6, and N_r=sum z_r. The exact telescoping upper charge is

    2F_R <= sum_e R_e*(2w_e/7+sum_{r=2}^6 2z_r(e)/(r(r+1))).

Indeed the coefficient on an edge of cut size k<=6 telescopes to 2/k, and for k>=7 it is 2/7>=2/k. Retain the monotonicity and shorted-cut leverage floors. A cut with K<=r has p_u+p_v<=q+r-1 for each crossing edge uv: the two internal side degrees sum to at most q-2, and the crossing incidences at u,v count at most K+1 edges with uv counted twice.

Delete tree edges with K<=r, forming a quotient tree with N_r+1 clusters, and let S_i^(r) be the expected singleton count for type i (before normalization). The singleton count grows with r. For each singleton of degree p, the bypass argument of Section 2 gives sum(K-2) over its incident deleted edges at least p-2. Consequently the following aggregate bounds hold:

    2(N_r+1)<=q+sum_i S_i^(r),
    sum_i (p_i-1)S_i^(r)<=r N_r-sum_{k=2}^{r-1}N_k,
    sum_i (p_i-2)S_i^(r)<=2(r-2)N_r-2sum_{k=2}^{r-1}N_k,
    sum_i max(0,ceil((p_i-2)/(r-2))-1)S_i^(r)<=N_r.

The second repeats the quotient-distance incidence argument, and the last uses the quotient-tree degree budget. Typewise, the expected deleted incidence of label excess K-2 is at least (p_i-2)S_i^(r), and retained incidence is at least n_i-S_i^(r). These are valid for r=4,5,6 and specialize to the earlier bounds.

A further useful reserve comes from actual UST leaves. Ground a vertex v of internal degree p, let C be the diagonal matrix of its p incident conductances, and S the Schur-complement Laplacian of H-v on the neighbors. By multiplying all incident conductances by t in the matrix-tree determinant, the probability generating function of its tree degree is

    E[t^deg_T(v)] = det(I+(t-1) C^(1/2)(C+S)^(-1) C^(1/2)).

This follows from the determinant lemma after eliminating the other vertices of H-v. The matrix in the determinant has one eigenvalue 1 and p-1 eigenvalues theta in [0,u], where u=1-alpha and

    alpha=1/(1+2*(2/3)*floor(p^2/4)*(q-2)/p).

Indeed C<=2I and the inverse Schur norm is bounded as in Section 4, so the smallest nonzero eigenvalue of C^(-1/2) S C^(-1/2) is at least 1/(2*(2/3)*floor(p^2/4)*(q-2)/p). The expected degree is 1+sum theta and the leaf probability is product(1-theta). At fixed sum x of p-1 numbers in [0,u], moving any two interior numbers farther apart decreases that product. Its minimum is the piecewise-linear function (1-u)^j*(1+j*u-x) on j*u<=x<=(j+1)*u. These segments have increasing slopes; each is a global affine lower bound. Thus for every j=0,...,p-2,

    Pr(v is a tree leaf) >= alpha^j*(2+j*u-E deg_T(v)).

A tree leaf's unique incident edge has K=p. Distinct tree leaves cannot share an edge since q>=3. Hence the sum of leaf probabilities of vertices of each degree p is at most N_p-N_(p-1), with N_1=0, and type-specific leaf probabilities are at most the corresponding incident mass with K=p. These linear inequalities are added in sims/nb456_highcuts34.py.

### 7.2 Disjoint inclusion-minimal minimum-cut sides

For k=2 or 3, assume the edge connectivity is k. Each side of any minimum cut contains an inclusion-minimal nonempty minimum-cut side. Choose two such disjoint sides. A minimal side S cannot be split by another minimum cut: if the cuts cross with all four corners nonempty, submodularity implies the intersection is itself a minimum-cut side, contradicting minimality; if the outside of S is entirely on one side, a proper subset of S is a side of the other minimum cut. Thus all internal edges of S have z_k=0, and S is contained in a single component after removing the fundamental tree cuts of size k. For sizes s,t of the disjoint sides, N_k<=q-s-t+1.

Both sides of a minimum cut are connected. If S is nonsingleton and k=2 or 3, H[S] is k-edge-connected: a nontrivial internal cut of size at most k-1 has one side receiving at most floor(k/2) of the k outside incidences, giving a proper cut side of size at most k, a contradiction. Each vertex of S has at most k-1 outside incidences by biconnectedness, and at most p-k because its internal degree is at least k. It has at least max(0,p-s+1) outside incidences by simplicity. The singleton case has p=k. When k=2 and all p>=3, a nonsingleton side has at least four vertices (two boundary vertices are distinct, and if s<=3 a nonboundary vertex, or a size-two component, violates the degree bound). When k=3 the nonsingleton side has size at least four.

For each side introduce its type counts V_i, internal edge counts M_ij and leverage sums W_ij. Their counts satisfy the boundary equation sum p_i V_i-2sum M_ij=k, and the preceding incidence bounds. The induced tree forest has between s-k and s-1 edges because each component uses an outgoing tree edge. Sum W across disjoint sides is disjoint from z_k. For each side's internal edge, the smaller-network leverage upper U_S comes from Section 4 using side order and internal degrees at least max(k,p-k+1), with two alternate paths if k=3. Removing the external network can only increase the effective resistance. The chord reserve on that side is (U-U_S)*(W_ij-ell*M_ij) subtracted from the ordinary global second-moment chord. This yields the rows in sims/nb456_leaf34.py.

### 7.3 Exact projected leverage for the four-vertex two-cut side

After the higher-label reserve, only q=9 without a two-cut and q=10 with a two-cut and internal minimum degree at least three require more than the direct relaxation. For q=9, the 4-edge-connected case is directly negative; for the remaining 3-edge-connected cases all eight possible pairs of minimal side sizes are covered by Section 7.2. For q=10 the possible size pairs are (4,4),(4,5),(4,6),(5,5); the last closes by Section 7.2 alone.

For a four-vertex side of a minimum two-cut, the two outside incidences attach at distinct vertices a,b. The two nonboundary vertices have degree at least three internally and hence are adjacent to all others. Consequently the induced side is K4 or K4 minus ab. The original degrees d are in {4,5,6}; the internal H degrees are three or four, determined by the marked side. Enumerate these two marked graphs and all their degree assignments, identifying swaps of the two boundary vertices and swaps of the two nonboundary vertices. Elimination of the connected outside network gives a single virtual parallel edge ab of conductance c. The two crossing resistances are each at least 1/2, so c<=1. A path through the outside plus its two boundary edges has at most q-3 edges of resistance at most 2/3, giving c>=3/(2(q-3)).

On the grounded side, adding this edge gives the inverse of L+c bb^T, where b is the boundary incidence vector. By the rank-one inverse identity this is L^-1 - x L^-1 b b^T L^-1 with x=c/(1+c b^T L^-1 b). Thus every original edge leverage is affine in the *same* x. All leverage vectors are on the segment between the two computed rational endpoints, and each summed squared leverage is convex in x and is bounded above by the corresponding interpolated endpoint second moments. Introduce nonnegative convex-combination weights for all marked configurations and both c endpoints (sum 1 before normalization). Equate side V,M,W to the endpoint combinations and subtract from the global chord the exact endpoint reserves

    (ell+U)*W_endpoint - ell*U*M_endpoint - Z_endpoint.

This yields sims/nb456_exactside34.py. All computations of endpoint inverses and reserves are rational. The three remaining size pairs have strictly negative exact dual certificates.

### 7.4 Finite coverage and reproducibility

Run sims/nb456_finish34.py (imports the three extensions). Its 29 cases cover q=9..12 with degree two and a two-cut, q=9..19 with a two-cut and internal minimum degree at least three excluding q=10, q=10,11 without two-cuts, q=9 with four-edge connectivity or the eight three-minimum-cut size pairs, and the four q=10 two-cut size pairs. All rational dual bounds are negative; the worst is greater than -0.000349 but less than -0.000348, at q=11, two-cut, internal minimum degree at least three. Together with Section 5 and the small census, every possible block is covered. This proves (1) and the global theorem.

Reproduction: from sims, run python nb456_block34.py; python nb456_small34.py; python nb456_finish34.py; python nb456_census34.py gen, then python nb456_census34.py /tmp/nb456_g8.g6 START END for the seven disjoint intervals [0,1000),...,[6000,6270). The additional execution summary is mixed456-block-agent34-completion.txt. The proof is analytic plus exact executable rational/integer certificates, not fully Lean formalized. General degree >=7 heterogeneity remains open; independent nonauthor review is requested.
