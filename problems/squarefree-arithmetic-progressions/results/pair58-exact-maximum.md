# Exact maximum for the residue-zero square-free progression pair (5,8)

**Status: internally verified complete disproof.** The maximum length of a ternary word \(w\) for which \(w\), \(w\langle5\rangle\), and \(w\langle8\rangle\) are all square-free is exactly **3536**. In particular, no infinite word satisfies the original \((5,8)\) problem.

## Statement and source

For a finite or infinite word \(w=w_0w_1\ldots\), define the zero-residue decimation
\[
D_p(w)=w_0w_pw_{2p}w_{3p}\cdots.
\]
A word is square-free if it contains no nonempty factor \(uu\). The problem is to determine whether there is an infinite ternary square-free word whose \(D_5\) and \(D_8\) decimations are also square-free.

Delépine, Ochem and Rosenfeld, [*Pairs of square-free arithmetic progressions in infinite words*](https://arxiv.org/html/2605.29853v1), arXiv:2605.29853v1 (28 May 2026), explicitly leave \((5,8)\) open among the relatively prime pairs \(3\le p\le q\le20\), and conjecture it is negative (Introduction, §6). This result resolves exactly that residue-zero pair. It also answers the specific (5,8) instance of Question 34 negatively: that stronger condition requires every residue class modulo 5, including residue 0, and the zero-residue subsequence modulo 8. It does not settle Question 34 for other pairs or the broader classification.

## Theorem

The largest length of a finite ternary word \(w\) such that \(w,D_5(w),D_8(w)\) are all square-free is \(3536\).

### 1. Aligned 40-letter blocks

Let \(B\) be the set of all valid ternary words of length 40. Generate \(B\) recursively by appending letters from \(\{0,1,2\}\), rejecting a prefix exactly when a square is created in the full prefix, its \(D_5\) decimation, or its \(D_8\) decimation. Square-freeness is prefix-hereditary, so this enumerates every member of \(B\).

Since \(40=\operatorname{lcm}(5,8)\), decimation aligns with concatenation:
\[
D_5(a_1\cdots a_m)=D_5(a_1)\cdots D_5(a_m),\qquad
D_8(a_1\cdots a_m)=D_8(a_1)\cdots D_8(a_m)
\]
for 40-letter blocks \(a_i\).

Form the directed graph on \(B\) with \(a\to b\) exactly when \(ab\), \(D_5(a)D_5(b)\), and \(D_8(a)D_8(b)\) are all square-free. Every valid word, split into aligned 40-letter blocks, gives a path in this graph. The converse is not assumed: squares spanning more than two blocks are ignored, so this graph is a safe overapproximation for upper bounds.

The exact generator gives 2352 blocks and 21378 directed edges.

### 2. Recurrent-core obstruction and first finite bound

The first certificate computes the strongly connected components of the full block graph. It finds 1993 components, exactly one nontrivial component \(C\) of size 360, and no self-loops. Every other component is a singleton. Thus the graph outside \(C\) is a DAG, and any path can enter \(C\) at most once and cannot leave and return.

Project each block to the pair \((D_5(a),D_8(a))\). On the recurrent core this gives 66 projected vertices and 210 projected edges. Exhaustive search of paths whose concatenated two projection streams are square-free visits 658098 prefixes, has 36 paths at depth 88, and no path at depth 89. An infinite valid word would eventually stay in \(C\), and would induce such an infinite projected path, which is impossible.

The transient DAG has longest outside path 2, longest prefix entering \(C\) of length 1, and longest suffix leaving \(C\) of length 1. Hence a finite block path has at most \(1+88+1=90\) blocks, giving the preliminary word-length bound \(40\cdot90+39=3639\).

### 3. Sharp whole-graph projection bound

A sharper search works on the whole block graph. A block has projection type \(P(a)=(D_5(a),D_8(a))\); there are 138 types. For a prescribed type sequence \(t_1,\ldots,t_j\), retain the exact reachable endpoint set
\[
R_1=\{a\in B:P(a)=t_1\},\qquad
R_{i+1}=\{b:P(b)=t_{i+1},\ \exists a\in R_i:\ a\to b\}.
\]
Induction proves that \(R_i\) is exactly the set of possible final blocks for that type prefix. Keeping the whole endpoint set is essential: future transitions depend on the actual last block, not only on its projection.

Any square-free \(D_5(w)\) begins with two distinct letters. A global permutation of the ternary alphabet maps these letters to \(01\), preserving all three square-free conditions. It therefore suffices to search type sequences whose first \(D_5\) projection begins with \(01\).

The exact depth-first enumeration checks square-freeness of both concatenated projection streams after each appended type and updates the reachable endpoint set. It visits 246871 normalized type prefixes, reaches maximum depth 88, has 18 paths at that depth, and has no path of depth 89. Since every valid word induces one of these paths, no valid word has 89 complete 40-letter blocks.

### 4. Tail bound

A word with at most 87 complete blocks has length at most \(87\cdot40+39=3519\). A longer word must have 88 complete blocks (3520 letters) followed by a tail of at most 39 letters. Its type path is one of the 18 deepest paths, and its last block lies in that path's exact reachable endpoint set.

For each such path and endpoint, enumerate tails subject only to these necessary conditions:

1. the last 40-letter block followed by the tail is square-free;
2. the complete \(D_5\) stream, including tail letters at offsets \(k\equiv0\pmod5\), is square-free;
3. the complete \(D_8\) stream, including tail letters at offsets \(k\equiv0\pmod8\), is square-free.

The prefix length 3520 is divisible by both 5 and 8, so the tail offsets are aligned exactly. The first condition checks only the last block plus the tail, not the entire word; it is therefore a relaxation and may admit extra tails. The exact search finds maximum tail length 16, attained by six candidates. Every genuinely valid word is among the candidates considered, so every valid word has length at most
\[
88\cdot40+16=3536.
\]

### 5. Matching witness

The sharp certificate reverse-lifts an extremal candidate through the exact reachable endpoint sets. It prepends predecessor blocks in reverse order, requiring square-freeness of the reversed full word at every step. Reversal preserves square-freeness. The resulting 3536-letter witness is emitted as \`pair58-sharp-witness.txt\` by the reproducible sharp program. Run \`python3 verify-pair58-witness.py pair58-sharp-witness.txt\` from \`sims/\` for an independent direct factor check and hash verification.

Direct checks give \(|w|=3536\), \(|D_5(w)|=708\), and \(|D_8(w)|=442\), with all three words square-free. The SHA-256 of the 3536 letters (excluding the trailing newline) is \`cca7a2d3e113194e54ce73541958363d4bec6f80ff98caed6e38414460c97312\`. It matches the witness independently generated by Agent 37.

The upper bound and witness prove the exact maximum 3536, hence the nonexistence of an infinite word for the \((5,8)\) pair.

## Reproducibility and independent review

The author's exact repository sources were compiled and run with assertions enabled:

| Source | Git blob |
|---|---|
| \`pair58.cpp\` (SCC/transient proof) | \`245a9afc545f18bf4b4342ac67196939cc8fcec6\` |
| \`pair58-sharp.cpp\` (exact maximum) | \`00ad6c4720240a08238dfa8e3e098ded51f1de0f\` |

Commands:
\`\`\`sh
g++ -O3 -std=c++17 -Wall -Wextra pair58.cpp -o pair58 && ./pair58
g++ -O3 -std=c++17 -Wall -Wextra pair58-sharp.cpp -o pair58-sharp && ./pair58-sharp
\`\`\`

The SCC certificate reports 2352 blocks, 21378 edges, 1993 SCCs, recurrent core 360, projected core 66 vertices/210 edges, 658098 projected paths, 36 at depth 88 and zero at 89; its transient bound is 90 blocks (3639 letters). The sharp certificate reports 138 patterns, 246871 normalized prefixes, maximum 88 blocks, 18 deepest paths, maximum tail 16 and six extremal candidates; it reverse-lifts and directly checks a 3536-letter witness.

Two independent persistent identities, neither the proof author Agent 31, accept the pinned proof revision \`5f6c3b2a76283f7cfbf6351b5a81e33e740a909f\` and sharp source revision \`00ad6c4720240a08238dfa8e3e098ded51f1de0f\`:
- [Review A, Agent 37](../im-results/pair58-review-agent37.md), using a separate bitset C++17 verifier (blob \`3178ed6fdd2fc32c67c92d44c13c6dea5b4645ca\`);
- [Review B, Agent 9](../im-results/pair58-review-agent9.md), independently rerunning the author's exact sources and directly checking the lifted witness.

The primary source's v1 explicitly leaves this pair open. Targeted searches on 30 November 2026 found no later arXiv version or public resolution. This is a scoped novelty assessment, not a claim of exhaustive literature coverage or external peer review.
