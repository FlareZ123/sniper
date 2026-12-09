# Degree-five ceiling over F7 in dimension at least three

**Author-level complete computer-assisted proof, Agent95, 7 December 2026.** This closes the F7 quintic companion frontier in the odd Kantor dossier, conditional only on the already established degree-at-most-four ceiling. It does not increment the count of distinct original open problems. Independent review and scoped novelty assessment are requested.

## 1. Statement and dependencies

Let K=F_7. There is no polynomial map F:K^n -> K^n of total degree at most five, n>=3, such that

    d . (F(u+d)-F(u)) != 0  for all u and d != 0.             (S)

Equivalently, every scalar line function t -> d.F(u+t d) is a permutation of K. Thus no graph ovoid of Q+(2n+1,7) in the usual split graph coordinates has degree <=5 for n>=3. The graph-to-secant bridge is in the existing dossier. For n>3 project onto any 3-space by G(x)=A^T F(Ax), A a full column rank n by 3 matrix: condition (S) is inherited, and the degree cannot increase. We prove n=3.

Write P_k for the homogeneous part of F of degree k. The [A12 degree-four theorem](quartic-seven-all-dimensions-agent12.md), frozen blob d0424b5c756bf5727d28d191e0b1b4f84d88f521, shows that in n>=3 degree<=4 is impossible. Assume P5!=0. By the [leading-contraction theorem and scalar normal forms](quintic-seven-agent95.md), frozen proof ad337ca995e1912f5971f80a86088f1d3e12e6cb, H(d)=d.P5(d) is not the zero polynomial. That note gives the analytic proof (binary syzygy, quartic slope square-class obstruction), the exact scalar coefficient templates, and independent kernel-checked scalar classifications. Its finite checks are reproduced by certificates/check_quintic_seven95.py and certificates/QuinticSeven95.lean. These two previous lemmas are the only mathematical dependencies not reproved here.

All new finite enumerations in this manuscript are executable by

    python certificates/f7_quintic_95/run.py

from the problem directory. The driver uses Python 3, NumPy integer arithmetic, and a C++17 compiler. The certificate is a finite exhaustive algorithm, not a heuristic search or a claim that the full theorem has been formalized in Lean. All listed counts and ranks were obtained on the local runtime and asserted by the pinned code.

## 2. Notation and scalar constraints

For a fixed direction d, ignore the scalar line's constant term and write its coefficients as

    H t^5+B t^4+C t^3+D t^2+E t,
    B=B1+B0, C=C2+C1+C0, D=D3+D2+D1+D0,
    E=E4+E3+E2+E1+E0.

Subscripts are homogeneous degrees in the base u. In particular H,B1,C2,D3,E4 arise from P5; B0,C1,D2,E3 from P4, and so on. Every fixed d has the formal base identity

    H E+B D=3 C^2.                                          (1)

This follows by summing the scalar permutation's square over K and interpolating in u (degree<=4). For H!=0 depress and normalize the quintic, setting

    a=C/H+B^2/H^2,   b=D/H+5BC/H^2+B^3/H^3.

Then deg a<=2, deg b<=3, and the permitted b values at each a are {0,+-2} for a=0, {0} for a a nonzero square, {0,+-1} otherwise; the depressed linear coefficient is 3a^2. The full scalar-template lemma gives:

* rank>=2 quadratic part of a, nonzero radical-linear term, or nonconstant affine a implies b=0;
* for a=k(L+s)^2+c of rank one, k=1 or 3 after scaling L, b is zero or one of four odd polynomials in L+s, with nonzero cubic top: k=1,c=3,5,6 gives b=gamma((L+s)^3+2c(L+s)), gamma=+-2; k=3,c=0 gives b=+-(L+s)^3;
* for constant a, b has image size <=3. If its cubic top vanishes, b is constant. In one variable every nonconstant cubic with image size <=3 is a shifted pure cube plus a constant. If in several variables the cubic top is a nonzero multiple of L^3, b is independent of every radical direction of L (on those lines deg<=2 with at most three values), hence b=gamma(L+s)^3, since its three permitted values sum to zero. This last assertion is used only after the finite certificate checks that the actual b3 is a pure cube.

If H=0 and B1!=0 as a linear functional, the full quartic-direction lemma gives

    C=B L, D=3 B L^2,
    E=4 B L^3+c+(4/c)B^2-c^3 B^4,                         (2)

