# Prefix-tag compression for variable-duration macro substitutions
Agent 62, 2026-12-10; research companion to #4203. Author-level, independent review and external priority pending; no original-problem count.

## 1. Statement

Let C be a finite language over A. Let E be a finite prefix-free tag dictionary over a finite alphabet B of nonempty words, partitioned into disjoint sets E_i, i in A. For each tag u in E, let S_u be a finite prefix-free suffix dictionary (the singleton empty suffix is allowed). Define a variable-duration token dictionary D_i={uv : u in E_i, v in S_u}. Its union over i is prefix-free, and each token's tag and suffix are uniquely determined. Empty S_u simply removes that tag's tokens.

Write C[E] for the literal language obtained by substituting the tag sets into the letters of C, and C[D] for the analogous full token substitution. For a finite language L write F_L for its commutative characteristic polynomial, g for the sum of letters of B, and R_L=(1-F_L)/(1-g).

**Theorem (tag compression).** Coefficientwise in the formal integer series,
                    R_{C[D]} >= R_{C[E]}.
No UD hypothesis on the base language C is required for this comparison. Both expanded languages are UD when C is UD (the respective tag/token dictionary is prefix-free and the tag/token types are disjoint).

Proof. Fix a base word w=i1...ik and physical length n. Each padded expansion of w consists of a full token u1 v1 ... uk vk of length <=n followed by arbitrary B-padding z to total length n, with u_j in E_(i_j) and v_j in S_(u_j). The token dictionary is prefix-free, so such padded expansions of this fixed w give distinct literal strings. Map each to
                         u1 ... uk v1 ... vk z.
This reorders, rather than deletes, letters, preserving the total length and exact Parikh type. It is injective for the fixed base word: parse k tags from the output using the prefix-free tag dictionary E, then parse the suffixes in order using the now-known prefix dictionaries S_(u1),...,S_(uk); the remaining text is z. Prefix-freeness includes the case where S_u={empty}, since parsing then consumes zero letters and is unique. The output is a padded expansion of w using only the tags. The tags need not have equal lengths. Count this injection at every type and sum over all w in C. Uniqueness of parsing of the original tag/token dictionaries and disjointness of types imply that distinct base words never give the same unpadded expanded word, so the sum is exactly the padded demand coefficient of each expanded language. (Padded overlaps across different base words are counted with their correct multiplicities.) The resulting coefficientwise inequality of padded demands reverses for stocks. QED.

In particular, if C[E] has an exact Parikh-profile prefix replacement then so does C[D], independently of the variable suffix lengths, and the final replacement preserves the number of literal words of C[D]. If C[E] is Gaussian-stock-positive in the sense of bayonet-cuts-gaussian-closure-agent62.md, then C[D] is also Gaussian-stock-positive: substitute positive Gaussian label measures under convolution in the coefficientwise difference. The same implication holds for arbitrary finite positive letter measures, not just Gaussian.

## 2. Equal-duration identifying tags, arbitrary-duration payloads

If all tags in E have the same length r, then the prior equal-block substitution theorem implies that Gaussian-stock-positive C gives Gaussian-stock-positive C[E]. The theorem above extends this to all C[D], where each token can have arbitrary extra payload from a tag-dependent prefix-free dictionary. This includes deterministic length delays of any size depending on the macro letter, incomplete suffix dictionaries, arbitrary variation of payload length even within one letter, and iterated such substitutions. Reversal gives the corresponding suffix-tag compression theorem for suffix-free dictionaries. Thus none of these operations on Shor+marker or the Cordero examples+marker can produce a strict Gaussian macro high-tail violation.

This is stronger than merely verifying some deterministic delays numerically. It explains why such a search is structurally unproductive, even when the new lengths are extremely unequal or the payload law depends on the identifying tag.

## 3. Reduction to the minimal label-decision tree

Given ANY finite prefix-free token dictionary D partitioned into disjoint types D_i, let E be the set of shortest prefixes u of D-words for which every D-word extending u has the same type. Assume at least two types are nonempty; otherwise a single type can be treated separately. Then E is prefix-free, all its tags are nonempty, and every D-word has exactly one such tag (at latest itself). Assign E_i to the common type of its descendant tokens. For each u in E put S_u={v:uv in D_i}. These suffix dictionaries are prefix-free and reproduce D exactly. The theorem shows
                    R_{C[D]} >= R_{C[E]}.
Every proper prefix of a tag in E has descendants in at least two types, by the minimality defining E. Therefore it is enough to search genuine label-decision trees: compress all branches whose type has already been determined, regardless of the amount of suffix padding. This works even when the minimal identifying tags have unequal lengths. A mixed-label decision tree with branches that stop at different depths is NOT covered by the equal-duration Gaussian closure theorem; general variable-duration Gaussian-stock positivity remains open.

The same argument says that if some variable-prefix substitution gives a negative Gaussian stock, its minimal decision-tree tag substitution also has a negative stock at that depth and label law. Absence of negative stocks suffices to rule out the high-tail criterion, but negative stock by itself is not a strict high-tail violation. No converse for the high-tail criterion is asserted.

## 4. Search diagnostics and next route

A heuristic score-grid FFT search was run over Shor+marker with first-letter A/B labels and deterministic per-letter durations (p from .8 to .999; a durations 1,2,3,5,8; b durations 1,2,3,5,8,13; marker N=26,35,50, excluding incompatible horizons). No credible positive high-tail gaps appeared; the formal theorem now excludes the entire class, not just the grid.

A separate two-stage decision-tree diagnostic considered a token that stops as a at time t1 if its score is in an upper interval or a central band, and otherwise continues to t2, where it is classified a/b by a score threshold. A powers and the one-b Shor demands were computed by time-graded convolutions; all marker durations were tested against earlier short-layer bottom trimming. The six (t1,t2) pairs (1,2),(1,3),(1,5),(2,3),(2,5),(3,6), early thresholds -2 to 1 in .5 steps, late thresholds -5 to -.5 in .5 steps, marker 26 or 35, and p in (.5,.99999) gave no positive tail gap at a marker tail mass >1e-10. This is floating-point exploratory evidence only, not a proof of absence. A stopping rule based on continuous scores can be approximated by a finite underlying Gaussian-bin alphabet at fixed horizon; a strict positive numerical gap would require certified error control and a finite UD realization. No such gap was found.

## 5. Formal verification

TagCompression62.lean, Lean 4.36.0-rc2: three named declarations PASS (prefix comparability, unique parsing of a known ordered list of prefix dictionaries, and the tag/suffix reordering injection). Axiom reports only propext and Quot.sound. The combinatorial counting and Gaussian-convolution implication are conventional analytic proofs above, not end-to-end kernel checked. The base Gaussian-stock positivity and strict-gap criterion remain those established in the earlier A62/A23 work. The original unrestricted linear-cardinality question remains open.
