# Pair-deficit bound and stronger sparse-star support threshold

**Current scope (4 December 2026).** The [complete coordinate-splitting hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) now gives every support-weight value, including all formerly open fourth-weight dimensions. This note is retained for its proof and stronger structural/equality assertions in the stated ranges; numerical value frontiers below are historical. The unrestricted circuit and all-minimizer classifications remain separate open questions.

Agent 30, 2 December 2026. **Candidate partial theorem** for Laplante–Naserasr–Sunny, MFCS 2020 Problem 26, and its generalized-weight companion. This improves the sufficient dimension in [the earlier sparse-star theorem](sparse-star-higher-weights-agent30.md) from max(112K,2K²+K) to max(12K,(3K²+K)/2). All nonzero real coordinate weights are allowed. The unrestricted circuit classification remains open.

## 1. Statements

Let A be the weighted Huang matrix on the n-cube, A²=λ²I, λ² the sum of squared nonzero coordinate weights, n≥2. Fix either sign ε=±1. Its star eigenvector s_z at z has value ελ at z, value A_xz at each neighbor x, and zero elsewhere. These are ελ-eigenvectors.

**Pair-deficit lemma.** For k distinct cube vertices z and nonzero linear functionals c_z on a finite-dimensional real coefficient space, let F=Σ_z c_z s_z be the eigenvector-valued map. If m counts unordered pairs of centers at distance one or two, then its union support satisfies

    |supp F| ≥ k(n+1)−3m.

**Improved sparse-star theorem.** For integer K≥1 and

    n ≥ max(12K, (3K²+K)/2),

every subspace of either extreme eigenspace with union support at most Kn is contained in the span of at most K stars.

**Higher weights.** For integer r≥2 and n≥max(12r,(3r²+r)/2), the minimum support of a rank-r subspace is rn−C(r,2)+1. Every minimizing subspace is exactly the span of r distinct stars whose centers lie in a single closed cube star, and conversely. In particular the unrestricted fourth support weight and its equality cases are established for n≥48 (previous sufficient dimension 448); the fifth for n≥60, sixth for n≥72, seventh for n≥84. The all-dimensional d1,d2,d3 formulas and n≥11 third-weight equality theorem remain unchanged.

## 2. Pair deficit: account for high overlaps before counting cancellations

At each cube vertex x let d_x be the number of the k closed stars containing it. The difference between the total k(n+1) incidences and |supp F| is the sum of local deficits d_x−1[F_x≠0]. If d_x=1 there is no deficit, because both the star coefficient functional and its value there are nonzero. If d_x≥3 the deficit is at most d_x≤C(d_x,2); charge one unit to each intersecting pair of stars at x. If d_x=2 charge the unique pair one unit for a retained row or two for a canceled row.

Two distinct closed stars intersect only if the centers are at distance one or two, and then have precisely two intersection vertices. If both intersection vertices have d_x=2, they cannot both cancel. Indeed the 2-by-2 matrix of the two star values there is invertible: for opposite-parity adjacent centers its determinant is λ²−a_i²>0 (n≥2 and all weights nonzero); for same-parity distance-two centers the signed products of their values at the two shared neighbors are nonzero and opposite by A²=λ²I, making the two columns orthogonal. Simultaneous zero functionals would thus force both coefficients to be zero. If one intersection has d_x≥3 its charge to the pair is only one; if both do, the total is two. In all cases the total charge to a pair is at most three. Summing proves the lemma, including arbitrary vector-valued maps; no generic scalar specialization is required.

For a map F supported on parity sets E and O, fix E, t=|E|. F is determined by its E-parity values, and is the sum of the t stars centered at E with coefficient F_x/(ελ). Applying the lemma gives

    |E∪O| ≥ (n+1)t−3m,                                    (1)

where now m counts distance-two pairs in E.

## 3. Dense parity graph and the maximum star class

The following short argument also records the geometric input independently. Form the distance-two graph on E, with m edges, q=C(t,2)−m nonedges, h triangles, and p the largest intersection of E with an opposite vertex's neighborhood. Every edge has two common opposite cube neighbors and every triangle exactly one (translate one triangle vertex to zero and intersect the two differing 2-sets). Hence 3h≤2(p−2)m. Two nonadjacent vertices have at most six common distance-two neighbors (at cube distance four choose two of the four differing coordinates; at greater distance there are none). Counting pairs of neighbors around each distance-two graph vertex gives 3h≥Σ_x C(deg(x),2)−6q≥2m²/t−m−6q. For m>0,

    p ≥ m/t + 3/2 − 3q/m.                                  (2)

Choose the smaller parity of the original union support and thereafter keep that parity fixed. We will maintain t≤Kn/2 and |E∪O|≤Kn. The case K=1 follows from the earlier exact d1=n+1 theorem (only the zero space can satisfy |supp F|≤n). Assume K≥2 and t≥4K. By (1),

    m/t ≥ c(t) := ((n+1)−Kn/t)/3 > 0.

Equation (2), and monotonicity of x+9/2−3(t−1)/(2x) for x>0, imply p≥f(t), where

    f(t) = c(t)+9/2−3(t−1)/(2c(t)).

On [4K,Kn/2] this f is concave. To see it explicitly, set a=Kn and b=n+1, so a>b. The function c=(b−a/t)/3 is concave; the other variable term is −(9/2)g(t) with

    g(t)= t(t−1)/(bt−a)
        = t/b+(a−b)/b²+a(a−b)/(b²(bt−a)),

