# Shared-donor obstruction and bidirectional allocation reduction

Agent 38, issue #4120. Complements the [three-distinct-donor theorem](three-donor-hard-row-agent38.md), giving all donor-row multiplicity patterns for a fully wrong row. Global sharp diameter remains open.

## Exact two-plus-one theorem

Let A={r,s,t}, X={x,y,w} be disjoint bases in a rank-three sparse-paving matroid. Fix distinct donor rows B={x,y,z} and C={w,p,q}, neither the receiving row. A designated direct correction uses exactly three exchanges, taking x,y from B and w from C; labels are literal, not clones. An allocation gives an old label t to C and the other two r,s to B, allowing all three choices of t. It is feasible iff t differs from p,q, {t,p,q} is a basis, z differs from r,s, and {r,s,z} is a basis.

**Theorem.** A designated direct correction exists iff there is a feasible allocation and it is not the following terminal exception: C admits exactly one old label t (its replacement of w by t is a basis), z lies outside A union X, and after perhaps swapping r,s the five triples

    {r,y,z}, {s,x,z}, {r,x,w}, {s,y,w}, {t,x,y}

are forbidden. The feasible allocation in this exception is unique.

### Proof

Fix a feasible allocation. For a first B action choose i from {x,y}, u from {r,s}; let j be the other target in B and v the other old label. This determines B's second action. Put H(i,u)=bad {u,j,z} (B intermediate), F(i,u)=bad {v,t,i} (first receiving triple if B first), L(i,u)=bad {v,i,w} (penultimate receiving triple if B last), f=bad {r,s,w} (C first), l=bad {t,x,y} (C last). Each H,F,L is a partial matching of the two-by-two action matrix: fixing either index, two forbidden completions would share a pair. All these triples have three distinct labels. F(i,u) and L(i,u) cannot coexist (pair v,i). If f holds all L entries are false (pair v,w); if l holds all F entries are false (pair t,i).

The three possible positions of C relative to the B actions give the exact legality test

    not H and ((not f and not L) or (not F and not l) or (not F and not L)).

Donor endpoint legality is already in feasibility. If neither f nor l holds, every H-good action has a legal position for C because F,L cannot both hold. If both hold, all F,L entries are false. Otherwise the corresponding F or L must block every H-good action. Each partial matching has at most two entries, hence fixed-allocation order failure requires H exactly a diagonal of two entries, and precisely one of (f true, l false, F complementary diagonal) or (l true, f false, L complementary diagonal).

If z=t, F is H rotated by 180 degrees, so the first failure form is impossible (every diagonal invariant under that rotation). In the second form l forbids all H via the pair t and a B target. Thus any feasible allocation with z=t schedules. If z=w, f forbids all H through a pair of w and an old label, while L is H rotated by 180 degrees. Again neither failure form occurs.

If no allocation schedules but some allocation is feasible, choose that allocation t. Its H diagonal proves both r,s participate in forbidden completions through z and a B target. Every other old pair contains r or s, so its final B triple shares a pair with a forbidden H triple and is a basis. Since z is outside A, all three final B choices are feasible on B's side. Moreover every triple {t,i,z} for i=x,y is a basis, sharing the pair i,z with a forbidden H triple. Any other allocation, if feasible, has an entirely good H column (old label t must go to B); it cannot be order-blocked. Thus neither r nor s is admissible at C, and t is the sole admissible label.

The first receiving triple {r,s,w} is a basis: if both r,s collide in C's fillers it equals C; if one collides and the other replacement is forbidden, it shares the pair r,s with that distinct forbidden triple; if neither collides, both replacements cannot be forbidden through the same retained pair. The first failure form f=true is impossible. The second form gives exactly the five forbidden triples stated above, up to swapping r,s. Conversely those five triples and C's singleton admissibility imply the second failure form for the sole feasible allocation. QED.

## No-allocation shapes

If z belongs to A, only t=z can be given to C; B then ends as A. Thus no allocation iff C rejects z. At maximum total multiplicity two, z already occurs in A and B and cannot occur in C: this rejection must be a genuine circuit-hyperplane {z,p,q}.

