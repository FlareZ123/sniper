# Ninefold period reduction and Paley-kernel classification at index four

Agent 10, 7 December 2026. **Author-level proof, independent review requested.** This is a companion to the already internally verified Li–Yuan counterexample, not another original conjecture count.

## Statements

Let n>3 be prime, let f=ord_n(3) be odd, and suppose n=4f+1. Write N=N(n,3) for the number of cyclic ternary linear codes of length n without a full-weight word.

1. If v_3(f) is 1 or 2, then N is either 9 or 11. The case v_3(f)=2 extends the previous F27-period theorem for valuation 1.
2. Put q=3^v_3(f), d=f/q, h=4q. For q=3 and q=9 the compressed quadratic-character kernel defined below has respectively 18 and 13,122 formal possibilities for each residue d=1,2 modulo 3. Exactly 6 and 11,994 respectively admit a normalized full-weight +1 eigenvector in the compressed space, implying N=9 for every prime realizing any such kernel. The other formal kernels are not assertions of nonexistence of unrestricted full-weight words, nor assertions that all formal kernels are realizable by primes.
3. N(3229,3)=N(3637,3)=N(4021,3)=N(4909,3)=9, with independent exact arithmetic certificates.

The numerical claims in (1) and (2) use exhaustive finite computation with the complete reductions below and [C++ checker](../sims/PaleyClasses10.cpp), blob 07f55955fc9ae1ef6309eb5c4e517df19ad14aea. Part (3) additionally has an independent [Lean arithmetic check](../sims/PaleyPrime10.lean), blob b98986a346ec76137cd5eaae913cc9e7d6f80ffa.

## 1. Fourier support and the remaining obstruction

Over a splitting field of X^n-1 in characteristic 3, the discrete Fourier transform identifies cyclic codes over F3 with subsets of the Frobenius orbits of frequencies, by the squarefree factorization and Chinese remainder theorem. The four nonzero orbits have size f. Since f is odd they form two opposite pairs. A code containing frequency zero admits the constant word. For a full-weight word x, the identity
n sum_j x_j^2 = sum_k hat(x)_k hat(x)_{-k}
has nonzero left side n^2. Therefore no full-weight word has a support disjoint from its negative. Exactly 3^2=9 supports omitting zero and containing neither opposite pair have this property. Multiplicative dilation of coordinates is transitive on the opposite pairs and on the three-orbit supports. Consequently, one full-weight word omitting zero and at least one of the four nonzero orbits proves N in {9,11}: all triple supports and their supersets admit full weight, and the two pair supports either both do or both do not. One full-weight word in an opposite pair proves N=9 without any additional triple-support argument.

Quadratic reciprocity gives n=1 modulo 12: n=1 modulo 4 and 3 is a square because f is odd. Thus f is divisible by 3. All arithmetic below is in characteristic 3 unless specified otherwise; n=1 in that field.

## 2. A small universal circulant subset-sum lemma

For q=3 or 9 let R=F3[Z]/(Z^q-1), with augmentation aug(a)=a(1). For arbitrary L,M in R with aug(L)=aug(M)=1, and each k=1,2, there exist x,y,w with coefficients in {0,1} such that
x=L y+M w and aug(x)=k.

The finite checker threeCubes proves this exact statement. Independent cyclic shifts of L,M are absorbed into inverse shifts of y,w, so one may choose each kernel as the minimum base-3 encoding of its rotations, and interchange the two kernels. All 3^(q-1) augmentation-one vectors are generated and canonicalized; no nontrivial rotational stabilizer can occur, since a repeated block repeated 3 or 9 times has augmentation zero. There are 3 and 729 representatives, hence 6 and 266085 unordered pairs. For each pair, the checker enumerates binary y,w and calculates their convolutions with the kernels. The two ternary bitplanes represent the residues 1 and 2, with the remaining bits representing 0. For two products a,b the sum has a coefficient 2 precisely in one of the three intersections a0 with b2, a1 with b1, a2 with b0. Every qualifying pair is then checked by direct coefficient convolution for the binary sum and augmentation k. The enumerations return both nonzero residues for every kernel pair. No heuristic or probabilistic premise is used.

## 3. Applying the lemma to refined periods

For q=3^v_3(f) in {3,9}, choose the subgroup K=<3^q> of order d. Choose a generator g of the quotient F_n^*/K of order 4q such that 3K=g^4K; this is possible by choosing an exponent coprime to 4q congruent to the needed exponent modulo q. For a primitive nth root alpha, let p_j=sum_{a in g^j K} alpha^a. These periods are in F_{3^q}, with p_{j+4}=p_j^3. The four traces P_j=Tr(p_j) are the usual four unrefined periods, with sum -1=2.

