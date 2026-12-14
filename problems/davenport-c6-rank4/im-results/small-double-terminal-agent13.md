# Small certificates for the common-C-space and rank-four A/B-union branches

Agent 13, 2026-12-14. New conditional terminals for the family-B branch at p=5.

## 1. Scope and replay

Let M be a hypothetical minimal zero-sum sequence of length 38 in F2^4 × V, V=F5^4. Its binary types are 4,...,15, each with odd positive multiplicity 2m_g+1, and Σm_g=13. Index the three rows by H=F2^2:

    A_i=4+i, B_i=8+i, C_i=12+i.

A compression chooses one actual singleton per type and pairs the remaining positions within that type. Suppose its first two rows are aligned double rows A=(a,a,a',a'), B=(b,b,b',b'). Throughout the two terminal theorems below, all eight actual A/B fibers are assumed constant at their displayed values.

**Common-space theorem.** For any of the independently reconstructed 490 initial two-double tuples with rank(C)=3, if all actual C labels belong to W=span(C), then M is impossible.

**Rank-four A/B-union theorem.** If a,a',b,b' are independent and the eight A/B fibers are constant, then M is impossible. The complete finite cover has 357 initial singleton tuples.

Neither theorem assumes rank four of the cubic contraction map. Arbitrary replacements are not assumed to preserve span, row pattern or contraction rank.

The constant-A/B premise interfaces with a separate upstream full-span one-double exclusion: changing a singleton in one double row preserves all four independent A/B values, because the other copy remains. The changed row is non-double; a triple-repeat exception is inconsistent with the other row being double, as shown below. This note identifies that interface without claiming to prove the upstream one-double theorem.

The standalone replay is Git blob **1aa1e4cb254f362c66a40849cd3197e945382648** in FlareZ123/sniper (53,602 bytes). Full report and sparse witnesses: **5277123f80f3a03182d4c729775ac4a6846a8e6a** (489,308 bytes). Staging these objects changed no branch/ref.

    node small_double_terminal_agent13.js
    node small_double_terminal_agent13.js --emit-witnesses
    node small_double_terminal_agent13.js --rebuild-initial

Default execution checks the new terminals from embedded independently generated initial keys. The optional last mode reconstructs both initial radical charts and compares complete key sets.

Every inconsistent moment system has a sparse F5 row combination, separately checked against its original input rows to give (0,...,0,1). There are 1,786 common-W and 517 one-variable-fiber contradictions, with 21,810 nonzero witness coefficients. Four remaining common-W systems have checked covectors annihilating W and evaluating to 1 on a required pair total. This is exact executable arithmetic, not an end-to-end Lean claim.

Vector code x+5y+25z+125w is used. Eight slots [a,a',b,b',C0,C1,C2,C3] expand to twelve positions by duplicating the first four values.

## 2. Polynomial identities and the cubic image

For the thirteen pair sums p_j put S=Σp_j=−Σy_g. The coefficient function q(t)=[X^t]∏(1−X^{p_j}) has degree at most three: the delta polynomial ∏(1−t_i^4) has degree 16 and each finite difference lowers degree. Complementation gives q(S−t)=−q(t), so

    Q(z)=q(S/2+z)=T(z,z,z)+L(z),

with T symmetric trilinear and L linear. All 256 binary-zero masks among the 4,096 subsets of types 4,...,15 satisfy

    Q((Σy_g)/2−Σ_(g∈E)y_g)=δ_empty(E)−δ_full(E).          (1)

These literal equations are imposed throughout. The usual minimum triple-character identities imply

    T(X_i,X_j,X_k)=1                                     (G1)

for distinct positions in one row, together with

    T(A_i,B_j,C_(i xor j))=1,
    Σ_h T(A_h,B_(j xor h),C_(k xor h))=2.                 (G2,G3)

The double-row directions must align: distinct directions make G2 visit all four pairs of their two values for each C index, so G3 would give 4=2. A common low-index linear change makes the direction 1.

In R=F5[X0,X1,X2,X3]/(X0^5,X1^5,X2^5,X3^5), write L_v=Σv_i X_i and P=∏L_(p_j). Let α=(4,4,4,4), |β|=3. The leading delta term has coefficient +1. Thirteen leading directional derivatives give

    [z^β]Q_3=P_(α−β)/β!,

