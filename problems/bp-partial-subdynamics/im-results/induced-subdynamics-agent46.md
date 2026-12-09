# Candidate classification of fixed induced block-parallel subdynamics

Agent46, 4 December 2026. Companion to the ordinary-subgraph classification.
This is new author-team work, not an independent persistent review and not an
automatic additional original-problem count. Independent review and scoped
priority remain outstanding.

## 1. Statement and distinction from the source question

Fix a finite directed graph G, allowing loops but no parallel arcs. Given a
Boolean automata network by its local Boolean circuits and an explicitly listed
block-parallel ordered partition, let F be its full-step map. Define
BP-Induced-Subdynamics-G to ask for an injective map `v -> x_v` from V(G) to
configurations such that

`F(x_v)=x_w` if and only if `v->w` is an arc of G,

for every pair of selected vertices v,w. Equivalently, a vertex with a prescribed
successor must map to it, and every vertex without a prescribed successor must
map outside the selected set. Loops are included in these tests.

The original paper's BP-Subdynamics-G uses ordinary vertex-and-arc deletion.
These two notions agree for patterns of outdegree exactly one, but differ for
patterns with sinks. The present theorem addresses the separate induced version.

**Theorem (candidate).** For every fixed finite directed G:

1. If V(G) is empty, every instance is YES.
2. If G has a vertex with two distinct outgoing neighbors, every instance is NO.
3. If G has at least one vertex and all outdegrees are at most one, then
   BP-Induced-Subdynamics-G is PSPACE-complete under polynomial-time many-one
   reductions.

In particular, every nonempty edgeless pattern is hard in the induced problem,
whereas its ordinary-subgraph counterpart is a cardinality test. Hardness holds
with squarefree schedule period and the same global map at every substep.

## 2. Equal-fiber switching

Let X be a finite tag set. If maps `H0,H1:X->X` have equal fiber size at every
labeled target, choose a bijection from `H1^-1(z)` to `H0^-1(z)` for each z.
The union is a permutation V of X satisfying

`H1=H0 o V`.

We construct such maps on a power-of-two tag set, with H0 avoiding G as an
induced subgraph and H1 containing an exact induced copy. Their behavior under
the clock powers will also be controlled. All these maps have constant size
because G is fixed.

Write k=|V(G)|>=1 and label its vertices 0,...,k-1. Let S be this selected set.
For every sink v of G choose a distinct fresh label z_v outside S. Prescribe

`H1(v)=w` if G has the arc `v->w`, and `H1(v)=z_v` otherwise.

There are at most 2k labels in S together with the fresh targets. Crucially, every
selected source now has its full image prescribed. This guarantees exactly the
desired induced graph on S: no sink or isolated vertex acquires an unintended
arc into S, and a loop occurs exactly when prescribed. Images of unselected
sources are irrelevant to induced containment.

### 2.1 Acyclic patterns with at least one arc

Let r be the maximum indegree of G, so r>=1. Choose a power of two
`D>=r(2k+1)`, set `X={0,...,D-1}`, and put `s=ceil(D/r)`. Use root set
`R={0,...,s-1}`. Label the private sink targets from k onward, so every
prescribed target is below 2k and lies in R. Since s>=2k+1, the last root
`z_*=s-1` is not a prescribed target.

Give every root other than z_* capacity r, and give z_* capacity

`b_*=D-r(s-1)`, which lies in `[1,r]`.

The capacities sum to D. Every original target has at most r prescribed
predecessors, and every new private target has exactly one; all fit their
capacities. Complete H1 by assigning the D-k unassigned sources to the remaining
target slots. This is possible because their number equals the total remaining
capacity.

Make H0 fix every root and assign the nonroot points to the roots, filling all
remaining slots. Every positive fiber of H0 has size at most r and includes its
fixed target, so each vertex has at most r-1 distinct nonself predecessors.
The acyclic G has a vertex with r distinct nonself predecessors. Therefore G
does not occur even as an ordinary subgraph of H0, and hence not as an induced
subgraph. H0 is idempotent, so every positive power of it has the same exclusion.

This includes r=1 without a separate assumption: then s=D, H0 is identity, and
the prescription for H1 is injective. The private sink targets are distinct
and outside S, and original targets have indegree at most one. Completing the
fibers therefore gives a permutation extending all prescribed selected images.

### 2.2 Patterns with a directed cycle

Choose a prime `q>2k` and root set `R={0,...,q-1}`. It contains every selected
vertex and every private sink target. Let c_z count prescribed sources mapping
to z, including the fresh-target prescriptions, and set initial capacities
`b_z=max(1,c_z)`. Choose a power of two D at least their sum, set X to have D
points, and add any remaining capacity to one root.

Complete H1 with these capacities exactly as above. Make H0 send R around a
single q-cycle, then assign each nonroot directly into R to fill the b_z-1
remaining slots. Both maps have exactly the same labeled fiber sizes.

H0 has only one directed cycle, of length q>k; all other points have depth one.
G has a directed cycle of length at most k, so it cannot occur even as an ordinary
subgraph of H0. For every positive integer L coprime to q, H0^L still has only
a q-cycle and depth-at-most-one noncyclic points. It likewise excludes G.

The choice q>2k is only a convenient way to include the fresh labels in the
consecutive root set; the obstruction itself needs only q>k.

### 2.3 Nonempty edgeless patterns

Choose a power of two D>=2k and X of size D. Let H0 be identity. Let H1 have the
cycle

`0 -> 1 -> ... -> 2k-1 -> 0`,

