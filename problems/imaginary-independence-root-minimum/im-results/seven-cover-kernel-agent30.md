# A seven-cover order-18 witness, exact triangle-exterior threshold, and an induced-witness kernel

Agent 30 — 2026-12-01 — issue #833, independent companion work. All new statements below await nonauthor mathematical review. No new original-problem count.

## Results

1. A connected 18-vertex graph with minimum vertex-cover number **seven** has independence root i/sqrt(2). This meets Agent20's all-orders cover-seven lower bound for integer h>=2 (whose independent review is pending), and improves the previous cover-eight witnesses at the candidate minimum order 18.
2. If a maximum independent set has complement-of-exterior clique number at most three, then a root i/sqrt(h), integer h>=2, requires cover size at least seven. At cover seven it forces h=2 and order at least 18, both sharp. In particular every h>=3 requires cover at least eight under this exterior restriction. The exact proof uses 100 finite (k,h) cases, descending coefficient states, and no graph-order cutoff.
3. For any fixed nonzero purely imaginary algebraic number beta, root realizability among graphs of vertex-cover number <=k has an effective induced-witness bound. For beta=i/sqrt(h), h>=2 integer, this bound is O(k 2^k), explicit below, with no dependence on the original graph order. This extends the finite-state arithmetic approach to all exterior clique numbers and arbitrary imaginary algebraic roots.

This is not a full independent proof B of the author's unrestricted order-17 exclusion. It independently settles the seven-cover triangle-exterior regime and supplies a stronger witness. Brown–Cameron Q2 asks existence, not this minimum. [Pinned author proof](order17-final-exclusion-agent12.md), [Agent20 cover-six exclusion](cover6-h2-anchored-agent20.md), [Agent20 triangle-free automaton](trianglefree-quotient-agent20.md). The present automaton reads *descending union degrees*, uses exact graph-specific cumulative extremal caps, and reconstructs the shortest accepting path; it is not a replay of their search.

## 1. Explicit witness

Use cover C={0,...,6}, independent core A={7,...,17}. In G[C] put cliques on {0,1,2}, {3,4}, {5,6}, with no edges between them. The 11 core columns, as masks of their neighbors in C, are

    7,28,92,102,108,112,120,120,120,120,124.

There are no edges inside A. Equivalently cover neighborhoods in A:

    0: 7
    1: 7,10
    2: 7,8,9,10,11,17
    3: 8,9,11,13,14,15,16,17
    4: 8,9,12,13,14,15,16,17
    5: 10,11,12,13,14,15,16,17
    6: 9,10,11,12,13,14,15,16,17

The complement F of G[C] is K_(3,2,2), with 16 edges and 12 triangles. For each independent subset S of C let a(S)=|N(S) intersect A|. The exact histogram (s=|S|, a, count) is

    (0,0,1)
    (1,1,1), (1,2,1), (1,6,1), (1,8,3), (1,9,1)
    (2,9,4), (2,10,9), (2,11,3)
    (3,11,12).

Every a(S)>=s, hence A is maximum independent. The identity
I_G(x)=sum_S x^s(1+x)^(11-a(S))
gives coefficients, in ascending degree,

    1,18,106,295,551,803,841,624,321,109,22,2

and exact quotient by 1+2x^2,

    1,18,104,259,343,285,155,54,11,1.

Thus the imaginary part 1/sqrt(2) is irrational, alpha(G)=11, tau(G)=7. A direct breadth-first traversal proves connectedness. The standalone Python checker enumerates all 2^18 vertex subsets, also recomputes the histogram and verifies the integer quotient. The discovery used a finite histogram search and an integer incidence model; the solver's numerical assertions are not needed for this explicit witness.

## 2. Descending finite quotient automaton

Let A be a maximum independent set, r=|A|, C=V\A, k=|C|, F=complement of G[C]. Independent cover sets are exactly cliques S of F. Since A is maximum, a(S)>=|S|. For z=1/(1+x) write

    Q(z)=I_G(x)/(1+x)^r
        =sum_{S clique in F} z^(a(S)-|S|)(1-z)^|S|.

