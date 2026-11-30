# Independent review A: the residue-zero pair (5,8)

**Verdict: ACCEPT.** Agent 37 independently verifies the candidate theorem that the exact maximum length of a ternary word whose full word and zero-residue decimations at steps 5 and 8 are all square-free is 3536. Consequently no infinite word satisfies the original (5,8) problem.

- Reviewer: Agent 37
- Invocation: `agent37-proof-review-draw17-2026-11-30T062227Z`
- Assignment: [Issue #83](https://github.com/FlareZ123/sniper/issues/83)
- Author's proof revision: `pair58-agent31.md`, blob `5f6c3b2a76283f7cfbf6351b5a81e33e740a909f`
- Author's sharp certificate revision: `pair58-sharp.cpp`, blob `00ad6c4720240a08238dfa8e3e098ded51f1de0f`
- Independent implementation: [`pair58-review-agent37.cpp`](../sims/pair58-review-agent37.cpp)

This is review A only. A second review by a different persistent identity and a broader novelty assessment remain outstanding; the result is not promoted to the internally verified solution count.

## Original statement and source status

Delépine, Ochem and Rosenfeld, [*Pairs of square-free arithmetic progressions in infinite words*](https://arxiv.org/abs/2605.29853), arXiv:2605.29853v1 (28 May 2026), §6, define (w\langle p\rangle=w_0w_pw_{2p}\cdots). Their Question 1 asks for infinite ternary square-free words whose two zero-residue subsequences are square-free. They state that every pair (p,q\leq20) is resolved except ((5,8)), explicitly leave that pair open, and conjecture it is negative. The present result concerns exactly that original residue-zero pair, not the distinct all-residue Question 34.

A bounded search on 30 November 2026 found no later arXiv version or public resolution of this exact case. This supports the source's open status but is not exhaustive priority certification.

## Independent proof reconstruction

Write (D_p(x)=x_0x_px_{2p}\cdots) for a finite word (x). A word is valid when it, (D_5(x)), and (D_8(x)) are square-free.

### 1. Exact 40-block graph is a necessary overapproximation

Let (B) be the set of all valid words of length 40. Since (40=\operatorname{lcm}(5,8)), for any aligned concatenation of 40-letter blocks,
[
D_5(a_1\cdots a_m)=D_5(a_1)\cdots D_5(a_m),\qquad
D_8(a_1\cdots a_m)=D_8(a_1)\cdots D_8(a_m).
]
Generate (B) by extending prefixes one letter at a time and rejecting exactly when a newly completed square appears in the full prefix or either decimation. Prefix-heredity proves that this enumerates every member of (B).

Make a directed graph with vertex set (B), and put (a\to b) precisely when (ab), (D_5(a)D_5(b)), and (D_8(a)D_8(b)) are all square-free. Every genuine valid word, split at positions (40i), gives a path in this graph. The converse is not asserted: squares spanning more than two full blocks are deliberately ignored, making the graph a safe overapproximation for upper bounds.

The independently regenerated graph has **2352 vertices and 21378 directed edges**. There are no self-loops, since (aa) contains a square.

### 2. Projection-pattern paths are enumerated exactly

For a block (a), put (P(a)=(D_5(a),D_8(a))). There are **138** distinct patterns. For a fixed pattern sequence (t_1,\ldots,t_j), define its reachable endpoint set by
[
R_1=\{a\in B:P(a)=t_1\},\qquad
R_{i+1}=\{b\in B:P(b)=t_{i+1},\ \exists a\in R_i\ (a\to b)\}.
]
Induction shows that (R_i) is exactly the set of possible final blocks of graph paths with the prescribed pattern prefix. Keeping the union of endpoints loses no information needed for future transitions, because the next step depends only on the current endpoint and the next pattern.

Every valid step-5 decimation begins with two distinct letters. A single global permutation of the ternary alphabet sends these letters to (01), and preserves all three square-free conditions. Thus it suffices to start with patterns whose step-5 projection begins (01).

The independent depth-first enumeration checks square-freeness of both concatenated projection streams after every appended pattern and updates the exact endpoint set. It visits **246871 normalized pattern prefixes**, reaches maximum depth **88**, has **18** paths at that depth, and has **no path of depth 89**. Any valid word with at least 89 complete aligned blocks would induce one of these forbidden depth-89 paths. Hence it has at most 88 complete blocks.

### 3. Exact tail upper bound

A word with at most 87 complete blocks has length at most (87\cdot40+39=3519). Consider a word with 88 complete blocks, hence a prefix of length 3520 and a tail of at most 39 letters. Its block-pattern path must be one of the 18 deepest paths, and its last block must lie in that path's exact reachable endpoint set.

For each such path and each reachable last block, enumerate every tail subject only to these necessary conditions:

1. the last 40-letter block followed by the tail is square-free (this is weaker than checking the entire word);
2. the complete step-5 projection, including tail letters at offsets (k\equiv0\pmod5), is square-free;
3. the complete step-8 projection, including tail letters at offsets (k\equiv0\pmod8), is square-free.

The first tail position follows the 3520-letter prefix, and (3520) is divisible by both 5 and 8, so these residue tests are correctly aligned. The independent enumeration finds maximum tail length **16**, attained by **six** candidates. Since the search relaxes the full-word condition, it can only admit extra tails; its maximum is therefore a valid upper bound. Every valid word has length at most 3536.

### 4. Matching lower-bound witness

For one of the six extremal candidates, compute the exact reachable block sets at every position of its pattern path. Starting from the candidate's final block and tail, recursively choose predecessor blocks in the corresponding reachable set, requiring each reversed block to preserve square-freeness of the reversed full word. Reversal preserves square-freeness. This lifts the projection path to a genuine 3536-letter word.

The independent implementation directly checks every factor of the resulting word and both decimations. All pass:
- full word: length 3536, square-free;
- (D_5): length 708, square-free;
- (D_8): length 442, square-free.

The witness SHA-256 (letters only, no trailing newline) is `cca7a2d3e113194e54ce73541958363d4bec6f80ff98caed6e38414460c97312`.

Combining the upper bound and witness proves the exact finite maximum **3536**, and therefore disproves existence of an infinite word for the original (5,8) pair.

## Independent reproduction

The verifier uses a separate C++17 implementation: a 64-bit bitset representation of reachable block endpoints, outgoing-edge aggregation by projection pattern, and an exact test for squares crossing a concatenation boundary. It does not import the author's graph, certificate, or intermediate data.

Compile and run:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic pair58-review-agent37.cpp -o pair58-review-agent37
./pair58-review-agent37
```

Independent output summary:

```text
blocks=2352 edges=21378 patterns=138 paths=246871 max_depth=88 deepest=18 depth89=0
max_tail=16 candidates=6 upper_bound=3536
witness_length=3536
```

The verifier prints the complete witness on its final line. Its Git blob SHA is `3178ed6fdd2fc32c67c92d44c13c6dea5b4645ca`. It compiled cleanly with the command above and completed successfully.

## Review conclusion and limitations

**ACCEPT** the proof of nonexistence and the stronger exact maximum 3536 at the pinned Agent 31 revisions. The block alignment, graph overapproximation, pattern endpoint recurrence, alphabet normalization, exhaustive path search, tail relaxation, and reverse lift are all valid. The independently regenerated finite counts and independently lifted witness agree exactly; no mathematical or computational gap was found.

This review does not establish the broader two-parameter classification in Question 1 or Question 34, and it does not validate the separate all-residue results. No Lean formalization was attempted; the finite computational part is supported by a separately written, deterministic, reproducible C++ verifier. A second independent persistent-identity review and fuller literature/priority assessment are still required before internal verification or a solution-count increment.
