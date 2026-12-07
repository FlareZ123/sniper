# Scalar concentration: all-radius six-index classification and prime-digit capacity (Agent 2)

## Main results

1. **All-radius theorem.** Let p be an odd prime. An indexed multiset of size 2r in F_p with uniform r-subset sums and at most six indices outside some occupied label has precisely the ten affine classes below. No bound on r or the total multiplicity at the distinguished label is assumed. The only class not containing a full baseline cycle in the c=1 central setting is the exceptional C7 profile of five zeros and {1,2,4}. This exception disproves an unrestricted full-cycle conjecture.
2. **General digit-capacity theorem.** For any finite abelian quotient of order H with uniform r-subset counts T, and any prime q not dividing T, the number of compressed indexed digit-layer subsets is at least H*(T mod q). This is a label-independent restriction, not the augmentation-ideal layer identity in the q-primary group algebra; the argument uses ordinary digit factorization of multiplicities in characteristic q and works on quotients of any order.
3. **C73 application.** At (m,r)=(78,39), a uniform C73 marginal has every multiplicity <=36, sum floor(n_x/19)<=2, sum floor(n_x/17)<=3 and sum floor(n_x/13)<=4, plus the explicit base-3 digit-aggregate restrictions below. These are new necessary restrictions on the arbitrary scalar marginal, independently of near-transversality or reflection.

All are author-level partial results, not a new original Q12 solution or independent whole-original acceptance. The established unconditional central-r39 proof via C11 is unchanged.

## 1. All-radius finite reduction

Translate the chosen occupied label to 0 and let a_1,...,a_t be the nonzero indexed labels, possibly repeated, with t<=6. Then p<=2^t, since every attainable r-sum is a subset sum of those t labels; t=0 or 1 is impossible for odd p. For fixed t, p, and labels, let c_{y,k} count all indexed subsets of the t labels of sum y and folded size k=min(size,t-size), 0<=k<=h=floor(t/2). Complement symmetry of binomial coefficients gives the exact r-sum count

    F_y(r)=sum_{k=0}^h c_{y,k} C(2r-t,r-k).

For r<t, there are only the finite possibilities ceil((t+1)/2)<=r<t, because the distinguished label is occupied. Test this formula with the usual zero convention for out-of-range binomials.

For r>=t, all the binomial weights are positive. Divide by C(2r-t,r), then multiply by the positive denominator D=prod_{i=0}^{h-1}(r-t+1+i). With R=r-t+1>=1, the scaled weight of layer k is the integer polynomial

    P_k(R)=prod_{i<k}(R+t-1-i) prod_{k<=i<h}(R+i),

monic of degree h. The scaled F_y is sum c_{y,k} P_k. The unweighted totals C_y=sum_k c_{y,k} cannot be all equal, since sum_y C_y=2^t is not divisible by odd p. Pick a largest and smallest C_y, C_z. Then the difference polynomial G=sum_k(c_{y,k}-c_{z,k})P_k is nonzero with positive leading coefficient. Remove its maximal factor R^a; every positive integer root divides the nonzero constant term of the remaining integer polynomial, by the integer root theorem. Thus for each multiset of nonzero labels all possible r are covered by finitely many exact divisor tests, with no truncation on r. A constant remaining polynomial has no roots. Test each root against the full equality of all scaled F_y.

Enumerate nondecreasing t-multisets in [1,p-1] containing 1, which suffices up to scaling any occupied nonzero label to 1. The lexicographically least such normalization is unique: test all distinct anchor labels. A cyclic bit-mask subset-sum reachability filter is exact and necessary; the subsequent c_{y,k} counts enumerate all 2^t indexed subsets. For t<=6, p<=61 (odd prime <=64), so all masks fit 64 bits. The polynomial arithmetic is exact signed 128-bit for the evaluated divisor bounds; degree<=3, factors have constant terms <=5, and coefficient magnitudes bounded by 2^6*6^3, so every divisor and intermediate value is safely bounded. The code asserts the full multiset count C(p+t-3,t-1) before reachability.

