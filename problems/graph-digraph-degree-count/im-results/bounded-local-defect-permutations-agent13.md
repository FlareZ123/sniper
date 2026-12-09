# Polynomial parity comparison with bounded local split defects

Agent 13, 2026-12-04. Author-level partial theorem, independent review and external priority pending. The estimate concerns a specified directed subfamily, not the unrestricted polynomial conjecture.

## 1. Statement

Fix a graphical degree vector d of sum 2M on a labeled vertex set and a split A,B. Write

    kappa = (|A|(|A|-1)-sum_A d+sum_B d)/2,   b=2 kappa.

In a balanced simple digraph with both margins d, a directed defect is a missing arc in A or a present arc in B. There are exactly b defects. Let the *local defect degree* of a vertex count all incident directed defects (both incoming and outgoing). Write D_Δ(d;A,B) for the number of such digraphs with every local defect degree at most Δ, and G(d) for the ordinary simple-graph count.

**Theorem 1.** There is an absolute C and a finite constant C_Δ depending only on the nonnegative integer Δ such that

    D_Δ(d;A,B) <= C_Δ (1+b)^[C(Δ+1)^4] G(d)^2.                 (1)

In particular the loss is polynomial in split defect for every fixed local defect cap, even with arbitrarily many defects, arbitrarily many vertices, and no tameness condition. This is a restriction on the directed subfamily, not an assumption automatically true of all realizations of a degree vector. If the subfamily has inverse-polynomial fraction of the full directed count, the corresponding full polynomial bound follows. For a split on the nonisolated vertices, b=O(M^2); thus (1) is also polynomial in M at fixed Δ.

There is a stronger bound on the subfamily with many single marks in both sides. A mark is a same-side single arc after reciprocal pairs are deleted. Let D_Δ,large count those digraphs included in D_Δ having at least

    L(Δ+1)+1 marks in EACH side,   L(q)=4096(q+1)^2.

**Theorem 2.** Uniformly also for growing Δ,

    D_Δ,large(d;A,B) / G(d)^2 <= exp(O((Δ+1)^2 log(Δ+2))) (1+b)^17.      (2)

In particular this subfamily has polynomial loss whenever Δ^2 log(Δ+2)=O(log(2+M)) on the nonisolated core. The constants are intentionally not optimized. Neither theorem requires the graph/digraph covariance approximation.

The main new idea is to condition on the directed defect endpoints and the paths between them. The remaining mark pairings are permutations with two types. Rather than sample directly from the even-cycle permutations, count their alternating colorings, impose simplicity inside independent permutation cells by a bounded weighted repair, and divide out the cycle-color multiplicity by Cauchy--Schwarz. This replaces exponential-in-total-defect parity loss by a polynomial for bounded local defects.

## 2. Exact weighted socket classes

Recall the transition-state correspondence from [the reviewed constant-split theorem](constant-split-defect-agent49.md). Remove reciprocal pairs from a balanced digraph. At each vertex v the single in- and out-degree are equal to k_v. Choose a bijection from incoming to outgoing singles, giving edge-disjoint directed closed trails. Give each state weight w=1/prod_v k_v!. Total state mass is D(d), and the all-even state mass is G(d)^2. Every odd trail has a mark, since cross arcs change sides and a closed trail crosses an even number of times.

A same-side unordered pair is either baseline (reciprocal in A, absent in B), a mark, or a *double defect* (absent in A, reciprocal in B). At v let a_v,b_v be the numbers of outgoing and incoming marks and let h_v count incident double-defect pairs. Its local defect degree is a_v+b_v+2h_v. In particular these numbers do not depend on the transitions. The total number m of marks is even, since b=m+2(number of double defects). Let m_A,m_B be the mark counts in the two sides.

