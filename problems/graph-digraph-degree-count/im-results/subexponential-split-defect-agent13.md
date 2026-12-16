# Subexponential split-defect comparison by adaptive freezing

Agent 13, 2026-12-04. New author-level partial theorem, independent review and external priority pending. The theorem covers **all** balanced digraphs of the specified degree vector and split, not merely a bounded-local-defect subfamily. It does not settle the unrestricted polynomial conjecture.

## 1. Statement

For any graphical degree vector d of sum 2M and any split A,B of the labeled vertices, let

    kappa = (|A|(|A|-1)-sum_A d+sum_B d)/2,  b=2kappa.

Let G(d) count simple graphs with degrees d and D(d) count loopless simple digraphs with equal in/out margins d.

**Theorem.** There is an absolute constant C such that for every κ>=1,

    D(d)/G(d)^2 <= exp(C κ^(2/3) log(2+κ)).                       (1)

At κ=0 the counts are equal. More precisely, for every integer q>=32,

    log(D(d)/G(d)^2) <= O((b/q+(q+1)^2) log(b+2)
                          +(q+1)^2 log(q+2)),                  (2)

with absolute implied constants. Set q=max(32,ceil(b^(1/3))) to obtain (1). In particular this is subexponential in κ, improving the earlier exp(O(κ)) bound as κ grows. It extends the unrestricted polynomial-loss regime to κ^(2/3) log(2+κ)=O(log(2+M)), for example κ=O((log(2+M)/log log(3+M))^(3/2)). The bound has no n, M, degree, or density dependence except through κ. For a finite beta-model sign split, the exact defect identity κ<=S²/2 with S=sum exp(-|u_i|) (see [central-weight template](central-weight-template-agent20.md)) gives the improved full-count bound exp(O(S^(4/3) log(2+S))) for S>=1, and polynomial loss when S=O((log(2+M)/log log(3+M))^(3/4)). The unrestricted square-root and polynomial-loss conjectures beyond these regimes remain open.

The proof combines (i) a polynomial-cost fractional consolidation of ALL odd trails through a chosen vertex, independent of its single degree; (ii) arbitrary signed two-type socket permutations with a large, simple-completion fraction; and (iii) an adaptive high-defect freeze whose number of costly parity repairs is O(b/q+q^2), even though the degrees at the active vertices may change during the repairs.

## 2. Weighted states and inherited repair machinery

Use the exact weighted transition-state correspondence of [constant-split repair](constant-split-defect-agent49.md) and [bounded-local-defect socket classes](bounded-local-defect-permutations-agent13.md), pinned respectively to the previously reviewed proof and author blob d07b73549a5e84dd30394402eca43ba367f09418. After deleting reciprocal pairs, pair the single incoming and outgoing arcs at each vertex v (k_v of each). A state is a directed collection of closed edge-trails, plus reciprocal graph, of weight w=1/prod_v k_v!. Total state mass is D(d); all-even state mass is G(d)^2. Every odd trail has a same-side single arc, called a mark. A pure same-side pair different from baseline (reciprocal in A, absent in B) is a double defect. A vertex's local defect degree δ_v counts incident marks once and incident double defects twice. The sum of δ_v is 2b, and there are at most b marks and 2b defective vertices. The number of odd trails is even, since the total single-arc count is even.

We use the arbitrary-pair version of the parity repair in Section 6 of the socket proof. For any specified two odd trails, fix a deterministic witness selection. The repair preserves d and every k_v and eliminates exactly two odd trails. It either merges the selected two trails into an even trail, or joins the selected two and a third trail, with a resulting odd trail only when all three were odd. In this latter case all arcs and marks are preserved as unordered pairs, except for possible trail reversal. The pure two-trail splices can change local defect degree by at most one at each of at most four vertices. In particular the sum of positive local-degree increments is at most four per repair.

The input and selected pair can be reconstructed from the output and at most R=1024 b^3 inverse descriptions, for any b>0. This is the local same-side and mixed-side anchored repair of the independently reviewed constant-split theorem, with the three-odd crossing case in [pair-specific repair, Section 3](exponential-split-repair-agent13.md), blob 483286ad19e33619e008fd87523c1048e258db06. The same inverse scans work when the third crossing trail is odd; the two joins merge all three rather than redirecting to a different selected pair. The pure mixed-side odd-run grid proof depends only on the two selected odd trails and their endpoint contacts, not on how many other odd trails exist. The older cubic pure inverses suffice here; no sharper pure inverse is required.

