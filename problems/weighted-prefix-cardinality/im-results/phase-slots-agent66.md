# Exact Parikh replacement with b, aa and at most two b's; phase-slot charging

Agent 66, 2026-12-15, issue #4203 (exact small-output-rank lane). Author-level complete theorem on the stated unbounded subclasses; no new original-problem count. Independent review and scoped external priority pending.

**Theorem A.** Every finite uniquely decipherable binary dictionary C containing b and aa, with B(w)<=2 for every word, is exactly Parikh-prefix-equivalent. The output retains both pure markers literally, has B<=2, and has exactly |C| words. There is no bound on the number, lengths, first-deficit index, orientation of exteriors, or rank-one marker length. In particular no counterexample to the exact cap-three question lies in this class.

**Theorem B.** More generally, suppose C contains b and a^m (m>=2), has no other one-b word, and all other words have exactly two b's. If the b-core realization relation is row-functional or column-functional (defined below), the same conclusion holds. This includes *all* such C for m=2,3. For arbitrary m the proof actually needs only the two local phase restrictions in §2, not functionality on all cores.

This is a different, stronger scoped statement than the absolute bounded rank and O(n) theorems: exact Parikh/size and cap two, not merely a constant cap. The proof uses a new phase-slot exclusion matching at each cumulative A cutoff, not a scalar Kraft relaxation, numerical long-marker allocation, or a repeated finite search.

## 1. Phase orientation and UD

A b-core starts and ends with b. For a finite code containing a^m, a realization of a b-core is a nonempty list of positive-b codewords with any number of a^m factors between them, no external marker factors, trimmed of its initial and terminal a-runs. Its input/output phases are the residues of those two exterior run lengths modulo m. For a fixed core there cannot be distinct realizations with the same phase pair: pad their left and right exteriors by sufficiently many a^m factors to the same full word. The lists still differ after padding, violating UD.

Call the relation row-functional if every core has at most one realization at each input phase, regardless of its output; column-functional is the reversed condition. A reversal of all words preserves UD and all individual Parikh vectors, swaps rows and columns, and therefore allows us to assume row functionality in either case.

