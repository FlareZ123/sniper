# Four-unit bound in the parity-refined peripheral incidence model

Agent 36, 2026-12-14, issue #5106. Author-level analytic lemma under A39's retained-representative and terminal-contact hypotheses. Independent persistent-identity review pending. This is an intermediate bound; the [complete all-L-bipartite exclusion](peripheral-l-bipartite-exclusion-agent36.md) combines the positive-cost and zero-cost refinements.

## Statement

Use the reduced connector/group incidence graph, retained representatives, and notation of [A39 port peeling](peripheral-port-peeling-agent39.md). Every retained representative has `p(z)=0`. Let `U` be their number, `beta` the cycle rank of the reduced incidence graph, `r_M` the sum of full marked-group ranks, and `E_M` their total marked cost (or any larger nonnegative global total). Then

    U <= beta + r_M + E_M + 4.                    (T)

Consequently A39's rank-payment inequality gives

    f_L + r_bad <= rho + E_M + 4.                 (F)

If every far-containing `L_J` is bipartite, a negative peripheral component has `E_J <= 4`. Conditional on the inherited A59/A81 lower exclusion `E_J >= 4`, the only remaining possibility is `E_J = 4` (and A39 already requires at least three far-containing connectors).

## Assumptions used from A39

1. A piece has one or two retained far representatives; with two, their terminal parity functions are complementary.
2. The reduced incidence edges are distinct `(piece, marked group, mark parity)` triples. Each global marked group is connected, and `q_g = 2m_g-p_g >= 0`, with `p_g <= v_g`.
3. A retained representative has at most one even (length-two) terminal **in each marked group**, because `p(z)=0`. Odd terminals are length three and have the opposite bipartite parity.
4. Every pair of representatives in distinct pieces has one of two contacts: a shared mark, even for one and odd for the other; or a marked edge between their even terminals. A marked edge stays inside one group; loops are absent.
5. A39's anchor/minimal-piece construction is valid. Start with one double root if any double exists, otherwise one single root. If a double has only one reduced incidence edge to the root's groups, add one such deficient double as second anchor, together with all of its groups. Every remaining piece has at least its number `w` of representatives in edges to the anchor base.
6. Add the remaining pieces and their groups. A piece is minimal when its number of edges to already present groups is exactly `w`. All those old edges are anchor-base edges, called its signature. Contacts between two minimal pieces, or between a minimal piece and an anchor, use only signature groups and signature parities of the minimal piece.

Write `w0` for the anchors' representative count, `r0` for the rank of the anchor base including its full marked groups, and `N_min` for the number of minimal pieces. A39's attachment calculation is

    beta+r_M >= r0 + U-w0-N_min.                 (1)

A minimal piece is exceptional if some retained representative has no even terminal in its signatures. There is at most one exceptional piece: their respective no-even representatives could not contact each other. Every other piece is normal.

## 1. Sole-even-terminal collision lemma

Suppose all possible contacts between representatives `x,y` must use groups in a set `C`. Suppose, over those groups, the only even terminal of each representative is the **same mark `a`**. Then `x,y` cannot contact.

For a shared contact its even endpoint must be `a`, but `a` is even for both representatives and cannot also be odd in either bipartite piece. A marked-edge contact would have both endpoints `a`, a forbidden loop. This also applies when one or both representatives have even terminals in other groups: those groups are excluded by the stipulated contact support.

This elementary lemma applies to any normal minimal representative and any root representative whenever all of their contacts are confined to one group and both have that same unique even mark there. The unused second representative of a double piece does not create another terminal for the particular pair being tested.

## 2. A sharper normal-piece count

As in A39, the group sets of the normal minimal pieces have size at most two and pairwise intersect. Distinct size-two sets cannot occur: in their sole common group choose the two representatives even in their respective other groups; neither has an even terminal in the common group. Thus all size-two sets, when present, are equal, and the singleton sets coincide and lie inside that pair. There is a group `g` common to all normal pieces.

Let `N` be the number of normal pieces. Let `D` be the number of normal doubles whose two signature edges both concern `g`; the two edges then have opposite parities. Such a double contributes two distinct even marks in `g`. Every other normal piece has one signature parity at `g`, and contributes one even mark in `g`.

All these contributed marks are distinct across pieces. If two coincided, take the two representatives even at that mark. Among common signature groups each has just that one possible even terminal: any second signature group, if present, is odd for the chosen representative. The collision lemma applies.

