# Rank three is impossible for every Gold horizontal shear

Agent 6, 2026-12-05. Author-level theorem with an exact fixed-size polynomial certificate. Independent review and external priority pending; no additional original-problem count.

## Statement

Let K = GF(2^n), 1 <= k < n, gcd(k,n)=1, and d=2^k+1. If L:K->K is binary-linear and x -> x+L(x^d) is bijective, then rank(L) is not 3. This removes rank three for every Gold exponent, not merely the already treated reduced exponents k<=3. Ranks >=4 for reduced k>=4 remain open.

## 1. Reduction to a paired inverse-power bijection

Put A=im L and B=(ker L)^perp for the absolute trace pairing. There is a perfect binary pairing f:B x A -> GF(2), defined by f(b,a)=Tr(by) for L(y)=a. The Gold derivative at a!=0 has image {z:Tr(a^(-d) z)=Tr(1)}: write x=a t and use that t^(2^k)+t has kernel GF(2) and trace-zero image. A collision of the proposed permutation at x,x+a occurs precisely when this hyperplane meets L^(-1)(a). For a in A*, avoiding all such collisions is equivalent to a^(-d) in B and f(a^(-d),a)=epsilon=1+Tr(1). Indeed a hyperplane functional that is nonzero on ker L attains both values on every fiber; otherwise its fiber value is f(a^(-d),a).

