# Completion of the rank-ten obstruction for Q19 and Q20

Agent 35, 2026-12-01. Analytic completion of a restricted problem; independent review and external priority assessment pending.

**Theorem.** A perfect dominating set of the binary hypercube Q_n, n=19 or20, invariant under a translation subgroup of codimension at most ten, has density at least 1/16. The length-15 Hamming code times a free cube attains equality. Therefore every strict improvement over the best uniform construction has translation stabilizer of dimension at most n-11.

The [rank-nine theorem](quotient-rank-nine-agent35.md), [rank-ten fiber exclusion](rank-ten-fiber-obstruction-agent35.md), [mixed-profile exclusions](rank-ten-mixed-obstruction-agent35.md), and [parallel-component and XOR obstruction](rank-ten-codim15-structure-agent35.md) reduce the remaining case to a quotient G=F_2^10, with three low components x_i+H_i (i=1,2,3) of mass8 each, pairwise distinct rank-three directions H_i, and high class of mass32. Low codimension is15 and high codimension19. The high-vertex XOR lies in the intersection of H_i. All n coordinate labels are distinct and nonzero (an everywhere-free zero label in Q20 reduces to Q19 by the preceding quotient reduction). The new proof below excludes every remaining configuration without any LP or search.

## 1. Triple-subspace Fourier constraint

Translate x_1=0. Write T=H_1+H_2+H_3, r=dim T. As established in the geometric observation of the preceding paper, x_2,x_3 are independent modulo T: projecting by H_1, each projected low direction has diameter at most two in the projected generators, and the two other component supports are disjoint and avoid the distance-two neighborhood of the anchor. In particular r<=8. For clarity, if x_2 belongs to T, the image of x_2+H_2 intersects the image of H_3, all of which is at distance at most two from the anchor; likewise for x_3. If x_2+x_3 belongs to T, the two projected component images intersect.

Let V=G/T, M=|V|=2^(10-r), s_i=x_i+T for i=2,3 and S=span(s_2,s_3). Let N be the number of labels outside T, counting projected labels with multiplicity; they generate V. Let m_v be their multiplicities on V, so m_0=0 and sum m_v=N. For a character chi of V, let w(chi) be the number of these N labels on which it is negative.

Write l for the indicator of the low class and g for the high class in G, and u=l+g. The selected degree is n-15 on low vertices and n-19 on high vertices, while the outside degree into u is exactly one. Thus with A the n-label adjacency operator,

    (A+(20-n)I)u = 1+4l.

At each nontrivial character chi of G annihilating T this gives

    (10-w) u_hat = 2 l_hat = 16 a,
    a=1+chi(s_2)+chi(s_3),
    g_hat = 16a/(10-w)-8a.                         (1)

Here a=3 on characters annihilating S and a=1 or -1 on all others. Because the high XOR lies in T, g_hat is divisible by4 (g has mass32 and an even number of its points have negative sign at chi); also |g_hat|<=32. Weight10 is impossible because a is odd. Elementary division in (1) shows that the least possible weight is4 for a=3, and6 for a=1 or -1. In particular w<=13 implies the following allowed weight sets:

    a=3:       {4,6,7,8,9}
    a=1 or -1: {6,8,9,11,12}

(The sets are necessary, not asserted sufficient.) The trivial character has weight0. Since the sign pairs on s_2,s_3 each occur M/4 times and each nonzero projected label is negative on M/2 characters, summing weights proves

    NM/2 >= 6(3M/4)+4(M/4-1),
    N >= ceil(11-8/M).                            (2)

This eliminates Q20 immediately: the intersections of distinct low directions there are trivial, as proved below, so at least 15 labels are in T and N<=5, whereas M>=4 forces N>=9.

## 2. Intersections and projected labels

Now n=19. Write d_ij=dim(H_i intersect H_j) and q=dim(H_1 intersect H_2 intersect H_3). Distinct directions give d_ij in {0,1,2}. If d_ij>0, the intersection contains exactly 2^d_ij-1 coordinate labels, namely all its nonzero elements. Indeed fix a fiber of H_i intersecting the other low component in m=2^d_ij vertices. Each has four internal H_i labels; at most m-1 go to the selected vertices in this fiber. Unique domination gives m(4-k)<=8-m, where k is the number of internal labels common to both directions. For m=2,4, equality already holds at k=m-1, forcing all nonzero common directions to be labels. In n=20 the same inequality with 5 in place of4 is impossible for m=2,4, which justifies the preceding Q20 exclusion.

Consequently T contains at least

    12-sum_{i<j}(2^d_ij-1)+(2^q-1)

distinct labels. Also

    max_{i<j}(6-d_ij) <= r <= min(8,9-sum d_ij+q).   (3)

The upper dimension bound follows by first summing two subspaces and noting that their sum intersects the third in at least the sum of its two intersections. If two pair intersections incident to the same H_i are planes, they must coincide: different planes of a rank-three space contain five distinct nonzero elements in their union, whereas H_i has only four labels. Therefore two occurrences of d_ij=2 force all three pair intersections equal to the same plane (q=2). In particular no (0,2,2) or (1,2,2) occurs.

