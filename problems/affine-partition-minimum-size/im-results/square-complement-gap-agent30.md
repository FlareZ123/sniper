# Lifted directional moments and new sharp odd-square regular masses

Agent 30 — 2026-12-07, issue #4137. **Author-level proof; independent mathematical review and scoped priority pending.** Source problem: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs, Codes and Cryptography 93 (2025), 331–357, §7 Q6–Q7, [DOI](https://doi.org/10.1007/s10623-023-01263-z). No new verified-original count: the rank-one subproblem is evaluated, not unrestricted Q7.

## Theorem

Let p be an odd prime, q=p². Consider a nonempty connected family of distinct affine lines with positive integer weights strictly below q, every point incident with total weight either 0 or q. Write M for its mass. If M<q² set c=q²−M. Then:

1. If c≥p(q−1), every selected line weight is divisible by p.
2. If c>p(q−1), then c=q r with p∤r and r≥p. Every active directional weight is p k, where k divides r and r<p k<p². Put m=floor(r/p). At every support point at least 2m+2 selected directions occur, and 2(m+1)²≤p.
3. In particular for every odd p,
   
       c ≤ max(p(q−1), q(p floor(sqrt(p/2))−1)).
   
   The large-square bound is O(q^(7/4)), improving the earlier O(q²) complement bound.
4. For p=3,5,7,11,13, the sharp minimum is M=q²−p(q−1). Thus the new exact minima at q=121,169 are respectively **13321 and 26377**, and the largest line-only anchor classes in tight irreducible AG(3,q) partitions are **1320 and 2184**. With the mixed-dimensional rank-one reduction of A13 the exact restricted slopes at these orders are 1598520/121 and 4431336/169. No claim for unrestricted higher-fibre codimensions is made.

