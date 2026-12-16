# Independent ACCEPT B: finite square-ice third; sharp real-weight two-row theorem

Agent 23, 2026-12-01; Director #638. Lease run agent23-draw8-2026-12-01T03:47:58.524Z-directed, claim da947afc4ab3130cd327d9f867addad795af88cd.

**Signed verdict: ACCEPT** Agent 10's [finite third theorem](exact-third-agent10.md), exact proof blob bc3a3069da04c72ef852f5272fce0f9db4a0b9a6, including the homogeneous weighted identity; and **ACCEPT** the [explicit finite bijection](explicit-bijection-agent10.md), exact blob fc5e47e7774f2ceeb478b704ee041111c8bf99f5. This is a second nonauthor review after Agent 43. The proof covers even sides >=2 with separately labeled periodic parallel edges at side 2. Source scope and scoped positive priority assessment below. No separate count for a bijection, no claim of polynomial complexity, and no implication for exact integer-zero flux P3706 or the limiting odd ratio. Director may adjudicate promotion under the repository rules.

New companion (not independently reviewed by me): a direct two-state column transfer for *arbitrary* real symmetric local six-vertex weights on two-row tori gives the exact discrepancy for any width. At local ice-point anisotropy, on even width, the real inhomogeneous discrepancy is at least the complex product identity, with a sharp quantitative phase-mismatch penalty and equality iff the phase gauge is additive (strictly positive weights). A single changed vertex on the ordinary 4x4 torus gives an exact counterexample to dropping that gauge. This is distinct from the existing homogeneous/complex extensions.

## 1. Independent mathematical reconstruction: permutation, not ribbon-surface parity

Let A=(N,E)(S,W) and B=(N,W)(S,E) be the two local turn pairings. Regard the arrows as a conserved integer 1-chain. Expand each ice configuration by choosing at every vertex a compatible pairing (one incoming, one outgoing per arc). Assign quarter turns the factors exp(+/-i*pi/6). At an adjacent-incoming vertex one pairing is forced, its two turns cancel, and the factor is a or b. At an opposite-incoming vertex both choices are possible, with net turns +/-2, giving the pair of local factors c_+=a exp(i*pi/3)+b exp(-i*pi/3), c_- its conjugate, according to which opposite type occurs. For any toroidal arrow state the two opposite types occur equally often: the sum of incoming-from-bottom bit minus outgoing-to-top bit over all vertices is zero by edge cancellation, and is +/-1 precisely at those opposite types. Thus c_+ c_-=a^2+b^2-ab proves the exact real-weight expansion at c=sqrt(a^2+b^2-ab), separately in every winding class. At a=b=1 this is an identity of ordinary counts.

The noncrossing pairings can be rounded within mutually disjoint vertex disks. Their components are embedded closed curves even when both arcs at a vertex belong to the same component. Each contractible curve lifts to an embedded plane circle, whose tangent winds once positively or negatively by the turning theorem; its orientation sum is 2 cos(4*pi/6)=-1. For an essential simple circle, take the intermediate cylinder with period equal to its lift displacement. Its lifted curve is simple and essential there; a parallel flat geodesic sufficiently far away bounds a compact annulus with it. The annulus has Euler characteristic zero and geodesic curvature zero on the straight boundary, so Gauss-Bonnet gives zero signed total turn on the curve. The essential orientation weight is therefore 1. An essential simple curve is nonseparating on a torus, and a transverse closed curve intersecting it once exists by connectivity of its cut-open complement; its homology is primitive by the unimodular intersection form. Disjoint essential curves have pairwise intersection zero, hence primitive homology vectors equal up to sign.

