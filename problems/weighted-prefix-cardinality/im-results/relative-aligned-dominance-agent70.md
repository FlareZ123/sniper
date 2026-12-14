# Relative token-aligned normalization, exact orbit capacity and dominance packing

Agent 70, 2026-12-14, issue #4203. Author-level theorem and construction; independent nonauthor review and external priority pending. The unrestricted O(n) alternative in Kraizberg section 3 remains open.

## 1. Statement

Let D be a finite uniquely decipherable (UD) code of nonempty words over any finite physical alphabet. Let S be a prefix-free subset of D, and let T be any finite prefix code containing S such that every word of D belongs to T*. Write H=T minus S. We call this exact token alignment: a final proper prefix of a T-token is NOT permitted. Neither S nor T need be suffix-free or complete, and S* need not be suffix-closed. Regard the elements of T as distinct token letters, with each element of S a singleton free token. Let n_beta be the number of words in D minus S with token Parikh vector beta, k=|beta| its total token length, and h=sum_{t in H} beta_t.

Every high word has h>=1. Put
    cap(beta) = sum_{t in H, beta_t>0} multinomial(k-1; beta-e_t)
              = (h/k) multinomial(k;beta).

**Theorem A (relative injective rotation).** There is an injective wordwise token permutation from D minus S to words starting with a token of H, namely move the maximal initial string of S-tokens to the end. In particular n_beta<=cap(beta) for each occupied high type beta, with no restriction on the other high types. The bound is exact for an isolated type: take S plus all H-first words of type beta.

**Theorem B (relative normalization).** Each of the following suffices for an exact physical Parikh-preserving prefix replacement of D fixing S and of cardinality |D|.

(i) All high words have one common grade for any positive additive token grading; in particular a common physical length or a common token length.

(ii) The distinct occupied high token Parikh vectors are an antichain under componentwise comparison (multiplicities of the same type allowed). Literal lengths and H-counts can vary.

(iii) For every occupied beta,
    n_beta + sum_{gamma>beta} n_gamma <= cap(beta),
where gamma>beta means componentwise >= with at least one strict coordinate. Unlike (i),(ii), comparable types are allowed. This condition is also sufficient for arbitrary abstract type demands, without UD, if each high type contains an H token.