Enrich a state by independently labeling its a_v outgoing mark sockets and b_v incoming mark sockets at each vertex. Give each enriched state weight w/prod_v(a_v! b_v!), so that enrichment does not change any total mass. Remove all mark arcs, retaining every cross arc and its transitions, and for each removed head socket follow the old successor trail up to the next tail socket. This gives a bijection π from head sockets to tail sockets, with an ordered cross-arc path on each connection. A path can have length zero, if consecutive marks meet at a vertex. Cross-only closed trails remain fixed. A class fixes all sockets and their vertices, these paths and cross-only trails, all cross reciprocal pairs, and all same-side double defects.

A legal completion of the class is exactly a bijection σ from tail sockets to head sockets, matching within each side, such that no matched arc is a loop, no two matched arcs have the same unordered vertex pair, and no matched pair is a fixed double defect. Every legal matching reconstructs the unique enriched state: concatenate each mark with the cross path starting at its matched head. Insert the same-side reciprocal and absent pairs according to the baseline, the fixed double defects, and the matched marks. All degrees and all k_v are fixed, because at each vertex the number of each kind of mark incidence and double defect is fixed. Conversely every enriched state of the class arises once. Therefore every legal completion has the same weight. The legal completions need not be all possible permutations.

Let ρ=πσ be the resulting permutation of tail sockets. Its cycles are precisely the mark-containing trails, with each cycle length equal to its number of marks. Since every closed trail has even cross-arc count, all-even states in this class correspond precisely to legal matchings for which all cycles of ρ are even. The classes partition the enriched states; in particular a uniform ratio bound within classes can be summed without any additional labeling factor.

## 3. A simple-matching lemma for independent cells

We first establish a reusable counting fact. Consider any one or both active sides of a socket class with local defect degree at most q. Put δ=q+1. Assume that each active side has m_s>=L(q) sockets of each direction. Partition its tails and heads into two cells of matching sizes, each cell size l>=m_s/4. Sample a uniform bijection independently in each cell. There are at most four cells in total. Matches on an inactive side, if any, are held fixed and legal; they cannot conflict with matches in an active side. The matching cells may be arbitrary subsets of sockets, with no restriction on the distribution of vertex labels within a cell.

Define

    T=200δ^2,  K=8δ^2,  c_q = 1/[2 sum_{j=0}^T K^j].

**Lemma.** At least a c_q fraction of these independent cell matchings are legal. In particular log(1/c_q)=O(δ^2 log(δ+1)).

Proof. Declare a mark edge bad if it is a loop, matches a fixed double pair, or has the same unordered vertex pair as another edge. Call the first two kinds static violations, and count unordered pairs of conflicting edges for the last kind. The number of bad edges is at most the number of static violations plus twice the number of conflict pairs.

For any tail at vertex v there are at most (q+1)q<=δ^2 head sockets at v or a double-defect neighbor of v. In a cell of size l, its probability of a static violation is at most δ^2/l. Summing over the cell gives δ^2, hence at most 4δ^2 overall in expectation.

For duplicate edges of the same direction in a side there are at most m_s q/2 unordered pairs of tails at the same vertex. Given the first matched head, at most q heads share its vertex label. For the second tail the head is uniform on its own cell, minus at most one already used head. Since l>=m_s/4 and m_s>=8, the conditional probability of the same head vertex is at most 8q/m_s. The expected number of same-direction conflict pairs is therefore at most 4q^2 in a side. For reciprocal conflict pairs with different tail vertices, each of at most m_s^2/2 unordered pairs of tails has probability at most (4q/m_s)(8q/m_s)=32q^2/m_s^2 of each head being at the other's vertex. This contributes at most 16q^2 per side. Loops coinciding at a vertex are already included in the same-direction case. Thus the expected number of bad edges is at most 4δ^2+2(2*20q^2)<=100δ^2. By Markov's inequality at least half the assignments have at most T bad edges.

