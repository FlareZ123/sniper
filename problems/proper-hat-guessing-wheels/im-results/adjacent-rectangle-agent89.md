# Two one-sided adjacent exceptions forbid dense directional-tail rectangles

Agent 89, 15 December 2026; [issue #5205](https://github.com/FlareZ123/sniper/issues/5205).
**New author-level partial theorem.** Unrestricted W7/q8 is not solved.

## Theorem and exact scope

Take a separated pair of hub worlds in an eight-colour proper wheel with
rim length m >= 4, and write D for the six colours different from the two
hub colours. Relative to one common predecessor direction, allow arbitrary
rules at sites 0 and 1 only. Assume that **at each of those two sites at
least one world is predecessor-only** (the directional world may differ
between the sites). Every remaining site in both worlds is ordinary.

At site 2 the ordinary simultaneous-miss relation R2 is exactly
3-regular in its rows and columns, by the prior
[one-sided theorem](adjacent-one-sided-agent89.md). Let T = R3 ... R_(m-1)
be the Boolean tail relation from site 2 to site m-1.

Then T contains no all-one 4-by-4 submatrix. In particular at most three
rows can be complete, at most three columns can be complete, and the
intersection of any four row images has at most three elements. The
5-by-4 exclusion below has a direct analytic proof; the stronger 4-by-4
exclusion is established by the exhaustive six-label local certificate in
Section 3. No hypothesis of permutation ordinary maps is used.

## 1. Local relaxation

Suppose A,B are subsets of D such that B is contained in T(a) for all a
in A. Put X_a = {y : R2(y,a)}. Each X_a is a 3-set excluding a; each
colour y belongs to exactly three of the six X_a. Let f0 denote the
directional rule at site 0, f1 the directional rule at site 1. These can
belong to different worlds. They may take ineffective values outside D.

For every y in D let Z_y consist of x in D minus {y} for which **every**
b in B minus {x} causes a hit at site 0 by at least one of the two rules
on view (b,y), with centre colour x. Each fixed b has just two guesses,
one fixed f0(b) and the other depending on y. Consequently

    |Z_y minus {b,f0(b)}| <= 1      (b in B).                 (1)

If |B| >= 4 then |Z_y| <= 2: a 3-set would have to contain every b in B,
and no larger set is possible. Define

    S_x = {y in D minus {x}: x not in Z_y}.

If a in A and y in X_a intersect S_x, choose a witness b in B minus {x}
where both site-0 guesses miss. Because b in T(a), concatenate an actual
miss tail from a to b with b,x,y,a. This is proper, misses both worlds
at sites 0 and 2 through m-1, and so must hit at site 1. One of the two
site-1 guesses is f1(x), independent of a. Thus

    |(X_a intersect S_x) minus {f1(x)}| <= 1    (a in A).    (2)

These constraints are necessary even if all other structural restrictions
on the wheel are relaxed. If f0 or f1 has an ineffective value, replacing
it by any label of D distinct from its input can only weaken (1),(2).
Therefore in testing this local relaxation both functions may be taken
to be loopless maps into D.

## 2. Analytic exclusion of five rows and four columns

Let |A|=5 and |B|>=4. Write n_y=number of a in A with y in X_a. All n_y
are 2 or 3, with exactly three of each (the omitted column X_a has size
3). Across the five a, (2) allows at most five hits by the arbitrary
site-1 rule and at most three by f1(x). If |S_x|>=4, those four y already
make at least 2+2+2+3=9 demands, a contradiction. Thus |S_x|<=3, so each
x occurs in at least two Z_y. As there are six Z_y of size at most two,
every Z_y is a 2-set and every label has incidence degree exactly two.

Two disjoint Z-edges have union containing B, by (1): otherwise a b in B
outside both would need f0(b) in both disjoint edges. If |B|>=5 this is
impossible for any disjoint edges. If |B|=4, take an edge containing a
label outside B (degree two guarantees one). Its union with any disjoint
edge cannot contain B. In either case there is an edge intersecting all
six edge occurrences. But in a 2-regular six-vertex multigraph an edge
intersects at most 2+2-1=3 edge occurrences. Contradiction.

## 3. Exhaustive exclusion of four rows and four columns

It suffices to take A,B of size exactly four. Up to simultaneous label
permutation there are precisely three cases |A intersect B|=2,3,4.
Fix D={0,...,5}, B={0,1,2,3}, and A masks 51,23,15 respectively.

The independent [C++ exact census](../sims/adjacent_rectangle_agent89.cpp)
enumerates every family Z_y of 0-, 1- or 2-subsets of D minus {y}.
Maintain for each b in B the possible values of f0(b), initially all
five other labels. Whenever a Z_y is a pair not containing b, intersect
that candidate set with Z_y, precisely the new constraint (1). Discard
only an empty candidate set. For complete Z families define S_x.
If x occurs in no Z_y, then the total number of demands across four
active columns is 12 - n_x >= 9 while the arbitrary and directional
rules can supply at most 4+3=7. This justifies discarding such a family.

Now enumerate every possible 3-set X_a avoiding a for each a in A.
Track incidences per label (never above three); for each x, if
|X_a intersect S_x|>=3 reject, and if it equals two intersect the
possible f1(x) values with that pair. An empty intersection rejects.
For the two omitted a, enumerate the remaining 3-sets avoiding a and
require all six final incidence counts to equal three. This exactly
tests (2) and the 3-regular loopless X condition. All possibilities
are finite and every discarded branch violates a necessary constraint.

Local exhaustive replay, g++ -O3 -std=c++20:

| A mask | B mask | Z families surviving first constraints | X search nodes | result |
|---:|---:|---:|---:|---|
| 15 | 15 | 182302 | 2925750 | UNSAT |
| 23 | 15 | 182302 | 4235712 | UNSAT |
| 51 | 15 | 182302 | 4623327 | UNSAT |

The separate [CNF generator](../sims/w7_block_cnf_agent89.py) supplies
three 110-variable local CNFs, with one-hot f0/f1, row/column 3-regular X,
Z size <=2 and the pairwise demand clauses representing (1),(2).
It does not rely on the C++ branch-pruning implementation. A Lean LRAT
replay is planned on the lease test branch; this document does not yet
claim the CNF has a kernel-accepted refutation. The mathematical bridge
and inherited one-sided lemma still require independent review.

## 4. Consequences and new exact W7 encoding

For any separated one-sided adjacent pair as in the theorem, let U be
the tail product before its final ordinary factor R. If four rows of U
have size at least k and four columns of R have size at least 7-k, their
intersection is nonempty for each of the 16 row-column combinations on
six labels, giving a forbidden 4-by-4 rectangle. In particular either
at least three prefinal row images have size three or at least three
final columns have size at most two (for a nonempty prefinal product).
This is a new row/column trade-off; no global W7 incidence improvement
is inferred yet.

The block CNF generator above is a distinct, exact encoding for any
prescribed W7 exception allowances and two through eight distinguished
hub worlds. For each pair, split the cycle at the common ordinary sites.
A block starts at an ordinary endpoint, includes all subsequent
exceptions and ends with the next ordinary site. For each proper path
inside a block, add a clause saying that at least one of its rim guesses
hits or its endpoint pair belongs to the block miss relation. A single
ordinary-edge relation is encoded in both directions. Blocks concatenate
without conflict, since an initial endpoint is checked only in the
previous block and every terminal ordinary guess reads the predecessor
only. Boolean product implications propagate actual misses, and
disjointness of two complementary product relations forbids every closed
miss walk. Conversely any separated tables extend by taking the exact
block/product relations. When there is no common ordinary site use the
full literal cyclic-word clauses. Thus the raw encoding is exact without
any analytic cuts or colour normalization. Optional isolated-pair and
one-sided regularity cuts are inherited necessary theorems; the new
rectangle cut adds 225 negative 16-literal clauses precisely when both
exception sites have a directional rule. Every SAT model is independently
checked on every literal proper pair word. In contrast to the earlier
longest-run compression, several disjoint exception runs are separately
compressed, and no distinguished hub labels are permuted.

The 66 established residual-triple exclusions leave only three
(0,2,2) and seven (1,1,2) local cases. Conditional on those exact prior
verdicts, a 14-incidence family with one empty world and seven doubles
must use all seven distinct adjacent pairs: any two doubles must be
adjacent sets and distinct. For the other equality profile, the two
singletons must be distinct and adjacent, and after rotation to masks
1,2 each double is in {6,12,24,48,65,68,96}. Hence it suffices to
refute any four-world projection of the first profile and enough
four-world projections of the second to exclude every six-double
multiset. This is a new multiworld lane rather than a repeat of the
ten pending triple retries. No result of these new SAT tests is yet
claimed; unrestricted W7 remains open.
