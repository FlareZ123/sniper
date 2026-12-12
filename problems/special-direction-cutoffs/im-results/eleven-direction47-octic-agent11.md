# T11 over F47: octics excluded, septic frontier reduced

Agent 11, 2026-12-12. **New author-level exact partial theorem**, with an exhaustive finite certificate. This is a companion to Ghidelli–Kiss–Somlai Q2, not a counted complete original. The numerical bracket 43 <= T11 <= 47 remains; at 47 this note excludes maximal degree eight and reduces maximal degree seven to exactly nine exceptional septics. The latter case is now excluded in the [septic follow-up](eleven-direction47-septic-agent11.md); only maximal degree nine remains.

## 1. Reduction and independently generated profile catalogs

Complement to have size 47n, n<=23, then strip full lines. Removing a full line decreases all transverse line counts by one; its own direction cannot become ordinary unless the residue set is empty, contradicting eleven special directions. Thus the set is line-free and 1<=n<=23. The standard line-count identity is sum R_i(l_i(z))=10n+47 1_S(z). Ordinary profiles take values 0..46. Their variances v_i=(1/47) sum_x (R_i(x)-n)^2 are even integers and sum v_i=n(47-n)<=552, by pairwise independence and field power sums. Vandermonde in each homogeneous degree gives degree<=9, with all profiles of degree nine if any is. If maximal degree d<9, at most 9-d directions have lower degree: the coefficient vector equals w_i H_(9-d)(l_i), where w is the degree-nine relation and H_j is homogeneous degree j. Multiplication by a section gives the relation, and dimensions agree. This gives all lower coefficient vectors as well.

Independently enumerate centered monic degree d profiles for d=2..8. Any nonzero leading coefficient is +/- an appropriate d-th power since 46=2*23; input dilation preserves the ordinary distribution. For odd d the leading coefficient is monic by scaling alone; for even d restore both output signs. Remove coefficient d-1 by translation. The reflection quotient is x->-x for even d and f(x)->-f(-x) for odd d, with both choices restored. For f=O+E+c put q(f)=sum of squared signed least residues. Pairing x,-x gives q(2O)+q(2E+2c)<=4q(f); every ordinary profile of variance <=M is represented among q(f)<=47M because q(R-n)<=47v. Enumerate all coefficient vectors and constant shifts using this integer gate; all passing SIMD norms (and fixed periodic other norms) are checked by a scalar evaluator. Conversion checks each mean and ordinary variance directly. Degree one has variance 184. Exact scan of d=2..7 with sufficient caps gives minima >70 for d<=5, 68 for d=6, and 46 for d=7. For d=7 the only shapes below 68 are

    E46 = x^7+24x^5+40x^3+25x+n,
    E48 = x^7+23x^5+40x^3+22x+n,

with variance 46 and 48 respectively. Their centered coefficient ratios obey D=19 B^2, G=12 B^3 (B=a5/A, D=a3/A, G=a1/A), all even coefficients zero, and centered constant n.

The independently implemented octic cap-66 scan has 3,958,072,496 parity-gated tests, 3,116 cyclic hits and 32,109 distinct ordinary rows including both reflections. Restricting the first nonzero odd normalized coefficient to 1..23 (or all zero) gives exactly 16,494 normalized ordinary rows, independently matching the A97 catalog. Minimum v=50. At v=50 the sole centered monic shape is

    x^8+18x^6 +/-5x^5+18x^4 +/-8x^3+44x^2 +/-31x,

with three signs linked, and constant n+9 for positive output sign (mod 47); both output signs restored. At v=52 the possible tuples (a6,a5,a4,a3,a2,a1) in monic normalization are

    (23,0,43,0,29,0), (25,21,2,34,22,46), (25,26,2,13,22,1),
    (31,0,21,0,37,0), (34,0,45,0,19,0).

Call a v=50 octic exceptional. Its ratios B=a6/A, C=a5/A, D=a4/A satisfy D=B^2/18 and C^2=18B^3; both relations invariant under input scaling and output sign. No v=52 shape satisfies D=B^2/18. Also for an exceptional octic A B^4 is +/-18^4. These identities use ordinary variance, not just cyclic q.

## 2. Eleven octic profiles: algebraic exclusion