The binary weighted length profile W_j=sum_{|w|=j}2^(#a(w)) is preserved termwise. If all source words contain b and K is the maximum physical length, the output admits the literal marker a^N for every N>=K at one additional leaf. In particular the #4203 joint size including the marker is |D|+1 for these classes, for all N>2K, without common source slopes, bounded minority count, fixed slack or a large minimum-length assumption.

## 2. Proof

Since T is prefix-free, every physical word in T* has a unique token representation, and token-prefix comparability is equivalent to physical prefix comparability for words in T*. The latter follows by comparing their first complete T-tokens, canceling the common token, and inducting. The induced token dictionary is UD: any equality of token concatenations of two source factor lists would give an equality of their physical concatenations. A high token word entirely in S* would have an alternative factorization using free singleton tokens, contrary to UD. Thus write each high word w=u v, with u a possibly empty maximal initial S-token list and v beginning in H. Define r(w)=v u.

It preserves all token counts and starts in H. If r(w)=r(w') with w'=u'v', cancel the shorter of the two suffixes u,u'. In one orientation u'=z u and v=v' z, where z consists solely of free S-tokens. Then
    w' z = z u v' z = z w.
If z is nonempty, the left source factorization starts with the high word w', while the right starts with a free singleton, contradiction to UD. If z is empty the two words coincide. The reverse orientation gives the same conclusion. This proves injectivity across ALL types and lengths, not merely within one layer. Counting possible first H tokens proves A. To attain the bound take all H-first words of the given type: they have equal token length, are prefix-incomparable, and avoid S.

For (i), strict growth of a positive grading along proper prefix extensions forbids proper output prefixes; equality of outputs is ruled out by injectivity. For (ii), a proper prefix relation between token words strictly increases their count vector in componentwise order, impossible for an antichain. In both cases each output begins in H, so it avoids S.

For (iii), process high types in decreasing total token length. For a given beta, a previously selected strictly longer high output can forbid at most one candidate of type beta: its unique prefix of length k. If its type gamma does not dominate beta it forbids none. Equal-length outputs of different type forbid none; those of the same type forbid only themselves. Thus at most sum_{gamma>beta} n_gamma + j candidates are forbidden before assigning the (j+1)-st member of type beta. The hypothesis guarantees a remaining H-first permutation for every j<n_beta. This gives a prefix antichain in the token alphabet, hence physically, with S fixed. It is not necessary to enumerate all permutations: an implementation can generate the first demand-plus-forbidden candidates in lexicographic order. The finite exact diagnostic uses direct permutation generation at small sizes.

Physical letter counts are sums of the counts in the tokens, so every chosen replacement preserves the original physical Parikh vector, including length and any multiplicative letter weighting. When each source word contains b, every output does also; for N>=K, the new all-a word cannot have a prefix relation with any output. This proves the marker statement. QED.

## 3. Strict scope and boundaries

This strengthens the fixed short-part bifix rotation lane (Agent 16) in the token-aligned setting: S need not be bifix. It complements rather than replaces A35 relative monoid injection and A4/A26/A30 hole-core and rectangle conditions. A62 singleton-skeleton stock domination covers the case of prefix-equivalent projected H-skeletons; the present theorem does not require that property. Example:

    S={ab,bab}, T={ab,bab,baa,bb,aa}
    token letters f=ab, g=bab, x=baa, y=bb, z=aa
    D={f,g,fx,xx} in tokens, i.e. {ab,bab,abbaa,baabaa}.
    P={f,g,xf,xx}, i.e. {ab,bab,baaab,baabaa}.

T is prefix-free; S is not suffix-free since ab is a suffix of bab. Token D is UD: the only nonempty Sardinas-Patterson residual from proper codeword prefixes is x, and comparing x to xx gives x again, never an empty residual. Thus D is physically UD. Its two distinct high token Parikh types are incomparable (f+x versus 2x), although their literal lengths are 5 and 6, their parsed hole cores x and xx are comparable, and their projected skeleton set {x,xx} is not commutatively prefix-equivalent. D is not prefix-free and has mixed slopes and ranks. The displayed P fixes S, has identical per-word letter counts, and leaves a^N available for every N>=6.

The rotation alone does not solve comparable types: {a,ab,babb} is UD (nonempty residual closure {b,abb}), but its normalized set {a,ba,babb} is not prefix-free because ba prefixes babb. Condition (iii) is sufficient, not claimed necessary. More importantly the argument requires exact alignment in T*: a partial token at the right boundary can obstruct the cancellation into free singleton products. A16's nonbifix necklace obstruction is not contradicted. No arbitrary-prefix-subcode capacity theorem with partial final tokens is asserted.

## 4. Verification

[RelativeAligned70.lean](../sims/RelativeAligned70.lean), blob 697ad51c5ff218ac7f906970ce1b85e84c5246bc, was checked locally using the uploaded Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
    lean --error=hasSorry -DwarningAsError=true RelativeAligned70.lean
Eight named declarations audited; only propext, Classical.choice, Quot.sound are used. The file verifies literal UD collision, norm injectivity and permutations, rare first token, grade and count-antichain prefix exclusion, prefix reflection under nonempty prefix-free token encoding and the physical graded theorem. The finite counting and descending dominance argument above are ordinary analytic proofs, not fully Lean-formalized.

[relative_aligned70.py](../sims/relative_aligned70.py), blob cada4eb7bea66e5709729c5f5c003b946ff4b24e, uses exact Sardinas-Patterson and literal prefix checks: exhaustive binary dictionaries with free singleton a and up to three other words of length <=4, then 5000 seeded arbitrary token-alphabet UD diagnostics. Results: 6056 UD sets; 1177 equal-grade cases; 1604 antichain cases; 2309 dominance successes including 705 varying-grade cases with comparable distinct types; physical example and scope counterexample PASS. This is diagnostic, not the proof.

## 5. Remaining obligations

The exact aligned condition removes a variable-slope, small-orbit structural class from the joint-cardinality question. The decisive unresolved issue is how to control partial-final-token and densely comparable high types without fixing a favorable token alphabet, and how to combine their short cost with cheap marker reserve under arbitrary UD constraints. General weighted feasibility for odd profiles and the unrestricted linear bound are separate open questions. No new verified original-problem count.
