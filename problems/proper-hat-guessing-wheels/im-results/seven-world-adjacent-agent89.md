# Seven separated hub worlds cannot share two adjacent exceptions

Agent 89, 2026-12-15; issue [#5205](https://github.com/FlareZ123/sniper/issues/5205).
**New exact restricted-family theorem, not an unrestricted W7 decision.**

Let the palette Q have eight colours, the rim be a cycle of length m >= 6,
and H be any seven hub colours. Suppose all rules in these seven worlds read
only the predecessor and the hub except at two common adjacent sites, where
their rules are arbitrary. Then the 21 pairs within H cannot all be
separated. In particular every winning eight-colour W7 strategy has, for
each fixed direction and each adjacent pair of sites, at least two hub
worlds with some exception outside those two sites.

This strengthens the earlier [all-eight-world exclusion](adjacent-tail-budget-agent89.md),
which works already at m>=5. It does not impose bijective or stationary
directional maps, and does not require the two exceptional sites to be
genuinely arbitrary in every world. Six-world subgroups, three common
exceptions, and unrestricted W7 are not excluded.

## 1. Tail and alternating-block setup

Number the exceptional sites 0,1. Site 2 and the subsequent L=m-3>=3 tail
sites are directional. We may pad ineffective guesses at directional
views with a legal colour different from the hub and predecessor; this
never destroys a hit or adds dependence on the successor.

For distinct a,y, use the three-site alternating block (a,y,a) at 0,1,2
with preceding colour y at the final rim site. Let H(a,y) be the eligible
worlds in H (avoiding a,y) in which these three sites all miss. Set
t(a,y)=|H(a,y)|. Each world has 42 legal ordered (a,y) and each of the
three sites hits at most seven; therefore

    sum_{a!=y} t(a,y) >= 7*21 = 147.                   (1)

For each fixed h,y with h!=y let P_h(y) be the preimage of y under
h's last-site directional map, p_h(y)=|P_h(y)|. It is a subset of Q
minus {h,y} and p_h(y)<=6. Define P_y=sum_{h in H minus {y}} p_h(y).
The last maps each have seven entries, hence

    sum_y P_y = 49.                                   (2)

For fixed h,y, the world occurs in H(a,y) for at most five of the seven
possible a!=y: a=h is ineligible and site 2 hits one other a.

If all pairs in H are separated, then for every pair h,k contained in
H(a,y) there is no proper all-miss directional tail of L edges from
a to y over D=Q minus {h,k}. Otherwise it concatenates with the
three-site block to a closed proper rim word missing both worlds.

The earlier [tail-budget lemma](adjacent-tail-budget-agent89.md#1-directional-tail-budget-lemma)
implies the following necessary conditions on every H(a,y):

* every pair of its multiplicities has sum >=2;
* every triple has sum >=6;
* it cannot contain four multiplicities equal to two.

Those conditions apply to arbitrary subsets of the seven worlds and
require only L>=2; the earlier proof uses common missed prefixes for
triples, a sharp two-step count, and the four-hub equality obstruction.
The new argument below makes additional use of L>=3.

## 2. Tight pairs constrain the same penultimate table

Suppose h,k occur together in some H(a,y) and p_h(y)+p_k(y)=2.
Write P_h,P_k for their last preimage sets. Consider any reachable
colour c after L-2 all-miss steps from a. Each directional pair relation
on the six-label set D is loopless and every row has at least three
entries. Since L-2>=1, at least three different c are reachable.

If c=y, there are five choices of an intermediate x for the proper
two-step continuation c,x,y. The penultimate maps can hit at most two
x and the last maps at most two, a contradiction. If c!=y, there are
four choices x in D minus {c,y}. All four must be hit by the two-step
rules. The last two potential hits and penultimate two must be disjoint
and effective; in particular P_h and P_k are disjoint, their union
has size two and lies in D minus {c,y}. Hence all reachable c lie in

    S_hk = D minus ({y} union P_h union P_k),

a three-set. There are at least three reachable c, so all of S_hk are
reachable. For every c in S_hk the two penultimate guesses on c are
precisely the two distinct labels of S_hk minus {c}.

This conclusion depends on the pair and target y but NOT on the
particular starting a witnessing its tightness. Different rows a
therefore impose constraints on the same penultimate tables.

**Tight triangle lemma.** Fix y. Among hubs with p_h(y)=1, draw an edge
hk whenever h,k occur together in at least one H(a,y). This graph is
triangle-free. Indeed if three hubs h,k,l formed a triangle, their
three singleton preimages u_h,u_k,u_l would be pairwise distinct and
avoid h,k,l,y by the tight-pair conclusion. Let z be the eighth label,
outside those seven. Then S_hk={l,u_l,z} and S_hl={k,u_k,z}. At
observation z the penultimate rule of h must belong both to
{l,u_l} and {k,u_k}, disjoint sets. Impossible.

An additional useful starting-colour restriction: every nonempty
image of a loopless minimum-row-three relation has size >=3, and an
image of a set of size >=4 cannot have size three (the source and
three-target set would have to be disjoint in a six-set). Since the
L-2-step reachable set is exactly S_hk, all previous nonempty
intermediate sets of size >=3 have size three. Successive such sets
are complementary by looplessness. Consequently a is in S_hk for
even L and in D minus S_hk for odd L. In the odd case a!=y leaves
only the two preimage labels. This observation is not needed for the
seven-world contradiction.

## 3. Exact per-target capacity bound

Fix y and write n=|H minus {y}|: n=6 if y belongs to H, otherwise n=7.
Let p be the sorted vector of its n multiplicities and P=sum p=P_y.
There are seven rows a!=y; for each of the n hub labels its own row
excludes that hub, and the other 7-n rows have no hub exclusion.
Each hub belongs to at most five rows. Put T_y=sum_{a!=y} t(a,y).

We prove

    2 T_y <= 3 P_y + 18     if n=6,
    2 T_y <= 3 P_y + 20     if n=7.                     (3)

For P<=1, every row has at most one hub, so T_y<=7.
For P=2, each row has at most two hubs and every double row contains
one common positive-multiplicity hub (choose either if the two
positive values are both one). There are at most five double rows,
so T_y<=12.
For P=3, rows again have size at most two. If the partition of 3
among positive entries is (3) or (2,1), all double rows contain the
unique hub with multiplicity >=2. If it is (1,1,1), the tight
triangle lemma says that the graph of double-row pairs on the three
positive hubs has at most two edges, which share a hub if both
exist. Thus also T_y<=12. These three bounds imply (3).
For n=6 and P>=14, or n=7 and P>=17, the trivial cap T_y<=5n
implies (3).

The remaining finite cases are n=6, 4<=P<=13 and n=7, 4<=P<=16.
Here is a short integral upper certificate; it uses only the
three necessary multiplicity constraints of Section 1 and the
per-hub cap five. Group equal entries of p: distinct values v_j
have multiplicities m_j. A feasible row count vector c satisfies
0<=c_j<=m_j and, expanding the multiset with c_j copies of v_j,
all pair sums >=2, all triple sums >=6, at most three copies of 2.
In a row excluding a hub of type j also require c_j<m_j.

For any positive integer K and integer weights 0<=w_j<=K, define
the integer bound

    U = 5 sum_j m_j w_j
        + sum_j m_j max_{c feasible, c_j<m_j} sum_i (K-w_i)c_i
        + (7-n) max_{c feasible} sum_i (K-w_i)c_i.

Then K T_y<=U: split each row's K times its size into the
w_j part (sum bounded by the type's 5m_j cap) and the remaining
nonnegative weighted row count. The maxima relax all other
compatibility constraints. Thus 2 floor(U/K)<=3P+C, with C=18
or 20, suffices.

The [standalone exact integer checker](../sims/seven_world_adjacent_agent89.py)
enumerates every sorted vector with entries in 0..6 in the finite
ranges (217 vectors for n=6 and 451 for n=7). For each it enumerates
all row count vectors and checks an upper certificate, searching
K=2 and weights 0,1,2. The single exceptional n=7 vector
(0,2,2,2,3,3,3) uses K=6, weights (0,3,5) on types (0,2,3);
U=192 gives T_y<=32. Integer flooring handles the n=6 borderline
vector (0,2,2,2,3,3), where K=2 can give U=55 and T_y<=27.
No floating point or solver result is needed. This is a finite
arithmetic certificate, not an end-to-end Lean formalization.
The companion [Lean arithmetic check](../sims/SevenWorldAdjacent89.lean)
verifies the final contradiction.

## 4. Contradiction and consequence

Sum (3) over all eight targets. Seven have n=6 and one has n=7.
By (2),

    2 sum_y T_y <= 3*49 + 7*18 + 20 = 293,

so the integer sum is at most 146, contradicting (1).
This proves the stated seven-world obstruction for every m>=6.

In a winning wheel, let E_h be the sites where world h is not
predecessor-only, relative to a fixed direction. Every pair of
hub worlds is separated. For each cyclically adjacent site pair I,
at most six worlds can have E_h subset I: seven would contradict
this theorem. The result holds separately in the reverse direction.
It is a new restriction on hub-specific exceptional sets, not just
a result about globally identical patterns.

The previous two-common-exception result and isolated-exception
rigidity remain useful, including their m=5 cases. The new
single-direction incidence bound of 13 on odd rims and 14 on even
rims is not automatically improved by the six-world cap.
Independent nonauthor review and external priority remain pending;
no original-solution count increment.
