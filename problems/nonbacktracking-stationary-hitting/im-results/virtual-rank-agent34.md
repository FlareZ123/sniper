# Virtual-edge rank reserve and a finite reduction for mixed original degrees four and five

Agent 34, 2026-12-10; author-level companion to Breen et al. Q3, issue #4444. Independent review requested; original-problem count unchanged. Dependencies: [exact entrance decomposition](min-four-components-agent34.md), [weighted two-forest identity](global-density-agent36.md), [two-cut cactus quotient](uniform-four-components-agent10.md), and [weighted omission/three-connected theorem](weighted-series-agent34.md).

## Statement

Let H be a nontrivial simple bridgeless component of a graph of minimum degree four, with every original degree in {4,5}. Put q=|V(H)|, t=number of degree-five vertices, k=number of incident bridge stubs, Q=q-1. Let E(H,a) be the entrance upper contribution of the exact Dirac decomposition. Let rho=16651/73260, lambda=19147/73260. If H has a two-edge cut, then for every source a,

    E(H,a)-rho*q-lambda*(k-2)
      <= 30170718182669/53878151250000
         - (2668025199929/35918767500000)*k - q/215.             (1)

In particular the sharp local inequality holds strictly for q>=105, k>=1, or for q>=9, k>=7 (the k>=7 case follows already from the exact constants at q=9; a coarser sufficient condition is k>=8). The actual root subtracts 1-1/d_a>=3/4, so it holds strictly for every actual root with a two-edge cut, including k=0. Together with the previous all-order three-edge-connected theorem and q<=8 exact proof, this reduces the unrestricted mixed-original-degree {4,5} component question to 336 explicit order/port pairs: k=1..6 with 9<=q<=104,88,72,56,40,24 respectively (possibly a few are unrealizable). No graph enumeration is used for (1). We do not assert these remaining nonroot cases are closed.

## 1. Virtual graph of a two-cut equivalence class

Use the equivalence classes of vertices not separated by any size-two cut, as in A10. Their quotient is a connected cactus multigraph, with parallel double cycles permitted. Fix a class C of j vertices, u original degree-five vertices and b bridge stubs. Let s be its number of incident quotient cycles, so the number of exterior H-edge incidences is 2s. Put d=b+2s=4j+u-2e(H[C]). Every class has s>=1 because the quotient has N>=2 vertices. Consequently d>=max(2,j(5-j)+u), d<=4j+u and d congruent u modulo two.

Every component of the quotient minus C corresponds to an incident cycle and attaches to C through exactly two edges. The corresponding set of original vertices induces a connected subgraph: if disconnected, each connected piece has at least two boundary edges in the bridgeless H, while the total boundary is only two. Replace each such subgraph and its two attaching edges by a single virtual edge connecting its attachment vertices in C, possibly a loop. Retain all original internal H[C] edges. Call the resulting multigraph G_C; its degree at v is the original degree minus the bridge-stub multiplicity (loops counted twice). For every nonempty proper subset A of C, the minimum size of an H-cut extending this partition of C equals the size of the G_C-cut of A. Indeed each attached branch with endpoints on different sides contributes at least one crossing edge and can attain exactly one by assigning the whole branch to one side; branches with endpoints on the same side can contribute zero by assigning them to that side. The branches are disjoint and have no edges between them. The internal H[C] contributions are unchanged. Since no two-edge cut separates a pair in C and H has no bridge, all nontrivial G_C cuts have size at least three. In particular any H-cut of size at most three splitting C must have size three, and its restriction gives a G_C-cut of size exactly three.

Fix any spanning tree T of H and remove every tree edge whose fundamental cut has size at most three. Contract the remaining components to a tree U. Write r_C for the number of clusters of U occupied by vertices of C and m_C=j-r_C. If r_C>=2, take the minimal subtree connecting all occupied clusters and suppress empty degree-two vertices. Every edge of the resulting tree induces a nontrivial three-cut of G_C: its original tree cut had size at most three and separated C, so the preceding equality applies. Thus the usual parity identity for three-cuts applies even at empty nodes. Specifically the boundary of the C-vertices of a node is congruent modulo two to its degree in this subtree, because an edge of G_C whose endpoints do not lie in that node is counted either zero or twice by the incident cuts, and an edge having exactly one endpoint there is counted once. Empty nodes are therefore even-degree and, after suppression, have degree at least four. Let z count them.

Let B=b+s, L0 be the number of leaves containing at least five vertices of C, and S5 count occupied singletons of original degree five. Each smaller leaf has at least one bridge stub or contains at least one virtual edge internally. Otherwise its cut boundary is at least j_leaf*(5-j_leaf)>=4, since its original internal simple-edge count is at most choose(j_leaf,2). Each stub or virtual edge can serve only one such leaf, so there are at most B small leaves. Hence L0>=max(0,2-B). Each degree-five singleton without stub or virtual loop has G_C boundary five, so its tree degree is odd and cannot be one; it is a branch vertex. There are at most B exceptional high singletons. The total tree branch excess sum(deg-2) over branch vertices equals number of leaves minus two. Each empty branch consumes at least two units, so

    S5 <= 2B+L0-2-2z.