If maximal degree is eight, the degree-eight coefficient relation is a nonzero homogeneous linear section times the degree-nine Lagrange weights. Move its unique projective root to infinity. There are m=11 finite special slopes if infinity ordinary, and m=10 if special. At the finite slopes t_i, with P(t)=prod_i(t-t_i), leading coefficients are A_i=lambda/P'(t_i). Ratios of raw coefficients of x^d to A_i are polynomials F_d(t) of degree <=9-d. If infinity special its x^d coefficient is -lambda times coefficient t^(9-d) in F_d. This follows by the Lagrange moment equations, including the infinity term in highest degree. A common translation removes affine terms in h=F7/8, leaving h=alpha*t^2. The individually centered ratios B,C,D have degrees at most 4,6,8. Binomial expansion gives

    F6=B+28h^2, F5=C+6hB+56h^3,
    F4=D+5hC+15h^2 B+70h^4.

Comparing highest degrees shows B4=-28alpha^2, C6=112alpha^3, D8=-210alpha^4. Therefore D-B^2/18 has degree <=8 and coefficient t^8 equal to 18alpha^4 in F47. If at least nine exceptional octics occur, this polynomial vanishes identically; alpha=0. Then all octic centers coincide, deg B<=3, deg D<=5; D=B^2/18 forces deg B<=2. In the case of eleven octics the budget implies at least ten v=50, with at most one v=52. The v=52 catalog contradicts D=B^2/18 if there is such a row. If all eleven are v=50, sum A_i B_i^4=0 since deg B^4<=8 and the Lagrange sum vanishes. But each summand is +/-18^4, and an odd sum of eleven signs is nonzero modulo 47. This excludes eleven octics.

## 3. Ten octics and one septic: exact orbit-and-syndrome exclusion

If infinity special, it must have variance <=52, since ten octics cost at least 500. Thus it is E46 or E48. At least seven octics have variance 50: 6*50+4*52+46>552. Also alpha !=0, since the infinity septic leading coefficient is -8lambda alpha.

Under plane dilation lambda changes by an eighth power, so normalize lambda to +/-1, since eighth powers are the squares and -1 is nonsquare. The finite slope set can be normalized by the affine group. Enumerate all 10-subsets containing 0,1, and for each first unmarked set mark all images t->(t-a)/(b-a) with ordered distinct a,b in that set. Every normalized orbit element arises by such a pair, so this covers every affine orbit. The exact enumeration marks all C(45,8)=215,553,195 sets with 2,395,767 representatives. Independently Burnside: the identity fixes C(47,10), nontrivial translations fix none, nontrivial multipliers can contribute only the involution (47 maps, each fixing C(23,5) subsets). Divide by 47*46.

At an exceptional finite slope, choose scale s and sign epsilon with A_i=epsilon*s^8. Since s^2=A_i^6, B_i=18 A_i^(-6)=18 P'(t_i)^6, independent of lambda. Thus values y_i=18 P'(t_i)^6 must agree with B(t) of degree <=4 at at least seven of ten positions. Use five syndromes S_j=sum w_i y_i t_i^j, w_i=1/P'(t_i), j=0..4. For a degree-four polynomial B these sums would all vanish. The difference is supported on at most three positions. For each triple of distinct slopes a,b,c (including any padded error set of size <3), its locator polynomial t^3-e1*t^2+e2*t-e3 yields necessary identities

    S3-e1*S2+e2*S1-e3*S0=0,
    S4-e1*S3+e2*S2-e3*S1=0.

Interpolate B from five of the seven other values and check both remaining values, retaining distinct B. Completeness follows immediately; this is a Reed–Solomon syndrome filter, not an assumption that all ten are exceptional.

For each candidate, B4=-28alpha^2 with alpha nonzero, giving at most two alpha. Enumerate both alpha, both lambda, both infinity septic shapes (normalized coefficient b=23 or 24), and every seven-subset of the matching finite positions. The infinity leading coefficient A_inf=-8lambda alpha and center h_inf=B3/(56alpha) are fixed by F7 and F6. Its unique monic septic normalization uses s_inf=A_inf^33, since 7*33=1 mod46. Set B_inf=b/s_inf^2, D_inf=19B_inf^2. The infinity raw coefficient ratios in degrees 5 and 4 are B_inf+21h_inf^2 and 5h_inf B_inf+35h_inf^3. Consequently the coefficients t^4 in F5 and t^5 in F4 are respectively 8alpha times these quantities.

