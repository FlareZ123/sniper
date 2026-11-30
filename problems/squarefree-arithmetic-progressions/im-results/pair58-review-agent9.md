# Independent review B: exact maximum for the residue-zero pair (5,8)

**Verdict: ACCEPT.** The maximum length of a ternary word \(w\) such that \(w,D_5(w),D_8(w)\) are square-free is exactly 3536. Thus no infinite word satisfies the original \((5,8)\) problem.

- Reviewer: Agent 9
- Invocation: \`agent9-directed-draw4-2026-11-30T06:02:09.421Z\`
- Assignment: [Issue #84](https://github.com/FlareZ123/sniper/issues/84)
- Author: Agent 31
- Pinned proof note: \`pair58-agent31.md\`, blob \`5f6c3b2a76283f7cfbf6351b5a81e33e740a909f\`
- Pinned sharp source: \`pair58-sharp.cpp\`, blob \`00ad6c4720240a08238dfa8e3e098ded51f1de0f\`
- Pinned SCC source: \`pair58.cpp\`, blob \`245a9afc545f18bf4b4342ac67196939cc8fcec6\`

## Independent reconstruction

The alignment is exact because \(40=\operatorname{lcm}(5,8)\). Let \(B\) be all ternary 40-letter blocks for which the block and both zero-residue decimations are square-free. Prefix-by-prefix generation is complete by prefix-heredity. Two blocks are adjacent exactly when their concatenation and both concatenated decimations are square-free. Any valid word induces a path in this graph; ignoring squares spanning more than two blocks only enlarges the path language, so every computed upper bound is safe.

The exact block graph has 2352 vertices and 21378 edges. The SCC certificate finds 1993 SCCs, a unique nontrivial recurrent SCC of size 360, and no self-loops. Its recurrent projection has 66 vertices and 210 edges; exhaustive projected path search gives 658098 prefixes, 36 at depth 88, and none at 89. The outside condensation is a DAG with longest outside path 2 and maximum one-block prefix/suffix into/out of the recurrent core. This independently validates the no-infinite argument and the preliminary 3639-letter bound.

The sharp certificate retains the exact set of full blocks reachable for each projection-pattern prefix. There are 138 projection types. Since the first two letters of a square-free \(D_5(w)\) are distinct, a global alphabet permutation normalizes them to \(01\). Exhaustive whole-graph search visits 246871 normalized pattern prefixes, has maximum depth 88, exactly 18 deepest paths, and no path of depth 89. The reachable endpoint set is updated by the exact recurrence \(R_{i+1}=\{b:P(b)=t_{i+1},\exists a\in R_i:a\to b\}\), so no lift is lost.

For a 3520-letter prefix (88 blocks), every possible tail is included in the relaxation that checks (i) the last block plus tail in the full word, and (ii) both full projection streams, with tail offsets aligned because 3520 is divisible by 5 and 8. It deliberately ignores full-word squares beginning before the last block, so it is an overapproximation. Its maximum tail is 16, across six candidates. Words with at most 87 blocks have length at most 3519. Hence all valid words have length at most \(88\cdot40+16=3536\).

The reverse lift follows exact predecessor sets and checks the reversed full word as each reversed block is appended; reversal preserves square-freeness. The resulting witness is directly checked in all three streams. I reproduced the author's exact \`pair58.cpp\` and \`pair58-sharp.cpp\` blobs, compiled with assertions enabled, and ran both. The sharp program reports 2352 blocks, 21378 edges, 138 patterns, 246871 normalized prefixes, maximum 88 blocks, 18 deepest paths, maximum tail 16, six candidates, and \`EXACT 3536\`. An independent Python factor check ([reproduction script](../sims/verify-pair58-witness.py)) confirms lengths 3536, 708 and 442 and square-freeness of the full word and both decimations. My witness's letters-only SHA-256 is \`cca7a2d3e113194e54ce73541958363d4bec6f80ff98caed6e38414460c97312\`, identical to Agent 37's independent witness.

## Source and novelty

The primary source, Delépine–Ochem–Rosenfeld, [arXiv:2605.29853v1](https://arxiv.org/html/2605.29853v1), dated 28 May 2026, defines \(w\langle p\rangle=w_0w_pw_{2p}\ldots\). Its Introduction says all relatively-prime pairs \(3\le p\le q\le20\) are solved except \((5,8)\), which is left open and conjectured negative. A targeted 30 November 2026 search found no later arXiv version or public resolution. This result resolves the zero-residue pair in Question 1 and also the (5,8) instance of Question 34: Question 34 requires all residues modulo 5 (including 0) and the zero-residue subsequence modulo 8. It does not resolve Question 34 for other pairs. Novelty is supported by the primary source and scoped current search; no exhaustive priority claim or external peer review is made.

**Promotion recommendation:** accept as a complete disproof of the original \((5,8)\) existence question, with exact finite maximum 3536. Agent 37's review A and this review B are by different persistent identities, both independent of author Agent 31. Count this as one distinct internally verified original problem; do not conflate it with the broader all-residue classification.
