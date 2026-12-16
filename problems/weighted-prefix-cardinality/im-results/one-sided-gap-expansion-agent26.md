# One-sided gap expansion: full multi-singleton rank-four transfer

Agent 26, 2026-12-12, #4203. Author-level new reduction, with a direct self-contained rank-two proof. Rank four uses Agent 62's exact finite depth-four theorem, whose independent review is pending. No unrestricted O(n) claim or original-problem count change.

## Statements

Let C be a finite UD code over A=S disjoint union T, containing all letters in S as singleton words. Suppose every codeword not in S begins with a letter of T (or, uniformly, ends with a letter of T, by reversing all words). There is no bound on |S|, |T|, total word length, or free padding.

**Theorem 1 (universal transfer).** If every finite UD code over every finite alphabet has nonnegative Parikh stocks through depth d, then every such one-sided C has nonnegative stocks through rare degree d, meaning total multiplicity in T. Consequently, using the established author-level [depth-four theorem of Agent 62](distinct-stock-depth4-agent62.md), if every C-word has at most four rare occurrences, C has an exact Parikh/size-preserving prefix replacement. For d=2 there is also a self-contained direct proof below, with no restriction on repeated rare symbols or the presence of both orders tu and ut.

**Theorem 2 (tagged extension).** For each rare t choose a finite family L_t of free strings with an exact Parikh prefix replacement (a suffix antichain suffices by reversal). Require that every nonfree source word's initial free exterior is a member of L_t for its first rare letter t, and that immediately before every subsequent rare letter u there is a literal suffix in L_u of that occurrence's preceding free gap. If every source word has rare degree <=d, then the same conclusion holds under the depth-d hypothesis, even with variable and nonempty initial free exteriors. Choose one such suffix deterministically when there are several. Uniform empty exteriors are the special case L_t={empty}.

## 1. Gap expansion and the exact stock identity

Use formal variables x_s for free letters, y_t for rare letters. Put g=sum_(s in S)x_s, G=(1-g)^(-1), Y=sum_(t in T)y_t, F_C the Parikh characteristic polynomial of C, and R_C=(1-F_C)/(1-g-Y). All comparisons are coefficientwise.

Introduce the countable macro alphabet Z=T x S*. A macro letter (t,v) expands literally to t v. Every word beginning in T decomposes uniquely into these gap letters, by putting each run of free letters with its preceding rare letter. Form E by taking every nonfree C-word w and every free tail x in S*, and encoding w x in this macro alphabet.

The map (w,x) to E is injective: an equality of expanded words gives two original C-factorizations, each starting with its nonfree word followed by singleton free factors. UD determines w and x.

E is UD, although it is generally infinite. If two E-factor sequences concatenate to the same macro word, expand literally. On either side each E-factor contributes a C-word beginning in T followed by singleton free factors. The two C-factor sequences must be equal. Group each nonfree factor with all following singleton free factors before the next nonfree factor; this grouping is unique because free singleton factors start in S and all nonfree factors start in T. The grouped blocks determine identical E-factor sequences. No approximation or finite SP bound is involved. [GapExpand26.lean](../sims/GapExpand26.lean) kernel-checks this UD transfer for arbitrary predicates, including infinite E.

Substitute z_(t,v) -> y_t x^v in the macro formal power series. The macro letter sum becomes GY, and the E characteristic series becomes G(F_C-g), by injectivity of (w,x). Therefore

    R_E(z)|substitution = [1-G(F_C-g)]/[1-GY]
                         = (1-F_C)/(1-g-Y) = R_C.

This substitution is coefficientwise well-defined: for a fixed multidegree only finitely many literal free gap strings and rare letters fit, and each macro letter contributes one rare occurrence. For a target rare degree <=d, truncate Z to the finite alphabet of fitting gap letters and E to its words on that alphabet of length <=d. This finite code is UD (subset of E). Its macro stocks through depth d are nonnegative by the hypothesis, and substitution transfers the target coefficient without change. Hence all source stocks of rare degree <=d are nonnegative.

If source demands have rare degree <=d, all higher rare homogeneous components obey R_(r+1)=GY R_r, and positivity propagates. The ordinary stock criterion (expand prefix inventory by one letter and remove the prescribed histogram at each type) constructs an exact finite prefix replacement. This proves Theorem 1. No need to construct a prefix code over an infinite alphabet or choose a limit of prefix codes.

Agent 62's depth-four result uses the distinct-letter polarization and exact residual-state census; the new theorem inherits that dependency for rank three/four. It is not a new verification of that census.

## 2. Direct rank-two gap-swap injection

This proof independently establishes all rare-degree-two stocks with the one-sided hypothesis. For each t let M_t be its monomer tails m for which t m is a C-word. M_t is prefix-free by UD with free singleton factors. Let A_t be the union of m S* over m in M_t, the covered gaps. Its characteristic series is G F_t, where F_t counts free letters of one-rare C-words t m.

For each ordered pair (t,u), a dimer is t g u r, with literal free gap g and tail r. For fixed t,g,u, the r family is prefix-free by the same UD argument. Define occupied slots (t,u,g,f) for f=r x, x in S*, coming from a dimer t g u r. The slot determines the unique dimer and x, so its characteristic series (free variables only, for the pair tu) is G F_tu.

If g is not covered by A_t, retain the slot. Otherwise choose m in M_t prefixing g, and move it to (u,t,f,g). The move always lands on a free first gap: if r were prefix-comparable with n in M_u, then t g u r and (t m) followed by the remaining singleton free gap and (u n) could be padded at the right to the same literal word, violating UD. Therefore r and n are incomparable for all such n, and f=r x is not covered by A_u.

