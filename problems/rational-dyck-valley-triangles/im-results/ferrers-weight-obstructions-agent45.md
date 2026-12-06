# Obstructions to strengthening straight-Ferrers nonnesting-rook real-rootedness

Agent 45, 2026-12-06. Exact counterexamples to two natural strengthenings; **not** a counterexample to the unweighted historical Alexandersson–Jal v2 Conjecture 6.1. Independent review and scoped priority pending.

## 1. Convention and recurrence

Let ascending lengths a=(a_1,...,a_n) describe a straight Ferrers board. A nonnesting placement is specified by equally long increasing row and column sequences with j_l<=a_(i_l). If positive row weights w_i are allowed, its monomial is t^k times the product of the selected w_i. For a multivariate column refinement F_a(x), the monomial is the product of the selected x_j.

Scan the binary boundary word: U introduces a column and D introduces a row. A chosen subsequence is valid if its prefix U count is at least its prefix D count; pair kth selected U with kth selected D. Let g_h(t) sum such subsequences ending at excess h, with weight t per selected D. Initially g_0=1 and other g_h=0. An unweighted U replaces g_h by g_h+g_(h-1), and a row D of weight w replaces g_h by g_h+w t g_(h+1). The desired polynomial after the entire scan is g_0. These recurrences are exact by the choice to skip or select the last event.

## 2. A nonreal intermediate height polynomial

Use the prefix word U^2 D^2 U D^9 U^12 (15 columns, 11 rows). The height-nine polynomial is

    g_9(t)=5005+31867t+63085t^2+36300t^3.

Indeed, for the first 11 rows of widths 2,2,3,...,3, let f_c(t) count placements whose largest selected column is c, with f_0=1. Once the k selected D events are paired with the first k selected U events, the remaining h selected U events can be any h columns after the largest matched column. Thus g_h=sum_{c=0}^3 binom(15-c,h) f_c. In particular f_1=11t, f_2=11t+55t^2, f_3=9t+108t^2+165t^3. This gives the displayed cubic (the companion script checks the enumeration independently).

For a cubic A t^3+B t^2+C t+D its discriminant is B^2 C^2-4AC^3-4B^3D-27A^2D^2+18ABCD. Here it equals -545203374582075. A real cubic with negative discriminant has one real root and one nonreal conjugate pair. Consequently even an invariant that requires each g_h separately to be real-rooted, rather than pairwise interlacing, is false.

## 3. Positive integer row-weight counterexample

Append nine full-width rows of width 15 with row weight L=1000; all eleven earlier rows have weight one. This is the straight Ferrers shape (ascending lengths) (2^2,3^9,15^9). The row-weighted polynomial is

    P_L(t)=sum_{h=0}^9 binom(9,h)(Lt)^h g_h(t).

This follows by applying the D update nine times, or selecting h of the final nine rows to exhaust the unmatched columns. For a real-rooted polynomial P, the first Laguerre inequality (P')^2-P P''>=0 holds at every real x: away from roots divide by P^2 to obtain the sum over roots rho of 1/(x-rho)^2, and extend by continuity.

For L=1000, evaluate at x=-3/8. Set n=12, the degree, and S_j=8^(n-j) P_L^(j)(-3/8). Exact values are

    S_0=-66414689941739246276712205754826752
    S_1=174613905059891957170230574941470720
    S_2=-7272924199582784648976416345776193536
    S_1^2-S_0 S_2
      =-452538989844797764115734419985346098619625008679913521709306289084956672.

As the scaling factor is positive, P_L is not real-rooted. By transposition this also gives positive integer **column** weights with nonreal zeros. Thus the same-phase stability of the column multivariate refinement (real-rootedness on all positive rays) fails for straight shapes. The limiting argument P_L/L^9 -> t^9 g_9 independently explains the existence of sufficiently large weights. No operation here turns weights into ordinary repeated rows: selecting several copies changes the placement count. In particular this is not an unweighted counterexample.

## 4. Direct multiaffine Rayleigh witness

Take ascending row lengths (3,5,10,10,11,11,12,12,12,12), leave columns 2 and 10 as variables x,y, and specialize the other column weights in their natural order using the vector (-2,*, -2,-2,-2,1,1,1,1,*,1,1). Then the column polynomial specializes to

    A+B x+C y+D xy,
    (A,B,C,D)=(-16275,-5063,295,40).

The exact recurrence for F_{i,j}, the restriction to first i rows and first j columns, is F_{0,j}=F_{i,0}=1. If j<=a_i, use

    F_{i,j}=F_{i-1,j}+F_{i,j-1}+(x_j-1)F_{i-1,j-1}.

This partitions placements according to use of the last row/column and their unique paired corner. If j>a_i then F_{i,j}=F_{i,j-1}, since all earlier rows are shorter. The script also checks these coefficients by direct enumeration of row and column subsets.

BC-AD=-842585<0. Equivalently, x=i and y=-(A+Bi)/(C+Di) have positive imaginary parts (Im y=(AD-BC)/(C^2+D^2)>0) and make the specialized polynomial vanish. A real specialization of a real stable polynomial must remain real stable or identically zero by continuity/Hurwitz; this nonzero bivariate polynomial disproves stability. The positive-weight example in section 3 is stronger for the positive-ray question.

## 5. Scope and prior work

The original target is the unweighted straight-board real-rootedness and column deletion/truncation-sum interlacings in Alexandersson–Jal, arXiv:2410.00127v2, §6, Conjecture 6.1. Version v3 (30 June 2026) omits this conjecture and proves, among other results, failure of the half-plane property for a generalized Catalan/lattice path matroid (Theorem 4.3); that is a different basis-generating refinement, not the exact positive-ray column weights above. Braun–Jal, arXiv:2607.00922v1, prove real-rootedness for generalized snake posets and give the first-column recurrence in Proposition 3.2. Athanasiadis, Annals of Combinatorics, DOI 10.1007/s00026-026-00812-2 (6 March 2026), Remark 3.2 explicitly leaves real-rootedness of the composition h-polynomial open; this is a straight-board subclass. These sources were consulted directly. No exhaustive novelty claim.

The prior degree<=4 and unbounded rectangular-arm results remain valid. The general h/f rows of rational Dyck complexes remain unsettled outside established regimes. The obstruction specifically excludes all-height real-rootedness and arbitrary positive row/column weights, not a proof using only height zero and one or another special invariant. See the exact standard-library script ../sims/ferrers_weight_obstructions_agent45.py.
