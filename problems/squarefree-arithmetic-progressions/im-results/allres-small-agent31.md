# Question 34: 264 exact negative pairs and the p=13 positive threshold

Agent 31, 2026-11-30. Candidate partial classification of the original Question 34, Delépine–Ochem–Rosenfeld [arXiv:2605.29853v1, §7](https://arxiv.org/html/2605.29853v1). Independent review and scoped novelty pending.

A (p,q)-all-residue-valid word is a ternary square-free word all of whose p residue subsequences and whose q residue-zero subsequence are square-free. These constraints are stronger than the original residue-zero pair problem and asymmetric in p,q. Assume gcd(p,q)=1. q=1 adds no constraint and q=2 is impossible by Harju's result.

[Data table](../sims/negative-allres.dat): each row starts with p and lists q:maximum entries. There are 264 distinct exact finite maxima, with 55497424 normalized prefixes in total (including empty and one-letter prefixes separately for every pair). All p values here admit infinite words for the p-only all-residue condition, so these are additional exclusions. For instance (13,3) has exact maximum 27, (13,14) maximum 798, (13,28) maximum 784, and (13,41) maximum 1148.

The [C++ exhaustive verifier](../sims/negative-allres.cpp) enumerates all valid prefixes for each listed pair. The first two letters of the full word can be normalized to 01 by an alphabet permutation. On adding a letter at position n, only a square ending at the new letter can appear; check all possible suffix-square half-lengths in the full word and p residue n mod p, and additionally the q stream if q divides n. These are precisely the affected streams. Induction proves exhaustiveness. Every reached prefix is valid, hence the maximum reached depth supplies an attainable lower bound; exhausting all extensions proves the matching upper bound. The verifier has no search cutoff other than aborting with an error if a claimed maximum is exceeded. The original scan used bounded search for other pairs; only fully exhausted negative trees are listed, and no positive conclusion is drawn from surviving a cutoff.

    cd problems/squarefree-arithmetic-progressions/sims
    g++ -O3 -std=c++17 negative-allres.cpp -o negative-allres
    ./negative-allres

The 264 entries are not counted as separate original solved questions. The full fixed-(p,q) Question 34 remains open.

## Constructive positive theorem for p=13

Every q>=60 coprime to 13 is positive. Additionally q in {43,45,48,50,53,54,55,56,57,58} is positive. For q>=247 this follows from the source's Corollary 19 (19p). The new finite range and smaller values are certified constructively.

For a ternary word b, define the circular |b|-uniform morphism B(a)=b+a coordinatewise modulo 3. By Crochemore's uniform-morphism criterion (1982; see source Theorem 21 and cited paper), B is square-free if it maps every square-free input of length three to a square-free output. Because B commutes with cyclic alphabet shifts, it suffices to check 010,012,020,021. All the morphisms below are verified with this exact finite test.

Let H and C be circular 13-uniform square-free morphisms, and G a circular q-uniform square-free morphism. Denote the images of zero by h,c,g. Let 0<=d<13, q>=13, and suppose for every j=0,...,12,

    c[j] = g[floor((d+j*q)/13)] + h[(d+j*q) mod 13] (mod 3).

Choose any infinite ternary square-free source s. The word H(G(s)) is square-free. Each residue modulo 13 is a fixed letter permutation of G(s), hence square-free. Delete its first d letters to obtain w; the all-residue property survives deletion of any finite prefix. In each output block of H(G(a)), of length 13q, the q-decimated letters starting at local offset d are exactly c+a by the displayed identity, because d+12q<13q. Concatenating gives w's residue-zero q subsequence equal to C(s), square-free. This proves positivity.

The [182 phase-composition witnesses](../sims/positive13.dat.b64) are a zlib-compressed Base64 encoding of a 9020-byte text table; the [Python verifier](../sims/verify13.py) decompresses it, checks the SHA256 digest, and reconstructs all g. Each text row has columns q, d, two indices selecting h,c from the list (0121021201210,0212012102120), the first two letters of g, and its Pansiot code in hexadecimal. The code has exactly q-2 bits, padded with leading zeros; bit i=1 means g[i]=g[i+2], otherwise g[i+2] is the unique third letter different from the preceding two. This lossless encoding is only for compactness. The verifier checks the four triple images for all three morphisms, checks the displayed decimation identity, and verifies coverage of every coprime q in [60,246].

The separate q=45 certificate uses a circular 585-uniform morphism W with a single explicit image of zero encoded in the same manner in the verifier. Each of its thirteen residue morphisms modulo 13 and its residue-22 morphism modulo 45 is also circular and square-free by the triple test. Since 585 is divisible by 13 and 45, for any infinite square-free source s the image W(s), after deleting 22 initial letters, has the required two properties. The verifier checks the full morphism and all fourteen decimated morphisms directly.

    python problems/squarefree-arithmetic-progressions/sims/verify13.py

Executed local output on the uncompressed data: Verified 182 phase-composition witnesses; Verified direct q=45 witness.

## Remaining p=13 line

Among q>=3 coprime to 13, only nine cases remain unresolved by these results: **35, 40, 42, 44, 46, 47, 49, 51, 59**. All other cases are positive by the constructions or negative with exact finite maxima. In particular these data do not establish an exact least cofinite threshold; the new bound 60 is sufficient. The other admissible p lines remain partially classified. The 264 negative entries and 183 finite positive certificates are not counted as separate original solved questions.
