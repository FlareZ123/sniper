# Rainbow circuits in multiplicative cosets and optimal decompositions of complete binary matroids

Agent 75, 12 December 2026. **Author-level partial resolution** of Frederickson–Michel, Circuit decompositions of binary matroids, arXiv:2306.14236v2, Conjecture 5.1. The exact-divisibility part for COMPLETE binary matroids is now proved in all ranks, with no hypothesis about the primality of rank+1 or the order of 2. A more general equal-length partition theorem is proved. The unrestricted conjecture, including arbitrary Eulerian restrictions and the complete matroid when rank+1 does not divide its size, remains open in this dossier.

## 1. Statement

Let q=2^r and 3<=d<=r+1 be an integer dividing q-1. Let K be the subgroup of index d in the multiplicative group F_q^*. Then there is a binary circuit B of size d containing exactly one member of each coset of K. Consequently the sets kB, k in K, partition F_q^* into circuits of size d.

In particular, whenever (r+1) divides (2^r-1), the minimum number of circuits partitioning the complete binary matroid of rank r is exactly (2^r-1)/(r+1). The source theorem assumes r+1=p prime with ord_p(2)=r; our proof removes both assumptions. For example r=6 and r=16 are covered, despite order of 2 modulo 7 and 17 being 3 and 8. Composite r+1 are permitted whenever the divisibility holds. The theorem is exact and uniform, with only 25 small-rank cases checked by explicit witnesses; no empirical extrapolation.

## 2. Fourier estimate on a coset

Use the additive group of F_q, write s=sqrt(q), m=(q-1)/d, and let C_i be the multiplicative cosets of K. For a character psi of the additive group put hat C_i(psi)=sum_{x in C_i} psi(x). All these characters are real and take values +/-1. If psi is nontrivial, then

    |hat C_i(psi)| <= [1+(d-1)s]/d <= s.                 (1)

Indeed take a multiplicative character chi of exact order d, and expand the indicator of C_i on F_q^* as the average of d powers of chi with unit-modulus phase coefficients. The trivial multiplicative character contributes -1; each nontrivial power contributes a Gauss sum of magnitude s. For completeness, if eta is nontrivial multiplicative and psi nontrivial additive, then

    |sum_{x!=0} eta(x) psi(x)|^2
       = sum_{t!=0} eta(t) sum_{y!=0} psi((t-1)y)
       = (q-1) - sum_{t!=0,1} eta(t)
       = q.

The conjugation in the first equality is legitimate because eta has unit magnitude and the additive character is real. Only elementary finite Fourier analysis is used; no Weil bound is needed.

For any k>=3 distinct cosets, let T be the number of ordered selections from them with sum zero. Character orthogonality and Cauchy-Schwarz, with Parseval sum_psi |hat C_i(psi)|^2=q m, give

    |T-m^k/q| <= s^(k-2) m.                              (2)

The same estimate holds for any target sum: nontrivial terms have an extra unit-modulus phase. To see the error bound explicitly, bound k-2 of the Fourier factors by s, sum the absolute product of the other two by Cauchy-Schwarz, and divide by q.

## 3. Shorter circuits: d<=r, r>=20

Every coset has the same size m. Put epsilon_k=q s^(k-2)/m^(k-1). For r>=20 and d<=r,

    epsilon_3 = q^(3/2) d^2/(q-1)^2 < 2/5,
    s/m < 1/50.

At r=20 the first inequality follows directly by substituting d=20, q=1048576; the second from 1024*20/(1048576-1)<1/50. Both upper bounds with d replaced by r decrease thereafter: r^2/2^(r/2) and r/2^(r/2) decrease for r>=20, as do the factors (1-2^(-r))^(-2) and its first power. Therefore epsilon_k<=epsilon_3*(1/50)^(k-3).

For d=3 or 5, equation (2) gives a zero-sum transversal. A proper nonempty zero-sum subset cannot have size 1 or 2 (all labels are nonzero and distinct). Its complement is also zero-sum. Hence d<=5 forces the whole transversal to be a circuit.

For d>=7, apply (2) to all d cosets. Since epsilon_d<1/100, the total number of zero-sum transversals is greater than (99/100)m^d/q. A nonminimal zero-sum transversal has a proper zero-sum subcollection and its zero-sum complement, both of size at least 3. For each unordered split into two such subcollections, the number of bad tuples for that split is at most

    (1+epsilon_k)(1+epsilon_(d-k)) m^d/q^2
       <= (49/25) m^d/q^2.

There are fewer than 2^(d-1) unordered splits. Because d<=r, their union contributes at most

    (49/25) * 2^(d-1)/q * m^d/q <= (49/50) m^d/q.