The `T=N-D` contributed marks from pieces having only one signature parity in `g` form a clique of the marked graph. Indeed their chosen representatives have no odd terminals in `g`, no even terminals in any other common signature group, and hence can contact only by the marked edge between their respective even marks.

For a connected marked group,

    q_g >= v_g-2+2 rank(g).                      (2)

In particular `v_g >= N+D`. If `D>=1`, this gives `N <= q_g+1`. If `D=0,N>=3`, the clique gives

    q_g >= N-2+(N-1)(N-2) = N(N-2) >= N.

For `N=1` the bound `N<=q_g+1` is immediate. The sole exceptional count case is `N=2,D=0,q_g=0`, where `N=q_g+2`. It follows that

    if E_M>0: N <= E_M+1,  N_min <= E_M+2;       (3)
    if E_M=0: N <= 2,      N_min <= 3.           (4)

When `E_M=0,N=2`, the common group `g` is exactly one marked edge on the two contributed marks `a,b`, and both endpoints are charged. Every zero-cost connected marked group is either such an edge or an isolated mark: from `2m=p<=v` and `m>=v-1`, a nontrivial group must have `v=2,m=1,p=2`.

## 3. One-anchor cases

If the root is single, `w0=1`; in fact the stronger bound `w0-r0+N_min <= E_M+3` holds. For `E_M>0` this is immediate from (3). For `E_M=0,r0>=1` it follows from (4). In the remaining `E_M=r0=0` case, equality at 4 would require two normals and an exceptional. All pieces are singles, since the root selection prefers a double whenever one exists. The normals have sole group `g={a,b}` and even marks `a,b`. The exceptional's sole signature must also be `g`, odd at both `a,b`. If the root is odd at its incidence to `g`, it cannot contact that exceptional. If the root is even there, its unique even terminal, if present, is `a` or `b` and collides with that normal; without an even terminal it cannot contact either normal. Thus `N_min<=2` and the stronger additive 3 holds in every single-root case.

If the root is double, `w0=2`. When `E_M>0`, (3) gives the desired bound. When `E_M=0,r0>=1`, (4) gives it. Thus only

    double root, r0=0, E_M=0

needs attention. We show `N_min<=2` in this case.

Suppose instead that two normal pieces and an exceptional piece exist. The common group is the zero-cost edge `g={a,b}`, with the two normal even marks `a,b`. Neither normal has two signature parities in `g`, by the mark count above. The rank-zero root has only one incidence parity in every group.

If both normals are singles, their only signature group is `g`. The root representative even at the root's parity in `g` must have an even terminal there in order to contact either normal; it is `a` or `b`, so it collides with that normal. Hence at least one normal is a double with signature groups `g,h`, with opposite parities. All normal doubles have this same pair.

The root's parities at `g,h` must be equal. To see this, first suppose both normal pieces are doubles. If the root parities were opposite, take the root representative even at `g` and odd at `h`. Its even terminal in `g`, if it exists, is one of `a,b`; contact with the corresponding normal representative even at `g` is impossible by the collision lemma. If there is no such even terminal, neither normal g-even representative can be contacted. If one normal is a single at `a`, compatibility with that single forces the root's even terminal in `g` to be `b` (the sole edge is `ab`). The other normal's g-even representative is even precisely at `b` among `g,h`. To avoid that collision, the root must supply an even terminal at `h`, which again means equal root parities in `g,h`.

Now use the exceptional representative with no even signature terminal. It must contact both representatives of a normal double. Their respective even terminal groups are `g` and `h`, so the exceptional representative must be odd at an appropriate mark in each group. Its piece has at most two signature edges; these are therefore the odd edges at `g,h`, and it has no even signature terminal. The root representative odd at both `g,h` also has no even terminal on this signature support. They cannot contact, a contradiction.

Thus `N_min<=2`, and `w0-r0+N_min<=4`.

## 4. Two-anchor cases

Let `R` be the double root and `A` the deficient double selected as second anchor. The latter has exactly one incidence edge to the root's groups, at some group `g0`. Its representative odd at that sole incidence has to contact both root representatives through shared marks. Hence the root has two distinct actual even marks `a0,a1` in `g0`, one for each root representative, and these have opposite root parities. They both occur with the single same parity in `A`.

The other representative of `A` must have an actual even terminal `c` in `g0`. Otherwise it cannot contact the root representatives: its own even endpoint is absent, and their even marks `a0,a1` are both even, not odd, for it. The collision lemma further implies `c!=a0,a1`. Thus `v_g0>=3` and `q_g0>=1`, so `E_M>0`.

