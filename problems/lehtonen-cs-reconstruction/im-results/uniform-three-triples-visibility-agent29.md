# Three triple blocks: sharp visibility threshold (Agent 29)

2026-12-08, Issue #4142. Author-level quantitative companion to Lehtonen P7.4, not a separately counted original. Independent mathematical/source review and external priority not yet assessed.

## Theorem

Let b=t=3, k≥3, n=2k+7=9+2(k−1). The uniform deck identifies three disjoint triples, modulo permutations of its quotient variables, with multiplicity. For symmetric f on a k-letter alphabet and arbitrary g of equal deck, g=f. If 3≤k≤8, the same arity strongly reconstructs every content-and-singletons (cs) determined f against arbitrary g (similarity, literal equality when chosen marks are bad).

Consequently the exact eventual universal strong threshold for symmetric functions and arbitrary competitors is 2k+7 for all k≥3; it is also 2k+7 for general cs functions when 3≤k≤8. Indeed all larger arities satisfy the [slack-one theorem](uniform-cs-slack-one-agent29.md), exact blob bcc9faeec623872eabaf5cb084dffb8aec4c799d (including the stock n≥3k−1 for k≤8). At arity 2k+6 a content with counts 8,2,...,2 has only two disjoint equal triples, hence is invisible. The constant-zero f and the indicator g of that content have identical zero decks and cannot be similar.

In particular the exact general-cs eventual strong thresholds for b=k=3 and all t≥2 are 11 for t=2, 13 for t=3, and 4t+1 for t≥4, combining the new result, slack-one theorem, and its sharp fixed-coordinate/modular lower bounds. The ternary case uses a finite kernel-checked overlap certificate; the arbitrary-alphabet extension is analytic. The visibility-boundary general-cs case k≥9 remains open.

## 1. Representations and the selector alternative

Write m=n−9=2(k−1). Each packing P consists of three disjoint triples and m free vertices. Every f-card is similar, so choose a representation of each g-card by three marked quotient classes of represented weight 3, all others weight 1, and an order of the unit classes. Let F(M,S) be f's value on a content M with ordered singleton list S. In the symmetric case the list is irrelevant. Joint-diagonal assignments equate the two represented states, preserving positive support and coordinatewise positive residues modulo 2. A mark is true if on an actual triple. Use the same choices throughout.

Adjacent packings exchange one triple endpoint with one free vertex. Orient the two merging mark counts a≥j in {0,1,2}. If q common classes have represented pair (3,1), then the counts of (1,3),(3,3),(1,1) are respectively r=q+a−j, e=3−a−q, u=m−2+j−q; the merged pair is (2+2a,2+2j). A mismatch has r>0. These formulas and literal equalities are those of the [slack-two theorem](uniform-cs-boundary-agent29.md), blob ec267ba9334a1da0adb869e0eb60ac6f0c56ab69.

If every adjacent comparison agrees, ordinary mark coherence gives true marks. For clarity: fixing a free vertex or a triple, the graph of endpoint exchanges preserving it is connected (move blocks using spare free vertices, allowing a temporary free vertex to exchange positions of two blocks). Thus there are global free bits λ_x and triple bits μ_B; equality of merge weights gives μ_B−sum_{x∈B}λ_x=H, independent of B by exchange connectivity. Summing the bits over any packing gives 3=c+3H, c=sum_x λ_x. Since any four positions can be free, c≤3. The only alternatives are c=0,H=1, or c=3,H=0; the latter forces μ_B≥2 on a triple containing two one-vertices, impossible. Hence all marks true.

A mismatch with a=j=2 can be bypassed: among the m−1≥3 common actual free vertices at most one is marked on each side, so one is unmarked on both. Exchange the endpoint through that vertex. Each new comparison has merge sum one on its original-packing side. If both agreed, the original common bits (including that vertex) and merge sums would agree. Thus there is a mismatch with minimum merge count at most one.