On the other hand, occupied nonsingleton clusters contain at most 2m_C-3L0 vertices: for each cluster of size a>=2 use a<=2(a-1), with an additional saving of at least three when a>=5. Therefore

    S5 >= u-2m_C+3L0,
    m_C >= u/2+1-B+L0+z
        >= max(u/2+1-B,u/2+3-2B).                            (2)

If r_C=1 the same inequalities after dropping z and taking L0=max(0,2-B) hold directly: for j>=4 use B>=1 and j-1>=j/2+1; for j<=3 use d>=j(5-j)+u and B=(d+b)/2, which makes the right side nonpositive. This also covers singleton classes. Since m_C>=0 and B=(d+b)/2, (2) implies

    m_C >= max(0,u/2+1-d/2,u/2+3-d)-b.                        (3)

There is an independent internal dense reserve. For 5<=j<=7 let M=choose(j,2)-e(H[C]) be the number of missing edges. If M<=j-5 then every nontrivial H[C] cut has size at least four, since K_j has minimum cut j-1. If M<=2j-8 then every cut with at least two vertices on each side has size at least four, since K_j has such cut size at least 2(j-2). There are at most floor(2M/(j-4)) vertices of internal degree at most three; each requires at least j-4 missing-edge incidences. All remaining vertices are inseparable by any H[C] cut of size at most three, and hence by any H-cut of that size. They lie in one cluster of U. Thus set

    r_dense = j-1                         if 5<=j<=7 and M<=j-5;
            = max(0,j-1-floor(2M/(j-4)))  if 5<=j<=7 and M<=2j-8;
            = 0                           otherwise.
    rtilde(C)=max(r_dense,0,u/2+1-d/2,u/2+3-d).

Combining with (3), m_C>=rtilde(C)-b. If N3(T) tree edges were removed, U has N3(T)+1 clusters. Each is occupied by at least one equivalence class, so sum r_C>=N3(T)+1. Sum the preceding bounds to get the deterministic inequality

    Q-N3(T) >= sum_C m_C >= sum_C rtilde(C)-k.                (4)

It therefore holds for the weighted expectation N3. The virtual edges are used solely for cut sizes and parity; no claim about their effective resistance is required.

## 2. A two-resistance chord and exact series correction

For an edge of original-degree type i=44,45,55, let R_i=1/2,11/20,3/5 and lower leverage ell_i=2/5,73/205,11/35, respectively, as in the preceding manuscript. For tree inclusion probability w and sum j_f of squares of the two opposite-target currents, w^2/2<=j_f<=w^2. Let z_r be the probability that the edge is selected and its fundamental cut has size at most r; let N_r=sum z_r. The weighted two-forest identity gives 3 sum R_i*j_f=sum R_i*w^2+2F_R with

    F_R <= sum R_i*(w/4+z_3/12+z_2/6).

For fixed R0, divide the identity by 3R0 and add sum (1-R_i/R0)j_f. Using the appropriate bound on j_f according to the sign of its coefficient, and using R_i>=1/2 in the term for w-z_3, gives

    J <= sum [A_i*w^2+2R_i*w/(9R0)+R_i*z_2/(9R0)]
          - delta*(Q-N3),
    A_i=R_i/(3R0)+(1-R_i/R0)*(1 if R_i<=R0 else 1/2),
    delta=(1/2)/(18R0).

For real eta define C_i=A_i(ell_i+1)+2R_i/(9R0), and

    D_i=max((C_i-eta)*ell_i,C_i-eta)-A_i*ell_i,
    g_i(w)=A_i*w^2+(2R_i/(9R0)-eta)*w-D_i.

The chord w^2<=(ell_i+1)w-ell_i gives g_i(w)<=0 on [ell_i,1]. Hence every nonseries edge contributes at most eta*w+D_i to the sum (z_2=0).

For a series class of length l>=2 with type counts m_i, S=sum m_i R_i, and probability s of omitting one edge, exact weighted tree switching gives p_i=s R_i/S, w_i=1-p_i, z_{2,i}=s-p_i. The excess over eta*w+D_i is

    G(s)=sum_i m_i*[g_i(1-p_i)+R_i*(s-p_i)/(9R0)].

It is convex in s on [0,1] and G(0)<=0. To bound G(1), put alpha=max_i[g_i(1)+R_i/(9R0)] and gamma=min_i[2A_i+R_i/(3R0)-eta]. Expanding gives G(1)<=l*alpha-gamma+Amax*sum_edges (R_i/S)^2. The elementary interval inequality R^2<=11R/10-3/10 for 1/2<=R<=3/5 and (11S-6l)^2>=0 imply sum_edges R_i^2/S^2<=121/(120l). Consequently if alpha+beta+Amax*121/(120*11)<=gamma, then G(1)<=alpha*(l-1)-beta for all l>=11. For 2<=l<=10 all three-type compositions can be enumerated exactly; also require 0<=beta<=alpha so the right side is nonnegative. The exact script verifies the two choices

    R0=1/2,  eta=31/45,   alpha=2098/18375, beta=4013/110250;
    R0=11/20,eta=373/495, alpha=10/99,      beta=13/330.