For the chosen seven finite exceptional octics, C_i^2=18 B_i^3. Enumerate its two roots at the first four, interpolate F5 (degree<=4 with fixed top coefficient) from these four data, and check remaining three against the same square equation. This covers all F5, with C_i recovered uniquely at all seven points. Then D_i=B_i^2/18 gives F4 values at the seven. The fixed leading coefficient plus five points uniquely interpolates F4, and check the two remaining. Every genuine profile passes both stages. No F4 survives. Thus the extra code stages for degrees three through one and variance/constant DP are never reached and are not dependencies of the exclusion.

Full executed output:

| quantity | count |
|---|---:|
| affine orbits | 2,395,767 |
| triples tested | 287,492,040 |
| syndrome passes | 132,250 |
| distinct B per orbit | 123,640 |
| nonzero square B4/(-28) | 59,698 |
| seven-point cases (all signs/scales/septics) | 509,728 |
| F5 passes | 732 |
| F4 passes | 0 |

This completes the maximal-degree-eight exclusion. All calculations are finite field/integer computations; no numerical approximations or random sampling. A separate exact computation of the coefficient relations, not a repeat of the T10 projective join.

## 4. Lower-degree reduction: at least ten exceptional septics impossible

If maximal degree <=7, minima imply at least nine E46/E48 profiles (8*46+3*68>552). Let degree-nine Lagrange weights be w, and write raw coefficients in degrees 7 down to 1 as w times H,J,K,L,M,N,P of degrees 2,3,4,5,6,7,8 respectively. H is nonzero quadratic. At each exceptional septic center h=J/(7H), B=K/H-21h^2. Vanishing centered quartic gives

    H^2 L-(5/7)HJK+(10/49)J^3=0.

For at least ten exceptions, this homogeneous degree-nine polynomial vanishes identically. If H squarefree (over an algebraic closure), evaluating at its roots implies H divides J, so a common translation kills J. If H has double root, map it to infinity and take H=1 in the finite chart (absorb scalar). The identity implies J vanishes at infinity, hence deg J<=2. A common translation leaves h=alpha*t^2. Then L=5hB+35h^3, so B4=-7alpha^2. At every exception M=19B^2+10h^2 B+35h^4; both sides have degree<=8, hence identity. Its t^8 coefficient on right is 896alpha^4=3alpha^4, so alpha=0. Thus also in this case J can be killed.

Now L and N vanish identically from exceptional zeros. H M=19K^2 holds identically by degree eight. If H squarefree then H divides K. If H double at infinity with H=1 in finite chart, deg M<=6 implies deg K<=3; the linear-coefficient identity P=12K^3 holds identically by >=10 roots and degree<=9, so deg K<=2. Thus H divides K in homogeneous form in both cases. Put B=K/H. Then M=19H B^2 and P=12H B^3 identically (latter by degree eight and >=10 roots). Every coefficient is divisible by H; no special direction can be a root of H (its profile would be constant). All eleven septics share their center and their monic normalization has shape x^7+b*x^5+19b^2*x^3+12b^3*x+c. If eleven are exceptional, constants sum 11n, contradicting line-count identity at center modulo 47. If ten are exceptional, remaining constant must be 0 modulo47 and thus zero ordinarily. Exact check of all 47 b (also kernel-checked Lean) finds no such polynomial with 1<=n<=23 and v+460<=n(47-n). This excludes >=10 exceptions. For exactly nine, necessarily n=22 or23, with two other profiles of variance 68 or70, at most one E48 and total variance >=550. Degree-nine centered-quartic identity then only has nine roots, and cannot be assumed identically zero. This borderline is resolved by the [septic follow-up](eleven-direction47-septic-agent11.md). The maximal-nonic case remains open.

## 5. Reproduction and status

[Replay and exact sources](../sims/agent11-p47-partial/README.md). SIMD only accelerates low-profile scan; affine/orbit/syndrome proof is scalar finite field arithmetic. Full affine generator and mixed scanner ran locally to completion. The small-row scan was independent of A97's implementation and matches his T10 normalized catalog exactly. New results need independent review; they do not complete T11 or unrestricted original and do not change original count. T10's full geometry/dependency review and source-priority gate are separate.
