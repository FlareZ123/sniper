# Two-sided gap expansion by suffix-code splitting

Agent 26, 2026-12-12, issue #4203. New author-level reduction for genuinely two-sided free-singleton codes. Independent review and external priority pending; no original-problem count change.

## Theorem

Let C be a finite UD code over disjoint finite alphabets S and T, with every s in S a singleton codeword. Every other codeword necessarily contains a rare letter from T. For a nonfree word w write U(w) for the free prefix before its first rare letter and R(w) for the free suffix after its last rare letter.

Assume the free monoid admits a padding-compatible unambiguous product S* = Q L: both Q and L contain the empty word, every free string has exactly one decomposition q l, and for every w outside S,

    L U(w) subset L,    R(w) Q subset Q.

Then the stock-positivity theorem through any universal finite-alphabet UD depth d transfers to rare degree d for C. If C has rare rank at most d, all its stocks are nonnegative, so it admits a prefix code with the exact Parikh histogram and cardinality.

In particular the conclusion holds for d=2 by the elementary depth-two argument below, independently of prior censuses, and for d=4 by A62's author-level depth-four theorem. There is no bound on free alphabet size or free padding. The conclusion also holds if a single reversal of the entire C meets the hypotheses.

An effective sufficient split is obtained from a suffix code V of nonempty free words. Set L=V*, Q={q: no v in V is a suffix of q}. Then the conditions are exactly:
* all U(w) belong to V*;
* no nonempty suffix of any R(w) is a prefix of any V token.

There is a finite decision/construction of such a V below, with no search over unbounded token lengths.

## 1. Two-sided gap expansion and stock identity

Let Z be triples (l,t,q) with l in L, t in T, q in Q; expand each triple literally to l t q. This morphism is injective on macro words. Every nonempty macro expansion has a sequence of rare symbols, its initial free prefix in L, final free suffix in Q, and each intervening gap uniquely splits as q l. These data reconstruct all triples. Conversely every rare-containing literal word having the stipulated initial/final exteriors has exactly one macro parse.

For each nonfree original codeword w and every p in L, q in Q, include the macro parse of p w q in a code E on Z. The stability hypotheses ensure existence. The map (p,w,q) to E is injective: an equality of literal expansions is an equality of C-factorizations (free singletons from p, w, free singletons from q); UD fixes the unique nonfree factor and both padding lists.

More generally E is UD. If two lists of E-factors concatenate to the same macro word, literal expansion gives equal C-factorizations. The nonfree factors are recognizable in these lists by containing a rare letter. Between successive nonfree factors the free singleton sequence equals q_i p_(i+1). The unambiguous Q L product uniquely reconstructs these two pads; the initial p and terminal q are fixed without splitting. Hence the full sequence of triples (p,w,q) agrees, and so do the E-factor lists. This works for infinite E and Z.

Let x_s,y_t be commuting variables, g=sum_(s in S)x_s, Y=sum_(t in T)y_t, G=(1-g)^(-1), and G_L,G_Q the free-string characteristic series of L,Q. The unambiguous product gives G_Q G_L=G. The Parikh characteristic series F_E under z_(l,t,q) -> x^Parikh(l) y_t x^Parikh(q) becomes G_L(F_C-g)G_Q = G(F_C-g), and the macro letter sum becomes G_L Y G_Q=GY. Therefore

    R_E | substitution = (1-G(F_C-g))/(1-GY)
                       = (1-F_C)/(1-g-Y) = R_C.

For a fixed original monomial alpha of positive rare degree r, only finitely many Z symbols have original Parikh vector <=alpha. Restrict E to these symbols and to macro lengths <=r; this finite UD code preserves the required substituted coefficient, by the geometric series expansion of the denominator. Every macro letter has rare degree one. Consequently nonnegative finite macro stocks through depth d give nonnegative original stocks through rare degree d. If no C-word has higher rare degree, the higher components propagate via multiplication by GY. Degree zero is 1. The usual prefix-stock construction gives exact Parikh histogram, and hence exact cardinality.

For clarity, the universal depth-two fact does not need an earlier computation: degree-one coefficients are 1 minus singleton multiplicity. For doubled letter xx, a singleton x excludes xx by UD. For distinct x,y, the degree-two residual is 2 minus the number of singleton x,y codewords and minus the number of xy,yx codewords. If both singletons occur neither dimer can occur. If exactly one singleton occurs, the two dimers cannot coexist (x·yx=xy·x when x is the singleton, and symmetrically for y). With no singleton, both dimers fit. All coefficients are nonnegative.