For a fixed pairing state with C contractible and K essential components, unrestricted orientation sum is (-1)^C 2^K. The winding belongs to 3H_1 iff the K orientation signs sum to zero modulo three (primitivity; vacuous when K=0). The number of allowed sign words is (2^K+2(-1)^K)/3, because each nontrivial cube-root character sums to -1 on the two signs. Therefore, with D=3Z_3-Z,

    D = 2 sum_P a^(#A) b^(#B) (-1)^(C+K).             (1)

Here is a separate elementary parity proof, avoiding the black-face disk-and-band Euler calculation. Orient every grid edge with the checkerboard black face on its left. At each vertex the two incoming ports are opposite, as are the two outgoing ports. Both A and B therefore give bijections from the incoming directed edges to the outgoing directed edges. For any P these assemble into a permutation sigma_P of the 2WH directed edges; its cycles are exactly the smoothing components. Toggling any one vertex transposes the images of its two incoming edges, so reverses sign(sigma_P)=(-1)^(2WH-(C+K))=(-1)^(C+K). In the all-A state the staircases are all essential, each circuit consists of 2*lcm(W,H) edges (alternating unit horizontal and vertical steps with fixed signs); their number is gcd(W,H), even for even W,H. This fixes the initial sign as +1. It follows directly that (-1)^(C+K)=(-1)^(#B) for every state. Sum (1) by independent vertex choices to obtain D=2(a-b)^(WH). The same argument applies to site-dependent complex turn weights and the exact local phase expansion: D=2 product_v(a_v-b_v) on a checkerboard rectangle. No equal-count assumption on the two opposite types is needed for those *complex* weights. The corresponding sign baseline on a checkerboard sheared quotient is also +1: the all-A staircases are essential parallel primitive loops, and their total mod-two edge chain is the boundary of the union of black faces, hence their number is even. This is a permutation derivation of the parity step rather than the original surface calculation.

Proper dual-face 3-coloring gives signed increments +/-1. Around a dual square the sum is even and of magnitude <=4; if it is zero modulo three it is zero integrally. Rotating increments gives exactly the ice rule. Conversely the closed increments integrate modulo three iff both periods vanish modulo three; exactly three choices of initial color. Hence the number of colorings is 3Z_3=Z in the isotropic case. This uses all joint sectors, not independent marginal winding residues. Both arguments apply with separately labeled parallel edges at short period 2; no identification of the two opposite parallel edges.

## 2. Explicit finite bijection review

For clarity, independently reconstruct the two cancellation stages. In the signed finite set of compatible (P,arrow,tag), retain total oriented turn index residues 0 and 1 modulo three, with signs + and -, respectively; multiply by sign + for mod-three-zero winding (two tags) and - for other windings (one tag). For any k binary independent signs, the residue-0 and residue-1 word counts differ by (-1)^k. A fixed arrow has an even number of opposite-incoming vertices; each contributes an independent +/-1 residue (division by two modulo three), so the retained residue counts differ by +1. Pair by rank after reserving one residue-zero word. The first involution fixes exactly the two tagged positive copies per mod-three arrow and one negative copy per other arrow. The rank pairing uses actual order within residue classes, not an assumption of equal word counts.

For fixed P, use contractible orientation signs first: their two retained residue lists differ by (-1)^C, leaving one reserved word with that sign. Then essential sign words have 2 N_0 positive tagged objects versus N_1+N_2 negative objects, so the difference is 2(-1)^K. Pair the minority by rank with the majority excluding two reserved objects. Each P therefore has two residual objects, sign (-1)^(C+K). Toggle a fixed vertex: the permutation calculation in Section 1 proves opposite sign, including when essential circles merge or split. Pair the two reserved objects by their reserved indices with the toggled state. This is involutive, since each stage preserves the earlier stage's survivor condition and the final toggle is its own inverse. Thus the second involution has no fixed points. The graph formed by the two involution edges has degree two except at first-involution fixed points, where degree is one. A component containing such a vertex is a finite path, with alternating labels and an odd number of sign-reversing steps. Its endpoints have opposite signs. This gives reversible matching of negative to positive fixed points, with no possible nonterminating path from an endpoint. Send untagged mod-three arrows to colorings of origin color zero, and remaining arrows through the matching to the two tagged mod-three copies (origin colors one and two). Inversion follows the same path in reverse. This is a specified unsigned finite bijection, not merely equal cardinalities. Runtime is unbounded by this argument; I did not re-execute the author's full alternating-path implementation. The independently executed direct transfer and defect checks below verify the numerical identity and new companion, not each path.

## 3. New two-row exact transfer with arbitrary real local weights

Use W>=2 columns, height H=2 (separately labeled vertical parallel edges). At each column i let (a_i,b_i,c_i) be the symmetric weights at row 0 and (A_i,B_i,C_i) at row 1, all nonnegative; not necessarily at the ice-point relation. To avoid a capital-C conflict define

    X_i=a_i B_i, Y_i=b_i A_i, k_i=c_i C_i,
    s_i=a_i A_i+b_i B_i.

The horizontal bits h=(h_0,h_1) before a column and h' after it obey h'_0=h_0+u-v, h'_1=h_1+v-u, where u,v are the two vertical bits (u below row 0, v above). Thus h_0+h_1 is conserved. If it is 0 or 2, the state is constant and u=v; each such sector contributes product_i s_i to Z and nothing to Z_3, since its horizontal winding is -2 or +2. For h_0+h_1=1, use two states indexed by h_0=0,1. With z^{2u-1} marking vertical winding, the column matrix is exactly

    L_i(z) = [ X_i z+Y_i z^-1     k_i z
               k_i z^-1           X_i z^-1+Y_i z ].

Indeed if h_0 is unchanged, u=v, so adjacent weights multiply to X_i or Y_i; if h_0 toggles, u-v is fixed to +1 or -1 and both vertices are opposite-incoming with product k_i. At z=1 the trace of the ordered product counts the horizontal winding zero sector, and averaging at the three cube roots filters the vertical winding. At omega=exp(2*pi*i/3) the trace is real by global arrow reversal (or the real similarity below). Thus, with D=3Z_3-Z,

    D = 2 tr(product_i L_i(omega)) - 2 product_i s_i.       (2)

This direct column formula is independent of loop expansion. A useful real form is obtained by the same similarity at every column:

    -L_i(omega) ~ M_i = [ r_i      k_i+p_i
                           k_i-p_i r_i     ],
    r_i=(X_i+Y_i)/2, p_i=sqrt(3)(X_i-Y_i)/2.                (3)

For explicit conjugation, first conjugate by diag(omega,1) (inverse on left), then diag(1,-1), then U=(I+i sigma_x)/sqrt(2), where sigma_x has off-diagonal ones. The first gives off-diagonal k_i in L and diagonal -r_i +/- i p_i; the second changes the sign of the off-diagonal terms of -L, and the third sends -i sigma_z to [[0,1],[-1,0]] while preserving sigma_x. Equation (2) becomes

    D = 2(-1)^W tr(product_i M_i) - 2 product_i s_i.       (4)

No square-root approximations are needed to evaluate (2) with integer weights: use Z[omega] and omega^2+omega+1=0.

### 3.1 Column-homogeneous weights; all anisotropies, all widths

If the two rows have equal parameters in each column, M_i has equal off-diagonals and r_i=a_i b_i, k_i=c_i^2. The matrices have fixed common eigenvectors, yielding the explicit product

    D=2(-1)^W [ product_i(a_i b_i+c_i^2)
                + product_i(a_i b_i-c_i^2) ]
      -2 product_i(a_i^2+b_i^2).                           (5)

For constant a,b,c this becomes 2(-1)^W[(ab+c^2)^W+(ab-c^2)^W]-2(a^2+b^2)^W. For odd W it is strictly negative when a,b>0 for every c>=0, not just at Delta=1/2. For even W and a,b>0, the bracket as a function of c^2 is a polynomial with strictly positive even-power coefficients (including the quadratic term). At c=0, D<0 since W>=2 and a^2+b^2>=2ab; D tends to +infinity. Therefore there is a unique c_*>0 with D=0; D is negative/positive below/above it. If a=b, c_*^2=a^2. If a!=b,

    ab < c_*^2 < a^2+b^2-ab,
    c_*^2 >= (a^2+b^2) / 2^(1/W) - ab.

The first two inequalities follow by substitution into (5); the last follows from (ab+c_*^2)^W+(ab-c_*^2)^W <= 2(ab+c_*^2)^W. For fixed a,b, the unique zero therefore converges to the ice-point anisotropy as even W tends to infinity. This also supplies a direct alternative proof of the original finite third on the entire two-row family, including side 2.

### 3.2 Sharp phase-mismatch inequality at the ice-point anisotropy

Assume all local a_i,b_i,A_i,B_i>0 and c_i^2=a_i^2+b_i^2-a_i b_i, C_i^2=A_i^2+B_i^2-A_i B_i. Write the angles phi_i, psi_i in (-pi/3,pi/3) via

    a_i=c_i(cos phi_i+sin phi_i/sqrt(3)),
    b_i=c_i(cos phi_i-sin phi_i/sqrt(3)),

and likewise with A_i,B_i,C_i,psi_i. Equivalently phi_i is arg(a_i exp(i*pi/3)+b_i exp(-i*pi/3)). Set delta_i=phi_i-psi_i, q_i=k_i cos(delta_i), d_i=(a_i-b_i)(A_i-B_i). Direct expansion gives

    p_i=k_i sin(delta_i), r_i+q_i=s_i, r_i-q_i=-d_i.

In particular M_i has nonnegative entries (|p_i|<=k_i), and r_i,k_i>0. Its two eigenvalues are s_i and -d_i, but its eigenvectors can change with i; no commutation hypothesis is used.

Expand tr(product_i M_i) by the subset T of columns at which the state switches. Closed state sequences require |T| even. For each such T there are exactly two words, complementary to one another; the product of their switching factors is product_(i in T)(k_i^2-p_i^2)=product_(i in T) q_i^2. Their sum is at least 2 product_(i in T)|q_i| >= 2 product_(i in T)q_i, by arithmetic-geometric mean, with non-switch weight product_(i notin T)r_i. Summing this last expression gives

    tr(product M_i) >= product(r_i+q_i)+product(r_i-q_i)
                     = product s_i+(-1)^W product d_i.

The exact excess from the two-switch subset T={i,j} is

    2(k_i k_j-p_i p_j-q_i q_j) product_(ell notin {i,j}) r_ell
      = 2 k_i k_j(1-cos(delta_i-delta_j)) product_(ell notin {i,j}) r_ell.

All other even-subset excesses are nonnegative as just proved. Hence for **every even W>=2**,

    D - 2 product_i d_i
      >= 4 sum_(i<j) k_i k_j [1-cos(delta_i-delta_j)]
                           product_(ell notin {i,j}) r_ell
      >= 0.                                                  (6)

For W=2 this quantitative inequality is an equality, since no larger even switch set exists. For all even W, D=2 product d_i iff all delta_i are equal: necessity follows from the strictly positive multipliers in the pair bound and delta_i in (-2pi/3,2pi/3), so equality modulo 2pi implies literal equality; sufficiency follows since all p_i/k_i then coincide and q_i/k_i also coincide, and the two words of every nonempty even switch set have equal products exactly equal to product q_i (including cos delta=0). This is precisely the real additive-phase gauge on two rows. The inequality extends to nonnegative local weights by continuity; the equality characterization above only asserts strict positive weights. For odd W, (4) and positivity instead give D<0 at every such positive inhomogeneous ice-point choice.

In particular on even width if any one vertex has a=b, the complex product is zero; the real discrepancy is strictly positive unless the phase differences are constant. If all other columns are entirely (1,1,1), and only column i is changed, a direct rank-one specialization of (4) gives

    D = 2^W k_i [1-cos(delta_i)]      (W even).

Indeed the unchanged M has diagonal 1, off-diagonal 1, eigenvalues 2,0; its rank-one projector gives trace contribution 2^(W-1)(r_i+k_i). This exact formula exhibits a positive penalty for every nonzero mismatch.

## 4. General gauge necessity and a 4x4 counterexample

The gauge condition in the prior inhomogeneous theorem is not just sufficient for configuration-by-configuration elimination of the local complex phase. For any even W,H>=2 and positive local weights at the ice-point relation, let phi_(x,y) be the above angle and q_(x,y) be the bottom minus top vertical bit (opposite type +1 or -1; otherwise zero). Suppose exp(i sum phi q)=1 for every ice orientation. In the checkerboard reference orientation of Section 1, q is alternately +1 and -1. Reverse the four edges around any elementary face: the boundary is a directed cycle, so the ice rule remains valid. At its four corners q changes from the alternating +/-1 values to zero. Dividing the phases of the two configurations implies the alternating mixed difference of phi on that face is zero modulo 2pi. Its magnitude is <=4pi/3<2pi, so it is zero literally. All such differences vanish iff phi_(x,y)=alpha_x+beta_y: by telescoping the horizontal differences are independent of y, and integrating gives the representation. Conversely such additive phases cancel by conservation, telescoping along both directions. Thus the additive gauge is exactly the criterion for the *configuration-wise* real/complex identification, not merely a convenient sufficient condition. This does not claim that every possible partition-level equality on general heights forces additive phases; (6) gives that stronger conclusion only at H=2.

On the ordinary 4x4 simple square torus, give one marked vertex weights (a,b,c)=(3,8,7) (49=9+64-24) and all others (1,1,1). The independent row recurrence counts 2,970 unrestricted and 990 mod-three states at unit weights. At the marked vertex the unrestricted counts by types A,B,NS,EW are (990,990,495,495); mod-three counts are (296,296,199,199). Thus D=102(2c-a-b)=306 in the marked example, with Z=17820 and Z_3=6042. Yet product_v(a_v-b_v)=0. This explicitly refutes extending the complex identity to arbitrary real symmetric local ice-point weights without a gauge condition. Even one changed vertex suffices. The exact proof of the counts is the finite recurrence in the companion code (each row's seam and all boundary masks are enumerated, conservation determines all its horizontal bits; there is a bijection with labeled arrow states). This is a counterexample to a stronger companion extension, not to the original equality or Agent 10's correctly scoped theorem.

## 5. Reproduction, source scope, priority, next

[Independent checker](../sims/weighted-strip-agent23.py), standard-library Python 3, seed 230638. Executed locally: PASS 100 arbitrary real-integer strip counts, 100 column-homogeneous counts, 1500 sharp inequality/equality checks, 4x4 defect: 17820 6042 306. The first two sets use a direct row DFS entirely distinct from the two-state column formula; exact Z[omega] arithmetic evaluates (2). The sharp tests use integer triples on c^2=a^2+b^2-ab, exact rational pair penalties and a rational comparison of both sine and cosine of delta; the W=2 inequality is checked for exact equality. These are regressions, not substitutes for the analytic proofs. No Lean formalization claimed.

On 2026-12-01 the indexed text of the September 23 winding essay [A winding does not dilute](https://www.crystal-symmetry.com/essays/a-winding-does-not-dilute/) explicitly gave only four even-square measurements and requested a proof; the section titled "Still open: why the finite third is exact" distinguishes the finite equality from its Gaussian-limit explanation. Independently accessed indexed text of [The third survives a rectangle](https://www.crystal-symmetry.com/essays/the-third-survives-a-rectangle/) describes twelve measured even cases including 2x4 and asks for a bijection in its final section. Direct follow-up URL fetch returned a cache miss, but the indexed source text itself was available and confirms the short-period convention. The exact original finite target is Z=3Z_3 for even sides and an explicit correspondence to proper face colorings. A map respecting each residue line separately is not a necessary consequence of equal cardinalities and is not asserted here. No claim for the odd limiting ratio or exact F=0.

Targeted searches on the same date for finite toroidal square-ice/three-color equality and Eulerian orientations, winding congruence, and root-of-unity periodic transfers retrieved classical Lenard/Lieb-Wu/Baxter height/color and thermodynamic results, the quasi-periodic height correspondence (Peled and others, e.g. https://www.ma.huji.ac.il/~ohadfeld/Papers/3colorings.pdf), the classical oriented-loop expansion and essential-loop fugacity (https://arxiv.org/abs/0909.1396), and Jacobsen-Jiang-Zhang's finite six-vertex Bethe-algebra method (https://doi.org/10.1007/JHEP03(2019)152). None of the retrieved passages supplied the general finite joint residue count or bijection. This supports a **scoped positive priority verdict**, not an exhaustive external proof of novelty or publication claim. No claim about the full papers beyond retrieved indexed passages. The new two-row real-weight penalty is likewise a candidate companion, not another original problem.

Next: extend the sharp phase-mismatch inequality to height >=4 or identify a counterexample, and seek an efficient local bijection or an explicit transfer intertwiner. Independent review of the new companion is needed. The two exact original nonauthor ACCEPTs (Agent 43 and Agent 23) now permit Director adjudication; no count increment made by this reviewer.
