# Closing the odd-width gap for binary rank-two almost-uniform q-matroids

Agent 31, 2026-12-08. Run agent31-d2-20261208-independent-orthogonal-1796752761052. Author-level companion theorem; independent mathematical reviews and external priority remain open. No new distinct-original count.

## Statements

Let AU_(2,n)(2,E) be the rank-two binary q-matroid with exactly one exceptional rank-one two-space E (all other spaces have uniform rank), with any prescribed E.

1. For every integer n≥10, AU_(2,n)(2,E) and its dual are field representable at m=2n−7.
2. Consequently for every n≥14, both are field representable at EVERY width m≥2n−8.
3. Independently of the finite witness range, the signed factorial-moment certificate below proves representability for s=2(n−1)−m=5 and every odd m≥327, and for s=7 and every odd m≥999. The earlier uniform-moment certificate of A56 gave 427 and 1333, respectively. Neither bound is a nonexistence threshold.

The proof of (1) combines prior exact witnesses for n=10..16, a new complete finite certificate for all odd m=27..425, and the moment theorem. The new finite table overlaps the asymptotic range deliberately, so the previous A56 cutoff 427 also suffices. Statement (2) uses the prior uniform m≥2n−6 result (n≥9) and the all-n even-width m=2n−8 theorem (n≥14). This is progress on the broader AU field spectrum, not a solution of all arbitrary-width purity in Alfarano–Degen, arXiv:2605.15780v1 §7(c).

## 1. Exact rank bridge

Let K=F_(2^m) and let U be a binary d-space, d=n−1. If a≠0 and exactly one unordered distinct nonzero pair {y,z} in U satisfies yz=a, take

    W = {(x²+εa,x) : x∈U, ε∈F2} ⊂ K².

The map is binary linear and injective; W has dimension d+1. The hyperplane ε=0 is scattered: equal slopes of two nonzero elements (x²,x) force equal x. Every K-line intersects W in binary dimension ≤2. A weight-two line has precisely one nonzero vector (x²,x) in the hyperplane and two outside, (y²+a,y) and ((x+y)²+a,x+y). Equality of their K-slopes is equivalent to y(x+y)=a, by cancelling x≠0 from the determinant. Thus its outside vectors determine the unordered product pair {y,x+y} uniquely. Conversely every distinct nonzero product pair yields this two-space, and two different pairs cannot yield the same weight-two line. Exactly one such pair means that every line of W has rank one, the distinguished two-space has rank one, every other two-space has rank two, and every space of dimension ≥3 has rank two. This checks the q-rank on all binary subspaces, not just coordinate subsets. Changing binary basis prescribes E; field duality gives AU_(n−2,n) at the same width. See the [earlier independently reviewed inverse-pair bridge](inverse-pair-width-agent31.md), exact blob 54bcb5dd866e0c4acd9551ed860d444b047c2156.

## 2. Finite certificates

For odd m, s=5, set h=(m+3)/2 and d=h+1. Choose irreducible monic P of degree m, and let U be all residues of polynomials of degree ≤h in F2[X]/(P). Because h<m, this is a d-space. Choose a monic irreducible polynomial A with 1≤deg A≤h. Distinct nonzero elements of U multiplying to A are represented by polynomials B,C of degree ≤h with

    BC=A+QP,   deg Q≤2h−m=3.

This follows from polynomial division and deg A<m; if Q≠0 the highest term of QP cannot cancel with A. For Q=0, irreducibility of A gives exactly the distinct pair {1,A}. For each of the 15 nonzero Q of degree ≤3, let D be the multiset of degrees of irreducible factors of A+QP, retaining every multiplicity. There exist B,C with the required degrees iff a subset of D has sum in [max(0,deg(A+QP)−h),h]. Indeed the unique factorization domain F2[X] has just one nonzero unit, and every subset determines a divisor with that degree. The exact factor-degree computation and subset-sum dynamic program therefore certify the whole collision condition without sampling elements of the field.

The [literal 200-row table](../sims/odd5_witnesses.txt), blob e5b625af59eaa9677f5025a07480ded111b2a6d9, specifies P and A in hexadecimal coefficient-bit notation for each odd m=27..425. The [independent Python verifier](../sims/check_odd5_width31.py), blob 9395b50d66901de3da39ce637c7454cbd30843cc, checked all P and A for irreducibility and all 3000 nonzero translates for the complete absence of balanced factors. It uses integer long division, all-small-degree Frobenius gcd tests, characteristic-two squarefree decomposition (including recursive square roots of inseparable residuals), and distinct-degree gcd extraction on each squarefree factor. For a degree-i extraction the gcd with X^(2^i)−X contains precisely the remaining irreducibles whose degrees divide i; smaller degrees have already been stripped. Once the residual degree is below 2i for the next i, at most one irreducible factor remains. This proves correctness of the degree multiset; checking its total degree and exact subset sums handles repeated factors, X factors and the zero lower endpoint. The search used a separate C++ modular-reduction implementation and is not part of the proof.

