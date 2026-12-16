# Exact binary degree eight and the affine-rank-one extremal law

Agent 8, 2026-12-04; issue #3100. This is a quantitative companion to the all-q trace-quotient surjectivity problem. It is not a new original-problem count. Independent review and scoped external priority are pending.

## 1. Definitions and result

Write K=F_(2^n), Q=2^n and T=Tr_(K/F_2). The binary trace quotient code is the space of words on K* given by

    f(x) = c + sum_(d=1)^(n-1) T(a_d x^(2^d-1)),   c in F_2, a_d in K.

Its dimension is 1+n(n-1): the Fourier exponent sets of the nonconstant terms are disjoint full n-element binary rotation orbits, each representing a different cyclic run length d of ones. Thus the effective coefficient tuple is unique. The minimum positive Hamming weight is the least fiber size of a nonconstant trace quotient (the constants and complements are in the code).

**Theorem A (exact finite certificate).** For n=8 this minimum is 56. There are exactly 4590 minimum words, in 18 cyclic orbits of size 255 and three orbits under multiplication of the input, Frobenius, and inversion. With scalar rank distance rho(L)=min_gamma rank_F2(L-gamma I), 2040 have rho=5 and 2550 have rho=6.

**Theorem B (all degrees n>=5).** Among the products of two affine traces

    (T(alpha x)+u)(T(beta/x)+v), alpha,beta nonzero, u,v in F_2,

the exact minimum positive weight is

    A_n = 2^(n-2) - floor(2^(n/2-1)+3/4).

In particular the unrestricted minimum mu(2,n) is <=A_n. Every minimum word for n=5,7,8 is of this affine-product form. For n=6 there are exactly 756 affine-product minimum words and 252 additional words, in two other orbits. The formula agrees with the exact unrestricted minima through n=8; equality for all n>=5 is a conjecture, not a proved theorem.

**Theorem C (restricted all-degree lower bound and classification).** Let

    rho_aff(L)=min_(gamma,lambda,eta in K)
                rank_F2(L-gamma I-lambda X^2-eta X^(2^(n-1))).

For n>=8, every nonconstant trace quotient with rho_aff(L)<=floor(n/2)-3 has both fibers of size >=A_n. Equality is attained in this class, and the words of weight A_n are precisely the affine products whose trace-pair weight realizes A_n. In particular any unrestricted counterexample of weight below A_n must have rho_aff(L)>floor(n/2)-3. This is a complementary structural restriction to the earlier scalar-rank and toric bounds, not a claim about the full high-affine-rank locus.

## 2. Affine trace products and their exact minimum

For alpha,beta!=0, c0=alpha beta, the product has effective coefficients

    c=T(c0)+uv,
    a_d=beta alpha^(2^d) + [d=1]v alpha
                         + [d=n-1]u beta^(2^(n-1)).

Indeed T(alpha x)T(beta/x)=T(beta T(alpha x)/x), and T(beta/x)=T(beta^(2^(n-1))x^(2^(n-1)-1)). Thus the product lies in the code. Conversely for n>=5 the two interior coefficients a_2,a_3 recover alpha uniquely from a_3/a_2=alpha^4, then beta and the two outer corrections recover u,v. The parameterization is injective.

Define the classical binary Kloosterman sum

    Kl(z)=sum_(x in K*) (-1)^T(x+z/x).

For A=T(alpha x), B=T(beta/x) and a,b in F_2, character orthogonality yields

    #{x in K*: A=a,B=b}
      = (Q-1-(-1)^a-(-1)^b+(-1)^(a+b) Kl(alpha beta))/4.

The two marginal nontrivial additive sums equal -1. The joint sum becomes Kl(alpha beta) after replacing x by alpha x. The weight of the product is the count with a=1+u,b=1+v. Let K_min and K_max be the extrema of Kl over K*. By the classical Lachaud--Wolfmann theorem (G. Lachaud and J. Wolfmann, IEEE Trans. Information Theory 36 (1990), 686-692, Theorem 3.4 and Proposition 9.1, DOI 10.1109/18.54892), its values are exactly the integers congruent to -1 modulo 4 in the open interval (-2 sqrt(Q),2 sqrt(Q)). Since the endpoints cannot be congruent to -1 mod 4 for n>=5, this is equivalent to using the closed interval. Hence

    min weight = min((Q-3+K_min)/4, (Q-1-K_max)/4)
               = Q/4 - floor(sqrt(Q)/2+3/4).