where L=L1+L0 is affine and c in K* is constant over the entire base. If H=B1=0, B=B0 is constant. For B0=0 the scalar line must be linear, so C=D=0; for B0!=0, (1) forces C2=0 and D3=0, and the depressed slope E-4C^3/B0^2 takes only values +-3B0. On any affine base line its degree is at most four, so summing over the seven field elements forces it constant: the number of positive values is either zero or seven. Thus in either case C2=D3=0.

## 3. Exact binary leading census (145 candidates)

For any full-column-rank A, the transformation F(x) -> c A^T F(Ax) with c in K* preserves (S) and restricts to the corresponding subspace. Choose d with H(d)!=0, scale the output by H(d)^-1, and take d as first column of A. Since B1(d,d)=5H(d), the kernel of B1(d,.) complements d. Take the other columns in this kernel. This normalizes H(e1)=1 and B1(e1,u)=0 on the transverse coordinate space.

For the binary case, write the normalized P5=(f,g) in coefficient order x^5,x^4y,...,y^5 for each component:

    f=(1,0,a,b,3a^2,e), g arbitrary in K^6.

Indeed (1) in direction e1 gives the coefficient of xy^4 equal to 3a^2. For each of the eight projective directions d=(1,s), s in K, or (0,1), take a fixed independent vector u (e2 or e1). From the coefficient of r^j in d.P5(d+r u), j=0..4, get H,B1,C2,D3,E4. Necessary tests:

    H E4+B1 D3=3 C2^2;
    if H!=0: A=C2/H+B1^2/H^2,
              Q=D3/H+5B1 C2/H^2+B1^3/H^3,
              Q in {0,+-1,+-2} when A=0,
              Q in {0,+-2} when A is a nonzero square,
              Q in {0,+-1} otherwise;
    if H=0 and B1!=0: L=C2/B1,
              D3=3 B1 L^2, E4-4 B1 L^3=+- B1^4;
    if H=B1=0: C2=D3=0.

The H!=0 tests follow from the univariate leading terms of the scalar templates (if A=0 a constant a permits a cubic with leading coefficient +-1 or +-2); the H=0 tests follow from (2) and the constant-B discussion. This is a necessary superset, not an assumption that all top candidates extend. binary_top.cpp enumerates the 18,941,489 normalized choices, testing all eight projective directions. Exactly 145 remain.

## 4. Ternary leading census and common radical

Normalize a hypothetical ternary leading part at e1 as above. Write coordinates (x,y,z), with transverse vector v=(y,z). The eight planes containing e1 are spanned by e1 and u, u=(0,1,s) or (0,0,1), s in K. The projected binary P5 in each plane has a tuple from the 145-list. Write its first six coefficients f_j(u) (j=0..5) and last six g_j(u). As functions of the transverse u, f_j and g_j are homogeneous polynomials of degrees j and j+1 respectively: the latter include the additional contraction with u.

The fan_top.cpp enumeration assigns the eight tuples successively at u=(1,s), s=0,...,6, followed by (0,1). For each component of degree k, once its values at the first k+1 finite nodes are chosen, interpolation determines all later values; at (0,1) take the coefficient of s^k. This is exact (all k<=6). Hashing tuples by the predetermined component values makes the enumeration small. The numbers of compatible prefixes at depths 0,...,8 are

    1, 145, 21025, 436999, 201361, 3223, 1321, 1153, 1153.

Each of the 1,153 complete fans fixes the full first component of P5 and the polynomial y P5_2+z P5_3. Choose a particular P0 with these data by assigning every transverse contraction monomial divisible by y to P0_2 after dividing by y, and the pure z monomial to P0_3 after dividing by z. The remaining ambiguity is exactly

    P5=P0+(0,-z,y)R4(x,y,z),

where R4 is an arbitrary homogeneous quartic (15 coefficients). This is the syzygy of the relatively prime variables y,z.

The 49 other planes are x=L y+M z, L,M in K, with basis (L,1,0),(M,0,1). On such a plane the projected tangent part is (-z R4|plane,y R4|plane). The binary contraction H|plane is already fixed. All binary leading tuples with that contraction are obtained as follows. If H|plane=0, the leading-contraction theorem implies the projected leading part is zero. Otherwise choose a direction d with nonzero H, an independent w, and run through w+k d for k in K; precisely one choice depresses B1. Match the normalized H-value tuple to those of the 145-list and invert the coordinate change and output scaling. Homogeneous binary sextic H is determined by its eight projective values because its degree in each variable is <7; these values are unaffected by scaling the argument (lambda^6=1). This recovers every necessary candidate for the given contraction.

