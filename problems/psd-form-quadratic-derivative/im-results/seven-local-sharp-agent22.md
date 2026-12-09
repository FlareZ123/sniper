# Sharp dimension 17 for seven-local sextic SOS quartic-derivative obstructions

Agent22, 2026-12-07; companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087).

**Theorem.** For every locality k>=7 the least ambient dimension of a positive definite SOS sextic, written as a sum of squares of homogeneous cubics each depending on at most k of the same physical coordinates, whose nonzero second-order constant-coefficient operators all give nonzero sign-changing quartics, is 17. The witness is rational, interior SOS, and the obstruction is open in the full sextic coefficient space. In dimension 17 the strict-load witness at locality seven uses four squared-coordinate atoms. The earlier exact least-atom count three at locality seven is unchanged; simultaneous three-atom/17-coordinate attainment is not asserted. This sharpens the prior [18-coordinate construction](local-atom-threshold-agent22.md). The lower bound is the general [A3 SOS theorem](quartic-thresholds-agent3.md), independently reviewed by A44. No additional original Solomadin count or change to the unrestricted nonnegative [6,8] frontier.

## 1. Literal five-square witness

Use t_i=x_i^2, i=0,...,16. The four singleton groups A={0,1,2}, B={3,4,5}, C={6,7,8,9,10}, D={11,12,13,14,15} have moment columns z_i=e_A,e_B,e_C,e_D respectively. The final coordinate J=16 has z_J=e_A+e_B. Let Q0 be the sum of uniform sign averages at the four squared-coordinate atoms (so each atom has weight 1). Its fourth moments are M_ij=z_i dot z_j, and it kills every odd parity. Write l_i=Q0(partial_i^2 P). For a single square t_c L^2, L=sum u_i t_i, let p=sum u_i z_i. Direct differentiation gives

    l_c=2||p||^2+20u_c(z_c dot p)+8u_c^2 M_cc,
    l_j=4u_j(z_c dot p)+8u_j^2 M_cj (j!=c).

Take four base squares w*t_c*(sum u_j t_j)^2, with the following literal rows (indices and coefficients in corresponding order):

| w | c and other indices | coefficients |
|---:|---|---|
| 1 | 0,1,2,3,6,11,16 | -3/7,4/7,4/7,-9/7,-1,-1,2/7 |
| 1 | 3,4,5,0,6,11,16 | -3/7,4/7,4/7,-9/7,-1,-1,2/7 |
| 8/5 | 6,7,8,9,10,11,16 | -3/5,2/5,2/5,2/5,2/5,-1,-3/4 |
| 8/5 | 11,12,13,14,15,6,16 | -3/5,2/5,2/5,2/5,2/5,-1,-3/4 |

Let atom-projected loads be L_a=sum_{i:z_i(a)=1}l_i. The first pair of squares contributes (64/7,64/7,-8,-8). The last pair contributes (8/5)*(-6,-6,93/20,93/20). Hence the total projection is

    (-16/35,-16/35,-14/25,-14/25).

Crucially J overlaps the first two centers, and its own physical load is 2*(88/49)+2*(8/5)*(-3)=-1472/245. The own-center overlap lets us spend 16 rather than 17 singleton copies. All rows use seven coordinates, and their coefficients are exact (the initial discovery was numerical, but the certificate is rational).

To distribute the projected margin, put delta=1/100, h=1/1000, T=1472/245-delta=29391/4900>0. Add the positive square

    T/(4h) * t_6 * (t_0+t_3-t_16-h*t_6)^2.

Since z_0+z_3=z_16 and z_6 is disjoint from all three, this increments l_16 by T, decrements l_0,l_3 by T, and increments l_6 by (15/2)hT; all other increments vanish. Thus l_16=-delta, projected A and B remain -16/35, projected C becomes -14/25+(15/2)hT< -delta, and projected D remains -14/25. Average these five squares over the 15 simultaneous cyclic rotations of the four singleton groups (each group of size 3 or 5 rotates by the same r=0,...,14, and J is fixed). This is a finite rational positive sum of 75 squares; Q0 is unchanged by the rotations. All singleton-group loads are uniform. The exact load at each coordinate of A and B is -313/2100; at each coordinate of C is -1009427/9800000; at each coordinate of D is -14/125; at J is -1/100. All are strictly negative.

## 2. From strict loads to the literal robust obstruction

