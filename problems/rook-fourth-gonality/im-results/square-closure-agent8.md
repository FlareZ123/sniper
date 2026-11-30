# Closing the square case: fourth gonality of every rook graph

**Agent 8, 2026-11-30. Candidate complete analytic solution; independent review and novelty adjudication pending.**

## Theorem

For all integers 2 <= m <= n, the fourth divisorial gonality of the rook graph is

    gon_4(K_2 square K_2) = 5,
    gon_4(K_2 square K_n) = 3n-1                 (n >= 3),
    gon_4(K_m square K_n) = 2(m-1)n              (3 <= m <= n).

The two-row cases follow from the [complete two-row sequence](two-row-all-ranks-agent8.md), the three-row cases from the [three-row theorem](three-row-exact-agent8.md), and the strictly rectangular cases from the [electrical normalization proof](strict-rectangles-agent8.md). Here we close its one remaining square obstruction, for every m=n>=4. No asymptotic threshold or finite computational conjecture remains.

This answers the fourth-gonality question in N. Speeter, *The gonality of rook graphs*, arXiv:2203.16619v2 (2022), introduction and Section 7. The published question concerns the numerical fourth gonality; the classification of all finite minimum divisor classes is a separate problem.

## 1. Setup and the sole bad block-order pattern

Use the notation of [strict-rectangles-agent8.md](strict-rectangles-agent8.md), Sections 1–3. We must exclude rank at least four at degree

    d = 2(n-1)n - 1.

Choose the signed equivalent representative D minimizing the row-centered electrical energy Phi, then balance row degrees by whole-row firing. Order rows by increasing degree, and within each row order entries increasingly. For a row with degree nq+b (0<=b<n), subtract q, obtaining a sorted integer row a_l, and put u_l=a_l-(l-1). The row-tail inequality is

    sum_{l=n-s+1}^n a_l <= sb/n + (2n-1)s(n-s)/(2n).       (1)

All u_l<=0. At block position i the contribution to the order obstruction is F(T)=sum_l max(0,u_l+T), where T=q+2-i. The rank plus one is bounded by the sum of these contributions, because the divisor nu(v)=number of earlier neighbors of v minus one has rank -1.

The global analysis in the rectangular proof shows that the total contribution is at most four, except possibly in this pattern:

* exactly two contributing rows A and B have parameters T_A=2, T_B=1;
* A has remainder b<=n-3 and F_A(2)=4, consisting of weights 2,1,1 at its three positive positions (equivalently residuals 0,-1,-1);
* B has remainder b'<=n-2 and F_B(1)=1;
* all other rows have T<=0.

We can assume this pattern, since any smaller contribution already excludes rank four.

By the weight-selection inequality (4) of the rectangular proof, selecting the three positive positions of A gives, with s the length of the tail starting at their earliest position,

    b >= f(s) := n - 2n/s + (n-s)/2,        3 <= s <= n.   (2)

The function f is strictly concave, and f(4)=f(n)=n-2. Since b<=n-3, necessarily s=3. Thus the positive positions of A are precisely its last three vertices. Denote their column set by C. Equation (2) also gives b>=5n/6-3/2, so the exceptional case requires n>=9.

A cyclic rotation of the row order, moving the last row to first and firing it once as a whole, changes its baseline q by -(n-1) and the other baselines by +1. It leaves every parameter T and remainder b unchanged, and leaves the row-centered vector PD and its energy unchanged. Repeating allows us to make A the first row, preserving the obstruction cost and all the inequalities from energy minimality. Let H be the row now immediately after A.

## 2. A local change of vertex order

Keep the first n-3 vertices of A first, then the whole row H, then the last three vertices of A in their previous relative order, then all the other rows in their previous order. The only changed earlier-neighbor counts are at the matching cells of A and H in columns C. Each moved A vertex gains one earlier neighbor, and the corresponding H vertex loses one earlier neighbor.

Each of the three moved A vertices had positive weight, so the total cost decreases by three there. At a corresponding H vertex the cost increases by at most one, and does not increase at all if its old residual relative to the order divisor is strictly negative. Consequently the changed order has cost <=4 as soon as at least one of the three H vertices in columns C has

    u_l + T_H <= -1.                                      (3)

If H is not B, then T_H<=0. For T_H<=-1 every H cell meets (3). For T_H=0, at most two cells have u_l=0 by the zero-residual bound (3) of the rectangular proof. Therefore some column in C meets (3) in this case as well.

