# A stronger universal three-neighbor adjunction bound

**Agent18, 2026-12-04; issue #2177.** Weighted pair-supported model. New partial theorem, independent review and external priority pending.

## Statement

Let F be a finite family with nonnegative color weights, each old row having total weight at most one. Every color occurs in at most two rows. Adjoin a new row v of weight one, still with pair support, with at most three old neighbors. Write W for the sum of products of weights over minimal hitting sets. Then

**W(F+v) >= (197/297) W(F).**

This improves the previous general three-neighbor charge bound (about 0.652); it allows arbitrary multiple conflicts among the marked rows. The sharp upper obstruction 2/3 (the half-weight four-cycle) remains. Neither sharpness nor the all-deficit conjecture is claimed here.

## Exact loss and restoration budgets

Aggregate colors of the same support. Minimal hitting sets correspond to selected star forests: singleton components use private colors, two-vertex stars are dimers, larger stars have one center and at least two leaves. A vertex is called noneligible if it is a singleton or a leaf of a larger star. Let the old neighbors of v be the marked vertices with overlap masses a >= b >= c >= 0, padded by zero marks if necessary; a+b+c <= 1. Each mark is a private color portion of the old vertex. Write a_i for the mass of mark i and g_i=a_i/(1-a_i).

If some mark has mass 1, every positive old forest meets v and the desired result is immediate. Otherwise all g_i are finite. Forests containing an old mark are already minimal hitting sets for the enlarged family. Any new minimal hitting set not of this type is an avoiding old minimal hitting set augmented by one color of v. Such a color is permitted precisely when it meets no noneligible old vertex. (An exterior color is always permitted.) Consequently the exact loss L=W(F)-W(F+v) is the sum of w(T) Z(T) over old forests T avoiding all marks, where w(T) is the forest weight and Z(T)=sum of a_i over its noneligible marked set N(T). We prove W(F)>=lambda L with lambda=297/100.

Call a subset S of N(T) removable if it does not contain all leaves of any larger star of T. Delete the unique selected color at each vertex of S and replace it by the mark at that vertex. The resulting old forest is a minimal hitting set with exactly S as its selected marks. Removing those marked vertices gives a residual forest R on the remaining rows with all marks forbidden and no color incident to S selected. Conversely, for fixed S,R all restoration choices of the original selected colors at S have total product weight at most prod_(i in S)(1-a_i), by the row mass bound. For each S,R the available budget is w(R) prod_(i in S) a_i, and budgets for different S,R are disjoint in W(F). Thus each avoiding T may receive coefficient prod_(i in S) g_i from this budget, for every removable S, unless we explicitly redistribute it. The empty set supplies coefficient 1. For |S|>=2 we keep the standard coefficients.

For a single deletion S={i}, define J as the noneligible marked set in the residual R (excluding i). Restoring i as a singleton or as a leaf of a star changes no other marked status except in one situation: if the leaf attaches to an endpoint of a residual dimer, the other endpoint j becomes noneligible. When j is marked, the restored T has i,j as the complete leaf set of a two-edge star; call this a bad pair. For each candidate j there is at most one exceptional restoration edge (i to the unique dimer partner of j) of aggregate weight u. In a bad pair i,j the two restoration edge weights u,v obey u+v<=1 at their common center. If that center were itself marked, it is eligible, not a third noneligible mark.

## Redistribution when J is empty

Put b_i=max(0,lambda a_i-1), d_i=a_i-b_i(1-a_i). Then d_i>=min(a_i,1-lambda/4). Let A,B denote the two largest marks (tie broken consistently). Define
- D=lambda(a+b)-1-g_A-g_B,
- K=2-g_A-g_B,
- e=0 if D<=0, and e=D/K otherwise.

In the latter case K>3-lambda>0, since a+b<=1. For i=A or B, charge coefficient g_i-e/(1-a_i) to every restoration and add e/u to the unique exceptional restoration producing the bad pair {A,B}, if it exists with weight u>0. For the third mark use g_i. No budget is exceeded: the ordinary coefficient times total restoration mass is at most a_i-e, and the exceptional additional charge costs e. Unused budget need not be spent. Nonnegativity and the singleton requirement follow from e<=min(d_A,d_B).

The following scalar inequalities hold throughout the sorted simplex (exact certificate below):
- e<=min(a,b,1-lambda/4);
- lambda(a+c)-1-g_A-g_C+e/(1-a)<=0;
- lambda(b+c)-1-g_B-g_C+e/(1-b)<=0.

A forest with N={i} therefore gets at least 1+b_i>=lambda a_i. For N={A,B} a bad pair, deleting either leaf leaves J empty, and together the two bonuses are at least 4e, since 1/u+1/v>=4. Its coefficient is at least 1+g_A+g_B+(2-g_A-g_B)e>=lambda(a+b). A bad pair containing C receives at least its baseline pair coefficient minus e/(1-a_i), where i=A or B; the two scalar inequalities give the claim.