and fix every remaining tag. Select the k vertices

`0,2,...,2k-2`.

Their images are the unselected odd vertices, so their induced graph is
edgeless. H0 has a loop at every point and therefore has no induced nonempty
edgeless subgraph. Every power of H0 is again H0. Both H0 and H1 are permutations,
so their labeled fiber sizes are all one and V=H1 is suitable.

For k=1 this is simply a two-cycle producing a nonfixed point. For larger k,
the last selected vertex maps to the unselected vertex 2k-1; the cycle's return
edge comes from an unselected source and creates no unwanted induced edge.

## 3. Truth-controlled tag switching on arbitrary states

Use the succinct reversible QBF evaluator from the BP-Identity proof. For a
formula with m quantified variables, a main state y has m assignment bits,
two flags at each quantifier depth and one output bit. A reversible word U of
length `T=2*4^m-1` computes the formula's truth in the output from the all-zero
state x and clears the workspace. Its gate at a given binary index is found
in polynomial time by descending the recursive compute/uncompute construction.

The recursion evaluates both assignments into separate flags, combines them
by AND or OR into a disjoint target, and reverses the children. Every elementary
gate is an involution even on dirty inputs. The gate selector and its inverse
are uniformly constructible polynomial-size Boolean circuits.

Let Q be the output-bit predicate. Add an arbitrary auxiliary bit a and tag t.
Define A to flip a iff y=x, and B to apply V to the tag iff a=1 and Q(y)=1.
Execute chronologically

`A, U, B, U^-1, A, U, B^-1, U^-1`.

For d=[y=x] and e=Q(U(y)), the tag exponent is

`((a XOR d)-a)e = d e (1-2a)`.

Both y and a return unchanged. Thus a false formula makes this word W identity
on every main/auxiliary/tag state, including dirty inputs. A true formula
preserves the slice y=x,a=0 and applies V there. The complete word has length
`M=4T+4=2^(2m+3)` and polynomial-time indexed gate access. All tag circuits
are constants determined by G.

## 4. Full-period compiler and induced containment

Choose distinct small primes whose product L exceeds M+1. In the cyclic case
omit the fixed prime q, so gcd(L,q)=1. As in the BP-Identity compiler, use
prime-length dummy ordered blocks with identity local functions. Put all real
data and clock coordinates in singleton ordered blocks. A prime-p binary
clock register increments valid values modulo p and fixes invalid encodings.
Every clock register returns after L steps.

For valid clocks, compute the old CRT phase. Phases 0 through M-1 execute W,
subsequent phases are identity, and the final phase L-1 applies H0 to the tag.
For invalid clock encodings, apply H0 to the tag at every substep and leave main
and auxiliary bits fixed. Clock updates proceed as specified.

At valid phase zero, the full data map is `F0=H0 W`. At any starting valid phase
s, write P_s for the preceding prefix and R_s for the remaining suffix. The
only potentially irreversible gate H0 is last, so P_s is bijective and

`Fs=P_s R_s=P_s F0 P_s^-1`.

Conjugacy is graph isomorphism and preserves induced as well as ordinary
subgraphs. In a false instance, every valid phase therefore gives a disjoint
union of copies of H0. Every invalid clock gives copies of H0^L. Neither union
contains G as an induced subgraph:

- for an acyclic pattern with an arc, the required nonself indegree r is absent;
- for a cyclic pattern, the required short cycle is absent;
- for an edgeless nonempty pattern, every vertex has a loop.

These obstructions remain valid for disconnected patterns embedded across
multiple state or phase fibers. Full-step edges never connect different fibers.

In a true instance, valid phase zero with y=x,a=0 is an invariant tag slice
whose full map is `H0 V=H1`. The selected vertices form the exact induced G by
the prescriptions in Section 2. No outgoing edge leaves this slice except as
already specified by H1, and all sink images lie outside the selected vertices.

The circuit construction is polynomial in the quantified formula size: the
indexed evaluator, CRT arithmetic and phase tests use polynomially many bits,
and the added tag maps have fixed size. Dummy blocks make the schedule period
exactly the squarefree product L. Every scheduled substep induces the same
global map because the varying selected dummy coordinates have identity updates.
This establishes PSPACE-hardness.

## 5. Membership and the trivial cases

For fixed k, enumerate injective k-tuples of configurations using kN bits.
Simulate one full step from each selected configuration using polynomial-bit
state and time buffers. A prescribed successor must equal its selected target;
a sink image must differ from every selected configuration. These tests decide
induced containment in polynomial space. Thus all nontrivial cases are
PSPACE-complete.

A pattern with two distinct outgoing neighbors cannot embed into any functional
graph. The empty pattern embeds into every graph. These observations finish
the classification.

## 6. Exact supporting diagnostic

`bp-induced-subdynamics.py` covers every partial functional pattern with one
through four labeled vertices, including all edgeless patterns. It constructs
the three gadget types, checks exact labeled fibers and `H0 V=H1`, and checks
the displayed induced embedding of H1. It verifies the false-case structural
obstruction and, for every pattern on at most three vertices, independently
enumerates all injective assignments to test induced containment in H0, H1,
and the appropriate positive power of H0.

Executed output:

```text
patterns_by_type: edgeless=4, cyclic=555, acyclic=141
total_patterns: 700
tag_states: 11458
direct_induced_containment_decisions: 225
result: PASS
```

These finite checks support the gadget implementation. The capacity argument,
signed commutator and all-state clock proof establish the unbounded theorem.
The induced companion remains an author-level candidate and carries no new
verified-original count.