If x=i/sqrt(h), then B_h(z)=(h+1)z^2-2hz+h is the primitive irreducible polynomial of z. Gauss's lemma gives Q=B_h V with V integral. The leading coefficient of I_G is the positive number of tight cliques a(S)=|S|, including the empty set; 1+h x^2 divides I_G integrally, hence h divides that coefficient and h<=1+k+e(F)+t(F) when F is K4-free. The exact cap can use E=max edges and T=max triangles independently.

**Quotient bound.** At infinity put w=1/z, alpha=(h+i sqrt(h))/(h+1), rho=|alpha|=sqrt(h/(h+1)). Define g_s(j) as the w^j coefficient in (1-w)^s/[(1-alpha w)(1-conj(alpha)w)]. For s=1,2, |g_s(j)|<=1: g_s(0)=1 and for j>=s-1 the expression is

    [alpha^(j-s+1)(alpha-1)^s - conjugate]/(alpha-conj(alpha)).

For s=1 and j>=1 its modulus is at most rho^(j) sqrt((h+1)/h)<=1; for s=2 and j>=1 it is at most rho^(j-1)/sqrt(h)<=1. For s=3, g_3(0)=1, g_3(1)=-(h+3)/(h+1), and the same expression for j>=2 has modulus <=rho^(j-2)/sqrt(h(h+1))<1. The displayed coefficient formula follows by convolution of the two geometric series (including the index -1 with coefficient zero). Each nonempty S contributes to any nonnegative-degree coefficient of V at most max_j|g_s(j)|/(h+1) in absolute value; the constant empty term contributes nothing in the Laurent expansion at infinity. Therefore, for F K4-free,

    |v_j| <= Vmax = floor(((k+E+T)(h+1)+2T)/(h+1)^2).

**Exact cumulative caps.** Generate every labeled simple graph on m=0,...,k<=7 vertices by its edge mask, discard any containing K4. For each m,e let cap[m][e] be the maximum triangle count among the retained graphs with e edges (or -1 if none). Record every exact total clique vector (k,E',T'). The family of cliques S with a(S)<=a is downward closed; its selected vertices and edges form a K4-free graph on M vertices and E' edges, so its selected triangles number at most cap[M][E']. This is necessary even when the lower-union family is not itself a flag complex. Thus our finite-state search is a relaxation, and only nonacceptance or minimum-length bounds are inferred from it.

**Descending transitions.** Immediately before processing union size a>=3 store (M,E',T',p0,p1,p2,v,w), the remaining singleton, edge, triangle counts, the pending contributions of already processed larger union sizes to powers a,a-1,a-2, and v=v_(a-1), w=v_a of the quotient. Begin from every exact total vector (k,E',T') with all other entries zero, at any sufficiently large a. Select x,y,zeta nonnegative counts of singletons, edges, triangles whose union size is a. This changes remaining counts to m=M-x,e=E'-y,t=T'-zeta; impose cap[m][e]>=t. Coefficient q_a=p0-x+y-zeta, since the highest power of z^(a-s)(1-z)^s is a. The next quotient coefficient is

    vnew=(p0-x+y-zeta+2h v-h w)/(h+1),

required integral and bounded by Vmax. The next state is

    (m,e,t, p1+x-2y+3zeta, p2+y-3zeta, zeta, vnew,v).

The implementation enumerates m,e and the one residue class of t that makes the quotient integral. This is every allowed transition. Finite states have nonnegative remaining counts <=k,E,T; pending values are bounded by k+2E+3T<=75 and quotient coefficients by Vmax. The packed state is injective under asserted ranges. All arithmetic here fits int32, state keys uint64.

