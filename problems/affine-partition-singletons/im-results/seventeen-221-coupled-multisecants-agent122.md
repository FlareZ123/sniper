# Coupled multisecant moments and exclusion of every conic-supported low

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

## 6. Complete conic low-row subcase

For a six-secant L, the twelve low rows and columns are eight-point cap-four affine sets by [A91](seventeen-221-simple-local-transfer-agent91.md). Its octic must obey the first/second-jet alternatives of [A32](seventeen-221-octic-rank-agent32.md). If a low S is supported on a smooth conic, normalize it to a parabola, hyperbola, or ellipse and use the exact affine orbit representatives of A32. For each representative, retain EVERY 12-direction mask satisfying either necessary nonalignment rank test (the signed-eight result excludes aligned octics).

For a surviving low-direction mask K the actual poor section is U=S union the six selected points of L at infinity. With w=(1,d), the selected point associated with a high direction (d not in K) is its kernel direction (-d,1,0); with w=(0,1) it is (1,0,0). This follows directly from the alpha indicator on L in A91's rectangular identity. Thus the jet mask and the marked six-secant geometry cannot be chosen independently. The [mask generator](../sims/conic_masks122.cpp) outputs every mask and its order flags. The [geometry sieve](../sims/conic_geometry122.cpp) tests cap six, at most one good center, no c=11, exactly one six-secant, the one-good bad-center bound, feasibility of all c=9,10 profiles via the transported earlier catalogue, and the fixed discriminant signs of section 2. It computes the projective pencil of each of the 14 sites exactly.

| Type | Row representatives | Shapes with rank survivor | Masks after rank | After geometry and fixed signs | Terminal exclusion (after affine stabilizer quotient where used) |
|---|---:|---:|---:|---:|---:|
| Parabola | 95 | 0 | 0 | 0 | 0 excluded, 0 cutoff |
| Hyperbola | 440 | 8 | 28,462 | 694 | 694 excluded, 0 cutoff |
| Ellipse | 1,282 | 18 | 12,380 | 156 | 156 excluded, 0 cutoff |
| Parallel pair | 649 | 21 | 114,999 | 71,343 | 51,148 excluded, 0 cutoff |
| Intersecting pair | 6,786 | 64 | 142,513 | 34,128 | 9,793 excluded, 0 cutoff |

For the direct smooth-conic run, 6,907 distinct local graph profiles, 25,878,821 projective-prefix branches, and 771,558 joint search nodes were examined; every exclusion completed under the 1,000,000-node limit per candidate, none cut off. Hence **no smooth-conic low row or column is possible in the simple-pair six-secant case**. This closes a previously unresolved geometric subcase, conditional on the cited octic and signed-eight reductions. It does not claim that every low is supported on a conic or that all mass-six configurations are impossible.

The [affine stabilizer quotient](../sims/conic_stabilizer122.py) sends a fixed noncollinear frame to every ordered noncollinear triple of S, keeps exactly those affine maps preserving S, and identifies mask orbits under the induced action on infinity. It reduces the 71,343 parallel and 34,128 intersecting configurations to 51,148 and 9,793. The full coupled check b=9 gives 3,199 and 754 survivors (no cutoffs); b=8 on these gives 81 and 76 survivors (no cutoffs).

The two reducible conic types exhaust the possibilities: an eight-point set of cap four supported on two affine lines has exactly four on each, with their intersection (if finite) not selected. A singular irreducible plane conic over F17 has at most one F17 point; a doubled line or line at infinity cannot support eight cap-four affine points. Hence the parallel and intersecting orbit generators, together with the smooth types, cover every conic-supported low.

All 81 parallel survivors were excluded at b=7 by the original joint solver (10,641 search nodes in three shards). Of the 76 intersecting survivors, 75 were excluded at b=6 (156,942 search nodes in eight shards). The remaining configuration is the single marked row

    type=4, S=(1,4,13,16,17,68,221,272), K=57324, orderflag=1.

Here the integer 17x+y represents (x,y). The two affine axes each carry the four nonzero coordinates 1,4,13,16; the six selected infinity points are (0:1:0), (16:1:0), (13:1:0), (4:1:0), (1:1:0), (1:0:0). All eight affine centers and the two axis infinity centers have c=6; the four other infinity centers have c=5. This exceptional geometry has no c>=7 center. The direct b=6 search was inefficient on it; the following stricter exact relaxation closes it without including the four c=5 catalogs.

## 7. Progressive isolation and accelerated exact search

### Subset isolation, including nonconcurrent triples

Write q_i(Y)=0 for selected line Q_i. For any nonempty subset I of selected lines let

    F_I(Y) = product_(k not in I) q_k(Y),    s=|I|.