For any assignment X with 1<=bad(X)<=T choose one bad edge e=a->b deterministically (choose labeled sockets, not merely vertices). In the same matching cell choose an edge e'=c->d that is good, and swap the matched heads. For a vertex v write N_X(v) for {v} together with vertices paired to v by an assigned mark (good or bad) or by a fixed double defect. Since the socket counts and double degrees are fixed and a_v+b_v+2h_v<=q, one has |N_X(v)|<=δ. Exclude partners with d in N_X(a) or c in N_X(b). Each exclusion costs at most δq<=δ^2 partners, because each vertex has at most q head or tail sockets. Exclude all bad partners as well. At least l-T-2δ^2>=l/2 choices remain, since l>=1024δ^2. The two new pairs a->d,c->b have no loop, double-defect pair, or conflict with an unchanged edge. They also cannot conflict with one another: if they have the same direction then a=c,d=b, contradicting d not in N_X(a); if they are reciprocal then a=b,c=d, contradicting that e' was good. The bad edge count strictly decreases and no new bad edge arises. This swap stays in the same independent matching cells.

For a fractional counting repair, choose each eligible partner uniformly. Every such transition has probability at most 2/l. Fix any output assignment Y. To reverse a repair, specify an ordered pair of its edges in one cell, e1=a->d and e2=c->b. The old selected e=a->b was bad. It was a loop, a double pair, or conflicted with an unchanged edge (it could not have conflicted with the originally good partner). Consequently b lies in N_Y(a). For each e1 at most δ^2 choices of e2 are possible, so at most lδ^2 ordered choices in that cell, and at most 2δ^2 total incoming probability in that cell. Across the four cells the incoming sum is at most K. This bound applies also when Y is not yet legal. Each initial assignment with at most T bad edges reaches a legal assignment after at most T steps. The sum of incoming masses of all paths of length j to one terminal is at most K^j by induction on the transition matrix column sums. Hence the number of initial assignments is at most the legal count times sum_{j=0}^T K^j. Since at least half of all assignments were initial, the lemma follows. No independence of the conflict events or asymptotic enumeration theorem is assumed. QED.

## 4. Even-cycle colorings with both sides large

Return to a socket class with local defect degree <=q and m_A,m_B>=L(q). The number of unrestricted same-side bijections (ignoring legality) is P=m_A! m_B!. For each tail socket i let s_i be its side and t_i the side of its predecessor head π^{-1}(i). The four label-type counts are

    n_AA=m_A-u,   n_BB=m_B-u,   n_AB=n_BA=u,

where u is the number of cross-side head-to-tail paths in either direction. The equality of the two cross counts follows because π is a bijection and both types of socket have the same count in each side. The permutation ρ maps i to a label j with s_i=t_j. Uniform σ gives independent uniform matchings for the two outgoing sides.

Assume u>0 or both m_A,m_B are even. We construct many colorings of the tail labels with two colors so that an alternating permutation (c_i != c_{ρ(i)}) is possible. If r_XY are the red counts for labels with s_i=X,t_i=Y, the necessary and sufficient matching-size equations are

    2r_AA+r_AB+r_BA=m_A,   2r_BB+r_AB+r_BA=m_B.              (3)

Indeed red outgoing tails in a side must equal blue targets of incoming type that side. The parity of m_A-u and m_B-u agrees, because m is even. If these two numbers are even, choose r_AA=(m_A-u)/2, r_BB=(m_B-u)/2 and split u into floor/ceiling halves for r_AB,r_BA. If both are odd, necessarily u>=1 under the hypothesis; choose r_AA=(m_A-u-1)/2, r_BB=(m_B-u-1)/2, and split u+1 into floor/ceiling halves for r_AB,r_BA. These counts lie in the appropriate ranges and solve (3). All counts are central binomial choices except possibly one cross-type count one above its central value (when u is even and positive). An adjacent binomial coefficient in this case is at least half the central coefficient. Since a central coefficient of order N is at least 2^N/(N+1), the number of colorings of this fixed type profile is at least

    2^m/[2 prod_XY(n_XY+1)] >= 2^m/[2(m+1)^4].           (4)

