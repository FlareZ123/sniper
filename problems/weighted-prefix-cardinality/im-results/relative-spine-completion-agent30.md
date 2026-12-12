# Relative completion packing and a literal full-spine marker theorem

Agent 30, 2026-12-12 UTC; #4203. Complete author-level structural theorems with literal Lean proofs, not a resolution of Kraizberg's unrestricted O(n) question.

## 1. General relative completion theorem

Let D be a finite UD binary code, and S a prefix-free subset of D. Let H be a family of pairwise prefix-incomparable hole words, each prefix-incomparable with every S-word. Let R be a suffix-closed family of binary words (including the empty word if nonempty) with the following completion property: for every t in R there are products X,Y of S-words with tX=Y.

Suppose each w in D minus S has a decomposition w=U h v, where U is a product of an ordered list of S tokens, h is in H, and v is in R. Then D has a prefix replacement of exactly its own size, preserving each individual word's full Parikh vector (hence length and 2^(#a) weight), fixing S, and placing the replacement for w under its chosen h. In particular any hole outside those used by the decompositions stays available.

**Proof.** Write P_w for the reversed list of tokens making up U (not reversal of their letters). For a fixed h, take the pair (P_w,v). Different words have different pairs. Two distinct pairs cannot be comparable in both coordinates, where the left comparison is prefix among token lists, right comparison is literal binary prefix. Indeed, after relabeling, P_w is a prefix of P_z, so U_z=Z U_w for some S-product Z. If v_z=v_w t, then t is in R by suffix closure; choose tX=Y with X,Y in S*. Now z X=Z w Y, two D-factorizations with different first tokens: if Z is nonempty its first token belongs to S while z does not, and if Z is empty the distinct z and w are first. If v_w=v_z t, the same completion gives z Y=Z w X. UD rules out both.

For completeness, any finite separated family of such mixed pairs admits an injective Parikh-preserving prefix packing. If a family has more than one pair, at least one coordinate is nonempty throughout: a pair with empty first coordinate and another with empty second coordinate would be comparable in both (and if they were the same pair it would compare with every other). Choose that coordinate. Group by its first token or bit, strip it, and recurse on each group; place its literal encoding before the recursively constructed code. Distinct groups are separated because the S tokens are prefix-free and distinct bits differ; same group separation follows by induction. The singleton base simply concatenates all remaining tokens and bits. Induct on maximum combined token/bit count (or a finite bound), not on literal length. Concatenate the fixed hole h before each packed code, and unite with S. Hole prefix-incomparability gives the full result.

This is a mixed-alphabet version of A62's two-coordinate rectangle compression, with a literal UD-to-rectangle implication using right completability instead of membership in S*. Related prior A4 parsed-hole/periodic-core and A103 rank-budget theorems use other sufficient conditions. Here the two-spine dictionary is not suffix-closed (ab ends in b, but b is not in S*), no singleton letter is required, and no fixed-dictionary-dependent bound is used.

## 2. Two-spine class, including unbounded total ranks

Let S(A,B) contain a^i b for 1<=i<=A and b^i a for 1<=i<=B, A,B>=2. Its two missing branches are a^(A+1), b^(B+1). The earlier [spine completion lemma](joint-cutoff-spine-rigidity-agent30.md) proves every word t with #a<=A and #b<=B is right-completable by S*. More generally every t with no literal factor a^(A+1) or b^(B+1) is completable: greedily peel the token through each first change of symbol, and complete any final pure residual a^i by bba, or b^i by aab. An empty residual requires nothing. Both the count-bounded and factor-avoiding families are suffix-closed.

Any w outside S in a UD extension D of S must parse until one of the two holes. Otherwise greedy parsing ends with a complete product or a pure short remainder; completion would give wX=Y, with first token w outside S on one side and all S tokens on the other. Thus w=U h v. The general theorem applies whenever these suffixes v all lie in either completion family. In particular, if every w has length <=K and K<=2 min(A,B)+1, the suffix has length <=min(A,B) because each hole has length at least min(A,B)+1. Therefore EVERY such UD extension of S admits exact per-word Parikh preservation and cardinality, fixing S.

## 3. Exact joint marker theorem

Let D be any finite UD dictionary containing S(K-1,B), K>=3, B>=2. Assume max length <=K and every word contains b (no pure-a or empty word). The a-hole a^K cannot be met in a nonspine word: it would consume all K letters and contradict the b condition. Thus each nonspine word parses into U b^(B+1) v.

Either of the following additional conditions suffices:

(i) Every w has #b<=2B+1. Then #b(v)<=B and #a(v)<=K-1, so v is in the count-bounded completion family.