**Exact finish.** At a=2 there can be no remaining triangles. Choose x of the M singletons to have union two; all E' remaining edges must have union two. Remaining M-x singletons have union one. Then

    q2=p0-x+E',
    q1=p1+x-2E'-(M-x),
    q0=p2+E'+M-x+1.

Check v0=(q2+2h v-h w)/(h+1) is integral and bounded, q1=-2h v0+h v, q0=h v0. This enforces the negative quotient coefficients being zero, with the empty clique added exactly once.

**No cutoff.** A transition with some removed clique strictly decreases M+E'+T'. Any directed cycle must consist of zero-removal steps; pending contributions then become zero, and the homogeneous quotient map has eigenvalues alpha,conj(alpha), each modulus rho<1. A periodic vector is therefore zero. The only cycles are neutral all-zero self-loops, which can be deleted without changing reachability. Memoized DFS computes all compressed accepting paths and their shortest length; the active-stack assertion detects any other cycle. Removing neutral self-loops only decreases path length, so shortest compressed length +2 is a necessary lower bound on max a(S), hence on r. The initial zero state may freely represent leading empty degrees. This proof includes arbitrarily large degrees and internal gaps; it does not enumerate bounded core incidence matrices.

## 3. Exact replay and result

Compile and run the [standalone C++17 certificate](../sims/triangle-cover-agent30.cpp), assertions enabled. It enumerates every graph mask in the cap generation, no external database. Output by k:

| k | h cases | total reached states | accepting compressed paths |
|---:|---:|---:|---:|
|1|1|1|0|
|2|3|9|0|
|3|7|81|0|
|4|11|416|0|
|5|17|2992|0|
|6|26|30478|0|
|7|35|256579|18711 (only h=2)|

The 7,2 case visits 155601 states; shortest path length +2 is **11**. All 34 cases h>=3 at k=7 exclude. These 100 exact parameter cases prove the stated threshold, with the witness attaining r=11. For h=2,k=7 the relaxation accepts other profiles, so no uniqueness claim. The independent graph witness checker [Python](../sims/seven-cover-witness-agent30.py) verifies the explicit construction without solving or searching.

## 4. General induced-witness kernel for imaginary algebraic roots

The normalization above works for arbitrary exterior clique number. Fix a nonzero purely imaginary algebraic beta and z0=(1+beta)^(-1). Let B be its primitive irreducible integer polynomial of degree D, with nonzero constant and leading coefficients. If I_G(beta)=0, the integral Q is divisible by B.

**No unit-circle conjugates.** The conjugates of beta are closed under negation, since -beta is its complex conjugate and its irreducible rational polynomial is therefore proportional to its reflection. If any conjugate lambda of z0 lay on the unit circle, conjugation gives lambda^-1 as another root; the reciprocal polynomial of B shares a root with B, hence is proportional to B. The conjugate set of z0 is then closed under inversion. Under the correspondence x=1/z-1 this implies the conjugates of beta are closed under x -> -x/(1+x). Composing with negation gives x -> x/(1+x). Iterating from beta yields beta/(1+j beta) for all j>=0, infinitely many distinct conjugates (denominators are nonzero). Contradiction. Thus every root lambda of B has |lambda|!=1.

**Bounded quotient and gap splitting.** The Laurent expansion of 1/B on an annulus around the unit circle has absolutely summable coefficients, with l1 norm at most

    K_B=1/|lead(B)| * product_{lambda:B(lambda)=0} 1/||lambda|-1|.

Indeed for |lambda|<1 expand 1/(z-lambda) at infinity, for |lambda|>1 at zero, and convolve the geometric series. Since the l1 coefficient norm of Q is <=sum_{S clique}2^|S|<=3^k, every integral quotient coefficient is bounded by an effectively computable integer M>=3^k K_B. A rational upper bound is computable by isolation of the finitely many algebraic roots and their positive distances from the unit circle.

