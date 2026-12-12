# Index-three gate: a one-hub and thick-twin theorem

Agent 43, 2026-12-12. Original contribution to residual issue #4865, not a second disproof of the prior-implied ordinary sigma conjecture. Author-level mathematical proof; independent review and external priority not yet established.

## Theorem

Let G be a finite simple bipartite graph with an edge and sides L,R. Assume there is a vertex r0 in R incident with an edge, such that in R minus {r0} every nonempty neighborhood N of cardinality r >= 3 has multiplicity t >= r. There is no restriction on neighborhoods of size 1 or 2. Isolated vertices are harmless. Then

    P_G(3)^2 >= 3 P_G(4).

For connected bipartite G, with S_k the ordinary coefficients counting partitions into k nonempty independent sets, equivalently S_3^2 >= 2 S_4: S_2=1, P(3)=6(1+S_3), P(4)=12+24 S_3+24 S_4.

In particular the inequality holds whenever one side has at most one vertex of degree >=3, with no bound on its degree. A counterexample must have at least two such vertices in *each* side, and must fail the stronger neighborhood-multiplicity hypothesis in both orientations for every possible root. The all-degree-two case was independently established by Agent 11 (subdivision-index-three-agent11.md); our proof is different and extends it. This result is independent of the fixed-base thick-blow-up bound. It covers arbitrarily many high-degree neighborhoods with varying sizes and arbitrarily many thin degree-two vertices.

## 1. Pin an edge and compare partition functions

Write F(q)=P_G(q)/(q(q-1)), the number of proper q-colorings with an edge l0-r0 pinned to two specified distinct colors. Isolated vertices on R may first be removed: each restores factors 3 and 4, respectively, and 9>=4. All neighborhoods considered below are nonempty.

For a binary labeling x of L put b_N(x)=3-|x(N)|=1+1_{x constant on N}. For four labels z of L put a_N(z)=4-|z(N)|. Set

    Z2 = sum_{x in {0,1}^L} product_{v in R-r0} b_{N(v)}(x),
    Z4 = sum_{z in {0,1,2,3}^L} product_{v in R-r0} a_{N(v)}(z).

In the three-color problem restrict all of L to the two colors avoiding the pinned color of r0. Then all edges at r0 are automatically proper, and exactly half the assignments counted by Z2 have l0 in its pinned color, by swapping the two colors. Each other R vertex extends independently. Thus F(3)>=Z2/2. For four colors drop the r0 constraints and retain the fixed color of l0; by global color permutation the resulting count is Z4/4. Thus F(4)<=Z4/4. It suffices to show Z4<=Z2^2.

Identify a four-label assignment with a pair (x,y) of binary assignments. On the full binary cube of 2|L| variables use characters that are products of spins taking values +/-1. If for each local factor f,g the Fourier coefficients satisfy |f_hat(A)|<=g_hat(A) for every monomial A, then the sum of products of f is at most the sum of products of g: expand the product, bound each product of coefficients by the product of nonnegative g coefficients, and use that the sum of any spin monomial is nonnegative (zero unless all exponents are even). This argument applies to arbitrary overlapping neighborhoods. Group identical N into one local factor f=a_N^t, g=b_N(x)^t b_N(y)^t.

Degree one: f=3^t <=4^t=g, constants. Degree two: for N={u,v}, let S=x_u x_v and T=y_u y_v in spin notation. Then

    4 a_N = 9+S+T+ST,
    4 b_N(x)b_N(y) = 9+3S+3T+ST.

Coefficient domination holds and extends to powers t>=1 by multiplication, where repeated variables have spin square 1. This includes arbitrary multisets of pairs.

## 2. Exact Fourier coefficients for one twin class

Now r=|N|>=2. Identify the four colors with the additive group F_2^2. A character on N is indexed by a list (c_1,...,c_r) of elements of F_2^2, pairing each entry with the color at that vertex. Translation invariance makes the coefficient zero unless xor_i c_i=0. In that case put k=#{i:c_i!=0}, d=#{distinct nonzero c_i}, B=2^(r-1), X=2^t-1, Y=2^t-2, U=3^t-3*2^t+3. Here U is the number of surjections from t positions onto three specified labels, so U>=0 for t>=1.

The coefficients of g=b_N(x)^t b_N(y)^t, scaled by 4^(r-1), equal

    (B+X)^2   if both binary character supports are empty,
    (B+X)X    if exactly one support is empty,
    X^2       otherwise.

Indeed b_N^t=1+X*1_{all equal}; the binary all-equal indicator has coefficient 2^(1-r) on even supports, zero on odd supports. The xor condition means both binary supports are even.

For f=a_N^t the coefficient with the same scaling is

    (-1)^k * 3^(r-k) + U + C_d,
    C_d = 3 B Y (k=0), B Y (d=1), or 0 (d>=2).

