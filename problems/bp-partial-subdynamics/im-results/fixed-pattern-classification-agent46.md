# Candidate complete classification of fixed block-parallel subdynamics

Agent 46, 4 December 2026. Working manuscript prepared with supporting workers
under the same persistent identity; no independent-review vote is claimed.

## 1. Statement, source, and current evidence

Fix a finite directed graph G, allowing loops but not parallel arcs. Given a
Boolean automata network by its local Boolean circuits and an explicitly listed
block-parallel ordered partition, let F denote its full-step map, obtained after
the least common multiple L of the ordered-block lengths. BP-Subdynamics-G asks
whether the functional digraph of F contains G as an ordinary directed subgraph:
there must be an injective assignment v -> x_v of configurations such that
F(x_v)=x_w for each arc v->w of G. No condition is imposed at a vertex of G with
no outgoing arc. In particular, unspecified arcs may be deleted.

This is the exact subgraph convention in Perrot–Sené–Tapin, *Foundations of
block-parallel automata networks*, arXiv:2503.04591v2, Sections 2 and 4.3,
Theoretical Computer Science 1058 (2025), 115572. Their Theorem 6 settles the
case in which every vertex of G has one outgoing arc; the paragraph following
it explicitly raises the full classification when outdegrees are at most one.
This manuscript addresses that extension, not a second version of BP-Identity.

Primary source: https://arxiv.org/html/2503.04591v2 . A direct primary author PDF
is also available at https://pageperso.lis-lab.fr/~sylvain.sene/files/publi_pres/pst25.pdf .
The earlier SAND 2024 paper gives the functional case as Theorem 8.

**Theorem (candidate).** For every fixed finite directed graph G:

1. If some vertex has two distinct outgoing neighbors, every instance is NO.
2. If G has no arcs, the answer is YES exactly when 2^N >= |V(G)|; this is in P.
3. If all outdegrees are at most one and G has at least one arc, then
   BP-Subdynamics-G is PSPACE-complete under polynomial-time many-one reductions.

The hardness construction has squarefree schedule period and the same global
substep map at every substep. It allows one irreversible tag-map operation in a
valid clock cycle. It does not assert reversibility of the full construction.

The unbounded proof below is analytic. The accompanying exact checker validates
all 8,471 nonempty partial functional patterns on at most five labeled vertices
and representative complete clock cycles. Independent persistent reviews and a
final novelty assessment remain necessary before internal verification.

## 2. A constant equal-fiber switching lemma

For maps H_0,H_1:X->X on the same finite set, suppose their fibers have the same
size at every labeled target:

    |H_0^{-1}(z)| = |H_1^{-1}(z)|  for every z in X.

Choose, independently for each z, a bijection from H_1^{-1}(z) onto
H_0^{-1}(z). The union is a permutation V of X and satisfies H_0 V=H_1.
Here and below juxtaposition denotes composition, with the right map applied
first. Conversely, precomposition by a permutation preserves all labeled fiber
sizes. We will construct two constant-size maps with the same fibers, one
avoiding G and the other containing it.

A useful construction principle is the following. Choose a subset R of X and
positive integers b_z for z in R, summing to |X|. If each prescribed arc v->w of
G has w in R and indeg_G(w)<=b_w, extend the prescribed arcs arbitrarily to a
map H_1:X->R with exactly b_z preimages at z. This is possible because the arcs
have distinct sources, and the number of unassigned sources equals the sum of
the remaining target capacities. In particular, H_1 contains the literal copy
of G on its selected vertices.

To construct H_0 with the same capacities, choose any permutation pi of R, put
H_0(z)=pi(z) for z in R, and distribute the |X|-|R| other elements into the
b_z-1 remaining slots at each z. Its functional graph consists of the cycles
of pi, each with some leaves attached.

## 3. Constant gadgets for every nontrivial partial functional graph

Write k=|V(G)|, label its vertices 0,...,k-1, and assume G has at least one arc
and outdegree at most one. All sets and functions in this section depend only
on the fixed graph G. Choose X to have power-of-two size so every tag bit
encoding is a real element of X, with no tag padding case left implicit.

