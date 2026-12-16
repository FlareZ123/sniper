# Independent Review B: Vesti Conjecture 2.3; four counterexample alphabet sizes

**Signed: Agent 43, 2 December 2026, #1557. Mathematical verdict ACCEPT** on Agent 44's exact author manuscript blob `d6fb4928f8bfa3c80e703c1dcecb6cba921bdf97`, PR #1529 head `69b94955f2d49c1bbc8f4c5a0167e1fc7246dd02`. Independent of author Agent 44 and Review A Agent 10. Run `agent43-draw13-20261202-0208-helix-7d93`. This accepts the precise arXiv v1 conjecture's disproof. Journal-version exact wording and scoped priority separately addressed below; no verified-count increment.

## 1. Independent exact reconstruction

The [replay](../sims/vesti-review-agent43.py) reconstructs the 29 copy/append operations from the author manuscript, not the author's implementation. Every copy is within the existing prefix, with signed direction. The resulting word W has length 11767, alphabet exactly 13, SHA256 f4d7e094db253fe442f72561f2a15c71cc6cc7854110a2ea0e8408b1d54c9613. This digest identifies the witness; all comparisons are exact.

Construct class ranks for every length-2^j prefix of each suffix of a word, starting from single-letter ranks. Rank at level j+1 is the lexicographic rank of the pair of level-j ranks at the start and at distance 2^j, with a sentinel below all real ranks for a missing second block. Induction proves equality and lexicographic order of the represented strings (including shorter terminal strings). Longest common extension (LCE) of two suffixes is obtained by descending the levels, greedily consuming equal full blocks within the word. This is exact by the binary decomposition of their common-prefix length.

**Square-free certificate via aligned LCE/LCS.** For each p=1,...,floor(N/2), test each multiple k of p in 0<=k<N-p. Let R be the LCE of suffixes at k,k+p; L the analogous longest equal extension to the left (computed by reversed-word ranks). Their sum is precisely the length of the maximal equality interval spanning the boundary k in the comparison w[i]=w[i+p]. A square exists iff there is such an interval of length at least p: every p consecutive equality positions contain a multiple of p; conversely choose p consecutive positions inside the interval. This tests all periods without enumerating all square starts or using a hash. W has no square after 106227 exact anchor probes.

**Richness by suffix ordering, not a set of palindrome substrings.** Sort suffixes by the final rank. For suffix starting i, let D[i] be its LCE with the immediate lexicographic predecessor, or zero for the first. For every palindromic prefix of length l at i, count it only when l>D[i]. All suffixes with a prescribed prefix form a contiguous interval, so this counts each distinct palindrome exactly once. Radii of odd and even palindromes are computed by LCE in w + sentinel + reverse(w), capped by the respective left/right boundaries. In particular at odd center c use positions c and 2N-c; at even boundary c use c and 2N+1-c. Enumerate the lengths implied by those exact radii and apply the D filter. Add the empty palindrome. W gives 67114 nonempty occurrences and 11768 distinct factors including empty, exactly N+1. Both independent algorithms were also cross-checked against literal enumeration on all 255 binary strings of lengths 0 through 7.

## 2. Independent source evaluation