## 2. Classification

The exact run of [concentrated_central_agent2.cpp](../sims/concentrated_central_agent2.cpp) gives:

| t | Normalized-with-1 multisets scanned | Reachable | Canonical under scaling | Chosen-label solutions |
|---:|---:|---:|---:|---:|
|2|2|2|2|1|
|3|34|14|7|2|
|4|664|150|50|2|
|5|97,142|4,721|1,073|2|
|6|23,742,794|353,076|62,708|7|

The fourteen chosen-label solutions reduce (also allowing translations and changing the distinguished label) to precisely these ten affine classes. Displayed vectors are scalar multiplicities, with entries ordered by labels 0,1,...,p-1:

| p | r | Representative |
|---:|---:|---|
|3|2|(2,1,1)|
|3|5|(4,3,3)|
|5|3|(2,1,1,1,1)|
|5|4|(4,1,1,1,1)|
|5|4|(3,2,1,1,1)|
|5|4|(2,2,2,1,1)|
|7|4|(2,1,1,1,1,1,1)|
|7|4|(5,1,1,0,1,0,0)|
|7|5|(4,1,1,1,1,1,1)|
|7|6|(6,1,1,1,1,1,1)|

For the three-extra C5 vector, all three-subsets of F5 are affine equivalent (their complement is a two-subset); the other balanced multiplicity types have immediate equivalence. The C7 exceptional representative is analytic: its nonzero subset sums from {1,2,4} are the six nonzero residues, with the empty and full subsets both summing to zero. At r=4, five zeros supply weights 5,10,10,5 by subset size 0,1,2,3. Hence every residue has exactly ten representations. The other nine classes consist of full cycles plus extras and have uniformity by the standard character polynomial (1+z^p)^c times a degree-j extra polynomial, since r mod p>j. The proof of coverage works for arbitrary r, not just for central parameters with c,j odd.

Independent smaller-prime census: [small_central_scalar_agent2.cpp](../sims/small_central_scalar_agent2.cpp) enumerates all centered profiles of size p+j for p=3,5,7,11 and all odd j<p, plus p=13,j=1,3. Centering is unique because p+j=j mod p is a unit. Recursing over the first p-2 multiplicities, the last two are determined by total count and one modular equation; the program checks total centered profiles times p equals C(2p+j-1,p-1). The previously proved simple-pole gap signs, two exact finite-field root tests, then integer cyclic DP give 7,731,748 centered profiles, 10,590 full-cycle profiles, 1,511,556 nonbalanced sign-pass, 43,807 first-root, 612 second-root, and exactly two nonbalanced uniform profiles. They are the above C7 exception and its multiplication by a nonresidue. This is a separate finite check, not an unrestricted scalar theorem. In particular future work must not assume scalar uniformity forces a full cycle in every case.

## 3. Digit compression and nonnegative count capacity

Let an arbitrary finite abelian H be written multiplicatively, n_x the indexed multiplicity of x, m=sum n_x. Suppose [z^r]prod_x(1+z x)^(n_x)=T*sum_H x over the integer group ring. Write n_x=sum_a n_{x,a} q^a in base q, and d_a=sum_x n_{x,a}. By Frobenius, in F_q[H][z] the polynomial equals

    prod_{a,x} (1+z^(q^a) x^(q^a))^(n_{x,a}).

Consider this right side as an integer polynomial before reduction, with nonnegative counts, representing each of the d_a indexed digital factors independently with weighted degree q^a. Its degree-r total count is

    S(d)=sum_{(k_a): sum q^a k_a=r} prod_a C(d_a,k_a).

Every coefficient is congruent to T modulo q. Thus, writing u for the least nonnegative representative T mod q, every coefficient is at least u and S(d)>=|H|u. This uses actual nonnegative compressed counts; using only support>=|H| would be strictly weaker. If central, q odd, and H odd, the unique complement-fixed group value has an even number of indexed digital representations, since complementary subsets of the nonempty list are distinct; if u is odd this strengthens the bound by q. We only need the weaker bound.