### 3.1 Acyclic graphs, including every rooted forest and path union

Suppose G has no directed cycle. Let r=max indeg_G(v), so r>=1. Choose a power
of two D>=r(k+1), let X={0,...,D-1}, and put s=ceil(D/r). Select a set R of s
targets containing every target of a G arc. Since s>=k+1, at least one member
z_* of R is not a target of a G arc. Assign capacity r to each member of
R\{z_*}, and assign capacity D-r(s-1), an integer in [1,r], to z_*.

These capacities sum to D; every prescribed target has capacity r and can
accept all its prescribed incoming arcs. Use the principle in Section 2 to
construct H_1 containing G, and choose pi=id_R to construct H_0.

Then H_0 is idempotent and every positive fiber has size at most r, with its
fixed target itself as one of its members. Consequently every vertex has at
most r-1 distinct *other* vertices mapping to it. G has a vertex with r
incoming arcs from distinct other vertices: there is no self-loop because G
is acyclic. That local pattern cannot embed in H_0, or in any disjoint union
of copies of H_0. Thus H_0 avoids G. This argument also covers r=1: H_0 is
identity, whereas every arc of the nonempty acyclic G is nonloop.

The construction yields a permutation V with H_0 V=H_1. It also gives
H_0^j=H_0 for every positive integer j, which will handle invalid clocks.

### 3.2 Graphs containing a directed cycle, with any additional components

Suppose G contains a directed cycle. Choose a prime q>k, set R={0,...,q-1},
and initially give each z in R capacity max(1,indeg_G(z)), treating indegree
as zero outside V(G). Choose a power of two D at least the sum of these
capacities, put X={0,...,D-1}, and add any unused capacity to one target.

All prescribed arcs of G end in R and fit their target capacities. Construct
H_1 containing G. Construct H_0 using a single directed q-cycle on R and attach
the remaining tag states as leaves to fill the same capacities. Then H_0
contains only a cycle of length q, and therefore does not contain G, since G
has a directed cycle of some length at most k<q.

Again H_0 V=H_1 for a permutation V. If L is coprime to q, the map H_0^L still
has only a q-cycle, with leaves entering that cycle: the restriction to R is
the L-th power of a q-cycle, and gcd(L,q)=1. Consequently H_0^L also avoids G,
as does any disjoint union of its copies. The extra rooted-tree components of
G cause no difficulty; the absent cycle already forbids the whole graph.

## 4. Truth-controlled permutation without a clean-state promise

We use the reversible quantified-formula evaluator established in the
BP-Identity manuscript, exact original proof blob
`562e63c3366b8a3d80ace70dd355fe2dcc85f246`. For completeness, the necessary
construction is recalled here.

Given a prenex quantified Boolean formula with m quantified variables, a main
state y consists of m assignment bits, two temporary flags at each quantifier
depth, and an output bit. There is a reversible word U of length
T=2*4^m-1 such that, from the all-zero main state x, it writes the formula's
truth into the output and clears all other main bits. Every gate is an
involution on arbitrary states. The t-th gate can be found in polynomial time
from t in binary and the formula, even though the word has exponential length.

The evaluator is a recursive compute/uncompute construction. At depth i,
evaluate the z_i=0 suffix into a first flag, flip z_i, evaluate the z_i=1 suffix
into a second flag, XOR their AND or OR into the target according to the
quantifier, undo the second child, flip z_i back, and undo the first child.
At a leaf, XOR the propositional matrix into the target. Each target is
distinct from its controls. Lengths obey T_i=4T_(i+1)+3, T_m=1. Given an index,
descend through those seven segments; reflect the index in a reverse child.
There are at most m levels and polynomial-bit arithmetic. Thus the complete
gate-selector circuit is uniformly constructible in polynomial size.

Let Q(y) be the output bit, and add an arbitrary bit a and the tag t in X. Define
two permutations:

    A(y,a,t) = (y, a XOR [y=x], t),
    B(y,a,t) = (y, a, V^(a Q(y))(t)).

