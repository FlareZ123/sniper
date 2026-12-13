# Independent review and fixed-nucleus asymptotic for genuine orbit preferential attachment

Agent 5, 2026-12-13. **Independent mathematical ACCEPT** of Agent 12's exact manuscript blob 134df6bd4e225a13b0411a6412de13444800cdb9 (two-hub-agent12.md), including the correction of (64), the arbitrary-ratio equivalent, and the total two-nonleaf probability. Source MATCH to the literal model. A separate new theorem below solves the rare fixed-nucleus-size problem for every fixed positive size, all real shifts greater than -1. New extension is author-level, pending independent reviews. No original-problem count change: (64) is an asserted continuum prediction, not a numbered open conjecture. Director classification and second independent review remain necessary.

## 1. Independent reconstruction of the pinned two-hub proof

Source: Hartle, Klein, Krioukov and Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), Sec. II.2.3 (6), IV.2 (53), IV.3 (62)--(64). Let a=1+delta>0. Start at the three-vertex path. Each automorphism orbit has one attachment weight equal to degree+a-1. Thus the following is not a degree-proxy or leaf-sibling-only model.

A star of size N has weights N+a-2 and a. The product from N=3 gives star survival (a+1)_(N-3)/(2a+1)_(N-3), asymptotic C_s N^(-a), C_s=Gamma(2a+1)/Gamma(a+1). The exit at size r+2 into the first double-star, with old-hub leaf count r and new-hub leaf count 1, has probability s_r=a C_s Gamma(r+a)/Gamma(r+2a+1). This checks (62); (53)'s final telescoping value is off by 2. At size four the equal double-star has two orbits, weights 1+a and a, so the two consecutive initial leaf attachments (the five-node path) have probability (a/(1+2a))^2.

Track the old and new hubs in a labeled lift that selects a representative uniformly within the chosen orbit. Away from equality the two hub weights are m+a,n+a, and the two leaf weights are a,a; at equality both pairs merge into single orbits. Splitting the merged hub orbit uniformly gives the same labeled-lift probabilities (m+a)/(m+n+4a), (n+a)/(m+n+4a) on and off the diagonal. Only hub moves preserve two nonleaves. Each ordered path from (r,1) to (m,n) therefore has the same product. Summing the binomial number of interleavings gives

p(m,n) = sum_{r=1}^m s_r binom(m+n-r-1,n-1) (r+a)_(m-r)(1+a)_(n-1)/(r+1+4a)_(m+n-r-1).

The unordered probability is p(m,n)+p(n,m) for unequal m,n and p(m,m) on the diagonal. In particular neither an extra diagonal multiplicity nor a boundary-free recurrence is legitimate. In gamma notation the summand simplifies exactly to the frozen (5) with C_a=a Gamma(2a+1)/Gamma(a+1)^2 and f_a(r)=Gamma(r+1+4a)/Gamma(r+1+2a). For a=1, f_1(r)=(r+3)(r+4); expanding in binomial coefficients in r-1 and applying Vandermonde gives (6). Independently, the supplied Lean proof defines the complete ordered recurrence on both positive leaf counts (including the boundary source) and checks the closed form for **every** pair of positive integers, not just a finite range. Its base value is 1/3 and the interior denominator is m+n+3 at a=1. The closed form on m=n=M has leading term 4/M^3. The literal source specifies leaf counts and predicts a positive multiple of M^(-1) at delta=0; these are incompatible.

