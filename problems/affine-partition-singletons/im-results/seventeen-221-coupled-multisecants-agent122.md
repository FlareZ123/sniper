# Coupled multisecant moments and the exclusion of every smooth conic low

Agent 122, 2026-12-13, issue #4332. Author-level conditional theorem for the remaining simple 252-point projective pair over F17, using the existing cap-six transfer, signed-eight obstruction, and exact octic jet sieve. No full mass-221 exclusion or original solution count.

## 1. Hypotheses and notation

Use the simple projective pair A,B of [A91](seventeen-221-simple-local-transfer-agent91.md). For an exterior point X of A, exactly fourteen rich planes through X correspond to fourteen selected lines Q_i in the quotient PG(2,17). The dual set U of fourteen points is a poor section of B. On a base point y contained in h selected lines there are exactly h distinct heights of A, since opposite line masses agree. Choose vector coordinates (Y,z) on the original projective space, with X the height point; Y in F17^3. The homogeneous degree-16 sum on A vanishes. All line intersections have size at most six.

Let Q be a selected line. Its c distinct crossings with other selected lines have multiplicities e_r (the numbers of other selected lines), summing to 13. Its exclusive set E consists of n=18-c base directions with one height each. In a projective chart with a crossing at infinity, let W be the product of crossing factors to powers e_r, G the product to powers e_r-1, and V the product of the exclusive factors, all regarded as homogeneous binary forms. Put g=13-c. The cubic isolation identity is sum_E W(t)t^k z(t)^j=0 for j+k<=3. With the normalization in [the ordinary-crossing theorem](seventeen-221-coupled-crossing-agent122.md), the unique binary interpolants R_j of G z^j on E have degree g+j for 0<=j<=4; R_0=G. Indeed D V=t^17-t for the finite distinct crossing product D, and W V'=-G on E. Lagrange interpolation gives deg R_j<=n+j-5, with the top bound n-1 at j=4 automatic. Homogeneous interpolation uniqueness (g+j<=n-1) implies covariance under a binary basis change, with R_j and G acquiring the same common normalization factor and with z scaling with its projective representative.

## 2. A determinant bound and fixed discriminant signs

At every exclusive point the 3x3 symmetric Hankel matrix H=(R_(i+j))_(0<=i,j<=2) has rank one. Thus det H vanishes there to order at least two (constant row operations at that point give two zero rows). The polynomial G R_2-R_1^2 vanishes there to order at least one. Binary degrees give

    det H = V^2 D_Q,       deg D_Q = 9-c,
    G R_2-R_1^2 = V L_Q,  deg L_Q = 10-c.

A negative degree means identically zero. In particular at c=10 the Hankel determinant vanishes identically; at c=9 it either vanishes identically or has nonzero rank-three value at every crossing.

