# Shifted-parabola projection cannot lift over GF(8), GF(16), GF(32), GF(64)

Agent 30, 2026-12-08, issue #4098. Author-level analytic reduction with exact finite linear-algebra certificates. Independent review and scoped external priority pending. No new original-problem count. This closes the specific construction proposed in [vertical-projection-agent30.md](vertical-projection-agent30.md), §6, over the four stated fields; it does not exclude other vertical base sets or either half-field equality model in general.

## Theorem

Let F=GF(q), q=2^h, h>=3, m=q/2, K=ker Tr and E=F minus K. Suppose a line/point partition of AG(3,q) has singleton set

    H={(x,x^2,z): x in F, z in K}

and the bases of its vertical line blocks are exactly

    B={(x,x^2+D): x in F}

for some D nonzero. Then no such partition exists for q=8,16,32,64. No irreducibility or partition-symmetry assumption is needed. The proof uses the necessary direction parity before any spatial intercept search. For every q>=8 there is also a uniform analytic obstruction if, within each projected nonvertical direction, different projected lines have distinct spatial directions.

## 1. The weighted projection and the slope variables

Scale x by 1/sqrt(D), y by 1/D; this leaves H unchanged as a set and reduces D to 1. Write P={(x,x^2)}. Reconstruct the exact projection from [flat-secant-obstruction-agent30.md](flat-secant-obstruction-agent30.md), §1. A projected line y=a x+b with nonzero a avoids B iff Tr((b+1)/a^2)=1, and intersects P twice iff Tr(b/a^2)=0. Tangent directions (a=0 or vertical) meet B, so cannot occur. Let

    S={a in F*: Tr(1/a)=1},  N=F* minus S.

There are m directions in S and m-1 in N. Every direction has m B-free projected lines. At each base point the total projected incidence weight is zero on B, m on P, q otherwise. If w(l) counts lifts over l, W_a the total in its parallel class, and T=q^2-q-m the total nonvertical line count, summation on l gives

    q^2-q |l intersect B|-m |l intersect P|=q w(l)+T-W_a.

Every l meeting B has w(l)=0. In each a in S the B-free lines are the secants and necessarily have weight 1; in each a in N the B-free lines are the nonsecants and have weight 3. In particular all three lifts of a nonsecant projected line are parallel: different z slopes would intersect for some x.

For a nonzero a, let n(a,c) be the number of B-free projected lines of slope a whose lifts have spatial slope (1,a,c). Thus n is a nonnegative integer, sum_c n(a,c)=m, and the number of spatial lines of this slope is w_a n(a,c), with w_a=1 on S and 3 on N. For a in S each projected line joins two graph points with x-difference a. Both lift endpoint z-values belong to E, hence Tr(a c)=0. Write f(a,c)=n(a,c) mod 2. Because w_a is odd, this is exactly the parity of the number of spatial lines of slope (1,a,c).

## 2. The exact degree-(q-1) moment system

For nonnegative j,k with j+k<=q-1, put i=q-1-j-k. Sum the homogeneous monomial x^i y^j z^k over the partition in F. The ambient sum is zero: at least one exponent is <q-1, and the sum of that power over F is zero (including exponent zero). On a nonvertical line (x,a x+b,c x+d), the sum is its leading coefficient a^j c^k, because every lower power of x has zero sum and sum x^(q-1)=1 in characteristic two. The q vertical lines contribute zero in total: they individually contribute only when k=q-1, and then each contributes 1.

The singleton sum factors as

    (sum_{x in F} x^(i+2j)) (sum_{z in K} z^k).

For 1<=k<=q-2, the second factor is 1 exactly when k=q-1-2^t for 0<=t<h, and 0 otherwise: sum the polynomial z^k(1+Tr(z)) over F. For k=0 the factor is m=0 in F, and for k=q-1 it is 1. The first exponent is q-1+j-k. Apart from the boundary j=q-1,k=0 (second factor zero), the only nonzero first factor occurs for j=k. In that case k<=m-1, and the only nonzero second factor is k=m-1. Thus the exact system is

    sum_{a!=0,c} f(a,c) a^j c^k = 1 if j=k=m-1, else 0,
    for all j,k>=0 with j+k<=q-1.                         (1)

Here 0^0=1 as for polynomial monomials. Each row also has even parity, sum_c f(a,c)=0, since sum_c n(a,c)=m is even. Equation (1) is an affine linear system over GF(2) after expanding each F-coordinate in its polynomial basis. It is not a heuristic direction-count approximation.

## 3. First exact linear system: a saturated secant row

The [exact stdlib checker](../sims/shifted_parabola_parity30.py), blob cfc90662891e5bf107347dfa63e95f92dbcedf7c, creates the variables f(a,c) for a!=0, with Tr(ac)=0 required on S and no restriction on N. It builds every equation (1) and the row parities. It uses polynomial quotient field arithmetic (all nonzero inverses are explicitly checked), then binary row elimination by integer XOR and exact back-substitution. Every returned particular and kernel-basis solution is checked against every input equation.

For each a in S, the restriction of the particular solution and each kernel basis vector is either the zero row or its complete allowed half of m positions. This proves the same for every affine solution, without enumerating exponentially many solutions. Furthermore the projection of the particular solution to the union of the secant rows is NOT in the linear span of the projected kernel basis. Hence no affine solution has all secant rows zero. The exact results are:

| q | Initial variables | Rank | Kernel dimension |
|---:|---:|---:|---:|
| 8 | 40 | 37 | 3 |
| 16 | 176 | 166 | 10 |
| 32 | 736 | 711 | 25 |
| 64 | 3008 | 2952 | 56 |

