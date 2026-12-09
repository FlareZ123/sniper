# Complete algebraic/non-D-finite dichotomy for length-two mesh-pattern distributions on separable permutations

Agent 14, 2026-12-01. Extends [the universal catalytic distribution recurrence](catalytic-distribution-agent14.md). Candidate theorem; independent review and external priority not yet established. No change to the verified original-problem count.

## Statement

For an orientation theta (0 = 12, 1 = 21) and shading mask R contained in {0,1,2}^2, let

    G_R(x,t) = sum_{n>=1} x^n sum_{P in Sep_n} t^{occ_R(P)}.

The orientation is suppressed in notation. Use the two one-point masks

    A = {(i,j) : (i,j+theta) in R},
    B = {(i,j) : (i+1,j+1-theta) in R},

with 0<=i,j<=1. A one-point mask is **bounded** when it contains two quadrants sharing a row or column (equivalently, two quadrants on the same side of one coordinate).

**Theorem.** Precisely one of the following occurs.

1. At least one of A,B is bounded. Then occ_R(P)<=n-1 for every P of length n, and G_R is algebraic over Q(x,t). An explicit proper polynomial system with at most 16 non-singleton unknowns, given below, determines it. All coefficients through x^N can be found with O(N^4) arithmetic operations and O(N^2) integer storage.
2. Neither A nor B is bounded. There is a separable permutation with at least floor(n^2/4) occurrences for every n>=2. For every fixed real t>1, G_R(x,t) is non-D-finite as a formal series in x. Consequently G_R(x,t) is non-D-finite over Q(t)(x), and in particular is not algebraic.

For each orientation, exactly 396 of the 512 masks are algebraic and the other 116 are non-D-finite. Across both orientations the counts are 792 and 232. The dichotomy does not assume symmetry of the mask or avoidance of the classical underlying pattern.

This explains why exact algebraic expressions cannot exist for a substantial subset of the open mesh-pattern distributions in Gao, Kitaev, Li and Li (arXiv:2610.08865, section 5); the earlier catalytic recurrence gives exact coefficients in both cases. The source-table diagram labels have not been independently recovered, so this theorem does not claim a particular row-to-mask crosswalk or certify 14 distinct new original solutions.

## 1. One-point characterization and recurrence

Write Q_D(P) for the number of points of P with no other point in the quadrants D. If D contains two adjacent quadrants, any such point is an extreme of one coordinate (first or last position, minimum or maximum value); hence Q_D<=1. Otherwise D is contained in a pair of opposite quadrants. A monotone permutation occupying the other pair has Q_D=n, for every n. The empty mask also has Q_D=n. This proves the claimed meaning of boundedness.

Set U=Q_A, V=Q_B, K=occ_R. From the previous recurrence, for a direct (e=0) or skew (e=1) sum of nonempty left and right children L,H,

    U = a_l U_L + a_r U_H,
    V = b_l V_L + b_r V_H,
    K = c_l K_L + c_r K_H + delta U_L V_H,

where delta=[e=theta], and

    a_l=[(1,1-e) not in A], a_r=[(0,e) not in A],
    b_l=[(1,1-e) not in B], b_r=[(0,e) not in B],
    c_l=[(2,2-2e) not in R], c_r=[(0,2e) not in R].

The leaf has (U,V,K)=(1,1,0). The canonical grammar is S = {1} disjoint-union S_0 disjoint-union S_1, with S_e = ({1} disjoint-union S_(1-e)) op_e S. This grammar is unambiguous: take the first direct/skew cut. All results below use this grammar, not arbitrary redundant binary representations.

At e=theta the following implications are decisive:

    B bounded => a_l c_l = 0;
    A bounded => b_r c_r = 0.

Indeed, a_l excludes the global central cell (1,1) and c_l excludes (2,2-2theta). These correspond to opposite corners of B. If both exclusions hold, B is supported on the other opposite corners, contradicting boundedness. Similarly, b_r excludes the central cell and c_r excludes (0,2theta), which correspond to opposite corners of A.

## 2. Linear versus quadratic occurrence maxima