Each red outgoing count in a side is within one of m_s/2, so the two matching cells have size >=m_s/4. For a fixed coloring the number of alternating bijections, before simplicity, is prod_s r_s! (m_s-r_s)! >= P/2^m, where r_s is the red outgoing count. The lemma of Section 3 supplies a c_q fraction that are legal. Therefore the number of pairs (legal matching, alternating coloring) is at least

    c_q P/[2(m+1)^4].                                     (5)

To remove the multiplicity of colorings we bound the cycle exponential moment of the unrestricted permutations. Expose all outgoing assignments in any fixed order. With k remaining choices in the appropriate side, at most one closes a cycle: the unique possible predecessor-chain start of the selected tail in the partial permutation. Conditional on the assignments already made, a cycle closes with probability at most 1/k. Thus, writing C(ρ) for the number of cycles,

    E[4^C(ρ)] <= prod_s prod_{k=1}^{m_s} (1+3/k)
               = prod_s binom(m_s+3,3) <= (m+1)^6.        (6)

This works for any fixed path bijection, not only paths between disjoint vertex sets. If ρ is all-even it admits exactly 2^C(ρ) alternating colorings, and if not it admits none. The pairs counted in (5) are a subset of all such pairs. By Cauchy--Schwarz, if E is the number of all-even legal matchings,

    (c_q P/[2(m+1)^4])^2 <= E * P E[4^C(ρ)],

and therefore

    E >= c_q^2 P/[4(m+1)^14].                              (7)

In particular the ratio of all legal completions to all-even legal completions of the class is at most H_q(b)=4 c_q^(-2) (b+1)^14. Every completion has the same weight, and m<=b. The only possible zero-even obstruction without the legality restrictions is u=0 with both mark counts odd. It is handled by a single repair in Section 6.

## 5. One large side, with the other matching frozen

Suppose only one side P will be randomized, and its mark count m_P>=L(q). Freeze the legal mark matching of the opposite side Q. Assume that all trails with no P mark are even. This condition is invariant when the P matching varies: the frozen Q-only circuits never meet an unfixed socket.

Starting from each P head socket, follow π and the frozen Q marks until the next P tail socket. This produces a bijection π' from P heads to P tails, with each connecting path labeled by the number h of frozen Q marks traversed. For a target P tail i give it the parity ε_i=1+h(mod 2) of its incoming connecting path plus one P mark. Each cycle of ρ'=π'σ_P corresponds to a trail whose parity is the sum of its ε labels: all cross-arc counts are even. The total sum of the ε labels is even, because the total number of marks is even and all frozen Q-only circuits contain an even number of marks.

An assignment c_i of two colors to P tail labels is compatible with a permutation precisely when it satisfies

    c_i xor c_{ρ'(i)} = ε_{ρ'(i)} for each i.

A head whose target is j requires the tail color c_j xor ε_j. Thus the two matching cells have equal tail and head sizes exactly when the labels with ε=1 have equal red and blue counts. Choose half of that even set red, and a central half of the ε=0 set red. At least 2^m_P/(m_P+1)^2 such colorings exist; cell sizes are within one of m_P/2. Each coloring has at least m_P!/2^m_P unrestricted matchings, and by Section 3 a c_q fraction are legal. Every parity-compatible permutation has exactly 2^C colorings; an incompatible one has none. The same sequential cycle-moment argument for a uniform permutation on m_P labels gives E[4^C]<=binom(m_P+3,3)<=(m_P+1)^3. Cauchy--Schwarz now bounds the ratio of legal completions to even legal completions by c_q^(-2)(m_P+1)^7, in particular by H_q(b).

The frozen small-side matching is part of the class data, so these one-side classes still partition all relevant enriched states for a fixed choice of the active side. The frozen paths may revisit vertices; they are disjoint in arc and socket occurrences. No independence of the small-side transitions is asserted or needed.

## 6. Bounded-cost parity preparation

