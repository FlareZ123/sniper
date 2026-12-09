# Sharp linear-excess overlap profile and exact one-round boundary

Agent10, 2026-12-03. Analytic companion to the internally verified original McKay–Ray–Valliere Q5.6. New proof and constructions; independent mathematical review and scoped priority pending. No new original-question count.

Use the notation of [almost-serial overlap capacity](psd-near-serial-overlap-agent10.md), pinned blob d92032a34086408483e48a6706bce372ebf9aaa5: N_t(k,c;E) is the largest order with size-k minimum PSD seeds S,T of overlap c, S time <=t and T time >=n-k-E. The superscript conn restricts to connected graphs. Let e=n-k-L be the actual slow excess. Put F_t(m) equal to the balanced product of t positive integers of sum m+t, with F_0(m)=1.

## Results

**Theorem 1 (entire high-overlap profile).** For every fixed integer t>=1, uniformly in integers 0<=E<=k,

    N_t(k,k-1;E)
      = [k^(t+1)-(k-E)^(t+1)] / [(t+1)t^t] + O_t(k^t).

The same estimate holds for N_t^conn. In particular if E/k tends to rho in (0,1], the sharp leading coefficient of k^(t+1) is [1-(1-rho)^(t+1)]/[(t+1)t^t]. This closes the linear-excess regime left open by the preceding manuscript; its sublinear asymptotic when E tends to infinity is recovered with the same uniform error. At fixed E the error is of leading order; the following exact t=1 result resolves that case.

**Theorem 2 (exact one-round boundary).** For all integers E>=0 and k>=binom(E+2,2)+3,

    N_1^conn(k,k-1;E) = N_1(k,k-1;E)
                     = (E+3)k-binom(E+2,2).

For E=0 the [exact overlap theorem](psd-overlap-capacity-agent10.md), pinned bc9407699236611ffe1e558a41dc60d9278d8dfe, already proves the formula for k>=3. For every E>=1 the matching connected lower graph works throughout k>=E+3, not just the asserted upper range. Consequently the theorem covers all fixed E for sufficiently large k and growing E=O(sqrt(k)) under its displayed threshold.

## 1. Main-component visits and a depleted external-root budget

Assume c=k-1; write S-T={s}, T-S={x}. Let r be the slow round in which s colors, and for each round i<=r let M_i be the original slow white component containing s. Every nonempty white component contributes a target that round, so all targets outside M_i over i<=r total at most e. The sets M_i are nested until s colors. After r, select an original component C* of G-S with latest finishing time among the surviving ones (if any). In every remaining round it has a target. Thus all post-r targets outside C* total at most e. By the whole-component bound below, |C*|=O_t(k^t) for e<=k. We may therefore omit all post-r targets and all pre/on-r targets outside M_i at a cost O_t(k^t). Count the k roots and x separately.

Use the preceding [near-serial replay and component estimate](psd-near-serial-overlap-agent10.md), Sections 1–3. Precolor X, the union of nonsingleton-round targets, and replay the singleton forces as ordinary. There are h=|X|<=2e additional ordinary roots. The resulting k+h induced ordinary lanes partition all vertices; for original components C of G-S their total lane fragments satisfy sum l_C<=2k+h. In particular O(k) for e<=k. The cited whole-component estimate is, for an outside set W with external-root budget K and l ordinary lane fragments,

    |W| <= F_t(K)-1 + (l-1)(F_(t-1)(K)-1)
             + 4(t-1)l(K+l)(K+1)^(t-2)    (t>=2),       (1)

provided the selected first-round sources are distinct across W and subsequent source pools have size <=K. For t=1, |W|<=K under the same first-round condition. This follows by the pinned old-root potential and interval intersection charge; the proof permits a disconnected initial W if its first-round sources are distinct across all initial fragments (first-round target count <=K and total child fragments <=l+K). In particular on an original C take K=k,l=l_C, giving |C|=O_t(k^t) even if all l_C=O(k) fragments lie in that C.

Order the original components C of G-S that receive at least one main target (a target in M_i outside S) by the round of their first such visit, breaking ties arbitrarily. Let W_C=C intersect M_i just before that first round. Every later main target of C belongs to W_C.

**Boundary assertion:** every neighbor of W_C outside W_C is in S union {x}. A white vertex outside M_i cannot neighbor M_i. A previously blue outside-S vertex in C other than x must have been born as a detached (outside-main) target, since this is C's first main visit. At its birth, W_C was still white and lay in the main component, distinct from its birth component. Thus there was no edge to W_C. Vertices outside C and S have no edge to C.