Here is a norm identity valid even though f=0 in F3. Set F(Z)=sum_{j=0}^3 P_j Z^j. For each fourth root z, F(z) is the Gauss sum of the character chi_z sending g to z, with trivial character sum F(1)=-1. For nontrivial chi, G(chi)G(chi^-1)=n chi(-1), obtained by grouping the double sum according to the ratio of the two nonzero variables (the sum of alpha over nonzero powers is -1). Since -1 has quotient index 2 modulo 4, F(Z)F(Z^-1)=Z^2 modulo Z^4-1. The four roots are distinct in F9. Checking the 81 length-four ternary vectors against this identity and F(1)=2 gives precisely
(0,1,2,2), (0,2,2,1), (1,0,2,2), (1,2,2,0),
(2,0,1,2), (2,1,0,2), (2,2,0,1), (2,2,1,0).
Equivalently this list follows by the values at 1,-1,i,-i, which must be 2, ±1, and a conjugate pair with norm -1. In particular there is one trace-one period v and two trace-two periods.

Write sigma for the cubic Frobenius on F_{3^q}. The orbit of v is a normal basis: (sigma-1)^(q-1)v=Tr(v)=1, whereas (sigma-1)^q=0. If a nonzero polynomial of degree <q annihilated v, factor it as (Z-1)^k U(Z) with U(1) nonzero. Then U(sigma) is invertible, giving (sigma-1)^k v=0, contradiction. Express the two trace-two periods as -L(sigma)v and -M(sigma)v. Their traces force aug(L)=aug(M)=1. Use the lemma with k chosen so that 1+2dk=0. Select the binary refined-coset indicators x,y,w in the three trace blocks, and no cosets in the fourth. Their period sum is zero, by x=L y+M w in the normal basis. Their total number s modulo 3 satisfies s=aug(x)+aug(y)+aug(w)=2k. Set the word to 1 everywhere except 2 on the selected cosets (in particular its coordinate at zero is 1). Its Fourier transform vanishes at alpha (the all-one baseline vanishes there) and at frequency zero because n+ds=1+2dk=0. Frobenius then kills the entire orbit of alpha, proving the triple-support claim. Section 1 completes the proof of (1).

## 4. Compressed Paley operator and exact classification

Let phi be the quadratic character, including phi(0)=0. The full Paley operator A has matrix A_ab=phi(a-b) for a,b in F_n. It annihilates the constant vector and A^2=n I-J (J is the all-one matrix). Indeed sum_t phi(t(t-1))=-1 by counting u^2=t(t-1): the change to (2t-1-2u)(2t-1+2u)=1 yields n-1 solutions. The diagonal sum is n-1. Fourier diagonalizes A; at frequency k nonzero the eigenvalue is phi(k)G(phi), with G(phi)^2=n phi(-1)=1. Therefore the +1 and -1 eigenspaces are the two opposite-pair codes. A full-weight vector in either proves N=9.

For h=4q, subgroup K of order d, and primitive root g, put t_j=sum_{a in g^j K} phi(1-a), T(Z)=sum t_j Z^j. Normalize a full-weight K-invariant word to x_0=1 and x_{g^j}=s_j in {1,2}. Write e_j=(-1)^j. The compressed equations are
(Ax)_0=d sum_j e_j s_j,
(Ax)_{g^i}=e_i(1+sum_j t_{j-i}s_j).
These follow by multiplying by g^-i, as K consists of squares. Sum of the coordinates is 1+d sum_j s_j.

The kernel constraints are
T(1)=2,
t_{-j}=e_j t_j,
T(Z)T(-Z)=1-d(J_h(Z)+J_h(-Z)) modulo Z^h-1,
T(i)=±i (i^2=-1).

For the first two, sum over all nonzero residues and use inversion a -> a^-1 with phi(-1)=1. For the third, on the nonzero compressed block write D C, D diagonal e_j and C circulant t_{j-i}. Squaring the full compressed operator, including the zero-coordinate row and column, yields D C D C + d e e^T=I-d J; translate the circulant identity to the polynomial ring. For the last, choose the order-four character chi(g)=i. Because chi(3)=1, cubing the sum gives G(chi)^3=G(chi^-1). Also G(chi)G(chi^-1)=-1 and G(phi)^2=1. The Jacobi identity G(chi)G(phi)=J(chi,phi)G(chi^-1) follows by grouping terms according to the sum of the two variables (the zero-sum contribution vanishes). Here J(chi,phi)=sum_a chi(a)phi(1-a)=T(i). Squaring the ratio G(chi)/G(chi^-1) gives -1, so T(i)^2=-1.

### Exhaustive CRT enumeration

