# Iterated gap expansion: covered-gap rank and two-sided uniform effective rank

Agent 26, 2026-12-12. New author-level structural extension of the one-sided gap expansion theorem. Independent review and scoped external priority pending; no new original-problem count.

## Statement

Let C be a finite UD code over disjoint finite alphabets S and T. Every s in S is a singleton codeword and every other codeword begins in T. Write each nonfree word uniquely as

w = t_1 g_1 ... t_r g_r,  t_i in T, g_i in S*.

For t in T let M_t = {m in S*: t m in C}; call a gap (t,g) **covered** if some m in M_t is a prefix of g. Define the uncovered rank e(w) to be the number of its uncovered gaps, including the final one. A terminal gap is stable if either covered or prefix-incomparable with every m in M_t (both prefix directions are excluded in the latter case).

Every condition below suffices for exact Parikh/size-preserving prefix replacement of C, with no bound on total word length, alphabet size, or original rare rank r:

* Left criterion: for every nonmonomer word (r>=2), its first gap is uncovered and e(w)<=4.
* Right criterion: for every nonmonomer word, its final gap is prefix-incomparable with every member of its M_t and e(w)<=4.
* Uniform criterion: all nonmonomer words have the same positive uncovered rank e (arbitrarily large), and all their final gaps are stable. No common orientation is required.

The first two use the prior A62 depth-four theorem via A26's one-sided transfer; the uniform criterion is independent of that finite computation.

## Proof

Use the previously established [one-sided gap expansion](one-sided-gap-expansion-agent26.md). The alphabet Z is all pairs (t,g), t in T, g in S*. The infinite code E comprises the encodings of w x for w in C outside S and x in S*. Its literal expansion into C-factorizations gives UD. Each pair (w,x) contributes exactly once (UD and rare-start grouping), so the Parikh stock identity is

R_C = R_E evaluated at z_(t,g) = y_t times x^Parikh(g).

Precisely the singleton words of E are the covered gap symbols: the expansion has length one iff its source word is t m, and the final free suffix extends m. Regard every such symbol as free in a second stage.

Fix a target original type alpha with rare degree r_alpha>0. Restrict Z to symbols whose original type is componentwise <=alpha, and E to words on these symbols of length <=r_alpha. Denote the finite alphabet and finite UD code by Z_alpha and E_alpha. All singleton E words belonging to Z_alpha occur in E_alpha. The coefficient of alpha in the substituted R_E is exactly the corresponding coefficient of substituted R_(E_alpha): any omitted symbol exceeds alpha in some component and every longer omitted word has too many rare occurrences. This follows directly by expanding the denominator as a geometric series; coefficients are locally finite. If r_alpha=0, R_C has the constant pure-free component 1.

A length>=2 E word from w is (t_1,g_1)...(t_(r-1),g_(r-1))(t_r,g_r x). Coveredness is unchanged on fixed internal gaps and cannot be lost by extending the final gap. Hence its rare degree with respect to the second-stage singleton set is <=e(w). A final gap prefix-incomparable with every monomer tail stays uncovered under *all* extensions: if a monomer tail prefixes g_r x, then it and g_r are both prefixes of the same word and therefore comparable, a contradiction. A stable terminal gap therefore preserves e(w) exactly.

Under the left criterion, all nonsingleton E_alpha words start with a second-stage rare letter and have rare degree <=4. Under the right criterion, all end with one and have the same degree bound. Apply the prior one-sided arbitrary-padding rank-four theorem (reverse words for the right criterion; reversal preserves UD and Parikh polynomial). Every coefficient of R_(E_alpha) is nonnegative.

For the uniform criterion we use the elementary fixed-rare-count rectangle argument, recalled here independently of A62's depth-four computation. In any finite UD code with free singleton alphabet F, assume every other word has exactly k>0 letters outside F. Trim each such word to its core c from the first to the last rare letter, leaving free exteriors U,V. The distinct cores form a prefix antichain: a strict extension ending rare contains strictly more rare letters. For fixed c, distinct exterior pairs (reverse(U),V) are prefix-separated in at least one coordinate. Otherwise their left exteriors are suffix-comparable and their right exteriors prefix-comparable; free singleton padding aligns both codewords to an identical concatenation with different rare-containing codewords, violating UD. Pack these separated pairs into a prefix antichain preserving their combined letter multiset: in a nonsingleton rectangle family at least one coordinate is nonempty for every pair (otherwise two pairs overlap in both coordinates), partition on its first symbol and recurse. Singleton family is packed by concatenating its two coordinates. Distinct branches start with distinct symbols, and prefix comparability in both coordinates cannot be introduced within a branch. Thus each packed word appended to c has the correct Parikh type and is incomparable with all other leaves. Reinsert free singleton words. This proves exact Parikh/size preservation and hence stock positivity for fixed positive rare count, with arbitrary finite alphabet and k. Apply it to E_alpha, since every final gap is stable and all nonsingleton words have rare degree e. This also covers nonempty free exteriors on *both* sides, unlike the two orientation criteria.