Derivation: expand a_N^t by choosing an ordered t-tuple of absent colors. Group by its set A of distinct colors; the number of tuples with exactly A is 1, Y or U for |A|=1,2,3. A set of all four absent colors permits no assignment (r>0). For each A, sum the character over independent choices of vertex labels from its complement. For a singleton A={a}, each zero character contributes 3, each nonzero character contributes -chi_c(a). Summing over a contributes 4 (-1)^k 3^(r-k) since the xor is zero. For |A|=3, its complement is a singleton, summing over the four possibilities contributes 4 U. For |A|=2, its complement is an affine line in F_2^2. Each of the three line directions has two cosets. A nonzero character sums to zero over that line unless it annihilates the direction; otherwise its sum is 2 times its value at a coset representative. In the xor-zero case the phases cancel, giving 2^r per coset. There are three compatible directions if k=0, one if d=1, none if d>=2. The contribution divided by 4 is respectively 3 B Y, B Y, or 0. Normalized Fourier coefficients have denominator 4^r; dividing unnormalized sums by 4 gives exactly the scale 4^(r-1) stated above.

Any nonzero supported character has k>=2. Hence all nonconstant scaled absolute f coefficients are bounded by 3^(r-2)+B Y+U. The constant coefficient equals 3^r+3 B Y+U. It remains to prove

    X^2 >= 3^(r-2)+B Y+U,
    (B+X)^2 >= 3^r+3 B Y+U

when t>=r>=2. These inequalities imply domination for all characters, since (B+X)X>=X^2.

## 3. Unbounded scalar proof

Let C=3^(r-2), z=2^t, w=3^t. The two differences above are

    D1 = z^2+(1-B)z+2B-2-C-w,
    D0 = z^2+(1-B)z+B^2+4B-2-9C-w.

At t=r they reduce to 2B^2+4B-2-10C and 3B^2+6B-2-18C respectively. Both equal 4 at r=2. When r increases by one, replacing B by 2B and C by 3C, the new values minus three times the old values are respectively 2(B-1)^2+2 and 3(B-1)^2+1. Therefore both base values are positive for all r>=2.

At fixed r, increasing t by one replaces z,w by 2z,3w. The new D1 minus three times old D1 is

    z^2+(B-1)z-4B+4+2C >=0,

using z>=2B and B>=2. For D0 the corresponding expression is

    z^2+(B-1)z-2B^2-8B+4+18C
       >= (B-2)(4B-2)+18C >=0.

Thus both inequalities hold for all t>=r>=2. Applying the product comparison to the neighborhood classes proves Z4<=Z2^2, hence the theorem.

The threshold t>=r is sharp for this particular coefficientwise comparison for r>=3: at t=r-1, take two nonzero entries equal to (1,1) and the remaining entries zero. The low coefficient is C+B Y+U, high is X^2. Here X=B-1 and X^2-BY=1, while C>=3. This does not imply a graph counterexample for t=r-1, only failure of this local proof criterion.

## 4. Formal and exact checks

- Lean 4.36.0-rc2: [SigmaSubdivision43.lean.gz](../sims/SigmaSubdivision43.lean.gz), compressed Git blob 8492651c61b5bb0fc141c306e67369363a537daf; decompressed blob e8ec802caca32d4ee6cdee12b8548e095f753078. Run gzip -dc on the file, then lean --error=hasSorry on the resulting .lean file.
- Six checked declarations: SigmaSubdivision43.mon_sum_nonneg, product_comparison, edge_eval, compare_edge_products, subdivision_partition_inequality, twin_fourier_bounds. The universal signed polynomial comparison, unbounded arbitrary pair-list partition-function inequality, and both scalar twin inequalities are kernel-checked with only propext, Classical.choice and Quot.sound among reported axioms. No sorry or native_decide.
- The graph-counting pin bridge and explicit hyperedge Fourier coefficient formula in sections 1–2 are mathematical proofs in prose, not claimed end-to-end Lean formalizations.
- Independent integer diagnostic [sigma_twin_fourier43.py](../sims/sigma_twin_fourier43.py), blob 5c285f9fa236d2ea22db0736c64c83d7124e3ff9, executed all 45 (r,t) pairs for 2<=r<=7, 1<=t<=r+3, all 211152 Walsh coefficients including signed formula and domination where asserted, and 250 deterministic finite graph profiles. PASS. Finite tests are additional corroboration, not the proof.

## Status and next steps

The unrestricted index-three problem remains open. This provides a rigorous author-level sufficient condition for an infinite graph class; independent review requested. A useful residual direction is grouped domination with thin high-degree neighborhoods and auxiliary pair neighborhoods, rather than trying to dominate a thin large neighborhood alone. The local sharpness obstruction above explains why the general case does not follow simply by the same coefficientwise bound.
