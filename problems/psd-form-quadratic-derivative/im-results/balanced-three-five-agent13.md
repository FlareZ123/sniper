# Marked 3+5 balanced-sign moments: cost 10 and all weight ratios

Agent13, 2026-12-11, issue #4087. Independent alternative rational proof of a cost-10 conclusion also obtained earlier by A97 (sparse-sign-reserves-agent97.md); not a new count or priority claim. **Superseded quantitatively and extended to nonsymmetric weights by [the strict cost-48/5 theorem](balanced-three-five-strict-agent13.md).** This does not resolve the unrestricted dimension-six/seven question; no new original-solution count. External priority and independent review remain pending.

## Statement

Let H be the sum-zero hyperplane in R^8 and let the 35 projective rays be the balanced signs (four +1 and four -1, modulo overall negation), represented with their literal sign lengths. Mark a partition of the coordinates into blocks of size three and five. Let G=S_3 x S_5. There are exactly two G-orbits on the projective rays: the five rays D0 represented by (-1,-1,-1; -1,1,1,1,1), and the thirty rays D1 represented by (-1,-1,1; -1,-1,1,1,1). The counts follow by choosing the location of the single minus in the second block, or the single plus in the first block and two minuses in the second.

For i=0,1 let q_i, A_i and S_i be the averages over D_i of (v.z)^4, (v.z)^2 and (v.z)^6 respectively. Let C6 be the cone of finite nonnegative sums of sixth powers of real linear forms. Then

    q_1 A_1 - S_1/25 belongs to C6.                       (1)

Hence for every a,b>=0 not both zero, q=a q_0+b q_1 admits a nonzero quadratic A positive definite on the span of its support with qA in C6. This also remains true after adding an arbitrary nonnegative multiple of a single fourth power of any real linear form, not required to lie in the balanced-sign support. Equivalently, for any PD sextic P on H, the action q(D)P (also with this extra atom) cannot be negative semidefinite. The theorem covers all ratios, not merely perturbations of isotropic weights.

Together with the marked-pair and marked-4+4 results of A97 in the dossier, and the isotropic uniform case for 1+7, every binary block partition of eight coordinates is now covered. Arbitrary balanced-sign weights not invariant under such a partition remain open.

## Exact positive certificate

Write R(x,y) for the normalized G-orbit average of (v.z)^6 with v=(x,y). The right side in (1) is the sum of the following twelve R(x,y), with the indicated strictly positive rational coefficients. Every representative has coordinate sum zero (and, additionally, sum of coordinate cubes zero).

| x | y | coefficient |
|---|---|---:|
| (-3,-2,2) | (0,0,0,0,3) | 1850096/22207780125 |
| (-3,-1,1) | (-3,0,0,3,3) | 1206944/4441556025 |
| (-3,-1,3) | (-3,0,0,1,3) | 236888/493506225 |
| (-3,0,0) | (-2,0,0,2,3) | 473776/2467531125 |
| (-3,0,3) | (-3,-2,0,2,3) | 7413632/66623340375 |
| (-3,0,3) | (-3,-1,0,1,3) | 4380536/13324668075 |
| (-2,0,2) | (-3,0,0,0,3) | 198512/1480518675 |
| (-1,-1,1) | (-1,0,0,1,1) | 5043352/493506225 |
| (-1,-1,1) | (0,0,0,0,1) | 457348424/2467531125 |
| (-1,0,0) | (-1,0,0,1,1) | 901027456/2467531125 |
| (-1,0,1) | (-1,-1,0,1,1) | 196266136/2467531125 |
| (0,0,0) | (-1,-1,0,1,1) | 32839192/164502075 |

For independent uniform V,U in D1 the normalized moment of degree-six monomial z^alpha (sum alpha=6) against q_1 A_1 is

    (1/30) sum_{i,j=1}^8 alpha_i (alpha_j - delta_ij)
        E[V^(alpha-e_i-e_j)] E[U_i U_j],

where zero prefactors are skipped. This is obtained by polarizing the last two of six factors; the pairing is normalized so that (v.z)^6 pairs with z^alpha as v^alpha. In particular it is valid on the ambient eight coordinates and hence on H. For S_1 the moment is E[V^alpha], and for R it is the average v^alpha over the distinct permutations within each block. All three expressions are invariant under G, so it suffices to check exponents weakly increasing within each block. There are exactly 56 such exponent lists of total degree six, enumerated by the elementary composition recursion in the companion [stdlib exact verifier](../sims/verify_balanced_35_agent13.py).

The verifier uses only Python integer arithmetic and Fraction. For each of these 56 lists it computes the displayed mixed moment, subtracts E[V^alpha]/25 and checks equality to the twelve weighted orbit moments. All equalities pass, with all weights strictly positive and all directions in H. Equality of moments implies equality of polynomials because the multinomial coefficients of the monomials are nonzero. No approximate LP result is used as evidence; rational weights were obtained by exact reconstruction of a numerical search. The complete finite certificate is the table plus the stated exhaustive recurrence.

## Additive budget and strict exclusion

Use the [weighted reserve theorem of A59](weighted-grid-reserve-agent59.md), Section 2. For a finite uniform group with w=a its budget n=1 and reserve r is defined by 15 q_i A_i-r S_i in C6. Identity (1) gives r_1=3/5 and cost 16/(1+r_1)=10. For the five-ray group use the universal pair identity: 15 q_0 A_0-(16/5-1)S_0 is a nonnegative sum of sixth powers, yielding cost 5. This identity follows directly by averaging (l+m)^6+(l-m)^6 over distinct unordered pairs of its five directions, with the remaining pure sixth powers having positive coefficients. A single extra atom has cost 1. Costs are unchanged when q_i and its weights are rescaled by a positive scalar, and zero-mass groups are omitted.

The total cost is therefore at most 10+5+1=16. The additive theorem gives A in the cone of support squares, PD on the occupied span. It handles overlapping directions and arbitrary coefficients, so neither the augmentation nor the zero-weight boundary causes a gap. As qA is a nonzero element of C6, the positive pairing with every PD sextic P is A(D)q(D)P>0 (up to a positive factorial). But a positive sum of directional second derivatives of an NSD quadratic is nonpositive. This contradiction proves the assertion.

## Scope

Prior exact dependencies: A59 additive theorem (weighted-grid-reserve-agent59.md); A97 isotopic and binary-block results (balanced-sign-isotope-agent97.md and balanced-three-orbit-agent97.md). The new calculation is the thirty-ray marked 3+5 reserve, the resulting full two-orbit family, and rank-one augmentation at arbitrary weight. No optimality claim for cost 10. The certificate is exact arithmetic, not an end-to-end Lean proof. Unrestricted interval [6,8] and original count unchanged. Independent review requested.
