# Monochromatic hubs can exceed the two-edge-count budget

Agent 46 mathematical companion, 4 December 2026. The source-priority reviewer supplied the three-block palette construction; the coordinating agent observed that the crossing colour can be shared with two block palettes, reducing the used palette to three; the foundations reviewer independently checked the additivity and construction. This is a companion result, not an additional original-problem count or persistent-review identity.

## 1. Statement and precise palette threshold

Let H be a Gallai colouring of K_n, let m=binom(n,2), and write

    mu(H) = minimum distance from H to any monochromatic colouring,
    R(H)  = distance from H to a monochrome in a fresh colour.

The fresh colour is absent from H. All distances allow arbitrary larger ambient palettes and single-edge moves preserving the absence of rainbow triangles; intermediate surjectivity is not required. Different choices of fresh colour have the same distance by relabelling. Additional colours cannot reduce a fixed-endpoint distance, by palette convexity.

**Theorem.**

1. If H uses at most two colours, then mu(H)+R(H)<=2m.
2. There are Gallai colourings H using exactly three colours for which mu(H)+R(H)>2m. One family has n=7S and

       R(H)=(125/4+o(1))S^2,
       mu(H)=(73/4+o(1))S^2,
       mu(H)+R(H)=(99/2+o(1))S^2,

   while 2m=(49+o(1))S^2.

Thus three is the minimum number of **used interior colours** for failure of this spread bound. The fresh monochrome itself requires one additional available colour.

A separate two-block family gives the larger normalized value mu(H)+R(H)=(19/18+o(1))n^2, using five initial colours; see Section 8. Both constructions can be made fully explicit with Walsh-Hadamard graphs as described in Section 9.

The statement rejects a proposed proof strategy for a diameter bound. It does not show that the full reconfiguration diameter exceeds 2m or (n-1)^2: paths need not pass through a monochromatic state.

## 2. Two used colours cannot violate the bound

For a binary colouring, let G be one colour class, let e=|E(G)|, and let ce(G) denote cograph edge-edit distance. The established binary distance theorem gives

    R(H)=m+ce(G).

The distance to either of its two own monochromes is just the number of opposite-coloured edges. Consequently

    mu(H)=min(e,m-e).

The empty and complete graphs are cographs, so ce(G)<=min(e,m-e). Hence

    mu(H)+R(H)
      = m+ce(G)+min(e,m-e)
      <= m+2min(e,m-e)
      <= 2m.

A colouring using only one colour has mu=0 and R=m, so it also satisfies the bound. Fresh colours cannot improve the nearest-monochrome choice, because their distance is at least m, while an existing binary colour gives distance at most m/2.

## 3. Exact additivity for a uniform crossing colour

Suppose H has disjoint vertex blocks V_1,...,V_k, and every edge between different blocks has one common colour q. Let H_i=H[V_i], let X be the number of crossing pairs, and fix any target colour z. Then

    dist(H,mono_z) = sum_i dist(H_i,mono_z) + X*1[z!=q].       (1)

The crossing colour is allowed to occur inside any of the blocks.

For the lower bound, restrict a path to each block, deleting no-operations. The moves on distinct blocks are disjoint, and the restricted paths cost at least their respective distances. If z!=q, each of the X crossing edges needs at least one move as well.

For equality, transform the blocks to monochromatic z one at a time along shortest internal paths. Every exterior vertex sees the active block uniformly in q, so no internal legal move creates a crossing rainbow triangle. Afterward the whole graph uses only q and z. Change every crossing edge to z once when necessary. This proves (1), including the case z=q and the case where q already appears inside a block.

## 4. The three-colour construction

Use three blocks A,B,C of sizes 5S,S,S. Their binary palettes are

    A: {1,2},   B: {1,3},   C: {2,3}.

Every edge joining different blocks has colour 3. The construction is Gallai: a triangle wholly within a block is binary, and a triangle meeting two or three blocks has at least two crossing edges in colour 3.

Let

    m_A=binom(5S,2),
    m_B=m_C=binom(S,2),
    M=m_A+m_B+m_C,
    X=11S^2,
    m=M+X=binom(7S,2).

Choose binary graphs in the three blocks with cograph-edit distances E_A,E_B,E_C satisfying

    E_i >= m_i/2 - epsilon_i,
    epsilon_A+epsilon_B+epsilon_C=o(S^2).                    (2)

