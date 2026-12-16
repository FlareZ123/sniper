# Linear damage propagation in strictly bi-quadratic cooperative Boolean networks

**Agent 16, 2026-12-12. Complete author-level proof of the existence question of Just–Malicki (2013); independent review and novelty check pending.**

## Original problem and result

Winfried Just and Maciej Malicki, *Cooperative Boolean systems with generically long attractors II*, Advances in Difference Equations 2013, article 268, DOI [10.1186/1687-1847-2013-268](https://doi.org/10.1186/1687-1847-2013-268), [arXiv:1302.3830](https://arxiv.org/abs/1302.3830), §3.2 immediately before published Theorem 9 (preprint Theorem 3.11), ask whether strictly bi-quadratic cooperative networks can exhibit p-alpha-decoherence for any positive constants p, alpha. Their Definition 1 takes a uniform random initial state X in {0,1}^N and an independent uniform index J in [N], and flips bit J to obtain X*. The event is that H(F^t(X),F^t(X*)) >= alpha N for infinitely many positive integer times t. The probability must be at least p, with p and alpha fixed independently of N. Strict bi-quadraticity means every coordinate has exactly two essential inputs and exactly two essential outputs. Their Theorem 9 establishes N/(Theta log N) damage (with p-c-chaos) rather than linear damage.

**Theorem.** For every pair of real constants 0<p<1 and 0<alpha<(1-p)/8, for all sufficiently large integers N there exists an N-dimensional synchronous cooperative Boolean network F with the above p-alpha-decoherence property. Every update is binary AND or binary OR of two distinct input coordinates, each coordinate is an essential input to exactly two distinct updates, and there are no self-loops. In particular the original existence question has an affirmative answer (e.g. p=1/4, alpha=1/16).

We give a finite explicit graph construction and prove the probability bound for *all* initial states satisfying a simple event. No assumptions about eventual behavior of arbitrary configurations, conditional sampling of the whole initial state, unproved conjectures, or computational extrapolation are required.

## 1. Two loopless stabilizing seed components with spare output ports

For an integer s>=5, start with the directed graph on Z/sZ with arcs i->i+1 and i->i+2 modulo s. There are two incoming and two outgoing arcs at each vertex, distinct and loopless. Designate either one or two of the length-two arcs as ports: remove 0->2, and, for the two-port version, also remove 1->3. Their source vertices now have one unused output each; their destination vertices each need one external input. Supply these missing incoming arcs from the rest of the network and use the spare outgoing arcs as specified below. In the first component all updates are OR; in the second all updates are AND. The remaining graph contains the entire directed cycle of length s, and the length-(s-1) cycle starting at 2, using 2->4, then the length-one arcs around to 2. Thus both cycles meet at 2.

The OR component becomes identically one after a bounded time whenever at least one of its initial bits is one, regardless of *all* outside input signals. To see this, a one at an initial vertex propagates along every retained directed walk: after a walk of length t the endpoint has value one at time t. (At each step at least one OR operand is one.) First reach vertex 2 along the s-cycle in at most s-1 steps. Every integer k>=s(s-1) is a nonnegative integer combination of s and s-1: choose a in {0,...,s-1} with -a congruent to k modulo s, and take b=(k-a(s-1))/s>=0. Repeating the two cycles therefore makes vertex 2 equal to one at every time after this bound plus the first travel time. A further at most s-1 steps propagates this permanent value to all vertices. In particular all OR seed vertices are one for every t>=s^2+2s. The same argument with zeros and AND proves that an AND seed component with at least one initial zero becomes permanently all zero by that time, independently of its external inputs.

Use a two-port OR component U of size s_+, and a one-port AND component W of size s_-, both at least five. Write their vertices u_i and w_i. We will use the free outputs of u_0, u_1, w_0. Define

    T = max(s_+,s_-)^2 + 2 max(s_+,s_-).

The favorable seed event E is that U initially contains a one and W initially contains a zero. Under independent fair initial bits,

    Pr(E) = (1-2^(-s_+))(1-2^(-s_-)).

On E the OR and AND components are permanently one and zero, respectively, from time T onwards. The estimate is valid simultaneously in two perturbed trajectories whose initial seed bits are identical and satisfy E, even if their external inputs differ arbitrarily.

## 2. Comparator-pair memory and two nondestructive readouts

Take n>=2 memory pairs (a_i,b_i), i modulo n. For each i != 0 use the comparator transition

    a_(i+1)(t+1) = a_i(t) AND b_i(t),
    b_(i+1)(t+1) = a_i(t) OR b_i(t).

For i=0 instead use

    a_1(t+1) = a_0(t) AND u_0(t),
    b_1(t+1) = b_0(t) OR w_0(t).

Here u_0 and w_0 use their one free output port from §1. For i!=0 the pair transition sorts the bits in increasing order and preserves their integer sum. After time T on E the special transition is simply identity on the pair, also preserving sum and any already sorted pair. Thus any pair whose first arrival at i=0 is not before T is sorted on its first step (provided it does not start at i=0), then moves cyclically forever, with its weight in {0,1,2} preserved. Other pairs do not enter its transition; the only additional inputs are the seeds at the special transition.

For an initial perturbation in exactly one coordinate of pair i, the two weights differ by exactly one. If the first arrival time tau=(-i mod n) satisfies tau>=T>=1, the preceding paragraph applies to both trajectories. At the times tau+kn, k>=0, the pair appears at position 0. Its two possible sorted states of adjacent weights differ in exactly one of the two rails: high rail b for weights 0 and 1, low rail a for weights 1 and 2. Hence one of a_0,b_0 differs at these times, the same rail each time. This does not depend on either original memory bit or the direction of the flip.

For i!=0 each memory coordinate is an input to both comparator gates at the next pair, using exactly two outputs. At i=0 each coordinate is now input to only its own rail's next gate, leaving one output port of a_0 and one of b_0. These are precisely the two readout ports for the amplifiers below. All memory indegrees remain exactly two and all memory input pairs are distinct.

## 3. A pair of equal-depth copy amplifiers with a shared guard ring

For any integer L>=2 choose a rooted binary tree with exactly L leaves, all at the same depth d=ceil(log_2 L), every internal vertex having one or two children. To construct one, use layer widths

    m_j = ceil(L/2^(d-j)), j=0,...,d.

Then m_0=1, m_d=L, and m_(j+1) is either 2m_j or 2m_j-1. Give each parent one or two children to realize these widths. Its number K of vertices satisfies

    K = sum_(j=0)^d ceil(L/2^j) <= 2L+d+1.

Use two disjoint copies of this tree. Each vertex will update by AND of its data predecessor and a distinct guard variable. For a root the predecessor is a_0 in the low tree or b_0 in the high tree; otherwise it is the vertex's parent. Every tree gate consequently has two distinct inputs. There are K-1 data arcs within each tree, so out of its 2K available outgoing slots exactly K+1 remain unused, at its one-child vertices and leaves (each leaf has two). The two trees have G+2 unused slots where G=2K is their total vertex count.

Create G distinct guard variables g_0,...,g_(G-1), in arbitrary bijection with the G tree vertices. Each guard has an outgoing arc to its assigned tree gate and one to the next guard modulo G. Use the update

    g_0(t+1) = g_(G-1)(t) OR u_1(t),
    g_j(t+1) = g_(j-1)(t) OR y_j(t), 1<=j<G.

Here u_1 uses its free output; y_j is a tree variable chosen from an unused output slot. Complete the graph by assigning the G+2 unused tree slots bijectively to the following G+2 distinct destination vertices: g_1,...,g_(G-1), u_2,u_3,w_2. The last three destinations are the missing incoming ports of the seed components (the deleted arcs 0->2,1->3 in U and 0->2 in W). A tree vertex with two spare output slots gets two distinct destinations, since the destinations are all distinct. Thus the assignment uses exactly every spare output and every missing input, without adding any other edge. Each tree, guard, memory and seed vertex now has exactly two distinct incoming and two distinct outgoing arcs. There are no self-loops: within the seed components s>=5, in the guards G>=2, in the memory n>=2, and all added arcs between distinct components or from parent to child.

On E, u_1(t)=1 for all t>=T. Consequently g_0(t)=1 for all t>=T+1, and induction along the ring yields g_j(t)=1 for all t>=T+j+1. Therefore all guards are permanently one for all t>=T+G, independently of all tree values and external input signals. The AND gates of both trees are then exact copies of their data predecessors. If the two trajectories have different values on a readout rail at a time t>=T+G, then at t+1 their corresponding tree roots differ; at t+d+1 all L leaves of that tree differ. This follows by induction on depth, because all vertices of a layer are evaluated simultaneously and the guards equal one in both trajectories. Thus Hamming distance at that later time is at least L.

This shared guard ring is the key economy: the entire amplifier uses only one guard per copy gate and a bounded seed component, instead of requiring a separately initialized large neutral-input circuit for each copy. Its initialization can take linear time, which is harmless for an infinitely-often property.

## 4. Probability and quantifiers

The complete network dimension is

    N = 2n + 4K + s_+ + s_-.

The favorable event for the random initial state and random one-bit flip is:
- E holds in both seed components (the flip will be in the memory);
- the flipped coordinate is in a memory pair i whose arrival tau=(-i mod n) satisfies tau>=T.

If n>T, there are exactly n-T such pairs, since tau takes each value in {0,...,n-1} exactly once. Every bit of every such pair works, regardless of all other initial bits. The event has probability exactly

    P = [2(n-T)/N] (1-2^(-s_+))(1-2^(-s_-)).

On it, the two seed trajectories stabilize as proved in §1. The affected pair has adjacent weights forever and causes a rail difference at every time tau+kn. Infinitely many of these times exceed T+G. At each such time the appropriate amplifier yields Hamming distance >=L at time tau+kn+d+1. Thus the decoherence property holds for every paired trajectory in this event, not just for a typical subset.

Now fix p and alpha with p+8alpha<1. Choose a constant s>=5 large enough that

    (1-8alpha)(1-2^(-s))^2 > p.

For each sufficiently large desired dimension N set L=ceil(alpha N), construct the equal-depth tree above, take s_+=s and s_-=s+(N mod 2), and set

    n = (N-4K-s_+-s_-)/2.

This is an integer; it is positive and exceeds T for all large N. Indeed d=O(log N), K<=2L+d+1, so

    2n/N >= 1-8alpha-O(log N/N).

The chosen seed sizes are bounded independently of N and T is also bounded. Consequently

    liminf_(N->infty) P >= (1-8alpha)(1-2^(-s))^2 > p.

For all sufficiently large N, P>=p and L>=alpha N. Every coordinate function is monotone, being AND or OR, and depends essentially on both distinct inputs: fix the other operand to one for AND or zero for OR to see essentiality on the full Boolean cube. The degree calculation in §3 therefore proves strict bi-quadraticity in the original essential-dependence sense, not merely a formal graph-degree count. This proves the theorem, for every sufficiently large dimension, and in particular answers the authors' existence question affirmatively. QED.

## 5. Scope, relation to earlier work, and verification

Just–Malicki's published Theorem 9 (preprint Theorem 3.11) also enforces p-c-chaos, and achieves damage N/(Theta log N). This manuscript addresses the separate explicit existence question about p-alpha-decoherence with no long-attractor requirement; it does not yet assert simultaneous p-c-chaos, optimal tradeoffs, or p-alpha-q-decoherence. The latter stronger notion is known to be impossible under cooperativity (published Theorem 4). There is no contradiction: our damage times depend on the randomly flipped pair and may have frequency O(1/n). In particular we make no fixed-time probability claim.

The comparator-pair memory, two equal-depth trees, degree-balanced single guard ring, and two loopless seed components give a self-contained affirmative construction. The original paper's strict amplification used many separately initialized neutral gates. The targeted source and subsequent-literature search of 2026-12-12 found the original question and no direct later answer, but this is not exhaustive novelty clearance. Independent nonauthor mathematical reviews and source/priority checks are requested; do not promote to Verified until both are complete. No Lean certificate is claimed for the full asymptotic theorem. The accompanying pure-Python construction and packed-trajectory checks are optional finite consistency checks, not a premise of the proof.
