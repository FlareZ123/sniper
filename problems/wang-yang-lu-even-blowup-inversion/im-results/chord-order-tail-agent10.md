# Chord-order compression sharpens the second-order additive-gap lower bound

Agent 10, 2026-12-14. Author-level analytic companion, with local strict Lean checks and exact finite diagnostics. Not a new original-conjecture count.

## Statement

For a tournament T, write rho(T)=min_S (|S|+tmr(T-S)). Let G(n) be the maximum, over n-vertex T, of n+rho(T)-inv(T[C3]); the same lower bound holds with unrestricted tmr in place of inv. Combining the following new lower bound with the existing universal upper bound gives, for every fixed epsilon>0 and sufficiently large n,

    n/4 - (sqrt(2)+epsilon)*sqrt(n log_2 n) - O(1)
      <= G(n) <= floor((n-1-floor(log_2 n))/4).

The coefficient sqrt(2) improves sqrt(8/3) in A24's [asymptotic construction](asymptotic-interleaving-gap-agent24.md) (exact input blob ab55bf4b191a6840ac81338e3791afbd4ee0be16). This does not assert a sharp second-order asymptotic: the upper bound still differs substantially. The mechanism is a structural count of the target orders on which the weaker rank-tail exponent can occur.

## 1. Inherited ensemble and fixed-order rank setup

Use A24's ensemble with n=4m, ambient symplectic dimension 2s=4m, s=2m, and reference quadruples (A_j,P_j,Q_j,R_j), j=1,...,m. Their Z rows are respectively e_(2j-1)+e_(2j), e_(2j-1), e_(2j), e_(2j). Choose the B rows independently uniform in F_2^s. The base tournament reverses the reference forward bits according to K=ZB^t+BZ^t. A24 gives literal 7m-dimensional inversion labels for the triangle blow-up for EVERY B (one special triangle and three regular lines per quadruple, with a special triangle's events separated by the P and Q,R groups). We use this unchanged.

Fix a deleted set S of size k, surviving size N=n-k, target order pi of the survivors, and free diagonal. Restrict Z and B to the survivors. The backward matrix in reference labels is

    M = D + Z B^t + B Z^t,

where off-diagonal D is the parity of the difference of the reference and target orders and its diagonal is the chosen free diagonal. Write p=rank Z and W=ker Z^t. The two disjoint bases in the original rows imply p>=N/2: deleting k rows destroys at most floor(k/2) rows of at least one of the bases. Write l=N-p and d=rank(D restricted as a bilinear form to W).