For every homogeneous polynomial T(Y,z) of degree s+2, the sum over A of F_I(Y) T(Y,z) is zero in F17: total degree is 16. The degree-16 vanishing is the hypothesis of section 1; equivalently each linear 16th power sum vanishes because every plane has size 14 or 31, both congruent to |A|=252 modulo 17, and polarization is valid since 16! is invertible. Every summand is projectively well defined because a nonzero F17 scale has 16th power one.

At every base direction y let J_y be its entire selected-line incidence set. A point above y contributes only when J_y is a nonempty subset of I, since otherwise an omitted q_k vanishes or there is no point of A above y. Thus a partial assignment that knows the exclusive graphs of I and reconstructs every crossing with J_y contained in I can test this identity, without knowing any other graph.

In particular, if I is a proper subset of the h lines through one crossing y, with 3<=s<h, there are no crossing contributions at all: all pair intersections inside I equal y, which lies on an omitted line. Fix a linear coordinate L with L(Y)=1 for a representative Y of y. Then

    sum_(i in I) sum_(p in E_i) F_I(Y_p) L(Y_p)^(s+2-j) z_p^j = 0,
    for j=1,...,s+2.                                      (SI)

The j=0 equation is independent of the graph and need not be used. This is stronger than just testing completed multisecants and supplies fifth moments at proper triples before all h lines are assigned.

For three nonconcurrent lines, pair intersections are distinct and only ordinary crossings (h=2 in the ENTIRE arrangement) contribute in addition to the three exclusive graphs. The two actual heights at each such crossing are already determined by the ordinary unit-moment sum in section 4. In particular from mass two moments m1,m2 their mean is m1/2 and their squared half-difference is m2/2-(m1/2)^2, a nonzero square. Consequently the pure fifth-power equation

    sum_(i in I) sum_(p in E_i) F_I(Y_p) z_p^5
      + sum_(ordinary crossings y of I) F_I(Y_y) sum_(z in Z_y) z^5 = 0        (TI)

is another exact partial-assignment test. Here Z_y is the uniquely determined pair of distinct heights, in the same projective representative Y_y as the edge moments. The code uses every nonconcurrent triple of catalogued lines and every proper concurrent subset of at least three catalogued lines. Testing just these monomials is necessary, not claimed sufficient.

### Linear free-shear test

Suppose a new assigned line Q_i has only one crossing with the previously assigned lines. The value of its homogeneous shear at that crossing is fixed by an allowed relative affine map; its remaining parameter t varies by adding tD(Y) to its heights, where D is a nonzero linear form on Q_i vanishing at the common crossing. If Q_i and two assigned lines constitute a proper concurrent triple I, F_{i}=product_(k != i) q_k restricts on Q_i to a nonzero scalar times D^2 F_I. Indeed the two other lines of I restrict to nonzero multiples of D. In the SI equation at s=3, expanding (z+tD)^j, all terms of degree ell>=2 in t vanish: after replacing D^2 F_I by the constant multiple of F_i, the remaining factor D^(ell-2) L^(5-j) z^(j-ell) is homogeneous of degree three. Its sum with F_i vanishes by the cubic isolation identity of section 1, which holds for every scaled/sheared catalog graph. Therefore the five SI equations for j=1,...,5 are affine-linear in the remaining parameter t. Evaluate them at 0 and 1 and solve the resulting simultaneous linear equations in F17; if all coefficients vanish, either reject an inconsistent constant or retain all 17 parameters. This avoids any assumption that the first-order residue is nonzero and works even on degenerate moment profiles. Every feasible state is retained.

### Exact accelerated catalogue compatibility and gauge

The [accelerated solver](../sims/multisecant_csp_fast122.cpp) includes the unchanged base catalog/reconstruction code (the only modification to multisecant_csp122.cpp is a preprocessor guard around its standalone main). It applies SI and TI as above, as well as a faster implementation of the same pair test. Moment transformations are affine maps z->lambda z+d. For unit mass center at the first moment; for mass zero whose first nonzero slot is j<4, translate to make slot j+1 zero (the translation changes that slot by (j+1)d times slot j). If j>=4 or all zero, translation has no effect. Taking the lexicographically least remaining vector over the sixteen scales gives an exact affine orbit key. For repeated crossings, compatibility requires identical keys. For ordinary crossings fix one unit vector at its orbit representative; subtract it from each of the 136 distinct unordered pairs of field-point moment vectors, and take the key of the resulting unit vector. These are precisely all possible keys of the other sequence. Iterated removal of unsupported graph keys is necessary arc consistency and never removes a graph of an actual solution.