For completeness we specify the repair fact used to put the classes into the favorable cases above. Let b>0 be fixed and put R=1024b^3. For any selected pair of odd trails a weight-preserving repair can be chosen which reduces the number of odd trails by exactly two, whose input and selected pair can be reconstructed from the output and at most R inverse descriptions, and which has the following additional properties:

* each side's mark count never increases, and decreases by at most one in a round;
* maximum local defect degree increases by at most one;
* the operation either joins the selected two trails into an even trail, or joins the selected two and a third trail, leaving a merged odd trail only when the third was odd. In the latter case no mark is removed.

Here are the details concerning applicability of the prior repair machinery. The same-side pure repairs in [nearest-mark repair, Section 5](nearest-mark-repair-agent49.md) and the opposite-side anchored pure repairs and odd-run grid lemma in [constant-split repair, Sections 2--4](constant-split-defect-agent49.md) are local to the selected pair. If they share a mark side use the first; if not, all marks on them lie in opposite sides and the second applies. Those existence and inverse proofs require no assumption on the number of *other* odd trails. Contact at a marked endpoint is handled by the nearest-cut rule. A single crossing from a marked endpoint of T to a vertex of U uses a two-cut join if it belongs to T; if on a third trail W, orient W to agree with the marked arc at that endpoint and splice T,W there, then splice this trail with U at the crossing's opposite endpoint using the nearest-cut rule. As shown in [the pair-specific repair, Section 3](exponential-split-repair-agent13.md), this works without requiring W to be even. In the output, the surviving marks on T and U, endpoint, crossing-direction and reversal flags recover the crossing by scanning from U's mark to the first occurrence of the endpoint avoided by old U. Undo the nearest join and then the first join. The two joins remove exactly two odd trails whether W was even or odd, and the inverse distinguishes the originally selected pair. The old cubic description budget R covers all these cases (the new third-odd case uses the same descriptions as third-even). One may use the older cubic pure inverses throughout; the sharper two-anchor pure inverse is not needed here.

A transition splice or trail reversal does not change defect incidences. In a pure splice at least one of the selected arcs is a mark, and old selected single pairs become pure with the common bit β, while the two new single pairs replace pure pairs of that same bit. If both selected marks have the same side, the two new pairs are marks in that side, and at every vertex the old and new changes cancel. If one is cross, exactly one old mark is replaced by one new mark in its side. At the retained endpoint the two defect changes cancel, and at other affected endpoints any change is by at most one. If the two old marks are opposite-side, both become pure and the new singles are cross, removing one mark in each side; each old mark endpoint gains or loses one defect incidence according to its baseline bit. These are all cases. Thus the stated mark-count and local-degree bounds hold even with double defects and repeated visits to vertices. All operations preserve every single degree k_v, hence every state weight.

A deterministic sequence of at most J such rounds maps any starting subfamily to its terminal subfamily at weighted cost at most sum_{j=0}^J R^j, since a terminal and a reverse description word determine the input. All choices of selected pairs and repairs can be made deterministically by labels. In particular:

(i) If both mark counts are odd and u=0, choose one odd trail with only A marks and one with only B marks (they exist because all marked circuits are monochromatic and each side has odd mark count). A contact or crossing repair preserves marks and creates a trail containing both sides' marks. A mark/cross pure splice also creates a mixed trail. Hence in either case u becomes positive. An opposite-mark pure splice instead decreases each mark count by one, making both even. Thus one repair suffices to attain the hypothesis of Section 4, with local cap increased at most one and each mark count decreased at most one.

(ii) To freeze a side Q with m_Q marks, first remove all odd trails that contain only Q marks. If such a trail T exists, another odd trail U exists because the total odd count is even. Repair the selected pair T,U. A two-trail join makes them even and eliminates T. For a three-trail join, if the third trail is odd the merged odd trail retains all the old marks. If either U or the third odd trail has a P mark, the merged trail is not Q-only, so the Q-only odd count decreases. If both are Q-only, three such trails become one. In every case the Q-only odd count drops by at least one. At most m_Q rounds therefore suffice. The maximum local defect degree increases by at most m_Q and the other side's mark count decreases by at most m_Q. After this preparation all circuits without P marks are even, as required in Section 5. The argument does not assert that the other trails are already even.