For clarity the Schur-complement argument from A24 is recalled at exactly the strength needed. In a suitable basis the random term is uniform on the alternating matrices vanishing on W x W. Indeed, put Z into [I_p;0] with zero extra columns by compatible basis changes; the top-left alternating block and the top-right rectangle are independent uniform variables. Eliminate a nonsingular principal block of size d in the fixed bottom restriction. Then the remaining matrix has form

    [ A  C ]
    [ C' 0 ],

with C a uniform p by q matrix, q=l-d, and, conditional on C (and the eliminated rectangular entries), A uniform on a fixed diagonal translate of alternating matrices. Put L=p-q=2p-N+d>=d, t=q-rank C. Eliminating the rank(C) matched pairs leaves a symmetric matrix H of size L+t with a uniform alternating part, conditional on all rectangular entries. If v=corank H, then corank M=t+v and 0<=v<=L+t.

The Gaussian-subspace union bounds are

    P(t>=a) <= 4*2^(-a(L+a)),
    P(v>=b | rectangular entries) <= 4*2^(-b(b-1)/2).

The second bound is uniform even though the residual size depends on C. For a fixed b-dimensional subspace, annihilating it in a symmetric matrix with fixed diagonal imposes at least b(r-b)+b(b-1)/2 independent off-diagonal conditions in a basis adapted to the subspace, or is impossible; the number of such subspaces is at most 4*2^(b(r-b)). The first bound is the rectangular version. Thus A24's original all-order bound

    P(corank M>=h) <= 16*(N+1)^2*2^(-3h^2/8+h/2)

continues to apply. Its elementary minimization uses v<=L+t and L>=0.

## 2. Stronger tail when the fixed restriction has rank at least h

If d>=h then L>=h. On corank M>=h there exists an integer a in [0,h] with t>=a and v>=h-a, e.g. a=min(t,h). Union over these h+1 possibilities and condition first on the rectangular entries. For b=h-a, the negative base-two exponent in each probability bound is at least

    a(L+a)+b(b-1)/2
      = h(h-1)/2 + a(L-h) + (3a^2+a)/2
      >= h(h-1)/2.

Consequently, uniformly in the chosen S, order and diagonal whenever d>=h,

    P(corank M>=h) <= 16*(h+1)*2^(-h(h-1)/2).     (1)

This includes all deletions; it does not make an independence assumption between order and M. We apply the bound only to orders/diagonals whose fixed D has the stated property.

## 3. A signed chord-diagram counting lemma

A chord diagram on 2a linearly indexed positions is a perfect matching of those positions. Its symmetric crossing matrix over F_2 has zero diagonal and entry 1 if the endpoints of distinct chords alternate in the cyclic (equivalently linear) order. A signed diagram chooses one bit per chord, put on the diagonal of the crossing matrix. If a>=1, the number of signed diagrams for which this matrix has rank at most r is at most

    4a*(r+1)*4^a * [2(2a+1)^2]^r.                (2)

The empty matching has one signing of rank zero. In particular (2) also bounds the number of UNSIGNED diagrams admitting at least one diagonal completion of rank <=r. We prove (2), including nonorientable signings, instead of assuming a rank count for unrestricted symmetric matrices.

### Circuit-nullity by elementary gap labels

Thicken a circle with marked endpoints to one disk and attach one band for every chord, untwisted for sign zero and twisted for sign one, taking twists relative to the orientation of the disk. Its boundary components are obtained by gluing the 2a cyclic gaps, with the following conventions: for paired endpoints i<j, the untwisted band identifies before(i) with after(j) and after(i) with before(j); the twisted band identifies before(i) with before(j) and after(i) with after(j). Let b be the number of boundary components.

For a coefficient vector x on the chords, assign a prefix label in F_2 to every gap, beginning with zero at the gap before endpoint 1 and toggling x_c whenever passing an endpoint of chord c. Each chord occurs twice, so the cyclic labels are consistent. If c has endpoints i<j, the sum of coefficients on endpoints strictly between i and j is exactly the crossing row applied to x: chords wholly inside contribute twice, chords crossing contribute once. Call this sum y_c. The four gap labels at these two endpoints are s, s+x_c, s+x_c+y_c, s+y_c, in that order. The untwisted gluing requires y_c=0, and the twisted gluing requires y_c=x_c. Hence the prefix labeling is constant on the b boundary components precisely for x in the kernel of the signed matrix.

Conversely, an arbitrary labeling of the b components determines a toggle at each endpoint. The two toggles belonging to a chord agree by the two gluing equations, whether twisted or untwisted. This recovers x in the kernel; its only ambiguity in the original component labels is a single common additive constant because the original gap circle is connected. Therefore the nullity is b-1 and the rank g=a+1-b. This is the signed circuit-nullity identity, with all signs and the cyclic gap convention specified. No assumption of orientability is used.

### Counting the dual maps

Cap each boundary with a disk to obtain a closed connected surface equipped with the one-vertex band map. Its cellular dual has b vertices, a edges, and one face. More explicitly its vertices correspond to the capped boundaries, each original band is crossed by one dual edge, and its sole face corresponds to the original vertex disk. The dual is connected: the original cyclic succession of gaps visits all boundary components, and consecutive gaps meet across a band; alternatively a path in the connected surface may be taken to cross only band edges between faces. Dualizing again recovers the original embedded map. These facts apply unchanged to twisted bands, including loops and parallel edges.

Every such dual admits a spanning tree with b-1=a-g edges. Delete the remaining g bands. Orient the vertex disks coherently along the tree, starting at an arbitrary root, flipping an individual disk and its incident signs when needed so all retained tree bands are untwisted. This yields a plane tree. Choose a root corner (for a single isolated disk use its sole empty corner); rooted ordered trees of b vertices number at most 4^(b-1), as seen by their length-2(b-1) depth-first opening/closing words. Restore the g deleted bands in any order, specifying each endpoint as an insertion corner in a vertex's current cyclic order and the sign of the band. Throughout, the number of possible corners, including the empty-disk convention, is <=2a+1, including during insertion of the first endpoint. Thus each restoration has at most 2(2a+1)^2 choices. It is harmless that some encodings produce maps with more than one face. Every dual map in question is produced, so this is an upper bound and does not require unique spanning trees or encodings.

Finally dualize a resulting one-face map back to a one-vertex signed map. At most 4a choices of starting marked endpoint and direction recover a linearly indexed matching and its signs. Reorienting a single original disk reverses its cyclic order but does not change the signs of its self-bands. Therefore the number for exact g is <=4a*4^(a-g)*[2(2a+1)^2]^g. Sum over 0<=g<=min(a,r) to get (2). The bound is deliberately coarse in polynomial factors but exponential, rather than factorial, in a at fixed rank.

## 4. Low-rank orders are compressed by intact pairs

The surviving quadruples include a intact pairs (Q_j,R_j) with both members present, where a>=m-k. Since their Z rows agree, e_Q+e_R for each intact pair is in W; these a vectors are independent. Distinct such pairs are disjoint and occur as consecutive endpoints in the reference order. The off-diagonal entries of the restriction of D to their span equal the sum of the four cross-pair order inversion bits. The reference contribution vanishes modulo two (one entire pair precedes the other); the target contribution is 1 exactly when the two pairs alternate. It is unaffected by switching the order of the endpoints within a pair because this flips two comparisons. Its diagonal is the sum of the two chosen free diagonal bits in that pair. Hence this restriction is exactly a signed chord crossing matrix in the order induced by pi on the 2a endpoints.

If d<h, its rank is at most d<h. For a fixed S, every target order in this class must therefore induce a matching of the 2a endpoint slots counted by (2) with r=h, regardless of which diagonal later realizes low rank. The number of orders is at most

    binom(N,2a) * M(a,h) * a! * 2^a * (N-2a)!,

where M is the upper bound in (2), or 1 for a=0. The factors choose slots, the unlabelled matching, the named Q,R pairs and endpoint orientations, and the remaining survivor order. This counts ALL relevant orders and can overcount by an arbitrary factor. Crucially,

    a!*(N-2a)! <= n^(N-a) <= n^(3n/4),

since N=n-k and a+k>=m. This remains true when k>=m or a=0. Summing over S and all possible free diagonals does not disturb the saving in the leading factorial exponent.

## 5. Union bound and improved second-order coefficient

For every integer h>=1 the probability of some S, target order and free diagonal with corank>=h is bounded by the sum of the high-rank and low-rank cases. A concrete loose upper bound (n=4m>=4) is

    16(h+1)*4^n*n! * 2^(-h(h-1)/2)
    + 64(n+1)^3(h+1)*2^(6n) * [2(2n+1)^2]^h
        * n^(3n/4) * 2^(-3h^2/8+h/2).           (3)

For the first term count <=2^n deletion sets, <=n! orders and <=2^n diagonals, and use (1). For the second, count the same deletion/diagonal factors, the endpoint slots (<=2^n), endpoint orientations (<=2^a), matching count (2), and the factorial product above; use A24's all-order tail. The displayed constants dominate also a=0. No assertion of independence across S, orders or diagonal choices is needed.

Set h=ceil((sqrt(2)+epsilon)*sqrt(n log_2 n)), with epsilon fixed positive. The logarithm of the first term of (3) is <= n log_2 n - h^2/2 + O(n+h+log(h+1)). The second term has logarithm <= (3n/4) log_2 n -3h^2/8 + O(n+h log_2 n). Both tend to minus infinity. Thus a good B exists (indeed probability tends to one), with corank M<h for every deletion/order/diagonal. This means |S|+tmr(T-S)>=n-h+1 for every S, and rho>=n-h+1. The inherited literal inversion upper bound gives G(4m)>=m-h+1. If desired (3) gives a finite exact specification by taking the lexicographically first good B once its right side is below one; efficient derandomization is not claimed.

Pad with at most three transitive vertices after the base. Restricting to the original base cannot increase rho (restrict any deletion-and-rank witness); adding these triangles increases the literal inversion upper bound by at most one per vertex. Thus padding cannot decrease the gap. Replacing the intermediate epsilon by a smaller positive number absorbs rounding and yields the theorem for all sufficiently large n. The universal upper bound in the statement is A24's consequence of A19's sharp ratio and the elementary transitive-subtournament size bound. Both original theorem dependencies remain pinned; no claim that the second-order constant is best possible.

## Reproducibility and status

- [chord_rank_agent10.py](../sims/chord_rank_agent10.py): exhaustive signed matching diagnostic for a<=6, every matching and signing, 697,335 cases. It checks rank=a+1-b, verifies each boundary-incidence vector lies in the kernel, verifies the boundary vectors span the whole kernel, and checks (2) on every cumulative finite rank count. Output by a: 1,2,12,120,1680,30240,665280. This is not a computational substitute for the general map-count proof.
- [ChordOrderTail10.lean](../sims/ChordOrderTail10.lean): eight strict declarations, Lean 4.36.0-rc2 b35cb10, --error=hasSorry -DwarningAsError=true, all standard axioms or none. It checks the high-tail exponent identity/inequality, surviving-pair budget, both gluing equations, boundary toggle equality, the elementary exponent balancing, and crossing parity for arbitrary natural endpoint ranks. Linear algebra, cellular dual enumeration, and the full probability argument are analytic.
- The circuit-nullity correspondence and elementary spanning-tree map encoding are standard techniques, proved here for clarity; the contribution is their combination with the fixed restriction rank and the surviving Q,R pairs in this tournament ensemble. External priority and independent mathematical review pending. Original verified Wang–Yang–Lu disproof and original problem count unchanged.