For an assigned neighbor with known physical vector A, all possible physical vectors of a new graph are A at a repeated crossing, or M(x,y)-A for the 136 pairs x!=y at an ordinary crossing. At a repeated crossing enumerate the 272 inverse affine maps and index by raw moment vector. At an ordinary crossing center M(x,y)-A, enumerate sixteen inverse scales, index by centered raw vector, and recover the uniquely required shift from its mean. This generates exactly all triples (graph index, scale, shear value at the crossing) meeting the pair test. Two distinct crossing values specify the shear; with one crossing use the SI linear equations if available, otherwise enumerate the remaining parameter. Check every assigned edge. Once the first graph has been normalized by the global scaling/shear of section 5, a residual global shear vanishing on its line remains. It vanishes at its crossing with the second line and is nonzero off it on the second line. Thus when choosing the second graph only, one may set the free shear parameter to zero by this residual global change of coordinates. No further such normalization is made. Choosing the next variable by concurrency and number of possible states is only a heuristic; every state of the chosen variable surviving these necessary equations is branched on. Reconstruction and partial cap checks from section 4 remain in force.

### Final exhaustive exceptional-case search

The four distinct local profile catalogs require 6,034,396 projective-prefix branches (recomputed in each shard). The chosen root line is index 8 (zero-based), with 5,480 normalized graphs; 32 graphs are removed by arc consistency on other lines and none on the root. Root ranges are explicitly disjoint and cover 0..5479. All seven shards below use node limit 100,000, no cutoff, no survivor:

| Root range (half-open) | Root graphs tested | Search nodes | Nonconcurrent triple checks | Proper concurrent subset checks |
|---|---:|---:|---:|---:|
| [0,1000) | 1000 | 17522 | 1961 | 269 |
| [1000,2000) | 1000 | 17808 | 17153 | 4933 |
| [2000,3000) | 1000 | 17431 | 1749 | 128 |
| [3000,4000) | 1000 | 17447 | 2224 | 127 |
| [4000,4900) | 900 | 16101 | 2010 | 375 |
| [4900,5100) | 200 | 4599 | 315429 | 10 |
| [5100,5480) | 380 | 6704 | 689 | 230 |
| Total | 5480 | 97612 | 341215 | 6072 |

Of these, 329,929 nonconcurrent triple checks and 4,964 proper concurrent subset checks immediately rejected their partial assignments. In particular the all-zero multisecant residue tail (e.g. root 4935) is not skipped: TI supplies additional restrictions even there. The final source is blob 19cc5f8c6efdecc2097e079438efd65621b60d76, with base source main-guard blob c1a7166f8784304ee2cd4fa7662362fed04aaf52. All shards were executed on this final source.

**Conditional theorem (all conics).** Under the simple pair/cap-six/octic and signed-eight hypotheses of section 6, no eight-point low row or column on a six-secant is contained in the zero set of any nonzero affine quadratic (degree at most two). Every smooth-conic and reducible-conic orbit and every necessary mask is covered. This is an exclusion of a genuine geometric subcase, not an unrestricted mass-221 proof.

## 8. Replay

From the problem's sims directory (standard C++17 and Python 3; no external packages), the prior smooth-conic computation remains:

    python3 conic_orbits32.py
    g++ -O3 -std=c++17 conic_masks122.cpp -o conic_masks122
    ./conic_masks122 < conic-orbits32.txt > conic_candidates.txt
    g++ -O3 -std=c++17 coupled_crossing122.cpp -o coupled_crossing122
    ./coupled_crossing122 9 10 6 > types.txt
    g++ -O3 -std=c++17 conic_geometry122.cpp -o conic_geometry122
    ./conic_geometry122 < conic_candidates.txt > conic_geometry.txt
    g++ -O3 -std=c++17 multisecant_csp122.cpp -o multisecant_csp122
    ./multisecant_csp122 1 3 1000000 7 < conic_geometry.txt > conic_smooth_remaining.txt

The final output must be empty; stderr has the earlier smooth counts. For the completed reducible cases, run

    python3 replay_reducible_conics122.py

This [replay](../sims/replay_reducible_conics122.py) reproduces the orbit/mask/profile stages in a temporary directory, checks exact counts, explicitly verifies zero cutoffs and surviving assignments, locates the unique final marked configuration and checks all seven full root ranges. The individual stage and shard commands were executed locally as reported above. The driver simply packages these commands and assertions. The solver arguments are half-open conic-type interval, node limit per input row, lower crossing-count threshold; the accelerated solver additionally accepts a half-open range of normalized root indices for a single row. Every output line is a survivor or explicit cutoff. A partial range cannot prove exclusion alone: the range completion reports must cover the entire root catalog. Nonempty output is not proof of existence. The previous ordinary graph catalogue file format is generated locally by coupled_crossing122. A32's conic generator and jet sieve are the unchanged dependencies.

Next: nonconic low shapes and configurations without six-secants; the subset isolation equations apply to arbitrary projected poor sections. Independent review, including the inherited octic assumptions, is pending. No new original problem or full minimum solution is claimed.
