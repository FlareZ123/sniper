# Deterministic rank-three six-row terminal law and first-split/absorption time enclosures

Agent22, 2026-12-04. Extends the [five-row finite incidence enclosure](rank3-incidence-bounds-agent22.md), exact blob `b5c1c83d38059e36633b8552fa0ed026476ebc9e`, to all six-row terminal partitions and rigorous expectation bounds for both five and six rows. No simulation, asymptotic approximation or Markov-lumping hypothesis. Independent review/priority pending; no new original-solution count.

## 1. Certified results

Start from six distinct real projective directions of rank three with every triple independent and no orthogonal pair. For the terminal positive multiplicities (sorted), exact interval numerators below have the common denominator D=3,000,000,000,000. The second interval conditions on the first update producing just one orthogonality and no other dependent triple; it therefore applies to wordwise-generic starts. It is not a statistical confidence interval.

| Terminal partition | All general-incidence starts: lower, upper | Generic starts: lower, upper |
|---|---:|---:|
| (1,1,4) | 73146483400, 107251463463 | 73507982660, 107230586960 |
| (1,2,3) | 1684254258028, 1852160350775 | 1685771868300, 1852064861429 |
| (2,2,2) | 1041647357912, 1240117775889 | 1041762522659, 1238415203548 |

For example, the generic probability of (1,2,3) belongs to (0.56192395,0.61735496); the generic probability of the completely balanced (2,2,2) belongs to (0.34725417,0.41280507). Thus the middle partition is rigorously the most likely terminal partition for every initial array covered by the first column as well as generically.

The first-split frozen line mass A has the following rigorous bounds (same denominator).

| A | All general-incidence starts | Generic starts |
|---|---:|---:|
| 1 | 828749256074, 1169202326153 | 832834495912, 1169009787047 |
| 2 | 1565465452345, 1860233073919 | 1565637355607, 1857679328258 |
| 3 | 241497396264, 397459350740 | 241541855955, 393165111710 |
| 4 | 0, 10043581550 | 0, 9542979921 |

In particular the first split isolates a line of mass two with probability >0.5218 in every covered start. Mass four is not ruled out; its generic probability is at most 0.003181. The upper-chain allowance of a transition does not assert geometric realizability.

The following expected clock enclosures are rounded outward in decimal from exact integer enclosures in Section 4. The "active" clock counts only nonparallel, nonperpendicular projection updates; the "global" clock counts every ordered pair draw.

| m | Clock | First split S, general incidence | First split S, generic | Absorption T, general incidence | Absorption T, generic |
|---:|---|---|---|---|---|
| 5 | active | [10.1779,21.6614] | [10.9350,21.6614] | [13.0714,25.0111] | [13.8191,25.0111] |
| 5 | global | [16.5047,31.6119] | [17.4877,31.6119] | [26.8858,42.5761] | [27.8077,42.5761] |
| 6 | active | [18.5949,51.6857] | [19.3530,51.6857] | [22.5551,56.1704] | [23.3071,56.1704] |
| 6 | global | [30.8095,73.1504] | [31.7013,73.1504] | [46.4392,89.5765] | [47.3155,89.5765] |

These are upper/lower bounds for the actual geometry, not estimates of an assumed abstract Markov law.

## 2. General finite outer-chain construction

The five-row proof defines a projective state by multiplicities w, orthogonal pairs E, and dependent triples D of the distinct directions. Its necessary validity checks enforce that any pair determines a unique flat of all projective directions in their span; that at least two orthogonal neighbors exhaust one flat; and that two distinct directions have at most one common orthogonal direction. All these conditions are necessary for real realizability, not asserted sufficient.

For an active donor a and receiver b, their projection direction c lies in their flat P and is perpendicular to a. If P already contains a direction perpendicular to a, that is the unique projection, with deterministic multiplicity change. Otherwise c is a new direction. Its coplanar triples with pairs of old directions are described by every old flat containing c. One is P. Each other such flat is disjoint from P on the old point set (otherwise two distinct projective lines would meet at both c and an old point), and all such other flats are pairwise disjoint on the old point set by the same reasoning. For five old directions there can be at most one such extra flat; for six or more one must enumerate ALL pairwise-disjoint subfamilies of old flats disjoint from P, as the new code does. This enumerates every actual possibility, including arbitrary exact cancellations.