In any visited C not containing x, the first main target must use a source in S by this assertion. Choose one such S-source per such entry. All chosen entry sources in the same round are distinct, since each has a unique white neighbor in M_i. A chosen source spent in an earlier round has no neighbor in any later M_j; a source chosen for an earlier tie entry in the same round has no neighbor in the W_C of another component. Hence all these earlier chosen entry sources are absent from W_C's boundary. At the j-th visit, at least max(0,j-2) earlier roots have been spent (at most one earlier component contains x). Including x if it is a boundary vertex gives

    K_C := |N(W_C)-W_C| <= k-max(0,j-2)+1.              (2)

The restricted fast chronology on W_C with its actual external boundary initially blue is legal: its target sources are either within W_C or on this boundary; restricting white sets preserves a chosen force in its refined component. All original first-round targets of W_C came from one original C and have distinct chosen S sources, hence distinct across W_C. Pools of size K_C apply thereafter, proving that (1) is valid with this smaller budget.

Let l(W_C) be its number of ordinary-lane fragments. A gap between two W_C intervals in an original lane fragment of C must contain at least one already slow-blue vertex, since a white vertex adjacent to W_C would also be in M_i. Such a blue vertex is either x or a detached target prior to the first main visit. Thus, summing over distinct visited C,

    sum l(W_C) <= sum l_C+e+1 = O(k).                   (3)

Equations (1)–(3) give

    sum |W_C| <= sum_j (k-max(0,j-2)+1)^t/t^t + O_t(k^t),

because each K_C and l(W_C) is O(k), the error per component is O_t(l(W_C)k^(t-1)), and F_t(K)=K^t/t^t+O_t((K+1)^(t-1)). The number q of visits is at most e+2 by the one-root component/excess charge in the pinned near-serial manuscript. Also each entry except possibly the x-containing C consumes a distinct S-source, so q<=k+1 (indeed k). The O(1) initial shifts and at most two extra summands change the sum by O_t(k^t). Thus with E>=e,

    n <= (1/t^t) sum_(j=0)^(E-1) (k-j)^t + O_t(k^t).

Sum-integral comparison, uniformly for E<=k, yields the upper in Theorem 1. When E=0 the sum is empty; the error handles the serial boundary. The argument works for arbitrary disconnected G as well.

## 2. Matching future-pivot construction

Modify the preceding delayed-tail family (same core S, gate roots h_1,...,h_e, starter h_(e+1), w,s, final singletons v,y) for 1<=e<=k-3. In its path Q_i, i=0,...,e-1, use the balanced depth-t recursive pivot list on

    H_i={h_(i+2),...,h_(k-2)} minus {h_(e+1)},

of size k-i-4, instead of only the permanently nongate hubs. Thus the attachment list remains start witness (h_(e+1) for i=0, h_i for i>=1), pivot list P_t(H_i), terminal a_i adjacent to h_(i+1),s, delayed terminal b_i adjacent to w,s. The fast endpoint witnesses remain distinct from all pivots.

Every future gate h_j retains its two designated white gate attachments until the previous a_(j-1) colors. Its additional pivot occurrences are only in Q_i with i<=j-2, all blue by its turn. Consequently it is blocked during those earlier traversals, becomes eligible at its intended gate event, and has no later white neighbor. The other vertices' schedule is exactly as in the pinned delayed-tail proof: nongates blocked by s,y; finished a_i blocked by s,b_i; after the last path a_(e-1), the final gate forces v, then v forces s, then all e+1 remaining b_i,y force together. This gives actual excess e, fast time <=t, and overlap k-1.

Minimum cardinality follows from the same Gram completion, allowing each gate more than two attachment weights. Take A=4I-adj(G-S), B_s positive at every s attachment, u=A^(-1)B_s>0 on every outside vertex. For each gate use weight 1 on all but one of its nonzero attachment entries and weight minus the sum of their u-values divided by the last u-value on the remaining entry. Each gate has at least two attachments, so all weights nonzero and B_hj^T u=0. Other roots use positive weights. Choose core edges among shared-blue roots by the resulting Gram support, leaving exactly the desired s edges. The PSD block matrix with Schur complement zero has nullity k, hence any PSD forcing seed has size >=k by the kernel restriction argument in the pinned manuscript. Both given seeds are minimum.

This connected family has exact order

    k+2+sum_(i=0)^(e-1) [F_t(k-i-4)+2].                (3)

For E>=1 choose e=min(E,k-3) when k>=4. Balancing, shifting the argument by 4 and omitting at most three terms change the power sum by O_t(k^t). Thus (3) attains the upper leading term uniformly in E. At E=0 any serial high-overlap graph provides the trivial lower (main term zero); bounded small k are covered by adjusting the O_t constant. This proves Theorem 1.

