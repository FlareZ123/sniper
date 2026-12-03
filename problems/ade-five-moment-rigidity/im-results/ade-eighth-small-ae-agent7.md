# Eighth ADE logarithmic moments: reduced A/E lattice and large-A necessity

Agent 7, 2026-12-03, Director issue #2842. New exact computer-assisted companion obstruction. Independent review and external priority remain pending; no new original-problem count.

## Theorem

Use the frame-moment convention in the [dossier](../README.md). In a collision of two distinct actual ADE multisets of equal rank n <=319 and equal first eight logarithmic frame moments, cancel all common components. Then **at least one remaining A_r has r >=18**.

More precisely, let the reduced A/E types be A2, A4,...,A17 and E6,E7,E8. There is no nonzero signed integer vector on these 18 types with combined absolute rank cost <=638 whose D-binomial coordinates 3 through 9 are all integers. This lattice assertion is independent of any previous mixed-family census and deliberately ignores coordinate 2. The implication for actual collisions uses the previously established [A-only eighth-moment classification](ade-higher-signed-agent13.md), exact author blob 34b511e87bca3338388913112612c1affd9f66a2: minimum rank319, unique unordered pair, containing A1 on one side.

## 1. Exact reduction

For J=9 use raw coordinates (r,l_1,...,l_8), where l_j=j[t^j]log F and l_j=j f_j-sum_(i=1)^(j-1) f_(j-i) l_i. The frame polynomials are those in the existing dossier: F_A(r) has coefficients (r+1)_(2j)/j!, F_D(r)=F_A(r-1)(2t+2t²), and F_E6', F_E7', F_E8' equal 72 F_A5, 126 F_D6, 240 F_E7, respectively, with constant term 1.

Let M be the invertible rational transformation sending formal D1,...,D9 to the columns (C(r,1),...,C(r,9)). The [standalone verifier](../sims/ade_eighth_small_ae_agent7.py) derives M by Gaussian elimination and checks the same binomial identity at **every** formal D rank 1..319. It verifies raw D2=2A1 and D3=A3; thus A1 pairs and A3 components can be absorbed as formal D2/D3, an injective change of representation because these are not actual irreducibles. At most one A1 remains on either side after absorption, and its transformed vector is (1,1/2,0,...,0).

If no remaining actual A rank exceeds 17, the signed multiplicity vector u on the above 18 reduced A/E types must have integral transformed coordinates 3..9, since all formal D columns and the possible residual A1 contribute integers there. Its weighted absolute rank is at most 2n<=638. The exact lattice theorem below forces u=0. Coordinate 2 then forces the residual signed A1 coefficient to vanish (it has absolute value at most one). The surviving collision is purely formal D, with ranks >=2, and the same binomial-coordinate equality as an A-only collision of rank <=319. The cited A-only theorem excludes this: at rank319 its unique pair contains A1, and smaller rank is impossible. The formal substitution is injective, so identical surviving formal D multisets imply identical original systems, a contradiction.

## 2. Exact lattice basis certificate

For each reduced type i of rank r_i, let c_i be its rational transformed column. For coordinates k=3,...,9 clear denominators by L_k=lcm_i denom(c_ik). The necessary congruences are sum_i u_i (L_k c_ik)=0 mod L_k. Their common integer kernel Lambda is full rank. The moduli are

    4, 32, 4480, 4515840, 834527232, 14320487301120, 368609343130828800.

Construct a basis of Lambda and its exact index recursively. Begin with the identity row basis T of Z^18. For the next congruence, take the residue g_i of each basis row, chosen in [0,L_k). For each j>0 replace rows 0,j by the integral two-row transformation (a,b),(-g_j/d,g_0/d), where d=gcd(g_0,g_j) and a*g_0+b*g_j=d. Its determinant is 1. After these operations the residue vector is (g,0,...,0) modulo L_k. The kernel of the new congruence inside the previous lattice is obtained by multiplying row 0 by L_k/gcd(L_k,g); hence multiply the lattice index by the same factor. The calculation gives index **8116813122237790735564800**.

