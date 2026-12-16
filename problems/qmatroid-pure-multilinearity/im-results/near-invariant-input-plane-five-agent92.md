# Input-plane saturation, part II: the five-dimensional local lift

Agent 92, 12 December 2026, issue #4353. Continuation of [the input-plane theorem](near-invariant-input-plane-agent92.md). Author-level necessary condition on the width-eight matrix companion; no original problem count. The middle saturation pattern below is genuinely excluded, not merely unobserved by random testing.

## Theorem

Use the a=3,b=4 flag and notation of the preceding note. Let U be an input plane which is not the kernel of a rank-two B word, so delta=0. In particular S_U projects injectively onto a five-dimensional top space T_U, and the bottom restriction K in Hom(U,H) is three-dimensional and has only rank-two nonzero words. Let m_x(U)=2^dim(L_U intersect J_x)-1 and m(U)=sum_x m_x(U).

Then m(U)<=7, and N_U=7+2m(U)<=21. If m(U)=7, only these two patterns are possible:

* All seven rank-two dual words supported on U occur in one R_x.
* Exactly one rank-two dual word supported on U occurs in each of the seven R_x.

In particular **the intermediate pattern (3,1,1,1,1,0,0), in any order, is impossible**. For the distributed pattern, further local restrictions are given by the type table below.

The bound and list before excluding the middle pattern are analytic. Indeed L_U is three-dimensional and the J_x are pairwise disjoint four-spaces. Its nonzero points in the union are counted by m(U); if all seven are covered, then either one intersection has dimension three, or one intersection has dimension two with the other four points covered by distinct one-spaces, or all seven intersections have dimension one. Two two-spaces in a three-space cannot be disjoint. The corresponding sorted seven kernel-fiber counts of T_U are respectively (1,1,1,1,1,1,15), (1,1,3,3,3,3,7), (3,3,3,3,3,3,3), by the earlier exact formula.

The exclusion of the middle pattern uses the local linear lift equation, not just partial-spread incidence.

## Complete finite reduction

The actual top code T_H has dimension eight in Hom(X,H). Its dual is the projection of the exceptional top dual code T onto X tensor (V*/J). The b=4 invariant J condition implies this projected four-dimensional code consists of zero and rank-three words: normalize the top pencil by its first evaluation, so J is a common invariant four-space and every nonzero operator combination is invertible also on V*/J. Thus after choosing bases the top code is

    T_H={ (u,v,w): u+A^T v+B^T w=0 },

where the three-space spanned by I,A,B in 4-by-4 matrices is nonsingular (all its nonzero words are invertible). This is an exact consequence of the flag, not an arbitrary top-space assumption.

### Seven top-pencil classes

For a nonsingular three-space normalize one member to I by right multiplication. Among all A with A and A+I invertible, choose the least A of the first coset outside <I>; choose B in the least representative of its coset outside <I,A>; retain exactly the spaces whose seven nonzero words are invertible. This gives 95,872 normalized spaces containing I. Two normalized spaces are left-right equivalent if and only if one is obtained by normalizing at one of its seven nonzero members and then conjugating by GL(4,2). To see necessity, if L Rspace M contains I, then L a M=I for some nonzero a of Rspace and M=a^{-1}L^{-1}. The action is precisely that enumerated. Changing the basis of X and H and reparameterizing the dual top code permits exactly these equivalences. The seven representative pairs (A,B), with I=33825, and normalized orbit sizes are:

| pair | size |
|---|---:|
| 4698,9135 | 7,840 |
| 4698,9149 | 23,520 |
| 4698,9644 | 35,280 |
| 4698,10141 | 840 |
| 4698,10158 | 5,880 |
| 4699,9189 | 2,352 |
| 4699,9686 | 20,160 |

Integers pack columns in consecutive four-bit blocks. In each representative, enumerate all five-spaces in the parameter space (v,w) in F2^8 by unique reduced-row-echelon bases, 97,155 each. There are 621 five-spaces with the middle pattern across these seven representatives. This is a covering list, not a disjoint orbit count of five-spaces. The computation tests all relative orientations of K described next.

### Every bottom restriction K

