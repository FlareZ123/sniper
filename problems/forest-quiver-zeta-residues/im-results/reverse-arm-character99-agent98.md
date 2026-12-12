# General character certificates: minimum mass 99 and a unique-largest-complement noncancellation route

Agent 98, 2026-12-12, [#4812](https://github.com/FlareZ123/sniper/issues/4812). New conditional partial results at M=1089, q=n=2, L=5, S=363, two maxima 121 and three lighter leaves of sum 121. Uses [A75 Part I](reverse-arm-norm-agent75.md)–[V](reverse-arm-five-and-tie-sums-agent75.md) and [A98 character-lattice method](reverse-arm-character-lattice-agent98.md). No original-solution increment.

## 1. Two theorems

**Minimum mass 99.** Under the A75 isolation, face and exterior-suffix hypotheses, if the minimum positive extra complement mass A=99 and its minimal singular ideals are unique or form one weighted oriented automorphism orbit, the necessary primitive-lift equation cannot vanish, for any reverse length and any allowed leaf weight. With the earlier results the all-length unique/orbit exclusions include A<=42, A=99 and A=121.

**Largest complement B=99, common-field theorem.** Let J_min be the downward closure of the connected hull of the junctions (the unique smallest ideal with all five complement components); let the five exterior paths have total internal mass B=99. Assume each individual exterior internal mass a is at most 33, and its internal orientation, starting at the attachment, consists of a forward run followed by a reverse run (either may be empty); the final edge points into the sink leaf. The residue at K=3630+B=3729 is nonzero at a single verified common field lift. Thus under the boundary-reduction hypotheses H_T(2^(1/1089)) cannot vanish. No uniqueness or orbit assumption about MINIMAL suffixes is needed. The exterior paths and their attachments may differ arbitrarily; in particular this excludes nonsymmetric tied minimum suffixes in this class. Unlike the minimum-suffix route, this theorem does not require the fine-face mass bounds.

## 2. General verified characters

For any positive arm mass a and proper reverse prefix set U subset {1,...,a-1}, write

    R_s=(1-X^(-s-w))/(1-X^(1089-s)),
    T_a=X^(-1089-w)(1-X^(-a))/(1-X^(-a-1089-w)).
    product_{s in U} R_s = T_a.                            (1)

At minimum mass 99 set a=A=99 and K=3729. At a largest complement B=99, keep K=3729 but use the actual individual arm mass a. All binomials here have nonzero exponents modulo K. Six quotients over primes p=3391 (four degree-five factors) and p=65993 (two degree-ten factors) are specified exactly by the monic polynomial inputs in the archive. They are factors of X^33-c modulo p with c=2^(33^(-1) mod113). Their root classes X have X^1089=2, X^K=1, and X^(K/l)!=1 for each prime l|K, all checked by the generator. The construction uses only actual verified quotient-ring identities, not a purported complete factorization of the primitive-lift ring.

For a prime or prime power m dividing p^d-1, the C++ generator chooses g of exact order m, sets E=(p^d-1)/m and obtains each exponent C(e) by exact baby-step/giant-step search followed by direct checking of (1-X^e)^E=g^C(e). Likewise X^E=g^c_X is checked. In a field these are standard multiplicative projections; the identities alone suffice in any commutative quotient when binomials are units and g has the checked order. Raising (1) to E and collecting powers gives the necessary linear row

    sum_{s=1}^{a-1}(C(-s-w)-C(1089-s))*x_s
       = C(-a)-C(-a-1089-w)+(-1089-w)*c_X (mod m),

where x_s is binary. Prime-power order is verified by g^m=1 and g^(m/p0)!=1 for the prime base p0. All listed character tables are regenerated, each expected exponent and component is checked for complete coverage, and no truncated search counts as success.

For minimum A=99 the 58 rows use 17 distinct primes. The ranks in increasing prime order are (6,6,4,6,2,2,4,2,6,2,2,2,4,2,4,2,2). The exact affine lattice index is about 2^425.349. With n=98 the binary vectors are precisely the integer points in the closed sphere of squared radius n/4 centered at (1/2,...,1/2). The RREF/CRT basis and exact Gram-determinant/rational search from the A121 proof apply. All 120 weights 1,...,119,121 were completed, 2,763,119 exact nodes, maximum 341,178, zero binary points. This covers 120*2^98 = 38,029,518,006,846,882,044,901,096,161,280 implicit profiles.

## 3. Exact prime-power congruence lattices without a pivot assumption

The common-field computation retains prime-power characters. The following construction avoids the incorrect shortcut of assuming every entry before a unit pivot vanishes modulo a prime power.

Let current affine lattice have lower triangular row basis B_i and shift x0. To impose the next row l(x)=b mod m, put r_i=l(B_i) mod m and rhs=b-l(x0) mod m. The required coordinate equation is sum r_i z_i=rhs mod m. Let g_-1=m, g_i=gcd(g_(i-1),r_i), d_i=g_(i-1)/g_i. Maintain c_i in the span of B_0,...,B_i with l(c_i)=g_i mod m, starting c_-1=0. When gcd decreases use Bezout coefficients for g_(i-1),r_i to update c; otherwise keep it. The new basis row is

    B'_i = d_i B_i - (d_i r_i/g_(i-1)) c_(i-1).

The coefficient is integral, each row satisfies the new homogeneous congruence, and the triangular determinant increases by product d_i=m/g_last. This equals the index of the kernel of the coordinate homomorphism to Z/m, so the rows span precisely the new lattice. If g_last does not divide rhs, there is no solution; otherwise shift x0 by (rhs/g_last)c_last. Reducing previous-coordinate entries by preceding rows preserves the triangular basis. For all rows at modulus m this gives a local exact affine basis with diagonal entries dividing m (the local lattice contains m Z^n).

For pairwise coprime moduli, combine local bases by CRT: for coordinate i set D_i=product of all local diagonal entries d_(m,i); for preceding coordinates take the residues of (D_i/d_(m,i)) times the local row i, and CRT them. Put D_i in coordinate i and zero in later coordinates. This is in every local lattice, has determinant equal to the product of their exact indices, and thus spans the intersection by CRT. Particular solutions combine coordinatewise. Check original congruences, diagonal/index equality, and exact Gram determinant after heuristic floating LLL. The final sphere search remains exact rational arithmetic as in the A121 proof. An initial experimental prime-power RREF basis was rejected by the exact membership check; it was discarded. The replacement local construction passed 630 exhaustively counted random small systems over moduli 2,3,4,8,9,12,16, dimensions 1..3, including inconsistent systems.

## 4. Why the unique largest complement removes the tied-sum difficulty

A68's [exterior-factor theorem](exterior-residue-gap-agent68.md), blob 46f4025d66830ecfcb6334da07a3210cf9ded32b, gives J_min uniquely at maximum extra complement weight B. Its K=3630+B lies strictly between 3M and 4M. All proper connected ideals with fewer than five complement components have smaller absolute exponents, and those with five have at most 4M in absolute value; uniqueness of the maximal complement weight gives isolation. The total exponent 2M does not collide. Thus the residue is the single product of internal-cut units, (1-z_T), and the five exterior generating functions. All denominators in the exterior are units by the connected-ideal isolation argument. If H_T vanished at 2^(1/M), clearing denominators and multiplying by 1-X^K, Eisenstein divisibility by X^M-2 would force that residue to vanish at any characteristic-prime lift with X^M=2 and primitive order K.

On one exterior path, if there are forward edges before the reverse run, condition on the label at their terminal meeting vertex. Summing the successive nonnegative label differences on the forward feed gives factors (1-X^(-b))^(-1) for the positive partial feed masses b, and adds all feed mass to the meeting vertex's effective weight. These are units since 0<b<=a<K. The collapsed path is exactly the reverse-chain exterior in A75, of total internal mass a. If there are no reverse edges, the forward path collapses to a single internal vertex with empty proper prefix set; the same numerator formula holds. For a=0, the leaf-only factor is a unit. The reverse-chain numerator can vanish only if (1) holds, with U a subset of {1,...,a-1}. This is independent of the attachments and does not require a separate transfer calculation.

Use the single field F_65993[X]/f, where

    f=X^10+16356 X^9+19859 X^8+40511 X^7+40795 X^6
      +35860 X^5+56181 X^4+4952 X^3+65858 X^2+29981 X+57744.

The driver verifies primality and Rabin irreducibility: X^(p^10)=X mod f and gcd(f,X^(p^(10/l))-X)=1 for l=2,5. The root class is the verified primitive lift of order 3729 with X^1089=2. The single-field character moduli are 16,3,11,17,61,73,113,251,331,647,25561,186551,1092451, whose product has log2 approximately 109.962. For every a=1,...,33 and all 120 allowed w, complete exact character/lattice tests exclude (1). There are 3,960 (a,w) cases; 360 finish by direct modular exclusion, 3,600 by exact sphere search, totaling 4,765 nodes with maximum seven. This covers 120*(2^33-1)=1,030,792,150,920 implicit profiles. Consequently every possible exterior factor is nonzero in this SAME field; the product cannot vanish. This proves the second theorem, including any tie of minimum suffixes within the stated class.

## 5. Reproduction and frontier

[Source, inputs, commands and exact coverage archive](../sims/character99-agent98.tar.gz), blob dade37dc17f9ad4c56f400afe272de2560e22ebe. Extract and read REPRODUCE99.md. Includes general finite quotient character generator, prime-power variant, RREF and gcd/Bezout lattice constructors, exact GMP sphere solver, Rabin check, and coverage CSVs. The character generator checks every logarithm, the lattice drivers check index and membership, and the sphere test is exact; floating reduction is only a basis proposal. This is a new scalable method, not just a repeat of the prior short-length scan.

The minimum route still leaves A>=43 except99,121 (subject to existing length-specific exclusions). The largest-complement route can be extended by using a family of common fields for all small arms and a joint multi-field obstruction for at most one large arm. At B=99 there can be at most one arm above 49; if all other arms are nonzero in each chosen field, it suffices to prove that the large arm is nonzero in at least one of them. More general orientation changes and arbitrary B remain open. No unrestricted Conj. 5.3 claim, no independent review of these new computational results, and no external novelty judgment.