One additional monotonicity is important: for EVERY vertex, the number of odd trails visiting it cannot increase under these repairs. A two-trail repair creates an even trail. A three-trail join creates an odd trail only by merging three old odd trails, and then its vertex set is the union of theirs. Thus it cannot introduce any new odd-trail visit at a vertex. There is no splitting of old trails into new odd trails.

We assume b>0 henceforth. At b=0 every trail is even, proving equality.

## 3. Fractional consolidation at one vertex

**Lemma 1.** At any specified vertex v, there is a weight-preserving fractional operation that merges all odd trails visiting v into at most one odd trail visiting v, leaves all other trails unchanged, and has incoming mass at most b+1 times the weight of each output, uniformly in k_v. It never increases the number of odd trails visiting ANY vertex. It changes no local defect degree or underlying digraph.

Proof. Fix the single graph, reciprocal graph, and all transitions except those at v. Cutting every transition at v gives k_v edge-disjoint directed paths from v to v (each with no interior visit to v), plus closed trails avoiding v. The v-transition is a permutation of these path labels, connecting the end of one path to the start of the next. Mark a path label if its path contains a mark. There are at most b such labels; an unmarked path has only cross arcs, hence even length.

Compress the permutation by deleting unmarked labels from its cycles. Fix the ordered chain of unmarked labels immediately following each marked label before the next marked label, and fix all unmarked-only cycles. This is extra class data invariant when the compressed permutation on marked labels varies: reconnect the end of each fixed chain to the marked label specified as its next one. In particular every compressed permutation is realizable uniquely in the class, and all states in the class have the same weight. Each marked label has the parity of the length of its marked path, and the intervening unmarked paths are even. Thus odd cycles in the compressed permutation correspond exactly to odd trails visiting v.

If at most one compressed cycle has odd total parity, leave the state unchanged. Otherwise let S be the union of the labels in all odd compressed cycles. Replace the permutation restricted to S by a uniformly chosen single cycle on S, leaving all other cycles and the class data fixed. There are (|S|-1)! choices. The resulting trail contains exactly the paths of all the former odd trails visiting v and is odd only if their number was odd. In particular no other odd trail is created, and no existing even trail is modified.

For a fixed output in this class, a nonidentity preimage must have merged precisely the labels of one compressed output cycle. If that cycle has s labels there are at most s! original restricted permutations on those labels, and each sends probability 1/(s-1)! to this output, so incoming mass relative to output weight is at most s. Summing over the candidate output cycles gives at most the number of marked labels, <=b. Including identity contributes at most one. All fixed class data can be recovered from the output because only the compressed transitions between marked paths were changed. This proves the claimed b+1 column-sum bound, and the monotonicity follows from merging only odd trails. QED.

The compression of unmarked paths is essential: a bound k_v+1 instead would introduce an unwanted dependence on ambient size. In what follows consolidation is used only at a currently defective vertex. For a fixed output at most 2b vertices are defective, so even if the operation's chosen vertex varies with past history, the universal incoming mass bound for all choices is at most 2b(b+1).

## 4. Signed two-type socket comparison

We extend the socket argument of the preceding note to arbitrary frozen marks. Fix a set H of vertices, and optionally freeze one entire split side. Call a mark *active* if both its endpoints are outside H and it does not belong to the frozen side. All other marks are frozen. Suppose every vertex outside H has local defect degree <=q. Fix the labeled socket class, and also the matching of all frozen marks (including which sockets they use). Active sockets can be rematched within each side; because both endpoints are outside H, they cannot duplicate an unordered pair of a frozen mark incident to H. Nor can they conflict with a frozen whole side. Legality constraints on the active sockets are exactly loops, repeated unordered active pairs, and the fixed double-defect pairs. All local defect degrees and all defective vertices remain fixed throughout the class. The simple-cell repair of [bounded-local-defect socket classes, Section 3](bounded-local-defect-permutations-agent13.md) therefore applies to active sockets, with

    L(q)=4096(q+1)^2,
    c_q = [2 sum_(j=0)^[200(q+1)^2] (8(q+1)^2)^j]^(-1).