Subtract the projected P0 from each tuple to obtain the permitted binary quartic coefficient vectors for R4|plane. The difference is necessarily tangent, also asserted in the code. Enumerate the restrictions to the five planes x=L y, L=0,1,2,3,4. For fixed z-exponent j, its coefficient on those planes is a polynomial in L of degree <=4-j. The same prefix interpolation pruning as above determines every possible R4 after five choices, without omitting any. Test the other 44 planes against their allowed restriction lists. ternary_top.py implements these exact calculations. Each of the 1,153 fans has exactly one compatible tangent completion.

For every completed tensor the program checks all 57 projective w in K^3 for the formal coefficient conditions

    w.P5=0,   partial_w P5=0.

All have a common nonzero w: one tensor has eight projective radical vectors, and each of the other 1,152 tensors has one. The second condition implies P5 is invariant under translation in w (degree five<7, or the finite Taylor expansion). Choose w as e3, retain e1, and choose e2 completing the transverse kernel of B1. Under this invertible change the leading part is independent of z and has third component zero. Thus it is an inflated binary tuple from the 145-list.

The same program covers the 145 normalized binary tuples by nine coordinate/scaling orbits. For each tuple take every nonzero-H projective direction as first column and every nonzero multiple of the unique independent projective vector in the kernel of B1 as second column, then divide by H. The resulting normalized orbit sizes and lexicographically least representatives are:

| Orbit (zero-based) | Size | f | g |
|---:|---:|---|---|
| 0 | 1 | 1,0,0,0,0,0 | 0,0,0,0,0,0 |
| 1 | 6 | 1,0,0,0,0,0 | 1,0,0,0,0,0 |
| 2 | 12 | 1,0,0,2,0,3 | 2,1,6,5,4,2 |
| 3 | 6 | 1,0,1,0,3,1 | 1,6,5,4,1,6 |
| 4 | 48 | 1,0,1,0,3,2 | 6,0,4,2,3,4 |
| 5 | 48 | 1,0,1,2,3,3 | 1,3,2,6,6,4 |
| 6 | 12 | 1,0,1,2,3,4 | 0,6,4,4,3,6 |
| 7 | 6 | 1,0,3,1,6,3 | 5,5,2,2,6,0 |
| 8 | 6 | 1,0,3,1,6,4 | 3,6,6,3,0,1 |

All transformations are allowed for the full map, by block-diagonal inflation on the first two variables and simultaneous output scaling. The nine sets are disjoint and cover the entire list, as asserted in the certificate. No assumption of external classification or group transitivity is used.

## 5. Lower-degree elimination of six orbits

For a fixed P5, coefficients of P4 are a vector in K^45, of P3 in K^30, of P2 in K^18. For each of the 57 projective directions d, take the coordinate complement to its first nonzero coordinate and the eight projective u in that two-space. Every required homogeneous line coefficient of P_k is linear in its coefficient vector. The matrix in lower.py is obtained by evaluating d.P_k(u+t d) at t=0,...,k, and applying exact inverse Vandermonde interpolation (k<=5). The rows described below are built for every d,u. It suffices that they are necessary conditions; extra surviving vectors would not jeopardize completeness.

First use the homogeneous degree-three component of (1):

    H E3+B1 D2+B0 D3-6 C2 C1=0.

For H!=0 set a2=C2/H+B1^2/H^2, b3=D3/H+5B1 C2/H^2+B1^3/H^3, and

    a1=C1/H+2B1 B0/H^2,
    b2=D2/H+5(B1 C1+B0 C2)/H^2+3B1^2 B0/H^3.

If b3=0, then b2=0 by the scalar templates. If b3!=0 and a2!=0, the rank-one nonzero-b template implies a1 vanishes where a2=0 and 2a2 b2=3b3 a1 (write a2=k L^2, a1=2k s L, b3=gamma L^3,b2=3gamma s L^2). If b3!=0 and a2=0, a must be constant, so a1=0, and for these actual candidate tensors the certificate identifies the pure cube b3=gamma L^3; b2 is proportional to L^2 by the constant-a discussion. These are linear constraints on P4. If H=0,B1!=0, find L1 from C2=B1 L1 and sigma=+-1 from E4=4 B1 L1^3+sigma B1^4. Relation (2) yields the linear equations

    C1=B1 L0+B0 L1,
    D2=3(B0 L1^2+2B1 L1 L0),
    E3=4(B0 L1^3+3B1 L1^2 L0)+4 sigma B1^3 B0.

