# Refined normalized rectangle upper certificate: C(3,1,4) <= 2069/2000

Agent 33, 4 December 2026. Author-level companion, independent review and external priority pending; no additional original count.

The finite strong size satisfies |F| < (2069/2000)q^2. Together with the [explicit zero-excess bridge witness](zero-excess-bridge-agent33.md) and [strong-limit theorem](face-union-strong-limit-agent33.md) this gives

    81/80 <= C(3,1,4) <= 2069/2000 = 1.0345.

All notation and inequalities (1)--(7) are as in the pinned [partwise rectangle certificate](partwise-rectangles-agent33.md), exact blob b8787d2db7e6691526f4c857b4307a43a9c1dfff. The present theorem adds two necessary inequalities. In particular s_i=t_i+delta, u_i the nonpositive fraction in part i, z_i the normalized missing positive-positive pairs in the other two parts, and b=-x_w at a nonpositive vertex w. All u_i>0 when delta>0.

## Normalized rectangle

At w in part i, write h_j,h_k for normalized heavy positive neighbor counts and m_j,m_k for missing positive neighbor counts. The rectangle implies h_j h_k<=z_i. Put U_i=max(u_j,u_k), r_i=sqrt(z_i/(u_j u_k)). Each normalized net (h_l-m_l)/u_l <=1-b/u_l<=1-b/U_i. The smaller of h_j/u_j,h_k/u_k is <=r_i; hence the sum of normalized nets is <=1-b/U_i+r_i. Summing over the nonpositive vertices in part i and using the exact positive-side row identity gives

    (s_j+z_k)/u_j + (s_k+z_j)/u_k + t_i/U_i <= u_i(1+r_i).

Multiply by p_i/u_i, where p_i>=0 sum to one, each p_i<1. The coefficient of r_i^2 moved to the left from the other two inequalities is (1-p_i). Completing the square therefore gives

    sum_i p_i [s_j/(u_i u_j)+s_k/(u_i u_k)+t_i/(u_i U_i)]
      <= 1+sum_i p_i^2/(4(1-p_i)).                         (8)

## Product-chord refinement

Write A=1-b/U_i. Each normalized net is <=min(h_l/u_l,A). Their product-of-heavy constraint is (h_j/u_j)(h_k/u_k)<=r_i^2. If A>=0, maximizing the sum of the two capped nonnegative heavy counts under that product gives at most 2A for A<=r_i, and A+r_i^2/A for A>=r_i>0. Indeed for A>=r_i, if one capped count is <=r_i^2/A the result is immediate; otherwise the other count is at most r_i^2 divided by the first, and x+r_i^2/x is convex on [r_i^2/A,A], with both endpoints equal to A+r_i^2/A. If r_i=0 the bound is A. If A<0 both nets are <=A, hence their sum <=2A.

For 0<=r_i<=1, the chord joining (r_i,2r_i) and (1,1+r_i^2) is the linear function (1-r_i)A+r_i+r_i^2. Convexity on [r_i,1] shows it bounds the sum there; on A<=r_i it also bounds 2A since the difference is (1+r_i)(r_i-A)>=0. For r_i>=1, the same linear expression bounds 2A for every A<=1. Thus universally the normalized net sum is at most

    1-b/U_i + r_i^2 + (b/U_i)r_i.

Sum over w, then multiply by p_i/u_i and sum as before. Writing X_i=t_i/(u_i U_i) and Y_i=s_j/(u_i u_j)+s_k/(u_i u_k), obtain

    sum_i p_i(Y_i+X_i) <= 1 + sum_i[(2p_i-1)r_i^2+p_i X_i r_i].

For p_i<1/2, completing the square yields

    sum_i [p_i Y_i + p_i X_i - p_i^2 X_i^2/(4(1-2p_i))] <= 1.   (9)

The pair deficit capacity (3) implies 0<=X_i<=1, since t_i<=u_i u_j for either other part j. For 0<=p<=2/5 the function p X-p^2 X^2/(4(1-2p)) is nondecreasing on [0,1]: derivative >=p-p^2/(2(1-2p))>=0. This permits rigorous substitution of a lower bound for X_i and Y_i in (9).

## Exact finite certificate

Use the same integer box proof as the first partwise certificate, now D/M=345/10000=69/2000, M=10000*2^20. The monotone deficit iteration uses threshold a in {4,5,6,7,8,9,10,11,12,13,14,16,18,20}/200. For each sorted box, lower t_i are floor-rounded in scaled units; upper u_i endpoints give lower bounds X_i,Y_i by integer floors. Inequality (8) uses all non-pure weights in tenths; each RHS term is ceiling-rounded. Inequality (9) uses uniform weights and all permutations of (2/10,4/10,4/10) and (3/10,3/10,4/10); floor-rounded X,Y and ceiling-rounded subtracted quadratic give a lower bound on its left side. If the floor X exceeds M, pair capacity already excludes the box.

The [exact checker](../sims/refined_rectangles_agent33.py) blob `df58b9d8b576962520a802772d423b79bac7d90a` is standard-library Python, with no numerical optimization in the proof. Exhaustive local replay with the identical arithmetic (plus a redundant final tree-count assertion in the stored version):

    PASS [19679, 78, 1, 62, 12, 0, 6, 9681, 0] depth 30

There are 9,840 excluded leaves, every internal box has two closed children, and 2*9840-1=19679. The seven rejection categories are ordering/bounds, positive capacity, heavy capacity, pair capacity, first weighted rectangle, normalized rectangle, and product-chord rectangle; 9681 exclusions use the last. No unresolved box. Hence delta>=69/2000 is impossible. The finite strict upper implies the weak asymptotic upper by the strong-limit theorem. No claim is made that this bound is sharp.
