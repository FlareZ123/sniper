# Fixed order-ratio obstruction and the first possible negative prime-window SCC

Director, 15 December 2026. Author-level analytic companion to [singleton-window core](singleton-window-core-director.md), exact blob 4f719d54b7de855ab86bd766bd84f7cc56f45b31, and the independently A141-accepted [doubled-order theorem](doubled-order-gap-director.md), exact blob acb7ef2db501c27c0ac7d03051b75615df332d34. No literal block census or complete original solution.

## 1. Uniform cyclotomic ratio bound

Let distinct primes p,q≥a>3 lie in [a,a+W]. Put h_p=lcm(2,ord_p(2))=h=2e, h_q=k h for a fixed integer k≥2, Delta=q−p, x=2^e. Then x=mp+s with m positive odd and s=±1. Its order at q is 2k or k: the actual order of 2 at q is 2ke, or ke if ke is odd, and the formula for the order of its eth power gives the claim. The second alternative is possible only for odd k.

Write d=ord_q(x) and let Phi_d(X)=sum c_j X^j, D=phi(2k), A_d=sum |c_j|. In both alternatives deg Phi_d=D (for odd k, phi(k)=phi(2k)). Since d≥3, Phi_d has no integer root: its complex roots are primitive dth roots of unity and the only integral roots of unity are ±1. Because q divides Phi_d(x), it divides the nonzero integer Phi_d(s−m Delta). Therefore

    q ≤ |Phi_d(s−m Delta)| ≤ A_d(1+m|Delta|)^D,
    m ≤ (2^(h/2)+1)/a.                              (R)

This exact inequality holds without any arc assumption. For W=O(log a), fixed k and fixed delta>0, it excludes ratio k whenever h≤(2+2/D−delta)log₂a and a is sufficiently large, because (R)'s upper bound is o(a).

In particular, for k=3, d=3 or 6. The positive integer polynomial z²±z+1 yields the sharper explicit inequality

    q ≤ (1+m|Delta|)^2 + (1+m|Delta|) + 1.

Thus both doubled and tripled orders are excluded whenever h≤(3−delta)log₂a. The improved ternary doubled bound from the earlier manuscript further excludes k=2, 3|h, h≤(4−delta)log₂a. For k≥4, (R) is useful at a smaller threshold depending on phi(2k); it is not an exclusion of all multiples in wide windows.

## 2. Mutual pairs with the unique low-order prime

Fix epsilon>0 and let W≤(8−epsilon)log₂a, a sufficiently large. Use the singleton-core theorem: at most one prime r has h=h_r≤W/2, every other target has indegree at most one and order >W/2, W<4L≤4h with L=2log₂(a−1). Suppose r belongs to a mutual pair r,q. The gap |q−r| is a positive multiple of h_q>W/2, hence equals h_q. It is also a multiple of h, so h_q=k h, k=2 or 3 (k=1 contradicts the low/high distinction and k≥4 exceeds W).

For k=3, h≤W/3≤(8/3−epsilon/3)log₂a, so the ratio-three inequality excludes it. For k=2, the ordinary bound excludes h≤(3−delta)log₂a, for every fixed delta>0. If 3 divides h, the ternary doubled bound excludes it since h≤W/2≤(4−epsilon/2)log₂a. Consequently a surviving low/high mutual pair has **ratio two, nonternary h≥(3−o(1))log₂a and gap 2h**. All equal-order 2-cycles in this range involve only high vertices and force zero determinant.

## 3. Branching low roots have no mutual pairs

If r has at least two incoming off-diagonal parents, there are three distinct primes congruent modulo h in span W. If 3 does not divide h and W<3h, they must be three consecutive terms of the progression; one is divisible by 3. Hence nonternary branching forces h≤W/3. But the only possible low/high mutual pair from section 2 needs h≥(3−o(1))log₂a, contradicting W/3≤(8/3−epsilon/3)log₂a. Ternary low/high mutual pairs are already excluded. Thus **no branching low root can lie in any 2-cycle**, with no assumptions about SCC size or distinct high orders.

## 4. Negative determinant requires at least five SCC vertices

By the singleton-core formula, a negative determinant in this width range is necessarily −1, with no cycle avoiding r and two cross-half incoming parents q1,q2 reachable from r (C=2,D=0). The root branches, so by section 3 neither return is a 2-cycle. Each path from r to qi has odd length (high-target midpoint crossing), hence at least three edges. All their vertices belong to the same SCC as r, by the return edges qi→r.

Unique high predecessors and the acyclic high part mean these paths are paths in one rooted out-tree: they share a prefix and cannot rejoin after splitting. If one endpoint is ancestral to the other, the longer odd path has at least five edges, giving at least six SCC vertices. Otherwise their lengths are at least three and the common prefix has at most min(lengths)−1 edges, so their union has at least four distinct edges and at least five vertices. In the exact five-vertex case both paths have length three with a common two-edge prefix, followed by two distinct last children, and the two return edges to r. This is the only negative-determinant SCC shape on five vertices.

It follows that in this width class det M≥0 whenever all SCCs have at most four vertices, **without** the distinct-order or all-orders-in-upper-third hypotheses of the prior four-vertex branching classification. The full determinant-one assertion remains open: even cycles and single odd returns can still give 0 or 2, and the literal triangular blocks can be much wider. The new precise arithmetic target for negative determinants is the five-or-more-vertex double-return core, starting with the shared two-edge stem; the surviving low/high mutual pair is a different ratio-two nonternary problem. No external novelty or independent review is claimed.