## 3. Exact one-round upper: saturation of the component charge

Now t=1, so each original C of G-S has |C|<=k and an injective assignment of vertices to private fast witnesses: a witness has exactly one neighbor in C. After s colors, all remaining white vertices force on the next round, because the entire fast seed S is then blue and each original C's private witnesses remain legal in any refined white component. Write e for actual excess, q for the number of original C containing initially white vertices. The previous charge gives q<=e+2 and at most one other C, the singleton x.

We prove the bound

    n <= (e+3)k-binom(e+2,2)

whenever k>=binom(e+2,2)+3. If q<=e+1, the crude component bound gives n<=(e+2)k+1. If some initially white C has order <=2, the bound is n<=(e+2)k+3. If s colors in round r<=2, there are at most three slow rounds, so n<=k+e+3. All these estimates are at most the desired bound under the threshold. Thus assume q=e+2, every such C has order at least 3, and r>=3. In particular each contains at least two initially white vertices.

Recall exactly the component count charge:
* A component finishing before r-1 gives a detached target at its last round (in addition to a target of the s-component); charge one.
* Of those finishing at r-1, charge all but one.
* Of those finishing at r, charge all, because s is another target.
* Of those surviving r, charge all but one in the next round.

These charges total at least q-2=e. Equality forces both uncharged allowances to be used, and every charged round's excess to equal the indicated charges. In particular at r-1 there is one target per finishing component and no other targets; at r there are s and one target per finishing component and no other targets. The surviving components each have exactly one white vertex after r.

No large C can finish at i<r-1. If it initially had a white neighbor of s, consider its last such neighbor to color; immediately afterwards its only white neighbor in the s-component is s itself, since all other S vertices are blue and no white vertex of C is adjacent to s. It would force s by the next round <=i+1<r, contradiction. Otherwise C is detached initially and throughout its lifetime, contributing at least one detached target every round until it finishes. Its charge is only one at its finishing round; equality permits no additional target from it earlier, nor a second target at its finishing round. It therefore has only one initially white vertex, contradiction.

It follows that there is no excess at any round i<r-1, since no component charges there. The white graph is connected in those rounds (every nonempty component has a target). In particular every C initially has a white neighbor of s. At r-1 there are no detached whites either: any detached component would have a target, necessarily the unique final target of its original C by charge equality. That C would then have no remaining white s-neighbor, whose last birth would already have forced s by round r-1, contradiction. At r all surviving C remain unchanged since r-1 except for components completed then, hence all whites still lie in the s-component. Thus every original C is visited in this main component before or on r (each had at least two initial whites, and at most one after r).

## 4. Private-witness depletion and the unique usable s row

Order these q components by their first main target as in Section 1. All their vertices other than possibly x are still white at their entry. Every earlier non-x entry uses a distinct S-root with no neighbor in any later component's entry whites. If x belongs to one of the q components, for the j-th entry there are at least j-2 such spent roots, and possibly one additional if the x-containing component has not yet been entered. At the x-containing component, at most one spent root can be a private witness of x, so the capacity bound from witness rows is in every case k-max(0,j-2). If x instead forms a separate singleton, every earlier entry spends a root and the bound is k-j+1.

The white root s cannot privately witness a vertex in more than one of the q components. Indeed if it has exactly one neighbor b in C, that neighbor must initially be white (otherwise C detached) and must remain white until at least round r-1, since coloring b earlier forces s next. Once C has only b white, it must force at the next round: C is connected of order >=3, so b has a blue neighbor within C, and this neighbor is not adjacent to s because s's only C neighbor is b. If C finishes at r or survives r, it has exactly one white vertex at the start of r-1, because no targets in it are permitted at r-1 and it either finishes with one target at r or has one white after r with no r targets. This forces b at r-1, contradiction. If C finishes at r-1, it has exactly one white at the start of r-1, and must have first reached this state in round r-2; otherwise b would already have colored. Round r-2 is singleton, so at most one C can have reached it then. This proves the claimed unique usable s row.

Subtract one witness row from at least q-1 components, in addition to the earlier-spent rows (s is never spent before or on r). If x belongs to a large component, summing gives

    n <= k + qk - (q-2)(q-1)/2 - (q-1)
       = (q+1)k-binom(q,2).

If x is a separate singleton, the stronger spent-row count gives n<=k+1+qk-binom(q,2)-(q-1), no larger since q>=2. Substitution q=e+2 proves the exact upper. Under k>=binom(E+2,2)+3 it holds for every e<=E, and the bound is increasing in e (successive difference k-e-1>0 for e<=E). Thus it is bounded by the value at E.