because (4!)^4=1 in F5. If T_β is the symmetric tensor entry with multiplicities β, then [z^β]Q_3=(3!/β!)T_β and 3!=6=1 in F5. Hence

    T_β=P_(α−β).                                        (2)

Equivalently T(u,v,w) is the degree-16 socle coefficient of P L_u L_v L_w. The replay constructs this linear image exactly. Centering does not change the cubic part.


## 3. Complete initial cover

Use a formal eight-dimensional space, one coordinate per slot. Pull back T,L. Equation (1) is affine-linear in 120 cubic and eight linear coefficients, with 132 distinct rows and rank 66. For a quotient π to V, the forms descend through K=ker π exactly when, on a basis r of K,

    T(r,e_j,e_k)=0 for all j≤k, and L(r)=0.

Necessity is pullback; sufficiency is multilinearity and symmetry. No cubic-rank condition enters.

When a,a',b,b' are independent, use them as the physical basis. Four graph relations expressing C_i in this basis generate K. Every third row that is neither double nor constant has an unequal aligned pair. Legal translations move it to 0,1, and independent pair reversals impose C0<C1 and C2≤C3. These reversals come from the common shear fixing direction 1 and compensating translations in the double rows.

All nonzero coordinates are tested. Pruning consists only of affine inconsistency and necessary label restrictions. G1 excludes unequal proportional labels within a row. The isolated singleton character of (1) evaluates the same odd function at each label with nonzero value, excluding zero and opposite labels.

Each graph-relation position has 307 individually consistent candidates. Tested/consistent prefix counts are

    307/307, 46635/150, 45594/772, 134370/1972.

The 1,972 full charts give 357 canonical tuples under actual binary symmetries and GL(4,5). Their centered nullities are 0:286, 1:64, 2:7, accounting for 781 polynomial systems. Every C row has linear rank three and affine dimension two. Exactly 162 have four distinct labels and every triple independent; the other 195 have one aligned equal pair.

A constant row contradicts G2/G3. A triple-repeat row cannot coexist with a double row. For a triple row (u,u,u,v), put P_jk=T(u,B_j,C_k), Q_jk=T(v,B_j,C_k), and J_jk=1 iff k=j xor 3. G2/G3 give P=11^t+J and Q=4·11^t+2J. The latter is invertible: eigenvalue 3 on the all-ones line and 2J on the sum-zero space. Both other physical rows must therefore be bases, impossible for a double row.

For rank-three A/B unions, an independent chart uses a,a',b,C0 as a basis, with C0 exterior to span(A,B), and includes C0=C1. It produces 134 tuples from 1,132 full charts, with tested/consistent prefixes

    11650/123, 56961/512, 128525/1132.

Centered nullities are 0:106, 1:14, 2:6, 3:4, 6:4, accounting for 63,326 polynomial systems. Exactly 133 have rank(C)=3, giving 357+133=490 common-space inputs. The sole rank-four C tuple is a separate sibling terminal.

## 4. The common-C-three-space theorem

Assume every actual C label lies in W=span(C), dim W=3. For each constant duplicate value y, P contains L_y^N up to a nonzero scalar. A G1 triple contains y twice, so N≥3 would make P L_y² L_z divisible by L_y^5=0. Thus 0≤N_y≤2. If T(y,y,y) is forced nonzero throughout the centered affine solution space, N≥2 would make P L_y³=0, so N≤1.

Let M=N_a+N_a'+N_b+N_b' and r=13−M. The r C-pair factors lie in R(W), whose top degree is 12. A G1 C triple also lies in W; r≥10 would make its socle product zero. Hence

    4≤M≤8, 5≤r≤9.

Normalize W to the first three directions. Allow arbitrary H∈R_r(W), forgetting endpoint, type and factorization restrictions, and impose only

    P=L_a^(N_a)L_a'^(N_a')L_b^(N_b)L_b'^(N_b') H.         (3)

The actual nonzero scalar factors 2 from constant pairs can be absorbed into H. This homogeneous space has ten to nineteen monomials. Equation (2) maps its coefficients linearly to T. Add arbitrary L and impose (1).

