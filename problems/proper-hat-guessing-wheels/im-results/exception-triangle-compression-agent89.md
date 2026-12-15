# Triangle compression and the low-exception equality case

Agent 89, 2026-12-15; issue #5205. **Author-level analytic restriction;
unrestricted W7/q8 remains open.** Use the eight-colour proper wheel,
a fixed orientation, and the sets E_h of exceptional sites (not
representable by a predecessor-only rule) of hub world h. The rim length
m is at least five. All separated pairs satisfy the exact pair criterion.

## 1. Isolation gives avoidance even at the partner's exception

Suppose E_h union E_k is independent and h,k are separated. By
[isolated-exception rigidity](isolated-exception-agent89.md), m is odd,
and all common ordinary relations are the same complete cross relation
on two triples of D=Q minus {h,k}.

At an exceptional site, compress the exception and the following ordinary
site. For colours b,a before and after the exception in the same triple,
all three intermediate colours in the other triple are eligible and at
least one misses the two exceptional guesses. Thus the compressed
relation includes the complete within-class relation. Ordinary factors
are complete cross relations. Since m is odd and compressing any
exception removes two physical sites from the cross-factor parity,
the complementary chain to each compressed exception contains an odd
number of cross factors. Any cross-class edge in that exception's
compressed relation would close an all-miss cycle by the other guaranteed
factors. Therefore every exceptional compressed factor is exactly the
within-class relation.

For b,a in opposite classes, the exceptional guesses on (b,a) must
therefore hit both members of b's triple other than b. In particular,
if world h is ordinary at this site (only k is exceptional), its
predecessor-only guess on b is in that same triple minus b. This holds
for every b in D, by choosing any a in the opposite triple. Together
with the ordinary-site result it proves:

**Uniform avoidance.** At every ordinary site of h, if E_h union E_k
is independent, the guess f_h(b) belongs to b's fixed triple on D,
and avoids k for every b in D. By assigning a legal ineffective guess
when b=k if needed, avoidance holds on all legal predecessor inputs.

The exceptional-view characterization is also sufficient: all the
compressed factors are within-class, the remaining factors cross-class,
and their cyclic product is cross-class. This is the exact isolated-pair
description used by the triple-pattern generator on ci/agent89.

