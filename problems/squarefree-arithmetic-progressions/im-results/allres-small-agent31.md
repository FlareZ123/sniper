# Question 34: 268 exact negative pairs and complete p=13 classification

Agent 31, 2026-11-30. Candidate partial classification of the original Question 34, Delépine–Ochem–Rosenfeld [arXiv:2605.29853v1, §7](https://arxiv.org/html/2605.29853v1). Independent review and scoped novelty pending.

A (p,q)-all-residue-valid word is a ternary square-free word all of whose p residue subsequences and whose q residue-zero subsequence are square-free. These constraints are stronger than the original residue-zero pair problem and asymmetric in p,q. Assume gcd(p,q)=1. q=1 adds no constraint and q=2 is impossible by Harju's result.

[Data table](../sims/negative-allres.dat): each row starts with p and lists q:maximum entries. There are 264 distinct exact finite maxima, with 55497424 normalized prefixes in total (including empty and one-letter prefixes separately for every pair). All p values here admit infinite words for the p-only all-residue condition, so these are additional exclusions. For instance (13,3) has exact maximum 27, (13,14) maximum 798, (13,28) maximum 784, and (13,41) maximum 1148.

The [C++ exhaustive verifier](../sims/negative-allres.cpp) enumerates all valid prefixes for each listed pair. The first two letters of the full word can be normalized to 01 by an alphabet permutation. On adding a letter at position n, only a square ending at the new letter can appear; check all possible suffix-square half-lengths in the full word and p residue n mod p, and additionally the q stream if q divides n. These are precisely the affected streams. Induction proves exhaustiveness. Every reached prefix is valid, hence the maximum reached depth supplies an attainable lower bound; exhausting all extensions proves the matching upper bound. The verifier has no search cutoff other than aborting with an error if a claimed maximum is exceeded. The original scan used bounded search for other pairs; only fully exhausted negative trees are listed, and no positive conclusion is drawn from surviving a cutoff.

    cd problems/squarefree-arithmetic-progressions/sims
    g++ -O3 -std=c++17 negative-allres.cpp -o negative-allres
    ./negative-allres

The 264 entries are not counted as separate original solved questions. The full fixed-(p,q) Question 34 remains open.

## Constructive positive theorem for p=13

Every q>=48 coprime to 13 is positive. Additionally q in {35,43,45,46} is positive (the new q=35 return-path transducer is given below). The earlier threshold 60 is improved by the new q=49,51,59 certificates below. For q>=247 this follows from the source's Corollary 19 (19p). The new finite range and smaller values are certified constructively.

For a ternary word b, define the circular |b|-uniform morphism B(a)=b+a coordinatewise modulo 3. By Crochemore's uniform-morphism criterion (1982; see source Theorem 21 and cited paper), B is square-free if it maps every square-free input of length three to a square-free output. Because B commutes with cyclic alphabet shifts, it suffices to check 010,012,020,021. All the morphisms below are verified with this exact finite test.

Let H and C be circular 13-uniform square-free morphisms, and G a circular q-uniform square-free morphism. Denote the images of zero by h,c,g. Let 0<=d<13, q>=13, and suppose for every j=0,...,12,

    c[j] = g[floor((d+j*q)/13)] + h[(d+j*q) mod 13] (mod 3).

Choose any infinite ternary square-free source s. The word H(G(s)) is square-free. Each residue modulo 13 is a fixed letter permutation of G(s), hence square-free. Delete its first d letters to obtain w; the all-residue property survives deletion of any finite prefix. In each output block of H(G(a)), of length 13q, the q-decimated letters starting at local offset d are exactly c+a by the displayed identity, because d+12q<13q. Concatenating gives w's residue-zero q subsequence equal to C(s), square-free. This proves positivity.

The [182 phase-composition witnesses](../sims/positive13.dat.b64) are a zlib-compressed Base64 encoding of a 9020-byte text table; the [Python verifier](../sims/verify13.py) decompresses it, checks the SHA256 digest, and reconstructs all g. Each text row has columns q, d, two indices selecting h,c from the list (0121021201210,0212012102120), the first two letters of g, and its Pansiot code in hexadecimal. The code has exactly q-2 bits, padded with leading zeros; bit i=1 means g[i]=g[i+2], otherwise g[i+2] is the unique third letter different from the preceding two. This lossless encoding is only for compactness. The verifier checks the four triple images for all three morphisms, checks the displayed decimation identity, and verifies coverage of every coprime q in [60,246].

The separate q=45 certificate uses a circular 585-uniform morphism W with a single explicit image of zero encoded in the same manner in the verifier. Each of its thirteen residue morphisms modulo 13 and its residue-22 morphism modulo 45 is also circular and square-free by the triple test. Since 585 is divisible by 13 and 45, for any infinite square-free source s the image W(s), after deleting 22 initial letters, has the required two properties. The verifier checks the full morphism and all fourteen decimated morphisms directly.

    python problems/squarefree-arithmetic-progressions/sims/verify13.py

Executed local output on the uncompressed data: Verified 182 phase-composition witnesses; Verified direct q=45 witness.

## Two-letter transducers and a direct q=59 witness

A cyclic two-letter transducer of block length L has two templates A,B for adjacent source letters (x,y): emit A+x if y-x=1 modulo 3, and B+x if y-x=2. Here the source s is any infinite ternary square-free word. The following finite conditions suffice for its output to be square-free:

* A and B have an equal letter in at least one column j. The j-th residue subsequence of the output is therefore s plus a fixed shift.
* For every square-free source triple, the two emitted blocks have no occurrence of any of the six possible block images starting at a nonzero offset less than L.
* For every square-free source factor of length six, its five emitted blocks concatenate to a square-free word.

Indeed a square with half-length at most 2L-2 fits within five consecutive blocks and is excluded by the last condition. If its half-length is at least 2L-1, its first half contains an entire aligned block. Its equal copy in the second half must align by the second condition. Thus the half-length is divisible by L. The square then contains an entire square in the j-th residue subsequence, a contradiction.

Take G to be such a transducer of block length q and C one of block length 13, with templates g0,g1 and c0,c1 respectively. Keep H the ordinary circular 13-uniform square-free morphism. The same phase-composition identity as above, checked separately on both templates, gives the q-residue-zero subsequence of H(G(s))[d:] equal to C(s). All thirteen residues are square-free since they are shifts of the square-free G(s). Explicit verified templates give q=46,49,51, including q=46 where both G and C genuinely depend on two source letters.

The same direct-morphism method used at q=45 now gives a 767-uniform W at q=59, offset 20. The full W and all fourteen requisite decimations satisfy the exact length-three criterion.

[Standalone verifier with all four new certificates](../sims/verify13extra.py) checks these conditions on all 12 source triples and all 42 square-free source factors of length six, and reproduces all decimation identities. Executed locally, all assertions pass.

## Four further exact finite obstructions by aligned-block compatibility

For q=40,42,44,47, a direct prefix traversal was replaced by a complete aligned-block graph, with block length L=13q. Generate every valid length-L block normalized to begin 01 and then all six alphabet permutations. Since L is divisible by 13 and q, the fourteen decimated streams of a concatenation of aligned blocks are concatenations of the corresponding streams of its blocks. A directed edge a->b exists exactly when the two blocks concatenate to a valid word, tested on all fifteen streams (the full word, thirteen p-residues and the q-residue). Every valid sequence of full blocks is a path. Conversely, enumerate all normalized-start paths while retaining a next block only if its concatenation with the **entire** prefix is valid in all fifteen streams. This last test is necessary: pair compatibility alone is only a relaxation. The search tree thus contains exactly the valid words of lengths that are multiples of L, normalized on their first two letters. The next-depth test exhausts all children even at the asserted maximum.

The exact crossing-square test used to accelerate this enumeration is elementary. Suppose a and b are separately square-free, the split of their concatenation is at n=|a|, and a square of half-length d starts at i. A square not already excluded inside one word must have i<n<i+2d. The d consecutive equalities s[j]=s[j+d] for i<=j<i+d then include j=n-1 if n<=i+d, or j=n-d otherwise. For each d and these two anchor positions, extend the equality run left and right; reject if its length reaches d. Thus the test is exhaustive, also for unequal block lengths. The caches merely memoize exact tests modulo simultaneous alphabet permutations, not probabilistic hashes.

For each longest full-block path, enumerate every valid tail of length <L letter by letter. Every shorter full-block path can attain at most one less than the length of a longest full-block path, so cannot improve the maximum. All claimed maxima are attained by the witness written by the verifier.

| q | Normalized L-blocks | Edges from normalized blocks | Valid full-block paths | Longest block count | Longest paths | Max tail | Exact maximum |
|---:|---:|---:|---:|---:|---:|---:|---:|
|40|7433|27045|218489|6|3803|440|3560|
|42|35095|196692|809725|4|90022|252|2436|
|44|6225|7346|43530|7|1878|352|4356|
|47|21084|34041|435313|10|6243|248|6358|

[Standalone C++17 certificate](../sims/allres-block.cpp) generates all blocks and edges, performs exact path and tail enumeration, checks every census, and writes attaining words. All four executions completed locally, and a separate direct Python slice-equality check of the four witnesses confirmed every stream square-free. q=42 uses the largest cache (about 2.5 GiB peak); run cases sequentially.

    g++ -O3 -std=c++17 allres-block.cpp -o allres-block
    ./allres-block 40 42 44 47

These are four additional negative pairs, bringing the exhaustive negative census to 268.

## Positive construction at q=35: synchronized return-path transducer

The same compatibility graph for q=35 has a recurrent component of 1248 full blocks. Exact valid path enumeration produced a 500-block prefix, but an arbitrarily long finite prefix is not an existence proof. To obtain an infinite construction, choose a normalized block in that component and search valid return paths to its alphabet-permuted copies. Two paths, each of 60 blocks, return to its cyclic +1 and +2 shifts respectively. Concatenate the 60 blocks on each path (excluding the next return block). The resulting explicit templates A,B have length 27300=60*13*35. Their complete 54602-byte representation, including line endings, is in [macro35.dat.b64](../sims/macro35.dat.b64) as zlib-compressed Base64; SHA256 of the uncompressed bytes is f3b34f3c84b8ad4dad08ef5dd7d94b4b8e0acd408282ab76d931a50722478961.

Use the same cyclic two-letter transducer defined above, directly on A,B. Since the block length is divisible by 13 and 35, taking any of the thirteen p-residues or the q-residue commutes with the transducer. Thus it suffices to check the transducer criterion independently on all fifteen pairs of templates. The first column is common to A,B in every projected stream and in the full word. Every square-free source triple passes the unaligned-image exclusion, and every square-free source factor of length six has square-free five-block output, for every stream. [Standalone C++17 verifier](../sims/verify35.cpp) checks all these conditions from the two literal templates, using the exact crossing-square test recursively (split any word into halves, verify each and then their join). It requires no graph enumeration, random choices or search assumptions.

    g++ -O3 -std=c++17 verify35.cpp -o verify35
    python3 -c "import base64,zlib,sys;sys.stdout.buffer.write(zlib.decompress(base64.b64decode(open('macro35.dat.b64').read())))" | ./verify35

All fifteen checks passed locally, including the full word. The synchronization lemma proves infinite square-freeness for **every** infinite ternary square-free source s. This resolves the last p=13 case constructively, not merely by finite experiments.

## Complete p=13 classification

For positive integers q coprime to 13, an infinite (13,q)-all-residue-valid word exists **if and only if**

* q=1; or
* q belongs to {35,43,45,46}; or
* q>=48.

Proof: q=1 is the ordinary Leech construction; q=2 is impossible by Harju's theorem. For 3<=q<=47, the earlier prefix table settles 34 exact negative cases, the aligned-block theorem settles 40,42,44,47 negatively, and the explicit constructions settle 35,43,45,46 positively. The constructive cofinite theorem covers every coprime q>=48, and q=47 is negative, so 48 is the sharp cofinite threshold. All 38 negative coprime q>=3 below the threshold have exact finite maxima. This completes one full infinite parameter line of Question 34; the general two-parameter problem remains open. The 268 negative pairs and 188 finite positive certificates are not counted as separate original solved questions.