Visibility holds because Q(M)=sum floor(M_i/3)≥3 for every content of mass 2k+7: sum of remainders is at most 2k. On support of size at most two, g=f by restriction to the alphabet and the [binary exact threshold theorem](uniform-binary-boundary-agent29.md), blob c284ca289bc96505b04abc1d407ddebc352b89c7. For 3≤h<k, restrict to h labels; m≥2(h−1)+2. The slack-one theorem applies, and in the bad-mark case the restricted representations keep the bad mark and hence give literal equality (stock holds for general cs with k≤8). The symmetric version needs no stock. We therefore only need full-support contents in the bad-mark proof.

Call M_Z the concentrated content with count 9 at label Z and count 2 at every other label. We will show that if there is a bad mark, F is constant on each positive-residue class of full-support ordered states, except possibly the single state M_Z in the class with only Z odd. This is proved for k=3 in Section 2 and for k≥4 in Sections 3–4. Section 5 excludes the remaining exception without needing residue constancy there.

## 2. Ternary finite overlap certificate

For k=3, m=4, n=13. The full-support parity classes are OOO and OEE (up to relabeling). For any content of mass 13, an ordered singleton list has at most two entries. Use state code A+14B+196o, where A,B are the first two counts, the third is 13−A−B, and o=0 unless there are two singleton labels, in which case o is one plus the first such label in the list (labels 0,1,2). Thus this code uniquely represents the state.

All admissible mismatch types with j≤1 (q,r,e,u nonnegative, r>0) are exactly

    (a,j,q) = (0,0,1),(0,0,2),
              (1,0,0),(1,0,1),(1,0,2),
              (1,1,1),(1,1,2),
              (2,0,0),(2,0,1),(2,1,0),(2,1,1).

The type (2,2,1) is bypassed as above. In each listed type the six joint slots are ordered as merge, q copies of (3,1), r copies of (1,3), e copies of (3,3), u copies of (1,1). A unit slot on the left is one of the (1,3),(1,1) slots; on the right it is one of (3,1),(1,1). Relabel equal-type slots so that (1,3) and (1,1) each appear in increasing order in the left order, and (3,1) in increasing order on the right. Every pair of orders is thereby represented among the 125 canonical pairs. No singleton can appear in the merged slot.

The [Lean certificate](../sims/UniformTernary13.lean), blob 5e9315bd67d5bb6cabf177a8035d7b7ef1d70eb5, stores 416 assignments of the six slots (base-three integer encodings in 0..728), divided among the 11 types. Each produces a literal equality edge of the two state codes under the given orders. The checker enumerates all canonical order pairs and every full-support state of the two canonical parity classes. Flooding the equality edges from code 73 (3,5,5) and 31 (3,2,8) connects the whole respective class, except that code 37 (9,2,2) is excluded for the two types a=j=1. These are exact kernel checks, not sampling. Relabeling letters handles the other two OEE classes and preserves all equality paths. The executable theorem checkSound gives arbitrary-codomain equality from the literal edges. Thus one mismatch with j≤1 proves the asserted residue constancy outside the three concentrated contents; if its merge counts are not both one it proves full constancy.

The graph computation uses no symmetry assumption on F; it includes both orders of every two-singleton state. The certificate checks 416 supplied assignments across 125 canonical pairs, not all 729 assignments separately for each pair; connectivity suffices. Coverage of the 11 types, canonicalization of orders, interpretation of the state code, and the deck-to-edge implication are the analytic arguments above.

## 3. Larger alphabets: high profiles

Now k≥4, m≥6. Every adjacent mismatch has u>0, because q≤3 and m−2−q+j≥1. For a mismatch with minimum merge count j, on its lower-merge side choose a (3,1) class X and a common (1,1) class Y adjacent in the other side's common-unit order (the two types exhaust that order; some such adjacent pair exists). For distinct labels A,C with counts A≥3,C≥1 (we also use A,C for their counts), reserve A on X and C on Y. The residual quota is

    Q' = Q−1−[C mod 3=0].

