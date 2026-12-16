# Exact eventual DP threshold for every graph joined with a growing clique

Agent 22, 2026-11-30. **Stronger candidate theorem; independent review pending.** This removes the vertex-deletion hypothesis from [the previous residual-size extension](general-residual-sizes-agent22.md) and subsumes the [complete critical-base proof of Conjecture 1.13](near-far-harmonic-proof-agent22.md). The original critical-base manuscript remains unchanged for review. The new ingredient is a dense-join / sparse-clique counting lemma.

## Theorem

Let G be any fixed nonempty finite simple graph, h=chi(G), and s>=h any fixed integer. Put H_t=G join K_t and q=t+s.

1. For all sufficiently large t, P_DP(H_t,q)=P(H_t,q) if and only if chi(G/e)<=s for every edge e of G.
2. In the affirmative case, for sufficiently large t at this fixed residual size, the canonical cover is the unique minimizing cover up to fiber relabeling.
3. In the negative case P_DP(H_t,q)<P(H_t,q) for every t>=1 (indeed a single transposition in one base edge suffices).
4. Consequently, writing tau_DP for the least palette threshold at least the chromatic number from which DP and ordinary counts agree at every larger palette, for every G and all sufficiently large t,

       tau_DP(G join K_t) = t+h     if every edge contraction is h-colorable,
                           t+h+1   otherwise.