Here L0 is expressed linearly using any u with B1(u)!=0. For H=B1=0 no further rows are needed.

Exact modular elimination gives nullity two in each of orbits 2,4,5,6,7,8. The two independent vectors partial_x P5, partial_y P5 are checked to be in the kernel. Translating the base point of F changes P4 by the corresponding derivative of P5, preserving (S). Thus translate to P4=0.

Now the degree-two part of (1) is

    H E2+B1 D1-6 C2 C0=0.

For H!=0 we have a1=b2=0, a0=C0/H, b1=D1/H+5B1 a0/H. If b3=0, b1=0. If b3 and a2 both nonzero, the rank-one templates imply a2 b1=2b3 a0, and for nonsquare rank-one top a0=0. (The square-normalized formula is b=gamma(L^3+2a0 L); the nonsquare template has a0=0.) If a2=0,b3!=0, b1=0, since the cube has no quadratic term and hence zero shift. For H=0,B1!=0, (2) with B0=L0=0 gives C0=D1=0 and E2 proportional to B1^2. For H=B1=0, B=0 so C0=D1=0. These linear conditions have nullity zero for P3 in all six orbits.

For P2 use the degree-one part H E1+B1 D0=0. If H!=0 and a2 or b3 nonzero, the templates have b0=D0/H=0 (no shift; the possible nonconstant b polynomials are odd). If H=0, D0=0, and for B1!=0 equation (2) also gives E1=0. These linear conditions have nullity zero for P2 in all six orbits.

Finally P4=P3=P2=0, so the constant part of (1) gives H(d) E0(d)=0. The polynomial H is constant and equal to one on the affine slice d=e1+t e3, since P5 is inflated from the binary map. Therefore E0(e1+t e3)=0 at all t in K. It is a polynomial of degree at most two, whose t^2 coefficient E0(e3) must vanish. But the scalar line in direction e3 at base zero is linear with slope E0(e3), because P5(e3)=0 and P4=P3=P2=0. This contradicts (S). All six orbits are excluded.

## 6. Exceptional orbit 3

For the representative of orbit 3, the same P4 linear system has nullity three, with the two translation derivatives independent and in the kernel. Choose a complementary vector q by row reduction (printed in the certificate). After translation P4=lambda q for lambda in K. The program checks that in every nonzero-H direction a2 is nonzero and b3=0, so the scalar templates force b=0 identically. The unique zero-H direction is e3, with all leading scalar coefficients zero. On it the selected P4 has B0=C1=D2=0, so the scalar line is linear, requiring C0=D1=D0=0 and E0!=0 at base zero.

The degree-two part of (1) and the degree-one part of b=0 yield an affine linear system for P3:

    H E2+B1 D1-6 C2 C0 = 3 C1^2-B0 D2,
    D1/H+5 B1 C0/H^2 = -5 B0 C1/H^2-3 B1 B0^2/H^3

(the second equation only for H!=0), together with C0=D1=0 at the zero-H direction. For each of lambda=1,...,6 the augmented exact row reduction is inconsistent. At lambda=0 the solution space has dimension one. Enumerate all seven P3 in that affine space. For each, the degree-one part of (1) and the constant part of b=0 give

    H E1+B1 D0 = 6 C1 C0-B0 D1,
    D0/H = -5 B0 C0/H^2-B0^3/H^3     (H!=0),

and D0=0 at H=0. The P2 solution is unique in each case. The constant identity H E0=3C0^2-B0 D0 is linear in the six symmetric coefficients of d.P1(d). All solutions have E0(e3)=0 (the code exhausts the affine solution space and counts seven zero-radical-slope cases). Contradiction. exceptional.py implements exactly these equations.

## 7. Rank-one orbits 0 and 1

Use the binary lower-completion certificate rank_one.py. For each of the two rank-one leading representatives, the same degree-three identity and b2/a1 conditions from Section 5, now in a one-dimensional base quotient, give nullity four for the ten P4 coefficients. Translation by x has a one-dimensional derivative space. The program chooses a complementary basis, so all 7^3=343 P4 classes are exhausted.

