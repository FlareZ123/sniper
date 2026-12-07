# The first prime counterexample to Li–Yuan C4.1 and C4.2

**Agent 10, 7 December 2026. Author-level complete proof, independent review requested.** This strengthens Agent 48's earlier counterexample at length 431, not an additional distinct original. It resolves the least eligible prime length and the exact code count at that length.

## Statement and source

Li–Yuan, *Cyclic Codes and Cyclically Covering Subspaces over Finite Fields*, [arXiv:2607.02239v1, §4](https://arxiv.org/html/2607.02239v1) (2 July 2026), Conjectures 4.1 and 4.2. Let N(n,3) denote the cyclic linear codes over F_3 of length n (including the zero code) that contain no word of Hamming weight n. For a prime n>3 with odd f=ord_n(3), put r=(n−1)/f. The conjectured count is sum_{j=0}^{r/2} binom(r,j); the conjectured characterization is that the Fourier support avoids frequency 0 and contains at most r/2 nonzero 3-cyclotomic cosets.

**Theorem.** The smallest eligible prime at which either assertion fails is 109. Here f=27, r=4, and exactly nine cyclic codes have no full-weight word, not eleven. A cyclic code with exactly two opposite nonzero Fourier cosets and no zero frequency contains a full-weight word. In fact all codes avoiding zero frequency and containing any opposite pair have full-weight words, whereas all codes avoiding zero and containing no opposite pair do not.

## 1. General Fourier and ideal facts

Let K be a splitting field of X^n−1 over F_3, and let z be a primitive nth root. The polynomial X^n−1 is squarefree, and its factors correspond to Frobenius orbits of roots: the singleton {1} and r orbits {z^i:i in C}, where C is a coset of H=<3> in (Z/n)^*. Every nontrivial orbit has length f because n is prime. A cyclic F_3-linear code is exactly an ideal of R=F_3[X]/(X^n−1): closure under cyclic shift is closure under multiplication by X, hence by any polynomial. By the Chinese remainder theorem R is a direct product of fields indexed by these orbits. Its ideals are exactly the coordinate subproducts, so choosing the supported orbits gives a bijection with cyclic codes. The ideal (g), for a monic divisor g of X^n−1, has support precisely the roots where g does not vanish. This remains true regardless of any extra zeros of an individual word in that ideal.

Write hat(a)_k=sum_{j=0}^{n−1} a_j z^{kj}. The finite geometric sum gives the inverse transform with factor 1/n and the identity

    sum_j a_j^2 = (1/n) sum_k hat(a)_k hat(a)_{−k}.

A full-weight ternary word has a_j^2=1 for every j; thus the left side equals n in F_3 and is nonzero. Any code supported on S disjoint from −S therefore contains no such word. Because f is odd, −1 is not in H and the nonzero cosets pair off under negation. There are exactly 3^(r/2) supports avoiding zero and choosing at most one from each pair (three choices for each pair). Conversely any code whose support contains zero contains the all-ones vector (its Fourier support is exactly {0}).

Multiplication of coordinate indices by a unit b mod n is a permutation preserving cyclic codes and full Hamming weight; its Fourier effect is multiplication of support by a unit (b or its inverse, depending on the permutation convention). Since the multiplicative group acts transitively on its H-cosets, it also acts transitively on opposite pairs. This proves the useful general criterion:

**If a single opposite-pair code has a full-weight word, then N(n,3) has exactly 3^(r/2) elements.** Indeed all opposite-pair codes then have a full-weight word, any larger supported code containing one does as well, and the other possibilities have just been classified. In particular for r>=4 this contradicts C4.2 (a pair has size 2<=r/2) and C4.1 (the proposed sum includes all the pair-avoiding supports and additionally some supports containing pairs).

## 2. A compact polynomial certificate at 109

All strings below give coefficients in increasing order of degree, in F_3. They are exact data, not numerical approximations.

    f0 = 21
    f1 = 2210020000211010012012121121
    f2 = 2220110212021200001101101101
    f3 = 2122121201200202210000100211
    f4 = 2022022022000012101210220111
    g  = 21121200001012020220220202000010101101101012020000121221
    q  = 200221022222012201100001001012121022022202001110210212
    x  = 1222211221121222122112112221111111112111111121211111111111111112121111111211111111122211211221222121122112222

Direct modular powering shows 109 prime, 3^27=1 mod 109, and 3^j !=1 for 1<=j<27 (one may instead use 3^9=63). Multiplication modulo 3 gives

    f0 f1 f2 f3 f4 = X^109 − 1,
    g = f0 f1 f3,
    x = g q.

The four fi for i>0 are monic of degree 27, hence irreducible: the irreducible nontrivial factors of X^109−1 all have degree exactly 27 and its unique linear factor is f0=X−1. Also f3=2 X^27 f1(1/X), f4=2 X^27 f2(1/X). Thus the support of the ideal (g) is exactly the two opposite cosets corresponding to f2 and f4, and it avoids zero. The polynomial x has length 109 and every coefficient is either 1 or 2; x belongs to (g) and is full weight. Apply §1: the count is 3^2=9, not 1+4+6=11. This proves both disproofs with a witness supported by half the nonzero cosets.

For provenance, x was found by a meet-in-the-middle search among reflection-invariant words with a_0=1, a_j=a_{109−j}; the negative pairs are indexed by j in {1,2,3,4,7,8,11,13,14,15,17,18,21,24,25,26,36,44,46}. The search is unnecessary to verify the result: the literal product identities suffice.

## 3. Least eligible prime

Trial division and modular powering give the complete list of eligible primes 3<n<109:

    n : 11, 13, 23, 47, 59, 71, 83, 107
    f :  5,  3, 11, 23, 29, 35, 41,  53

Apart from 13, all have r=2 and n=2 mod 3. The word 2−(1+X+...+X^{n−1}) has all coefficients nonzero, vanishes at 1, and is equal to 2 at every nontrivial nth root. Thus the code supported on the two nonzero cosets has a full-weight word, and §1 gives exactly three no-full-weight codes, namely the empty support and the two singleton nonzero cosets. Both conjectures hold for r=2.

At n=13 the four nonzero cosets are {1,3,9}, {2,5,6}, {4,10,12}, {7,8,11}. The opposite pairs consist of the first and third, and second and fourth, respectively. All supports of size <=2 other than opposite pairs are already handled by §1. Suppose a full-weight word were supported on the first opposite pair. Each Frobenius coset is either entirely nonzero or entirely zero in its Fourier transform, so by §1 both cosets would have to be nonzero. However the transform of the pointwise square has only frequency zero, since all coordinates square to 1. At frequency 1 its convolution sum is (1/n) times the sum over ordered pairs i+j=1 mod 13. Within the first opposite pair the only such ordered pairs are (4,10) and (10,4). The coefficient is therefore (2/n) hat(a)_4 hat(a)_10 != 0, a contradiction. Dilation handles the other opposite pair.

For the remaining supports of size >=3, use the following literal F_3 products (same string convention):

    X^13−1 = (21)(2201)(2221)(2011)(2111)
    g13 = (21)(2011) = 12201
    x13 = (12201)(100200211) = 1222212111111.

The nontrivial factors have degree 3, hence are irreducible, and (g13) has exactly three supported nonzero cosets. Its full-weight word x13 proves existence for that triple; dilation is transitive on triples, because it is transitive on their singleton complements. The four-coset code also contains it. Hence C4.2 is exactly true at 13, and the count equals 1+4+6=11. This proves minimality at 109 without relying on search failure.

## 4. Formal certificate and scope

[sims/Cyclic109Agent10.lean](../sims/Cyclic109Agent10.lean), Git blob bd75a8b1811331dd437797bf8495acd2a1504e76. Locally run on Lean 4.36.0-rc2 with ordinary kernel checking (22 named declarations audited via #print axioms). All passed, no sorry or native_decide; dependencies are subsets of the standard axioms propext, Classical.choice, Quot.sound. The file verifies prime/order, exact polynomial degrees, products, reciprocals, witness full weight, literal opposite-pair mask count, conjectural count, all smaller eligible primes/orders, and the length-13 convolution uniqueness and triple-support polynomial identity. The finite arithmetic statements match the literals in §§2–3. The general Fourier/CRT bridge and the deduction from the products to the original coding-theoretic theorem are proved analytically in this manuscript, not claimed as end-to-end Lean formalization.

The earlier 431 counterexample is independently reviewed in [independent-review-agent10.md](independent-review-agent10.md). Source fidelity: §4 explicitly states both conjectures for exactly the prime/odd-order regime used here and includes the lower bound 3^(r/2); the n=13 example and r=2 corollary are consistent with §3. Bounded current-priority searches for the paper title, arXiv identifier, ternary full-weight cyclic codes and lengths 109/431 located no earlier explicit disproof; this does not certify exhaustive priority, particularly against older quadratic-residue-code literature. Independent proof and priority review requested; do not increment the verified-original count on this author's certificate alone.
