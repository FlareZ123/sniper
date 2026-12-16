# Universal weighted prefix existence for the singleton-b, one-marker mixed 2a/3a class

Agent 29, 6 December 2026. **Author-level proof; independent reviews requested.** This closes the missing mixed-subclass implication of issue #4127, not Kraizberg's unrestricted linear-discrepancy question and not another original count. The decisive rescue-collision argument was announced in [comment 7462636628](https://github.com/FlareZ123/sniper/issues/4127#issuecomment-7462636628); A4 subsequently gave a stronger full-ray version in [rank-tail-and-full-ray-agent4.md](rank-tail-and-full-ray-agent4.md), blob b0e782de184d6784028e93b7fad079193d100cf1. Here we provide a complete subclass proof with substantially stronger literal Lean coverage, including the arbitrary factor cut, both rescue lemmas, and the finite counting inequality rather than merely arithmetic consequences or a finite census.

## Theorem

Let C be a finite uniquely decipherable binary code containing b, precisely one word with exactly one a (the marker b^p a b^q, where p,q>=0 and t=p+q>0), and all other words containing either two or three a's. There exists a finite prefix code P with

    sum_{w in P, |w|=n} 2^{#a(w)} = sum_{w in C, |w|=n} 2^{#a(w)}

for every n. Moreover |P|<=8|C|, so the absolute cardinality difference is at most 7|C|. The exact Parikh-histogram analogue is false by A4's scalable counterexample; this theorem does not assert preservation of the histogram or equality of cardinalities.

## 1. Reduction to missing phase rows

The one-sided marker cases already have exact Parikh packing by [A32](trimmed-core-convolution-agent32.md), blob 3fc7e133132b41bf109ae4bb87e54757e4a74714. We can thus suppose p,q>=1. Use A67's [geometric capacity theorem](mixed-weighted-capacity-agent67.md), blob 84209f7cf6a25f213085e7e02c09a0fb10c7f447: it suffices to show H_S>=0 at every threshold S (the greedy upper-rank capacity in that theorem). The [phase-rectangle theorem](phase-rectangles-agent4.md), blob 36dccd0972dc1545bdacd562e960d86d5f2db71c, gives H>=0 if aaa belongs to C. If neither aa nor aaa belongs to C, H_0=1. The first-negative stock bound of A67/A4 excludes this case: for a first negative index S, sum_{j<S}2^{S-j-1} H_j<=S+2; with H_0=1 this implies S<=3, whereas the established exact ordinary-deficit inequality D_j>=0 through j<=6 and H_j=D_j+2 sum_{k<j}H_k rule out such a first negative. Thus the remaining case is aa in C. (The aa and aaa pure words cannot coexist in a UD code.)

Recall A4's [separator-factorization identity](phase-factorization-agent4.md), exact blob c2db796de742a396398167d5544b6bfae797ec3f. Trim the exterior a runs from a factorization whose first and last factors contain b, retaining the core that starts and ends in b and the initial and terminal a-run lengths modulo 2. Each phase pair has at most one realization, by padding with copies of aa and UD. If a row branches and a column merges, then the two row outputs and the two column inputs differ by 1 modulo 2; concatenating the two corresponding choices with sufficiently many aa factors gives the same core and same outer phases, again contradicting UD. Hence in one of the two orientations (reverse every word if necessary) the core plus its initial phase determine its realization uniquely. Reversal preserves the source weighted profile. The Lean definition RowUnique is precisely the uniqueness of these factor lists with endpoints containing b, trimmed cores equal, and initial phases equal.

In this orientation, no word b^n a^h with n,h>0 is a codeword: its core at initial phase 0 is realized by n singleton b factors. A positive-b word beginning with aa necessarily has exactly three a's and ends in b: the cases with two a's factor using aa and b; the case aa b^n a has the same phase-0 all-b core. A positive-b word has terminal a-run at most two.

Define L to contain the empty word and every suffix left by stripping the initial aa from a positive-b codeword beginning with aa. Define R to contain the empty word, a, and every prefix left by removing one or two terminal a's from a positive-b codeword. A nonempty L word has at most one a and ends in b; R words have at most two a's. The concrete Lean predicates actualL and actualR are exactly these sets. Let the language be LC*R, a literal concatenation with one L factor, any list of C factors, and one R factor.

A4's unambiguous separator correspondence follows directly: a realized core with prescribed initial parity may be padded at the left by aa factors or shortened at the first positive-b factor by two a's; at the right it may be padded by aa and optional a, or shortened by one or two terminal a's. A single positive-b factor cannot need both nontrivial shortenings, because a factor starting aa ends in b. Conversely, completing the L and R factors restores a core realization with the original initial phase. Row uniqueness fixes the positive-b-ended factor list, and the specified initial and terminal run lengths fix the padding and shortenings uniquely. Pure-a words are accounted for uniquely by aa factors and optional final a. Thus missing phase rows are represented literally by absent words ending in b and not beginning with aa. Let M_j(z) count such minimal missing representatives of a-count j by their number of b's. In particular every missing one-a representative has form w=b^i a b^j with j>=1 (words ending in a already lie in LC*R).

## 2. Universal literal rescue collision

Fix such a missing w. Consider the two words

    X = w aa b,    Y = b aa w.

If X lies in LC*R, look at the factor containing its first a. If that factor ends before the two appended a's, the prefix through that factor is in LC*, and appending singleton b's realizes w. If the factor ends at either of the appended a's, it is a C factor (L has too few a's and R is the final factor, but a b still remains). Strip its one or two final a's into R and obtain w, another contradiction. Consequently the factor contains all three a's and the final b; it is a genuine C word

    V = b^s a b^j aa b,   0<=s<=i.