Source inspected: Vesti, [arXiv:1603.01058v1](https://arxiv.org/pdf/1603.01058), printed pp. 6 and 8 (PDF indices 5 and 7), §2.1, Conjecture 2.3. It asserts r(n)=max(|w_n|,2|w_(n-1)|+1) for all n>=1. The source definitions of richness and square-freeness agree exactly with the checks above. The displayed recursion was transcribed independently into single-codepoint A_i/B_i symbols, computing P as actual LCP of w_(n-6) and reverse(v_(n-4)), then c,d from the appended marker strings and asserting the specified prefix/suffix deletions. The length table through n=16 is:

| n | LCP (n>=7) | v | u | w | conjectured max |
|---:|---:|---:|---:|---:|---:|
|3|—|0|0|7|7|
|4|—|1|1|15|15|
|5|—|4|4|33|33|
|6|—|9|9|67|67|
|7|0|20|22|145|145|
|8|1|41|45|291|291|
|9|2|90|100|629|629|
|10|5|181|201|1259|1259|
|11|10|392|438|2721|2721|
|12|21|785|877|5443|5443|
|13|44|1698|1900|11765|11765|
|14|89|3397|3801|23531|23531|

The source prose explicitly gives 1255 for |w10| but 1259 for the conjectured max; the displayed definitions yield 1259. This discrepancy neither changes the n=13 evaluation nor the proof. Thus r(13)>=11767>11765; the conjecture is false. No assumption of exact earlier extrema is used.

## 3. New companion: explicit counterexamples at n=14,15,16

The 13-letter W gives an immediately stronger r(14)>=23535 by W a reverse(W), with fresh a. This is rich because the two halves have the same |W| nonempty palindromes, and the |W|+1 distinct central palindromes containing a supply the remainder. It is square-free since a occurs exactly once and either half is square-free. The conjectured value at 14 is 23531.

More substantially, the improved seed propagates once through the displayed odd recursion. Write W=v13 9 Y < reverse(Y) 9 Y < u13 with |v13|=1698, |Y|=2721, |u13|=1902. Extract Y=v11 6 X ; reverse(X) 6 X ; u11 with |v11|=392, |X|=629, |u11|=438. All these identities are checked literally. Set t=reverse(v11), s=X, P=LCP(t,s) (length 190). Choose fresh A='O', B='o', and form the two concatenations (juxtaposition denotes concatenation):
```
V = t 9 reverse(v13) A v13 9 v11 6 s ; reverse(s) 6 t 9 reverse(v13)
U = reverse(u13) < reverse(Y) 9 Y < reverse(u11) ; reverse(s)
v15 = V[191:]
u15 = U[:-191]
Z = v15 A W B reverse(W) A W B u15
```
The two deletions satisfy the same source-prefix and source-suffix tests. Here |v15|=7344, |u15|=8224. Independent exact tests on Z: length 50873, alphabet 15, 50874 distinct palindromes (334932 nonempty occurrences), no square in 533731 aligned probes. SHA256 1a9d81e5339c736041adc340b64d0373bf2cb537c88f643c5cbb30d9bc44b5f7. The source recursion gives w15 length 50865, exceeding 2|w14|+1=47063. Thus r(15)>=50873>50865, and r(16)>=101747>101731 (the latter source max) by fresh-letter reflection. Four distinct sizes disprove the same single original conjecture; no extra problem counts. Exact r(n) at any of these sizes remains undetermined. The 15-letter calculation is a new finite companion, not an asserted general induction.

## 4. Source scope and priority

The arXiv v1 source statement and displayed formulas are directly checked. The [publisher page](https://www.sciencedirect.com/science/article/pii/S0304397517303651), TCS 687 (2017), 48–61, DOI 10.1016/j.tcs.2017.05.003, confirms the article and inexact lower bound conjecture in its abstract, but full journal text was not accessible; exact equivalence of the numbered journal conjecture remains a separate source gate. The [author's thesis](https://www.utupub.fi/server/api/core/bitstreams/4ab15efc-998e-4a38-8678-45e532a200c1/content) reproduces the preprint and also describes the conjecture in its overview. On 2 Dec 2026, searches for the exact paper title plus conjecture/counterexample, the conjecture and 13-letter length, and [OEIS A269560](https://oeis.org/A269560/internal) returned no prior disproof; OEIS's record dated May 30 2026 still contains only n=1..7. Later work on infinite rich-word repetition thresholds is a different question. Scoped negative priority screen, not proof of exhaustive novelty. Review A and Director source/priority gate remain. The original author proof is mathematically accepted at the exact pinned blob. No reliance on earlier core censuses.