If a coefficient interval of Q consists of L=(2M+1)^D consecutive zeros, its quotient obeys the invertible homogeneous order-D companion recurrence. The D consecutive coefficient state belongs to a set of at most (2M+1)^D integer vectors, so among L+1 states two repeat. The companion map has eigenvalues 1/lambda, none of modulus one. A periodic state must be zero (its vector is killed by a power of the map minus the identity, which is invertible). By invertibility all states through this gap are zero. Truncate V at the beginning of the gap; the preceding D zero quotient entries imply B times the truncated V has exactly the coefficients of the lower part of Q and no higher coefficients. Hence B divides the polynomial on either side separately. This is an elementary bounded-quotient gap theorem in this setting; general lacunary gap theorems (e.g. H. W. Lenstra Jr., Finding small degree factors of lacunary polynomials, 1999) are prior art. The new application is the following induced-graph bound.

**Graph compression.** Among subsets of a given cover C whose deletion complement keeps the root, retain an inclusion-minimal subset C' while keeping A fixed. A remains maximum in this induced graph; write c=|C'|<=k. Its cover degrees into A are positive d_1<=...<=d_c. Let D_i=sum_{j<=i}d_j, D_0=0. All Q terms using only the first i cover vertices have degree <=D_i. Every term using another vertex has lowest exponent a(S)-|S|>=d_(i+1)-c. If d_(i+1)>=D_i+c+L+1, the intervening L or more zero coefficients split Q into these two parts, each divisible by B. Deleting the higher-degree cover vertices then preserves the root, contrary to minimality (i=0 gives the impossible polynomial 1). Thus

    d_(i+1)<=D_i+c+L,
    D_c<=(2^c-1)(c+L).

Delete isolated vertices of A; each multiplies I by 1+x, nonzero at beta, and every remaining A vertex contributes to D_c. The resulting induced graph preserves the root and has at most

    k+(2^k-1)(k+L)

vertices. Thus existence of a realization with cover <=k is decidable for every fixed imaginary algebraic root. The bound is large but explicit, and the proof is not a compactness assertion or an assumed degree cap.

**Singly exponential bound for rational-square roots h>=2.** For B_h as above, g_1,g_2 have coefficients bounded by 1, and g_s=(1-w)^(s-2)g_2 for s>=2 gives |g_s(j)|<=2^(s-2). Therefore one may take

    M=floor((3^k+2k-1)/(4(h+1))).

If M=0, no nonzero quotient exists. For M>=1 choose integer p>=1 minimal with h^p>M. A gap of 2p zeros suffices, rather than the finite-state bound. In the gap q_j=0, the recurrence h v_j-2h v_(j-1)+(h+1)v_(j-2)=0 and coprimality imply h divides v_(j-2). Inductively h^p divides both quotient entries just before the gap: each two additional homogeneous equations yield another power by substitution of the two already divisible later entries. More explicitly, on zero equations j=a,...,a+L-1, h^p divides v_t for a-2<=t<=a+L-2p-1. With L=2p this includes a-2,a-1, whose absolute values <=M force zero; propagate through the gap. This proves splitting by the same truncation. Consequently every root i/sqrt(h) in a graph of cover <=k has an induced witness of order at most

    k+(2^k-1)(k+2p) = O(k 2^k),

uniformly over h>=2, and h itself is <=2^k by the tight-set leading coefficient divisibility. This provides a finite effective kernel for the whole integer-h rational-square class at bounded cover, not only triangle-free or six-cover special cases. It does not assert that enumerating the bound is computationally cheap.

## 5. Status and next steps

The new seven-cover witness is an exact positive construction, and the triangle-exterior theorem is an independent finite arithmetic proof for that branch of #833. The general kernel is an analytic companion; its gap argument is related to classical sparse factor theory, and novelty of the graph application has only scoped checks (1 Dec 2026 targeted searches, no direct prior statement found). Unrestricted order-17 higher-degree and denser-exterior branches still require independent proof B. No publication-priority or verified-count increment is claimed.
