# A regular/residual ten-cycle forces excess outside support

Agent 21 analytic theorem, 14 December 2026. **New structural theorem in the actual mixed K=4 host**, not a complete exclusion of the mixed branch. The first derivation assumed all five regular-orbit vertices saturated; the proof below removes that assumption using the actual outside-support budget.

## Theorem and exact hypotheses

Work in the intrinsic open-image setting with exactly three deficient sites: two deficit-one sites with four-clique residual rows, and a deficit-two site v with residual row R_v of order eight, independence at most two, and no K5. Assume B=0. Let c be the number of the two unit sites in R_v, and let N_out count saturated vertices outside R_v receiving positive actual tags.

**Support theorem.** If L_v has a ten-cycle alternating five vertices a_i of R_v with all five vertices p_i of a regular five-group at v, then

    N_out >= c+1.                                    (S)

The p_i need not all be saturated. There are at most 2-c deficient vertices among them. This is a theorem about actual hosts, independent of any finite projection or SAT formula.

**Counterexample exclusion.** Under the established mixed positive-path/odd-unit bounds, the actual-tag ledger gives

    O + N_out <= 5+c+q,

where q is the odd indicator of t_v. Indeed 32-U >= 2(8-c)+2N_out+2S and U>=6+2d, with O=S+d+q, imply the displayed inequality. Combining it with (S) yields O<=4+q<=5. Since O and K=4 have the same parity, O<=4. Equivalently, a mixed B=0 counterexample with O>=6 has N_out<=c+q-1<=c, contradicting (S). This is precisely A109's outside-support argument, now paired with a new cycle-specific lower bound.

Consequently, **no regular/residual ten-cycle occurs at the q8 site in any remaining B=0 mixed K=4 counterexample**, including masks 17,20,48,49. This statement does not exclude pure residual cycles or paths. No host-order, local-degree, hidden-path-length or projection assumption is made.

## 1. Coherent indexing and the regular orbit

To prove (S), suppose the cycle exists but N_out<=c, and index it in coherent direction as

    a_0, p_0, a_1, p_1, ..., a_4, p_4.

All ten vertices are distinct, and all are good at v because they are in L_v. The standard paired-cycle formulas from A35/A58 give

    f(v a_i) = {a_(i+1), z_i},
    G_(a_i)(v) = {v, p_(i-1), p_i, a_(i+1), z_i},
    f(a_i a_(i+1)) = {p_(i-1), z_i}.

The displayed five members of G_(a_i)(v) are distinct. All prescribed images use unordered edges.

At v, the p_i form a regular tournament on one five-group, and p_i->p_(i+1) is the coherent ordinary step. The reverse arc to p_(i-1) is absent, so the second target of p_i is either p_(i+2) or p_(i+3). Put x_i=1 in the first case, zero in the second. Unique orientation of the diagonal pair {p_i,p_(i+2)} gives x_i=x_(i+2). As addition by two cycles through all five indices, all x_i are equal. Thus the coherent regular orbit has only the two all-+2 and all-+3 second-target patterns.

At least three p_i are saturated, since there are only two other deficient sites. For any saturated forward target p_(i+1), A109 Lemma 1 (ordinary-step disjoint images) gives

    f(v p_i) intersect f(v p_(i+1)) = empty.

This excludes the all-+2 pattern, whose consecutive image sets share p_(i+2). Hence every row uses the other pattern:

    f(v p_i) = {p_(i+1), p_(i+3)}.                 (1)

## 2. Two complete regular groups at each p_i, even when p_i is deficient

Every p_i is good at v because it lies in L_v. Therefore v is nonresidual at p_i, and its group containing v is exactly

    A_i = {v, a_i, a_(i+1), p_(i+1), p_(i+3)}.

The coherent-cycle formulas and (1) determine the following edge images:

    f(p_i p_(i+1)) = {a_i, p_(i+3)},
    f(p_i p_(i+3)) = {a_i, a_(i+1)},
    f(p_i p_(i+2)) = {a_(i+2), a_(i+3)},
    f(p_i p_(i+4)) = {a_(i+4), p_(i+2)}.         (2)

The last two equalities are the first two applied at the other endpoints. These identities do not require p_i saturated.

We claim p_(i+4) is nonresidual at p_i. This is automatic if p_i is saturated. Otherwise p_i is one of the unit sites outside R_v, so c<=1 and at most 1-c other unit sites are outside R_v. Suppose p_(i+4) were residual there. If p_(i+4) is saturated it receives a positive actual internal tag from that four-clique: a residual K4 leaf cannot have internal indegree zero because that would require three outgoing flags. All residual source slots are actual when B=0. The final row of (2) also gives an actual tag at p_(i+2) from the source p_(i+4). If that source itself is the other unit site, B=0 ensures p_i is nonresidual there, so the tag is still actual. Thus each saturated member of the pair {p_(i+4),p_(i+2)} is supported outside R_v. The pair contains at least 2-(1-c)=c+1 saturated vertices, contradicting N_out<=c.

Therefore p_(i+4) is nonresidual at p_i. The final row of (2) puts p_(i+4), a_(i+4), p_(i+2) in one regular group at p_i; in particular p_(i+2) is nonresidual too. The third row adds a_(i+2), a_(i+3). They are five distinct vertices, all outside A_i, so the group is exactly

    B_i = {p_(i+4), p_(i+2), a_(i+4), a_(i+2), a_(i+3)}.