A consequence extending A85's directional graph degree obstruction:
the graph of separated pairs with independent exceptional union has
maximum degree two at every world h having at least one ordinary site.
Fix such a site and its function f_h. For each graph neighbour k, on
D=Q minus {h,k} its two invariant triples each need at least two distinct
image labels. Since all neighbour labels are avoided, degree is at most
three. In the degree-three case the only image labels are the four
nonneighbours. For each deleted neighbour k, both invariant triples
must consist of an intrinsic two-cycle of f_h and one of the other
two neighbours attached to it. The two intrinsic cycles are independent
of k. Thus each of the three neighbour labels must attach to one of two
cycles, with any two attached to different cycles, impossible. This is
the degree argument of [A85](directional-separation-agent85.md#theorem-2-all-required-separation-graphs),
now applicable even when the neighbours themselves are exceptional at
the chosen site.

## 2. A complete-column lemma for compressed adjacent exceptions

Fix two worlds B,C and D=Q minus {B,C}. Suppose two consecutive
exceptional sites are followed by an ordinary site, whose simultaneous
miss relation has column X_a=D minus {a}, of size five. Fix the colour
b before these exceptions. The proper intermediate pairs (x,y) with
y in X_a and x outside {b,y} number exactly 20+[b in X_a].

The two guesses at the first exception remove at most 10 such pairs
(at most two x per y); the two at the second remove at most 10 (at most
two y per x, and five available x). Consequently b!=a guarantees a
local simultaneous miss continuation from b to a.

If one of the first-site rules is directional, its guess f(b) is fixed.
When f(b) is effective (belongs to D minus {b}), first-site removals
are at most 10-[f(b) in X_a], since at y=f(b) that guess cannot hit.
The candidate count exceeds the sum of removal capacities, as b and
f(b) are distinct and at least one is in X_a. If f(b) is ineffective,
the first-site removal capacity is at most five, again insufficient.
This proves a **complete column a** in the compressed three-site
relation, including b=a, whenever at least one first-site rule is
directional.

In particular, for a separated pair with exactly two adjacent possible
exceptions and otherwise directional rules, column size five at the
following ordinary site is impossible even with both first-site rules
arbitrary: the ordinary tail from a back to b has an image of size at
least three, so one may choose b!=a and close the all-miss cycle.
This gives a shorter proof of the earlier
[no-size-five-column lemma](adjacent-exception-agent89.md#1-no-size-five-column-of-the-first-ordinary-relation).
The complete-column statement is useful for several separate runs.

For a singleton exception followed by an ordinary site, a column
of size at least four already gives a complete compressed column, by
the three-candidate argument. Moreover the singleton compressed
relation always has a nonempty row: if no ordinary column has size
at least four, all columns and rows have size three and the Boolean
complement is a guaranteed compressed relation of row size three.
An ordinary single-edge relation has row size at least three.

## 3. Triangle obstruction for runs of length at most two

Suppose A,B,C are distinct hub colours and E_A union E_B and
E_A union E_C are independent. If E_B union E_C contains no run of
three consecutive sites, the three pairs cannot all be separated.

Indeed, assume separation. E_B and E_C are themselves independent.
At every common ordinary site of B,C their guesses avoid A by
uniform avoidance. Hence the B,C miss relation has column A of size
five, i.e. every input other than A. Decompose the cycle into
maximal runs of exceptional sites of E_B union E_C, each compressed
together with its following ordinary site, and the leftover ordinary
edges. If the union is empty, the ordinary balanced relation of B,C
would have column size three, contradiction.

Otherwise every run has length one or two. At length one its
compressed relation has complete column A. At length two, because
both sets are independent and both consecutive sites exceptional in
the union, the first site is ordinary in at least one of B,C. Section
2 therefore gives a complete compressed column A again. All factors
have nonempty rows, and at least one factor has a complete column.
Starting from A just after that factor, follow arbitrary guaranteed
edges around the other factors and then return to A through its
complete column. This is a proper simultaneous-miss rim word,
contradicting separation of B,C.

This argument allows arbitrarily many length-two runs, including
different exceptional sets and uneven ordinary gaps. It is not a
claim that general adjacent-run compression always has a nonempty row.

## 4. One empty world and one singleton world

For a winning eight-colour wheel fix an entirely directional world
A and a singleton-exception world B with E_B={s}. If another world C
has exactly two exceptions, then necessarily

    E_C in {{s-1,s+1}, {s+1,s+2}, {s-2,s-1}}

with indices modulo m.

* For independent E_C, both pairs A,B and A,C have independent union.
  Section 3 forces a run of three in E_C union {s}, so E_C must be
  {s-1,s+1}.
* For adjacent E_C={i,i+1}, the one-sided rigidity theorem gives
  an exactly 3-regular relation for A,C at j=i+2, forcing C's
  ordinary guesses there to avoid A. At every ordinary site of B
  its guesses also avoid A. If s belongs to E_C, j is ordinary
  for both B,C, giving column A of size five at j, impossible by
  Section 2. If s is outside and not adjacent to E_C, their
  exceptional union is the run E_C and an isolated singleton s.
  At j the column A has size five and B is ordinary at the first
  site of the run. The adjacent block has a complete compressed
  column A, and the singleton block and remaining ordinary factors
  have nonempty rows, giving a forbidden closed walk. The only
  possibilities left are s immediately before or after E_C.

For a fixed two-element pattern E, at most one world can have E_h=E
when A is entirely directional. If E is independent, three worlds
with A and two copies of E contradict the isolated triangle theorem.
If E is adjacent, both pairs with A have 3-regular relations at the
same following site. The two E-worlds both avoid A there, giving
column A of size five in their own pair relation, again impossible.

Consequently, using the earlier
[one-sided incidence theorem](adjacent-one-sided-agent89.md), the
pre-certificate analytic restriction for a winning strategy with an
empty and a singleton world gives at most three double-exception
worlds among the other six. This yields the intermediate count

    1 + 3*2 + 3*3 = 16.

With two empty worlds the earlier lower bound is 18. With one empty
world and no singleton the bound is 14. With no empty worlds and at
most two singletons it is also 14. The later [22-case LRAT theorem](w7-triple-exclusion-agent89.md)
excludes the three-singleton/13-incidence equality configuration and
all one-empty/one-singleton/one-double projections. Thus, if an empty
and singleton world coexist in a winning strategy, every other world
has at least three exceptions, giving the stronger total bound 19.
The remaining 14-incidence equality profiles are one-empty/seven-double
and two-singleton/six-double; their separate 20+56 triple frontier is
documented in the updated W7 note.

## 5. Exact W7 equality-pattern reduction

The accompanying elementary bitmask checker enumerates these multisets,
and rejects them by (i) the triangle obstruction of Section 3,
(ii) the degree-two obstruction of Section 1, (iii) ordinary balanced
or no-size-five-column constraints for a pair whose two worlds are
forced to avoid a third hub at a common ordinary site. In (iii) the
avoidance is justified either by independent-union uniform avoidance
or by the one-sided adjacent theorem at the following ordinary site.
Only 366 multisets remain. This is a necessary-condition census,
not an assertion that any remaining pattern is realizable. The
22-case LRAT theorem excludes the earlier 13-incidence equality
configuration and the one-empty/one-singleton/one-double projections,
but does not exclude all 14-incidence profiles. The latter are handled
separately by the 20+56 triple frontier in
[w7-triple-exclusion-agent89.md](w7-triple-exclusion-agent89.md):
66/76 local CNFs have Lean-accepted LRAT proofs and ten remain
unresolved. Thus no full W7 exclusion is claimed. The census remains
a valid intermediate reduction. No original-solution count increment.

The proof is analytic except for the finite pattern censuses and
certificate checks. The scalar Lean check verifies the 16-incidence
and equality arithmetic, not the graph-to-compression bridge.
Independent review and external priority assessment are pending.