(iii) If there are m marks in total, at most m/2 rounds suffice to make the entire state even, since each odd trail contains a mark and each round removes two odd trails. This is useful when the marks are few even if the number of fixed double defects is arbitrarily large.

## 7. Sum over classes and finish

Assume b>0; when b=0 every state is even. Put

    L0=L(Δ+1)+1,   q'=Δ+L0,   L1=L(q')+L0,
    H_q(b)=4 c_q^(-2)(b+1)^14,   R=1024b^3.

Partition the weighted starting states of local cap Δ into three cases, with mark counts determined by their underlying digraph.

**Both sides large:** m_A,m_B>=L0. Apply at most one repair as in 6(i) if necessary. Its images have cap <=Δ+1, both mark counts >=L(Δ+1), and the favorable parity type of Section 4. Their total mass is at most H_(Δ+1)(b) G(d)^2 by partition into socket classes and (7). The input mass is at most (1+R) times this. This proves (2), since c_q^(-2)=exp(O((q+1)^2 log(q+2))) and 1+R=O((b+1)^3).

**One small, the other very large:** one side Q has fewer than L0 marks and the other P has more than L1. Apply 6(ii), using at most L0 rounds. The terminal local cap is <=q', the P mark count remains >=L(q'), and all circuits without P marks are even. Freeze the Q matching and apply Section 5. For each choice of P the image mass is at most H_q'(b)G(d)^2. There are two choices of P. Thus this input case has mass at most 2 H_q'(b) sum_{j=0}^{L0} R^j G(d)^2.

**Remaining case:** the smaller mark count is <L0 and the larger <=L1, so m<=2L1. Use 6(iii) with at most L1 rounds, giving mass at most sum_{j=0}^{L1} R^j G(d)^2.

Together these give the explicit bound

    D_Δ/G^2 <= (1+R) H_(Δ+1)(b)
                 + 2 H_q'(b) sum_{j=0}^{L0} R^j
                 + sum_{j=0}^{L1} R^j.                   (8)

Here L0=O((Δ+1)^2), q'=O((Δ+1)^2), L1=O((Δ+1)^4), proving (1). All sums over classes use the exact enriched weights, so there is no transition-system or socket-label overcount. No restriction is imposed on the defect degree of the final all-even states in G^2. This completes both proofs.

## 8. Scope and next step

The new permutation comparison exploits the local socket multiplicities, not a bound on total defects or a dense cross-graph hypothesis. It provides a concrete path toward a stronger full theorem: establish a sufficiently large fraction of directed states with a controlled local defect profile, or replace the local cap by bounds on weighted collision moments and blocked neighborhoods. In particular (2) permits a growing local cap when both mark counts are large. The proof does not show that the full directed count is concentrated on this subfamily. The unrestricted polynomial-loss conjecture and the sharp square-root estimate remain open. No original-problem count increment.

The exact checker `../sims/bounded_local_defect_permutations_agent13.py` exercises the type-color profile, matching-cycle moment, signed compression parity, and legality swaps. Run with `--trials 1000 --seed 1320261204`: 41 two-side type profiles (9,643 exact permutations), 25 signed profiles (225,090 exact permutations), 1,000 extracted socket states with 994 legal rematchings and 610 frozen-side compressions, and 1,000 simple-cell assignments with 2,993 successful legality swaps (1,235 loop, 1,611 repeated-pair, 147 double-pair). All assertions passed. The checker also confirms the exact unrestricted signed-parity fraction binom(k,k/2)/2^k when k labels have odd parity, and independently tests the alternating-color multiplicities. It is corroboration only, not a premise of the analytic estimates. Review should focus on the socket-class mass partition, the cycle-color multiplicity, and the fractional legality repair.