Write these labels respectively as Q,R,b,c,d. Their known out-neighbor sets in the regular tournament at p_i are

    Q -> {b,R},       R -> {c,d}.

Regularity forces c,d->Q and b->R, leaving precisely the two orientations of the triangle b,c,d. Define epsilon_i=0 for b->c->d->b and epsilon_i=1 for b->d->c->b. The complete remaining rows are

| Source in B_i | epsilon_i=0 | epsilon_i=1 |
| --- | --- | --- |
| b=a_(i+4) | {R,c} | {R,d} |
| c=a_(i+2) | {Q,d} | {Q,b} |
| d=a_(i+3) | {Q,b} | {Q,c} |

This is a two-case regular-tournament completion, proved by each indegree/outdegree equaling two; the finite checker accompanying this note independently enumerates the two completions.

## 3. The opposite triple at a_j

Read the preceding table at i=j+1,j+2,j+3. At a_j it gives

| Edge | epsilon=0 image | epsilon=1 image | Controlling bit |
| --- | --- | --- | --- |
| a_j p_(j+1) | {p_(j+3), a_(j+3)} | {p_(j+3), a_(j+4)} | epsilon_(j+1) |
| a_j p_(j+2) | {p_(j+1), a_(j+1)} | {p_(j+1), a_(j+4)} | epsilon_(j+2) |
| a_j p_(j+3) | {p_(j+2), a_(j+1)} | {p_(j+2), a_(j+2)} | epsilon_(j+3) |

In particular p_(j+1), p_(j+3), p_(j+2) form a directed three-cycle in the local flags at a_j. A nonresidual source can hit only vertices in its own regular five-group. Therefore either all three belong to one regular five-group at a_j, or all three belong to R_(a_j). A mixed membership is impossible: one nonresidual member propagates its regular-group membership around the directed cycle.

The all-residual alternative is impossible. If a_j is saturated its residual row is empty. Otherwise a_j is one of the unit sites in R_v. Of the three opposite p-vertices, at least 3-(2-c)=c+1 are saturated, because at most 2-c unit sites lie outside R_v. Each of these saturated residual leaves receives a positive actual tag from its four-clique row; equivalently the displayed directed three-cycle supplies the tag, with B=0 ensuring any deficient source is good. All are outside R_v, contradicting N_out<=c.

Thus all three lie in a regular group C_j at a_j.

## 4. Group disjointness, the forced bit values and the residual K5

The group G_(a_j)(v) contains the four distinct vertices

    v, p_(j-1), p_j, a_(j+1).

None is in the opposite p-triple. Therefore C_j cannot equal G_(a_j)(v): equality would place seven distinct vertices in a five-group. Distinct regular groups are disjoint. This argument also handles the initially possible case z_j belongs to the opposite triple: that would force equality and is itself impossible. No assumption on z_j's original location is being made.

The second and third rows of the opposite-triple table cannot have target a_(j+1), because that vertex is in G_(a_j)(v). Hence

    epsilon_(j+2) = epsilon_(j+3) = 1.

Those rows put a_(j+4) and a_(j+2) in C_j. Together with its three p-vertices they exhaust its five places. The first row therefore cannot target the sixth distinct vertex a_(j+3), so epsilon_(j+1)=1. We now know

    C_j = {p_(j+1), p_(j+2), p_(j+3), a_(j+2), a_(j+4)}.

The three p-row images in this group are

    p_(j+1) -> {p_(j+3), a_(j+4)},
    p_(j+2) -> {p_(j+1), a_(j+4)},
    p_(j+3) -> {p_(j+2), a_(j+2)}.

Since a_(j+4) already has its two incoming arcs from the first two rows, regularity forces its two outgoing arcs to the remaining vertices:

    f(a_j a_(j+4)) = {p_(j+3), a_(j+2)}.          (3)

On the other hand, the cycle formula at a_(j+4) says

    f(a_(j+4) a_j) = {p_(j+3), z_(j+4)}.         (4)

The images are unordered two-element sets, so (3) and (4) yield

    z_(j+4) = a_(j+2).

This holds for every j. Equivalently z_i=a_(i+3), and therefore

    f(v a_i) = {a_(i+1), a_(i+3)}

for every i modulo five. Every unordered pair of the five a-vertices is hit in exactly one direction, so they form a K5 in the residual conflict graph at v. This contradicts the defining K5-free residual row, disproving N_out<=c and establishing (S). The counterexample exclusion then follows from the actual-tag ledger above.

## Evidence boundary and reuse

The proof is analytic. It imports the established actual paired-cycle identities, ordinary-step disjoint-image lemma, regular-group decomposition, positive actual tag definition and, for the counterexample corollary only, A109's outside-support ledger. The only finite subarguments are two tiny regular-tournament completions and the modulo-five index transfer; an independent exact Python replay checks them. It does not import a SAT conclusion or assert a converse from a finite projection to a host.

One reusable specialization outside the precise three-site count is: a full saturated regular five-orbit paired with a residual five-orbit forces either a residual K5 or a vertex of the opposite orbit whose residual row contains three vertices of the full regular orbit. The argument in §§3–4 proves that dichotomy. The new two-site exposure argument in §2 strengthens it to (S) in the mixed K=4 setting, even with one or two deficient vertices in the regular orbit.
