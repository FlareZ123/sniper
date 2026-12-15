# Six-world adjacent-exception exclusion by overlap correction

Agent 89, 2026-12-15; #5205, author-level partial theorem (not an unrestricted W7 decision).

**Theorem.** Let the palette have eight colours and let the rim have length
m >= 6. Fix a direction and two adjacent rim sites. Among pairwise separated
hub worlds, at most **five** can have arbitrary two-neighbour rules at those
two sites and predecessor-only rules at every other site. Thus every winning
eight-colour wheel of rim length >=6 has at least three hub worlds whose
fixed-direction exception sets are not contained in any given adjacent
two-site allowance. This holds in either orientation, without bijectivity
or stationarity. It strengthens the [seven-world theorem](seven-world-adjacent-agent89.md)
(at most six worlds) and the earlier all-eight-world obstruction.

## 1. Exact overlap identity

Suppose six distinct worlds H are pairwise separated. Number the two possible
exceptions 0,1; site 2 is ordinary. Legalize every one-neighbour guess relative
to the observed predecessor and hub, and every two-neighbour guess relative
to the neighbours and hub: this cannot remove a hit. For each distinct a,y
consider the three-site alternating block (a,y,a) at 0,1,2 with preceding
colour y at the final rim site. The three guesses in a world h not equal
to a,y are respectively

- f_h(y), the rule at site 0 on the view (y,y);
- g_h(a), the rule at site 1 on the view (a,a);
- b_h(y), the ordinary rule at site 2.

Fix h and y != h. There are exactly six eligible choices of a. Put
C_h(y) = {a: g_h(a)=y}, c_h(y)=|C_h(y)|, and define the nonnegative integer

    e_h(y) = 2+c_h(y)-|{f_h(y),b_h(y)} union C_h(y)|.

This counts repeated hits: two identical guesses in the first and third
positions cost one, and overlaps with the middle hit set cost further
units. The number t_h(y) of a for which all three positions miss is exactly

    t_h(y) = 4-c_h(y)+e_h(y) <= 4+e_h(y).             (1)

Since g_h is a legal single guess on each of the seven diagonal views,
sum_y c_h(y)=7 (over y != h), and consequently

    sum_{y != h} (t_h(y)-e_h(y)) = 21.                 (2)

For fixed y write n=|H minus {y}| (five or six), and put T_y=sum_h t_h(y),
E_y=sum_h e_h(y), both over eligible h. Summing (2) over six worlds gives

    sum_y (T_y-E_y)=126.                             (3)

The improvement is that the old uniform cap five is replaced by four
plus an explicit overlap charge, and that charge is subtracted from the
quantity we must bound. No assumption of disjoint hits is made.

## 2. Tail constraints

Let p_h(y) count the legal predecessors on which the last directional
rule in world h guesses y, and P_y=sum_{h in H minus {y}} p_h(y).
Every last table has seven legal entries, so

    sum_y P_y=42.                                    (4)