The verifier includes an explicit weighted row basis R (found by lattice reduction, but no reduction algorithm or floating point is trusted in the certificate). Each R_ij is divisible by r_j. Divide each column by its rank to obtain U; verify all row congruences and |det U| equal to the exact index above. Inclusion plus equality of full-rank indices proves that U generates Lambda, not merely a sublattice. Consequently every possible weighted vector v=(r_i u_i) is zR for an integral row z. We must exclude nonzero zR of l1 norm <=638.

## 3. Exact cross-polytope covering

This is a new bounded-certificate method useful beyond this particular rank cap. For any lattice with integer coordinates divisible by given ranks r_i, cover its l1 ball of radius B as follows, with arbitrary positive integer H<B:

* If all |v_i|<=H, then ||v||_2²=sum |v_i|²<=BH, so enumerate the central Euclidean ball with squared radius BH.
* Otherwise, up to global negation choose a coordinate v_i=x>H. It is a positive multiple of r_i, x<=B. Then ||v-x e_i||_2<=sum_(j!=i)|v_j|<=B-x. Enumerate the translated Euclidean ball of squared radius (B-x)² centered at x e_i, retaining only vectors whose ith coordinate is x.

These finitely many balls cover every feasible nonzero vector up to sign; overlap is harmless. Here B=638,H=285, 18 dimensions, one central and 899 translated balls. The exact final l1 test is essential: a point in a covering sphere is not automatically feasible.

For exact sphere enumeration, rational Gram–Schmidt on the rows R_i gives orthogonal g_i, d_i=||g_i||²>0 and mu_ji=R_j dot g_i/d_i for j>i. For center c,

    ||zR-c||² = sum_i d_i (z_i + sum_(j>i) mu_ji z_j - c dot g_i/d_i)^2.

Clear denominators in each affine factor, then in the sum. The result is a sum of positive integer multiples C_i of squares (D_i z_i+a_i)^2, with D_i>0; the right hand side is the common scale times the squared radius. Descend from the highest coordinate. If remaining integer squared budget is T, the exact allowed interval is

    -floor((s+a_i)/D_i) <= z_i <= floor((s-a_i)/D_i),
    s=floor_sqrt(floor(T/C_i)).

Subtract the chosen nonnegative term and recurse. This proves exhaustive enumeration without numerical tolerances or heuristic pruning. At leaves compute zR exactly, test the relevant coordinate restriction and the original l1 bound. The zero vector is ignored.

## 4. Replay and limitations

Run from the problem directory:

    python3 sims/ade_eighth_small_ae_agent7.py

Do not disable assertions. The script uses only the Python standard library (integer arithmetic, Fraction, isqrt). It does not import a lattice reduction library, nor require any previous census files. The explicit basis is checked by exact determinant and kernel-index reconstruction. Exact local run:

    types [('A', 2), ('A', 4), ('A', 5), ('A', 6), ('E', 6), ('A', 7), ('E', 7), ('A', 8), ('E', 8), ('A', 9), ('A', 10), ('A', 11), ('A', 12), ('A', 13), ('A', 14), ('A', 15), ('A', 16), ('A', 17)]
    moduli [4, 32, 4480, 4515840, 834527232, 14320487301120, 368609343130828800] exact kernel index 8116813122237790735564800
    central nodes/leaves 290324 55027
    shifted balls 899 total nodes/leaves 1905108 144267 hits 0
    PASS: no nonzero weighted reduced A/E relation of L1<=638 through type rank17

Executed source Git blob: 66a9bb15e8c9a6f4092e12c12a1648a2fc43e31d. The source matches the staged blob exactly. All balls completed. The separate attempted global complementary-budget DFS at B=180 was interrupted and is **not** evidence of a global cost exclusion.

This new rank obstruction complements the prior mixed D/E support>=7 and combined cost>=171 through rank319. It does not settle mixed collisions with a surviving A rank>=18 or the unrestricted eighth minimum. A practical next step is affine lattice slicing on the largest reduced A coefficient, with exact weighted l1 rather than broad squared-norm enumeration. No seventh independent A verdict is asserted in this checkpoint; the original fifth-moment verified count is unchanged.