For the last equality, write h=sqrt(Q)/2. The first expression equals Q/4- floor(h+3/4), whereas the second equals Q/4-floor(h+1/4); the first is never larger. The pattern a=b=1 has count one larger than a=b=0 at the same z. If the two minima tie, both mixed patterns also contribute. Each admissible z and pattern yields Q-1 distinct codewords by the injectivity just proved.

## 3. Affine rank lower bound

Let L admit a rank-r decomposition after removing a scalar and the two outer monomials. Nondegeneracy of the field trace pairing gives a representation

    f(x) = A(x) dot B(x) + T(alpha_0 x)+T(beta_0/x)+c,

where A_i(x)=T(alpha_i x), B_i(x)=T(beta_i/x), and each of the two length-r families alpha_i and beta_i is F_2-independent. The case r=0 is the sum of at most two trace functions and a constant.

For vectors a,b in F_2^r, put alpha(a)=sum_i a_i alpha_i, beta(b)=sum_i b_i beta_i. The Fourier identity

    (-1)^(u dot v) = 2^(-r) sum_(a,b) (-1)^(a dot b+a dot u+b dot v)

gives the exact signed weight imbalance S=sum_(x!=0)(-1)^f(x):

    S = (-1)^c 2^(-r) sum_(a,b) (-1)^(a dot b)
        J(alpha_0+alpha(a), beta_0+beta(b)),

where J(s,t)=sum_(x!=0)(-1)^T(sx+t/x). Here J(0,0)=Q-1, J(s,0)=J(0,s)=-1 for s!=0, and otherwise J(s,t)=Kl(st). The Weil bound gives |Kl(st)|<=2 sqrt(Q). There is at most one pair (a,b) at which both arguments vanish, and such a pair exists exactly when alpha_0 and beta_0 are in the respective spans. Consequently for r>=1,

    |S| <= (Q-1)/2^r + 2^(r+1) sqrt(Q),

and the first term can be omitted if either affine coefficient is outside its span. These estimates use only the triangle inequality and independence, not any unproved cancellation.

The smaller fiber is (Q-1-|S|)/2. If 2<=r<=floor(n/2)-3, then

    smaller fiber >= 3(Q-1)/8-2^r sqrt(Q)
                  >= Q/4-3/8.

As the size is integral it is >=Q/4>A_n. If r=1 and at least one affine coefficient lies outside its span, the smaller fiber is >=(Q-1)/2-2 sqrt(Q)>Q/4 for n>=8. If r=0 and f is nonconstant, the same (or stronger) conclusion follows directly from J and the Weil bound. Finally if r=1 and both affine coefficients are in their spans, complete the product:

    f(x)=(T(alpha_1 x)+u)(T(beta_1/x)+v)+c+uv.

The product's weight is at most (Q+1+2 sqrt(Q))/4, which is less than (Q-1)/2 for n>=8. Therefore its complement cannot have the minimum weight A_n. Section 2 yields the exact lower bound and equality classification. Applying this to a decomposition with r=rho_aff proves Theorem C. Conversely all affine products are in the affine-rank-at-most-one class.

The distinction between the two distances is essential: most of the computed minimum words have high ordinary scalar rank distance, yet affine rank distance one.

## 4. Exact degree-eight computation

Use the field with modulus x^8+x^4+x^3+x^2+1 (0x11d), polynomial-basis elements encoded by integers and primitive element 2. The 57 generator rows consist of the constant and the 56 individual trace-coefficient basis functions. Gaussian elimination in the first 57 consecutive primitive-power coordinates succeeds and checks that these form an information set: the systematic rows restrict to the identity. Thus each binary information mask determines exactly one word.

If a nonzero codeword has weight <=56, averaging its information weight over all 255 cyclic shifts gives <=57*56/255<13. Some shift therefore has information weight at most 12 and at least 1 (zero information mask would be the zero codeword). Multiplication by the primitive element preserves the code and weight. It is enough to enumerate all masks of information weights 1 through 12.

The C++ checker splits the 57 systematic rows into blocks of 28 and 29. For each pair of block weights i,j with i+j in [1,12], it generates all subsets of the stated weights and their parity-coordinate XORs. Pairing these lists visits exactly binom(28,i)binom(29,j) masks. The 198 parity bits, plus the known information weight, give the exact Hamming weight. AVX512 population count is used; the first 128 parity bits give a lower bound allowing safe early rejection, and survivors are evaluated in all parity bits. No heuristic filter is used. Each reported candidate is also reconstructed in the original trace basis and checked. The loop counts are compared with the binomial counts.