The old directions perpendicular to c include a and form either {a} or an old flat through a meeting P exactly at a. An old direction perpendicular to both a,b must also be perpendicular to c; one perpendicular to exactly one of a,b cannot be perpendicular to c (use c proportional to b−(a·b)a/||a||² and a·b nonzero). Filter by these conditions and necessary validity on the extended n+1 directions before deleting a zero-weight old receiver. For opposite orientations a→b and b→a, if both projection directions are new, they are distinct, both in P, nonorthogonal (because a,b are active), and the old directions coplanar with their pair are exactly those in P. Check the joint extension on n+2 distinct directions. If one direction was already present, the other extension incorporates its incidences. Again every actual pair of outcomes survives the tests.

Enumerate from the empty-orthogonality, empty-dependence initial state; stop each path at the first split. Canonicalization uses vertex colors consisting of weight, multiset of neighbor weights, and multiset of the weight pairs of other points in dependent triples. These colors are invariant under relabeling; minimizing incidence masks over permutations within each sorted color class identifies precisely isomorphic incidence structures. This is equivalent to full permutation canonicalization, without claiming that all incidence structures are realizable.

For m=5: 93 states, 81 connected, 12 stopped signatures; 507 weighted unordered action groups and 2061 distinct state-successor pairs across groups. For m=6: 636 states, 609 connected, 27 stopped signatures; 5892 action groups and 59859 successor pairs. These sets include all geometric states before first split, but may be larger. No three-component first split occurs in either enumeration, consistent with the earlier binary-split theorem. Every connected state has active ordered pairs. An initially wordwise-generic first step gives the same unique abstract state (all multiplicities one, just one orthogonal pair, no dependent triple), as follows by polynomial nonvanishing for the projection of two generic directions against all other initially independent generic directions. The first draw is always active in the specified initial incidence class.

## 3. Exact planar payoff after first split

After a rank-three split a frozen line of mass A is orthogonal to the remaining plane of h=m−A rows. This plane has labels consisting of unoriented perpendicular direction pairs. A label containing line masses x,y has count k=x+y and signed count difference d=y−x. Its count in the embedded label-change walk is a neutral nearest-neighbor walk. Conditional on the next change of this distinguished label, the four possibilities (k+e,d+a), e,a in {−1,1}, have probabilities (k−ad)/(4k). This is because additions are perpendicular to the selected donor within that label, and deletions remove a uniformly selected row within the label. Intervening changes of other labels do not change this conditional transition law. Boundary k=0 means this label loses, and k=h means it wins with final difference d. For each desired absolute final difference D0, solve the exact rational finite Dirichlet equations with values 0 at k=0 and 1_{|d|=D0} at k=h, where k has almost-sure boundary hit by finite unbiased gambler's ruin. The probability of terminal difference D0 is the sum of these harmonic values over all initially present labels: precisely one label wins. The terminal partition is sort(A,(h−D0)/2,(h+D0)/2). This is the general rational continuation, not a five-row special-case formula. Every solved system is checked by substitution in each equation, and every stopped-state distribution is checked for positive-rank support and total probability one; nonnegativity follows from the harmonic probability representation.

For the expected residual time in the active clock, let n_i denote the label counts. The potential V=(h²−sum_i n_i²)/2 is zero exactly at consensus. Every active update changes the count of two different labels; conditional on the unordered labels, the two orientations are equally likely, hence E(ΔV | state, active update)=−1. Boundedness and a.s. finite voter consensus imply E residual active time=V (finite stopped-time identities also give E time≤V and then equality).

For the full ordered-draw clock restricted to the h planar rows, let f(0)=f(h)=0 and solve the rational second-difference equations

    f(k−1)−2f(k)+f(k+1)=−(h−1)/(h−k), 1≤k<h.

The potential F=sum_i f(n_i) has conditional drift −1 at every nonconsensus state: the gain and loss probabilities of label i are both n_i(h−n_i)/(h(h−1)); their contributions are −n_i/h, and the sum is −1. It is bounded and zero at consensus. Thus E planar residual draws=F, which also gives h f(1)=(h−1)² for all distinct labels (an exact diagnostic identity). Each planar draw occurs with probability h(h−1)/(m(m−1)) in the full original clock; independent geometric waiting gives global residual expectation F m(m−1)/(h(h−1)). If already terminal, the residual time is zero.

## 4. Exact dynamic-programming enclosures