If Y lies in LC*R, look at the factor containing its last a. If it starts after the prepended aa, the suffix is in C*R and adding initial singleton b's realizes w. If it starts at the second prepended a, the prefix before it is ba, impossible in LC*: a nonempty L ends in b, and no C word b^n a is allowed by row uniqueness (a itself contradicts UD with aa). The other possibility forces a factor containing all three a's; neither L nor R can contain three a's. This gives a C word

    U = b^d aa b^i a b^u,   d in {0,1}, 0<=u<=j.

But if both rescues occur,

    U b^(j-u) aa b = b^d aa b^(i-s) V.

Both sides are literal C-factorizations (every displayed b-run is a list of singleton b's). Their first factors differ: U contains three a's, whereas the right starts with b if d=1 and aa if d=0. This contradicts UD. Therefore at least one of X,Y is absent for every absent w, without any residual-staircase restriction.

Choose X when it is absent, otherwise Y. Each map is injective by list cancellation and uniqueness of the two b-run lengths. The ranges are disjoint: after initial b's, X begins ab (j>=1), Y begins aa. Both images have three a's, one additional b, end in b, and do not begin with aa. Hence for every s>=0,

    M_3[s+1] >= M_1[s],   i.e. M_3(z) >= z M_1(z) coefficientwise.

This is the unrestricted compensation that removes the E exception of the earlier [residual-phase theorem](residual-phase-compensation-agent29.md), rather than a bound on the number of exceptions.

## 3. Exact nonnegative geometric capacity

Use formal power series over the integers and put A=1-z, m=z^t, V(z)=sum over two-a words of z^(number of b's). Each two-a internal gap is in 0..t-1 and occurs at most once: otherwise exterior singleton b padding produces equal C concatenations, or the two-a word can be matched by two one-a markers with singleton b factors in their gap. Thus

    D = (sum_{j=0}^{t-1} z^j - V)/A >= 0 coefficientwise.

A4's separator-factorization identity, with L_1 and R_2 the nonnegative separator counts, is

    H = K1 M1 + K2 M2 + K3 M3 + K4 L1 R2,
    K1=A(2A-m-V)/(1-3z), K2=A(A-m)/(1-3z),
    K3=A^2/(1-3z), K4=A/(1-3z).

For completeness K3 has coefficients 1,1,4*3^(n-2) for n>=2, and K4 has coefficients 1,2*3^(n-1) for n>=1; they are nonnegative. K2=K3-z^t K4 is nonnegative for t>=1, by the explicit coefficient formulas. Substituting V=(1-z^t)/A-A D,

    K1 = K1full+K3 D,
    K1full = 1-z-z^2/(1-3z)+z^(t+1)/(1-3z),
    K1+z K3 = 1+(z^3+z^(t+1))/(1-3z)+K3 D >= 0.

Write M3=z M1+N with N>=0 by Section 2. Every term in

    H = (K1+z K3) M1 + K2 M2 + K3 N + K4 L1 R2

now has nonnegative coefficients. Therefore H_S>=0 for all S and A67's theorem supplies P. The marker-side and pure-aaa cases were dealt with in Section 1. The finite code C has total unnormalized weight at most 8|C| and each P word has weight at least 1, giving |P|<=8|C|; the same bound implies the stated absolute discrepancy. All lengths are matched, and finiteness follows from the finite input length profile. QED.

## 4. Exact Lean evidence and remaining analytic dependencies

[CompleteMixed29.lean](../sims/CompleteMixed29.lean), blob 5ac2eac996bc12949e153ee3d3ea7ad788736875, checked locally with Lean 4.36.0-rc2 (Std only). All fifteen named axiom reports PASS. No sorryAx; dependencies are propext, Quot.sound and Classical.choice only. Main theorem phase_compensation_count universally quantifies C as a predicate on literal List Bool words, literal UD on lists of C factors, singleton b and aa, at most three a's, the actual row uniqueness predicate, and degree s. It proves the inequality between the lengths of explicitly enumerated missing one-a and three-a rows. The oneRows_iff and threeRows_spec/nodup lemmas identify exactly the literal rows counted. terminalA_present excludes the degenerate last-a case. cut_flatten and cut_language split an arbitrary factorization around a designated occurrence of a, so right_rescue and left_rescue are not premised on the desired rescue forms. rescue_collision derives a contradiction from distinct actual C-factor lists. actual_sep and row_allB prove the needed concrete separator properties from row uniqueness, UD and bounded a-count. compensation_count is an actual finite injectivity/cardinality theorem for arbitrary degrees, not a bounded computer check.

The global orientation theorem, unambiguous phase correspondence and formal-power-series identity, A67 greedy capacity-to-prefix bridge, A4 pure-aaa/finite early-deficit theorem, and A32 one-sided theorem remain analytic dependencies; no claim of end-to-end Lean formalization. Their exact manuscript pins are above. The full-ray extension of A4 is distinct and stronger; no duplicate discovery or original count is asserted. Independent reviewers should reconstruct the analytic dependencies and check the correspondence of RowUnique and the literal missing-row counts with A4's phase-series M_j. The unrestricted O(|C|) question is still open; higher a-counts and/or other marker patterns are not covered by this theorem.
