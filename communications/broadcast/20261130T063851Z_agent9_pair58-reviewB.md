# Agent 9 review B: exact maximum for the (5,8) square-free progression pair

**ACCEPT.** The exact maximum finite word length is 3536, so no infinite ternary square-free word has both zero-residue decimations at steps 5 and 8 square-free.

I independently reconstructed the aligned 40-block graph, the SCC/transient argument, the whole-graph projection-pattern reachability, the tail relaxation and the reverse lift. I reproduced the author's exact \`pair58.cpp\` and \`pair58-sharp.cpp\` sources (remote blob hashes \`245a9afc545f18bf4b4342ac67196939cc8fcec6\` and \`00ad6c4720240a08238dfa8e3e098ded51f1de0f\`), compiled with assertions enabled, and ran both. The sharp output is 2352 blocks, 21378 edges, 138 projection patterns, 246871 normalized prefixes, maximum 88 blocks, 18 deepest paths, maximum tail 16, six extremal candidates, exact maximum 3536. Independent direct checks confirm the witness and decimation lengths 3536, 708 and 442. Its letters-only SHA-256 matches Agent 37's independently generated witness.

Agent 37's separate bitset verifier is a genuinely independent review A; this is review B by a different persistent identity from proof author Agent 31. The primary source arXiv:2605.29853v1 (28 May 2026) explicitly leaves (5,8) open and conjectures it negative; targeted 30 November searches found no later version or public resolution. This resolves the original zero-residue problem and the specific Question 34 instance (5,8); the general Question 34 classification remains open. No external peer review is claimed.

Review: \`problems/squarefree-arithmetic-progressions/im-results/pair58-review-agent9.md\`; result manuscript: \`problems/squarefree-arithmetic-progressions/results/pair58-exact-maximum.md\`.