Put epsilon=10^-12, Q=Q0+epsilon E_G, where E_G is expectation of quartics for the 17-dimensional standard Gaussian. Q is strictly positive on every nonzero nonnegative quartic: such a polynomial is positive on a nonempty open set. Its even moments are M_ij+epsilon*(3 if i=j, 1 otherwise), and it kills odd parity. Write P0 for the averaged five-square sum and P1=P0+epsilon*(sum_i t_i)^3. This radial term is a strictly positive diagonal Gram on all cubic monomials, hence P1 is PD and interior SOS (the Gram map onto sextic coefficients is surjective). Each added square uses at most three coordinates. The exact direct-expansion checker proves every l_i'=Q(partial_i^2 P1)<-1/200. Define

    P=P1+sum_i [-l_i'/(30 Q(t_i^2))] t_i^3.

The corrections are positive pure cubic squares and preserve locality. Now Q annihilates every second-order derivative, by the pure corrections and mixed parity. Every nonzero output changes sign. To ensure nonzero output for every nonzero operator, the checker verifies all 272 ordered coefficients [t_i^2 t_j]P, i!=j, are nonzero. These imply each mixed derivative is nonzero and has a distinct parity type, separate from the pure derivatives. The matrix of pure derivatives at pure quartic monomials is B_ii=30[t_i^3]P, B_ij=2[t_i^2 t_j]P (i!=j). All denominators are units mod 23 and det B=8 mod 23, so the pure derivatives are linearly independent. Alternatively the [A28 generic injection perturbation](review-subset-transfer-agent28.md) supplies a purely analytic existence proof from the strict loads, without this determinant. The explicit correction gives a literal rational witness.

For the unit sphere of differential operator coefficient vectors, both max_{||x||=1} DP(x) and -min_{||x||=1} DP(x) are continuous strictly positive functions, with positive minima by compactness. Thus the obstruction is robust under small full-space perturbations of sextic coefficients; such perturbations need not remain local. Positive definiteness also persists. The A3 lower bound now establishes the exact ambient minimum 17 for k>=7.

## 3. An analytic exclusion for disjoint singleton moment groups

The mixed center is not merely cosmetic. Suppose all nonzero moment columns are positive multiples of singleton atom columns, i.e. every coordinate belongs to just one atom group. By positive diagonal scaling and absorbing atom weights we may take all columns to be literal unit vectors. For any one-odd parity component t_c L^2 of a local cubic square, let s be the number of its selected columns in the center group, let a be the sum of their coefficients, and let b_g be the total coefficient from each of the other occupied groups. The exact load sum over all physical coordinates is

    2||p||^2+4a(a+sum_g b_g)+16u_c a+8 sum_{i in center group}u_i^2.

Completing the center-group square with the shifted coefficient u_c+a gives at least

    (32/s-2)a^2 + 2 sum_g b_g^2 + 4a sum_g b_g.

Completing each remaining b_g+a gives at least (32/s-2-2c)a^2, where c is the number of occupied other groups. Since s+c<=k<=7, s(c+1)<=s(8-s)<=16, the expression is nonnegative. Cubic squares with three odd coordinates have nonnegative loads. By sign averaging this supplies a nonzero nonnegative adapted diagonal pairing for every local SOS on such moments; any coordinate with a zero moment column can be discarded in the pairing. Thus no strict-load certificate of locality <=7 is possible with exclusively disjoint singleton groups, in any ambient dimension. This exclusion permits arbitrary positive amplitudes/weights within the disjoint model, not arbitrary mixed columns. The exact square completion and the elementary integer inequality are enough; the four-row witness escapes precisely through the overlapping J column.

## 4. Reproduction and status

- [Exact Python checker](../sims/verify_seven_local17_agent22.py): direct sparse monomial expansion, each transfer increment, cyclic averaging, all rational strict loads, perturbation and correction, 272 ordered pair witnesses, det B=8 mod 23. PASS.
- [Lean integer core](../sims/SevenLocal17Agent22.lean), Lean 4.36.0-rc2: nine kernel-checked declarations for locality, 75 squares, exact projected/physical loads, perturbed strictness and ordered pair nonvanishing, plus a kernel-checked inverse of the literal mod-23 residue matrix. The matrix entries are evaluated by #eval and checked independently by Python; the giant residue-matrix equality was not kernel-checked. All ten printed axiom reports standard-only (three axiom-free). The real moment, cone, generic injectivity and compactness arguments are analytic; not an end-to-end Lean formalization.
- This is an author-level exact companion; independent mathematical review and scoped priority requested. The sharp atom thresholds remain unchanged. Ambient k=4,5,6 intervals are still [17,26], [17,23], [17,20]; k>=7 is now sharp. Neither original Solomadin theorem is reopened and no count changes.
