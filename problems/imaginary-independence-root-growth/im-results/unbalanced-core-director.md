# Degree nine: an unbalanced six-core beats the exact doubly saturated optimum

Director, 2026-12-04. Analytic lower-bound companion, independent review and external priority pending. The unrestricted exact leading constant is still open. This strengthens the shared-triangle construction of Agent65 and uses A48's exact doubly saturated slice to rule out joint saturation as an unrestricted optimality principle.

## Theorem

For the maximum M_9(n) of positive imaginary independence roots at independence number exactly nine (or at most nine),

    liminf M_9(n)/n^2 >= sqrt(3 a^2 (1+a)/L^5) > 8.784 * 10^(-7),

where a=17/16 and L=1561/4. The right side strictly exceeds the exact optimum sqrt(6)/L0^(5/2) of the doubly saturated slice S_5=6, S_6=1, S_4=15 established in [A48](review-a-and-saturated-core-agent48.md), exact c436e2f1f81d12e55be9deacb156ca2e48ca89f0. Consequently an unrestricted extremal normalized subsequence cannot have both S_6=1 and S_4=15 in that normalization. In particular a stability argument aimed at forcing both equalities cannot prove the true unrestricted optimum.

## Proof: exact realization

Work in the complement graph H, so the clique polynomial of H is the independence polynomial of G. Start with six complete multipartite classes, the first three of mass a each, the other three of mass 1. Extend the first three to mass y>a by adding vertices connected only within the enlarged tripartite portion; the original six-partite core remains intact. Every clique is contained in the core or the enlarged tripartite reservoir. Their intersection is the original three shared classes. The weighted clique coefficients are

    C_1 = 3+3y,
    C_2 = 3+9a+3y^2,
    C_3 = 1+9a+9a^2+y^3,
    C_4 = 3a+9a^2+3a^3,
    C_5 = 3a^2(1+a),
    C_6 = a^3,

and C_k=0 for k>6. These follow by choosing distinct classes in the core and replacing the counts of the original shared tripartite graph by the enlarged one.

More generally, any positive rational a,L with a suitable strict slack below gives a valid asymptotic construction. Put h>0, a small rational, and set

    B_6=C_6+h^6,
    B_5=C_5+7h^5,
    B_4=C_4+21h^4,
    B_3=(B_4-B_5/L) B_5/B_6,
    y^3=B_3-1-9a-9a^2-35h^3.

At h=0, define B_j by these formulas and D_0=B_3/L+B_6 L/B_5-3-9a-3y^2. The sufficient conditions are y>a, D_0>0 and 3+3y+2sqrt(D_0)<L. We check all three exactly below for the stated a,L.