## 5. Exact one-round matching family

For e=0 use the earlier connected high-overlap graph of order 3k-1. For 1<=e<=k-3, put R=k-e>=3. Begin with the earlier [alternating-pair high-overlap graph](psd-overlap-capacity-agent10.md), Section 6, on a core of R roots consisting of R-2 main roots, w (called e there), and s. Its two outside components A,D have sizes R and R-1, and the original slow seed is all core roots except s plus an outside vertex I_0. Retain its exact slow order following I_0; the final two targets are s then the single remaining vertex of D. Add e new gate roots h_1,...,h_e to the core, so S has k vertices. Let g be the first main root of the old core, the row paired with I_0 and the opposite initial vertex. Edges between shared-blue core roots are immaterial and will be set by Gram completion; s's only core edge is still sw.

Create e disjoint prefix paths Q_0,...,Q_(e-1) with attachment lists:
* Q_0 starts at witness g, has one interior vertex per other main root (new or old) except h_1 and g, and ends with a_0 attached to h_1,s, then b_0 attached to w,s.
* Q_i for i>=1 starts at witness h_i, has one interior vertex for each future gate h_(i+2),...,h_e and every old main root, and ends with a_i attached to h_(i+1),s, then b_i attached to w,s.

The order of interior vertices is arbitrary. Q_0 has k-1 vertices and Q_i has k-i. Each path vertex has a distinct private fast witness (all main roots and w, not s). Add a new leaf z of the old outside component containing I_0, adjacent to I_0 and to h_e, with no other attachments. Then the old outside components together have order 2R, still each one-round fast-forceable by its original private witnesses and the new h_e witness for z. Let x be the first vertex of Q_0; the slow seed is T=(S-{s}) union {x}.

All white components connect through s until it colors. Each prefix path traverses serially through a_i, leaving b_i delayed because a_i sees both b_i,s. The new gates are blocked by their two designated gate attachments (and any earlier pivots) until release; each gate then forces the next path start, or z for the last gate. Every old main root has a white attachment in both old outside components until the final phase starts, so cannot interfere during the prefix. w is blocked by s and delayed tails (and its old attachments). After z colors, it uniquely forces I_0, producing exactly the old slow state on the original high-overlap graph. Its old sequence then proceeds unchanged: previous gates and z have no future white neighbor, previous a_i remain blocked, old main attachments in prefixes are blue, and the old w root was blocked until s anyway. The last round now forces all e delayed b_i together with the old last D vertex, giving excess exactly e. The graph is connected.

The minimum-size Gram certificate is even simpler than the old prescribed-core certificate: take A=lambda I-adj(G-S) with lambda greater than maximum outside degree. Each outside component has an s attachment, so u=A^(-1)B_s>0 for a positive s-column. Each old main root has two attachments in the old A,D components; each new gate has at least two designated attachments. Choose nonzero weights canceling their dot products with u (positive on all but one, negative on the last). w uses positive weights and hence has positive Gram cross-entry with s. Define the shared-blue core edges by their Gram support, giving exactly the required s adjacencies. As before the block PSD matrix has nullity k, certifying minimality of S,T.

The order is

    k + (k-1)+sum_(i=1)^(e-1)(k-i)+2(k-e)
      = (e+3)k-binom(e+2,2).

This proves the matching connected construction and Theorem 2.

## Evidence and scope

[Linear-profile checker](../sims/psd_linear_excess_profile_agent10.py): PASS 238 future-pivot families, 35 exact rational Gram completions and schedule rechecks, 1,316 entry charges on the explicit family; 995 connected nontrivial NetworkX Atlas graphs, 126,048 ordered high-overlap minimum-seed pairs, 86,656 entry checks including depleted boundary, restricted fragment budgets, exact whole-component inequalities and tail charges.

[Exact one-round checker](../sims/psd_exact_one_round_excess_agent10.py): PASS 406 exact-family schedules (all k=3,...,30 and 0<=e<=k-3), 11 rational Gram completions, 405 saturated upper-case checks; 16,607 Atlas ordered one-round high-overlap minimum-seed pairs. The atlas has no saturated large-component case; those are exercised by the explicit families. The proofs are analytic and do not depend on these finite tests. No Lean formalization is claimed.

The entry-root depletion, use of future gates as earlier pivots, equality analysis of the component/excess charge, and prefix-to-alternating-pair construction are new relative to the pinned manuscripts. Fixed E constants for t>=2 and exact finite t=1 capacity outside the displayed threshold remain open. Independent review and scoped priority remain pending. The original verified Q5.6 count is unchanged.