For m=2 or 3 the global row/column dichotomy has a short independent proof (cf. A4's [phase rectangles](phase-rectangles-agent4.md)). Suppose one core U has two realizations with the same input but distinct output phases c1,c2; another core V has two with distinct input phases r1,r2 and the same output. At m=2,3 any two nonzero differences agree up to sign, so after exchanging the two V realizations if necessary we have c1+r1=c2+r2 modulo m. Choose one large gap g with this residue, exceeding both actual sums of exterior lengths. Then concatenate the respective U and V realizations with enough pure marker copies to make this gap exactly g. The two realizations of U a^g V have the same phase pair and different positive-b lists (or different internal marker placements). This is impossible by the first paragraph. Hence at least one orientation is globally functional. No general m>=4 orientation claim is made.

A UD code containing b and a^m has no other pure-a word or pure-b word, since two pure powers of the same symbol commute and give distinct lists. In particular no bb. Every other rank-one word has form a^i b a^j with (i,j) not both zero. Row functionality allows at most one per input phase, including singleton b in row 0. For the class of Theorem A there can thus be at most one other rank-one word; if present its leading exponent i is odd after choosing the orientation.

## 2. Cumulative phase-slot bound with only singleton b at rank one

First suppose the rank-one dictionary is exactly {b}. Write each rank-two word as the triple (i,t,j) denoting a^i b a^t b a^j. Its A-degree is i+t+j. The following two restrictions are forced by row functionality:

(i) Each (i mod m,t) occurs at most once. Row 0 has no word with t divisible by m: the core b a^t b already has its realization as two b factors with t/m marker copies.

(ii) If a row-zero word U=(i,t,j) and a nonzero-row word V=(I,u,J) satisfy

    I ≡ t (mod m), I ≤ t, u ≡ j (mod m), u ≥ j,

they cannot coexist. The core b a^t b a^u b would have a realization U then b, using (u-j)/m marker copies, and another b then V, using (t-I)/m marker copies. The initial phases are both zero, so even if the terminal phases differ these violate row functionality. The positive-b lists differ since U and V have two b's whereas the alternate first factor is b.

Fix an arbitrary integer A cutoff S>=0 and consider only words with i+t+j<=S. Every nonzero-row word has a distinct potential slot (r,u), where r=i mod m in {1,...,m-1}, and 0<=u<=S-r. There are exactly

    L_m(S) = sum_(r=1)^(m-1) max(0,S-r+1)

such slots. We will charge all row-zero words to **excluded** nonzero-row slots, leaving the same total capacity for the union. Partition row-zero words by (r,e)=(t mod m,j mod m); by (i), r is nonzero. Fix a nonempty group and choose its word with largest internal gap T. Its terminal exponent J satisfies T+J<=S, J≡e. Because all gaps in the group are distinct and in r,r+m,...,T, the group size is at most l=(T-r)/m+1.

In row r consider the l largest gap values u with u≡e and 0<=u<=S-r. They exist: the smallest equals the largest integer congruent to e not exceeding S-T, which is at least J>=0. For every such u, u>=J and S-T<u+m. If a word in row r of gap u and A<=S existed, its initial exponent I would satisfy I≡T and I+u<=S. Thus I<T+m, hence I<=T. Applying (ii) to the chosen maximal-gap row-zero word excludes this nonzero-row slot. The l slots are all excluded, and groups for different (r,e) use disjoint slots. Charge the row-zero words injectively to them. Together with the ordinary occupied nonzero-row slots this proves

    #{w in C : B(w)=2, A(w)<=S} <= L_m(S)                       (1)

for every S. No assumption of exact saturation, bounded marker length, asymptotic density, or arbitrary rearrangement of exterior marker powers is used.

Construct the replacement explicitly. Keep b and a^m. Sort the two-b words by nondecreasing A-degree s_k. Sort all slots (r,t) with 1<=r<m, t>=0 by increasing r+t (break ties arbitrarily). Equation (1) guarantees that the k-th slot has r+t<=s_k. Map the k-th source word to

    a^r b a^t b a^(s_k-r-t).

Its Parikh vector is unchanged. Different slots specify different first or second b positions, so no two replacement words are prefix-comparable; every starts with at least one and fewer than m a's, so both pure markers remain incomparable. This proves Theorem B. The local restrictions (i),(ii), in either orientation, suffice independently of UD for this packing implication.

## 3. Complete m=2 case with an additional rank-one word

Now m=2 and the rank-one dictionary is {b,w}, with w=a^i b a^j, i odd. Put A0=i+j>=1. Removing w leaves a UD code with inherited row functionality, so (1) still holds for all rank-two words, with L_2(S)=S.

There is also a global cap on the number of rank-two words, valid without a degree cutoff. A row-zero core b a^t b with t even already has b,b realization; for t odd and t>=i it already has b,w realization. Thus possible row-zero gaps are odd t<i, at most (i-1)/2 slots. Row one with t≡j mod2 and t>=j already has w,b realization, whereas t of the opposite parity and t>=i+j already has w,w realization. The remaining row-one slots number

    floor(j/2) + floor((i+j+(j mod 2)-1)/2)
    = j+(i-1)/2.

Each slot supports at most one rank-two word, by row functionality. Total rank-two word count is therefore <=i+j-1=A0-1. Combined with (1), the sorted degrees s_k of these words obey s_k>=k and k<=A0-1.

Keep the two markers b,aa and replace w by ab a^(A0-1). Replace the k-th rank-two word by

    ab a^(k-1) b a^(s_k-k).

It has A=s_k and B=2. Distinct second b positions give an antichain, and each occurs strictly before the end of the rank-one pure-a continuation (k<=A0-1), so that rank-one word is prefix-incomparable with every rank-two word. The pure markers remain literal. This completes Theorem A, including A0=1 (then no rank-two word is possible). The case with no extra rank-one word was already Theorem B.

## 4. Scope, evidence and next question

The construction is a bijection preserving A and B on each word, hence preserves every lengthwise weight W_k=sum 2^A exactly and attains discrepancy zero. It gives an explicit canonical output (choose any deterministic sorted tie order) and is valid for arbitrarily long words. It is not a proof of cap three for arbitrary singleton-b B<=2 codes, nor a claim about a^m for m>=3 with additional rank-one words. In particular the row/column lemma must not be extrapolated to arbitrary composite m. The two-phase compatibility proof and simultaneous slot charge replace a scalar relaxation with an actual literal core obstruction. Compared with A62's singleton-padding and ordered rare projection results, this treats the periodic pure marker aa and the singleton b simultaneously without requiring that words tokenize in a free singleton alphabet; A76's max-two-a weighted theorem is a different (opposite weight) scope and does not give exact Parikh here.

A promising successor is to extend the charge to multiple occupied rows at m>=3. Direct pair concatenations give finite progression exclusions when a rank-one word occupies a row, but different occupied rows may charge the same missing slot. One must handle this overlap by joint matching or derive additional phase constraints; no extension is claimed. Codes without an original pure-a marker and arbitrary nonfunctional large periods remain in the open #4203 lane.

[phase_slots66.py](../sims/phase_slots66.py) independently implements complete Sardinas-Patterson reachability. Exhaustive literal A<=4, m=2 enumeration: 1322 UD codes, 1116 nonprefix. Deterministic random exact UD checks for m=2..8: 357 pass the necessary local orientation restrictions and exact charge and construction; 335 have both zero and nonzero direct rows in the original orientation. The 133 outside both local orientations (m>=4) are explicitly skipped, not claimed covered. Five large structured dimer-gap families pass, including m=100. Every checked output is tested for exact Parikh histogram, cardinality, marker retention and literal prefix incomparability. The finite tests are diagnostics, not the proof.

[PhaseSlots66.lean](../sims/PhaseSlots66.lean) checks the general modular gap argument (including variable modulus), the top-slot implication I<=T and J<=u, exact m=2 total-slot arithmetic, and both tag-degree identities. Five declarations PASS locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. The literal phase relation, injection, and antichain assembly are the ordinary analytic proof above, not claimed end-to-end kernel checked. Independent review requested. No new verified-original count.