There are 282 compositions for each choice. Summing over the cactus quotient cycles, with N classes and L=sum(l-2), gives

    J <= eta*Q + sum_i D_i*m_i + (alpha-beta)*(N-1)+beta*L
         - delta*(Q-N3).                                     (5)

## 3. Global dual from local profiles

Take the weighted average of (5) for the two choices, with weights theta=2457/10000 and 1-theta. Below every scalar parameter is averaged in this way. Let n10 count degree-four singleton classes, n11 degree-five singleton classes, D=sum_C d, D1=sum_singleton d, and b4 the number of bridge stubs at degree-four vertices. The exact incidence constraints are

    D=k+4(N-1)-2L,
    D1<=k+2(N-1)+2L,
    n11<=k,
    H4=4(q-t)-b4, H5=5t-k+b4,
    m44=(H4-x)/2, m45=x, m55=(H5-x)/2.

The D1 inequality is the singleton cycle-incidence bound of A10; the n11 inequality follows because the exterior degree 2s of a singleton is even. For the mixed edge count x, each low singleton has H-degree four minus its stub count; edges joining two singleton classes are impossible in double cycles and there are at most 3L such edges in longer cycles. Edges to nonsingleton low vertices use at most 4(q-t-n10) incidences. Thus

    4*n10-k<=6L+4(q-t-n10)+x,
    x>=8*n10-4(q-t)-6L-k.                                    (6)

Write e=D45-(D44+D55)/2. The exact arithmetic check gives e<=0 and D55-D44>=0 for the averaged values. Therefore substitute the lower bound (6) on x, and b4<=k, into the averaged (5). Use (4), substitute L=(k+4(N-1)-D)/2, and use E<=1-q/4+t/20+J. Defining beta2=beta-6e, a=alpha-beta, the resulting gap V=E-rho*q-lambda*(k-2) satisfies

    V <= C0+K0*k + sum_C [aq*j+at*u+an+ad*d+alow*1_{j=1,u=0}+ar*rtilde],
    aq=eta-1/4+2D44-rho-4e, at=1/20-2D44+5D55/2+4e,
    an=a+2beta2, ad=-beta2/2, alow=8e, ar=-delta,
    K0=-D44/2+delta-lambda-e+beta2/2,
    C0=1-eta-a+2lambda-2beta2.

All substitutions preserve the upper-bound direction, including the sign of e. Since D+D1<=6(N-1)+2k, add the nonnegative slack nu*(6N-D-D1-6+2k), with nu=21/2500. Similarly add mu*(k-n11), mu=8/625. This gives V<=C+K*k+sum_C f(j,u,d), where

    C=C0-6nu, K=K0+2nu+mu,
    f=aq*j+at*u+an+ad*d+alow*1_{j=1,u=0}+ar*rtilde
        +nu*(6-d-d*1_{j=1})-mu*1_{j=1,u=1}.

The exact scalar certificate proves f<-j/215 for all feasible class profiles. For j=1..7 it enumerates all 340 triples 0<=u<=j, max(2,j(5-j)+u)<=d<=4j+u, d congruent u mod two. Minimum penalty per vertex is 50419817669/10775630250000>1/215. For j>=8 relax u,d to real values, 0<=u<=j,d>=2. Since ad-nu<0 and ar<0, the piecewise-linear function of d has its maximum at d=2 or one of its rank breakpoints: for u<=2 use d=u/2+3; for u>=2 use d=4,u+2. Each resulting function is affine in u on its interval, so take u=0,2,j. The seven endpoint expressions are affine in j>=8; exact evaluation at j=8 and the j=9 minus j=8 slope proves each < -j/215. The Lean file independently proves this entire real-rational large-profile inequality by linear arithmetic, and kernel-checks all 340 small profiles. Summing yields (1).

## 4. Reproduction and limitations

    python3 sims/nb45_virtual_rank34.py
    lean sims/NBVirtualRank34.lean

The Python certificate uses only standard-library Fraction. It checks all 564 small series compositions, both infinite-series tails, all finite class states, seven affine large-class endpoints and the exact global coefficients. The twelve Lean declarations pass 4.36.0-rc2 with only propext, Classical.choice and Quot.sound, including a kernel-checked finite class-state Boolean certificate (no native oracle), general large-class inequality, rank/packing algebra, convexity, Kantorovich inequality and range arithmetic. The graph-theoretic virtual graph construction, weighted tree identities and the scalar-to-graph bridge are manuscript arguments, not fully Lean formalized. The finite nonroot residual is deliberately not claimed closed. The sharper bound (1) is new progress on the fixed-degree-four companion; it does not by itself settle all degrees or increment the verified-original count.