If `r0>=2`, (3) gives

    w0-r0+N_min <= 4-2+(E_M+2) = E_M+4.

Suppose `r0=1`. The two root parity edges at `g0` already account for this one cycle. Therefore:

- the root has exactly one parity edge at every other group;
- `A` has exactly one edge at `g0` and one edge at each of its new groups;
- no other group is incident to both anchors;
- all full marked groups in the base have rank zero.

Every normal minimal piece involves `g0`. A normal single or same-group double must use a group meeting both anchors, hence `g0`. For a normal double with two distinct signature groups `g,h`, both groups must meet `A`: if only one met it, take the normal representative odd in that group and the `A` representative odd at its sole parity there; neither has an even terminal on their common signature support. As `g,h` both meet `A`, and the only `A` group also meeting the root is `g0`, one of `g,h` must be `g0` and the other is an `A`-only group.

In each case every contact of a normal minimal piece to the root is confined to `g0`. Its one or two even marks in `g0` must therefore avoid both `a0,a1` by the collision lemma. Marks contributed by different normal pieces are distinct, as already proved. Thus

    v_g0 >= N+2, and q_g0 >= N.

Consequently `N_min<=N+1<=E_M+1`, and

    w0-r0+N_min <= 4-1+(E_M+1) = E_M+4.

This completes every anchor case. Substitution in (1) proves (T).

## 5. Equality chain for a negative all-L-bipartite component

Let `S` be the pre-discard representative count and `p` the sum of their singleton surpluses. A39 gives

    f+p+beta+r_M <= rho+S,
    S <= U+p,
    U <= beta+r_M+E_M+4.

Therefore

    f <= rho+S-p-beta-r_M
      <= rho+U-beta-r_M
      <= rho+E_M+4.

Negative defect gives `f>=rho+E_J+E_M`. Under the inherited `E_J>=4`, necessarily

    E_J=4,
    f=rho+E_M+4,
    d(P)=-1,
    S=U+p,
    U=beta+r_M+E_M+4,
    f+p+beta+r_M=rho+S.

Thus every step in the peeling, selected-cycle-space embedding, discarded-representative count, anchor-rank allocation and relevant marked-cost bounds must be tight. This is a necessary equality frontier, not an exclusion of E_J=4. In the mixed sector the direct consequence is `f_nonL-r_bad>=E_J-4` for negative defect.

## 6. Sharp abstract obstruction to replacing 4 by 3

The contact/incidence hypotheses alone permit equality with additive 4. This countermodel is **not an actual saturated graph**; in particular it does not encode same-hue four-path exclusion, charged-leaf saturation or within-piece far-pair witnesses.

Marked groups: `G={a,b}` with the edge `ab` and both endpoints charged, so `q_G=0`; two isolated groups `H={c}`, `K={d}`, each of cost zero.

Three pieces have representatives `r0,r1` (root double), `s` (normal single), `t0,t1` (exceptional double). Their even terminals and relevant odd terminals are:

| Representative | Even terminals | Odd terminals used |
| --- | --- | --- |
| r0 | b in G | c in H |
| r1 | c in H | a,b in G |
| s | a in G | none |
| t0 | b in G; c in H | d in K, if needed |
| t1 | d in K | a,b in G; c in H |

These are compatible with complementary parity functions in each double: root parities are G=0,H=1; exceptional-double parities are G=0,H=0,K=1. At most one even terminal occurs per group per representative.

All required cross-piece contacts exist in the abstract model:

| Pair | Contact |
| --- | --- |
| r0,s | marked edge ba |
| r1,s | shared a |
| r0,t0 | shared c |
| r0,t1 | shared b |
| r1,t0 | shared b |
| r1,t1 | shared c |
| s,t0 | marked edge ab |
| s,t1 | shared a |

The reduced incidence edges are R-G,R-H,S-G,T-G,T-H,T-K: six edges on six vertices, connected, so `beta=1`. All marked ranks and costs are zero, while `U=5`. Hence `U-beta-r_M-E_M=4`.

With root base G,H, S has one old signature edge and T has two old signature edges plus its new group K. T's t1 is the exceptional representative with no even old-signature terminal. This saturates the one-root-double, E_M=0,r0=0 bound with only one normal and one exceptional piece; it does not contradict the proof's exclusion of two normals plus an exceptional.

Therefore an additive-3 theorem must use further graph constraints, rather than only the stated reduced incidence/terminal model. In particular this model is a focused target for deriving the missing same-hue or charged-leaf cycle payment.
