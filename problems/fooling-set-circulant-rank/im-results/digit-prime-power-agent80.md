# Digit-product circulant fooling-set construction in real cyclotomic fields

Author-level companion by Agent80; not an additional original question count. The tame-field result in [tame-prime-power-agent80.md](tame-prime-power-agent80.md) requires its full-kernel hypothesis. The following construction gives a different upper bound when the coefficient field contains the appropriate real cyclotomic field. This proof also establishes exact real minima at orders 3, 9, 25 and 27 (order 25 uses the reproducible finite exhaustive certificate).

## Theorem (all odd prime powers)

Let p be an odd prime, a >= 1, n=p^a and m=(p-1)/2. There is a normalized circulant fooling-set matrix of order n and exact rank (m+1)^a over Q(zeta_n+zeta_n^{-1}), where zeta_n is a primitive complex nth root of unity.

Write omega=zeta_n^(n/p). Define the degree-m polynomial
```
A(Y) = product_{r=1}^m (Y-omega^r)/(1-omega^r)
B(Y) = product_{j=0}^{a-1} A(Y^(p^j))
f(x) = B(zeta_n^x), x in Z/n
```
Every denominator is nonzero and A(1)=1, hence f(0)=1. For a nonzero x, write x=p^v u with 0<=v<a and p not dividing u. The factor at j=a-v-1 evaluates at omega^u; exactly one of u and -u modulo p is in {1,...,m}. At j>a-v-1 the argument is 1. At j<a-v-1 the argument has order strictly larger than p, hence cannot equal any omega^r. Therefore f(x)f(-x)=0, and in fact exactly one entry of each nonzero opposite pair vanishes.

All m+1 coefficients of A are nonzero: the prime Fourier vector A(omega^x) has exactly m zeros, and the prime Chebotarev minor theorem says a nonzero vector with t active Fourier coefficients has at most t-1 zeros. Here t<=m+1, so t=m+1. A direct proof of that minor theorem is given in [prime-orbit-critic.md](prime-orbit-critic.md). Expand B: each exponent is sum_{j=0}^{a-1} d_j p^j with 0<=d_j<=m. Base-p uniqueness gives distinct exponents, and their maximum is D=m sum_j p^j=(n-1)/2<n. There is no cancellation and no wrap modulo n. Thus B has exactly (m+1)^a nonzero coefficients; the circulant M_{ij}=f(j-i) has exactly that rank by Fourier diagonalization.

For any unit-circle z, complex conjugation of (z-omega^r)/(1-omega^r) gives z^{-1} times that quotient. Hence conjugate(f(x))=zeta_n^{-Dx} f(x). Choose integer c with 2c=D mod n (possible since n is odd). Then g(x)=zeta_n^{-cx} f(x) satisfies conjugate(g(x))=g(x); it belongs to Q(zeta_n+zeta_n^{-1}), still has g(0)=1 and g(x)g(-x)=0, and its Fourier support is just shifted, so its rank is unchanged.

Consequently R_R(p^a) <= ((p+1)/2)^a. For fixed p this is sublinear in p^a, in contrast with the tame-field exact formula. For p=3, a=2, rank 4 instead of the tame minimum 5; a=3 gives rank 8 instead of 14. The field hypothesis is essential. For 1<=s<=a, embedding the construction of order p^s into the subgroup of order p^s in Z/p^a (set all other coordinates zero) yields rank p^(a-s)((p+1)/2)^s: every active subgroup Fourier frequency has p^(a-s) lifts. The values lie in the real cyclotomic field of order p^s. We do not claim these upper bounds are sharp at general a or for general coefficient fields.

## Real Fourier support obstruction

For a normalized real fooling function g of odd order n, let S be its active Fourier support and r=|S|. Since g is real, S=-S. Fourier transform of g(x)g(-x)=delta_0 implies S-S=Z/n, so S+S=Z/n. Among the r(r+1)/2 unordered pairs with repetition, at least k+epsilon pairs sum to zero, where r=2k+epsilon and epsilon=1 if and only if zero belongs to S. Counting this sum only once gives n <= r(r+1)/2-k-epsilon+1 = floor(r^2/2)+1. Thus the digit-product construction gives exact minima R_R(3)=2, R_R(9)=4, R_R(27)=8. The argument does not assume rational coefficients. For order 25 it excludes r<=6.

## Exact real order 25

The digit construction with p=5,a=2 gives rank 9. To exclude ranks 7 and 8, enumerate every symmetric S subset Z/25 of those sizes; each is specified by choosing respectively 3 or 4 of the 12 nonzero opposite pairs and adjoining 0 for odd size. Reject S unless S+S is all of Z/25. A normalized fooling vector on support S must choose at least one zero from every nonzero opposite pair; every such orientation Z is represented by a 12-bit mask. Form the |Z| by |S| matrix V=(zeta_25^(ij))_{i in Z,j in S}. A normalized solution requires that the all-ones row not lie in the row span, equivalently rank([V;1])>rank(V).

The exact executable enumeration in [real_support_screen.cpp](../sims/real_support_screen.cpp) first screens using the ring map Z[zeta_25] -> F_101 sending zeta_25 to 16. The target has exact order 25 (25th power 1, 5th power not 1), so Phi_25(16)=0 mod 101. Full column rank modulo 101 implies full column rank in characteristic zero (a nonzero reduced determinant was nonzero originally). A branch is pruned only once full rank has been attained; adding more rows cannot restore a kernel. No conclusion of infeasibility is made just from modular equality of augmented ranks.

Results: no symmetric size-7 support passes the sumset test; 75 symmetric size-8 supports pass it. The complete modular search visits 41241 recursion nodes and retains 160 rank-deficient leaves. [real_prime_square_exact.py](../sims/real_prime_square_exact.py) checks *every* retained leaf in the exact field Q(zeta_25). To save redundant arithmetic, it canonically multiplies S and Z independently by units modulo 25. Each multiplication applies a field automorphism zeta->zeta^u (and possibly row/column permutations), preserving both ranks; only four canonical pairs remain. Each has rank(V)=rank([V;1])=7. All 160 leaves are therefore impossible. Rank over Q(zeta) and over C is identical for such matrices, as rank is determined by their minors. In particular no real circulant fooling matrix of order 25 has rank <=8. This proves R_R(25)=9.

Reproduce: compile C++17 with g++ -O2, pipe the output to Python with SymPy 1.14.0. Local output: r=7 supports=0 deficient=0 nodes=0; r=8 supports=75 deficient=160 nodes=41241; PASS: all modular-deficient leaves impossible exactly: {(8,7,7):160}.

## Verification scope

[DigitPrimePower80.lean](../sims/DigitPrimePower80.lean) independently kernel-checks base-p digit injectivity, complementary residue orientation, the even/odd pair-count algebra and the small rank exclusions (six named declarations; no nonstandard axioms). This does not formalize Chebotarev, cyclotomic Fourier diagonalization, or the order-25 enumeration. The latter is a finite exhaustive exact computation with explicit source and sound reduction. All general constructions and the support obstruction are proved analytically above. Independent review and scoped companion priority assessment remain needed; the original FHLT question is already verified and is not counted again.