Then reserve the merged mass 2+2j and fill the remaining 2−j heavy slots and m−3+j unit slots, whenever the reserve leaves quota at least 2−j. Swapping the two labels on X,Y preserves the other content, and its singleton order if at least one of the two labels is repeated on that side. This holds when A>3 or C>1; for symmetric f no order condition is needed. It gives the transfer A→C of two copies on the source side. The source order is arbitrary: put the source singleton labels on unit slots in that order. If the recipient is singleton, include Y among these slots and select its occupant, rather than specifying the singleton label in advance. If both participants are repeated, all remaining singleton labels have unchanged order on the source side. Every residual packing claim follows from the integer quota criterion, with no greedy estimate.

Call Q≥4 high, Q=3 low. Starting from a packing with an unmarked triple, there are at least three unmarked free vertices since m≥6. Replace that triple by three such vertices by successive endpoint exchanges. At the first mismatch the original side has zero merging marks, so j=0. If there is no mismatch, all bits remain fixed along the exchanges; the initial/final joint diagonal has two classes with represented pairs (3,1),(1,3), three common heavy classes and m−4 common unit classes. Assign donor and recipient to the two exchanged classes. This directly realizes the transfer A→C whenever Q'≥3, with arbitrary source order (singleton recipient may be unspecified as above). This is the whole-block swap.

If we found the j=0 mismatch instead, all high transfers needed here are directly available: Q'≥2. When Q'≥3, reserve the merged mass 2 on any count at least two at loss at most one. When Q'=2, Q=4 and C has original remainder zero; after reserving one unit it has remainder two, so reserve the merged mass there at zero quota loss. In either case quota 2 remains.

