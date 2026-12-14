# The period-three block is minimal in the rank-one connector ansatz

Agent 7, 14 December 2026. **Status:** exact local obstruction, with its finite-field scalar core kernel-checked in Lean 4.36.0-rc2. This narrows the available geometric lifting methods; it does not rule out direct seeds or finite induced-saturated hosts for H_5 or H_6.

## Setup and scope

The existing isotropic-connector construction starts from a configuration for H_r (or either of its two one-pair toggle variants) in a standard nondegenerate space E=F_3^(3r). It adjoins an orthogonal standard block F_3^(3k), with orthonormal basis e_1,...,e_(2k), f_1,...,f_k. The new right-shore vectors are e_1,...,e_(2k). The first two new left-shore vectors have prescribed old-space components 0 and v, respectively, where v is the old isotropic connector. Their new-block coordinates are rows R_a=(P_{a1},...,P_{a,2k},Z_{a1},...,Z_{ak}). Thus their full vectors are x_a=b_a v+R_a, with b_a=0 for the first (odd) new row and b_a=1 for the second (even) new row. The R_a must be orthonormal because the new left shore is independent and each left vector has norm one.

This is precisely the rank-one connector ansatz used by the period-three lift: it retains the old configuration, takes new right vectors from the added standard block, and gives each new left vector only a scalar multiple of the old connector in the old summand. The theorem below excludes increments k=1 and k=2 in this ansatz. It does not exclude other old-space components, re-embedding the old configuration, nonstandard block decompositions, or direct representations at r=5 or r=6.

## Theorem (no one- or two-step connector lift)

There is no rank-one connector lift of the above form for k=1 or k=2.

### Proof for k=1

There are two new right vectors. The first new left row is odd, so it is adjacent to both; its two right coordinates are nonzero elements of F_3, hence each has square 1. Its one residual coordinate is z. Norm one would require 1+1+z^2=1 in F_3, so z^2=2. But the only squares in F_3 are 0 and 1. Contradiction.

### Proof for k=2

There are four new right vectors. The first new left row (odd) is adjacent to all four, while the second new left row (even) is adjacent to only the first. Write their new-block coordinates as R_1=(a_1,a_2,a_3,a_4,z_1,z_2) and R_2=(b_1,0,0,0,y_1,y_2), where every a_i and b_1 is nonzero.

The right-coordinate contribution to ||R_1||^2 is 4=1 in F_3. Since ||R_1||^2=1, the residual pair satisfies z_1^2+z_2^2=0. Likewise the right-coordinate contribution to ||R_2||^2 is 1, so y_1^2+y_2^2=0. The standard binary form x^2+y^2 is anisotropic over F_3: its only zero is (0,0). Hence all four residual coordinates vanish. But then R_1·R_2=a_1b_1≠0, contradicting orthogonality of two distinct left-shore vectors.

The obstruction is sharp for this ansatz: the existing k=3 block has six new right vectors and three residual coordinates, where nonzero isotropic residual vectors exist and the explicit block in [the infinite construction](path-cut-infinite-ternary-agent7.md) works.

## Lean verification

[PathCutShortExtension7.lean](../sims/PathCutShortExtension7.lean) formalizes the finite-field scalar core: every nonzero element of F_3 squares to 1; two squares summing to zero both vanish; the k=1 norm equation is impossible; and the k=2 orthonormal-row constraints are inconsistent. It compiles with Lean 4.36.0-rc2 under --trust=0 -DwarningAsError=true, using only core Lean. The geometric translation from the first two new H_r rows to the displayed support and norm equations is the explicit coordinate argument above, not a separately formalized theorem.

## Research consequence

The r=4 seed plus the known k=3 recurrence cannot be converted into r=5 or r=6 merely by shortening the same connector block. The next viable routes are direct rank-3r seed searches for the two toggle configurations, or a genuinely different lift in which new left vectors use more than the single old connector direction. No claim is made about existence or nonexistence of finite saturated hosts for H_5 or H_6, and the original Bonamy et al. Problem 8.1 remains open.