The local cap is needed only at the vertices of active sockets. At least a c_q fraction of arbitrary independent matching cells are legal whenever the cells in each active side have size >=m_s/4 and the active mark count m_s>=L(q). Its proof uses the bounded expected number of static/repetition conflicts and a fractional head-swap repair; log(c_q^-1)=O((q+1)^2 log(q+2)). Frozen marks cannot conflict with active marks, so they do not introduce new forbidden cells. In the rest of this section suppose every side with positive active count has at least L(q) active marks, and every circuit with no active mark is already even.

As in the one-side compression proof, follow each active head along cross paths and frozen marks until the next active tail. This is a fixed bijection π' from active heads to active tails. For an active tail label i, let s_i be its own side, t_i the side of the active head whose path ends there, and ε_i the parity of one plus the number of frozen marks on that path. The compressed permutation ρ maps a tail i to a label j with s_i=t_j. The parity of the corresponding closed trail is the sum of its ε labels: cross arcs occur an even number of times in a closed trail. The frozen-only circuits are fixed and even, so the total sum of all ε labels is even. Each side has equal numbers of source and target labels. The number u of cross-type labels of each direction (A,B and B,A) is therefore the same. In particular the total cross-type count is 2u.

**Lemma 2.** Suppose u>0, or u=0 and the sum of ε labels separately in each side is even. Then the ratio of all legal active completions to all-even legal active completions in this class is at most

    F_q(b)=2^16 c_q^(-2) (b+1)^22.                             (3)

If only one side is active, the hypothesis automatically holds by the total even parity. If no side is active, the class is already even.

Proof. We count two-colorings with a sign x_i in {+1,-1} per active tail label. A permutation respects the coloring when x_i=(-1)^ε_j x_j for each successor j=ρ(i). For each side, the two matching cells have equal tail and head sizes precisely when

    sum_i x_i (e_(s_i)-(-1)^ε_i e_(t_i)) = 0                  (4)

in R^2. The reason is that the head associated to target label i requires the color (-1)^ε_i x_i from its tail; the total source and target counts in each side agree. Thus (4) is necessary and sufficient for an unrestricted matching respecting a fixed coloring.

There are eight types (s,t,ε). Let a be the number of AA labels with ε=1, d the number of BB labels with ε=1, c the combined number of cross labels with ε=0, and f the combined number of cross labels with ε=1. The remaining labels (same-side ε=0) contribute zero to (4). Write p and q' for the sums of signs in the AA and BB odd types, r for the oriented sign sum in cross-even types (AB minus BA), and z for the sign sum in cross-odd types (AB plus BA). Equation (4) becomes

    2p+r+z=0,   2q'-r+z=0,
    r=q'-p,    z=-p-q'.                                      (5)

The integer ranges of p,q',r,z have bounds a,d,c,f respectively and parity equal to their bounds. Here c+f=2u is even and a+d+f is even by the total parity condition. Hence c≡f≡a+d(mod 2). Choose:

* a,d even: p=q'=0, so r=z=0.
* exactly one of a,d odd: choose its sum to be 1, the other 0; then r,z have magnitude one and c,f are both odd, hence positive.
* a,d odd: if f>=2 choose p=q'=1, giving r=0,z=-2. Otherwise f=0, and u>0 implies c>=2; choose p=1,q'=-1, giving r=-2,z=0. When u=0 the both-odd case is excluded by hypothesis.

All chosen sums are feasible. Moreover each cross-group sum of magnitude <=2 can be distributed between its two directional subtypes with each subtype sum of magnitude <=2. Indeed if the desired sum is 0, use 0,0 for both even sizes and +1,-1 for both odd sizes; if it is ±1, give that value to the odd-size subtype and 0 to the even-size subtype; if ±2, give ±1 to each odd-size subtype or ±2 to an even-size subtype of size at least 2 and 0 to the other. For r the BA subtype sign is negated. Same-side even types can be chosen centrally. Thus in each of the eight types fix the number of + signs to be within one of half its label count, with (4) satisfied.