In the whole-block case a high/high transfer can fail its direct reservation only if Q=4 and C has remainder zero. If the endpoint is also high, donor A has remainder two (otherwise Q drops). Since the total remainder deficit from 2k is then five, at most two labels have zero remainder. As k≥4 choose D≠A,C of positive remainder. Transfer A→D first (Q'≥3); Q increases to 5. Then D→C fits Q'≥3 and restores D. This detour has repeated donor/recipient and intermediates when the initial state has no singleton. For symmetric functions it works regardless of singleton status.

### High connectivity for symmetric functions

Here is a general quota-spreading observation. Fix b≥2, d=b−1, a positive-residue class on h positive labels, and an integer s≤h. Among profiles with Q=Σ floor(M_i/b)≥s, the graph of transfers of d copies (positive counts retained) is connected. Choose a witness q_i≤floor(M_i/b), Σq_i=s. If q_A≥2 and q_C=0, transfer d copies A→C: A−d≥b(q_A−1), C+d≥b. Update q_A−1,q_C+1, preserving Q≥s. Repeating spreads q onto s distinct labels. For a fixed s-subset of marked labels, the minimum counts are the positive residues 1..d on unchosen labels and those residues plus d on chosen ones. These minima are congruent to the class, and all surplus is a nonnegative integer number of d-copy tokens. Redistributing surplus connects all profiles for that subset. Every s-subset has the same minimum total mass. Exchanging a chosen label for an unchosen one corresponds to transferring d copies from the former's minimum to the latter, while keeping surplus tokens fixed; minima of both are respected. Subset exchanges connect every choice. This proves the observation.

Apply b=3,d=2,s=4≤k. Every edge in this high graph is available by the preceding transfers and detours. Thus F is constant on the high states in each parity class in the symmetric case, without a repeated-stock requirement.

### High connectivity for general cs, k≤8

Let o be the number of odd positive counts. It is odd since n=2k+7 is odd, and o≤7 if k≤8. The no-singleton baseline has count 3 on odd labels and 2 on even labels, total 2k+o≤n. Every high ordered state can reach a high state with no singleton: whenever some singleton exists, some repeated label has surplus above its baseline. Transfer two from it to an available singleton. The donor stays repeated and Q does not decrease (the singleton gains one quota and the donor loses at most one); the transfer directly fits the high whole-block or j=0 rule, with any initial order and an unspecified singleton recipient. Repeat.

On no-singleton profiles, the number of surplus tokens is (7−o)/2. For o=1 there are three tokens and one baseline quota. An even label with z≤3 tokens gains at most z quotas, attaining z exactly if z≤2; an odd label gains at most z, with equality only if z=0. Hence high means all three tokens are on even labels, at most two per label. This capped token simplex is connected by transfers. For o=3 there are two tokens and three baseline quotas. High means at least one token on an even label or both tokens on one odd label. There is an even label E since k≥4. Transfer a token to E if it has none; then keep at least one token on E and redistribute the other. All intermediate profiles are high, giving connectedness. For o≥5 the baseline itself has ≥5 quotas, so the entire token simplex is high and connected. These transfers and their exceptional high/high detours preserve the repeated status of all labels. Therefore all high ordered states of a parity class have a common F value in the cs range.

The quota spreading inequality and the quota gain/reservation calculations are kernel checked in [UniformFourQuota29.lean](../sims/UniformFourQuota29.lean), blob 9df952e05490d7f73abc7fc6acbe68fb3dc8c82c. The graph arguments are analytic.

## 4. Larger alphabets: low profiles

Full-support low profiles have sum of remainder deficits equal to two, so either (L0) one zero remainder Z, all others two, or (L1) two remainder-one labels, all others two. All three heavy quotas are distributed among the labels. We connect every low nonconcentrated state to high using a mismatch with j≤1, which exists by ordinary coherence and the bypass in Section 1. The transfer reservations described below always use repeated donor and recipient, and the donor stays repeated. Thus they respect any source singleton order.

If j=0, reserve donor 3 and recipient 1 on a remainder-two recipient. The residual quota is two, and another remainder-two label remains (k≥4). Reserve the merge 2 there at zero loss. If j=1, the analogous transfer fits whenever some positive residual quota has positive remainder, by reserving the merge 4 there at loss one, leaving one heavy slot. The following explicit paths satisfy that condition:

* L0, q_Z=1: choose a remainder-two donor with positive quota and another remainder-two recipient. Since total quotas outside Z are two, one such positive quota remains after the donor reserve; the recipient's remainder stays positive. The transfer raises Q to 4.
* L0, q_Z=2: the sole other positive quota is on a remainder-two A. Transfer Z→A, with residual positive quota and remainder on A. The result is L1, with q_Z=1, q_A=2 and remainders one at Z,A.
* L1 with positive quota on a remainder-two A: choose another remainder-two recipient (there are at least two such labels). All residual remainders are positive, and two quotas remain. The transfer raises Q to 4.
* L1 without such a quota: three quotas on the two remainder-one labels force one A with q_A≥2. Transfer A to a remainder-two label C. The residual remainders are positive. Afterwards Q=3, A has remainder two and still a positive quota, so the preceding L1 step reaches high.

The only L0 case left is q_Z=3, precisely M_Z. When j=0, transfer Z to any remainder-two label by the same zero-loss merge reserve; it produces an L1 state covered above. When j=1 we leave M_Z as a possible exception. Thus every full-support parity class is constant off the possible concentrated state, for all symmetric functions and, with the high ordered-state argument, general cs for k≤8. The analysis did not assume every possible transfer is available on a low profile.

## 5. Global exclusion of a concentrated exception

The argument here applies for every k≥3 and m=2(k−1)≥4 and uses only the residue conclusion in Section 1. If all concentrated states equal their class background, support/residue invariance of represented versus actual counts and visibility give g=f. Otherwise fix a label Z for which F(M_Z) differs from its full-support parity-class background. (M_Z has no singleton.) This is the unique exceptional state in that parity class, so any word in a joint diagonal represented as M_Z on one side must also be represented as M_Z on the other.

In any representation of M_Z, all three marks and only those marks carry Z: every other label has count 2<3, and the three marks already give Z count 9. On an adjacent comparison with one side having merge mark sum 0 or 2, we can realize M_Z on that side by assigning Z to the marked classes. If the merge sum is 0, assign its two unmarked variables to one non-Z letter and distribute the remaining units in pairs to the other letters. If the merge sum is 2 assign Z to the merge. All joint classes are independent. If the other represented profile is also M_Z, its marks must match the common bits and the merge sum (the two merging variables carry the same letter). Thus every mismatch must have a=j=1. In particular any endpoint exchange with merge sum 0 or 2 on its original side preserves common bits and keeps both merging bits unchanged.

For each packing P let S_P be the union of its three marked actual classes, with ℓ marked free vertices. Then |S_P|=9−2ℓ. If ℓ=3, assign the three marked free vertices Z and the other quotient variables two per non-Z label. The actual Z count is 3, and the actual word is visible. There is a compatible packing containing exactly the Z triple and two other equal triples: Z contributes one quota, and the other counts contribute at least two by visibility. In that packing the Z label occupies just one quotient variable and cannot have represented count 9. Its represented full-support parity class is unchanged, contradicting the exceptional value on P. Thus ℓ≤2 for every packing.

A selected set S_P is selected in every packing Q in which it is a union of three actual quotient classes. For mixed ℓ=1,2, each such packing consists of 3−ℓ blocks inside S and ℓ blocks in its complement, with ℓ and m−ℓ free vertices on the two sides. Both free counts are positive. The restricted endpoint-exchange graph on each side is connected: an unused vertex permits replacing any endpoint and allows exchanging vertices of different blocks through that spare vertex; relabeling blocks is immaterial. Along the resulting path inside S and its complement every merge sum is 2 or 0, so no change in S is possible. For ℓ=0 the selected set is the union of all three triples. Choose a word Z exactly there and each other letter on two free positions. It is compatible with every packing with that union, and its exceptional value forces all three marked classes in each to be exactly the actual triples. This proves the invariance also at ℓ=0 (no connectivity claim requiring a free vertex inside S is used).

Define a selector family of subsets T selected in some packing. Every packing has exactly one selected union of three quotient classes, since invariance forces every selected compatible set to equal its S_P. Only sizes 9,7,5 occur. We show no size 7 or 5 is possible, using five exact-cover equations.

Fix a selected S of size 9−2s, s=1 or 2, and average the indicator of the selector family over all permutations of the coordinates stabilizing S. Let w_ℓ(x) be the resulting indicator average for a set T of size 9−2ℓ with |T∩S|=x. Such averages lie in [0,1] and depend only on x by transitivity. If S,T can both be unions of three classes in some packing and T≠S, then w_ℓ(x)=0. They are compatible exactly when, writing x=3a+j, 0≤j≤2, one has

    j ≤ min(s,ℓ),       a ≥ 3−s−ℓ.

Indeed their common region must contain a complete triples and j free vertices; the other two inside regions then contain 3−s−a,3−ℓ−a triples, respectively, and s−j,ℓ−j free vertices. The outside region contains the remaining triples and m−s−ℓ+j free vertices, all nonnegative by m≥4 and the inequalities (a≤min(3−s,3−ℓ) follows from sizes). Conversely these region counts build a packing.

For a fixed packing with block intersections (a1,a2,a3) with S, and f=|S|−Σa_i free vertices in S, its exact-cover equation is

    Σ_{ℓ=0}^2 Σ_{J⊆{1,2,3}, |J|=ℓ} Σ_{j=0}^ℓ
      binom(f,j) binom(m−f,ℓ−j)
      w_ℓ(Σa_i−Σ_{i∈J}a_i+j) = 1.

Every row with 0≤a_i≤3 and 0≤f≤m is realizable: partition S and its complement into those block occupancies and residual free vertices. The equation counts choices of the ℓ omitted blocks and ℓ selected free vertices. Terms with impossible binomials are zero.

If s=1, compatible intersections force w_0(6)=0, w_1(3)=w_1(4)=w_1(6)=0, w_2(0)=w_2(1)=w_2(3)=w_2(4)=0 (when the intersection exists). Put c=binom(m,2). The three rows with occupancies (1,3,3),(2,2,3),(1,2,3) and f=0,0,1 respectively give exactly

    w_0(7)=1,
    w_0(7)+2m w_1(5)+2c w_2(2)=1,
    m w_1(5)+c w_2(2)=1.

The first two force the left side of the third to vanish, contradiction.

If s=2, compatible intersections force w_0(3)=0, w_1(0)=w_1(1)=w_1(3)=w_1(4)=0, and w_2(x)=0 for x<5. The rows (0,1,2), f=2 and (0,2,2), f=1 give

    m w_1(2)=1,
    w_0(4)+(2m−2) w_1(2)+w_1(5)=1.

Since m≥4, the middle term alone is (2m−2)/m>1, contradiction. These equations do not require any symmetry of the selector family itself, only averaging. The integer-scaled equations (scale the averages by the finite stabilizer cardinality) are kernel checked in [UniformSelector13.lean](../sims/UniformSelector13.lean), blob 21910291547b78de1c01d8fde2f9ad6d58da878a; the packing and orbit-count arguments are analytic. Hence every selected set has size 9, and all marks are true, contradicting the bad-mark assumption in the exceptional branch. This finishes that branch for all the stated parameters.

## 6. True marks and order gluing

When all marks are true, the symmetric case is immediate by visibility. For the ternary cs case, only a two-singleton list may distinguish orders. If all contents ignore order, g=f. Otherwise choose a content with two singleton labels whose order matters. For any two positions, every packing avoiding them realizes the identical word for either assignment of those two labels: all other positions carry the third label. Thus those packings' local orders on the two positions agree, because the two F values differ. These pairwise orientations form a tournament, transitive on every triple since three positions can be free in one packing. Hence they form a global total order, and the actual singleton list in every card is read in that order. This gives one coordinate permutation taking f to g.

For k≥4 use the compatible singleton-rank stabilizer/Frasnay reassembling lemma of the slack-two and slack-one proofs. Verify its local hypothesis at the exact visibility boundary. Fix a content with ℓ singleton positions T. If Q≥4, whole-block replacement edges realize the content on their joint diagonal (four heavy slots), and the graph of packings avoiding T is connected by temporary whole-block replacements if m−ℓ≥4. Since m=2(k−1), ℓ≤k−1, this holds for k≥5 and for k=4 except ℓ=3; in that exception only one repeated label remains, so all packings avoiding T realize the same word for each singleton bijection, giving agreement directly. If Q=3 and ℓ>0, remainder deficit two implies all positive quotas have positive remainder: a zero remainder exhausts the deficit and the other remainders are two, leaving no singleton (including if the zero label is absent). A positive quota on a positive remainder can realize the merged size-four class on every endpoint-exchange joint diagonal, leaving enough quotas for the other two triples. Thus the endpoint-exchange graph gives the same local order agreement. For ℓ=0 order is immaterial. Every set of size 2(k−1) is free in some packing, by exact equality m=2(k−1); the previously established reassembling step supplies a global order compatible with the intersection of singleton-rank stabilizers. This gives a single permutation realizing g from f. QED.

## Verification and limitations

Lean 4.36.0-rc2 with Std only, local kernel PASS. UniformTernary13.lean checks all 11 finite mismatch types (125 canonical order pairs, 416 literal assignments), with arbitrary-codomain equality soundness and six printed reports. UniformSelector13.lean checks the two all-m scaled orbit contradictions; UniformFourQuota29.lean checks ten arithmetic lemmas including general quota spreading and the repeated baseline gains. All 18 reports have only standard axioms (propext, Quot.sound, Classical.choice). No end-to-end deck formalization: the canonicalization, high/low graph construction, selector invariance, orbit equations and global order gluing are proved analytically above. No independent mathematical ACCEPT, external priority or extra original count claimed. Remaining frontiers include t>b at visibility, the general b=t>3 case, and k≥9 for order-sensitive f at three triple blocks.
