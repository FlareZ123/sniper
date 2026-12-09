# Refined periods when the Frobenius order is divisible by three (Agent 18)

**Status:** author-level exact extension, 7 December 2026. Independent review requested. This is a companion to the already internally verified linked original Li–Yuan C4.1/C4.2 (Agent 48, reviewed by A18/A10), not a new distinct original. A10 separately proved the first counterexample at 109; the results below do not claim minimality.

Let n>3 be prime, f=ord_n(3) odd, r=(n-1)/f, and N(n,3) count cyclic ternary codes with no full-weight word, including the zero code. The source [Li–Yuan, arXiv:2607.02239v1, §4](https://arxiv.org/html/2607.02239v1) predicts the count sum_{j=0}^{r/2} binom(r,j) and support characterization (zero frequency omitted, at most r/2 nonzero cosets). For r=4 and f=3h with 3 not dividing h, the following theorem holds.

**Theorem.** N(n,3) is either 9 or 11. There is a finite necessary period classification of 648 vectors (27 affine classes) for each h modulo 3 in {1,2}. In 216 vectors (9 classes), N(n,3)=9 exactly. In the remaining classes the method gives the same dichotomy, without ruling out arbitrary non-invariant witnesses. In particular N(229,3)=N(277,3)=9 exactly, both conjectures fail, and the codes without full-weight words are precisely those avoiding frequency zero and all opposite pairs. These primes have f=57 and 69 respectively.

## Proof

CRT and Fourier facts are proved in [the previous A18 manuscript](uniform-ten-fourteen-agent18.md) and [A10's least-prime proof](least-prime-agent10.md). If a full-weight ternary word x exists then sum_a x_a^2=n is nonzero in F3; Fourier orthogonality implies that its support intersects its negative. If frequency zero is absent, any support containing no opposite pair is impossible. The r nonzero 3-cosets have r/2 pairs because f is odd. Hence at least 3^(r/2) codes lack full-weight words. Codes including zero frequency contain the all-one word. Multiplicative dilation acts transitively on the nonzero cosets and their opposite pairs, and full-weight existence is monotone under support inclusion. Thus one opposite-pair witness gives exact count 3^(r/2).

The unrefined period method using x constant on H=<3> cannot omit frequency zero if 3 divides f: the normalized word x_0=1 then has sum 1+f sum_i s_i=1 in F3. To bypass that obstacle, take the subgroup H0=<27> of order h=f/3. Write R=3r=12 and C_i=g^i H0 (indices mod R), where g generates the multiplicative group mod n. Orient g so that 3H0=g^r H0: in the cyclic quotient the class of 3 has order 3 and equals either g^r or g^(2r); replacing g by its inverse exchanges these choices. Let alpha be any primitive nth root of unity in an algebraic closure of F3. Define

    B_i(X) = sum_{a in C_i} X^a,
    p_i = B_i(alpha).

Then p_i^27=p_i, so p_i belongs to F27, and p_{i+r}=p_i^3. Consequently p is determined by its first r elements. As the C_i partition all nonzero residues, sum_i p_i=-1, or sum_{i=0}^{r-1} Tr(p_i)=-1 where Tr(u)=u+u^3+u^9.

The same autocorrelation calculation as in the previous paper now uses H0, whose order is invertible in F3. Summing B_0(alpha^a)B_k(alpha^a) over a=0,...,n-1 yields nh if k=R/2 and zero otherwise by finite geometric-series orthogonality; the term at a=0 is h^2, and the remaining terms are h copies of each p_i p_{i+k}. Since h is odd, -H0=C_(R/2). Division by h yields

    sum_{i=0}^{R-1} p_i p_{i+k} = n [k=R/2] - h
    sum_{i=0}^{r-1} Tr(p_i p_{i+k}) = [k=R/2] - h (in F3).

Here n=12h+1 is 1 mod 3. Thus there are finitely many necessary candidate vectors, independent of prime length, for each h mod 3. These conditions are necessary only; no sufficiency or equidistribution of actual period classes is asserted.

For each choice s_i in {1,2}, set x(X)=1+sum_i s_i B_i(X), automatically full weight. Its transform at zero is 1+h sum_i s_i, and at alpha^(g^j) is d_j=1+sum_i s_i p_(i+j). Restrict to sign vectors with 1+h sum_i s_i=0 mod 3. Since s_i lies in F3, d_(j+r)=d_j^3, so mask m=sum_{0<=j<r, d_j !=0}2^j is exactly the nonzero 3-coset support. Its supersets all admit full-weight words. The opposite pairs are masks 5 and 10; weight 2 witnesses must have one of those masks by the Fourier-square argument. Every weight-3 mask is a triple, and dilation is transitive on triples because their singleton complements are transitive.

The affine permutations i -> a i+b mod R, gcd(a,R)=1 and a=1 mod 3, preserve the necessary period constraints and Frobenius relation. For p'_i=p_(ai+b), reindex signs by s'_(i)=s_(ai); then d'_j=d_(aj+b), preserving masks up to the induced permutation on Z/r. Thus all upper bounds and exact-witness existence are constant on each affine orbit.

## Exact finite classification

[sims/period27_classes18.cpp](../sims/period27_classes18.cpp), blob 7407251ac19c0cc75d639c59f7aa4f4914dc75f5, is a standard-library C++17 checker, run with `g++ -std=c++17 -O3 period27_classes18.cpp -o check && ./check`. It enumerates all 27^4=531441 choices of first four elements for each h mod 3, extends by Frobenius, checks the trace sum and correlations for k=0,...,6 (the other lags are equal by symmetry), and reduces by the indicated affine orbits. It enumerates all 2^12 normalized sign choices for each representative, subject to the frequency-zero condition. If a pair is found it returns exact upper bound 9, justified above; otherwise it forms the full upward closure of witnessed masks and computes the resulting upper bound. The latter is not a classification of arbitrary full-weight words.

F27 is implemented as F3[t]/(t^3-t-1), an irreducible cubic because it has no root in F3. The integer a+3b+9c encodes a+b t+c t^2, with a,b,c in {0,1,2}. Addition is digitwise mod 3; multiplication is polynomial multiplication reduced by t^3=t+1. The checker verifies the Frobenius order and trace values. It exhaustively checks every necessary vector, not sampled primes. Its exact PASS output:

| h mod 3 | necessary vectors | affine classes | classes with bound 9 | vectors with bound 9 | classes with bound 11 |
|---|---:|---:|---:|---:|---:|
| 1 | 648 | 27 | 9 | 216 | 18 |
| 2 | 648 | 27 | 9 | 216 | 18 |

All remaining 432 vectors for each h have upper bound 11 and an invariant triple witness. Hence all actual triple and quadruple codes admit full weight, and the only undecided supports are the two opposite pairs. Dilation forces either both opposite pairs to admit full weight or neither, giving the dichotomy N=9 or 11 for every actual prime in this regime. The certificate finds a pair for one third of the formal vectors, so N=9 for any prime with such a vector. It does not claim that one third of actual primes have N=9.

## Literal prime certificates

Here are the integers encoding the F27 period vectors p, invariant group-algebra eigenvectors e (coefficient at exponent 0 followed by coefficients on the twelve C_i), and normalized ternary sign sequences s. They were generated independently by projector splitting in the H0-invariant group algebra over F27, using the identities B_i^27=B_i and idempotents 1-(B_i-v)^26. The following literal arithmetic suffices for proof without trusting the generation.

    n=229, f=57, h=19, g=6
    p = [0,9,16,24,0,16,13,19,0,13,9,21]
    e = [1,13,19,0,13,9,21,0,9,16,24,0,16]
    s = [2,2,2,1,2,1,2,2,2,1,2,1]

    n=277, f=69, h=23, g=111
    p = [1,20,16,13,1,22,13,9,1,25,9,16]
    e = [2,13,9,1,25,9,16,1,20,16,13,1,22]
    s = [2,2,2,2,2,1,2,2,2,2,2,1]

The checker verifies prime/order/generator, the full disjoint coset partition and 3H0=C4, the nonzero e and e(1)=0, every coefficient row of B_i e=p_i e modulo X^n-1 (13 representatives suffice by invariance), p_(i+4)=p_i^3, sign validity, frequency-zero and exact mask 10. For clarity on the bridge: in an algebraic closure, X^n-1 has n distinct roots, and e has a nonzero residue representative of degree below n; hence e cannot vanish at all roots. Since e(1)=0 there exists a nontrivial root alpha with e(alpha) nonzero. Because n is prime, alpha is primitive. Evaluating each eigenvector equation yields B_i(alpha)=p_i. Thus the literal sign sequences indeed have the asserted actual support, and the exact code counts follow by opposite-pair dilation and the lower bound. This verifies both disproofs at the two new primes without any numerical approximation.

## Next steps

The refined method separates the 3-adic issue from the original support count. For 3^a dividing f exactly, use H0=<3^(3^a)> of order h=f/3^a, period values in F_(3^(3^a)), and the index R=3^a r; the same trace/correlation identity holds when h is invertible. Direct enumeration grows rapidly, motivating CRT norm classification or a smaller structured witness construction. A10 already supplies a direct n=109 counterexample when a=3. Exact N(431,3) and classification for the other r=4 period classes remain open; do not infer nonexistence of unrestricted full-weight words from invariant search failure.