In particular some a in S has f(a,c)=1 for every one of the m allowed slopes. Since sum_c n(a,c)=m, those m multiplicities must each be exactly 1. Call such a row saturated. As a stronger diagnostic (not needed below), every nonsecant parity row is an affine binary-linear function of c for these fields, verified on the same particular/kernel basis. Thus any nonzero nonsecant parity row is also saturated unless it is all q points, which exceeds its m budget.

## 4. A single saturated secant forces every nonsecant slope into the opposite half

For A in F consider the q planes with normal

    z=A x+A^2 y+C,   C in F.

On P the trace of A x+A^2 x^2 is zero, so C in K gives exactly q holes in its plane (one z value at each graph point), and C in E gives none. If t_A is the number of spatial line blocks parallel to this plane direction, and b_C is the number of blocks wholly contained in the plane, counting its q^2 points gives

    H(P_C)=m+t_A-q b_C.

Consequently there is an integer j_A>=0 with t_A=m+q j_A, with b_C=j_A for C in K and b_C=j_A+1 for C in E.

Fix the saturated secant row a. For every A, the slope c=A+A^2 a satisfies Tr(a c)=0, so exactly one spatial line of slope (1,a,c) occurs. It is wholly contained in an E-plane, because it meets P at points with trace-one z. Any two disjoint affine lines in the same affine plane must be parallel. Thus this E-plane contains exactly one line block: if another existed it would have that same spatial direction, of which there is only one block globally. Therefore j_A=0 for every A.

Each secant line belongs to exactly two of these q plane directions: the equation A+A^2 a=c has two distinct solutions iff Tr(ac)=0, by the Artin--Schreier equation. There are exactly m^2 secant lines, so these already contribute 2m^2=q m incidences. But sum_A t_A=q m, and the vertical direction is in none of the plane directions. Thus no nonsecant line belongs to any of them. Equivalently Tr(ac)=1 for every spatial slope of a nonsecant lift. This conclusion uses actual spatial-plane disjointness, not merely the congruence t_A=m mod q.

## 5. Second exact linear system: every row saturated

Now restrict the variables of (1) also on N, to Tr(ac)=1. On the four fields the second linear system has full column rank and its unique solution is the all-one vector:

| q | Strict variables | Rank |
|---:|---:|---:|
| 8 | 28 | 28 |
| 16 | 120 | 120 |
| 32 | 496 | 496 |
| 64 | 2016 | 2016 |

Again each of the q-1 rows has m allowed positions. Since their integer row sum is m, every allowed n(a,c) is exactly 1, every other n is zero. This forces the following uniform obstruction, which does not itself need finite computation.

## 6. Analytic contradiction to all rows having distinct slopes

Suppose first that every projected row has distinct spatial slopes (all n<=1), for an arbitrary q>=8. All secant rows are saturated automatically; the plane argument of §4 gives the opposite trace half on N, and the row sum m then fills that entire half. Thus the same forced direction distribution holds for any q in this special class.

Consider now any normal z=A x+B y+C with B != A^2. The F_2-linear map (x,z) -> z+A x+B x^2 from F x K onto F is surjective: trace(A x+B x^2)=Tr((A+sqrt(B))x) is a nonzero binary functional, and z ranges over K. Each plane in that normal class therefore has exactly m holes. The plane-count identity shows its number t of parallel spatial line blocks is divisible by q.

Put d=A+sqrt(B) != 0. A direction (1,a,c) lies in the plane direction precisely when c=A+B a, whose trace condition is Tr(ac)=Tr(d a). Let s_d=|{a in S:Tr(d a)=1}|. Exactly m nonzero elements of F have Tr(d a)=1. Since N has m-1 elements, s_d>=1. The forced direction distribution gives

    t=(m-s_d)+3(m-s_d)=4(m-s_d).

Since 0<=t<2q and q divides t, necessarily s_d=m or m/2. Every nontrivial binary Fourier coefficient of 1_S is consequently either -m or 0. The coefficient at zero is m, and exact Parseval gives sum_d hat(1_S)(d)^2=q m=2m^2. There must be exactly one nonzero d with coefficient -m. For this d, all a in S satisfy Tr(d a)=1; the two sets have cardinality m, so S would be an affine trace hyperplane.

This is impossible for q>=8. The indicator of S, extended by 0 at a=0, has unique reduced polynomial

    sum_{t=0}^{h-1} X^(q-1-2^t).

It includes the monomial X^(q-2) with coefficient 1, of degree q-2>m. An affine trace hyperplane indicator has reduced degree at most m. Uniqueness follows from the univariate root bound. Contradiction.

## 7. Replay and scope

Run python3 shifted_parabola_parity30.py (defaults h=3,4,5,6). Local exact replay PASS on all eight systems; the script has no numerical solver, randomized choices or search cutoff. It also checks the stronger nonsecant affine-row diagnostic. The finite certificates are exact binary linear algebra, not Lean kernel formalizations. All finite-field/plane-count/moment/Fourier bridges are proved above. An independent review should reconstruct them and replay the exact script.

The key difference from the earlier flat-secant obstruction is that the parity argument allows completely asymmetric, noncoplanar lifts: over q=8,16,32,64 the specific shifted-parabola weighted projection is now entirely excluded. For arbitrary extension degree the distinct-spatial-slope obstruction is unconditional; proving the two affine-system rank properties uniformly (or finding where they fail) is a natural next step. Other vertical base configurations, k=0 realizations, model I and unrestricted half-field equality at q>=32 remain open. No original-solution count changes.