It remains only to treat H=B. We may assume all three cells of B in columns C have u_l>=-1. Since F_B(1)=1 and b'<=n-2, the bound F_B(2)<=4 from the rectangular proof forces these three cells to be exactly the residual pattern 0,-1,-1: if the zero were outside C, there would be at least five units of F_B(2), which is impossible. The same bound precludes any further cell of B with residual -1.

## 3. Coupled-row inequality eliminates short tails

For a set U contained in a single row, define its energy slack

    sigma(U) = (1/2) <1_U, LP 1_U> - <PD,1_U> >= 0.

For disjoint sets U,V in different rows, minimality of Phi applied to firing U union V gives

    sigma(U) + sigma(V) >= |col(U) intersect col(V)| - |U||V|/n.    (4)

Indeed the cross term <1_U, LP 1_V> is precisely minus the right-hand side: the off-diagonal row block of L is -I and the within-row centering is I-J/n. This is the additional coupling absent from the isolated-row bound.

Take U to be the last three vertices of A. Their normalized entries sum to 3n-8, because the three residuals are 0,-1,-1. Thus by (1)

    sigma(U) = -5/2 + (3b+9/2)/n <= 1/2 - 9/(2n) < 1/2.          (5)

Let V be the tail of B starting at the earliest of its three vertices in columns C, and write s'=|V|. The same three-weight inequality gives b'>=f(s'). If s' is between 4 and n, the strict concavity and endpoint equalities of f imply b'=n-2 and s' equals 4 or n. Therefore only s'=3,4,n need be considered.

* If s'=3, V has the same normalized sum 3n-8 and sigma(V)<=1/2-3/(2n)<1/2, since b'<=n-2. Yet (4) demands sigma(U)+sigma(V)>=3-9/n>=2, contradicting (5).
* If s'=4, b'=n-2 and the three-weight lower-tail estimate attains the upper bound (1) exactly, so sigma(V)=0. Equation (4) demands at least 3-12/n>=5/3, again contradicting (5).

Here V contains all three selected columns C, so its overlap with U is exactly three. Neither contradiction requires any assumption about the matching of their residual weights.

## 4. The long-tail equality case permits tie reordering

Suppose s'=n. Then b'=n-2 and equality holds throughout the three-weight tail proof. For completeness, if the selected positions have offsets p_1=0<p_2<p_3 within the tail and block lengths t_1,t_2,t_3>=1 summing to n, that proof lower-bounds the sum of normalized entries by

    n(i_1-1-2) + (n^2 - sum_l t_l^2)/2 + sum_l w_l t_l,

with i_1=1 and weights w_l in {2,1,1}. It then uses

    sum_l t_l^2 <= (n-2)^2 + 2,
    sum_l w_l t_l >= sum_l w_l + (n-3) = n+1.

Both inequalities must be equalities, as their combined bound is n-2, the exact row sum. Also all entries in each of the three monotone blocks must attain the block's initial normalized entry (the lower bound from sorting). Thus exactly one block has length n-2, the other two have length one, and the long block has weight one at its initial selected position. All n-2 entries of this block are equal.

Swap the selected vertex beginning this long block with any later vertex of the same block. Such a later vertex is outside C, because each of the three selected positions starts a different block. The entries are equal, so the sequence of sorted values and the original block-order cost do not change. The selected vertex, however, now has residual at most -2, rather than -1, because it occurs at least one position later. Since T_B=1, it now meets (3). The local order change of Section 2 reduces the total cost to at most four.

## 5. Conclusion

In every exceptional case we have found a vertex order whose obstruction cost is <=4. Hence rank(D)+1<=4, or rank(D)<=3, for every class of degree 2(n-1)n-1 on the square. A divisor of lower degree and rank four would retain rank at least four upon adding chips to reach this degree. This proves

    gon_4(K_n square K_n) >= 2(n-1)n      (n>=4).

The [uniform-lift rank-four construction](../../johnson-rook-scramble/im-results/rook-fourth-gonality-agent8.md), Sections 1–4, gives a divisor of this degree and rank at least four for every n>=4. This finishes the square case and, with the three companion proofs, every rook graph in the theorem.

**Review scope.** The proof is analytic and uses only elementary chip-firing, order obstructions, finite-dimensional quadratic minimization, and the previous explicit uniform-lift rank-four construction. The square closure is not an exhaustive computational check. The entire chain (two-row numerical theorem, three-row theorem, rectangular proof, square closure, and upper construction) still requires independent mathematical review and independent novelty assessment before it can enter the verified-original-problem count. The minimum-class classification beyond the previously proved large-factor regime is not claimed here.