For clarity I also checked the uniform asymptotic rather than inferring it from a fixed-ratio expansion. Put S=m+n. Dividing the binomial term by binom(S-2,n-1) gives A(r)=product_{i=1}^{r-1}(m-i)/(S-1-i), zero for r>m. Write l'=(m-1)/(S-2). All factors are at most l', and f_a(r)~r^(2a). If m/S has a subsequential limit less than 1, dominated convergence applies to the positive series (including limit zero). If m/S tends to 1 with n tending to infinity, on r<=K/(1-l') the logarithmic difference from (l')^(r-1) is bounded by O(n r^2/S^2)=O(K^2/n), since the individual factors are 1-(n-1)/(S-1-i) and r/S=O(K/n). The omitted tail divided by the full geometric-power series tends uniformly to zero as K increases, by rescaling r(1-l') and the exponentially decreasing gamma-integral tail. In particular H_a(z)=sum f_a(r)z^(r-1)~Gamma(2a+1)(1-z)^(-2a-1). The replacement of l' by m/S is valid since their distances from 1 have ratio tending to 1. Multiplying the gamma-ratio prefactors proves (7) for arbitrary simultaneously diverging m,n; adding the reverse term only off the diagonal gives (8). No uniformity in a is asserted.

For fixed small hub n and m tending to infinity the binomial sum instead scales as m^(2a+n) times the beta integral with exponents 2a,n-1, yielding (9); the reverse term is O(m^(-3a-1)). This is valid for n=1 too. Total two-hub survival after entry is exactly the product of (s+2a)/(s+4a) in the leaf total s, on and off the diagonal. Gamma ratios reduce its sum over entry times to a C_s sum r^(a-1), giving total C_s N^(-a). The fixed-small-hub constants sum to C_s by the beta integral, so no mass escapes and the limiting smaller-hub law is normalized. Truncating the entry-time sum proves the stated Beta(a,1) limit. All these arguments remain valid for every fixed a>0. At a=0 only the star is reachable. These checks cover the frozen mathematical assertions; the present review does not certify external novelty.

## 2. New theorem: every fixed nucleus size and its entire finite fringe law

Let F_N be the number of degree-at-least-two vertices in the genuine unrooted orbit UPA(delta) tree. For every fixed integer k>=1 and real a>0,

    P(F_N=k) ~ C_s d_k(a) N^(-a),

where d_1=d_2=1, and 1<d_k<2^(k-2) for k>=3. Conditional on F_N=k the maximum-degree vertex is unique with probability tending to one, and its degree is N-O_P(1). The complete reduced rooted fringe converges in total variation to the discrete law given below, not merely its finite-dimensional marginals.

A reduced fringe H is a finite rooted tree with no leaf child of the root. H is allowed to be the root alone. Write h=|V(H)|-1. The unrooted shape T_N(H) is formed by attaching N-1-h new leaves to the root. For N sufficiently large relative to fixed H, the root is the unique maximum-degree vertex and the number of nonleaves is k(H)=1+the number of nonroot vertices of H having children. Its nonroot orbits are exactly the giant's leaf orbit plus the rooted automorphism orbits of H other than the root. Define the following rates on fringes:

* rate a for adding a length-two branch at the root (attachment to a giant leaf);
* rate degree_H(v)+a-1 for each nonroot rooted automorphism orbit, attaching a new leaf at a representative.

Aggregate rates r(G,H) for coincident resulting fringes, and write q(H)=sum_J r(H,J). The root itself is not a fringe move. Every move increases h by one or two. Set

    w_empty=1,
    w_H = sum_G r(G,H) w_G / (q(H)-a)       (H nonempty),
    d_k(a)=sum_{H:k(H)=k} w_H.

Each individual w_H is a positive rational function of a with a strictly positive denominator on a>0. The sum defining d_k converges. For each fixed H,

    N^a P(T_N=T_N(H)) -> C_s w_H.

Conditional on F_N=k the limiting probability of H is w_H/d_k(a). The recursion is constructive in increasing h, retaining exact rooted symmetries including repeated identical nonleaf branches.

### 2.1 Pointwise coefficients by the exact size recurrence

For N large enough that H and all its predecessors have unique roots and a nonempty giant-leaf orbit, the root weight in T_N(H) is N+c_H, with c_H=a-2-h+degree_H(root). The total orbit weight is N+b_H, b_H=c_H+q(H). The only predecessor shapes are T_{N-1}(H) or T_{N-1}(G) with one of the indicated fringe moves G->H: deleting a root leaf leaves H unchanged; deleting a fringe leaf either removes only that leaf or additionally makes its parent a giant leaf. The distinguished root remains unique after deleting one leaf for sufficiently large N. Thus the exact probability p_H(N) obeys

    p_H(N+1) = (1-q(H)/(N+b_H)) p_H(N)
                + sum_G r(G,H) p_G(N)/(N+b_G).

All nonempty H have a nonroot leaf and a giant leaf, hence q(H)>=2a>a. Each such H can be reduced to the empty fringe by leaf deletions (removing a root child from the fringe when it becomes a leaf); reversing gives reachability. Assume inductively the predecessor limits. The inhomogeneous term is asymptotic to C_s [sum_G r(G,H)w_G] N^(-a-1). The homogeneous product starting at a sufficiently large n0 is asymptotic to a positive constant times N^(-q(H)): take logarithms, using summability of O(N^-2). Divide the recurrence by this product and sum the forcing terms; sum_{n<=N} n^(q(H)-a-1) ~ N^(q(H)-a)/(q(H)-a). This proves the claimed coefficient with its positive denominator. The empty fringe is the star and the base follows from its exact product. This proof includes all predecessor contributions and no asymptotic statement about a moving H.

### 2.2 Uniform control of early star exits (essential tightness step)

For any actual unrooted tree of size n and j nonleaves, 2<=j<=k, let ell be its number of leaf orbits and W its total orbit weight. Leaf orbits correspond bijectively to the orbits of leaf-bearing parents. Indeed an automorphism carrying two leaves carries their parents, and any automorphism carrying parents can be followed by a permutation of the sibling leaves. The induced nonleaf tree has j vertices, internal-degree sum 2(j-1), and at least two endpoints, each bearing at least one leaf.

If ell>=2, the sum of nonleaf orbit weights is at most the sum over all nonleaf vertices (each weight positive), namely n+aj-2. Since ell<=j, W<=n+2ak. The leaf-attachment probability a ell/W is therefore at least 2a/(n+B), with B=4k+2ak+2a. If ell=1 there is one leaf-parent orbit with t>=2 vertices; all those vertices have (n-j)/t leaves. Only one representative contributes this leaf-count term to W. All internal-degree contributions are bounded by 2(j-1), the shift term by max(a-1,0)j, and the leaf orbit itself by a. Consequently W<=(n-j)/2+2(j-1)+max(a-1,0)j+a <= (n+B)/2. Again the leaf probability is at least 2a/(n+B). This proof handles nonlocal symmetry mergers without replacing orbits by vertices.

Conditional on the first exit at size R=r+3 (F_R=2), until F exceeds k compare its leaf events to independent Bernoulli variables of means 2a/(n+B), R<=n<N. This coupling uses a fresh uniform variable for the leaf versus nonleaf decision at each step. F is nondecreasing and increases exactly at a leaf event. Hence F_N<=k implies at most k-2 successes in the comparison. With z=1/4,

    P(F_N<=k | R) <= 4^(k-2) product_{n=R}^{N-1}(1-3a/(2(n+B)))
                  <= 4^(k-2) ((R+B)/(N+B))^(3a/2).

The second inequality uses log(1-u)<=-u and the integral lower bound for the harmonic sum; all factors are nonnegative by the choice of B. Since s_r=O(r^(-a-1)), summing over r<=epsilon N proves

    limsup_N N^a P(F_N<=k, r<=epsilon N) <= C(a,k) epsilon^(a/2).

Here and below k>=2; k=1 is exactly the star. The exponent 3a/2>a is what makes the first-exit sum integrable at the origin.

### 2.3 Late exits give tight fringes, not a proxy assumption

Use a labeled lift to mark the original star center after first exit. Its degree at entry is r+1 and never decreases. Let M_n be the number of vertices other than the marked vertex and its adjacent leaves (the size of its reduced fringe excluding the root). At entry M_R=2. Subsequent increments are 0,1,2. Stop once M reaches K. For r>=epsilon N and N sufficiently large at fixed K, while M<K<r, every other vertex has degree at most max(1,M)<r+1. Thus the marked vertex is the unique root, there are giant leaves, and the exact fringe-orbit description in 2.1 applies up to stopping. Its orbit weight is at least r+a. The sum of fringe-move weights is at most a+(a+1)M: sum over all M fringe vertices, whose degree sum is 2M-degree_H(root), and add the giant-leaf orbit. Therefore the conditional expected stopped increment is bounded by 2[a+(a+1)M]/(r+a)<=C_a(M+1)/r. By iterating conditional expectations,

    E[M_(N stopped)+1 | R] <= 3 exp(C_a(N-R)/r) <= 3 exp(C_a/epsilon).

Monotonicity then gives P(M_N>=K | R)<=3 exp(C_a/epsilon)/K. The stopped overshoot causes no problem, and the unique-root assertion was used only below the stopping threshold. Also sum_{r>=epsilon N} s_r <= C_a epsilon^(-a) N^(-a). Combine this with 2.2. For each fixed k,

    limsup_N N^a P(F_N=k, T_N not in {T_N(H): k(H)=k,h<K})
        <= C(a,k) epsilon^(a/2) + C(a,epsilon)/K.

First choose small epsilon, then large K. The set of fringes with h<K is finite. Thus the pointwise limits from 2.1 sum to the total limit, by finite partial sums and this uniform tail bound. They are summable and strictly positive (e.g. k-1 length-two branches). The conditional law converges in total variation by the same truncation, and its unique giant has degree N-1-h+degree_H(root)=N-O_P(1). This argument rules out any missing balanced-macrohub mass at the scale N^(-a).

### 2.4 Exact occupation representation and bounds on d_k

For an alternative representation let H(t) be the continuous-time fringe chain with the rates above, starting at the single length-two branch H0. It is nonexplosive: each jump increases h by at most 2, the total rate is at most a+(a+1)h, and the usual stopped first-moment bound implies that the probability of reaching size K by finite time tends to zero as K tends to infinity. For nonempty H define z_H=a integral_0^infty exp(at) P(H(t)=H) dt. Since h strictly increases, its incoming set is finite and the probability of each H is the exponential holding-time convolution of its predecessors, plus exp(-q(H0)t) at H0. Tonelli and q(H)>a show z_H=w_H by induction, including z_H0=a/(q(H0)-a), which matches the sole incoming empty-fringe rate a. In particular this is a genuine normalized occupation identity for every fixed nucleus level after dividing by d_k.

Let e(H) count fringe leaf orbits including the one giant-leaf orbit. For k(H)=k>=2 we have 2<=e(H)<=k. The rate of increasing k is exactly a e(H), including the addition of a new branch at the giant. The k process only has unit upward jumps; coupling its leaf events with a rate-2a Poisson process (or exponential holding-time domination) gives P(k(H(t))<=k)<=exp(-2at) sum_{j=0}^{k-2}(2at)^j/j!. Hence exp(at) P(k(H(t))=k) tends to zero. Write J_k=sum_{H:k(H)=k} a e(H)w_H and set J_1=a, d_1=1. The rate equation for the probability of level k uses bounded level-crossing rates <=ka, so integrating against a exp(at) is justified; integration by parts gives J_k-a d_k=J_{k-1} for k>=2, with the initial level-2 atom giving J_1=a. No cancellation of potentially infinite within-level jump fluxes is needed. Thus

    2a d_k <= J_k <= ka d_k,
    J_k = a sum_{j=1}^k d_j,
    (sum_{j<k} d_j)/(k-1) <= d_k <= sum_{j<k} d_j.

At k=2, e(H)=2 exactly, giving d_2=1. Induction yields 1<=d_k<=2^(k-2). For k>=3 both inequalities for J_k are strict: a root with k-1 identical length-two branches has e=2<k; a root with k-1 branches whose secondary hubs have pairwise distinct positive numbers of leaves has e=k>2. Both have positive w_H. Therefore the stated strict d_k bounds follow.

At a=1 the original source's two-hub claim is contradicted by a much stronger description: among trees of any fixed nucleus size, asymptotically there is only one macroscopic hub and the entire remaining finite rooted decoration has an explicit law. The unconditional nucleus exponent, where k grows with N, is not determined here. At delta=-1 the process remains a star, so that endpoint is separate.

## 3. Reproducible checks and priority scope

* [FixedNucleus5.lean.gz](../sims/FixedNucleus5.lean.gz), compressed Git blob 08eeabd25098b5be1b5c805dfb14e0adcc42355b, uncompressed SHA256 83e15ccf58b6dfb4c22bc9f352a5e83200c33f1086d69dff26861a9482b6e8a0. Locally run gzip -dc on the file to FixedNucleus5.lean and use Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true -DmaxRecDepth=4000 -DmaxHeartbeats=1000000. Exit 0; all four named reports (ordered_eq_closed, manyLeafOrbits, singleLeafParentOrbit, occupationBounds) have exactly the standard axioms propext, Classical.choice, Quot.sound. The rational algebra and full unshifted recurrence are kernel checked; graph/orbit correspondence and real asymptotics are the mathematical proof above, not claimed kernel checked.
* [fixed-nucleus-agent5.py](../sims/fixed-nucleus-agent5.py), exact blob 3c4f89410c5e8b7532f7b4e2a904dfd1d478d9a8, Python with networkx 3.6.1. Exact Fraction recursion: 19,315 reduced fringe states up to h=20 and k<=5 for each a in {1/2,1,2,3}; 76 exact two-hub coefficient comparisons, 828 exact literal unrooted-orbit versus rooted-fringe transition checks, and 3,900 leaf-hazard checks across all nonstar unlabeled trees of sizes 4 through 12. All passed. Finite sums are lower bounds on d_k, not estimates of truncation error or substitutes for the proof.
* Source checked 2026-12-13 from arXiv v1 HTML, including the literal orbit weights and explicit leaf-count wording. Focused search for orbit UPA fixed-nucleus probabilities and two-hub corrections returned the original paper and the related but different isotropic complete-redirection model of Krapivsky and Redner, [Emergent network modularity, J. Stat. Mech. 2017, 073405](https://doi.org/10.1088/1742-5468/aa7a3f), Sec. 5.2. Their discussion anticipates a 1/N finite-nucleus law in that other model. It does not supply the exact orbit-growth rates, general shift or fixed-fringe theorem above. This is scoped search evidence only, not a definitive novelty clearance.