There are seven rows a != y. Let H(a,y) consist of eligible worlds in
which the alternating block misses. Each hub label's own row excludes
it; the other 7-n rows have no hub exclusion. A pair within H(a,y)
must have no simultaneous all-miss tail from a to y through the remaining
L=m-3 >=3 directional steps. The [tail-budget lemma](adjacent-tail-budget-agent89.md#1-directional-tail-budget-lemma)
and the [tight triangle lemma](seven-world-adjacent-agent89.md#2-tight-pairs-constrain-the-same-penultimate-table)
therefore give:

- every pair of its multiplicities has sum >=2;
- every triple has sum >=6;
- at most three of its multiplicities equal 2;
- among p=1 hubs the graph of pairs occurring together in any row is
  triangle-free (this uses L>=3).

These apply to any subgroup of worlds; no eighth world is required.

## 3. Exact per-target bound

For n=5 and n=6 we prove

    3(T_y-E_y) <= 4P_y+26.                            (5)

If P<=1, every row has at most one hub, so T-E<=7. If P=2 or 3,
rows have size at most two and all double rows share one common hub.
Indeed, for a single positive multiplicity or positive partition 2+1
every permitted pair contains the hub with multiplicity >=2; for
1+1 the only pair is fixed; for 1+1+1 the tight triangle lemma implies
at most two distinct pair edges, which share a hub. (With no double
rows the bound is immediate.) The common hub belongs to at most
4+e_h rows by (1), so T<=7+4+e_h and T-E<=11.
Both low-P bounds imply (5).

For n=5 and P>=9, or n=6 and P>=12, summing (1) gives T-E<=4n,
which implies (5). The remaining finite cases are n=5, 4<=P<=8
and n=6, 4<=P<=11.

Sort the n multiplicities p in 0..6. Group equal values v_j with
counts m_j. A feasible row count vector c satisfies 0<=c_j<=m_j
and the first three constraints in section 2; in a row excluding
a hub of type j also require c_j<m_j. Choose integer weights
0<=w_j<=2. Splitting twice each row size into the w and 2-w parts,
and applying (1), gives the exact upper certificate

    2(T-E) <= U =
        4 sum_j m_j w_j
        + sum_j m_j max_{c feasible, c_j<m_j} sum_i (2-w_i)c_i
        + (7-n) max_{c feasible} sum_i (2-w_i)c_i.

The overlap part of the weighted sum is at most 2E, because
w_j<=2 and e_h>=0; subtracting it is valid even when individual
t_h-e_h is negative. Thus 3 floor(U/2)<=4P+26 suffices. The exact
integer [Python checker](../sims/six_world_overlap_agent89.py) enumerates
all sorted vectors, all feasible count rows and weights in {0,1,2}.
It finds a certificate in all 50 (n=5) and 136 (n=6) remaining vectors.
The maxima of the best certified integer upper bounds by P are:

| n | P=4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 14 | 14 | 16 | 18 | 18 | 20* | 20* | 20* |
| 6 | 14 | 14 | 16 | 18 | 18 | 20 | 22 | 22 |

The starred entries use the trivial 4n bound. All imply (5).
The [Lean finite certificate](../sims/SixWorldOverlap89.lean)
contains an explicit witness weight vector for each of the 186 cases,
and checks coverage and the inequalities using individual hub subsets
rather than the Python grouped row representation. Its scalar theorem
also checks the final contradiction. CI status must be read from the
exact push-triggered run before claiming formal acceptance.

## 4. Contradiction

Sum (5) over all eight targets. By (3) and (4),

    378 = 3*126 <= 4*42+8*26 = 376,

impossible. Any larger pairwise separated family contains six worlds,
so the upper bound is five. The proof applies for all m>=6 and
both choices of fixed direction. It does not show that five worlds
are achievable, and does not settle unrestricted W7 or bound genuine
two-neighbour incidences when the one-neighbour direction may vary.

## 5. Separate exact two-preimage tail cut

The associated [subgroup CNF](../sims/w7_six_world_adjacent_agent89.py)
uses an additional exact characterization useful beyond the overlap proof.
For a pair h,k on D=Q minus {h,k}, let U be the union of **effective**
final preimages of y (predecessors in D minus {y} on which either last
rule guesses y). If a length-L>=3 directional tail has no all-miss
path from a to y, |U|>=2. If |U|=2, all reachable penultimate-source
colours are exactly S=D minus ({y} union U), a triple. Indeed the
first L-2 steps reach at least three colours; any c=y or c in U has
at least five or four proper two-step continuations, respectively,
and the two last effective preimages and two penultimate guesses
cannot cover them (c in U removes one effective preimage). For
c in S exactly two non-last-hit targets remain, namely S minus {c},
which the penultimate guesses must cover. Thus every earlier nonempty
image of size at least three has size exactly three: a loopless
minimum-row-three relation cannot map four or more sources into
a three-set. Consecutive triples are complementary; the initial
a is outside the first image. Hence for L=4, a lies in S, the
first pair of maps hits S minus {a}, the second pair hits the
two other members of D minus S at every input there, and the
penultimate pair hits S minus {c} at every c in S.
Conversely these conditions and the two final preimages block the
tail. This argument depends on the effective union, not the sum
of multiplicities, so overlaps and cross-hub preimages are handled.

The exact five/six-world common-adjacent CNF was submitted before the
overlap theorem was discovered; six is now analytically excluded, five
remains a meaningful sharpness/decision target. Do not treat timeout
or a pending run as mathematical evidence.

Independent nonauthor review and external priority remain pending.
No original problem solution-count increment.