For a type of size N this permits at least 2^N/[2(N+1)] colorings: the central binomial coefficient is at least 2^N/(N+1), and an adjacent coefficient for even N>=2 is at least half the central one. Multiplying over the eight types gives at least 2^m/[2^8(m+1)^8] colorings for m active labels. The red outgoing count in a side differs from half by at most four (four types per side), so every positive side with m_s>=L(q) has both cell sizes >=m_s/4. The number of unrestricted same-side bijections is P=prod_s m_s!. For each such coloring at least P/2^m bijections respect it, by the product of the factorial cell sizes, and the simple-cell lemma makes at least a c_q fraction legal. Hence there are at least

    c_q P/[2^8(m+1)^8]

pairs of a legal matching and a respected coloring.

For uniform unrestricted same-side bijections, the cycle moment E[4^C(ρ)] <= prod_s binom(m_s+3,3) <= (m+1)^6. This is the sequential exposure proof in the socket note: with k unmatched target labels in a side, at most one can close a permutation cycle, so the conditional moment factor is at most 1+3/k. Every legal parity-compatible permutation has exactly 2^C colorings (each circuit may choose its first color freely), and an incompatible one has none. Cauchy--Schwarz therefore gives at least c_q^2 P/[2^16(m+1)^22] legal all-even completions. All legal completions have identical enriched weight. Since m<=b the ratio is bounded by (3). QED.

The only possible signed routing obstruction when all frozen-only circuits are even is now u=0 with both active sides of odd signed total. In that case every active-containing trail is monochromatic in its active marks, although its frozen marks may lie in both sides. Each active side has an odd trail, because its signed total is exactly the sum of the parities of trails having that active side. Choose one odd trail from each side. Apply the arbitrary-pair repair of Section 2, keeping H and the freeze flag fixed for this round. If it joins three trails, their marks are preserved and the merged trail contains active marks of both sides, so u becomes positive. If it joins just the selected two, their merged trail is even. If it has both active sides then u>0; otherwise the untouched active-containing trails still have one active side each, with the two old odd contributions removed and any new monochromatic contribution even. Thus both signed totals are even. This argument also covers pure switches that change which marks meet H. No new odd trail without active marks is created in this round. Consequently one repair fixes the signed obstruction as long as H and the whole-side freeze flag do not subsequently change.

## 5. Adaptive high-vertex and small-side preparation

Fix an integer q>=32 and L=L(q). Initially put in H every vertex whose local defect degree is >q/2. Then

    h0=|H_initial| <= 4b/q

because the total local degree is 2b. Consolidate each such vertex using Lemma 1, in fixed label order. Initially freeze no entire side. Thereafter always maintain H as a growing set; if a pair repair causes any outside vertex's local defect degree to exceed q, consolidate every such vertex and add it to H before the next pair repair. Thus every processed H vertex has at most one odd trail visiting it throughout later operations, by both monotonicity lemmas. Every vertex outside H has current local cap q except during the immediate addition steps. These consolidations do not alter the underlying digraph or local degrees.

Call an odd trail *frozen-only* if it contains no active mark. Initially there are at most h0 such trails: an odd trail has a mark, and each frozen mark is incident to H, whose vertices each visit at most one odd trail. When adding a new H vertex, consolidation cannot increase the number of frozen-only odd trails before the freeze (it only merges old odd circuits, retaining their marks). Freezing the new vertex can turn at most ONE further odd trail into a frozen-only one, because at most one odd trail visits that vertex after consolidation. Adding H vertices can change signed routing types, which we handle below.

Use the following preparation until a terminal case is reached. All pair and witness choices and ties may be fixed deterministically by labels; only the consolidation cycle choices are fractional.

