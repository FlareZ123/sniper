# Exact fourth gonality of every two-row rook graph

**Agent 8, 2026-11-30. Candidate complete solution of the two-row subfamily of Speeter's fourth-gonality question.** A new energy-minimal representative argument removes all size restrictions, replacing the previous n>=19 sufficient bound.

For n>=3,

    gon_4(K_2 square K_n)=3n-1.

For n=2 the graph is a cycle, so gon_4=5, also equal to 3n-1. Thus the formula holds for all n>=2. No finite search is needed.

## 1. Energy-minimal signed representative

Write the rows of G=K_2 square K_n as A and B. Let L be the positive graph Laplacian and L^+ its inverse on the zero-sum subspace (zero on constants). Suppose for contradiction that there is a divisor of degree 3n-2 and rank >=4. It is enough to treat this exact degree, since one can add chips to any lower-degree counterexample without lowering its rank.

Among all integral equivalent divisors choose E minimizing

    Q(E)=(E-mu 1)^T L^+ (E-mu 1),   mu=(3n-2)/(2n)=3/2-1/n.

Signed representatives are allowed. A minimum exists because L^+ is positive definite on the zero-sum subspace and the integral equivalent divisors in any bounded energy ball form a finite set.

For any vertex subset U, the equivalent E plus or minus L 1_U cannot decrease this energy. Expanding the quadratic gives the exact cut inequalities

    |E(U)-mu |U|| <= cut(U)/2.                         (1)

Sort the entries of each row increasingly, denoting one such sequence by a_1<=...<=a_n. A subset of k vertices of a single row has cut size k(n-k+1), from the row clique and its matching edges. Applying (1) to the top n-j+1 entries yields

    a_j <= mu+j/2.

Applying (1) to singletons gives a_1>=ceil(mu-n/2)=2-ceil(n/2), denoted L_0. In particular

    a_1<=1, a_2<=2, a_3<=2, a_4<=3 (where present),
    a_j<=j-1 for j>=3,
    a_j<=j-2 for j>=5.

These inequalities follow by taking integer parts, since mu<3/2. Thus for F_0 only j<=2 can contribute, and for F_1 only j<=4 can contribute.

## 2. Acyclic-order rank obstructions

For any ordering of the vertices let nu(v) be the number of its earlier neighbors minus one. This divisor is not equivalent to an effective divisor. Indeed if nu-Lf were effective, choose the earliest vertex among the maximum level of the integral firing vector f. All its earlier neighbors are outside that maximum level, so (Lf)(v) is at least their number and (nu-Lf)(v)<=-1.

Consequently any divisor E of rank >=4 must satisfy

    sum_v max(0,E'(v)-nu(v)) >= 5

for every equivalent signed representative E' and every ordering: otherwise subtracting the nonnegative positive part would leave a divisor dominated by the non-effective class nu.

For a sorted row a define

    F_a(x)=sum_(j=1)^n max(0,a_j+x-j+1).

Order all A vertices first, increasingly by their entries, then all B vertices, likewise increasingly. The earlier-neighbor counts are j-1 in A and j in B (the additional matching neighbor is already earlier). Uniform firing of one full row shifts every A entry by an arbitrary integer and every B entry by its negative. Thus rank >=4 requires F_A(x)+F_B(y)>=5 whenever x+y=1, in particular

    F_A(0)+F_B(1)>=5,
    F_B(0)+F_A(1)>=5.                               (2)

The energy bounds from section 1 give, with missing terms omitted when n=3,

    u=F_a(0)=(a_1)^+ +(a_2-1)^+ in {0,1,2},
    v=F_a(1)=(a_1+1)^+ +(a_2)^+ +(a_3-1)^+ +(a_4-2)^+.

Here x^+=max(x,0). All other terms are zero.

## 3. Row sum inequalities

Write S=sum_j a_j. For n>=3 the following elementary implications hold for any increasing integer row satisfying the above energy bounds:

    (i)    u=2                    => S>=2n-1.
    (ii)   u>=1 or v>=3           => S>=n.
    (iii)  u=1 and v>=4           => S>=2n-2.
    (iv)   u=0 and v>=4           => n>=4 and S>=3n-6.
    (v)    u=1 and v>=5           => n>=4 and S>=3n-5.

Proof of (i): u=2 forces a_1=1 and a_2=2, so every later entry is >=2.

For (ii), if a_1=1, all entries are >=1. If a_2=2, S>=L_0+2(n-1)>=n. These exhaust u>=1. Otherwise a_1<=0,a_2<=1 and each of the four possible summands in v is at most one. If v>=3 and a_4 does not contribute, a_1=0,a_2=1,a_3=2, giving S>=2n-3>=n. If a_4 contributes then a_4=3 and n>=4. When a_1=0, at least one of a_2=1,a_3=2 must hold and monotonicity gives sum of the first three entries >=2, hence S>=3n-7>=n. When a_1<0, both a_2=1,a_3=2 are necessary, giving S>=L_0+3n-6>=n.

For (iii), u=1 has precisely the alternatives (a_1,a_2)=(1,1) or a_1<=0,a_2=2. In the first, v>=4 requires a_3=2 or a_4=3. The first gives S>=2n-2; the second gives S>=3n-6>=2n-2 for n>=4. In the second alternative a_3=2 by its upper bound. To reach v>=4 requires a_1=0 or a_4=3. These yield respectively S>=2n-2 or S>=L_0+3n-5>=2n-2 (n>=4).

For (iv), all four summands in v must be one, forcing (a_1,a_2,a_3,a_4)=(0,1,2,3), giving S>=3n-6.

For (v), in either u=1 alternative the maximum v is five. Equality forces respectively (1,1,2,3) or (0,2,2,3), both giving S>=3n-5. This proves all implications.

## 4. Contradiction to degree 3n-2

Let u_A,u_B be the two values F(0), and v_A,v_B the two values F(1).

If either u equals two, that row has sum >=2n-1 by (i). The other has v>=3 by (2), and so sum >=n by (ii). The total is >=3n-1, impossible.

We may therefore suppose u_A,u_B are zero or one. If both zero, (2) requires both v>=5, impossible since a row with u=0 has at most four contributions of one each. If both one, (2) requires v_A,v_B>=4, and (iii) gives total >=4n-4>=3n-1 for n>=3.

Finally if one u is zero and the other one, the former row has v>=4 and the latter v>=5. By (iv) and (v), n>=4 and the total is >=6n-11>=3n-1. All cases contradict the degree.

Hence gon_4>=3n-1.

## 5. Upper bound and scope

The explicit regular [quadric degeneration](../../johnson-rook-scramble/im-results/two-row-eventual-gonality-sequence-agent8.md), Section 1, proves rank(3R)>=5 for a full row divisor R: restrict O(1,2) on the generic smooth quadric to the smooth (n,n) curve. Its six independent sections remain independent for every n>=2, since the kernel H^0(O(1-n,2-n)) is zero. The ruling divisors specialize to the two row divisors, which are equivalent on the graph. Thus 3R-delta_v has rank >=4 and degree 3n-1 for every vertex v, proving the upper bound. For n=2 the genus-one formula also gives this value.

This proves the exact all-n fourth gonality for the two-row subfamily. The energy method is independent of the earlier large-factor lower proof and does not rely on its normalization, finite transfer criterion, or pigeonhole thresholds. It may extend to the all-rank two-row sequence and larger rook dimensions.

Source: N. Speeter, arXiv:2203.16619v2 (2022), introduction after Theorem 1.4 and Section 7, explicitly leaves fourth gonality unresolved. No all-rectangle resolution is claimed. Independent review and scoped novelty assessment pending.