In every case, R_C at alpha is a finite sum of nonnegative coefficients of R_(E_alpha) under monomial substitution. All alpha are therefore nonnegative. The exact stock criterion (expand available prefixes, subtract the required histogram at each type) constructs a finite prefix code with the same Parikh histogram, and hence same number of words, as C. QED.

The proof can be iterated: at a fixed target type take any finite projected E_alpha and a free singleton subset; if its nonfree words share one orientation, repeat the gap expansion. Termination for any finite chain ending in a stock-positive class is sufficient, not an assertion that all UD codes admit such a chain. One may reverse the entire current code between stages, since its stock is unchanged. This provides a target-specific certificate rather than a universal decision by the one-sided conditions.

## Unbounded nonprefix family; both second-stage orientations fail

Fix integers r>=1,s>=2. Let D0={A, A^r B^s A^r, B A^(2r) B^(s-1)}. This code is UD: grouping rare B occurrences into successive blocks of s fixes the rare-containing factor sequence, because the two distinct inner cores B^s and B A^(2r) B^(s-1) distinguish the factor at each position. The prescribed free exteriors then uniquely determine the number of singleton A factors at every boundary. All-A strings are also unambiguous.

Replace A by ha, B by hba, and add singleton a,b to obtain C. To see UD directly, remove initial free singleton factors and split the remainder at each h into (h,free gap) symbols. The two gap labels a and ba are prefix-incomparable. Any code factor plus trailing singleton padding therefore projects letterwise to the corresponding D0 word, independent of the padding. D0 UD fixes the segmentation and each nonfree source word, which also fixes trailing singleton factors. Initial free prefix is fixed. So C is UD. It is not prefix-free, since ha prefixes the A-leading high word.

Its only monomer is ha. In the gap expansion, exactly gaps starting a are covered. Both high words have uncovered rank s, original rare rank 2r+s, and stable final gaps. One high word starts and ends with covered gaps, so neither common second-stage orientation holds. Nevertheless the uniform criterion applies for arbitrary r,s. The example even allows uncovered rank s>4, beyond both bounded second-stage criteria.

For the full binary spine S(K-1,B0), B0>=2, choose two distinct spine words for a,b, the missing hole h=b^(B0+1), and map the macro words into the prefix dictionary S union {h}. The remaining spine singleton symbols are unused in the nonfree macro words and do not affect UD (cut concatenations at their occurrences). Take K at least the largest resulting word length. Macro prefix replacement expands through the prefix dictionary to binary prefix replacement with exact Parikh vectors, all words avoid a^K, and marker a^N for every N>=K costs exactly one additional leaf. This extends joint exact packing to unbounded parsed-hole counts with mixed original ranks, where the direct rank-four transfer does not apply. This family is not claimed to escape every earlier structural result.

## Evidence and limits

[CoveredGap26.lean](../sims/CoveredGap26.lean): five named audits pass (Lean 4.36.0-rc2 b35cb10, --error=hasSorry -DwarningAsError=true): covered extension, incomparable extension, uncovered-degree monotonicity/equality, and the rare-end prefix comparison lemma. Standard axioms only. The literal UD transfer was separately checked in GapExpand26.lean; monomial substitution and the fixed-rare-count rectangle assembly are analytic, not end-to-end Lean.

[covered_gap26.py](../sims/covered_gap26.py), seed 262752: 1200 UD dictionaries, all raw rank >4 somewhere, 1102 nonprefix, 400 satisfying neither second-stage orientation; 100 finite expanded-code SP tests, 500 exact stock replays through literal length 12, 28 explicit unbounded-family diagnostics. These are diagnostic examples, not the proof. Original unrestricted linear alternative and the general multi-sided gap-stock problem remain open. No original count change.