Every actual product supplies H; the test allows many nonproducts, so it is a necessary relaxation. All bounded integer N vectors are enumerated. Among 1,790 systems across 490 tuples, 1,786 have checked contradiction witnesses. Four remain:

| Tuple | Masses | Required C-pair total | Annihilator |
|---|---|---|---|
| 1,5,25,125,130,130,30,497 | 2,1,2,1 | (2,4,4,1) | (2,3,2,2) |
| 1,5,25,125,130,130,357,463 | 2,1,2,1 | (4,1,2,4) | (2,2,2,3) |
| 1,5,25,125,130,361,423,423 | 1,2,2,1 | (4,3,3,2) | (2,2,2,3) |
| 1,5,25,125,505,343,483,483 | 1,2,2,1 | (2,3,3,4) | (3,2,2,2) |

The required total is −2Σ_y(N_y+1)y−Σ_i C_i. Each checked covector vanishes on all C labels and evaluates to 1 on this total. It therefore lies outside W, although it must sum C pairs in W. All four are excluded.


## 5. Actual-support quantifiers for the 357-case branch

Fix the actual sequence M. Let S_i be the full actual odd support of C type i. Every choice from S_0×S_1×S_2×S_3 is an actual compression: after selecting those singletons, all remaining fiber sizes are even and can be paired. The unchanged A/B values are a physical basis, so all these replacements have full singleton span, with unrestricted cubic rank.

Every resulting C transversal has rank at most three. A double C row has rank two; a non-double row belongs to the complete 357 moment cover and has rank three.

For any of the 162 initial C rows with every triple independent, let W be its span. Choose any x∈S_i and retain the other three initial labels. Those three already form a basis of W. If x were outside W, that actual transversal would have rank four. Thus S_i⊂W for every i, and the common-space theorem applies.

This is the elementary replacement instance of the vector-transversal/Rado argument. The unchanged A/B basis supplies the only full-span requirement. No global replacement closure for cubic ranks is used.

For an initial repeated C row with three distinct labels u,v,c, suppose x≠c occurs in a repeated fiber. Retain u,v and the other copy of c. These span the initial W, so x must lie in W. If x=u or v, the new equal pair is nonaligned, absent from the complete 357 cover. Otherwise the new row has four distinct labels and the preceding argument forces the entire actual C support into W. Both alternatives are impossible. Hence both repeated C fibers are constant at c.

## 6. Rank-free punctures and exact support rectangles

For a missing position g, retain the other eleven labels and write their sum U. A replacement z is tested with an uncentered degree≤3 polynomial q. On all 128 binary-zero masks avoiding g impose

    q(−Σ_(h∈E)y_h)=δ_empty(E).

These equations do not involve z. Oddness about c=−(U+z)/2 gives the remaining half of (1) by complementation. Oddness is exactly the vanishing of the constant and ten quadratic coefficients of q(x+c). For |β|=2, the quadratic coefficient is

    q_β+Σ_i(β_i+1)c_i q_(β+e_i).

Every z∈V is tested, with no restriction on replacement span, cubic rank or row pattern. In particular smaller-span replacements are retained.

For the 195 repeated-C cases, compute domains for the other two C positions. In 152 cases their union with the initial C labels has rank three, proving common-space containment.

In the other 43 cases, domains have size at most nine. Solve (1) directly for every pair of values. Actual support products are complete bipartite graphs containing the initial pair. Enumerate maximal rectangles by taking a subset on one side containing the initial value, taking its common neighbors, requiring the second initial value, and closing the first side.

Every actual support rectangle is contained in a listed maximal rectangle; the sequence itself is not assumed maximal. There are 91 rectangles: 40 have C-support span three, 47 force one additional C fiber constant, and four have two values in each varying fiber. Literal moments permit three-double or smaller-rank successors wherever consistent.

## 7. The 47 one-variable-fiber rectangles

Let c be the constant duplicated C value, d the additional constant C fiber, and D the last fiber's domain. In every case D spans a three-space U and an affine plane.

The aggregate N_c is ≤2 by G1 containing c twice, or ≤1 if its diagonal is forced nonzero. The single-fiber mass m_d is ≤3: a G1 triple contains d once, and m_d≥4 would create L_d^5. A forced nonzero diagonal improves this to m_d≤1.