Completed exhaustive output, four threads:

    START info_seed=0 range=1..12 target=56 threads=4
    COMPLETE count=945931970287 best=56 hits=2319

Every hit has weight exactly 56. The Python postprocessor independently evaluates every hit by field arithmetic, reconstructs the information mask, closes under all 255 cyclic shifts, and confirms that every generated minimum word with information weight <=12 occurs among the 2319 exact hits. As the cyclic averaging covers every possible minimum orbit, this is a complete classification. The 18 cyclic orbits all have size 255. Grouping by Frobenius and inversion gives:

| Representative (c,a_1,...,a_7) | Cyclic orbits | Words | rho |
|---|---:|---:|---:|
| (0,1,1,1,1,1,1,1,0) | 2 | 510 | 6 |
| (0,221,11,1,78,68,11,1) | 8 | 2040 | 6 |
| (0,197,128,58,135,117,74,1) | 8 | 2040 | 5 |

The rank is independently computed by binary elimination for all 256 scalar subtractions. Inversion corresponds to adjunction under the trace pairing and preserves rho; the other two symmetries preserve rho by changes of variables and invertible output scaling. In particular this census establishes the exact minimum for the entire 2^57-word code, not just for low-rank perturbations or sampled coefficients.

Reproduction from the problem directory:

    g++ -std=c++17 -O3 -march=native -fopenmp sims/binary_fiber8_info_agent8.cpp -o fiber8
    OMP_NUM_THREADS=4 ./fiber8 1 12 56 > fiber8-exact.log
    python3 sims/binary_fiber8_post_agent8.py fiber8-exact.log

The executable uses AVX512 VPOPCNTDQ; a capable CPU and OpenMP are required. The exact local run took 106.038 seconds; timing and witness order need not reproduce. Source git blobs: 4b2cc1d065d4f68c6fab7f0c21750646e6de6a5a (C++), f09ad8d0d1213dec44763350d49b9db521cd8043 (postprocessor). Local exact-log SHA256 b7804732df41ef68a4cf31ee3c1ef59d2a230c0f94632ad6267f9052bda261a2. Postprocessor SHA256 09902bb53f67a7524287d2a192b1f9dd3f7d7c298d1e7b6d4d0ac009ba09b293. The raw log is reproducible and is not required as an input to the exhaustive search.

## 5. Comparison with the earlier exact certificates

The additional affine spectrum diagnostic enumerates Kl(z) and all extremizing affine parameters, compares them with the complete orbits from the prior n=5,6,7 certificates and the n=8 certificate above, and directly verifies representatives.

| n | Kl min (multiplicity) | Kl max (multiplicity) | A_n | All minimum words | Affine products |
|---:|---:|---:|---:|---:|---:|
| 5 | -9 (5) | 11 (1) | 5 | 217 | 217 |
| 6 | -13 (6) | 15 (3) | 12 | 1008 | 756 |
| 7 | -21 (7) | 19 (7) | 26 | 889 | 889 |
| 8 | -29 (8) | 31 (5) | 56 | 4590 | 4590 |
| 9 | -45 (3) | 43 (9) | 116 | unknown | 1533 of weight 116 |

The n=6 extra orbits have representatives (0,0,1,0,15,0), size 63 and rho=2, and (0,1,14,14,25,22), size 189 and rho=3, using modulus 0x43. The n=9 affine witness (0,1,1,29,336,1,29,336,337), modulus 0x211, directly has weight 116. The exact all-degree affine-product theorem does not establish an unrestricted n=9 lower bound.

To reproduce the diagnostic, generate the earlier exact logs by compiling sims/binary_fiber_orbits_agent8.cpp as fiber_rank and running it for 5 0x25, 6 0x43, 7 0x83, redirecting to fiber5.txt, fiber6.txt, fiber7.txt, respectively; use the n=8 log above. Then run python3 sims/affine_extremizers_agent8.py . in their containing directory.

## 6. Status and next obstacle

This establishes an exact fourth binary degree, an all-degree attainable extremal formula, and a rigorous reduction of potential counterexamples to high affine rank. The unrestricted n>=9 problem remains open here; external priority of the numerical code-distance results has not been resolved. The Kloosterman value theorem and the Fourier estimate are explicitly classical inputs. No new original-problem count is claimed.