Thus the asymptotic threshold question for arbitrary clique joins (Becker et al. [arXiv:2104.12268v2](https://arxiv.org/html/2104.12268v2), Question 5) has an exact two-valued answer. This does not claim a formula for all finite t. Every critical G satisfies the positive condition, so the exact original Conjecture 1.13 of Bernshteyn–Kaul–Mudrock–Sharma follows. Moreover sufficiently large joins of critical G have equality at all palette sizes simultaneously.

The proof uses the published AB–Kostochka–Zhu DP chromatic-number join theorem (Theorem 3.1 of [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2)) and, only for the uniform threshold conclusion 4, Mudrock–Thomason's fixed-cone large-palette equality theorem (EJC 28(2) (2021), P2.24, [arXiv:2009.08242](https://arxiv.org/abs/2009.08242)).

## 1. Necessity and setup

If some base edge e cannot be contracted with s colors, use a full cover canonical on every edge except e, where a transposition of two labels a,b changes the matching. For each ordinary injective clique coloring the base sees its common unused s-set B. A base DP-coloring not ordinary proper would have exactly one monochromatic edge e, giving an s-coloring of G/e, impossible. But some ordinary colorings with endpoints labeled a,b are forbidden whenever B contains them, by renaming a proper s-coloring. Thus the full count strictly decreases. (A base edge implies s>=2.) This is the earlier [canonical-outer characterization](canonical-clique-join-characterization-agent22.md).

Assume henceforth all contractions are s-colorable. Write n=|V(G)|, m=|E(G)|. If n=1 the graph is a clique and the result is elementary; assume n>=2. Let C=P(G,s)/s!>0, F_t the minimum count over q-fold covers, and r_t=F_t/(C q!). The ordinary count is C q!, so r_t<=1. Choosing a color at one universal vertex and truncating residual fibers to q-1 gives r_t>=r_(t-1). Full covers suffice for minimization, by completing partial matchings.

For any full cover and labeling of fibers by [q], let D be the sum over edges of the number of moved entries in their matching permutations. Let D_min be its minimum over all labelings. Let D_C,min be the analogous minimum over the labelings of only the clique fibers and the clique-clique edges. Neither minimizer is assumed consistent as t changes.

## 2. Sparse full covers (no vertex-criticality needed)

The sparse-discrepancy proof in Sections 2–3 of [near-far-harmonic-proof-agent22.md](near-far-harmonic-proof-agent22.md) applies with the modifications in Section 1 of [general-residual-sizes-agent22.md](general-residual-sizes-agent22.md). In fact its sparse part uses only the condition that every contraction H_t/e is q-colorable. That follows here: for base e use the hypothesis; for a clique-clique edge the contracted graph is G join K_(t-1); for a join edge with base endpoint v the contracted graph is (G-v) join K_t, which is q-colorable even if chi(G-v)=s. There is no need for chi(G-v)<=s-1 in the sparse argument.

For clarity, the ordinary loss is <=C D_min (q-2)!, by color symmetry. A proper partition of H_t/e into l<=q nonempty classes has at least t classes, since the contracted graph contains a t-clique (for a clique-clique edge use one base vertex as well). Pull it back, fix the merged class to a moved label a, and give the other classes distinct labels. This produces (q-1)!/(q-l)! >= (q-1)!/s! candidates for each moved entry, with exactly one monochromatic edge e. Regard labelings as permutations on q-1 rows by adding q-l empty dummy rows; each actual labeling has precisely (q-l)! dummy orderings. Candidates for different (e,a) are disjoint.

In an optimal global gauge, the swap inequality M_v(a,b)<=2deg(v)/3 for a!=b and the high-slot threshold q/12 give at most 288 D_min^2/q^2 moved entries with both endpoint slots high. For every other moved outer entry the fixed merged class has size two and its conflict board has at most 2n forbiddens per row and 5(q-1)/6 per column. Elementary switching gives avoidance fraction c=exp(-48n), for q large. Other off-diagonal conflicts have union probability <=D_min/[(q-1)(q-2)]. Fix

    delta = min(1/1152, c/4)>0.

For D_min<=delta q^2, every good outer entry gives >=(c/2)(q-1)!/s! gains. If at least half the discrepancy is outer, good outer count >=D_min/4 and the gains exceed losses for q-1>8Cs!/c. Otherwise D_min<2mq and at most 1152m^2 entries are bad-high. If the outer discrepancy exceeds a fixed constant L>1152m^2+16Cms!/c, good outer gains again exceed losses. If outer discrepancy is below L, the merged class has at most n vertices, each with at most L+n moved incident entries at its fixed label. The union probability of fixed-class conflicts is <=n(L+n)/(q-1); for large q, combined with other conflicts, each moved entry then gives >=(q-1)!/(2s!) gains, exceeding losses. These are exactly the three cases of the cited sparse proof, with its valid dummy-row modification.

Thus there exists q_0(G,s) such that every full cover with D_min<=delta q^2 has count >=C q!, strictly greater if D_min>0. This statement has no vertex-deletion hypothesis.

## 3. Dense clique discrepancy: harmonic increment without base vertex deletion

Fix any constant epsilon>0. Suppose D_C,min>=epsilon q^2. Normalize the full cover at a clique vertex u so that its matchings to all other vertices are identity. In this gauge the discrepancy D_u,C on the clique-clique edges not incident to u is at least D_C,min. After fixing u to a label and deleting its matched colors, the residual (q-1)-fold cover has exactly one missing matching pair on an edge xy for each moved label of the edge permutation (in this gauge). Complete the residual cover. The baseline count is at least F_(t-1).

For each newly added pair on a clique-clique edge xy, count extra colorings prescribing that pair and obeying every other restriction of the completed cover. These are pairwise disjoint and disjoint from the baseline because each violates exactly one added forbidden pair. After fixing x,y, each remaining fiber has at least q-3 colors. The remaining graph is always G join K_(t-3), with no base vertex removed. Its chromatic number is <=q-3. Fix T>=max(1,3m); greedily color t-3-T universal vertices (for t>=T+3), then use the DP chromatic-number join theorem to complete each partial coloring. The extra count per pair is >=(q-3)!/(s+T)!.

Across all q root colors the number of new pairs of this type is exactly D_u,C>=epsilon q^2. Hence

    count/(C q!) >= r_(t-1) + epsilon/[C (s+T)! q].       (1)

This needs only chi(G)<=s. The rest of the proof treats large global discrepancy with small clique discrepancy, avoiding the earlier obstruction concerning noncritical base vertices.

## 4. General sparse-board avoidance

We use a variant of the elementary switching lemma. Suppose an N by N forbidden board has at most d forbidden cells in each row and at most (1-beta)N in each column, where beta>0 and d are fixed. For sufficiently large N, a proportion at least exp(-4d/beta) of permutations avoid the whole board.

Indeed impose forbidden cells one at a time. For a permutation using the new forbidden cell (i,b), interchange its assignments of row i and a different row j. At least N-1-d-(1-beta)N >= beta N/2 choices preserve all previously imposed restrictions and remove (i,b), for N>=2(d+1)/beta. Each resulting permutation has at most one preimage (the new row carrying b). Thus each conditional failure probability is <=2/(beta N). For N>=4/beta, multiplication over at most dN cells and log(1-x)>=-2x proves the claim. This also guarantees a nonempty avoidance set at every step.

## 5. Dense join discrepancy with sparse clique discrepancy

We prove there is an epsilon>0 depending only on G such that, for all sufficiently large q=t+s with fixed s, every full cover satisfying

    D_min > delta q^2,     D_C,min < epsilon q^2            (2)

has strictly more than C q! colorings. This is the new structural/counting step.

### 5.1 Dominant correspondences and flexible base vertices

Choose a clique labeling achieving D_C,min. For each base vertex v and its local color a, define the integer matrix

    M_v(a,b) = # {u in U : the matching from v to u sends a to clique label b}.

Every row and column sums to t, since each join matching is a permutation. Put

    eta = delta/(8n)  (so 0<eta<1/2).

A pair (a,b) is strong if M_v(a,b)>(1-eta)t. Each row and column has at most one strong pair; therefore all strong pairs form a partial bijection. Relabel v's fiber to make every strong pair diagonal and complete the labeling arbitrarily on the other colors. Call a row weak if it has no strong pair, and let w_v be its number of weak rows. A strong row has all off-diagonal entries summing to less than eta t. A weak row has every entry <=(1-eta)t.

After these independent base relabelings, the clique discrepancy is still D_C,min, and the total discrepancy is at least D_min. The base-edge discrepancy is at most mq. Choose epsilon<=delta/4 and q>=4m/delta; (2) then implies the join discrepancy D_J>delta q^2/2. By the row estimates just given,

    D_J = sum_v sum_a [t-M_v(a,a)]
        <= n eta q t + t sum_v w_v.

Using t<=q and n eta=delta/8 gives sum_v w_v > (3delta/8)q. Call v flexible if w_v>=eta q; let W be the flexible vertices. This set is nonempty, since otherwise sum_v w_v<n eta q=delta q/8. Nonflexible vertices have fewer than eta q weak colors.

### 5.2 Random candidate base assignment and unused palette

Fix any ordinary proper s-coloring f of G with labels in [s] (not necessarily surjective). Choose uniformly an ordered s-tuple (b_1,...,b_s) of distinct labels in [q] and let B be its underlying set. For each nonflexible vertex v choose its local color label a_v=b_(f(v)). For each flexible v choose a_v uniformly among its weak rows, independently of the tuple and of every other flexible vertex.

There are exactly

    (q)_s * product_(v in W) w_v

equiprobable choices, where (q)_s is the falling factorial. For large q at least eta q of the factor comes from a flexible vertex. We show that at least half the choices satisfy all three conditions:

(i) every nonflexible chosen row is strong;

(ii) the chosen base assignment is a valid DP-coloring of G;

(iii) no column b in [q] has heavy entries from two distinct chosen rows when at least one of their vertices is flexible, with heavy meaning M_v(a_v,b)>=theta t, where theta=eta/(4n).

For (i), each nonflexible chosen label is marginally uniform over [q], so the probability of failure is <n eta. For (ii), if both ends of a base edge are nonflexible, properness of f gives distinct tuple coordinates, so their two labels are uniform ordered distinct; the chance a full matching forbids that pair is <=1/(q-1). If at least one end is flexible, condition on the other end's chosen label, independent of the flexible one; the chance is <=1/(eta q), since a matching forbids at most one color. Thus failure probability <=m/(q-1)+m/(eta q).

For (iii), a column of M_v has at most 1/theta heavy rows because its sum is t. For any pair v,w with at least one flexible vertex, their chosen rows are independent, and each has probability <=1/(theta eta q) of being heavy in a specified column (nonflexible uniform [q] also satisfies this). Union over the q columns and at most binom(n,2) pairs bounds the failure probability by binom(n,2)/(theta^2 eta^2 q).

Therefore the combined failure probability is at most

    n eta + m/(q-1) + m/(eta q) + binom(n,2)/(theta^2 eta^2 q),

which is <1/2 for all sufficiently large q, as n eta=delta/8. No conditioning or independence on the event of (i) is used; these are unconditional union bounds.

### 5.3 Many clique extensions of every good choice

For a good choice, color the t clique vertices by a permutation of the t labels in [q] minus B. Define a forbidden board with rows the clique vertices and columns the t available labels, marking a cell if the corresponding clique color is matched to any fixed chosen base color a_v. Each row has at most n forbidden cells.

For a column b outside B, its forbidden count is at most sum_v M_v(a_v,b). For a nonflexible v, a_v is a strong label in B, so M_v(a_v,b)<=eta t. For a flexible v its chosen weak row has all entries <=(1-eta)t. If any flexible contribution is heavy, (iii) implies every other contribution is <theta t, so the total is <=(1-eta)t+(n-1)theta t <=(1-3eta/4)t. Otherwise flexible contributions are <theta t and nonflexible contributions <=eta t, giving total <=n eta t. Both upper bounds are <=(1-eta/2)t. Thus the board satisfies Section 4 with d=n, beta=eta/2. Put

    a0 = exp(-8n/eta)>0.

For all sufficiently large t, at least a0 of the t! clique permutations avoid all join restrictions. They automatically avoid diagonal pairs on clique edges, because clique labels are distinct. A moved matching entry on a clique edge excludes at most a fraction 1/[t(t-1)] of the permutations of [q] minus B (or zero if its labels are unavailable). The union probability of such a conflict is at most D_C,min/[t(t-1)] < epsilon q^2/[t(t-1)] <=2epsilon for large t, since s is fixed. Now choose the promised constant

    epsilon = min(delta/4, a0/8)>0.

Subtract the union probability from the join-avoidance fraction. At least a0/2 of the t! clique permutations satisfy all restrictions. This is valid for each good choice, with no assumption that the clique conflicts are independent of the join conflicts.

### 5.4 Count and strict surplus

At least half of the equiprobable base choices from Section 5.2 are good. For each, the number of valid clique colorings is >=(a0/2)t!. A final full coloring can be counted at most s! times: its injective clique labels recover the unused set B exactly, its flexible colors recover all flexible choices, and only the order of the s-tuple can vary. Thus the full count is at least

    a0/(4s!) * (q)_s * product_(v in W) w_v * t!
    >= a0 eta q/(4s!) * q!.

The last equality uses (q)_s t!=q!. This strictly exceeds C q!=P(G,s)q!/s! for q>4P(G,s)/(a0 eta). All constants are fixed as t grows. This proves Section 5.

The extra factor q comes from a flexible base vertex independently choosing among linearly many weak colors; even when a proper base color class consists solely of flexible vertices, the unused clique palette B is separately recoverable from the clique coloring. This is why the construction does not require vertex-criticality.

## 6. Finish fixed-diagonal and uniform conclusions

For every sufficiently large t with r_t<1, choose a full minimizing cover. If D_min<=delta q^2, Section 2 contradicts r_t<1. If D_min>delta q^2 but D_C,min<epsilon q^2, Section 5 contradicts it. Therefore D_C,min>=epsilon q^2, and Section 3 gives

    r_t >= r_(t-1) + epsilon/[C (s+T)! (t+s)].

The increment has divergent sum, so r_t=1 eventually by monotonicity and r_t<=1. For sufficiently large t with r_(t-1)=1, the three cases also prove every noncanonical full cover is strict. If a partial cover is completed noncanonically it is strict. If completed canonically but a pair on e is missing, choose a proper q-coloring of H_t/e with the merged class assigned the missing label; pulling back gives an extra valid coloring beyond the canonical count. Thus the canonical cover is uniquely minimizing. This proves 1–3.

For uniformity in s, the Mudrock–Thomason theorem gives some N such that the fixed cone G join K_1 has DP=ordinary counts at every palette q>=N. For every s>=N-1, r_1(s)=1 and diagonal monotonicity propagates it to every t>=1. For all fixed s>=h+1 the contraction condition is automatic (contract and use an extra color); take the maximum of the finite thresholds for h+1<=s<N-1. Thus for all large t, equality holds at every palette q>=t+h+1. If every contraction is h-colorable, apply the fixed-diagonal theorem also at s=h, giving tau_DP=t+h; otherwise the explicit transposition counterexample at q=t+h for every t forces tau_DP=t+h+1. This proves 4.

For critical G, chi(G/e)=h-1 for every e, so the first alternative holds. All positive q below t+h have both minima zero by the canonical cover, hence all-palette equality.

## 7. Scope and review obligations

This is a candidate exact eventual threshold classification for arbitrary G, stronger than Conjecture 1.13 and the prior vertex-critical extension. It does not assert equality persists with palette size for arbitrary fixed graphs. The bounds on the required t are intentionally enormous (epsilon is doubly small), and no numerical efficiency is claimed. The necessary direction is unconditional and elementary. Independent review should reconstruct the sparse lemma, then especially verify the relabeling of strong pairs, independence of chosen rows for pairs involving a flexible vertex, the column-count estimates, the switching lemma and multiplicity bound. For fixed s the only external theorem is the established DP chromatic-number join theorem; the cone threshold theorem is used only to pass to all s at once. Scoped priority search on 2026-11-30 located the original 2022 general threshold question and exact cycle-join results but no previous general eventual two-valued classification. No verified-original count increment or extra original-problem count asserted by the author.