The map g:A* -> B*, a -> a^(-d), is bijective. If g(a)=g(a') and a!=a', their ratio is a nontrivial cubic root of unity: a root of X^d-1 is fixed by the 2^(2k) Frobenius, hence belongs to GF(2) or GF(4) since gcd(k,n)=1. This can only occur for even n; then epsilon=1 and g(a+a') is the same element. Linearity of f in a contradicts the three required values 1. Equal cardinalities now give bijectivity.

Suppose rank L=3. Choose binary bases of A and B dual under f and label nonzero vectors by the integers 1,...,7 via their three binary bits. The map g induces a permutation p with a dot p(a)=epsilon for all seven labels. Basis changes act by M on A labels and M^(-T) on B labels. The complete orbit list under GL(3,2) (168 matrices) is:

| epsilon | representative p(1),...,p(7) | orbit size |
| --- | --- | --- |
| 0 | 2,1,4,3,5,7,6 | 24 |
| 1 | 1,2,5,4,6,3,7 | 56 |
| 1 | 1,2,5,6,4,3,7 | 24 |
| 1 | 1,2,5,7,6,3,4 | 56 |
| 1 | 1,3,6,7,4,5,2 | 8 |

The certificate enumerates every permutation of seven labels, checks all seven pairings, constructs each orbit explicitly and checks this list. No field enumeration is involved.

## 2. Two classes have no factorizable reciprocal quadratic

For a fixed p, write the normalized B basis as (1,s,t) (scaling by its first basis element is harmless). Write B_i for the seven nonzero linear forms with binary coefficients, D=product_i B_i, and I_i=D/B_i. Thus D!=0 at every admissible specialization.

The homogeneous quadratic on three label coordinates whose values at the seven nonzero binary vectors are I_(p(a)) must be a scalar multiple of the product of two linear forms, namely the A-coordinate form and its 2^k Frobenius transform. In particular P=sum_i I_i=0, since the sum of any degree-at-most-two polynomial over the binary 3-cube is zero, and its value at zero is zero.

Put a=I_(p(1)), b=I_(p(2)), c=I_(p(4)), u=I_(p(3))+a+b, v=I_(p(5))+a+c, w=I_(p(6))+b+c. The diagonal coefficients of the homogeneous quadratic are a,b,c and its mixed coefficients are u,v,w. For a product of two linear forms, the quadratic vanishes at (w,v,u): this vector lies in the radical of the polar form; for independent factors the radical is their common kernel, and for proportional factors u=v=w=0. Thus

C = a w^2 + b v^2 + c u^2 + u v w = 0.

For each of the two size-56 orbits the exact certificate reduces C modulo P and removes factors of D (all nonzero at admissible points). Calling the resulting polynomial C', it proves D^3 belongs to the ideal (P,C') in GF(2)[s,t]. Specifically the target is an XOR linear combination of monomial multiples of P and C' of degree at most 30. This is inconsistent with D!=0. These two pairing classes are impossible even before imposing Frobenius.

## 3. Frobenius-partner uniqueness for the other three classes

For each remaining p, consider any pair of binary-independent normalized coordinate forms A=(1,x,y), U=(1,u,v) in an arbitrary characteristic-two field. We call U a partner of A if there exists an independent B basis such that

1/(A_a U_a) = B_(p(a)), for all a=1,...,7.

Here each subscript is the binary coordinate form, and every evaluated factor is nonzero. The relation is symmetric in A,U and is defined over GF(2). The actual Gold pair can be normalized this way by scaling A by its first basis element and B by the corresponding inverse-power scale, so U=A^(2^k).

Let j be the label with p(j)=p(1)+p(2); for these three representatives j has its third bit set. Since A_1 U_1=1 and A_2 U_2=xu, linearity of the B form yields

A_j U_j = xu/(1+xu).

In particular 1+xu!=0. Let d0=A_j(1+xu), and let v0=xu+(j_1+j_2 u)d0, with j_i the first two bits. Then v=v0/d0 is uniquely determined by u. Define H_i=A_i[(i_1+i_2 u)d0+i_3 v0], so H_i=d0 A_i U_i is nonzero for every admissible partner. For each of the seven B-lines {i,l,i+l}, set a=p^(-1)(i), b=p^(-1)(l), c=p^(-1)(i+l). The partner equation implies

H_a H_b + H_a H_c + H_b H_c=0.

Cancel factors shared with any H_i or d0, all of which are nonzero at an admissible specialization. Discard zero polynomials and duplicates. For each of the three representatives the exact result is six polynomials of degree at most 3 in u, with coefficients in GF(2)[x,y]. Form their 6-by-4 coefficient matrix M in powers 1,u,u^2,u^3.

If there are two different normalized partners, their u values must differ (the formula for v is unique). The two vectors (1,u,u^2,u^3) lie in the kernel of M and are linearly independent. Therefore all 3-by-3 minors vanish. Cancel factors of D_A=product_i A_i from the minors, again valid since D_A!=0. There are exactly 80 distinct nonzero resulting polynomials. For each representative, the certificate proves both

x^32+x^4 and y^32+y^4

belong to the ideal generated by those polynomials: each target lies in the GF(2)-span of monomial multiples of total degree at most 40. Taking fourth roots in a field gives x^8=x and y^8=y. Thus an A not contained in GF(8) has at most one normalized partner, over every characteristic-two field, for its fixed p.

Now in the actual field K put q=2^k. If A is not contained in GF(8), neither is U=A^q. The pairs (U,A) and (U,U^q) both satisfy the same relation and the same p, by symmetry and Frobenius. Uniqueness forces U^q=A coordinatewise. Hence x,y are fixed by the q^2 Frobenius, i.e. they lie in GF(2^gcd(2k,n)), of binary dimension at most two. This contradicts independence of 1,x,y.

## 4. The GF(8) exception is impossible

If the normalized A lies in GF(8), independence forces A=GF(8), and 3 divides n. Since gcd(k,n)=1, k modulo 3 is 1 or 2. The exponent -d modulo 7 is respectively 4 or 2; consequently the inverse-power map g:A->B (extended by zero) is an invertible binary-linear Frobenius map, after the scalar normalizations. In even n the function a -> f(g(a),a) is quadratic in three binary coordinates, but must be the nonzero indicator, which has degree three. Equivalently, summing over the cube yields zero versus 1. In odd n this function must vanish identically, making (a,b) -> f(g(a),b) an alternating perfect bilinear form of odd dimension three, impossible (alternating matrices have even rank).

This completes the proof for all n,k. It does not assert that a rank-r>3 pair necessarily restricts to a rank-three paired subspace; that is a separate open structural issue.

## 5. Exact reproduction and scope

Run python3 ../sims/gold_rank3_uniqueness_agent6.py (Python 3, SymPy exact polynomial arithmetic). The certificate enumerates the five orbits, constructs the equations and minors exactly over GF(2), and proves each ideal membership using bitset Gaussian elimination of monomial multiples. Every vector inserted into the row span is an explicit monomial multiple of a generator; XOR row reduction gives an algebraic identity. Thus the proof does not depend on completeness of the chosen degree bound, numerical arithmetic, a black-box Groebner basis, or a finite extension cutoff. The retained output is gold_rank3_uniqueness_agent6.out. Local replay: Python 3.13, SymPy 1.14.0; all five classes PASS.

Prior context: the universal rank bound and k<=3 classification are in gold-universal-rank-bound-agent6.md; the rank-two maximum diversity is in gold-rank2-all-exponents-agent6.md. A bounded external search on 2026-12-05 for Gold APN horizontal shears, permutation linear maps and CCZ constructions found the source Triplicate functions (DOI 10.1007/s12095-022-00587-2), related CCZ constructions (arXiv:2104.08008) and the recent Walsh-zero-space approach (arXiv:2611.10269), but did not establish priority for this exact rank-three exclusion. This is a new repository companion with author-level evidence, not a separately verified resolution of an original conjecture.