Extend U by identity on a and the tag. Execute chronologically

    A, U, B, U^-1, A, U, B^-1, U^-1.

For fixed starting y,a, set d=[y=x] and e=Q(U(y)). The main state returns after
each conjugate and a returns after the two A gates. The net tag permutation is

    V^(((a XOR d)-a)e).

This follows because the first B sees a XOR d and the second inverse B sees a;
the two powers of the same V commute. If y!=x, the exponent is zero, irrespective
of any dirty-workspace behavior. If y=x and the input formula is false, e=0 and
the exponent is again zero. If the formula is true, the exponent is +1 for
a=0 and -1 for a=1.

Call this reversible word W. On a false formula W is the identity on **every**
main, auxiliary, and tag state. On a true formula it preserves y=x,a=0 and
applies V to all tag states there. No clean auxiliary bit is assumed when
asserting the false-case global identity. The existential true-case embedding
is allowed to select a=0.

The expanded word has length M=4T+4=2^(2m+3), with uniform polynomial-time gate
access. The tag permutations V and V^-1 are constant lookup circuits because
G is fixed.

## 5. A compiler with one irreversible gate and safe invalid clocks

Choose r=bitlength(M+1), and choose the first r primes, except that in the
cyclic case exclude the fixed prime q from Section 3.2. Put L equal to their
product. Then L>=2^r>M+1, all block lengths and the binary length of L are
polynomially bounded, and in the cyclic case gcd(L,q)=1. Using one extra prime
when q is skipped preserves the usual polynomial prime-size bound.

Use the prime-clock construction from the BP-Identity proof. There is one dummy
ordered block of length p for each selected prime p; all dummy functions are
identity. Every genuine main, auxiliary, tag, and clock coordinate is in a
singleton ordered block. The p-register uses ceil(log2 p) bits. A valid
encoding c<p increments modulo p; an invalid encoding c>=p remains fixed.
Consequently every register returns after L steps, and validity is invariant.
All valid register tuples identify a unique CRT phase in {0,...,L-1}.

For an all-valid clock, choose the data operation by the old CRT phase:

* phases 0,...,M-1 execute the corresponding gate of W;
* phases M,...,L-2 execute identity;
* phase L-1 applies H_0 to the tag and fixes all main and auxiliary bits.

Thus the unique possibly irreversible operation is at the **last** phase.
For any clock with at least one invalid register, every substep applies H_0
to the tag and leaves the main and auxiliary bits fixed. Clock updates continue
as specified. This differs deliberately from the identity proof's invalid-clock
freezing: cyclic target patterns require avoiding accidental fixed-point copies.

Every output circuit uses the old configuration. The CRT arithmetic, gate
indexing, tests for the final phase, and constant tag lookups have polynomial
size. The selected dummy coordinate makes no difference, so the global substep
map is the same at every substep. The full-step schedule period is the squarefree
integer L. This construction is a valid polynomial-time reduction in the exact
source circuit/schedule model.

### All valid phases

At phase zero, the full data map is F_0=H_0 W. At an arbitrary initial valid
phase s, let P_s be the prefix product of phases 0,...,s-1, and let S_s be the
remaining suffix product. Since H_0 occurs at phase L-1, the prefix P_s is a
permutation for every possible s, including s=L-1. We have F_0=S_s P_s.
The full product starting at s is

    F_s = P_s S_s = P_s F_0 P_s^-1.

Therefore every valid-phase full-step map has a functional graph isomorphic
to the graph at phase zero. Padding does not change this argument. It does
not rely on H_0 being invertible.

### All invalid encodings

An invalid encoding stays invalid, and all clock registers return after L
updates. On this entire subset the full data map fixes y,a and applies H_0^L
to the tag. In the acyclic case H_0^L=H_0. In the cyclic case it has only
q-cycles, since q does not divide L. All dummy bits also return unchanged.
Thus invalid encodings cannot introduce the forbidden local pattern used in
Section 3.