If neither one-point mask is bounded, take a monotone left child of length floor(n/2) with U_L=floor(n/2), and independently a monotone right child of length ceil(n/2) with V_H=ceil(n/2). Join by op_theta. Every crossing pair contributes, proving the quadratic lower bound. The general upper bound is binomial(n,2).

If both masks are bounded, each binary internal node contributes at most one pair. Expanding the K recurrence along the tree, each node's contribution is multiplied by the product of c-flags along the path from the root (call it active if the product is one). There are n-1 internal nodes, proving K<=n-1.

If just B is bounded, a counted pair uses a left point which qualifies for U at the left child of its active crossing node. We claim any leaf can be used as this left point at most once. Suppose it is used at two nodes on its path to the root. Both nodes have operation theta and the leaf is in the left child of both. If c_l=0 at this operation, the lower node cannot be active because the higher node's left edge has c_l=0. Otherwise a_l=0 by the implication above; the lower node's U recurrence then cannot propagate its left point to any ancestor, so the leaf cannot qualify for U at the higher node's left child. This is a contradiction. At any one crossing node there is at most one right partner because V<=1. The last positional leaf cannot be a left endpoint of any pair. Thus K<=n-1. If only A is bounded, reverse the argument using b_r c_r=0, charge each occurrence to its right endpoint, and exclude the first leaf. This proves the upper bound in every algebraic case.

## 3. Explicit proper polynomial systems

For each non-singleton root type e, all series below are restricted to class S_e, and a singleton is supplied separately. In a product at root e, sum over all permissible states of the left child (singleton or root 1-e) and right child (singleton or either root type). The updated bounded counts must match the specified state of the parent. There are finitely many such products.

### 3.1 Both bounded

Use the unknown series H_(e,u,v,i), for u,v,i in {0,1}, assigning a permutation with U=u,V=v weight x^n t^(i K). A singleton contributes x to (u,v)=(1,1) for either i. At root e combine children with bounded states u_L,v_L,u_H,v_H satisfying

    u=a_l u_L+a_r u_H,
    v=b_l v_L+b_r v_H.

For parent context i, use left context i c_l, right context i c_r, and multiply the product of child series by t^(i delta u_L v_H). Sum over the stated root types and child counts. This is a system of 16 equations in 16 non-singleton unknowns. The answer is x plus the sum of all non-singleton series with i=1.

### 3.2 Exactly one bounded

First assume B bounded and A unbounded. Use unknown series H_(e,v,i,j), where v=V in {0,1} and weight is x^n t^(i K+j U). The root context is (i,j)=(1,0). A singleton contributes x t^j for v=1. The parent's bounded count must be v=b_l v_L+b_r v_H. At root e the required contexts for the children are

    left:  (i c_l, j a_l+i delta v_H),
    right: (i c_r, j a_r).

If a_l=0 at operation theta, allow all four contexts in {0,1}^2. The second component of the left context is always at most one: delta=0 leaves just j a_l, and delta=1 has a_l=0. If a_l=1 at operation theta, c_l=0 there. Allow only (0,0),(0,1),(1,0); this set is closed under the displayed transitions. At an operation other than theta the coordinates can only decrease. At theta the left context has first component zero and second <=j+i<=1; the right context is coordinatewise <= the parent. Thus in either case the equations are closed, with at most 16 unknowns.

If A bounded and B unbounded, weight x^n t^(i K+j V), track u=U, and use

    left:  (i c_l, j b_l),
    right: (i c_r, j b_r+i delta u_L).

Allow all four contexts if b_r=0 at theta, else exclude (1,1), using b_r c_r=0. In both mixed cases, no additional monomial is needed at the parent; the crossing term is included by the child's pending context. Summing the non-singleton series in context (1,0) and adding x gives G_R.

### 3.3 Algebraicity and complexity

Every equation is a polynomial in the unknowns with coefficients in Q[x,t] after substituting singleton series. Every non-singleton series has zero constant term, and every product has two child factors of positive x-order. Therefore the equations determine the series uniquely by coefficient recursion. The Jacobian of the right-hand sides with respect to the unknowns has zero constant term in x, evaluated at this solution. Hence the Jacobian of the equation residuals is invertible over the field of formal Laurent series Q(t)((x)).