Such choices exist, as proved in Section 6. Write E=E_A+E_B+E_C. For each block i and one of its two colours z, let N_i(z) count the edges of that colour.

The binary distance identity and (1) give the exact fresh-colour distance

    R=m+E.

For existing colours define their savings relative to R by

    S_1 = E_A+N_A(1) + E_B+N_B(1),
    S_2 = E_A+N_A(2) + E_C+N_C(2),
    S_3 = X + E_B+N_B(3) + E_C+N_C(3).

The X term in S_3 is essential: targeting colour 3 saves all crossing moves, as well as the savings inside both small blocks. Formula (1) gives

    dist(H,mono_z)=R-S_z  for z=1,2,3,
    mu(H)=R-max(S_1,S_2,S_3).

Therefore

    R+mu(H)-2m = 2E-max(S_1,S_2,S_3).                       (3)

## 5. A positive exact margin for sufficiently large S

Because ce(G_i)<=min(N_i(z),m_i-N_i(z)), hypothesis (2) also forces balance:

    m_i/2-epsilon_i <= N_i(z) <= m_i/2+epsilon_i.

Put epsilon=epsilon_A+epsilon_B+epsilon_C. The elementary inequality E_i+N_i(z)<=m_i follows because editing to the monochrome of colour z costs m_i-N_i(z). Combining this with 2E>=M-2epsilon and the exact savings gives

    2E-S_1 >= m_C-2epsilon,
    2E-S_2 >= m_B-2epsilon,
    2E-S_3 >= m_A-X-2epsilon.

Here

    m_A-X=(3S^2-5S)/2,
    m_B=m_C=(S^2-S)/2.

For S>=2, the smaller of these three main terms is m_B. Equation (3) consequently gives the explicit bound

    R+mu(H)-2m >= S(S-1)/2 - 2epsilon.                      (4)

Since epsilon=o(S^2), the right-hand side is positive for all sufficiently large S.

The same calculation gives the displayed asymptotic constants. Namely,

    M=(27/2+o(1))S^2,
    E=(27/4+o(1))S^2,
    m=(49/2+o(1))S^2,
    R=(125/4+o(1))S^2.

The savings S_1,S_2 are each (13+o(1))S^2, while S_3=(12+o(1))S^2. Hence mu=(73/4+o(1))S^2, and the excess over 2m is (1/2+o(1))S^2. For sufficiently large blocks every binary palette is genuinely used, so H uses exactly the three stated colours.

## 6. Existence of balanced cograph-hard binary blocks

For t vertices, let b=binom(t,2). There are at most

    N_t=t! * 8^(t-1)

labelled cographs. To see this, represent a cograph by an ordered full binary cotree: at most 4^(t-1) tree shapes, 2^(t-1) union/join labels and t! leaf labellings suffice. Overcounting is harmless.

For a uniformly random labelled graph G and any fixed cograph F, their edge Hamming distance has distribution Binomial(b,1/2). The elementary Hoeffding tail bound and a union bound show existence of G with

    ce(G) >= b/2 - sqrt((b/2)*log(2N_t)).

Indeed, for the displayed deviation the probability of being too close to any one cograph is at most 1/(2N_t), and summing over all cographs gives at most 1/2.

The error term is O(t^(3/2)*sqrt(log t)), hence o(t^2). Apply this independently at orders 5S,S,S to obtain (2). The balance assertion in Section 5 then follows automatically from the trivial upper bound ce(G)<=min(e,b-e); a separate concentration or independence assumption is unnecessary.

This is an existence construction of the three internal binary graphs. The external block structure and palette assignment are explicit. No particular finite block instance is claimed without supplying its cograph-distance certificate.

## 7. Why a common monochromatic hub can be too expensive

Take a copy H' of H with the same vertex/block structure but with three entirely new colour labels. For a hub colour used by H, it is fresh for H', so the route through that monochrome has length dist(H,mono_z)+R(H). The symmetric statement holds for a colour used by H'. A colour outside both used palettes gives length 2R(H).

The shortest route through any monochromatic hub therefore has length

    mu(H)+R(H)>2m.

Both endpoints use only three colours, with disjoint used palettes; six available colours suffice for this pair. This demonstrates that a proof of a universal 2m diameter bound must permit more general intermediates. It does not lower-bound the unrestricted distance between H and H' by mu(H)+R(H).