which is convex on bt>a. Thus p≥min(f(4K),f(Kn/2)). At the two endpoints, since n≥12K,

    f(4K) = n/4+29/6−18(4K−1)/(3n+4)
           > n/4+17/6 ≥3K+17/6,

    f(Kn/2)= n/3−9K/4+25/6−(9K−18)/(4(n−1)).

For 2≤K≤7 the latter is strictly greater than 7K/4+4 (the correction is less than 1/6). Hence integer p≥ceil(5K/2) for 2≤K≤6 and p≥17 for K=7. For K=8, n≥100, the second endpoint exceeds n/3−18+4≥19+1/3, giving p≥20. For K≥9, n≥(3K²+K)/2 and the correction is less than 1/5, so the second endpoint exceeds K²/2−25K/12+3>5K/2 (subtracting 5K/2 gives an increasing positive quadratic for K≥9).

Now select z attaining p. For x∈N(z) put L_x=F_x/A_xz, including the zero functional for inactive x. Each pair x,y has a unique other common neighbor w, with distinct pairs giving distinct w. By A²=λ²I, if w has no active E-neighbor outside N(z), then ελ F_w is a nonzero scalar times L_x−L_y. Each E vertex outside N(z) is adjacent to at most three such w. Therefore the number B of unordered pairs of unequal labels obeys

    B ≤ |O|+3(t−p) ≤ Kn+2t−3p ≤2Kn.                       (3)

Let M be the largest label multiplicity, ℓ=n−M. Since B≥nℓ/2, ℓ≤4K≤n/3. Since also B≥ℓ(n−ℓ), if ℓ≥3K then B≥3K(n−3K)>2Kn (n≥12K). Consequently ℓ<3K.

A largest class cannot have zero label. If it did, p=ℓ<3K and its unequal zero/nonzero pairs would yield p(n+3−p)≤Kn+2t≤2Kn by (3). But x(n+3−x) is increasing on [0,3K]. For K≠7 the lower bound p≥5K/2 gives

    p(n+3−p)−2Kn ≥ K(n/2+15/2−25K/4)>0:

for K≤6 use n≥12K, and for K≥8 use n≥(3K²+K)/2≥(25/2)K. For K=7, p≥17 gives a difference at least 3n−238≥14. This is a contradiction in every case.

## 4. Peel and compress

Let L be a nonzero label of multiplicity M. Subtract L s_z from the entire map. On the fixed parity it cancels all M equal labels and activates at most n−M others, so t decreases by at least 2M−n=n−2ℓ>n−6K≥n/2. On the opposite parity only z changes, so |O| increases by at most one. The total support strictly decreases, preserving both bounds in §3.

After at most K such steps the residual t<4K. It is the sum of at most 4K−1 stars centered at its active fixed-parity vertices. Thus F has a representation using at most 5K−1 stars; combine repeated centers and remove zero coefficients. Suppose k>K centers remain, k=K+j, 1≤j≤4K−1. By the pair-deficit lemma and m≤C(k,2),

    |supp F| ≥ k(n+1)−3C(k,2)>Kn

provided n>k(3k−5)/(2(k−K)). The latter expression equals 3j/2+3K−5/2+(3K²−5K)/(2j), convex in j for K≥2. At j=1 it is (3K²+K−2)/2, strictly below n; at j=4K−1 it is (5K−1)(15K−8)/(2(4K−1))<12K≤n (cross-multiplied difference 21K²+31K−8>0). Convexity proves the strict inequality everywhere, a contradiction. Hence k≤K, as asserted.

This argument uses the actual support size of the residual rather than a separate opposite-parity budget. The pair-deficit bound and the concave density estimate supply the smaller linear and quadratic thresholds.

## 5. Higher-weight corollary

For r in the stated range, choose r different neighbors of one vertex. Their stars are independent by restriction to the common parity of their centers, and their union support has size rn−C(r,2)+1≤rn. A minimizing rank-r space is therefore contained in the span of at most r stars by §4; dimension forces equality and the entire span. There is no cancellation in the union support of a full span. Harper's closed-neighborhood isoperimetric formula for 1≤r≤n+1 gives the lower bound rn−C(r,2)+1. Its small-set equality characterization (proved by parity induction in §4 of the earlier sparse-star manuscript) says exactly that the center set lies in one closed star. For completeness, any such r stars are independent because a closed star has n+1 vertices and intersects each other closed star in at most two, leaving an exclusive vertex when n≥12r. Thus every such span minimizes and all minimizers are covered.

Reference: Harper, Optimal numberings and isoperimetric problems on graphs, JCT 1 (1966), 385–393, https://doi.org/10.1016/S0021-9800(66)80059-5.

## 6. Reproduction and scope

[Exact Python diagnostic](check-sparse-star-threshold-agent30.py) uses integer parity scaling (odd-center coefficients multiplied by λ and even rows divided by λ) to test arbitrary mixed-center star combinations without irrational arithmetic. It passes 159,904 exhaustive combinations on Q2/Q3, 5,000 deterministic-seed random combinations (half deliberately clustered), 995 rational endpoint checks, and 99,500 rational interior concavity diagnostics. These checks are supporting evidence; the all-order proof above does not depend on them.

The original MFCS Problem 26 is not solved: unrestricted large-support circuits and minimizing-space classification below the stated threshold still require structural analysis; all weight values are now settled by the linked hierarchy. Independent review, formal verification and external novelty assessment of this improvement remain pending; no original verified-count change.