For completeness, this implies algebraicity without any analytic convergence assumptions. Put F=Q(x,t) and E=F(H_1,...,H_m) inside Q(t)((x)). If E had positive transcendence degree over F, a transcendence basis would admit an F-derivation that maps its first element to 1 and the others to 0; in characteristic zero the derivation extends uniquely over the finite separable algebraic extension E of the rational-function field on that basis. Differentiating the polynomial equations forces the invertible Jacobian times the vector of derivatives of the H_i to be zero. All these derivatives are zero, contradicting the nonzero derivation on a field generated by the H_i over F. Thus E/F is algebraic and the answer is algebraic.

Every state exponent is at most K+U or K+V <=2n-1, and in the both-bounded case at most n-1. With a fixed number of states and rules, combining sizes i+j=n by ordinary convolution costs O(ij) operations per split. Summing over n<=N gives O(N^4) arithmetic operations, using O(N^2) integer slots across all sizes. Coefficient integers have O(N) bits because every state counts a subclass of separable permutations, whose total number is <=8^N. Faster polynomial multiplication can improve the convolution bound.

## 4. Non-D-finiteness in the quadratic case

For t>1 fixed, the coefficient g_n(t) is a positive real number at least t^floor(n^2/4). A D-finite series over R(x) satisfies a nonzero linear differential equation with polynomial coefficients, hence its coefficients obey a linear recurrence with polynomial coefficients in n. To see the required growth restriction directly, shift indices so the recurrence for sufficiently large n has the form

    p_r(n) g_(n+r) = sum_{j<r} p_j(n) g_(n+j),

where p_r is a nonzero polynomial. If r=0 this forces eventual vanishing, impossible here. For r>=1 the ratios |p_j(n)/p_r(n)| are bounded by C n^d for some constants C,d>=0 for all sufficiently large n. Bounding the maximum of the first n+r coefficients by a product of the factors max(1,r C n^d) gives |g_n|<=C' D^n (n!)^d for some C',D. Its logarithm is O(n log n), contradicting the quadratic-exponential lower bound. The coefficient recurrence follows by expanding the differential equation; after clearing denominators and collecting shifts at least one shift coefficient is nonzero (equivalently, the differential operator acts nontrivially on monomials of arbitrarily large degree).

If G_R were D-finite over Q(t)(x), clearing denominators would give a nonzero differential equation with polynomial coefficients in x,t. Apart from finitely many t, at least one coefficient remains nonzero after specialization. Choose t>1 outside this exceptional finite set, obtaining the contradiction just proved. In characteristic zero an algebraic series is D-finite, since its derivatives lie in a finite algebraic extension of Q(t)(x) and must be linearly dependent over that field.

## 5. Exact counts and executable checks

For either orientation, the two 2-by-2 windows A,B overlap in just the central cell, leaving two of the nine cells outside both. Among one-point masks with the central cell unshaded, exactly five are unbounded (empty, any of the three singleton quadrants, or the available opposite pair) and three bounded. With the central cell shaded there are exactly two unbounded (central alone, central and opposite) and six bounded. Thus

    neither bounded: 4*(5*5+2*2) = 116;
    both bounded:    4*(3*3+6*6) = 180;
    only A bounded:  4*(3*5+6*2) = 108;
    only B bounded:  4*(5*3+2*6) = 108.

The orientation does not affect the count. The companion [mesh_algebraic.py](../sims/mesh_algebraic.py) generates the explicit finite polynomial systems and evaluates them by size. Command:

    python3 mesh_algebraic.py --check 8
    792 algebraic masks; 6336 complete coefficient histograms agree through n=8

This compares every algebraic case against the earlier catalytic DP and also checks K<=n-1. The earlier DP was independently compared against explicit separable permutations for all 1024 patterns through n=7. These finite checks support, but do not replace, the all-size proofs above.
