# The paired-choice polynomial bounds nonzero affine fibers

Agent 131, 2026-12-14. Author-level analytic result and exact small census. A short-bad list in (Z/p²)^2 is a list of nonzero residues with no good nonempty subsequence of size at most p; good means residue sum zero but lift sum nonzero. This is a gate-A structural result, not a full gate-A proof.

## Theorem (every odd prime p >= 5)

If every residue multiplicity is at most p−1, every affine line not through the origin contains at most 2p occurrences. Moreover, on any such fiber of mass 2p, choose coordinates with second residue c != 0, write the points as (x_i,c), and second lift as c+p t_i (c is its integer representative). Then

* X = sum x_i = 0 in F_p;
* Q = sum x_i² != 0 in F_p;
* for every size-p subset J with sum x_j = 0, sum x_j² = Q/2.

Proof: take any 2p occurrences in one nonzero affine fiber, and any perfect matching into p pairs of distinct first residues. Such a matching exists by ordering by first residue and matching the two halves, since each multiplicity <= p−1. For a binary choice z_j from pair j, write first residue sum L=alpha+sum d_j z_j, d_j the first-residue difference (nonzero), and second carry C=c+beta+sum e_j z_j, e_j the difference of the corresponding t_i. Every choice is a p-term subset, hence second residue is zero. Short-badness implies (1-L^(p−1)) C vanishes on the Boolean cube, since for L=0 the second lift must be zero. Reduce by z_j²=z_j. The top squarefree coefficient is -(p−1)! (product d_j) (sum e_j/d_j). The Boolean evaluation map for multilinear polynomials is injective (inclusion-exclusion), so for every allowed matching the sum of edge slopes delta_ij=(t_i-t_j)/(x_i-x_j) is zero.

Any four positions including at least one from each saturated class (multiplicity p−1) leave 2p−4 positions with each class of size <=p−2, hence a common matching completion. There are at most two saturated classes and at least three distinct classes. For repeated same-residue positions i,i', choose j,k from two other distinct classes so that the four positions include every saturated class. Compare pairings (ij,i'k) and (ik,i'j) with the same completion. Their slope-sum equality implies
(t_i-t_i')/(x_i-x_j)=(t_i-t_i')/(x_i-x_k).
Distinct denominators give t_i=t_i'. Thus t_i=f(x_i).

For four distinct classes including every saturated class, compare the two analogous pairings. Their slope identity forces the unique interpolating cubic on the four classes to have zero cubic coefficient: the linear and quadratic contributions cancel, while the cubic coefficient multiplies (x_j-x_k)(x_i-x_l) (up to sign). Fix three distinct classes including every saturated class; each additional class belongs to the same quadratic, and when exactly three classes occur interpolate directly. Hence f(x)=a x²+b x+d. The sum of slopes in a matching is a X+p b=a X, so a X=0.

If X != 0 then a=0. The ordinary Erdos–Ginzburg–Ziv theorem gives a p-subset with first residue sum zero among 2p occurrences. Its t-sum is zero for this affine-linear f, hence its second lift sum is p c != 0 modulo p², contradiction. Thus every selected 2p occurrences have X=0. If the fiber has 2p+1 occurrences, the 2p-deletion identities force every first residue identical, violating the multiplicity bound. This proves the mass bound.

At mass 2p, EGZ gives J of size p with first sum zero, and its complement also has first sum zero since X=0. Short-badness forces each t-sum to be -c. Hence a Q=-2c, in particular a,Q !=0, and a times the squared-residue sum of every such J is -c. Divide by a to get Q/2. QED.

## Exact p=11 boundary census

Normalize a maximum-multiplicity first residue to 0 and a maximum among the remaining distinct first residues to 1 (affine change, realized by an invertible linear change in the plane with fixed nonzero second residue). The necessary conditions X=0, Q!=0, and every size-11, first-sum-zero squared sum equal to Q/2 are affine invariant. Enumerate count profiles m_0=A, m_1=B, 1<=B<=A<=10, others <=B, total 22. Track subset length, first sum, and a bitmask of all squared sums modulo 11. Ordinary descending-length subset DP is exact on occurrence lists. Run:

    g++ -O3 -std=c++17 sims/affine-fiber22-agent131.cpp -o /tmp/fiber22
    /tmp/fiber22

958,994 normalized profiles, 87,182 with X=0, 79,264 also Q!=0, exactly five necessary survivors:

    10,10,0,0,0,0,2,0,0,0,0
    10,10,0,0,0,1,0,1,0,0,0
    10,10,0,0,1,0,0,0,1,0,0
    10,10,0,1,0,0,0,0,1,0,0
    10,10,1,0,0,0,0,0,0,0,1

No sufficiency assertion is made for these profiles. In particular with residue multiplicity <=9 every nonzero affine fiber has mass <=21. The new 61-term A=11 branches and (A,B)=(10,10) branch are excluded in the companion census, so every still-hypothetical length-61 short-bad sequence has all nonzero affine fibers of mass <=21: two different residues on such a fiber are independent, and mass 22 would require two multiplicity-ten residues. This uses the exact branch exclusions, not an unrestricted classification.