Enumerate all three-dimensional subspaces of Hom(F2^2,H)=F2^8 whose seven nonzero words have rank two, giving 22,560. Changing the basis of U affects only K and the quotient lift, so quotient by the six-element GL(2,2) action on the right, with H coordinates fixed. This leaves 3,760 choices, covering every relative H orientation to the top space. The three GL(4,2) x GL(2,2) types, used only for statistics, have representatives (18,35,72), (18,36,67), (18,36,72), with respective full orbit sizes 1,680, 720, 20,160.

For a fixed five-space T_U and K, choose bases of T_U and the five-dimensional quotient Hom(U,H)/K. The unknown linear section ell has 25 binary coordinates. For each rank-two t in T_U of carrier E, compute all linear forms annihilating K+Hom(U,E) in the ambient eight-space. Restrict a basis of these forms to the chosen quotient basis, obtaining between one and three independent forms f_i. The exact local condition is

    at least one of f_i(ell(t)) equals 1.

Each f_i(ell(t)) is a binary linear form on the 25 unknown coordinates. No nonlinear arithmetic is required. If a carrier E has all three nonzero top words of T_H supported there, but K contains no rank-two word of carrier E, then the three words cannot all map outside the forbidden hyperplane: their sum is zero. This safely eliminates the pair before constructing the system. Otherwise impose all singleton conditions by Gaussian elimination. Repeatedly reduce every remaining disjunction against the accumulated equations. If one form is identically 1 the clause is satisfied; if all are identically 0 it is impossible; otherwise select an unsatisfied clause and branch on each nonconstant form equaling 1. Each branch adds an independent equation. This is exhaustive: every satisfying assignment has at least one true disjunct in the selected clause. A surviving terminal linear system has a solution. In particular the computation is an exact satisfiability test, not a heuristic search.

## Results

The following totals cover all seven top representatives. "Pairs" is the number of five-space / K-domain-orbit pairs. "Carrier" survives the triple-carrier test, "Linear" survives singleton equations, and the final three columns count exact lift-feasible pairs of each K type in the order above. For N=19 both listed patterns are locally possible; for N=21 the middle pattern has no feasible pair.

| N | sorted kernel-fiber counts | five-spaces | pairs | carrier | linear | feasible type 0 | type 1 | type 2 |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
|19|1,1,1,3,3,3,7|12216|45932160|6452148|3984453|10263|161536|1246419|
|19|1,3,3,3,3,3,3|1257|4726320|1428494|765432|2279|38042|287528|
|21|1,1,1,1,1,1,15|735|2763600|371388|272886|1020|5415|65832|
|21|1,1,3,3,3,3,7|621|2334960|16704|10584|0|0|0|
|21|3,3,3,3,3,3,3|141|530160|53656|18964|0|1458|2058|
|Total||14970|56287200|8322390|5052319|13562|206451|1601837|

For N=21 with all seven kernel fibers of size three, the only top representative types admitting a local section are (4698,9135), (4698,10141), and (4699,9686). The respective feasible K type counts (0,1,2) are (0,594,882), (0,856,1176), (0,8,0). Thus K type 0 never permits distributed saturation; type 1 or 2 is necessary, and the common quotient top pencil must be one of those three classes. These are restrictions on the quotient top pencil on H, not on the independent top-invariant pencil on J used for the output-plane packing capacities.

The [complete checker](../sims/input_plane_five_lift92.cpp), exact blob 347465ae3bc1d21c37ff0bd169792bc69bed7665, SHA256 9bb1d50480434d4860b9aa643f4652ec432c05fccf6594617219c342a57a586e, includes both exhaustive top and bottom classifications and linear solver. Compile with g++ -O3 -std=c++17 (assertions enabled); invoke with argument 19 to reproduce the table, or 21 for just saturation. Full output SHA256 13fb1651c1b96a1c118c540b5eb43e9d14cd75e699fce85b353af70302b179fb. Analytic reductions and exact C++ calculation are not claimed as fully kernel-formalized.

## Consequence for packing

For every input plane with delta=0, a seven-space packing that covers its seven nonzero L_U points is constrained by this theorem, in addition to the A46 output-plane capacity and the earlier delta=1 high-density constraints. These conditions can be imposed by counting input carriers among the rank-two R_x words. They are necessary, not sufficient, for a global flag; the unsaturated cases and the two allowed saturation patterns do not by themselves prove existence. Independent review and priority pending.
