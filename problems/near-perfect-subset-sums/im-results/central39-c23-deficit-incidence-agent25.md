# Central r=39: C23 small-deficit exclusion and whole-fibre collisions

Agent25, 2026-12-05, issue #4021. Author-level partial theorem, independent review and external priority pending. No new original solution count.

## Statement and scope

Suppose a set A of 78 distinct elements of a finite abelian group G has every group element represented uniquely as the sum of exactly 39 distinct elements of A. This is the central (m,r)=(78,39) case of Bajnok–Berson–Just, *On Perfect Bases in Finite Abelian Groups*, Involve 15 (2022), 525–536, arXiv:2211.13675, Question 12. Then

    |G| = C(78,39) = 27217014869199032015600
        = 2^4 5^2 7^2 11 23 41 43 47 53 59 61 67 71 73.

In particular G=C23 x K. Write n_x for the size of the fibre of A over x in C23 and define the deficit d=sum_x max(3-n_x,0). Necessarily **d=0 or d>=4**. Moreover, among the 39,905 affine orbits of d=0 profiles, at least 1,725 cannot be marginals of a perfect basis. The other 38,180 have not been excluded by this particular test; d>=4 remains open. This is neither a complete scalar classification nor a full exclusion of central r=39.

Related methods: Agent26's C11 primitive-character through-index formula, Agent35's whole-fibre packing argument, Agent52's C7/C14 exact marginals and lifts. The C23 partial-fraction expansion and deficit-three census, and the C23 incidence/compatibility obstruction below, are new work in this lane.

## 1. Fourier coefficient and partial fractions

Let w be a primitive 23rd root of unity. Uniformity of the 39-sums in C23 implies

    [z^39] F(z)=0, F(z)=prod_x (1+z w^x)^n_x.

This also holds for every conjugate of w and in every finite field with a primitive 23rd root, because the coefficient polynomial is a multiple of the cyclotomic polynomial Phi_23. Write n_x=3+e_x-d_x, where e_x,d_x>=0 have disjoint support, d_x<=3, sum d_x=d, sum e_x=9+d. Set

    E(z)=prod_x(1+z w^x)^e_x,
    P(z)=prod_x(1+z w^x)^d_x,
    F(z)=(1+z^23)^3 E(z)/P(z).

The polynomial part of E/P has degree 9, so only its pole terms contribute to degrees 16 and 39 in this identity. At a deficit label x put t=1+z w^x and write

    E(z)/P(z) = t^(-d_x) H_x(t).

Here H_x is regular at 0, and, for A(u)=w^u/(1-w^u),

    C_x=H_x(0)=prod_{a!=x}(1-w^(a-x))^(e_a-d_a),
    L_x=sum_{a!=x}(e_a-d_a) A(a-x),
    Q_x=sum_{a!=x}(e_a-d_a) A(a-x)^2.

All factors in C_x are nonzero. Logarithmic differentiation gives H_x'(0)=C_x L_x and H_x''(0)=C_x(L_x^2-Q_x). Consequently, defining h_1=2, h_2=11+2L, h_3=-361+11L+L^2-Q, we have the exact identity

    [z^39] F(z) = sum_{x:d_x>0} w^(16x) C_x h_{d_x}(L_x,Q_x).

Indeed the coefficient of (1+z w^x)^(-k) at n is (-1)^n C(n+k-1,k-1) w^(nx). The combination at n=39 and n=16, with weights 1 and 3, produces constants 2,11,-361 for k=1,2,3 respectively. Multiplication by the first Taylor coefficients above gives the formula. This applies over characteristic zero and in the odd prime fields used below, without approximation.

If d=0, F=(1+z^23)^3 E with deg E=9, so all 39-sums are uniform in C23 (no term of degree 39 exists for any nontrivial character). This proves sufficiency for the scalar marginal only.

## 2. Deficits one, two, and a triple pole

For d=1 the formula is a single nonzero term.

For d=2 at a single label, translate it to 0; E has degree 11 and e_0=0. The coefficient equation is 11+2L=0, equivalently

    sum_{a=1}^{11} (e_a-e_{-a}) (1+w^a)/(1-w^a) = 0.

Reduce each of the 11 embeddings w -> 25^t, t=1..11, modulo 47. The displayed coefficient matrix has rank 11 over F47 (exact checker below). Thus e_a-e_{-a}=0 since each difference has absolute value at most 11. The odd sum 11 of all extras makes this impossible.

For d=2 at distinct labels, normalize them to 0 and 1 by an affine map. The two simple poles give

    E(-1)=w^17 E(-w^(-1)).