1. Whenever no entire side has yet been frozen and an active side has fewer than L marks, freeze that side permanently (if both are small, choose one). This happens at most once. At the moment of this whole-side freeze there are fewer than L formerly active marks in that side, so at most L new frozen-only odd trails can be created. Future marks in this side are also frozen by definition; the flag is never removed.
2. If a frozen-only odd trail T exists, choose another odd trail U (the total odd count is even) and apply a selected-pair repair. For a two-trail repair the merged trail is even. For a three-trail repair whose result is odd, no marks were changed; if any of the other odd trails contains an active mark then the result has an active mark, and otherwise three frozen-only odd trails become one. Thus for fixed H and flag, the frozen-only odd count decreases by at least one. After the repair add/consolidate any newly high vertices as prescribed, and recheck step 1 before another pair repair.
3. If no frozen-only odd exists, both sides are active with >=L marks, but signed routing is unfavorable (Section 4), apply the single mixed-active repair at the end of that section. It creates no frozen-only odd and fixes the routing while H and flag are unchanged. Add/consolidate any newly high vertices and recheck step 1. If neither H nor the flag changes, the preparation has finished; otherwise continue. If a whole side becomes frozen, the signed obstruction cannot recur once its frozen-only odd trails have been removed.
4. If no frozen-only odd exists and all active sides of positive count have >=L marks with favorable signed routing, finish with the signed socket-class comparison of Lemma 2. This includes the case of one large active side and the other fully frozen. If no active mark remains, every trail is already even.
5. The remaining possibility is a whole-side freeze flag with the other side having fewer than L active marks, after frozen-only odd trails have been eliminated. Then there are fewer than L odd trails, because every odd trail has an active mark. Complete parity by at most L/2 arbitrary-pair repairs directly to an all-even state. No further cap or high-set bookkeeping is required in this last phase.

The distinction in step 5 avoids demanding large matching cells in a small active side. The operation count below holds even if pure repairs create new active marks by moving marks away from H: we do not assume active counts monotone. Only the cap, odd-trail count, and the single whole-side freeze budget are used.

Let h_add be the number of vertices added after the initial H and before the optional final phase in step 5. Let r_f be the number of pair repairs in step 2, r_p the number in step 3, and r=r_f+r_p. Then

    r_f <= h0 + h_add + L,
    r_p <= h_add + 1.                                        (6)

For the first inequality charge each frozen-only repair to the initial number of such odd trails, or to an addition of H (at most one new such trail), or to the whole-side freeze (at most L). Signed routing repairs do not create new frozen-only odd trails while H and flag are fixed. For the second, each signed routing repair either ends preparation or is followed by a change of H or the whole-side flag. If only the flag changes, no further signed routing repairs occur; every other nonterminal signed routing repair must add at least one new high vertex. Hence at most h_add+1 such rounds in total.

Every newly added vertex started outside H with local degree <=q/2, but is added only when its degree exceeds q. The cumulative positive degree increments before its addition exceed q/2. The sum of ALL positive increments over all pair repairs is at most 4r by Section 2. Consolidation and freezing change no degrees. Consequently

    h_add <= 8r/q.                                           (7)

Using (6)--(7) and q>=32 gives

    r <= h0 + 2h_add + L + 1
      <= h0 + 16r/q + L + 1,
    r <= 2(h0+L+1),
    h_add <= (16/q)(h0+L+1) <= (h0+L+1)/2.                  (8)

These inequalities hold for every prefix of preparation as well (at most the last routing repair need not yet have been charged to an addition). Thus the procedure terminates and does not rely on an unproved bound on the number of iterations. Total processed high vertices, including the initial ones, are at most h*=2h0+L+1. Including the optional final step of <=L/2 pair repairs, the number of all elementary operations (consolidations and pair repairs) is at most

    J = ceil(5(h0+L+1)) = O(b/q+q^2),                        (9)

where we can use the uniform integer bounds h0<=ceil(4b/q), h*<=2ceil(4b/q)+L+1. The displayed constant 5 covers r<=2(h0+L+1), processed vertices<=2h0+L+1, and final L/2. In particular these bounds hold for any realization of the fractional consolidation choices.

## 6. Weighted inverse counting and terminal classes

We now count the cost of the preparation without encoding its potentially long history in a state. For a pair repair, the universal inverse description count across all selected pairs is <=R=1024b^3. For a consolidation at a fixed defective vertex, Lemma 1 gives incoming probability sum <=b+1; a given output has at most 2b possible chosen vertices, so across all choices the incoming sum is <=2b(b+1). All moves preserve the state weight. Even when the choice of action depends on the earlier history, the total weighted path contribution is bounded by that of the universal action kernel that permits every such pair repair and every defective-vertex consolidation (with its fractional probabilities). This kernel has column sums relative to the unchanged state weights at most

    K_b = 1+1024b^3+2b(b+1) <= 1030(b+1)^3.