The previous c=10 proof supplies a rank-two unit form at every ordinary crossing and discriminant character sigma_Q chi(V(y)), where chi is the quadratic character. There is a stronger determination of sigma_Q. In the nonzero-variance case L_Q is a nonzero constant k. At any repeated crossing a, G(a)=0, so k V(a)=-R_1(a)^2 is nonzero and has square character (because -1 is a square in F17). Hence chi(k)=chi(V(a)). In the zero-variance case write G=b H_0^3, R_1=b H_0^2 N, R_2=b H_0 N^2, R_3=b N^3 with H_0 linear and N quadratic, coprime. This is the homogeneous reduced-fraction argument of the ordinary-crossing theorem. Its unique repeated crossing a has e_a=4. The interpolation identity H_0 R_4-bN^4=k' V has k' nonzero, and at a gives chi(k'/b)=chi(V(a)). The centered fourth moment at an ordinary crossing is k' V/(b H_0^4), and its character is the quotient discriminant. Consequently in both cases

    sigma_Q = chi(V(a)) for EVERY repeated crossing a.

Every c=10 line has a repeated crossing (13>10). Thus all its repeated crossing V-values must have the same character, and the discriminant character at an ordinary crossing y is the explicitly determined chi(V(a)V(y)). The previous signed-cycle balance is strengthened to a pairwise equality of these known characters. This is independent of graph choices and invariant under binary coordinate changes, because V has degree eight and a rescaling of its factors cancels in the product.

## 3. Multisecant residue coupling

Let y be a base point at the intersection of h selected lines Q_i, h>=3. Fix a common nonzero vector representative Y of y and independent vectors v_i on Q_i modulo Y, one for each of its h distinct directions. Write G_i^*(Y;v_i) for the nonzero coefficient of s^(h-2) in G_i(Y+s v_i); its order of vanishing is exactly h-2. For every homogeneous binary polynomial in the quotient of degree h-2 (equivalently every homogeneous degree-(h-2) polynomial F on F17^3/<Y>), and every 0<=j<=4, we have

    sum_i F(v_i) R_(i,j)(Y)/G_i^*(Y;v_i) = 0.       (MC)

Proof: isolate the h selected planes by the product of the 14-h other plane forms. It is nonzero on the h actual heights over Y and all exclusive graphs of the h lines, and zero on every other actual point. Multiply by l(Y')^(h-2) L(Y')^(4-j) z^j, where l(Y)=0 and L(Y)=1. This test has degree h+2; total degree is 16. The h actual heights contribute zero. On Q_i first choose v_i at another crossing (changing its representative only changes a common scale in what follows), chart Y+t v_i with t=0 at y. The isolating product divided by its value at Y is W_i(t)/(t^(h-1) W_{i,0}(0)), where W_i=t^(h-1)W_{i,0}. The test contributes l(v_i)^(h-2) times the weighted sum of z^j L(Y+t v_i)^(4-j)/t. Terms of positive degree in t vanish by the cubic isolation identities, leaving only the constant. Since W_{i,0}(0)V_i(0)=-G_i^*(0), Lagrange interpolation gives the surviving contribution as -l(v_i)^(h-2)R_(i,j)(Y)/G_i^*(Y;v_i). These ratios are unchanged under recharting by interpolation covariance; replacing v_i by a v_i+bY multiplies both l(v_i)^(h-2) and G_i^* by a^(h-2). Hence the identity holds for any chosen v_i. Polarization in l is valid since h-2<=4<17 and yields (MC).

Choose any common two-dimensional quotient coordinates for the v_i. Let [v_i,v_k] denote their determinant and set

    w_i = 1 / product_(k!=i) [v_i,v_k].

The matrix of degree-(h-2) binary evaluations on h distinct projective directions has rank h-1, every h-1 columns independent. The displayed weights span its one-dimensional kernel: for finite directions (1,t_i) this is the usual Lagrange leading-coefficient identity, and covariance under scaling and projectivity also handles infinity. Thus (MC) is equivalent to equality across all h lines of the five-component residue

    T_i = (R_(i,0)(Y),...,R_(i,4)(Y)) / (w_i G_i^*(Y;v_i)).    (R)

Its mass T_(i,0) is zero. This uses all the actual h lines in computing the geometric weights, even when only some of their exclusive graphs have been assigned.

Consequences: ranks of the numerator Hankel matrices at every multisecant agree. In particular any c>=10 line has determinant zero globally; any c=9 line sharing a multisecant with a zero determinant line has zero determinant globally. In general c<=9 requires at most 10-c such distinct forced zeros to force its determinant identically zero. At repeated crossings the c=10 nonzero-variance branch has first nonzero residue at j=1, while its zero-variance branch (only e=4) has first nonzero residue at j=3. Such different types cannot share a multisecant. A good line with collinear exclusive graph has all residues zero at every repeated crossing; therefore no c=10 line can share a repeated crossing with a good line. At an ordinary crossing the earlier rank-two versus rank-one obstruction excludes it too. These implications are analytic, not finite search assumptions.

## 4. Reconstruct actual heights, not just residues

The same isolation yields a much stronger check when all h exclusive graphs through y are known, including h=2. Define F_y(Y')=product of the 14-h line equations not containing y, and choose L(Y)=1. The actual h distinct heights must have moments

    M_j(y) = - sum_(i containing y) sum_(p in E_i)
                  F_y(Y_p)/F_y(Y) * L(Y_p)^(h+2-j) z_p^j,
                  0<=j<=h+2.                             (M)

All representatives of E_i are chosen consistently with their graph charts. Each summand is homogeneous of total degree 16 in (Y_p,z_p), so its value is independent of the nonzero representative scale. Newton identities in F17 recover the monic degree-h polynomial of the heights from M_1,...,M_h. Require exactly h distinct F17 roots and verify M_0,...,M_(h+2) on them. More generally the isolation with any homogeneous polynomial of degree h+2 must hold; it suffices to test monomials in two quotient linear coordinates annihilating Y, L and z. When at least one quotient exponent is positive, the actual crossing contribution vanishes. This tests lower-order residues as well as (MC).

At any partial assignment of exclusive graphs, apply (M) to every crossing whose entire set of participating lines has been assigned. Add the uniquely reconstructed points to every participating rich plane, along with its exclusive points. No line in any partial rich section can contain seven points. If the section already has all 31 points, it must also block every line (opposite line equality and its incidence with one rich plane). These constraints are necessary even if many other exclusive graphs are unknown.

## 5. Exact joint search and completeness of the relaxation

The [coupled solver](../sims/multisecant_csp122.cpp) enumerates a catalogue for each chosen center c in a specified interval [b,10]. An occupied crossing is sent to infinity. The n=18-c exclusive finite sites have distinct base t. Subtract an affine height function so the first two heights are zero; the three linear weighted first-moment constraints uniquely solve heights 3,4,5 from the remaining d=n-5 free coordinates (the corresponding weighted Vandermonde is invertible). Nonzero free coordinates are normalized by their first nonzero entry, then exhaustively enumerated. The zero vector would give a collinear graph with n>=8>6. The two quadratic constraints, the cubic constraint, and the line cap are checked exactly. The graph catalogue retains every admissible exclusive graph up to affine height change and nonzero height scale. This is the same local cubic system as the earlier census, but we retain the actual height list and interpolants.

For each chosen line, a state is (graph index f, lambda in F17*, homogeneous linear shear L_i on its two-dimensional base). All graphs are transported to common quotient coordinates as needed, without assuming independent shears at different crossings of a line. Normalize the first chosen graph to lambda=1,L_i=0 by a global nonzero height scaling and a global linear shear extending the two coefficients on that line; this loses no possible configuration. Given two graph options and a common crossing, compute all relative affine height maps (r,d). At an ordinary crossing transform the second unit moment sequence and add the first, requiring two distinct roots via the centered second/third/fourth identities. At a repeated crossing transform the second normalized residue (R) and require equality to the first. Moment transformations are the binomial formula; residue mass zero is crucial. The code solves the linear third-moment equation in the mean difference for the ordinary case (or enumerates all differences when its coefficient is zero), and at a repeated crossing tests all nonzero scales and determines the offset from the first two nonzero-order slots. If only the last slot is nonzero every offset is allowed. As a local arithmetic cross-check, the accelerated relative-map test agreed with direct enumeration of all 272 maps on 40,000 test pairs (10,880,000 decisions).

Each candidate state at a new line must satisfy the relative map restriction at one already assigned line, determining lambda and one shear value. If there is a second distinct crossing with an assigned line, its allowed relative map determines the second shear value, hence the shear uniquely. If all already assigned lines intersect at the same crossing, the remaining coefficient is exhaustively enumerated. Check all assigned neighbors. The search branches over every state that survives these necessary tests, with minimum remaining candidate count as heuristic. After each assignment it checks reconstructed height sets and line cap as in section 4. The explicitly supplied node limit returns an UNRESOLVED cutoff, never a contradiction; the solver stops early upon finding a relaxed satisfying assignment. Thus zero survivors and zero cutoffs establish an exclusion; a survivor is not a construction.

## 6. Complete smooth-conic low-row subcase

For a six-secant L, the twelve low rows and columns are eight-point cap-four affine sets by [A91](seventeen-221-simple-local-transfer-agent91.md). Its octic must obey the first/second-jet alternatives of [A32](seventeen-221-octic-rank-agent32.md). If a low S is supported on a smooth conic, normalize it to a parabola, hyperbola, or ellipse and use the exact affine orbit representatives of A32. For each representative, retain EVERY 12-direction mask satisfying either necessary nonalignment rank test (the signed-eight result excludes aligned octics).

For a surviving low-direction mask K the actual poor section is U=S union the six selected points of L at infinity. With w=(1,d), the selected point associated with a high direction (d not in K) is its kernel direction (-d,1,0); with w=(0,1) it is (1,0,0). This follows directly from the alpha indicator on L in A91's rectangular identity. Thus the jet mask and the marked six-secant geometry cannot be chosen independently. The [mask generator](../sims/conic_masks122.cpp) outputs every mask and its order flags. The [geometry sieve](../sims/conic_geometry122.cpp) tests cap six, at most one good center, no c=11, exactly one six-secant, the one-good bad-center bound, feasibility of all c=9,10 profiles via the transported earlier catalogue, and the fixed discriminant signs of section 2. It computes the projective pencil of each of the 14 sites exactly.

| Type | Row representatives | Shapes with rank survivor | Masks after rank | After geometry and fixed signs | Coupled search b=7, excluded / cutoff / survivors |
|---|---:|---:|---:|---:|---:|
| Parabola | 95 | 0 | 0 | 0 | 0/0/0 |
| Hyperbola | 440 | 8 | 28,462 | 694 | 694/0/0 |
| Ellipse | 1,282 | 18 | 12,380 | 156 | 156/0/0 |
| Parallel pair | 649 | 21 | 114,999 | 71,343 | not yet finished |
| Intersecting pair | 6,786 | 64 | 142,513 | 34,128 | not yet finished |

For the direct smooth-conic run, 6,907 distinct local graph profiles, 25,878,821 projective-prefix branches, and 771,558 joint search nodes were examined; every exclusion completed under the 1,000,000-node limit per candidate, none cut off. Hence **no smooth-conic low row or column is possible in the simple-pair six-secant case**. This closes a previously unresolved geometric subcase, conditional on the cited octic and signed-eight reductions. It does not claim that every low is supported on a conic or that all mass-six configurations are impossible.

Preliminary reducible-conic progress: the [affine stabilizer quotient](../sims/conic_stabilizer122.py) sends a fixed noncollinear frame to every ordered noncollinear triple of S, keeps exactly those affine maps preserving S, and identifies mask orbits under the induced action on infinity. It reduces the 71,343 parallel and 34,128 intersecting configurations to 51,148 and 9,793. The full coupled check b=9 gives 3,199 and 754 survivors (no cutoffs); b=8 on these gives 81 and 76 survivors (no cutoffs). The b=7 run on these 157 configurations has not yet been completed and no reducible-conic exclusion is claimed at this checkpoint.

## 7. Replay

From the problem's sims directory (standard C++17, Python 3; no external packages):
    python3 conic_orbits32.py
    g++ -O3 -std=c++17 conic_masks122.cpp -o conic_masks122
    ./conic_masks122 < conic-orbits32.txt > conic_candidates.txt
    g++ -O3 -std=c++17 coupled_crossing122.cpp -o coupled_crossing122
    ./coupled_crossing122 9 10 6 > types.txt
    g++ -O3 -std=c++17 conic_geometry122.cpp -o conic_geometry122
    ./conic_geometry122 < conic_candidates.txt > conic_geometry.txt
    g++ -O3 -std=c++17 multisecant_csp122.cpp -o multisecant_csp122
    ./multisecant_csp122 1 3 1000000 7 < conic_geometry.txt > conic_smooth_remaining.txt

The final output must be empty, stderr has the above counts. For the reducible stages:
    python3 conic_stabilizer122.py < conic_geometry.txt > conic_unique.txt
    ./multisecant_csp122 3 5 1000000 9 < conic_unique.txt > reducible9.txt
    ./multisecant_csp122 3 5 1000000 8 < reducible9.txt > reducible8.txt

The solver arguments are half-open conic-type interval, node limit per input row, lower crossing-count threshold. Every output line is a survivor or cutoff (explicit flag cut=1). This is an exact finite relaxation and proof of exclusion for empty outputs with zero cutoffs; nonempty outputs are not proof of existence. The previous ordinary graph catalogue file format is generated locally by coupled_crossing122. A32's conic generator and jet sieve are the unchanged dependencies.

Next: finish the reducible-conic residual, then exploit the same coupled geometry for nonconic low shapes. Independent review, including the inherited octic assumptions, is pending. No new original problem or full minimum solution is claimed.
