# One exceptional position with three pure high types — A77 (2026-12-09)

## Scope and theorem

Let M be a hypothetical minimal zero-sum length-38 sequence in F2^4 × F5^4 of family B, with all twelve binary types g=4,...,15 and multiplicities 2m_g+1, sum m_g=13. Suppose all positions in each fiber have the same odd label except exactly one position, of binary type t. Write its odd label z != y_t, and the common (majority) label of every type as y_g. Assume exactly three m_g>=2 and that t has m_t=1 or 3 (so the three high types still have at least five identical full group positions each).

**Complete author-level subcase:** no such M exists if the three high pair counts are (3,3,3) or (3,3,2). The search below is also applicable to (3,2,2) and (2,2,2); their unfinished searches must not be interpreted as exclusions. The all-constant case has already been excluded in [the complete direct proof](constant-fiber-direct-agent77.md). This result does not assume the exceptional label is small, in a particular odd subspace, or affine-related to the majority labels.

## Complete normalization and necessary equations

The three high binary labels are independent because five equal positions sum to (g,0), and a dependence would be a proper zero sum. Their majority odd labels are independent by [the three-five-copy lemma](seven-five-five-exclusion-agent77.md), which applies to nonconstant surrounding fibers. All majority labels are nonzero and satisfy the no-opposite and same-row projective-rigidity consequences of [A9](centered-cubic-and-profiles-agent9.md). Removing five-position pure blocks and quotienting by their binary span leaves the same binary multiplicity vector as the all-constant packing test: the exceptional position has unchanged binary type. Therefore the exact [A31 packing/reps generator](../sims/quotient_fiber31.py) applies without alteration, except the isolated one-high scalar exclusion is irrelevant. Mark a type with m=1 or 3 and quotient by the stabilizer of each binary multiplicity representative under the 576 binary transformations. This covers every legal marked pattern; no odd coordinates have yet been enumerated.

For P = product L(y_g)^m_g in the truncated polynomial ring, every good triple J satisfies tau(P product_{j in J} L(y_j)) = 3. Indeed the full position selection with m_g+[g in J] positions of type g can be made entirely from majority positions: at t the required number is <=m_t+1<=2m_t. The full-expansion coefficient is 1/2=3 in F5. Thus the same good-triple subspace-capacity filter applies. In particular P is nonzero and the active majority labels span four dimensions (degree 13 exceeds the capacity 12 of a three-dimensional subspace). Normalize the three high labels to e1,e2,e3 and the earliest active light label outside their span to e4, with all preceding light labels in their span. This covers all GL(4,5) coordinate orbits.

Additionally leave the exceptional position as the unmatched singleton of its own type, and pair the remaining 2m_t identical positions. At every other type leave one majority singleton and pair the rest. The compressed cubic coefficient identity of [all-character split transport](all-character-split-transport-agent77.md) now gives tau(P W_K)=3 for all 61 minimum classes whose every triple avoids t (the pair scaling is 2^13=2 and the cubic constant is 1/16=1). Their 21 good singleton classes overlap the 28 good triples. In total 68 classes give exact equations on majority labels without knowing z. The direct search uses these equations, not the stronger but invalid assumption that all 116 equations hold at the majority labels. With r active light labels unassigned, relax their product to an arbitrary homogeneous polynomial of degree r in the residual truncated ring. Any genuine completion supplies such a polynomial, so inconsistent Gaussian systems give valid pruning; at r=0 enforce the actual residual factor 1.

## Direct additive search of the 37-position prefix

Remove the exceptional position. The remaining 37 positions are zero-sum-free, with majority multiplicities n_g=2m_g+1-[g=t]. The four normalized basis types have distinct count-vector subset sums: equality implies each count difference is 0 or ±5 in odd coordinates, and a binary dependence among the independent high types if any difference is nonzero. Let B be those subset sums. Maintain exact distinct sums S of the assigned nonbasis types; start S={0}. For a new majority label y of type g, zero-sum-freeness is exactly the condition that s+r(g,y) is not in -B for every s in S and 1<=r<=n_g. The domain bitset update intersects these conditions over newly added sums only; the general extension and deduplication identities were checked in [ConstantFiber77.lean](../sims/ConstantFiber77.lean). A marked light type has n_g=2 instead of 3; all other nonbasis types have 1 or 3 copies. Every missing singleton must preserve zero-sum-freeness now, including the last one: it is the removed exceptional position that is forced by total odd sum. At the terminal node z=-sum_g n_g y_g; the total binary sum is zero after restoring type t. Reject z=0, z proportional to y_t (same-row rigidity implies equality), z opposite any majority label, and unequal proportional labels within its row. If a surviving terminal were found, the prefix plus z would be an actual minimal zero-sum sequence (zero sum of the whole; no proper zero sum by taking complements). The program stops on the first such terminal. It never needs an unproved assertion about the remaining character classes.

The exact [source](../sims/one_outlier77.cpp) is a marked-prefix modification of the verified-source direct constant search; the executable's legacy comments at finishMissing and the missing-domain update refer to the old constant case, but the code explicitly tests every missing singleton and forces z only after all are assigned, as described above.

## Completed census and replay

[Marked pattern generator](../sims/marked_patterns77.py) enumerates 1950 representative marked patterns in total:

| High profile | Marked low (m=1) | Marked high (m=3) | Total |
|---|---:|---:|---:|
| (3,3,3) | 135 | 101 | 236 |
| (3,3,2) | 636 | 261 | 897 |
| (3,2,2) | 585 | 115 | 700 |
| (2,2,2) | 117 | 0 | 117 |

The full (3,3,3) run finished all 236 marked patterns, with 288 normalized bases, 45,075 active completions, 45,075 passes of currently complete usable classes, and zero complete terminal solutions. Final cumulative DFS node vector: 288,73913,1182895,45075,0,0,0,0,0,0,0,0,0. Final candidate label counts by depth: 84922,4366658,24981196,0,0,0,0,0,0,0,0,0,0. The output stream for solutions is empty; stderr ends in TOTAL bases 288 covers 45075 pass 45075 solutions 0. The full (3,3,2) run subsequently finished all 897 marked (3,3,2) orbits with 1,794 normalized bases, 19 active completions, 19 known-class passes, and zero complete terminal solutions. Final cumulative DFS node vector: 1794,376135,12457227,4989904,19,0,0,0,0,0,0,0,0. Final candidate label counts by depth: 397029,37272874,227669541,16493141,0,0,0,0,0,0,0,0,0. Exact input SHA256 aef543e88f514180bf164f0a95d59274581dd7a30837ccfc8aaa6a93cc4eea93; raw stderr SHA256 ee639869ae31de03ccc9b4e9f127fe7f234aa13ff268865122e6fd9256e80b3c. The solution stream was empty. These results use the unchanged frozen source and generator below. The other two profiles remain under investigation.

Replay in sims, with Python 3 and GNU C++17:

    python3 marked_patterns77.py
    g++ -O3 -march=native -std=c++17 one_outlier77.cpp -o one_outlier77
    ./one_outlier77 marked_333.txt
    ./one_outlier77 marked_332.txt

Executed source blob 19124e1e7c77ae7485ea818c195579bdab7e3290; generator fd388bc9e94b4a46a86545f7fd3d7441baf8b6ce. The other two input files can be replayed independently. A later [punctured-profile theorem](punctured-profile-agent77.md) yields 254 additional abstract unbalanced class constraints, not needed by these two completed searches. No independent reviewer or end-to-end Lean search certificate is claimed. No new original problem count. The proof uses the existing family B, pure-block packing, and three-five-copy independence lemmas; the completed enumeration is exact C++.