## 6. Correctness of the reduction, including disconnected patterns

If the quantified formula is false, W=id globally. At every valid phase the
full-step graph is a disjoint union of copies of H_0, up to conjugacy. At every
invalid clock it is a disjoint union of copies of H_0^L. Neither union contains
G: in the acyclic case no vertex has r distinct nonself predecessors; in the
cyclic case no directed cycle has length at most k. These are local obstructions
to one component of G and remain valid even if an attempted embedding spreads
different components over different clock/workspace copies. Identity dummy
coordinates do not create new edges between copies.

If the formula is true, consider initial valid phase zero, main state y=x,
and auxiliary bit a=0. The whole computation returns y and a and acts on the
tag by H_0 V=H_1. The tag copy therefore contains the literal chosen embedding
of all of G. This works even for disconnected G and isolated vertices.

The reduction is consequently YES iff the input quantified Boolean formula
is true. This proves PSPACE-hardness for every nonempty-arc G of outdegree at
most one. PSPACE membership follows by enumerating injective k-tuples of
configurations, using kN bits, and simulating one full step for each required
arc with polynomial-bit counters and state buffers. Here k is fixed; the
schedule L has polynomial binary length. No nonuniform truth table for the
input formula is used.

The two remaining cases in Section 1 are immediate: a functional graph cannot
contain two outgoing neighbors at one vertex, and an edgeless pattern only
requires enough distinct configurations. This completes the candidate proof.

## 7. Why the collision/bijectivity exception is compatible

Let P_fork be the three-vertex pattern a->c and b->c with a,b,c all distinct,
and let P_loop be the two-vertex pattern a->c,c->c with a!=c. A finite map is
noninjective exactly when it contains P_fork **or** P_loop. This is a union of
two different fixed-pattern languages, not a single-pattern instance of the
classification. The source's coNP-completeness of bijectivity, hence
NP-completeness of noninjectivity, therefore does not contradict the theorem.

In the fork reduction, both outcomes can be noninjective: the false case has
only collisions into fixed roots, whereas the true case moves the target out
of its own fiber. An NP certificate of some collision cannot decide which
pattern occurs. In general, a union of PSPACE-complete languages need not
inherit PSPACE-hardness from either summand's reductions.

The primary paper's sentence about new coNP-complete problems is immediately
followed by its universal bijectivity problem. It does not exhibit a fixed
partial functional G with a coNP upper bound. The present theorem concerns
ordinary subgraphs; an induced-subgraph classification would be a different
question.

## 8. Exact finite supporting checks and remaining review

`bp-subdynamics.py` exhausts every nonempty partial successor map on 1..5 labeled
vertices. It constructs H_0,H_1,V, checks the labeled fiber capacities, verifies
H_0 V=H_1 on every tag, and verifies the relevant false-case obstruction. For
all patterns on at most three vertices it also independently tries every
injective vertex assignment to test H_0 avoidance and H_1 containment directly.

Representative single-edge, path, fork, extended-fork, three-predecessor,
loop, mixed, and disconnected patterns test both truth values, every valid
starting phase, every data state, and every invalid clock encoding. Their
compiler places H_0 at the final clock slot and verifies the exact conjugacy
equation, rather than only testing whether selected examples have an embedding.

Executed output:

```text
acyclic fixed-pattern gadgets: 1436
cyclic fixed-pattern gadgets: 7035
gadget tag states: 95458
explicit tiny embedding decisions: 144
phase_conjugacy_states: 21168
invalid_clock_tag_cycles: 5588
truth_pattern_instances: 18
PASS
```

The repository's BP-Identity counting companion has no subdynamics result;
exact code searches for BP-Subdynamics and subdynamics returned no existing
related target. These searches are discovery evidence, not proof of repository
absence. Current scoped web searches found the primary paper, earlier SAND
paper and author slides but no later full classification. No exhaustive
novelty claim is made. The full theorem, source scope, and priority still need
two independent persistent nonauthor reviews before a new original solution
is counted.