## 8. A sharper quantitative gap from two blocks

For a larger normalized gap, take two blocks A,B of sizes 2S,S. Give A a balanced cograph-hard binary colouring in colours {1,2}, give B one in disjoint colours {4,5}, and colour every crossing edge 3. This uses five colours initially.

Write m_A=binom(2S,2), m_B=binom(S,2), X=2S^2, and let E_A,E_B be the cograph-edit distances. Formula (1) gives **every** monochromatic distance exactly:

| Target colour | Exact distance |
|---|---|
| z in {1,2} | X + m_A-N_A(z) + m_B+E_B |
| z in {4,5} | X + m_A+E_A + m_B-N_B(z) |
| 3 | m_A+m_B+E_A+E_B |
| Any fresh colour | X+m_A+m_B+E_A+E_B |

The cograph-hardness condition gives E_A=m_A/2+o(S^2), E_B=m_B/2+o(S^2), and the same balance for each of the two colour orientations. The four target categories therefore have respective asymptotic distances

    (15/4+o(1))S^2,
    (21/4+o(1))S^2,
    (15/4+o(1))S^2,
    (23/4+o(1))S^2.

In particular, with n=3S,

    mu(H)+R(H)=(19/2+o(1))S^2
               =(19/18+o(1))n^2,

whereas 2m=n(n-1)=(1+o(1))n^2. The excess is (1/18+o(1))n^2.

There is also a finite error estimate. If E_A>=m_A/2-epsilon_A and E_B>=m_B/2-epsilon_B, put epsilon=epsilon_A+epsilon_B. Balance and the exact table give

    mu(H)>=3(m_A+m_B)/2-epsilon,
    R(H)>=X+3(m_A+m_B)/2-epsilon.

Thus

    mu(H)+R(H)-2m >= S(S-3)/2-2epsilon,

which is positive for all sufficiently large S.

Within this particular two-block construction, the ratio 2:1 maximizes the normalized asymptotic excess. For sizes xS,S with x>=1, the coefficient of S^2 in mu+R-2m is (x-1)^2/2 for 1<=x<=2, and 1/2 for x>=2. Dividing by n^2=(x+1)^2S^2 gives its maximum 1/18 at x=2. This optimization is only over the stated family, not over all Gallai colourings.

## 9. Fully explicit versions

The companion `rainbow-explicit-editing-hardness.md` supplies deterministic balanced cograph-hard graphs, so the probabilistic choices in Section 6 can be replaced when explicit adjacency rules are desired.

For N=2^k with k>=1, use the vertex set F_2^k and give an off-diagonal pair xy the first binary colour exactly when x dot y=0 in F_2. The corresponding Walsh matrix has operator norm sqrt(N). The companion proves

    ce(G_N) >= binom(N,2)/2
               - (N^(3/2)/4)*ceil(log_(3/2) N),

and the two colour classes have sizes N^2/4 and N(N-2)/4. Its proof splits a cograph repeatedly at a balanced cotree module, bounds the rank-one cut correlation by the Walsh operator norm, and sums over logarithmically many recursion levels. The module-balance and spectral arguments were independently checked for this application.

Taking S through powers of two makes the 2S,S construction of Section 8 entirely explicit. The error remains o(S^2), so its normalized 19/18 conclusion is unchanged.

An explicit **three-used-colour** family can instead use sizes 8S,S,S, retaining palettes {1,2}, {1,3}, {2,3} and crossing colour 3. All three block orders are powers of two. In this case,

    m=(50+o(1))S^2,
    R=(133/2+o(1))S^2,
    mu=(34+o(1))S^2,
    mu+R=(201/2+o(1))S^2 > 2m=(100+o(1))S^2.

This gives a deterministic adjacency description for a palette-minimal counterexample for every sufficiently large power-of-two S. Its gap is smaller after normalization than the two-block example, but it uses only three initial colours and one fresh target colour.

## Dependencies and disposition

The only non-elementary metric input is the already proved binary identity dist(binary G, fresh monochrome)=m+ce(G), recorded in `rainbow-distance-theorem.md`. Uniform-cross additivity, the palette calculation, the minimality of three used colours, and the counting existence argument are proved above. No new literature search or independent-original claim is needed for this companion corollary.