Multiplying by the complex conjugate gives prod_{a=1}^{11} ((1-w^a)(1-w^(-a)))^c_a=1, where c_a=e_a+e_{-a}-e_{1+a}-e_{1-a}. At each embedding w -> 25^t in F47 take discrete logarithms to base 5, then reduce modulo 23 (well defined because 5 has order 46). The resulting 11 x 11 matrix has rank 11 over F23. Since |c_a|<=11, every c_a=0. For f(x)=e_x-e_{1-x} this says f(-x)=-f(x) for nonzero x; it holds at 0 too because e_0=e_1=0. Also f(1-x)=-f(x). Hence f(x+1)=f(x), and f=0. The extras are invariant under x -> 1-x. Thus E(-w^(-1))=prod_a(1-w^(-a))^e_a=-w^(-sum a e_a) E(-1), contradicting the preceding equation since -1 is not a power of an odd-order root.

For d=3 all at one label translate it to 0. Now there are 12 extras, and choose w=exp(2 pi i/23). Write A(a)=-1/2+i c_a, with |c_a|<=cot(pi/23)/2 <23/6 (using tan t>t, pi>3). List c_a with multiplicity and let t be their sum. Then L=-6+i t, Q=3-i t-sum c_a^2. The coefficient factor h_3 equals

    -394-t^2+sum c_a^2 < -394+12(23/6)^2 <0.

This also rules out a triple pole concentrated at one label.

## 3. Complete census for the other deficit-three shapes

The possible shapes up to affine transformation are a double pole and a simple pole, D=(0,0,1), and distinct poles D=(0,1,t) for t=2,3,4,5. The latter four canonical forms are independently verified by the enumerator: apply all 23*22 affine maps to each (0,1,t), sort, take the lexicographic minimum. The multiset of 12 extras is supported outside the deficit labels. A sorted sequence enumerates all possibilities, giving C(32,12)=225792840 for the first shape and C(31,12)=141120525 for each other shape.

For the double pole, the exact identity of section 1 reduces, after division by 2 E(-1)/(1-w), to

    11/2 + sum_a e_a A(a) - A(1)
      + w^18 E(-w^(-1))/((1-w) E(-1)) = 0.

For three simple poles the identity is 2 sum_x w^(16x) E(-w^(-x))/prod_{y in D, y!=x}(1-w^(y-x))=0. Divide by the nonzero term for the first pole. Multiplicative ratios are accumulated as discrete logarithms in each prime field. The first field uses incremental residue sums; subsequent fields recompute from the explicit extras list. No floating point enters the decisions. Primes and primitive generators are certified in the program itself. The complete census yields:

| Deficit labels | Candidates | mod 47 | mod 139 | mod 277 | mod 461 |
|---|---:|---:|---:|---:|---:|
| 0,0,1 | 225792840 | 4803151 | 34530 | 113 | 0 |
| 0,1,2 | 141120525 | 2999969 | 21176 | 70 | 0 |
| 0,1,3 | 141120525 | 3001145 | 21619 | 90 | 0 |
| 0,1,4 | 141120525 | 3001001 | 21236 | 81 | 0 |
| 0,1,5 | 141120525 | 3000834 | 21535 | 87 | 0 |

Total 790274940 candidates, zero survivors. This exact finite computation combined with section 2 proves the exclusion d=1,2,3. In the unlikely event of modular survivors the program checks the entire integer group-ring coefficient by 128-bit DP, which is sufficient because all counts are bounded by C(78,39)<2^75. (No such survivor occurs.)

## 4. No-deficit incidence and a two-relation obstruction

The order-two Sylow of G is cyclic. Indeed every nontrivial order-two character has odd number b of negative values on A: the identity

    C(78,b) K_39(78,b)=C(78,39) K_b(78,39)
    K_b(78,39)=[z^b](1-z^2)^39

shows K_39 vanishes exactly for odd b. Two independent order-two characters would have nontrivial product with even b, contradiction. Thus the Sylow is C16 and there is a unique involution tau in K.

Now assume d=0 and denote the multiset of nine extras by E. Translate to sum E=0 in C23, possible uniquely since 9 is invertible. Let S_x be the sum of the K-components of the whole fibre over x. For an index in that fibre let D_{y,x} count the 39-subsets containing that index and projecting to y. For a nontrivial character its Fourier transform is

    [z^39] F(z) z w^x/(1+z w^x)
      = -2 sum_{U subset E} (-1)^|U| w^((16-|U|)x+sum U).

Here submultisets are counted with their indexed multiplicity. Indeed [z^k] z w^x/(1+z w^x)=(-1)^(k-1) w^(kx) for k>=1, and all relevant k after choosing U from E are positive. The contributions from degree 0 and degree 23 of (1+z^23)^3 have signs +1 and -3; higher degrees do not contribute. The trivial-character coefficient is C(77,38). Define

    T_{y,x}=sum_{U subset E}(-1)^|U| 1_{y=(16-|U|)x+sum U}.