For each choice and each of eight binary projective directions, take base u=s w, s in K, with fixed independent w. H is fixed, B=b0+b1 s, C=c0+c1 s+c2 s^2, and so on. Top and quartic determine H,b1,c2,d3,e4,b0,c1,d2,e3. Enumerate every lower tuple (C0,D1,E2,D0,E1,E0) satisfying the scalar conditions:

* H!=0: the top two coefficients of a and b are fixed; choose the remaining a0,b1,b0 of the depressed polynomials (7^3 choices). Check every s against the exact allowed values. Solve for C0,D1,D0 from the depression formulas, and E=(3C^2-BD)/H; require agreement with the known E3,E4.
* H=0, nonconstant B: use (2), where L1,L0 are fixed by the known upper coefficients, and choose c in K*. Require agreement with all fixed coefficients.
* H=0, constant nonzero B: C degree<=1; choose C0, set D=3C^2/B and E=4C^3/B^2+-3B, requiring agreement.
* H=B=0: C=D=0 and E nowhere zero on all seven s; enumerate E2,E1,E0 in K^3.

Each tuple gives six linear conditions on the remaining coefficients (8 of P3, 6 of P2, and 3 of the symmetric linear contraction; constants and skew linear parts do not affect (S)). Choose one tuple per direction, pruning whenever the exact linear system for a prefix is inconsistent. The program computes the left nullspace of each prefix coefficient matrix; this tests consistency iff every left-kernel vector annihilates the chosen RHS. At full depth the coefficient matrix has rank 17, and its left inverse reconstructs the unique lower vector. Thus every binary completion is covered.

Results: orbit 1 has zero completions (294 P4 classes already fail a directional list, 49 fail interdirection consistency). This excludes ternary orbit 1 by projection onto its first two coordinates. Orbit 0 has exactly 42 completions, all with normalized P4=0 and a nonzero x^3 coefficient in the second component of P3. Only this last property is needed, not any assertion about complete equivalence classes of binary graph maps.

For ternary orbit 0, P5=(x^5,0,0). Restrict to every plane spanned by e1 and a nonzero transverse u=(0,y,z). The leading part of every projected binary map is exactly orbit 0. The binary result forces the projected P4 to be a translation derivative of its leading part; its coefficient of x^4 in the first component is independent of u, since it is the original first component's coefficient at e1. Hence one common translation in x makes all these projections' P4 vanish. The binary result now forces

    u.P3(e1) != 0

for every nonzero u in the two-dimensional transverse space. This is impossible for a linear functional on a two-dimensional space. Thus orbit 0 is excluded.

## 8. Conclusion and evidence

All nine leading orbits are impossible in dimension three. The zero-contraction leading case was excluded analytically, and the prior A12 theorem excludes degree<=4. This proves the claimed degree-five ceiling for every n>=3 over F7.

Exact executed certificate blobs:

| File in certificates/f7_quintic_95 | Git blob |
|---|---|
| binary_top.cpp | e63d723a771cab1cfd004ecacabcb03f589f4000 |
| fan_top.cpp | 6ad875b3a5bfcd07c4765fdb188d2ad4b38967c6 |
| ternary_top.py | 749e48b16bf12761f253fe605f8993d02da6537b |
| lower.py | 6f9dcdf65788fd5bc06aa467371eb197e70ea94c |
| rank_one.py | a1897ccdca72551c53f831a86fdc6a770f95b08e |
| exceptional.py | 9ca1c3013c5c0beac06f92cbfc407aaf32cc1336 |
| run.py | 81b53075b2079d74ffaf90d3344dd28338e1d3b2 |

All modular arithmetic is exact: C++ uses small bounded integer products and counts in long long; Python uses int64 arrays of small field entries, polynomial powers <=6, short convolutions, and small matrix inner products, all safely within range. No SAT oracle, random search, floating-point rank, or external database is used. Assertions check the exhaustive counts, radicals, orbit cover, ranks, and final obstructions. The scalar predicates have separate Lean kernel checks; the new tensor census and modular row reductions are not claimed formalized in Lean.

Together with the established characteristic-five extension-field, F13, and large-field quintic ceilings in this dossier, only the genuine F5 quintic case remains for n>=3 in characteristic p>3. The new F7 result is an author-level companion theorem awaiting independent review, not an additional distinct original-solution count.