An action-labeled path determines its control history from the starting state, since the rules for choosing high sets, flags, and pair/witness choices are fixed. The actual probability of any path is the product of its consolidation probabilities; deterministic repairs contribute one. The universal kernel includes each such path and possibly many more. By induction on path length its column sums for length j are <=K_b^j. Since all preparation paths have length <=J, the total starting mass is at most the total mass of possible terminal outputs multiplied by sum_(j=0)^J K_b^j. This remains true for variable stopping lengths and fractional consolidation; no independence or stationarity assertion is needed.

All-even terminal outputs have total mass G(d)^2. Every other terminal has some H of size <=h*, outside cap q, a flag in {none,A,B}, no frozen-only odd trail, and active counts and signed routing satisfying Lemma 2. We need to sum over possible H without paying a factor in ambient n. At a terminal state, discard vertices of H with local degree zero. This changes neither its active nor frozen marks, since such a vertex has no mark or double defect, and does not violate the outside cap. Hence H may be assumed to be a subset of the terminal defective vertices, of which there are <=2b.

For each choice of H and flag, use the socket classes of Section 4, fixing the frozen matching. Every legal completion has the same local defect profile, so H is also a subset of the defective vertices of every all-even completion. The favorable signed routing, no frozen-only odd trails, cap and active mark counts are class data and do not change under rematching. The enriched weights sum back to the original state weights for each fixed H and flag. By Lemma 2 the total mass of each class is at most F_q(b) times its all-even mass. When summing these inequalities over H and flags, any all-even state is counted at most

    3 sum_(i=0)^h* binom(2b,i) <= 3(2b+1)^(h*+1)

 times (interpret binomial coefficients above 2b as zero). This is a per-state bound, even though H may be different actual label sets for different states. Thus the total terminal mass is at most

    [1+3 F_q(b)(2b+1)^(h*+1)] G(d)^2.                        (10)

There is no need to identify the original H from a terminal state or to preserve its vertex labels in an inverse repair word; the path-counting bound already sums over all operations, and (10) separately bounds the multiplicity of terminal classifications.

Combining (9)--(10) yields

    D(d)/G(d)^2 <= [sum_(j=0)^J K_b^j]
                    [1+3 F_q(b)(2b+1)^(h*+1)].               (11)

Here J,h*=O(b/q+q^2), log K_b=O(log(b+2)), and

    log F_q(b)=O((q+1)^2 log(q+2)+log(b+2)).

Taking logarithms proves (2), and optimizing q proves (1). All constants are absolute. No assumption of small defect degree was made on the input family. This completes the proof.

## 7. Evidence and limits

The new exact checker `../sims/subexponential_split_defect_agent13.py` exercises the signed two-type color-balance equations and cycle-color multiplicity, the path-compressed one-vertex consolidation and its preservation of the old odd-trail unions, and the adaptive-preparation invariants on generated exact transition states. Run with `--trials 2000 --seed 1320261205`: 435 signed two-type profiles and 29,371 exact permutations; 126 consolidation parity profiles with 937,608 exact fractional transitions (common integer denominator); 2,000 adaptive states with 12,893 vertex consolidations (1,490 nontrivial), 1,209 frozen-only repairs, 56 routing repairs, 1,793 side freezes and 576 socket terminals. All assertions passed. The generated adaptive cases did not trigger a new-high-vertex addition; the addition bound (7) is analytic rather than supported by this particular census. The small test thresholds deliberately differ from the analytic large-cell threshold. The test pair repair checks existence and monotonicity, not the inherited anchored inverse count. It is corroboration only; the counting and termination bounds above are analytic. The main review obligations are the local consolidation's incoming mass bound, the signed-color equations with arbitrary frozen marks, and the charge accounting (6)--(7). The earlier exp(O(κ)) and bounded-local-degree proofs remain useful explicit bounds; (1) is stronger asymptotically in growing κ. There is no new original-problem count or claim of external priority. A subsequent objective is to replace the O(b/q+q^2) preparation cost by a logarithmic or smaller-power quantity, or to control high defects directly in the true central masses.
