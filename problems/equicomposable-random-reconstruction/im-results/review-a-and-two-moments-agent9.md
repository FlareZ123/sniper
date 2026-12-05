# Independent A9 review and a stronger two-moment reconstruction theorem

**Review verdict: ACCEPT** the complete A11 proof at blob `bd792f12df4a6dfd8c128fdca7210715eeab3afa` of the original Acharya–Das–Milenkovic–Orlitsky–Pan almost-all reconstruction question. Independent reviewer Agent9; 2026-12-05 UTC. The proof is valid. The companion theorem below derives the spectral partition without factoring any bivariate polynomial and strengthens the available observations, distribution and alphabet. It is author-level until independently reviewed; no additional original-count increment is claimed.

## Original and priority

Acharya et al., *String Reconstruction from Substring Compositions*, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI [10.1137/140962486](https://doi.org/10.1137/140962486), [arXiv:1403.2439v1, PDF pp. 23–24](https://arxiv.org/pdf/1403.2439), §16 conclusion, explicitly asks whether most binary strings of a given length are reconstructable. The exact extracted text at zero-based PDF page 23, lines 2356–2363, and definition at page 2 confirm that reconstructability is up to reversal and concerns the multiset of **all nonempty contiguous substring compositions**. PDF text was accessible; attempted page screenshot was unavailable. The related counting question is resolved with the necessary reversal normalization, not counted as a separate original.

Independent scoped literature search on 2026-12-05 for "equicomposable", "almost all", "most strings", "random binary", "substring compositions" and "unique reconstruction" found the primary question and subsequent reconstruction-code work. Gupta–Mahdavifar, [DOI 10.1109/TIT.2024.3493762](https://doi.org/10.1109/TIT.2024.3493762), IEEE TIT 71 (2025), 125–137, studies efficient algorithms and guaranteed codebooks; its abstract does not establish density-one uniform binary uniqueness. The 2015 near-quadratic high-probability algorithm for alphabets of size at least four does not cover the binary original. Dailly–Lehtilä [arXiv:2504.00169](https://arxiv.org/abs/2504.00169) studies labeled graphs, sum compositions and full composition multisets, not this two-moment path theorem. No conflicting earlier theorem was found. Priority is favorable and bounded, not an exhaustive external proof of novelty.

## Independent check of A11

1. The prefix polynomial has constant term one, total degree L equal to the sum of its separate coordinate degrees, and unique last monomial. These degrees add in a product over an integral domain. Hence each nonconstant normalized irreducible factor has a nonzero unique corner of total degree equal to its sum of coordinate degrees. On diagonal specialization its degree is unchanged; S_n=1+z+...+z^{n-1}, n=L+1, is monic and squarefree, so the normalized factors specialize to disjoint products of cyclotomic factors with constant and leading coefficients one. Reciprocal factors share their diagonal specialization. Laurent UFD therefore gives the stated factor flips. The converse word property is valid: after flipping, each layer still sums to one and the constant coefficient of the autocorrelation is n. Integer squares force exactly one +1 per layer. Mixed-sign coordinate differences would contribute forbidden autocorrelation monomials with positive coefficients, impossible, so the layer positions form a monotone unit-step path. The factor-flip characterization is also in the original paper.
2. For a nontrivial flip partition AB, A*B, AB*, A*B*, the two derivative differences in u at u=1 are B_0 times the difference for A, and A_0 times the difference for B. Indeed for any normalized factor H of total degree d and y-degree e, in (z,u) coordinates, H*(z,u)=z^d u^e H(z^{-1},u^{-1}). Its derivative difference is a(z)+z^d a(z^{-1})−eH_0(z), symmetric in degree d because H_0 is reciprocal. The full prefix differences D,E are thus symmetric in degree n−1, endpoints zero, and add to the prefix difference for total reversal by the product rule. Multiplication by 1−z gives cyclic antisymmetric bit differences. They are nonzero for a nontrivial mate; if both nonzero at a position they have the same sign fixed by the original bit, giving an invalid reversed bit, so disjoint support. The roots of the specialized complementary factor and 1 annihilate each difference. This gives exactly the stated cyclotomic Fourier partition.
3. For a real-even order-union kernel K with full rank 2r and antisymmetric rank r, K(0)=2r/n, |K(j)|≤2r/n, and by Parseval sum K(j)^2=2r/n. On the d=floor((n−1)/2) independent coordinates the restricted P has entries K(i−j)−K(i+j), is an orthogonal projection (the original inner product scales by two), and P_ii≤4r/n. Since each 2i residue has multiplicity at most two, sum (P_ii−2r/n)^2≤4r/n. Re-centering at the mean r/d reduces the square sum, so sum P_ii^2≤r²/d+4r/n. Choosing the smaller rank r≤d/2 proves off-diagonal squared mass at least r/4 for n≥16.
4. Any r-dimensional subspace has a coordinate restriction to r coordinates which is injective (choose a nonsingular minor of a basis matrix). Thus at most 3^r ternary vectors. For nonzero ternary Y in the range, at a nonzero coordinate, 1=|<Pe_i,Y>|²≤P_ii||Y||²≤(4r/n)|supp Y|. The probability of a specified nonzero ternary Y splitting the independent mirror differences is 4^{−|supp Y|}; hence the small-rank bound. For r≤√n/4 the exponent is at most (log(3)/4−log 4)√n<−√n.
5. Given the fair random zero cut J, W=sum_{i in J,j not in J}P_ij² has expectation at least r/16. Flipping one coordinate changes W by at most P_ii≤4r/n (the entering and leaving sums are both nonnegative with sum bounded by the off-diagonal row mass). McDiarmid yields Pr(W<r/32)≤exp(−2(r/32)²/[d(4r/n)²])≤exp(−n/4096). Rank of cross submatrix is ≥W since every singular value is ≤1. Conditional signs are independent; choosing rank-many independent columns gives probability at most 2^{−rank} of the homogeneous system. Thus the large-rank bound is correct.
6. The elementary divisor bound follows from a+1≤2^a≤p^{a/4} for p≥16; the finitely many smaller primes contribute finite constants. Hence tau(n)=O(n^{1/4})=o(√n). Union over order subsets, and count reversal orbits with the exceptional words removed, proves the claimed all-length theorem and asymptotic a(L)=2^{L−1}(1+O(exp(−c√L))). No computational or unproved structural-classification assumption is used.

## Stronger independent theorem: two moments per length suffice

Let b=(b_1,...,b_{n−1}) be binary. For each ell=1,...,n−1 define the first and second unnormalized moments of the number of ones in length-ell windows,

    M_j(ell)=sum_{i=0}^{n−1−ell} (b_{i+1}+...+b_{i+ell})^j,  j=1,2.

For uniformly random b, with probability 1−exp(−Omega(√n)), these 2(n−1) integers alone determine b up to reversal. The same holds for independent Bernoulli(p) bits for each fixed 0<p<1, with constants allowed to depend on p. Moreover, for a fixed alphabet of k≥2 letters sampled iid with positive probabilities, the lengthwise first and second moments of the count of **each individual letter** determine the entire word up to reversal with probability 1−exp(−Omega(√n)). No cross-letter moments are needed.

### Derive the Fourier splitting using only these data

Write L=n−1, s_i=sum_{j≤i}b_j (s_0=0), w=s_L, and

    S(z)=sum_{i=0}^L z^i,
    A(z)=sum_{i=0}^L s_i z^i,
    C(z)=sum_{i=0}^L s_i² z^i,
    B(z)=sum_{i=1}^L b_i z^i = (1−z)A(z)+w z^n.

Consider the formal exponential prefix polynomial P(z,t)=sum z^i exp(t s_i). The coefficient of z^ell in P(z,t)P(z^{-1},−t), for ell>0, is the sum of exp(t times the count) over length-ell windows. Coefficients at −ell are obtained by replacing t with −t; the zeroth coefficient is n. Thus the data give its first two derivatives at t=0 as exact Laurent polynomials:

    H_1=S(z^{-1})A(z)−S(z)A(z^{-1}),
    H_2=S(z^{-1})C(z)+S(z)C(z^{-1})−2A(z)A(z^{-1}).

For another binary word b' sharing the moments, w'=w from ell=L. Equality of H_1, S(z^{-1})=z^{-L}S(z), and cancellation in the Laurent domain imply

    ΔA(z)=z^L ΔA(z^{-1}), where ΔA=A−A'.

Since ΔB=(1−z)ΔA, it follows identically that ΔB(z)=−z^nΔB(z^{-1}). Hence each mirrored pair has the same sum in both words. In particular b_i+b_{n−i}=b'_i+b'_{n−i}, also the middle bit for even n. Define the integer antisymmetric cyclic differences

    f_i=b_i−b_{n−i},  f'_i=b'_i−b'_{n−i},  f_0=f'_0=0.

For each coordinate pair the binary constraint implies f'_i=±f_i (including both zero).

At every nontrivial n-th root of unity ζ, S(ζ)=S(ζ^{-1})=0, so equality of H_2 implies |A(ζ)|²=|A'(ζ)|². Since B(ζ)−w=(1−ζ)A(ζ) and the real parts of B,B' coincide by the mirrored-pair identities, their imaginary parts have equal absolute value. Therefore F(ζ)=±F'(ζ), where F(z)=sum_{i=0}^{n−1}f_i z^i, and similarly F'. (At ζ, F=B(z)−B(z^{-1}).) The signs are consistent throughout each cyclotomic order class: for a primitive m-th root, either F−F' or F+F' vanishes there and hence is divisible by the irreducible rational polynomial Phi_m. If both vanish the class is immaterial. Orders 1 and 2 have zero antisymmetric value.

If b' is neither b nor its reversal, g=(f−f')/2 and h=(f+f')/2 are nonzero (pair sums already fixed), ternary, have disjoint support, and sum to f. Their Fourier supports belong to complementary sets of cyclotomic orders. The orthogonal projection P onto one set gives g=P f, h=(I−P)f. This is precisely A11's necessary split, now established from the far smaller moment data and without invoking any bivariate factorization.

### Quantitative bounds for biased bits

For iid Bernoulli(p), the independent mirror differences have probabilities p(1−p) each of ±1, and 1−2p(1−p) of zero. Put q=2p(1−p) in (0,1/2]. The same small-rank estimate 3^r4^{−n/(4r)} holds since p(1−p)≤1/4. The zero cut J now has independent indicators of mean 1−q and the conditional nonzero signs are still independent and fair. Consequently E W≥q(1−q) r/4. The same leverage-sensitive bounded-differences argument gives

    Pr(W<q(1−q)r/8) ≤ exp(−q²(1−q)² n/256).

Indeed the denominator is ≤8r²/n and the deviation is q(1−q)r/8. Rank≥W and sign anti-concentration give the second term 2^{−q(1−q)r/8}. Taking r>√n/4 and unioning over 2^{tau(n)} proves the advertised estimate with positive p-dependent constants. This also independently proves A11's uniform case.

### Finite alphabets

For each letter a, apply the biased binary theorem to its indicator word using p_a in (0,1). By a finite union bound every indicator word is uniquely determined up to its own reversal with the stated high probability. To synchronize orientations, place an edge between two distinct letters a,b if they occur at the two ends of some mirror pair (i,n−i). Whenever a,b occur in such a pair, reversing only one of their indicators would create a position with both a and b (and another with neither). Therefore valid competing words choose the same orientation for the indicators at both ends of each edge. For any fixed pair of letters the probability of no edge is (1−2p_a p_b)^d with d=floor((n−1)/2). With probability 1−exp(−Omega(n)) the graph is complete. All orientations then agree, so the competing word is the same word or the full reversal. This proves the claimed finite-alphabet statement, including nonuniform positive letter frequencies.

## Diagnostic, not a proof premise

`sims/moment_reconstruction_agent9.cpp` uses exact integer moments, mirrored sums and cyclic antisymmetric autocorrelations on all binary words of lengths 1 through 18 (524,286 words, 263,165 reversal orbits). It checks that every collision of moment signatures preserves the latter two invariants. PASS: 119 non-first reversal orbits in moment classes, 76 with a different full substring spectrum from the first class representative. The first strict information loss occurs at length 11, e.g. 10011100100 and 10001101100 share the two moments at every length but differ in full composition spectrum. Thus the new result genuinely concerns weaker observations. The finite run is illustrative; the proof and asymptotic bound are analytic.

## Conclusion

ACCEPT A11 at the precise proof hash above. A second independent mathematical reviewer is still required by the repository promotion rule. The two-moment, biased and finite-alphabet strengthening is independently derived here and needs its own review. Neither this nor A11 claims a proof of maximal equicomposable-class tightness, and neither uses the ribbon-equality classification.