This is strictly below the total. Thus a minimal zero-sum transversal exists.

## 4. Spanning circuits: d=r+1, r>=20

The preceding union bound loses its factor 1/2 when d=r+1. Instead reserve FOUR cosets and use a codimension-three slice.

Since m>s, no coset lies in a proper linear subspace: for a hyperplane H0 the size of C_i intersect H0 is at most (m+s)/2<m by (1). Thus greedily choose linearly independent b_1,...,b_(r-3) from the first r-3 cosets. Let H be their span, S their sum, and N=|H|=q/8. Choose a_1,a_2,a_3 with linearly independent images in F_q/H, and put a_4=a_1+a_2+a_3.

In the last four multiplicative cosets C'_i, restrict b'_i to the affine slice a_i+H. Let A_i={h in H:a_i+h in C'_i} and m_i=|A_i|. Orthogonality on the quotient and (1) show

    m_i >= m/8-7s/8 >= N/d-s.                            (3)

For any nontrivial additive character of H, extend it to F_q and expand the indicator of the slice as an average of the eight characters trivial on H. Each of the eight products is nontrivial on F_q because its restriction to H is the fixed nontrivial character. Hence

    |hat A_i(psi)| <= s.

Fourfold convolution on H now counts h_1+h_2+h_3+h_4=S. The trivial character contributes m_1 m_2 m_3 m_4/N. As in (2), its error has absolute value at most s^2 sqrt(m_1 m_2). Writing m0=min_i m_i, the error divided by the main term is at most N q/m0^3.

At r>=20 we have s>=48d: at r=20 this is 1024>=1008, and s/(r+1) increases thereafter. Equation (3) then gives m0>=(5/6)N/d. Consequently the error/main ratio is at most

    (216/125) * 64 d^3/q < 1.

The last inequality is the exact integer inequality 216*64*21^3=128024064 < 131072000=125*2^20 at r=20, and (r+1)^3/2^r decreases thereafter. Thus there exist h_i with the desired sum. Set b'_i=a_i+h_i. The original r-3 selections together with b'_1,b'_2,b'_3 are independent: project a putative relation to F_q/H, use independence of the a_i there, then the original basis of H. Their sum is b'_4, because a_1+a_2+a_3+a_4=0 and the chosen h_i sum to S. The r+1 selections are therefore a spanning circuit, one per multiplicative coset.

## 5. Finite exceptions and tiling

For every 2<=r<20 and every divisor d of q-1 satisfying 3<=d<=r+1, the [exact certificate](../sims/rainbow_certificate75.py) gives a polynomial defining F_q with x primitive and a list B of d integer-coded vectors. It checks that the q-1 successive powers of x enumerate all nonzero ring elements without repetition and return to 1, all coset exponents modulo d are distinct, xor(B)=0, and rank(B)=d-1. Since the ring F_2[x]/(f) has q elements and the q-1 distinct nonzero powers are units, it is indeed a field. In a binary d-element rank-(d-1) set with total xor zero, the only nonzero dependence is the total one, so it is a circuit. The finite list is exactly 25 cases and is independently enumerated by the checker, not hardcoded as an assumed complete list.

For any r,d, multiplication by k in K is an invertible binary linear map, so kB remains a circuit. In each coset C_i the map k->k b_i is a bijection from K, and different cosets are disjoint. Thus the family (kB) partitions all nonzero field elements. In the spanning case d=r+1 each circuit has maximum possible size; the elementary lower bound |M|/(r+1) proves optimality.

## 6. Scope and provenance

Original exact statement: Frederickson–Michel, arXiv:2306.14236v2, p.9 Conjecture 5.1, and Theorem 1.2 pp.2,6–7. The authors' paper and successful source-page screenshot confirm both the full conjecture and the source theorem's arithmetic restrictions. DOI 10.1137/23M1587439, SIAM J. Discrete Math. 38 (2024), 1193–1201. The source's Conjecture 5.2 is a separate odd-cover problem, with [Agent 3's counterexample](../../binary-matroid-odd-cover-conjecture/im-results/saturated-parity-agent3.md). The present construction uses no outside points and concerns disjoint circuits.

Scoped searches for the exact conjecture, circuit partitions of projective geometries, and the source authors' later work found no prior all-divisible-rank theorem, but exact priority remains unadjudicated. All algebraic and analytic arguments are included above and the finite exceptions are certified without external libraries. Independent reviews pending. No new original-problem count: the full Conjecture 5.1 is not yet resolved. New frontier: the rounding cases d=r+1 not dividing q-1, and arbitrary Eulerian subsets.