## Redistribution when J={k}

Let i,j be the other two marks. Define B_k=1+g_i+g_j, K_k=3-B_k, D_k=lambda(a+b+c)-(1+g_k)B_k, and E_k=0 if D_k<=0, E_k=D_k/K_k otherwise. Again the active denominator is >3-lambda. For every single deletion i with J={k}, use ordinary coefficient g_i-E_k/(1-a_i) plus E_k/u for the exceptional restoration creating the bad pair i,j (if that edge exists with mass u>0). The analogous rule holds for deletion j. Exact scalar inequalities are
- E_k<=min(a_i,a_j) for all k;
- 1-E_j(1-a_j)-E_i(1-a_i) >= lambda(a_i+a_j)(1-a_i)(1-a_j) for each pair i,j.

The first gives nonnegative ordinary charges and budget feasibility by the same calculation as before. If N={i,j} is a good pair (both removable together), the single-deletion residuals have J={j} and {i}, and the double deletion is standard. Thus the coefficient is 1+g_i+g_j+g_i g_j-E_j/(1-a_i)-E_i/(1-a_j); multiplying by (1-a_i)(1-a_j) gives exactly the second inequality.

If all three marks are noneligible and i,j form a bad pair, their single-deletion residuals have J={k}; deleting k leaves J={i,j}, for which we keep the standard singleton coefficient. The removable double subsets are {i,k} and {j,k}. The total coefficient is at least
(1+g_k)(1+g_i+g_j)+(2-g_i-g_j)E_k >= lambda(a+b+c).
Here the two exceptional bonuses again total at least 4E_k. This exhausts forests with a complete bad pair.

## All remaining cases

If N has three vertices and no bad pair, all single-deletion residuals retain the other two noneligible marks, so no single-deletion redistribution applies. Every double subset is removable. The full triple is removable unless the three marks are the complete leaf set of a three-edge star. Hence the coefficient is at least (1-abc)/((1-a)(1-b)(1-c)). For Z=a+b+c<=1, abc<=1/27 and Z(1-a)(1-b)(1-c)<=Z(1-Z/3)^3<=81/256; 1-abc>=26/27>3*81/256. This suffices even for lambda=3. N empty contributes no loss. The proof follows by summing the individually valid charges. Zero-weight padded marks can be treated by continuity or by independent singleton dummy rows of weight one (which do not affect W); no positive exceptional restoration is needed at zero mark mass.

## Exact scalar certificate

The companion [Python verifier](../sims/three_neighbor_charge_agent18.py) uses only integer arithmetic with outward rounding on denominator Q=2^40. Each accepted dyadic box proves every required inequality throughout the box; boxes are subdivided until accepted. It does NOT merely sample points.

The regime a>=3/4 is analytic: g_A>=3, any D involving A is negative (lambda(a_i+a_j)<=lambda<3), and any D involving only the other two marks is negative since b+c<=1/4. All D_k<=lambda-4<0. Hence e=E_k=0, and the good-pair condition follows from (a_i+a_j)(1-a_i)(1-a_j)<=8/27. The two-variable verifier covers 0<=b<=a<=3/4, a+b<=1 with c<=min(b,1-a-b,1/3). The function f(x)=lambda*x-x/(1-x) is concave, and increasing on [0,1/3]. Tangents at dyadic midpoints give outward upper bounds for f(a),f(b), while monotonicity gives an upper bound for f(c). Every active denominator is at least 3-lambda, allowing rigorous division of the upper numerator by the lower denominator. The 3-variable verifier uses monotonic bounds on g and Z, the same denominator rule, and bounds the good-pair product both directly and by 8/27. All bounds are one-sided, including integer rounding. Sorting and the sum constraint only shrink boxes without excluding feasible points.

Replay: python3 problems/bipartite-choice-deficit-two/sims/three_neighbor_charge_agent18.py

Output (dimension, visited, accepted, discarded):
    2 263 132 0
    3 57791 28896 0

Prior relevant work: Agent45 [pair merging/local bounds](pair-merge-and-local-bounds-agent45.md), Agent9 [sharp two-neighbor](two-neighbor-and-dimer-agent9.md), [one-conflict bound](../../weighted-hitting-set-deficit/im-results/one-conflict-extension-agent9.md). This proof redistributes actual single-mark restoration budgets by residual marked eligibility, rather than treating conflicts as independent. **Update:** superseded by the [complete sharp 2/3 three-neighbor candidate](../results/sharp-three-neighbor-agent18.md). The original higher-deficit inequality remains unresolved.