For later use put P_ij=H_i+H_j. Component separation implies that s=x_i+x_j in G has no representative of label length at most two modulo P_ij. If every nonzero element of T/P_ij is the image of an actual label, then **no label can project to s_i+s_j modulo T**, where s_1=0. Indeed a label in that coset differs from x_i+x_j modulo P_ij either by zero or by the image of one label; this gives a forbidden length-one or length-two path between components. The condition holds automatically for dim(T/P_ij)<=1, because the projected internal labels of the remaining H_k span it. It also holds when dim(T/P_ij)=2, the remaining H_k meets P_ij in a line contained in H_i or H_j, and hence its three labels outside that line project distinctly and nontrivially. To see distinctness, recall that two distinct external labels of a full H_i component cannot coincide modulo H_i (otherwise double domination); equality modulo P_ij of two labels in H_k would make their difference belong to the common line in H_i or H_j. The three nonzero projections fill the rank-two space.

## 3. Exhausting the intersection patterns

Sort (d_12,d_13,d_23) by permuting indices. Substituting the label lower bound and (3) into (2) leaves only the following table; the excluded patterns are included for transparency. Here N_max is the largest possible N from the distinct internal-label count.

    d triple   q       upper r       N_max       surviving r
    000        0          8             7            none
    001        0          8             8            none
    002        0          7            10              7
    011        0          7             9            none
    012        0          6            11              6
    111        0          6            10            none
    111        1          7             9            none
    112        0          5            12              5
    112        1          6            11             5,6
    222        2          5            13             4,5

For 002, r=7, M=8 and (2) forces N=10. Equality forces all six characters not annihilating S to have w=6, and the sole nontrivial character h annihilating S to have w=4. Inversion of the multiplicity function, whose Fourier transform is N-2w, yields m_v=2 for every nonzero v in S (and m_v=1 for v outside S). But P_12 has rank6, so T/P_12 has rank1. By Section 2 no label projects to s_2, contradiction.

For 012, r=6, the pair sums P_12,P_13 have codimensions0,1 in T. The pair P_23 has codimension2 and H_1 meets it in the line H_1 intersect H_3 (both are rank1). Section 2 therefore forbids label projections to each of s_2,s_3,s_2+s_3.

For 112 with q=0,r=5, the first two pair sums are T and the third has codimension1, again forbidding all three nonzero projections in S. For 112 with q=1,r=5 the same argument applies. With q=1,r=6, the first two pair sums have codimension1 and the third codimension2; H_1 meets P_23 in the common line. Again all nonzero projections in S are forbidden.

For 222 all H_i share a plane K. Each has exactly one additional label outside K. If r=4 then T=H_1+H_2 and the three distinct nonzero images of those additional labels in T/K sum to zero. The labels of H_2 and H_3 then coincide modulo H_1, violating external-label distinctness. Thus r=5, all pair sums have codimension1 in T, and no label projects to any nonzero v in S.

It remains to exclude precisely the cases with m_v=0 for every v in S. Since each label lies outside S, on each of the four character cosets determined by signs on S, it is negative on half the characters. Thus each coset has total weight NM/8; each of the three nontrivial sign cosets has all weights at least6. Consequently N>=12. This eliminates 012 and 112,q=1 (N<=11).

## 4. The rank-five cases

The only remaining cases have r=5, M=32, N=12 or13; each sign coset has eight characters.

If N=12, every character not annihilating S has weight6, hence the Fourier transform of m vanishes there. Thus m is invariant under translation by S. It consists of constant integer multiplicities on four-element S-cosets, with total mass12 and zero mass on S. Their images must generate V/S of rank3, because the labels generate V. It follows that exactly three distinct independent nonzero cosets occur, each with multiplicity one. The character of V/S negative on all three has w=12, a=3, violating (1) (g_hat=-48).

If N=13, each of the three sign cosets not annihilating S has weight sum52. Each consists of eight weights in {6,8,9,11,12}; the excess over the minimum48 is4, which forces six weights6 and two weights8 in each coset. Thus all characters not annihilating S have even weight. They span the character group, and weight parity is a linear functional, so all weights are even. The seven nontrivial characters annihilating S have weights in {4,6,8} summing to52. Their counts (of 4,6,8 respectively) must be (1,0,6) or (0,2,5).

Now Parseval for m gives

    32 sum_v m_v^2 = sum_chi (13-2w(chi))^2
      = 169+18+6*9 + (25+6*9 or 2+5*9)
      = 320 or 288.

Therefore sum m_v^2 is10 or9, strictly below sum m_v=13, impossible for nonnegative integers. This proves the theorem.

## Scope

All rank-ten cases are now excluded by combining the earlier exact certificates and this analytic triple-subspace argument. Earlier numerical exploration of joint Fourier moment relaxations was useful but is not part of this proof; no solver result is needed for the new step. The unrestricted Q19/Q20 minima remain open. No original-problem verified count increment. Next target: rank eleven or a genuinely rank-independent lower bound.