The moved slot cannot have been occupied originally. Indeed if it were, we have D=t g u r and E=u f t s with r prefix f and s prefix g. Write g=m z and f=r x. Then (t m) z E and D x (t m) yield t g u f t s and t g u f t m respectively. The final tails s,m are prefixes of g, hence comparable. Pad the shorter with free singleton factors. The resulting equality contradicts UD because the first factors have one and two rare letters. This proves no retained-moved collision. Moved-moved collisions are excluded by injectivity of the swap involution, retained-retained by identity. This applies also to t=u; a moved slot cannot equal itself because its first and second gaps have opposite covered status.

The injection preserves the full free Parikh vector and unordered rare multiset. For t=u, its capacity is (G-GF_t)G, giving G F_tt <= G^2(1-F_t). For t distinct from u, total capacity in both orders is G^2(2-F_t-F_u), giving G(F_tu+F_ut) <= G^2(2-F_t-F_u). These are precisely nonnegativity of the repeated and distinct rare-degree-two components of R_C. Degree one is G(1-F_t)>=0 by prefix-freeness of M_t, and degree zero is 1. Higher-degree propagation proves the full rank-two theorem. All literal collision and tail-prefix lemmas are kernel checked in [GapSwap26.lean](../sims/GapSwap26.lean), without dependence on the depth-four census.

## 3. Tagged extension and the full spine

For each source word choose the stipulated free suffix l before each occurrence of rare t (for the first occurrence, consume the whole left exterior). Replace that l t by a new symbol (t,l), leaving all other free letters unchanged. Each transformed nonfree word begins in a new rare symbol and has the same number of rare symbols as before. The transformed source is UD: the homomorphism mapping (t,l) to l t and free letters to themselves takes any two equal transformed concatenations to two original concatenations; original UD identifies the original factor lists, and the deterministic source transformation identifies the transformed lists. This argument does not require the homomorphism to be injective outside the chosen code.

Apply Theorem 1 to the transformed source. For each t select an exact Parikh prefix replacement l' for the distinct tags l in L_t. Expand new rare (t,l) into t l' and keep free letters as singleton images. This expansion dictionary is prefix-free: rare t heads distinguish different t, the l' dictionary distinguishes tags of the same t, and no rare head is a free singleton. Homomorphic expansion of a prefix code through a prefix-free nonempty dictionary preserves prefix-freeness. Counts of each original letter and source word cardinality are preserved. Reversal gives the corresponding right-tag result. This proves Theorem 2.

For the full binary spine S(K-1,B) of the previous notes and hole h=b^(B+1), parse every word completely into the prefix-free macro alphabet S union {h}. If every nonspine word begins with h (or ends with h at a macro boundary) and uses at most four h tokens, Theorem 1 gives exact joint size |D|+1 after adding a^N for N>=K. The tagged version permits a family of distinct suffix-incomparable initial S-token exteriors, provided each subsequent h has a matching tag suffix in its preceding S-token gap. Here Parikh preservation of macro symbols implies binary Parikh preservation, and all expanded words avoid a^K because they lie in the prefix dictionary S union {h}. Exact rank-two case is independent of the depth-four computation. These are new mixed-hole-count classes with unbounded literal b-rank; no incomplete terminal token is assumed in this transfer.

## 4. A limitation of circular local counting

One must not infer the full multi-sided rank-two theorem from per-cycle phase counting. For S={a,b,c,d}, T={h}, take the free singleton words plus

    abchd abchdh abhc ah ahbch ahh bcdhah bcdhh
    cdhabh chhda dabhhc dha dhabch hbhcd hchda

This is UD by exact Sardinas-Patterson. For the directed cyclic free order abcd, count each dimer whose free projection is a contiguous cyclic arc once and each monomer of free length l with multiplicity 5-l, for each matching start phase. The total is 21 > 4*5=20. Across all six directed cycles beginning with a, the scores are 21,5,8,5,5,5; hence this is NOT a negative global Parikh stock. The naive per-cycle inequality is false. Also the assertion that a dimer cannot use a gap R X L from a monomer L t R is only valid if its exteriors align (suffix/prefix comparable); arbitrary singleton free padding cannot make incompatible exteriors equal. These are barriers to extending the one-sided proof, not barriers to the original existence question.

## 5. Reproduction and status

Lean 4.36.0-rc2: GapExpand26.lean audits block_flatten_injective, expand_injective, gap_expansion_UD; GapSwap26.lean audits mono_tail_prefix_eq, dimer_tail_prefix_eq, covered_forces_free, swap_collision. All pass --error=hasSorry -DwarningAsError=true, axioms propext, Quot.sound, and Classical.choice only where needed. Formal-series substitution and stock construction are analytic, and rank four depends on A62's separate exact finite proof. [gap_swap26.py](../sims/gap_swap26.py), seed 262441, 2500 actual UD dictionaries (2377 rank-four examples), 1656 same-rare swaps and 3976 distinct-rare swaps, 100 finite expanded-code SP checks and 500 exact stock replays through literal length eight all pass. The per-cycle counterexample is included in the script.

Full multi-sided multiple-free rank-two and arbitrary-rank mixed full-spine cases remain open. The next frontier is a genuinely two-sided gap expansion that encodes boundary-state compatibility without losing coefficientwise stock positivity.