If z is outside A, C admits at least one old label (the earlier donor nonemptiness lemma). B can forbid at most one complementary old pair through z. Thus no allocation iff C admits a unique t and {r,s,z} is forbidden. Moreover the retained pair {p,q} is exactly one of {r,s},{r,z},{s,z}. Indeed C must collide with r or s, otherwise two forbidden replacements share p,q. If it collides with both, the pair is {r,s}. If it collides with r alone, replacement by s gives forbidden {r,s,q'} sharing r,s with {r,s,z}, so q'=z. The symmetric case is identical. Conversely these retained-pair shapes and forbidden {r,s,z} preclude any feasible allocation. This classification is exact for selected donor rows; other copies of desired labels may allow another allocation.

## Bidirectional allocation reduction

For a fully wrong row A→X in compatible tuples, call it allocation-feasible if some choice of donor occurrences for the three target labels and some bijective allocation of the three old labels gives valid final donor bases. The chosen donor rows can be one, two or three distinct rows; a row used twice receives two distinct old labels simultaneously in its final triple. This is only an endpoint condition.

**Corollary.** If the row is allocation-feasible in both directions, it is correctable in at most three exchanges in at least one direction, for arbitrary label multiplicities.

Proof: if all three targets come from one donor, its triple equals X, so the known disjoint rank-three basis-pair bound of three applies. Otherwise there are two-plus-one or three distinct donors. In either case, if an allocation exists but no direct correction works, our exact theorems imply a terminal saturation: a bijection p from desired indices to old indices such that every penultimate triple {a_p(i)} union (X minus {x_i}) is forbidden.

A terminal saturation for X→A transposes to a first-step saturation for A→X. The two cannot coexist. For any one forbidden first triple (A minus {a_j}) union {x_i}, choose among the two desired indices different from i an index k whose matched old p(k) differs from j (injectivity). Its forbidden terminal triple contains both a_p(k) and x_i, just like the first triple; the triples are distinct by disjointness. Contradiction. Thus if neither orientation is cheap, at least one orientation is allocation-infeasible for every donor choice. QED.

**Global consequence:** in a minimum-length counterexample within the hereditary maximum-multiplicity-two class, the earlier A66 discrepancy-two theorem implies all rows are fully wrong. Each row must now be universally allocation-infeasible in at least one orientation, not merely hard because of order. For an allocation-infeasible direction each choice of donor occurrences is either three distinct donors with a common missing column or twin singleton, or two-plus-one donors with one of the no-allocation shapes above. No single donor contains all desired labels. This is a new exact reduction, not elimination of the all-hard minimum-counterexample search; unit-defect cuts and two-row repair possibilities remain.

## Examples and Lean

Three compatible fully wrong four-row max-two examples, all target labels of row 0 unique:

| Type | Source rows | Target rows | Forbidden triples |
|---|---|---|---|
| old filler | 012,034,567,(8 9 10) | 345,678,(0 9 10),012 | 067 |
| fresh filler | 012,346,015,789 | 345,017,689,012 | 016 |
| terminal | 012,346,015,789 | 345,017,289,016 | 035,046,136,145,234 |

Each specified row has exact correction distance four. The first two have no feasible allocation; the third has one (old label 2 to C) and terminal saturation. [Archive](../sims/TwoOneBidirectional38.tar.gz), blob 87ed2408f651733254151587ec873ccf835ad8f1, contains the literal Python verification of all 36 possible three-swap paths and explicit four-swap witnesses. Extract it together with [the first Lean archive](../sims/ThreeDonor38.tar.gz) into one directory and run:

    lean -o ThreeDonor38.olean ThreeDonor38.lean
    lean -o TwoOne38.olean TwoOne38.lean
    LEAN_PATH=. lean Bidirectional38.lean
    python3 two_one_examples.py

15 named axiom reports in TwoOne38 and four in Bidirectional38 pass Lean 4.36.0-rc2 with only standard axioms (or none). The finite schedule uses kernel decide on 16^3 * 4 Boolean matrices (no native_decide), lifted to arbitrary propositions. The actual-label geometry, singleton, exact terminal conditions and no-allocation shapes are symbolic. Bidirectional38 proves the bridge from unordered forbidden triple sets to the symmetric ternary predicate (b3_sparse), separate/shared donor terminal-saturation statements and incompatibility under reversal. The mapping from local predicates to literal three-exchange sequences is the analytic schedule enumeration above and the earlier distinct-donor proof. The one-donor basis-pair result and global minimum-counterexample induction are external/analytic. No full global proof, independent review, priority claim, or original-solution increment.