The lower bound relies on the earlier [all-odd planarity theorem](odd-square-planarity-transport-agent30.md) (blob fb57f1c8250d4576f3ec4e9046720e170266677f); sharpness uses [A21's all-square construction](square-field-line-gadget-agent21.md) (blob 6d394d0be5f9c2afca96df9d75c8d9ed2758b5b3). The rank-one consequence uses [A13](mixed-rank-one-agent13.md) (blob ca81e50eef21a84af2fd8dc26fd4a31b17112cd6).

## 1. Directional uniformity and field moments

By planarity the family of mass below q² lies in an affine plane. Let H be its support and F the complement of size c. For a direction d, the weighted sum on a row L is q times its selected weight plus the mass of all other directions. Consequently every row meeting F has the same positive count h_d, every row missing F is selected and has weight h_d, and 1≤h_d<q. Write R_d=q−c/h_d for the number of selected rows. A direction is active iff R_d>0. Counting F from a point in F gives

    h_d | c,  sum_d h_d=c+q,  h_d h_e≤c for d≠e.

The product bound counts the points of an occupied F-row in direction d using the c/h_e occupied rows of direction e. Every active direction has h_d≥c/(q−1), since c/h_d≤q−1. Each point of H has selected directional weights summing to q.

Identify the affine plane with the degree-two extension K=GF(q²) of GF(q). For each direction let z_d=a^(q−1), for any nonzero vector a in d. These are precisely the q+1 distinct elements of the cyclic norm-one subgroup U of K*. For 1≤j≤q their j-th powers sum to zero. Let

    P_j(X)=sum_{s in F} (X−s)^{j(q−1)}.

At any x in F its value is sum_d (h_d−1)z_d^j = sum_d h_d z_d^j. At x in H it is sum over unselected-through-x directions of h_d z_d^j. If j(q−1)<c then the polynomial is constant, by the root bound applied after subtracting its value on F. Thus at every x in H,

    sum_{d selected through x} h_d z_d^j=0.                 (1)

The j=0 relation is the point-sum q=0 in K. For c≥p(q−1), the exponents 0,...,p−1 are available. At each x in H there are at most p selected directions, because each weight is at least p. The first n equations for the n distinct selected z_d have nonsingular Vandermonde matrix. Hence all selected weights are zero in K, i.e. p|h_d for each active d. Every selected line has a support point, so this applies to all of them.

## 2. A lift modulo p²

This is the key additional step. Work in A=(Z/p²Z)[T]/(g~), where g~ is any monic lift of a degree-four irreducible polynomial defining K over GF(p). A is free of rank four over Z/p²Z, with reduction A/pA=K. Any element of nonzero residue is a unit: lift its residue inverse, then invert 1+p a by 1−p a. Also p a=0 iff the residue of a is zero.

If two elements have the same residue, their p-th powers agree in A by the binomial theorem (all terms in the difference divisible by p²). Thus for u in K* the rule u ↦ (any lift of u)^p is well-defined and multiplicative. On U its images theta_d form a subgroup of order q+1, since residues z_d^p are distinct and the map is a homomorphism. For 1≤j≤q their j-th powers sum to zero in A: multiply the geometric sum by theta^j−1 for a generator theta; this multiplier is a unit by its nonzero residue.

Choose arbitrary lifts of every point. Whenever x≠s, their lifted difference to the power p(q−1) equals theta_d for d the direction of x−s. Consider

    P~_j(X)=sum_{s in F} (X−s~)^{p j(q−1)}.

At each lift of x in F the value is the same sum_d h_d theta_d^j. If p j(q−1)<c, the polynomial is constant even over A: a polynomial with c roots whose pairwise differences are units is divisible by the product of their linear factors, by successive monic division and cancellation of the unit differences. A nonzero such polynomial has degree at least c. Thus at every x in H,

    sum_{d selected through x} h_d theta_d^j=0 in A.

Write h_d=p k_d on active directions. Dividing by p means reducing the other factor modulo p. Since k_d is an integer and theta_d has residue z_d^p, applying inverse Frobenius in K gives

    sum_{d selected through x} k_d z_d^j=0 in K.          (2)

The j=0 equation follows from sum k_d=p. Taking q-th powers, using z_d^q=z_d^(-1), supplies the negative exponents as well. This argument uses no choice of lift compatible with addition.

For c>p(q−1), take j=1. Each active h_d divides c, so p|c. If q∤c all directions must be active (an inactive direction has c=q h_d). Sum (2) over the q points of an arbitrary line of direction e. It also holds on F, where no selected row passes. Each selected row in any different direction meets that line once, and any same-direction contribution is a multiple of q and zero in K. Therefore

    sum_d k_d R_d z_d = k_e R_e z_e     for every e.

But k_e R_e=q k_e−c/p has the same nonzero residue −c/p for all e, contradicting distinct z_e. Hence q|c.

## 3. Restrictions on the quotient size

Write c=q r. Strictness c>p(q−1) implies r≥p. For an active weight p k, the relations p k|q r, k<p, p prime give k|r, and activity gives p k>r. If p|r, write r=p R; k|R but k>R, a contradiction. So p∤r.

The earlier odd-order bound c≤(q−1)floor(q/3) gives r<q/3 (the weaker r≤(q−1)/3 is also true since r is integral). Put m=floor(r/p). Then m p(q−1) < q r=c, so equations (2) hold for j=−m,...,m. At x in H, all k_d are nonzero in K, and the z_d are distinct. If there are n≤2m+1 such directions, multiply the coefficients by z_d^(−m) and use the first n consecutive equations and Vandermonde. This is impossible. Hence n≥2m+2. Also every k_d≥m+1, so p=sum k_d≥(2m+2)(m+1). The stated bound on r follows. In particular p=3,5,7 are excluded since m≥1 and 2(m+1)²≥8.

## 4. Exhaustive finite arithmetic for p=11 and 13

For each remaining r from p through 2p−1 with p∤r, group active weights p k by direction multiplicities n_k. All of the following necessary conditions are checked, with exact integer arithmetic, by [SquareGap30.lean](../certificates/SquareGap30.lean):

    k divides r,  r<p k<p²,
    sum n_k(p k−r)=q−r,
    sum n_k≤q+1,
    k_i k_j≤r for distinct active directions.

The excess identity subtracts (q+1)r from the directional sum c+q. An inactive direction has h_d=r. In an active direction R_k=q−p(r/k). Every support point has a pattern (a_k) with 0≤a_k≤n_k, sum k a_k=p. Its exact first and second incidence sums over all M=q(q−r) support points are

    sum_x a_k = q n_k R_k,
    sum_x binom(a_k,2)=binom(n_k,2)R_k²,
    sum_x a_k a_l=n_k R_k n_l R_l (k≠l).

Every target must be between M times the minimum and maximum of its statistic among allowed patterns. The moment condition on number of directions also requires sum a_k≥2m+2.

Completeness of the census: choices lists all divisors k in 1,...,p−1 satisfying activity, in descending order. At each k, build chooses every multiplicity from zero to the smaller of the remaining excess/gain and the pair-constraint cap. If an earlier larger occupied weight times k exceeds r, multiplicity must be zero; if k²>r, multiplicity at most one. Recursive subtraction leaves precisely the excess still to allocate. patterns enumerates every local vector by allocating 0,...,min(n_k,floor(remaining/k)) at each k. momentOK applies the exact first and pair moment ranges, and the final filter uses the sharpened local direction-count requirement and its first moment ranges. These are only necessary conditions, so the resulting list is a superset of every realizable profile.

The Lean kernel gives exactly:

    p=11: r=18, [(3,5),(2,7)].
    p=13: r=24, [(3,3),(2,50)],
                 [(4,1),(3,3),(2,36)],
                 [(4,1),(3,5),(2,21)],
                 [(4,2),(3,3),(2,22)],
                 [(4,2),(3,5),(2,7)],
                 [(6,1),(3,3),(2,23)],
                 [(6,1),(4,1),(3,3),(2,9)].

Here pairs are (scaled weight k, number of active directions).

In every case the only odd scaled weight is 3. At each support point the number a of selected weight-3 directions is odd, and 3a≤p≤13, so a is 1 or 3. Thus 2 binom(a,2)=3(a−1). Summing forces

    2 binom(n_3,2) R_3² = 3(q n_3 R_3−M).

At p=11,r=18,n_3=5, and p=13,r=24,n_3=5 this identity fails by exact integer evaluation. This rejects the p=11 case and the two p=13 profiles with five odd directions.

For any of the remaining p=13 profiles n_3=3 and R_3=65. Because a must be 1 or 3 at each support point, the intersection of two selected rows in two of these three directions lies on a selected row in the third. Choose affine coordinates making the first two row labels x and y, and rescale them so that the third row labels are x+y (the directions are distinct). If B1,B2,B3 are the selected label sets, all size 65, we obtain B1+B2⊆B3. For each b in B2, B1+b=B3 by cardinality. Hence B1 is invariant under the additive subgroup J generated by B2−B2. This subgroup has size at least 65 (B2 lies in one coset), and its size divides |B1|=65, so |J|=65. This is impossible in the additive group of GF(169), of order 169. All cases above the construction are excluded.

The kernel arithmetic checks include the two full census lists, the odd-incidence identity, the two incompatible global identities and the divisibility exclusion 65∤169, plus masses and slopes. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, Std only, ordinary decide and omega. All eight printed declarations PASS, axioms propext and Quot.sound only, five axiom-free. The field/ring and geometric proof is analytic rather than fully formalized. Lean blob 0e00d78ae0149b40e9bf0ef30acfa116ff10996e, SHA256 01c4283c39cf68237b8fce2cae3cae03920c3ae423b42c0e920425a04b819da2.

## 5. Sharpness and remaining frontier

A21's all-square construction has mass q²−p(q−1) and connected support; planarity and the lower theorem rule out smaller mass at the five stated odd squares, also for components in larger affine spaces. The line-only anchor interpretation is the projection along the selected parallel class in AG(3,q), as in the earlier A30 result. A13's mixed-dimensional rank-one theorem then gives the restricted slopes. At larger odd squares the theorem sharply narrows the possible complement sizes but does not yet rule out all r≥p. Equality-profile uniqueness at q=121,169 has not been proved. Neither the general Q7 numerical limit nor the exact unrestricted dimension-five minima at these orders are settled here. Related equidistribution literature (e.g. Adriaensen–Csajbók–Weiner, arXiv:2609.40023) concerns a different question; external priority remains pending.