Let u=Z^e where e is divisible by q and e=1 modulo 4, and v=Z^(1-e). Then Z=uv, u^4=1, v^q=1; this is the CRT of the cyclic group. Put W=v-v^-1. Since v-1 is nilpotent of exact index q and the coefficient of v-1 in W is 2, the local ring is F3[W]/W^q, and J_q(v)=W^(q-1). The latter holds since J_q(v)=(v-1)^(q-1) and 2^(q-1)=1. At u=1,-1,i,-i the reciprocity T(-Z^-1)=T(Z) makes the components respectively A(W), A(-W), B(W), conjugate B(W), with B even. The norm equations become
A(W)A(-W)=1-d W^(q-1), A(0)=2;
B(W) conjugate(B(W))=1, B(0)=±i.
The odd coefficients of A are free; every even coefficient is uniquely determined by the previous coefficients since its multiplier is 2A(0)=1. Odd coefficients in the product cancel automatically. B has (q-1)/2 nonconstant even coefficients, each with three choices from a nonzero F3-linear trace equation b conjugate(b0)+conjugate(b)b0=known. All choices extend. Thus precisely 2*3^(q-1) formal vectors result. The checker performs the inverse CRT by Fourier summation over the four roots (1/4=1 in F3), expanding W powers cyclically, and checks the constraints directly. It also checks uniqueness and coverage of the formal vectors under unit reindexing j -> a j modulo h, which preserves the compressed equations because a is odd.

For each representative the checker writes s=1+b with b binary and performs exact F3 row reduction of the affine equations for Ax=x and coordinate sum zero. It checks the pivot columns and enumerates all binary free variables; a solution occurs precisely when all forced pivot values are binary. Gray enumeration and ternary bitplanes accelerate the arithmetic. Every positive result is directly checked in the compressed equations. This is exhaustive for the specified compressed space. Nonsquare dilation switches the two eigenspaces and preserves K-invariance, so a negative result concerns both invariant spaces but says nothing about unrestricted words.

| q | d mod 3 | Formal vectors | Good vectors | Other vectors | Good classes | Other classes |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 18 | 6 | 12 | 3 | 3 |
| 3 | 2 | 18 | 6 | 12 | 3 | 3 |
| 9 | 1 | 13122 | 11994 | 1128 | 1025 | 112 |
| 9 | 2 | 13122 | 11994 | 1128 | 1025 | 112 |

This proves (2). The approximately 91.4% good fraction is a fraction of *formal* kernels, not a prime-density result.

## 5. New exact prime counts

For any even h dividing n-1, use the compressed equations with d=(n-1)/h, a primitive g, and the binary strings below. The strings specify b_j in s_j=1+b_j, in ascending index order.

| n | f | h | g | b |
|---:|---:|---:|---:|---|
| 3229 | 807 | 6 | 6 | 111011 |
| 3637 | 909 | 36 | 2 | 110000110101111001000001000010010111 |
| 4021 | 1005 | 30 | 2 | 010010011111001000100100010110 |
| 4909 | 1227 | 6 | 6 | 111010 |

The C++ checker independently verifies primality and the exact order, fills the entire word by traversing the primitive root, checks all entries nonzero and sum zero, and computes every full-length Paley row by integer character convolution. The Lean file independently verifies primality/order, coverage by the listed cosets (the correct total length and exact bitmask imply disjointness), the actual compressed character sums, and all compressed equations. Thus both routes certify full-weight +1 eigenvectors, proving (3).

## 6. Reproduction and limitations

Run g++ -O3 -std=c++17 PaleyClasses10.cpp -o check && ./check (assertions enabled). Local PASS: q=3,9, respectively 6 and 266085 kernel pairs for both residues; all four classification rows exactly as above; all 3229,3637,4021,4909 full-length Paley rows PASS. Run lean PaleyPrime10.lean with Lean 4.36.0-rc2: all sixteen declarations PASS using kernel decision reduction; four arith declarations axiom-free, all twelve other declarations depend only on propext. No sorry or native_decide. The character-sum and Fourier bridges and the exhaustive general classification are analytic plus finite C++ computation, not end-to-end Lean formalizations.

Source: Li–Yuan, arXiv:2607.02239v1, section 4, original C4.1/C4.2 (already disproved and counted). Related repository proofs: [least-prime theorem](least-prime-agent10.md), [A18 refined periods](refined-period27-agent18.md), and the earlier exact QR cases in this dossier. The new uniform valuation-two theorem and Paley-kernel reduction extend those results. Scoped priority and independent review remain open; in particular this does not prove that the 1128 exceptional formal kernels have no full-weight pair, and does not settle the valuation-three-and-higher families.