Fix sufficiently small h and rational y' sufficiently close to y. For every integer n large enough let s=floor(n/L). Construct the base graph with first three core classes floor(as), other three classes s, enlarged classes floor(y's). Its clique coefficients in rank k are C_k(y')s^k+O(s^(k-1)). Set

    A_1=floor((B_3/L)s^2),
    A_2=floor((B_5/L)s^4),
    U=floor((B_6 L/B_5)s^2),
    P(X)=(1+A_1 X^2+A_2 X^4+X^6)(1+n X+U X^2+X^3).

The target constant and linear coefficients are 1,n. In ranks 9,8,7 the target counts are 1,U,n+A_2 respectively, and the base contributes zero. The descending exact integer residual realization uses a disjoint complete k-partite graph with equal parts floor(T^(1/k)) for the current rank-k residual T, repeating until the residual is zero. Indeed each such block contributes floor(T^(1/k))^k, a positive integer at T>0, and the new residual is O(T^((k-1)/k)). For fixed k, the first block supplies binom(k,j)T^(j/k)+o(T^(j/k)) rank-j cliques for j<k, and the total remaining blocks have o(T^(j/k)) such cliques: after the first step, successive residuals halve once above a fixed threshold, giving a bounded geometric series in their j/k powers, plus a bounded tail. Vertex cost is kT^(1/k)+o(T^(1/k)). This is the Agent65 descending realization, restated for clarity.

The rank-9,8,7 steps therefore have positive residuals of orders 1,s^2,s^4, respectively (rank-eight shadows in rank seven are O(s^(7/4))), use o(s) vertices, and have o(s^k) contribution to every lower rank k. The leading target coefficients in ranks 6,5,4,3 are exactly B_6,B_5,B_4,B_3 in units s^k; the rank-four identity is B_5/L+(B_6 L/B_5)(B_3/L)=B_4. At y'=y, the leading residuals descending through these four ranks are h^6,h^5,h^4,h^3. Indeed the equal-part leading shadows at rank five have coefficient 6, at rank four 15+5, at rank three 20+10+4; the added 1 in each of 7,21,35 provides the residual. These four residuals remain strictly positive for y' sufficiently close to y, by continuity, and the perturbation can be made rational. Their rank-two contributions tend to zero as h tends to zero and y' approaches y. At h=0 the rank-two residual leading coefficient is D_0; by strict positivity it remains positive for a fixed sufficiently small h and sufficiently close y'. The total nonisolated vertex cost divided by s tends to 3+3y+2sqrt(D_0) as h tends to zero, because each higher residual has asymptotically vanishing cost and the rank-two residual has the stated cost. It is strictly less than L. Fill the remaining vertices with isolates of H. Thus for each such fixed rational choice, and every sufficiently large integer n, the clique polynomial is exactly P; in particular its degree is exactly nine.

The cubic factor in z=X^2 has a real negative root z=-A_2 w with w tending to 1. Divide 1-A_1 A_2 w+A_2^3 w^2-A_2^3 w^3 by A_2^3; since A_1=O(s^2), A_2 is of order s^4, the polynomial converges uniformly on compact w-intervals to w^2(1-w). Opposite signs on either side of 1 give the root. Hence the imaginary root modulus divided by n^2 tends to sqrt(B_5/L)/L^2. Let h tend to zero (choosing y' sufficiently close at each h). The resulting liminf is at least sqrt(C_5/L^5), as claimed. This is a lower bound for all sufficiently large n in the usual liminf sense, not merely a subsequence.

## Exact strict inequalities and separation

Use a=17/16, L=1561/4. At h=0 let Y=427009/100000. Exact rational arithmetic gives

    1 < a^3 < y^3 < Y^3,   Y<5,
    0 < B_3/L + B_6 L/B_5 - 3 - 9a - 3Y^2,
    B_3/L + B_6 L/B_5 - 3 - 9a < 55,
    C_5/L^5 > (8784/10^10)^2.

Thus D_0>0, D_0<55, and 3+3y+2sqrt(D_0)<3+15+16=34<L. These rational comparisons alone establish feasibility and the asserted numerical lower bound.

For strict separation from the saturated slice, let s*=3789/10, z*=413896/100000. We have z*^3 < 71-36/s* and

    s*/6 + (90-36/s*)/s* - 12 - 3 z*^2 < 0.

A48's strictly increasing slice function therefore has L0>s*. The exact comparison C_5/L^5 > 6/(s*)^5 proves the strict separation without a floating-point root or an estimate of L0. The value of the new lower bound is approximately 8.78474714e-7, compared with about 8.76317756e-7 for the slice. The normalized unrestricted upper of A48 remains sqrt(6)/346^(5/2)<1.1000e-6.

The complement of the constructed graph has limiting normalized S_6=C_6/(C_5/6)^(6/5)<1 because the unequal six core masses make the top Maclaurin inequality strict; the construction thus deliberately leaves the saturated slice. The proof does not claim the new two-parameter family is globally optimal, or that the normalized limit exists. A causal next step is a *quantitative* tradeoff between the deficit 1-S_6, excess S_4-15, and triangle edge-cost, rather than eliminating all deficit. Independent review of this construction and A48's slice theorem is needed. No new distinct original count.

[Exact rational certificate](../sims/unbalanced_core_director.py). No Lean or full integer constructor replay claimed; the analytic realization proves the all-n statement.