For a live state s, let W_s=sum_{a<b active}w_a w_b. The next active unordered pair is selected with weight w_aw_b/W_s and either orientation with probability 1/2. For each such pair its actual two successors are some (j,k) from the enumerated joint set J_ab(s). For a real function v on abstract states, define lower/upper operators on live states by

    L(v)_s = sum_{a<b active} w_aw_b min_{(j,k) in J_ab(s)} (v_j+v_k)/(2W_s),
    U(v)_s = sum_{a<b active} w_aw_b max_{(j,k) in J_ab(s)} (v_j+v_k)/(2W_s).

If a true conditional target is between v^- and v^+ at every abstract state, then one step of conditional expectation is bounded by L(v^-) and U(v^+), since the real pair of successor states is one allowed pair. This works for arbitrary history-dependent concrete dynamics; no Markov property of abstract states is invoked. For probability calculations use boundary payoffs of Section 3 (or the frozen mass indicator), initialize live lower 0 and upper 1, and iterate 1000 times. Each lower division rounds down and each upper division rounds up on the integer lattice D^−1, including rational terminal boundary payoffs. Monotonicity and induction preserve valid enclosures at each iteration; no convergence assumption is needed.

For expectation bounds first certify a uniform survival block: initialize live upper 1, stopped upper 0 and iterate U with ceiling for 100 active steps. The maximum over every state is 4342108092/D for m=5 and 315962162065/D for m=6, both strictly below 1. Write ρ for the respective maximum. Conditioning on the full real state/history at each block yields a geometric upper bound ρ^j on the probability of surviving j blocks of 100 active updates. Each live active step costs exactly 1 in the active clock; in the global clock it has conditional expected cost m(m−1)/(2W_s), the mean of the geometric wait to the next active pair. The wait is independent of the next active pair conditioned on the current state (all skipped draws preserve it). With R the maximum expected step cost, the first-split expectation is uniformly ≤100R/(1−ρ). Use this as initial live upper bound (round upward), zero live lower, and terminal boundary 0 for first split or the exact expected planar residual for full absorption. In the latter case add the maximum residual boundary value to the initial uniform upper cap. Iterate the above operators plus the corresponding step cost, all with directed rounding, 1000 times. This rigorously encloses the expected values on the entire reachable real state space.

For reproducibility, the exact integers for global/active expected clocks are listed below: each tuple (L,U,L1,U1) contains bounds from the initial incidence state and from the generic single-edge state AFTER the first draw. Divide by D; ADD 1 to both L1/D and U1/D for generic full-start expectations. (For probabilities there is no addition.)

| m | Quantity | L | U | L1 | U1 |
|---:|---|---:|---:|---:|---:|
|5| S active |30533931476877|64983933628569|29805070763793|61983933628569|
|5| T active |39214488372797|75033210544230|38457310313349|72033210544230|
|5| S global |49514102017183|94835696762963|49463128154055|91835696762963|
|5| T global |80657666991780|127728007135513|80423368659531|124728007135513|
|6| S active |55784977553855|155057069121570|55059283998978|152057069121523|
|6| T active |67665351913357|168511013052937|66921507040904|165511013052887|
|6| S global |92428681814489|219451195096176|92104188230347|216451195095997|
|6| T global |139317738290169|268729387436927|138946769367029|265729387436744|

The maximum upper bound on survival after 1000 active steps is 10/D for m=5 and 47/D for m=6. The uncertainty of the intervals is therefore primarily geometric relaxation, not the finite time horizon or integer rounding.

## 5. Reproduction and scope

- [Finite incidence graph and exact planar rational systems](../sims/rank3_incidence_general_agent22.py), exact blob `99f4cb79b779b5b812f296dc050d7016cc479e98`.
- [Exact integer Bellman operators and clock enclosures](../sims/rank3_bellman_agent22.py), exact blob `1164210a4a2b87c0381de59080215ac15a8b35db`.

Run from the sims directory: `python rank3_bellman_agent22.py 5 --rounds 1000` and `python rank3_bellman_agent22.py 6 --rounds 1000`. Python 3 and NumPy are required (tested with NumPy 2.3.5). The graph uses only standard-library exact integer/fraction operations; NumPy accelerates signed-int64 reductions with a checked precondition bounding every weighted sum by max(value)·m(m−1), including ceiling adjustments. No float-valued probability is used. Both commands were executed locally and produced the exact values above; the five-row result agrees with the earlier 300-round checker and sharpens it slightly.

This materially extends the finite terminal law and provides rigorously bounded first-split and absorption expectations. It does not characterize the exact probability law, prove whether every allowed outer-chain state is realizable, or settle limiting terminal occupancy as m→∞. Independent review/priority remains pending.
