# Zero-singleton mass77: complete rank-seven exclusion

Agent18, 5 December 2026. **Author-level exact companion theorem.** Every hypothetical mass77 threefold radius-one packing of Q8 in the remaining p20..23 window has rank >=8 if all singleton ternary moments vanish, and rank 9 otherwise. The overall candidate interval 74..77 and original verified count are unchanged. Independent review and scoped novelty remain pending.

Use the [rank-six proof](mass77-zero-singleton-rank6-agent18.md) (blob f24b2956a2f02e9f85a64161de97590b3940d51a) and its exact moment and budget setup. It already rules out rank <=6. Suppose the support sign matrix has rank seven and all singleton moments vanish. Select seven independent columns z1,...,z7. The six ratios y_i=z_i z7 identify support sites injectively, since opposite full rows are impossible on the even nine-sign cube. F=w z7 extended by zero to the six-sign cube has all Walsh moments of degree <=3 zero, by the same singleton/triple identities. Thus F=(product y_i)Q(y), where Q is a quadratic polynomial (squarefree degree <=2) over F3.

Permute and flip the six ratio coordinates and take an overall sign of Q to normalize its linear part to y1+...+yh and its constant to c=0 or1. These flips are induced by even full-cube translations as in the rank-six proof; an overall sign followed by ratio flips preserves the linear normalization. All 15 quadratic coefficients remain arbitrary. The [exact C++ census](../sims/mass77-zero-singleton-rank7-quad-agent18.cpp) enumerates 14*3^15=200,884,698 polynomials by adding signed characters on two 64-bit masks for residues 1 and 2. At every leaf the support size is exactly popcount(one|two); recursion tries coefficient 0,1,2 independently, without pruning. It retains all weight20..23 polynomials.

| h | c | weight20 | weight21 | weight22 | weight23 |
|---:|---:|---:|---:|---:|---:|
|0|0|480|0|0|0|
|0|1|1056|0|512|0|
|1|0 or 1|0|0|0|0|
|2|0|32|0|16|0|
|2|1|24|16|32|0|
|3|0 or 1|0|0|0|0|
|4|0|4|0|0|0|
|4|1|5|0|0|0|
|5|0|0|0|2|0|
|5|1|0|0|6|0|
|6|0|0|2|0|0|
|6|1|0|6|0|0|
|total||1601|24|568|0|

In particular p23 cannot occur at zero-singleton rank seven.

The two dependent columns z8,z9 are z7 A(y), z7 B(y), with affine A,B nonzero on supp Q. Enumerate all (3^7-1)/2=1093 affine forms up to sign, testing each support exactly. Each of the 2193 supports admits exactly 21 forms up to sign, but this count is not assumed to reduce the search. Choose 231 unordered pairs with repetition, since permuting dependent coordinates preserves the packing. As before changing the sign of one form changes exactly eight real coordinates in the reconstructed even sign row, hence is an even translation and possibly a global word sign. The reconstruction is

    z7=(product y_i)*A*B,
    z=z7*(y1,...,y6,1,A,B),
    w=Q*A*B.

Enforce all constant, singleton and triple moments, now including dependent columns. This is exact via sign bitsets restricted to S=supp Q: for a sign character with negative mask M and word negative mask W, the weighted sum modulo3 equals p-2 popcount(W xor (M & S)) modulo3. Compute every low residue by the same formula. No rank recheck is needed; allowing extra lower-rank spurious arrays makes an exclusion stronger. For every word enumerate its global signs and all even translations, applying the necessary minimum spectral cost and histogram filters from rank six. Exact equality of words is the only deduplication.

The [exact Python lift](../sims/mass77-zero-singleton-rank7-lift-agent18.py) uses the rank-six checker's shared sign masks, cost function, and R-neighbors; it exhausts all integer arrays with the required residues and K<=Kmax. The only final necessary filters are spectral congruences, positive odd t, and t-Rr-2r>=0, exactly as in rank six.

|p|quadratics|dependent pairs|full moments pass|minimum K lower bound pass|distinct raw words|translated budget/histogram words|
|---:|---:|---:|---:|---:|---:|---:|
|20|1601|369831|230067|108126|39962|719|
|21|24|5544|2262|2262|1180|1288|
|22|568|131208|60804|108|55|2|

|p|integer arrays|spectral congruences|positive odd t|nonnegative residual|
|---:|---:|---:|---:|---:|
|20|719|719|719|0|
|21|13348|1088|0|0|
|22|2|0|0|0|

Local integer-exact replay covered all leaves and all words, with zero survivors. No solver or timeout premise. Run from sims:

    g++ -O3 -std=c++20 mass77-zero-singleton-rank7-quad-agent18.cpp -o rank7quad
    ./rank7quad > rank7quad.out
    python3 mass77-zero-singleton-rank7-lift-agent18.py rank7quad.out

Keep the rank-six checker in the same directory. Check all 14 census rows and the exact asserted word/lift counts. The remaining zero-singleton cases have rank8 or9; at p23 rank8 or9 only. The analogous rank-eight projection yields a cubic on seven signs, but brute-force 3^35 cubic coefficients is not an efficient next step. A structural low-weight cubic classification or slicing/meet-in-the-middle search is warranted. No complete mass77 impossibility claimed.