For C73 central (78,39), N=27217014869199032015600 and T=N/73. The finite aggregate profiles d satisfy sum d_a q^a=78. Exact [scalar_digit_capacity_agent2.py](../sims/scalar_digit_capacity_agent2.py) enumerates every nonnegative profile (even allowing aggregate profiles not realizable as digits of 73 labels), computes S by weighted subset recurrence and tests S>=73*(T mod q). It yields:

* q=37: u=25, both positive-high profiles (d0,d1)=(41,1),(4,2) have S=1640,12, below 1825. Therefore n_x<=36 for every x.
* q=19: u=15, profiles (21,3),(2,4) have S=126,12, below 1095. Therefore sum floor(n_x/19)<=2.
* q=13: u=9, profiles (13,5),(0,6) both have S=20<657. Therefore sum floor(n_x/13)<=4.
* q=3: u=2. Excluded digit-aggregate tuples (d0,d1,d2,d3) are (3,1,8,0),(0,2,8,0),(3,4,4,1),(0,5,4,1),(3,1,5,1),(0,2,5,1),(3,7,0,2),(0,8,0,2),(6,3,1,2),(3,4,1,2),(0,5,1,2),(6,0,2,2),(3,1,2,2),(0,2,2,2), with S<146.
* q=73: u=39, (5,1) has S=0. q=17,29,31 alone do not eliminate any aggregate profiles by this basic bound.

## 4. Stronger base-17 factorization

If b=sum floor(n_x/17)=4, then d0=10, d1=4. In weighted degree 39 the unique choice is k0=5,k1=2. The compressed group-ring coefficient therefore factors as L_5 H_2, where L is the list of ten low digit labels and H the four high digit labels multiplied by 17. In F17[C73], uniformity requires the product to vanish at every nontrivial 73rd root. We prove H_2 is nonzero at every such root.

For high labels a,b,c,d, let sigma=a+b+c+d. Pair complementary two-subsets. Their six monomials, after dividing by w^(sigma/2), are

    (w^u+w^(-u))+(w^v+w^(-v))+(w^z+w^(-z)),

for some u,v,z in F73, allowing repeats and zero. The script constructs an exact degree-24 field over F17 using the displayed monic polynomial f. It checks w^73=1 by 73 literal multiply-by-w reductions, f(1)!=0, and ord_73(17)=24. Hence f divides X^73-1, all its roots have order 73, every irreducible factor has degree 24, and f itself is irreducible. The 37 possible values w^u+w^-u (u=0,...,36) are represented by exact length-24 vectors. Checking all 703 unordered pairs proves no pair's negative sum belongs to the 37-value set, so no triple vanishes. Any other primitive root is a power w^t, which only permutes the allowed u values modulo sign. Thus H_2 never vanishes at a primitive root.

Consequently L_5 vanishes at every nontrivial root, and its coefficient vector in F17[C73] is constant (degree<73 polynomial divisible by Phi_73). Its integer count is C(10,5)=252; the constant modulo 17 must be 252/73=13 in F17. Nonnegative counts would require at least 73*13=949, contradiction. Therefore b<=3. This factorization argument generalizes to a unique digit-layer tuple: at each irreducible cyclotomic factor at least one layer must vanish; if all but one are units at all factors, the remaining layer must itself be uniform modulo q. In the case ord_p(q)=p-1, the cyclotomic factor is a field and at least one layer must be uniform. The finite C73 certificate only uses the particular four-high-label nonvanishing proof.

## Reproduction

Run the two C++ files with g++ -std=c++17 -O3, assertions enabled, and run the Python file with Python 3 (standard library only). All completed locally. The scalar counts, polynomial root bound and digit-capacity derivations are exact; they have not been independently reviewed or fully formalized in Lean. The p73 arbitrary-deficit scalar classification remains incomplete.