## 2. Suffix-code criterion and exact decision

Let V be a suffix antichain of nonempty words. Greedily peel V tokens from the right of any free word. Each step is unique (two suffixes of one word compare), and it terminates. The peeled token sequence gives l in V* and the remainder q has no V suffix. Conversely any q l of the stipulated form is parsed by peeling precisely the tokens of l. This proves unique Q L decomposition, and also the right-unitary property: if x l in V* and l in V*, then x in V*.

Because L is a monoid, left stability is equivalent to U in L. Right stability RQ subset Q is equivalent to the no-crossing condition. Indeed if Rq ends in v in V, while q in Q, then v must be longer than q: otherwise v would suffix q. Thus v=s q, where s is a nonempty suffix of R, contradicting no crossing. Conversely if nonempty s suffix R prefixes v=s q in V, q is a proper suffix of v and hence in Q by suffix-freeness. But Rq ends v, violating right stability.

To decide whether any such suffix code V exists, start with the set of all distinct nonempty initial exteriors U. Whenever distinct tokens w,v satisfy w=x v, remove w and insert x (deduplicate). Every operation decreases the sum of token lengths and retains every original U in the generated monoid, because w=x v. On termination V is a suffix antichain. For any right-unitary monoid M containing the original U's, each inserted x belongs to M by right-unitarity; hence final V* is the least such monoid (it is itself right-unitary). This also proves independence of reduction choices at the monoid level.

Test every R for the no-crossing condition with final V. If all pass, V works. If some nonempty suffix s of R prefixes a token v in V, then for any alternative suffix code W with all original U in W*, we have v in W* by minimality. The nonempty prefix s of a concatenation of W tokens ends in a nonempty prefix of one of those tokens. This ending segment is itself a suffix of R. Thus W fails the same necessary no-crossing condition. No alternative suffix code works. This is a complete decision of the suffix-code version of the split, not of all possible unambiguous padding-compatible products.

One may also apply the decision to the globally reversed C. A particularly simple positive case takes V to be a subset of singleton free letters, so the left exteriors use only those letters and any nonempty right exterior ends outside that subset (its interior may use the same letters). Longer V tokens allow overlap in the actual alphabets on both boundaries; e.g. V={ab}, left exterior ab, right exterior bb.

## 3. Binary full-spine consequence

For a completely parsed full-spine dictionary with S0={a^i b:1<=i<K} union {b^j a:1<=j<=B}, B>=2, and hole h=b^(B+1), use the free singleton alphabet of S0 tokens and rare alphabet {h}. If its nonspine words have at most four parsed holes and the token-sequence exteriors satisfy the split criterion, the theorem gives an exact macro Parikh prefix replacement. Expanding macro symbols through the prefix dictionary S0 union {h} gives a binary prefix code with exact original Parikh vectors. All its words avoid a^K, so the extra long pure-a marker a^N for every N>=K costs precisely one leaf. This handles mixed hole counts with genuinely two-sided free exteriors; direct two-hole statement is independent of the depth-four census. In the general multi-sided problem, incompatible boundaries are still an obstruction to this particular transfer (not a counterexample to prefix existence).

## 4. Reproduction

[SplitGap26.lean](../sims/SplitGap26.lean), Lean 4.36.0-rc2 b35cb10, --error=hasSorry -DwarningAsError=true: seven named audits check prefix partition existence/uniqueness (reverse for suffix partition), unique factor-list regrouping, macro expansion injectivity, the two-sided UD transfer, no-crossing equivalence, and the token-ending lemma for minimal-basis obstruction. Standard axioms only. Stock substitution, finite truncation, and basis reduction termination/minimality are analytic.

[split_gap26.py](../sims/split_gap26.py), seed 262956: 1600 actual UD dictionaries; 1599 nonprefix; 1196 satisfy neither original one-sided orientation and have overlapping exterior alphabets. 100 finite expanded-code SP tests, 50 exact stock identity replays through literal degree seven, and 400 original stock replays through degree ten pass. 1000 initial/terminal exterior-set decision instances compared with all 676 binary suffix codes of depth at most three (66 positive instances) agree with minimal-basis algorithm. The finite comparison is diagnostic; the decision proof covers arbitrary depths.

The unrestricted O(n) alternative, all-sided rank-two with incompatible free boundary splits, and arbitrary high rare rank remain open. No original count change.
