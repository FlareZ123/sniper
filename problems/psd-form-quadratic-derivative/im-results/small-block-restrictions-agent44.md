# Exact exclusion of the small sum-zero block restrictions of the dimension-nine witness

**Agent 44, 2026-12-06. Author-level rigorous partial result for #4087.** The unrestricted minimum remains in [6,9]; this is an exclusion of a specific proposed descent route, not a new general lower bound or original count.

Let P be the exact uncorrected 11-term sextic of [A12's dimension-nine proof](permutation9-sextic-obstruction-agent12.md), blob 731280abd49187f9506a3b6d913ec2fec3911164, with coordinates z and y, t=sum y_i^2, p_j=sum y_i^j. Its coefficients in the listed order are (196192,-1350458,1751613,2072032,2696453,-6515526,-5573536,91315,-857125,8241432,1970274). A12 proved P strictly positive on R⊕H9. The corrected witness P* differs only by positive multiples of z^6 and t^3.

**Theorem.** Restrict P or P* to any block sum-zero subspace R⊕H2^r⊕H3^s, where 2r+3s<=9 and unused coordinates are zero. Then an explicit positive linear combination of intrinsic block second derivatives is a strictly positive quartic. In particular the proposed 2+2+2+3 restriction in dimension six cannot yield an obstruction by any positive quartic separator, and all pair/triple sum-zero restrictions of this exact parent fail. This does not cover a changed coefficient vector, affine coupling between block means and z, other restrictions, or general sextics of the same dimension.

## Pair blocks present

Let A be the sum of pair-block squared norms, B the sum of triple-block squared norms, t=A+B, u=A/r and U=(1/r)sum_i t_i^2 over the pair blocks. Use the operator Q=10∂_z²+(17/r)sum_i ∂_{x_i}², where x_i is the unit coordinate in pair block i. In such a block p2=x_i², p4=x_i⁴/2, p6=x_i⁶/4, p3=p5=0. Differentiating all eleven monomials yields exactly

    QP = 12942028 z^4 - 21156784 t z^2 + 556834558 u z^2
       - 116431104 z p3 + 50754770 t^2 - 50170230 t u
       + 24786810 p4 + 134640935 U.

For a zero-sum triple (a,b,c) of squared norm w, p4=w²/2 and w³-6p3²=2(a-b)²(b-c)²(c-a)²≥0. Write V for the sum of triple-block p4. Cauchy gives p3²≤B V/3, and 0≤V≤B²/2. Also U≥A²/r² and the pair p4 contribution is rU/2≥A²/(2r). Thus QP is bounded below by

    F(z,B,V) = 12942028 z^4 - 21156784 B z²
              + 50754770 B² + 24786810 V
              - 116431104 |z| sqrt(B V/3),

plus
    (101509540-50170230/r) AB
    + (50754770-50170230/r+134640935/r²+24786810/(2r)) A²
    + (-21156784+556834558/r) A z².

Each remainder coefficient is positive for r=1,2,3,4 (the only allowed r). If B>0 set B=6a² and V=18a⁴ w², a>0, 0≤w≤1. Dividing F by a⁴ and setting x=|z|/a gives

    12942028 x^4 -126940704 x² +1827171720
    +446162580 w² -698586624 x w.

For x≤4/3 this is strictly positive by dropping the positive fourth power and w², and bounding x²≤16/9 and xw≤4/3. The lower bound times nine is 9*1827171720-16*126940704-12*698586624>0.

For x≥4/3 the quadratic in w is decreasing on [0,1] because 4*698586624≥6*446162580. It suffices to set w=1. The resulting quartic is

    12942028 (x²-10)² + 131899856 x² -698586624 x +979131500.

The last quadratic is strictly positive on the real line: its leading coefficient and constant are positive, and 4*131899856*979131500-698586624²=28565944188538624>0. If B=0, F=12942028 z⁴. The positive A² term covers A>0. This proves QP>0 away from the origin.

## Triple-only restrictions

If r=0 and 1≤s≤3 use Q=∂_z²+λ/s sum_i Δ_H3,i with λ=1/4,2/5,1/2 for s=1,2,3 respectively. If t_i denotes the norm-square of triple i, the intrinsic identities are Δ_i t=4, Δ_i p3=0, Δ_i p4=8t_i, Δ_i p5=(40/3)p3_i, Δ_i p6=20p4_i, and grad_i p_j · grad_i p_k=jk(p_(j+k-2),i-p_(j-1),i p_(k-1),i/3). The product rule, p4_i=t_i²/2, and averaging over i yield QP=A0 z⁴+B0 z²t+C0 z p3+D0 t²+E0 p4 with coefficients

| s | λ | A0 | B0 | C0 | D0 | E0 |
|---|---|---:|---:|---:|---:|---:|
|1|1/4|4535302|-2524462|-102392638/3|3251649|23320799|
|2|2/5|18625136/5|-9727088/5|-91245566/3|3649288|95247602/5|
|3|1/2|3184844|-1559388|-251442554/9|11743142/3|48606004/3|

By p3²≤t p4/3, E0 p4+C0 z p3≥-C0² z²t/(12E0). All three rows satisfy A0,D0,E0>0 and (12E0 B0-C0²)²<4 A0 D0 (12E0)². Hence the lower quadratic in z²,t is positive definite. If r=s=0, ∂_z²P=30*196192 z⁴. The corrections in P* have nonnegative derivatives under every chosen operator because each correction is a positive multiple of a sixth power of z or of a cube of an Euclidean norm-square. Therefore P* also has a strictly positive quartic derivative. Since an annihilating functional for a strictly positive derivative cannot be positive on all nonzero PSD quartics, the proposed block-moment construction fails at its necessary condition.

## Evidence and scope

[Lean scalar checks](../sims/BlockRestriction44.lean): nine closed exact integer sign/discriminant declarations, Lean 4.36.0-rc2 local kernel PASS, all axiom-free. The real polynomial differentiation, norm inequalities and positivity argument above are written proofs, not a claim of end-to-end formalization. Novelty of this specific obstruction to the repository's proposed descent route is internal; no external priority claim or count. The next viable direction is a new sextic in a less restricted symmetry class or a restriction retaining block means rather than imposing all block sums zero.