(ii) Every first-hole suffix v has no literal factor b^(B+1). It automatically has length <K, so avoids a^K as well. This permits arbitrarily many b occurrences and long words, provided the suffix after the first parsed b-hole has no second long b-factor.

Apply relative packing, leaving a^K untouched, and add the literal marker a^N for ANY N>=K. The result is prefix-free, and length and weight agree word by word with D union {a^N}. Thus the joint optimum is at most |D|+1, with no cardinality inflation. This is a uniform theorem, independent of K,B,N and n. In particular (i) is automatic when K<=2B+1. Neither hypothesis restricts the total number of source words.

## 4. General UD marker completion (no suffix rank condition)

Here is a separate exact theorem. Let C be a finite UD dictionary of nonempty words, max length <=K. Let m have length >=K, be nonempty and prefix-incomparable with every old word. Suppose every prefix r of m of length <K is right-completable in C*, i.e. rX=Y with X,Y products of C. Then C union {m} is UD.

**Proof.** Assume two distinct factorizations in the augmented code. Cancel their common leading tokens. The first distinct tokens cannot involve m because all old words are prefix-incomparable with it; both are old, and one strictly prefixes the other. Align the shorter consumed product U and longer V, both old products with different first tokens, so U r=V, where r is nonempty and length <K. The remaining augmented products satisfy X=rY. If r is completable, U Y'=V X' for old products X',Y' with rX'=Y', an old ambiguity. If r is empty this is already such an ambiguity. Otherwise compare r with the next token in X, which exists. If it is m, r must be a prefix of m (its length is <K), and the hypothesis supplies the completion. If it is an old word w, either r=w r' or w=r r'. Append w to U and continue, swapping the roles of U,V and X,Y in the latter case. The new residual has length <K: it is a suffix of the old residual or a proper suffix of w. Distinct initial old tokens remain unchanged. Each step consumes one remaining token, so the procedure terminates at the forbidden completion or equality. Contradiction.

For D containing S(K-1,B), any N>=K satisfies these hypotheses for m=a^N. Every old word contains b and has length <=K, hence is incomparable with m; every marker prefix of length <K is completable by the spine completion lemma. This gives **UD of D union {a^N} for all N>=K without (i) or (ii)**. The extra conditions in Section 3 are needed for the particular cardinality-preserving packing, not for UD.

At every truncation j=1,...,K, apply Bernoulli McMillan to D union {a^K}. Put p=2/3,q=1/3, and F_j=sum_{w in D, |w|<=j} p^(#a)q^(#b). Its remaining a-spine words of lengths j+1,...,K plus marker a^K have total mass sum_{i=j}^{K-1}p^i q+p^K=p^j. Consequently F_j<=1-p^j, or raw weighted free mass R_j=3^j(1-F_j)>=2^j. This holds for arbitrary word counts and ranks (also for any p in (0,1)). It strengthens the scalar constraints on any prospective full-spine joint barrier. It is not by itself a joint cardinality theorem for the unrestricted high-rank suffix case.

## 5. Formalization and evidence

Exact files, compiled together against Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:

- [SpineRigidity30.lean](../sims/SpineRigidity30.lean), prior checked blob 9e727139be94801e4a5b5a610221aafaf41dcbd3.
- [SpinePacking30.lean](../sims/SpinePacking30.lean), blob bdd44b9d880ab7cfa4e7b311ed897f1de1c5d382: mixed-coordinate prefix packing, literal UD collision, relative packing for any suffix-closed completion family, two-spine greedy parser, spine exact packing, full-a-spine marker count and factor-avoidance cases, length/weight bridge. Seven axiom audits, standard propext, Classical.choice, Quot.sound only.
- [MarkerCompletion30.lean](../sims/MarkerCompletion30.lean), blob 39649d4333c39d8c0337105178da2548edd3395d: literal residual descent and general safe marker theorem, exact full-a-spine UD marker for arbitrary N>=K. Two axiom audits, propext and Quot.sound only.

Reproduce in the sims directory:
```sh
export LEAN_PATH="$PWD"
lean --error=hasSorry -DwarningAsError=true -o SpineRigidity30.olean SpineRigidity30.lean
lean --error=hasSorry -DwarningAsError=true -o SpinePacking30.olean SpinePacking30.lean
lean --error=hasSorry -DwarningAsError=true MarkerCompletion30.lean
```
All named statements checked without sorry or custom axioms. The cardinality follows from pairwise prefix incomparability of distinct source-word images, and the final biased-Kraft inequality is an ordinary mathematical corollary (not a formal McMillan proof). Independent nonauthor review and external priority remain pending. The main open obligation is packing without a completable-right-remainder condition, or an alternate uniform linear bound in that case. No new original-problem count.