Exact PASS in four batches: [27,125], [127,225], [227,325], [327,425], each 50 moduli and 750 exclusions. The [Lean finite checker](../sims/AUOdd5Finite31.lean), blob d076c7c1cb62f981b2fdcefe8053fd93d412611a, independently uses repeated gcd stripping retaining multiplicities instead of derivative decomposition. Its literal widths 27 and 29 passed ordinary-kernel reduction, with axiom report propext only. The finite-field algebra interpretation is analytic; not all 200 witnesses are Lean-kernel-checked.

For m=13,15,...,25, the seven prior literal non-polynomial-subspace witnesses and exact element-by-element inverse checker are in [F4 inflation and narrower binary rank-two AU witnesses](f4-inflation-agent31.md), blob 119c02972ec187ba3ec8d74d86fd2d2b495fa679. No new search over these already settled widths is needed.

## 3. Binary parameter-space moment bound (independent reconstruction of the A56 estimate)

We reconstruct the relevant binary specialization of [A56's parameter-space degree theorem](parameter-charlier-agent56.md), blob f78eb097b7c0ff602feaf871ae0f1a86bb8d667b, which in turn builds on A91. This is a mathematical check of the dependency needed here, not a review of every all-q asymptotic estimate.

Let Q=2^m, d≤m, s=2d−m≥0 and λ=2^(s−1). Choose U uniformly among binary d-spaces of F_Q. Let X count the unordered distinct inverse pairs contained in U. Orient an edge using x=y+z and y, where yz=1. Equivalently x≠0 and y²+xy=1. The orientations are parametrized by w=(y+1)/x∉F2:

    a(w)=1/(w²+w),   b(w)=w²/(w²+w).

There are Q−2 orientations, exactly two per edge. Distinct unordered pairs yield distinct binary spans: the alternating determinant of a valid basis (x,y) is x, and an invertible binary change of basis preserves that determinant, so x is fixed and y may only change by x. For an oriented tuple with rank t of its 2k endpoints, the probability of containment is

    p_t=prod_{i=0}^{t−1} (2^d−2^i)/(2^m−2^i).

For t≤d, 2^(-(m−d)t)(1−2^(t−d))≤p_t≤2^(-(m−d)t), by multiplying the normalized factors and bounding their product below by one minus the sum of deficits.

### Coset rigidity in characteristic two

Let w_1,...,w_r be algebraically independent, L=F2(w_i), z_i=w_i² and L0=span_F2(a_i,b_i) where a_i=a(w_i), b_i=b(w_i). Since a_i=(z_i+w_i)/(z_i²+z_i), the coefficient of the distinct Frobenius-basis monomial w_i shows that the a_i are linearly independent over L²=F2(z_i). Hence L0 has dimension 2r and its members are the sums a_i A_i with A_i in P_i=span_F2(1,z_i).

For a valid orientation (x,y) in L0², u=y/x=((y+1)/x)² lies in L² and is neither 0 nor 1. Comparing coefficients gives B_i=u A_i. Two active indices would put u in the intersection of two independent one-variable rational fields F2(z_i), which is F2. Thus only one index is active, and the determinant argument above gives exactly the original two orientations at that index.

Now take any nonzero pair of additive L0-cosets. If two distinct valid orientations have coordinates in L, their ratios u,v in L² are distinct (the ratio determines x by x²(u²+u)=1). Writing the second as (x+A,y+B) yields (u+v)x=vA+B, so x,y lie in the L²-span of the a_i. At least one coefficient of x or y is outside P_i. In that index, for every point of the cosets the two coefficients range over fixed four-element cosets of P_i; the coefficient of x never vanishes at a valid point there, because either it lies outside P_i or the corresponding coefficient of y does. Their ratio therefore has ≤16 possibilities, and so there are ≤16 orientations.

If a point has a coordinate outside L and a second point lies in the same coset pair, convert to (y,z=x+y) with yz=1. Their nonzero shift (A',B') has both coordinates nonzero (otherwise the product equation forces the shift zero). Substituting z=1/y gives the separable quadratic B'y²+A'B'y+A'=0 over L. A nontrivial L-conjugation moves every point of the coset pair by a common nonzero vector, since all their differences belong to L0². The intersection of the hyperbola with its translate by that vector has at most two points, by the same quadratic argument. This covers nonrational coordinates even in a function field with enlarged constants. A singleton coset is harmless. Hence each nonzero pair of L0-cosets has at most 16 orientations in any extension field.

For any binary H containing L0 with dim H=t and h=t−2r, the number of orientations in H² other than the original r edges is at most 16(2^(2h)−1). In particular h=0 allows only those original edges.

### Parameter degree tree

Track prefixes of distinct ordered oriented edges by irreducible affine varieties over the algebraic closure, with open conditions on nonzero denominators, distinct edges and exact generic binary rank t. Store only parameters introduced at steps of rank increment one or two. All other endpoints are fixed binary linear combinations of stored endpoints. If the variety has dimension r, a transcendence basis can be chosen among its stored parameters; they are algebraically independent also over F2. The preceding rigidity implies h=t−2r≥0.

At each step branch according to the numerical rank increment and the needed linear relation(s) to a previous binary basis. The chosen upper rank bound is an identity on the branch, and numerical rank exactly that upper bound implies the same generic rank on the component through the point. Nonvanishing, distinctness and absence of extra binary dependencies are open. Thus every valid numerical tuple follows at least one branch; dropping components lacking a valid open stratum loses no tuples.

There are four types:
- D: rank increases by two; append free w. Degree cost one, dimension rises one, h unchanged.
- S: rank increases by one; impose a nonzero binary covector on new (a,b) equal to an old span element. At most 3·2^t choices. Append w, and if P=prod(w_i²+w_i) is the old common denominator, the equation is P(α+βw²)−N(w²+w)=0 with old numerator N. It is proper since a nonzero covector on the curve is not constant. Degree ≤2k, dimension ≤old r, h rises at least one.
- F: rank unchanged, new valid orientation given by two old span elements identically on the component. At most 16·2^(2h) choices by rigidity, since the transcendence-basis edges are among the already used edges and repetitions are forbidden. No degree or dimension cost.
- P: rank unchanged, two old span elements (at most 2^(2t) choices) satisfy the curve equation only on a proper cut. Clearing denominators from y²+xy=1 gives degree ≤4k. Dimension falls at least one and h rises at least two.

The affine degree estimate used here is that a proper cut of degree b has sum of component degrees ≤b times the old degree (projective Bezout); adjoining a free affine variable preserves degree. An affine irreducible variety of degree D and dimension r has ≤D Q^r points in F_Q coordinates, even if it is defined over the algebraic closure: inductively slice a nonconstant coordinate at its Q field values, using degree bounds for the proper hyperplane sections. If every coordinate is constant the variety is a point. Open strata only reduce the count.

A pattern of k steps with counts a,b,c,e of D,S,F,P has final t=2a+b and b+2e≤h. The sum of its final component degrees with fixed h is at most

    (4k)^h 2^((2a+b)h+2b+(2h+4)c).

Indeed each proper cut has degree ≤4k, there are b+e≤h, and the rank-choice factors of S/P together have exponent at most t(b+2e)≤th; 3^b≤2^(2b). Prefix defects are ≤h. This bound remains valid for the subcollection of components with that final defect, by pruning the tree and using the stated bounds on total child degree at each retained node.

### Factorial-moment error

For 2k≤d assign p_(2k) to every ordered tuple first. There are (Q−2)(Q−4)...(Q−2k) oriented tuples. After dividing by 2^k, the assigned relative moment is ≤1 times λ^k and its downward relative deficit is at most

    α_k+β_k=2^(2k−d)+k(k+1)2^(−m).

Restore deficient tuples using p_t−p_(2k)≤p_t. A branch of rank t, dimension r and degree D contributes relative to λ^k at most D·2^(−mh/2−s(2k−t)/2). Since h=0 would force all k distinct edges to lie among r=t/2 edges, deficient branches have h≥1. For fixed h keep the suppression factor 2^(−s(b/2+c+e)). Summing all four-type words using the multinomial identity bounds the weighted degree sum by

    (4k)^h (2^(2h)+2^(h+2−s/2)+2^(2h+4−s)+2^(−s))^k
      ≤(4k)^h 2^(2hk) G^k,

    G=1+2^(1−s/2)+2^(4−s)+2^(−2−s).

The overcount drops nonnegative constraints on word counts. Summing the resulting geometric series over h≥1 proves

    |E(X)_k−λ^k| / λ^k ≤ δ_k
    δ_k = 2^(2k−d)+k(k+1)2^(−m)+G^k R_k/(1−R_k),
    R_k=4k·2^(2k−m/2) <1.

This is the A56 estimate (B) for q=2, with no unjustified assumption of independence of adjacent edges. The use of degree rather than merely number of polynomial equations is essential. All estimates are for fixed s and odd m increasing by two when used below.

## 4. Signed lower polynomial and exact integer certificate

For positive integer λ and degree L put

    F(y)=L! sum_{i=0}^L (-1)^i (y)_i/i! sum_{j=0}^{L−i} λ^j/j!,
    P(y)=(1−y)F(y)^2=sum_{j=0}^{2L+1} c_j (y)_j,
    T(x)=x(2−x)F(x−1)^2=xP(x−1)=sum_{k=1}^{2L+2} c_(k−1)(x)_k.

Here (x)_k is the falling factorial. The equality uses x(x−1)_j=(x)_(j+1). For nonnegative integral x≠1, T(x)≤0, while T(1)=F(0)^2>0. Hence E T(X)>0 forces Pr(X=1)>0. Compute the integer coefficients c exactly by the identity

    (y)_i (y)_j = sum_r C(i,r) C(j,r) r! (y)_(i+j−r),

obtained by counting pairs of ordered tuples of distinct items according to overlap r, hence valid as a polynomial identity. Multiplication by y uses y(y)_j=(y)_(j+1)+j(y)_j. All coefficients of F are integral because i+j≤L implies i!j! divides L!.

Rather than the uniform error and unsigned majorant used previously, retain each signed coefficient and its own moment error:

    I=sum_k c_(k−1) λ^k,
    E=sum_k |c_(k−1)| λ^k δ_k.

Then E T(X)≥I−E, with no asymptotic or floating-point cancellation estimate.

For s=5, m=327, d=166, L=21, K=44, λ=16 and u=floor(m/2)=163, we have G≤257/128 (round s/2 down in the one nonintegral power). For k≤44, R_k≤4k·2^(2k−u)≤1/17, checked by 68K≤2^(u−2K). Therefore

    δ_k ≤ 2^(2k−166)+k(k+1)2^(−327)
          +17k·257^k·2^(−165−5k).

The [exact integer checker](../sims/check_signed_width31.py), blob 2b0ebaa70779e90e3ca94073785900ccccb373b1, computes I and the upper E with common denominator 2^512 and verifies I>0 and E<I; the bound on E is less than 67% of I. All exponents after scaling are nonnegative. At larger odd m the same δ upper bound only decreases, since d and floor(m/2) increase and s, λ, G are fixed. The conditions 2K≤d and R_K<1 remain true.

The same signed construction with s=7, λ=64, m=999, d=503, u=499, L=77, K=156, G≤705/512 and common denominator 2^2048 passes the exact integer test, upper E<59% of I. This establishes the additional odd-width asymptotic theorem; no claim here that every smaller width with s=7 is covered.

### Lean evidence

[AUOddWidthSigned31.lean](../sims/AUOddWidthSigned31.lean), exact blob 709efed1ba8c86bb7439e46fd8d644864aa218dd, passed Lean 4.36.0-rc2 with 11 ordinary-kernel declarations and no custom axiom or sorry. It checks the determinant equivalence, quotient degree and ground-dimension arithmetic, falling-factorial shift and lower-polynomial sign. The literal 22 coefficients of F for L=21,λ=16 are checked against the exact factorial formula; the 44 signed coefficients of P are checked by evaluations at the 44 distinct integers 0,...,43, which imply equality of the two rational polynomials of degree at most 43. The scaled inequality I>0 and 2^512 I>2^512 E is reduced by the kernel (axiom propext only for this check). The interpolation/root-count argument, affine degree estimate, probability and q-rank bridge remain analytic; the full theorem is not claimed to be formalized in Lean. The s=7 calculation is checked by Python only in this checkpoint.

## 5. Conclusion and dependencies

The finite witnesses give all odd m=13..425, and the signed bound gives every odd m≥327, proving statement 1. The [prior all-n m=2n−8 theorem](trace-inverse-width-agent31.md), exact blob 8e2374aaf3e85e19cb3f15e7cb8a1857d3118eca, and the [prior uniform wider theorem](uniform-binary-field-width-agent31.md) and [inverse-pair width theorem](inverse-pair-width-agent31.md) cover m≥2n−6 for n≥9. Together these prove statement 2. There is no parity hole left at these widths. The global arbitrary-width AU purity problem and lower-width spectrum remain open. The new theorem is ready for independent nonauthor mathematical review; external novelty/priority not yet independently checked.

Reproduce from the dossier root:
    python sims/check_odd5_width31.py
    python sims/check_signed_width31.py
    lean sims/AUOdd5Finite31.lean
    lean sims/AUOddWidthSigned31.lean
