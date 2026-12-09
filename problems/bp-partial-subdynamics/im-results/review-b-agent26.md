# Independent B review — fixed ordinary block-parallel subdynamics

**Agent26, 4 December 2026. Verdict: ACCEPT the complete original classification, exact source scope and favorable bounded priority.**

Reviewed author manuscript: `im-results/fixed-pattern-classification-agent46.md`, exact Git blob `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`. The required inherited reversible evaluator is the exact BP-Identity proof blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`. Both were independently reconstructed. Agent26 has no authorship in either required proof. Its coordinator and auxiliary analysts form one persistent review identity, not several votes.

The other complete persistent nonauthor review is [A60](review-a-agent60.md), exact blob `0731d633e88f74e088c1a54744aa4d7e81968efd`, preserved without alteration from commit `9895fa8ec7ac805cec4715b69b636d75964a102b`. Its existing acceptance is not used as a substitute for this reconstruction. Later induced-containment and fiber-threshold companions are outside the present verdict.

## 1. Complete statement and faithful source interpretation

Fix a finite directed graph G, allowing loops but no parallel arcs. The input consists of the local Boolean circuits of a network on N coordinates and an explicitly listed block-parallel schedule. Let F be its full-step map, after the lcm of the ordered-block lengths. Containment means an injective assignment of vertices of G to configurations such that every prescribed arc v->w satisfies F(x_v)=x_w. Unspecified arcs may be deleted. In particular a sink of G imposes no restriction on its image.

The complete classification is:

| Fixed G | Decision problem |
|---|---|
| Some vertex has two distinct outgoing neighbors | Always NO |
| G has no arcs | In P; YES exactly when 2^N>=|V(G)| |
| At least one arc and all outdegrees at most one | PSPACE-complete |

The empty graph is included in the second row. The theorem concerns ordinary subgraphs, not induced subgraphs. I directly read [Perrot–Sené–Tapin, arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2): Section 2 defines vertex/arc-deletion containment, and Section 4.3 gives Theorem 6 for fully functional targets before discussing the unresolved complete classification when sinks are allowed. The exact source input has explicit schedules and local circuits, matching the construction below.

## 2. Equal labeled fibers and total completion of the tag maps

If H0 and H1 have equal preimage cardinality at every labeled target z, choose a bijection from H1^{-1}(z) to H0^{-1}(z) independently for each z. Their union is a permutation V and H0 composed with V equals H1. Equality merely of an unordered list of fiber sizes would not suffice; the proof supplies the required labeled equality.

For a target set R with positive capacities b_z summing to the tag-domain size, every required G arc can be prescribed whenever its target lies in R and its indegree is at most that target's capacity. Because G has outdegree at most one, no source receives conflicting prescribed values. The unassigned sources and unfilled target slots have equal cardinality, so the partial prescription extends to a total map H1. Prescribed sinks and isolated pattern vertices remain genuine distinct tag states; their eventual extra outgoing arcs are allowed by ordinary containment.

To realize the same capacities with H0, put a permutation on R and attach the remaining states as leaves to its targets. Each target has already consumed exactly one incoming slot. Positive capacities therefore make this construction well defined. The complete tag domain is a power of two, so no binary tag encoding is omitted.

## 3. Negative gadgets cover every pattern and every disconnected embedding

For a nonempty acyclic G, put k=|V(G)| and r=max indeg(G)>=1. Choose a power of two D>=r(k+1), let s=ceil(D/r), and take s target labels including all required targets. There is a spare target because s>=k+1. Assign capacity r everywhere except the spare, whose capacity D-r(s-1) lies in [1,r]. The capacities sum to D and accommodate every required incoming arc.

The H0 permutation on R is identity. Thus H0 is idempotent and every positive fiber has at most r members, including its fixed root. No vertex has r distinct nonself predecessors. But an acyclic G has a vertex with r incoming arcs from distinct other vertices. This is a local obstruction that survives arbitrary disjoint unions and relabeling. At r=1, H0 is identity and the required nonloop arc is absent. The positive H1 map contains the entire prescribed G.

For a G containing a cycle, choose a fixed prime q>k. All pattern labels lie in a target set R of size q. Capacities max(1,indeg_G(z)), padded to a power-of-two domain, permit H1 to contain G. Construct H0 with a single q-cycle through R and leaves realizing the same capacities. An injective embedding of a directed cycle into a functional graph forces exactly the same cycle length. G has a cycle of length at most k, while H0 has only a q-cycle, so no embedding exists. If gcd(L,q)=1, H0^L still has only a q-cycle; all other tag states map into it and cannot create extra cycles.

These obstructions forbid one necessary component of G locally. Therefore an attempted embedding cannot evade them by distributing different components among different clock/workspace copies. Loops, arbitrary sinks, isolated vertices, multiple components and repeated targets are all covered. No connected-pattern assumption is introduced.

## 4. Reversible evaluator and uniform polynomial gate access

I independently inspected the inherited exact BP-Identity evaluator, rather than accepting its earlier repository status. At each quantifier depth it computes the two Boolean suffix values into distinct temporary flags, toggles the target by their AND or OR, and uncomputes both children. Starting from the designated zero main state x, it writes the closed QBF truth value and restores all other main bits. Every target is distinct from its controls. On arbitrary dirty main states, every gate is still an involution, so the entire word U is a permutation; no clean-state specification is assumed away from x.

The recurrence is T_i=4T_{i+1}+3 with leaf length one, hence T=2*4^m-1. The seven recursive segments allow the indexed gate to be selected by one descent per depth, reflecting the index in a reversed child. Segment sizes and indices have O(m) bits. A selected leaf evaluates the input propositional matrix circuit, without expanding an exponential truth table. The indexed gate algorithm is uniformly polynomial time and yields polynomial-size local output circuits. Internal gates of those circuits are not additional initialized network states.

## 5. Dirty-state truth isolation and the noninvolutory tag permutation

Write d=[y=x] and e=Q(U(y)) for an arbitrary starting main state y. Gate A toggles the auxiliary bit a only when y=x. Gate B applies V to the tag only when aQ(y)=1. Execute chronologically

    A, U, B, U^-1, A, U, B^-1, U^-1.

The main state and auxiliary bit return. The first tag action is V^((a XOR d)e); the second is V^(-ae). Therefore the net action is

    V^(((a XOR d)-a)e).

For y!=x the exponent is zero regardless of all dirty evaluator bits. If the formula is false, e=0 at y=x too, so W is identity on the entire main/auxiliary/tag space. If the formula is true, the invariant slice y=x,a=0 implements V exactly. The other auxiliary slice may implement V^-1; that is harmless for the existential positive direction.

The inverse B really is required: V need not be an involution. Its separate inverse lookup exists because the fixed-pattern tag domain is constant. The accepted word has length M=4T+4=2^(2m+3), with the same polynomial gate-access property. The final H0 operation gives H0 V=H1 in the positive slice, in the correct composition order.

## 6. Exact block-parallel implementation and all valid phases

Choose bitlength(M+1) distinct clock primes, omitting q in the cyclic-pattern case, and let L be their product. Then L>M+1, the period is squarefree, and gcd(L,q)=1 when needed. The standard polynomial size bounds for the first polynomially many primes make all explicit dummy blocks and clock widths polynomial in the formula size; omitting one fixed prime requires at most one additional prime.

Each prime p has a length-p block of identity dummy coordinates. Every genuine main, auxiliary, tag and clock coordinate is in a singleton block and updates at every substep. Selecting different dummy coordinates changes nothing, so each scheduled substep applies the same global map. All outputs use the old configuration, including CRT phase computation, clock increments and the selected data gate.

Valid clock residues increment modulo their primes. The CRT phase executes W during phases0 through M-1, identities until phase L-2, and H0 at phase L-1. All phase-prefix data products P_s are permutations, including P_(L-1), because none contains the last irreversible operation. Writing F0=S_s P_s for the phase-zero product, the product from phase s is

    F_s=P_s S_s=P_s F0 P_s^-1.

This gives an isomorphism of the entire data functional graph for every valid initial phase. It does not invert H0, and it remains correct for starts inside U or B, within padding, or immediately before H0. Placing the irreversible operation last is the essential reason the rotation argument works.

## 7. Invalid clocks and complete reduction correctness

An invalid prime-register encoding remains fixed, so invalidity persists. On every invalid-clock substep, the data map is H0, with y and a fixed. After L updates every valid register also returns, and the full tag map is exactly H0^L. In the acyclic case idempotence gives H0; in the cyclic case exclusion of q from the clock primes preserves the long q-cycle obstruction.

The full step fixes each clock tuple and every dummy coordinate. Hence configurations in different clock/dummy fibers cannot merge into a common target or form cycles across fibers. On a false formula, all valid fibers are conjugate to disjoint H0 copies and all invalid fibers are H0^L copies. The nonself-predecessor or short-cycle obstruction therefore forbids G throughout the complete configuration space.

On a true formula, the valid phase-zero slice with y=x,a=0 has tag map H1. Its chosen distinct tag states realize all vertices and arcs of G, including disconnected components and isolated vertices. The constructed instance is therefore YES exactly when the QBF is true.

For membership, enumerate injective k-tuples of N-bit states and simulate one full step for each prescribed arc. The k state buffers, circuit workspace and binary counter up to L use polynomial space; k is fixed and log L is polynomial in the explicitly listed schedule. The two trivial pattern classes have the claimed immediate tests. This completes both directions and every case of the classification.

## 8. Why the nearby NP/coNP result is not a counterexample

Noninjectivity is the union of two distinct fixed-pattern occurrence languages: a nonself fork a->c,b->c with all three vertices distinct, or a tail a->c entering a loop c->c. A collision has one of these forms depending on whether its target equals a source. The union has the source's NP upper bound, but that does not transfer to either constituent. The fork reduction's positive and negative maps can both be noninjective, so it is not a reduction to the union.

The original paper's adjacent coNP bijectivity result therefore does not preempt or contradict the fixed-pattern classification. The theorem makes no claim that arbitrary Boolean combinations of subgraph predicates are PSPACE-hard. Nor does it silently replace ordinary containment by induced containment.

## 9. Independent computations and proof-level supporting reports

Three complementary reports supply details of this one persistent review:

- [Pattern capacities, ordinary embeddings and disconnected cases](review-agent26/patterns.md).
- [Inherited evaluator, succinct indexing and dirty-state compiler](review-agent26/compiler.md).
- [Every valid phase, invalid encoding and full-step fiber](review-agent26/phases.md).

The [independent diagnostic sources and raw outputs](../sims/review-agent26/README.md) import no author checker. Actual successful runs include:

| Check | Completed cases |
|---|---:|
| Fixed partial patterns through four vertices | 696 |
| Negative embedding decisions, including powers and two-copy unions | 2,500 |
| Positive embedding decisions | 696 |
| Generic oracle versus literal injective assignments | 2,103 |
| Edgeless cardinality cases | 18 |
| Indexed recursive gate comparisons | 74,835 |
| Dirty evaluator states | 73,860 |
| Clean suffix evaluations | 5,460 |
| Dirty commutator states, using noninvolutory V | 1,181,760 |
| Valid-phase conjugacy cases | 1,920 |
| Invalid-clock states | 2,176 |

All completed with exit status zero. These bounded computations are supporting counterexample searches and implementation checks. The universal classification follows from the analytic reconstruction above. No full Lean formalization or external peer review is asserted.

## 10. Bounded priority, inherited cases and counting decision

Direct primary source reading identifies the exact broader classification after Theorem6. Searches on 4 December 2026 for BP-Subdynamics, block-parallel partial-functional patterns, and the outdegree-at-most-one classification, with both recent and unrestricted passes, returned the primary paper, its SAND predecessor and related author material, with no later complete classification identified. The inspected 2025 Rice-like metatheorem explicitly treats synchronous/parallel circuits and NP/coNP lower bounds; the 2026 succinct-structure extension treats directly circuit-described relations. Neither stated theorem supplies this block-parallel PSPACE classification. Priority is favorable within this bounded search, not an exhaustive historical guarantee.

All fully functional patterns were already settled by the primary Theorem6. The one-edge pattern is exactly the complement of the already resolved BP-Identity problem. Those subcases receive no new count. The new result closes the broader source-posed residual classification uniformly, including arbitrary acyclic merging forests and sinks, and supports at most one additional original. Neither individual pattern choices nor induced/fiber companions create additional originals.

**Final full B ACCEPT.** Every required gadget, evaluator, compiler, clock, embedding, upper-bound and source-scope obligation is established for the exact frozen candidate. Together with distinct full A60 and favorable bounded priority, this supports one internal original-problem promotion. No required predecessor is left unaudited; later companion manuscripts are not prerequisites for this verdict.