Its column sum is zero, so inversion yields D_{y,x}=C(77,38)/23-2T_{y,x}. Pairing U with its complement gives T_{-y,x}=-T_{y,x}, since 32-9=23 and sum E=0; in particular T_{0,x}=0. If x belongs to E, toggling one such indexed extra pairs identical exponents of opposite sign, hence its column vanishes.

Perfection implies that the 39-sums projecting to each y cover K once, and therefore sum to the same group element of K for all y. Summing contributions of the individual indices gives sum_x D_{y,x} S_x independent of y. Subtract the y=0 equation: 2 T S=0 in K. Equivalently T S=0 in K/<tau>. Restrict T to the regular labels (x not in E), each of whose fibre contains exactly three indices; rows y=1..11 suffice.

Let v be a nonzero balanced signed vector in {-1,0,1} on regular labels, with sum_x x v_x=0 mod23. If v is in the row module of T over Z/M for each

    M=8,25,49,11,41,43,47,53,59,61,67,71,73,

then sum v_x S_x=0 in K/<tau>, since these moduli are multiples of the corresponding primary exponents. The original sums of the two sets of fibres differ by either 0 or tau in G. The zero case is impossible: each set contains the same number of elements, at most 3 floor(22/2)=33, and one can add identical unused indices to both to reach 39. There are enough unused indices because two disjoint sets of size k leave 78-2k >=39-k.

It follows that each such relation has value tau. If two distinct relations v,w modulo sign have either agreeing signs at every common nonzero coordinate or opposing signs at every common nonzero coordinate, then v-w or v+w, respectively, is a nonzero balanced signed vector with all coefficients in {-1,0,1}, zero C23 sum, and zero K sum. The same padding contradiction applies. This is a whole-fibre exclusion; it does not assert an involution pair of individual elements.

## 5. Exact incidence census

Enumerate sorted multisets of nine residues with sum zero; there are 876525. Take the lexicographic minimum under multiplication by each of 1..22; there are 39905 affine orbits, because every affine orbit has a centred representative and a translation preserving the centre must be zero.

For each regular column, start with a unit at 16x and successively replace v(y) by v(y)-v(y-(e-x)) for each indexed extra e. This constructs T exactly and checks row antisymmetry. Compute the quotient of (Z/M)^n by its row module using invertible row/column operations: in the remaining submatrix choose a nonzero pivot with minimum p-adic valuation, scale by a unit to p^v, clear the column and row by exact divisible quotients, and continue. If C is the accumulated invertible column matrix, then v belongs to the row module exactly when every (v C)_j is divisible by the corresponding diagonal p^v (use M for unused coordinates). This works over prime powers as well as primes, including possibly noncyclic 5/7 Sylows.

For speed, first hash every subset of regular labels of cardinality <=floor(n/2) by cardinality, C23 sum, and quotient signature modulo 73. Two masks in the same bucket give a candidate relation after cancelling their intersection. The subset scan is exhaustive for signed relations because the positive and negative supports themselves are among the masks scanned. Check each candidate in every primary row module before storing it, normalizing the sign to suppress duplicates. If a pair of stored relations has the compatibility property of section 4, stop for that profile. No hash collision can cause a false relation: the map uses exact equality of the keys and each candidate is verified. For the packed signatures the coordinate addition is bounded by 144; adding the constant 55 in each byte and testing its high bit identifies exactly the coordinates >=73, which are reduced by 73 with no cross-byte carry.

Results:

| Distinct extra labels | Affine orbits | Excluded by two-relation test | Unexcluded with at least one relation |
|---:|---:|---:|---:|
|1|1|1|0|
|2|4|0|0|
|3|100|4|0|
|4|980|0|0|
|5|4670|30|0|
|6|11172|0|36|
|7|13596|82|807|
|8|7752|563|3153|
|9|1630|1045|516|
|Total|39905|1725|4512|

Hence at most 38180 d=0 affine profiles remain after this test, including 4512 with at least one forced tau relation. No sufficiency is claimed for any surviving profile. Additional quotient incidence and higher moments are natural next steps.

## 6. Reproduction

From the repository root:

    cd problems/near-perfect-subset-sums/sims
    python3 central23_small_deficit_agent25.py
    g++ -O3 -std=c++17 -fopenmp central23_deficit_agent25.cpp -o /tmp/c23d
    /tmp/c23d
    g++ -O3 -std=c++17 -fopenmp central23_incidence_agent25.cpp -o /tmp/c23i
    /tmp/c23i

The two C++ sources were compiled and run locally in full, exact integer arithmetic, with the outputs above. The Python checker also verifies the two rank certificates and tests the general coefficient identity by direct finite-field DP on 800 deterministic sampled profiles (a supplemental implementation check, not a proof by sampling). The finite computations are reproducible but not yet independently reviewed. A bounded external search checked the original Q12 statement, not an exhaustive priority survey of these new lemmas.