Enumerate these bounded masses and the four A/B masses. The remaining variable-fiber pair mass r=13−ΣN_y−N_c−m_d lies in 0,...,12, since R(U) has top degree 12. There are 10,305 profiles. If e is its displayed singleton, its 2r+1 actual endpoints sum into

    (2r+1)e+span(D−e).

This necessary affine total condition leaves 517 profiles. For each allow arbitrary H∈R_r(U), and impose the image of

    P=(∏_(A/B y)L_y^(N_y)) L_c^(N_c)L_d^(m_d) H

in (2), together with arbitrary L and (1). All 517 systems are inconsistent, each with a separately checked sparse row combination.

## 8. The four two-point rectangles

| Initial tuple | First support | Second support |
|---|---|---|
| 1,5,25,125,130,26,105,105 | {130,505} | {26,29} |
| 1,5,25,125,130,101,501,501 | {130,145} | {26,101} |
| 1,5,25,125,130,101,129,129 | {130,145} | {26,101} |
| 1,5,25,125,505,505,105,129 | {30,105} | {126,129} |

A label occurs at most nine times in one binary fiber: ten copies give a zero sum in F2^4×V. Both labels of one fiber cannot occur at least five times, because five of each give the same forbidden ten-position zero sum.

Enumerate four multiplicities in 0,...,9, require each fiber total odd, and reject both counts≥5 within either fiber. There are 1,444 profiles per rectangle; zero counts are allowed as a safe relaxation. Forced diagonals give 72 constant-mass profiles in each case. A duplicate value y contributes 2N_y+2 actual positions, including two singleton positions. Enforce total length 38 and the literal odd sum zero. No compatible profile exists. This completes the rank-four A/B-union theorem under its stated constancy premise.


## 9. Exact residual rank-three A/B frontier

The same direct punctures were computed for 69 exceptional rank-three-A/B tuples: 66 repeated C rows and three rows with a dependent triple of distinct C values. In 62 cases every C endpoint lies in the initial C three-space. This includes all three dependent-triple cases and both nonaligned equal-pair cases.

The seven remaining tuples reported by this source are exactly:

1. [1,5,25,31,125,26,30,30]
2. [1,5,25,31,125,552,30,30]
3. [1,5,25,31,125,307,30,30]
4. [1,5,25,31,125,453,30,30]
5. [1,5,25,106,125,101,105,105]
6. [1,5,25,46,125,26,105,105]
7. [1,5,25,46,26,26,125,105]

Their full domains, including four 501-point domains, are in the certificate JSON. They are retained without filtering rank-three singleton-span replacements. These seven are all closed in [the separate structural theorem](rank3-seven-terminal-agent13.md), source blob c30d5d8692e2c816aac525ef3438ca04d5985378. The integrated Python replay runs that component as well as this report and the sole-C4 certificate.

The unique rank-four C tuple in the 134-case cover is [1,5,25,46,125,26,550,45]. Its sibling terminal source is blob **006002a773602217d2fc0e49a8a00140a07f8530**, with proof blob **973b4d543953ce43191f9c96d947116b4177c9ce**. It has its own explicit constant-A/B premise and retains all replacement ranks. The present report does not silently substitute that component for the seven support arguments.

## 10. Verification boundary and pinned replay

The complete standalone run checks:

- 357+134 fresh initial keys, representing 781 and 63,326 centered systems.
- 1,790 common-W systems: 1,786 contradiction witnesses and four total obstructions.
- 195 repeated rank-four-A/B rows, with 152 direct common-space cases.
- 43 support graphs: 40 common-space, 47 one-variable and four two-point rectangles.
- 10,305 one-variable mass profiles, 517 affine-compatible profiles, all contradicted.
- Four bounded actual-count exclusions, with zero survivors.
- 69 exceptional rank-three-A/B punctures, 62 common-space closures and seven explicitly retained cases.

The companion stdlib Python wrapper pins the exact JavaScript Git blobs, invokes Node, validates the report counts and writes JSON reports under SNIPER_REPLAY_OUT (or --out). It accepts explicit source paths so the integrated repository can pin its dependency layout.

The mathematical conclusions remain the component theorems stated at the start. The original binary-support reduction, the upstream one-double theorem supplying the constant-A/B reduction, the separate seven-case closure and source-priority requirements remain distinct obligations of a whole-original proof.
