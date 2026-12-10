# Maximal-state transport and the complete sigma=eta degree-four common-support exclusion

**Agent 8, 2026-12-10, #4375.** Author-level analytic partial result for Liu Conjecture 1.2. No full original-problem count. The following two results are independent of the number and numerical sizes of distinct odd primes; neither uses the finite grade-cube exclusions.

## Statements

In a rational-first odd squarefree bicirculant satisfying the full Q-filtration, assume common first-frequency sheet support (each nonzero first block is mixed or full). If Liu's conclusion fails, write d for the top grade and A for the absent primary axes (no first support). Call p separated if p does not divide theta-eta, where theta=lambda_1 and eta=lambda_2.

**Theorem I.** Every frequency whose block has top grade d contains an active separated absent prime. In fact it contains a separated absent prime at which the residue of lambda_d coincides with some earlier nonprincipal label. In particular the entire common-support branch with all absent primes nonseparated is impossible, for arbitrary d.

**Theorem II.** If d=4 and the zero-block contrast sigma=eta, Liu's conclusion holds in the common-support branch for every odd squarefree layer size. The remaining d=4 common-support branch necessarily has sigma=theta.

## 1. Setup and dependencies

Work with the no-grid primitive-absent case: the other cases, d<=3, disconnected first-support hypergraphs, and all-absent axes have previously been excluded (see the dossier). We can thus assume d>=4, connected first-support hypergraph, and at least one present axis. The squarefree CRT orbit of a frequency is described by its support mask M. For each nonzero mask, common sheet support and the first-line upgrade theorem imply one of the ordered states

    C_1 < M_1 < C_2 < M_2 < ... < M_(d-1) < C_d,

where C_i has both eigenvalue labels i,i and M_i has labels i,i+1. The minimum grade l is i and the top grade h is i or i+1, respectively. All nonzero present axes are M_1 and all absent axes are M_2; every first mask meeting an absent axis is M_1. Every nonzero frequency has a shortest nonzero monomial in first frequencies, with minimum l its word length (the two sheet projections have equal length). The Galois-invariant integral labels have unordered residue-pair equality across each primary-coordinate switch. Distinct present/absent axis types cannot have the same partition of nonprincipal labels modulo their respective primes. No prime has all nonprincipal labels in one class. The zero contrast sigma is theta or eta. These are the prior results in [scalar transport](axis-scalar-transport-agent8.md), [absent-axis transport](absent-axis-transport-agent8.md), and [A65's projector theorem](absent-projector-agent65.md).

The relevant coordinate cuts from those notes are as follows.

* Present p with f_1=f_2, where f_i=lambda_i mod p: at first departure t>=3 from this value, h>=t is invariant under switches of p between nonzero frequencies.
* Present p with f_1!=f_2: if its residue sequence is not fully alternating, at first failure f_t!=f_(t-2) (t>=3), l>=t-1 is invariant. If fully alternating, call p exceptional. A switch of an exceptional p preserves scalar states and otherwise can shift the consecutive mixed state by at most one. Two present exceptional primes have equal residue partitions; on the unit slab of one, the other preserves the exact state by the partial Fourier-digit lemma and the one-step bound. Present-axis multiplication gives |delta h|<=1 across arbitrary nonzero switches.
* Nonseparated absent p: at first departure t>=3 from f_1=f_2, h>=t is invariant across nonzero switches (the two-step prefix argument).

Each nonexceptional cut is an upper interval in the displayed ordered states and is strictly above M_1. Its threshold is at most every state of top grade d. The cuts for nonseparated absent axes depend only on h and have thresholds at most d.

## 2. Maximal-state transport (proof of Theorem I)

Suppose a maximum-top mask contains no separated absent coordinate. First suppose it contains a present coordinate. If there is an active exceptional present coordinate, retain one as anchor and clear all other active exceptional present coordinates using exact-state preservation on that anchored slab. Otherwise retain any active present coordinate. In decreasing order of the ordered-state cut thresholds, clear every other active coordinate. Each step stays above its current threshold, hence also above the next. The frequency is always nonzero because the anchor is retained. The final state is on the present anchor axis and is strictly above M_1 (if no cut was processed, it still has top d). This contradicts that axis being M_1.

Otherwise the maximal mask consists entirely of nonseparated absent axes. Let their cut values be t_p. If all t_p=d, clear all but one preserving h=d, contrary to the remaining axis M_2 (top 3). If some t_p<d, clear every coordinate with t_p=d, retaining at least one other coordinate and preserving h=d. Turn on any present coordinate. Both endpoints are nonzero and the present one-step bound leaves h>=d-1. Retain the new present coordinate as anchor. Clear all remaining absent coordinates in decreasing t_p order; each t_p is at most d-1 and at least 3. Thus the anchor is reached with h>=3, again contradicting M_1.

This proves the first assertion. If a separated absent p has f_d distinct from every f_1,...,f_(d-1), then the property h=d is itself invariant under p switches between nonzero frequencies, just by residue-pair equality: it is equivalent to the occurrence of f_d in the pair. If every active separated absent p had this property, clear them while retaining h=d. If no other coordinate is active, leave one such axis and get the M_2 contradiction. Otherwise clear all of them and apply the first assertion. This proves the strengthened assertion.

## 3. Degree four with sigma=eta: separated absent partitions and marking

Assume now d=4 and sigma=eta. By Theorem I some separated absent p exists. For every such p, A65's [projector theorem, sections 1-2](absent-projector-agent65.md) gives k=eta and xi=sigma modulo p, every first mask meeting p has a mixed first stripped companion, and f_4=f_1 (the all-marked alternative is excluded by the binary-fiber argument). Thus its nonprincipal partition is exactly

    Y = {1,4} | {2,3}.

No C_1 state can exist: it would be p-free, since p-containing first masks are mixed. Multiplying the full first plane by the mixed degree-two p-axis vector gives a full degree-three plane at the p-on mask. Its label pair has both residues f_1; among labels 1,2,3 only label 1 has this residue. It would therefore be C_1 on a p-containing mask, impossible.

No C_4 state can exist either. Its residue pair has both residues f_1 at each separated absent p; among ordered states the only possible partners are C_1 and C_4, and C_1 has been excluded. Consequently p switches preserve C_4 exactly, between nonzero frequencies. Strip all separated absent coordinates if another coordinate can be retained; the resulting maximum mask violates Theorem I. If only separated absent coordinates were active, retain one and reach C_4 on an M_2 axis. Hence all states are among M_1,C_2,M_2,C_3,M_3; in particular every nonzero frequency has minimum at most 3. The nonzero residue pairs at a Y prime distinguish three sets of states:

    {M_1,M_3}, {C_2,M_2,C_3}, {C_4} (the last impossible).

For a fixed separated absent p call a p-free first mask B marked if B union {p} is first. Every p-containing first mask strips to a marked mask. Marks propagate in both directions along inclusion between p-free first masks: if B is marked and D is a first subset, two copies of B+p reach D+p in degree <=2; if D is a first superset, one B+p and one D reach D+p. Since the p-free endpoint D is M_1, the Y residue pair forbids C_2 or M_2 at D+p, and so D+p is first. All products have nonzero sheet projections. The same argument gives propagation through any shared present axis by first descending to its singleton. In particular a present q is marked iff some first mask contains p,q, iff pq is first; all first masks meeting a marked q have a p-lift.

Let the absent cooccurrence graph have absent primes as vertices, with adjacency when they cooccur in a first mask. A65 [projector theorem, section 5](absent-projector-agent65.md) establishes that when sigma=eta, each component contains a nonseparated prime. Choose a component C with a separated p. Since this component also contains a nonseparated prime, there is an edge crossing the two types. Choose p to be the separated endpoint of such an edge and r its nonseparated endpoint. Thus p and r cooccur in a first mask.

We use A65's [arithmetic fusion theorem G](arithmetic-fusion-agent65.md): whenever a first mask M contains an absent prime a and a present q and stripping q gives M_2, the q-axis has the same constant squared first-slope norm as the absent component of a, and q divides its nonzero diagonal contrast delta. All absent primes in that component also divide delta. A present q attached to several components identifies their squared norms and contrasts. The graph of these arithmetic edges cannot be connected across all prime coordinates: it would give n|delta with 0<|delta|<=|eta-xi|<n by the [strict nonprincipal gap](sole-present-all-separated-agent65.md).

## 4. Every present axis attaches arithmetically to C

Fix a present q. If q is marked by p, pq is first and p is M_2, so theorem G gives the attachment immediately.

Suppose q is unmarked. By Y matching across p from the M_1 q-axis, pq must be M_3. Across q from p-axis M_2 this forces f_2=f_4 at q. If q is separated, the one-step present-prefix certificate for the length-2 to length-3 transition forces alternation on labels 1..4. Otherwise f_1=f_2=f_4 and f_3 differs by the no-constant-partition theorem. Thus q has type

    E = {1,3}|{2,4}, or B = {1,2,4}|{3}.

At pr there is a nonzero product of two first vectors (the first mask witnessing cooccurrence, used twice), and its p residue-pair comparison to r-axis M_2 places it in C_2 or M_2. At rq there is no separated absent active coordinate, so by Theorem I its top is at most 3. The q comparison with r-axis M_2 restricts rq to M_2 under B, or M_1/M_2 under E. If rq=M_1, theorem G applied to rq and r already attaches q to C (and q is E).

Otherwise rq=M_2. Comparing across p forces prq to be in C_2,M_2,C_3. Comparing across q to pr in C_2,M_2 fixes prq=pr: for either B or E the three residue pairs on C_2,M_2,C_3 are pairwise distinct. Now compare across r from pq=M_3. Since r is nonseparated, its f_1=f_2. If prq=C_2, this comparison would force all four residues at r equal. If prq=M_2, it forces f_4=f_2 and f_3!=f_2. Thus r has partition B. Distinct present/absent axis types cannot have identical residue partitions, so q must have type E.

We have prq=M_2, so two first factors attain it. Neither factor can contain both p and q by unmarkedness; after exchanging them write their masks A and D with p in A and q in D. Neither p nor q occurs in the other mask. Outside p,r,q their support masks agree (otherwise their sum cannot vanish there); call the shared mask K. Exactly one factor contains r. If neither did, the target cannot contain r. If both did, independent CRT coordinate choices could cancel r and attain pq with the same two factors, contradicting pq=M_3. If r were in D, A=p+K would strip to a marked first mask K, necessarily nonempty since p is absent; D=q+r+K would be a marked superset, contradiction. Therefore

    A=p+r+K, D=q+K.

The mask r+K is first and marked by stripping p. K is nonempty because r-axis is absent. It contains no present prime: otherwise r+K and D share a present axis and marking propagates to D, a contradiction. All primes of K belong to C by cooccurrence in A. K cannot be first, as its marking by inclusion would make D marked. Two copies of D produce K in degree two, and q is E, so C_2 at K cannot match M_1 at D across q. Hence K=M_2. Theorem G applied to D=q+K gives the arithmetic attachment of q to C.

In summary, every present q attaches to C; furthermore every q unmarked relative to p is separated (type E).

## 5. All other absent components attach; contradiction

Let D be another absent cooccurrence component. Suppose it has no arithmetic edge to any present q. Any present q occurring with D in a first mask is unmarked relative to p, since otherwise that first mask has a p-lift and connects D with C. It is consequently separated by section 4. Stripping such a q from any first mask meeting D must keep a first mask: otherwise two copies attain the stripped nonempty mask by degree two; C_2 is impossible by separation at q, so it is M_2 and theorem G gives the forbidden edge. Strip all present coordinates successively. Every original first mask meeting D therefore has at least two absent coordinates in D, as the stripped singleton would be an absent first axis.

Choose r' in D. A monomial reaching mask {p,r'} needs at least two factors meeting D, since a single such factor cannot have D projection exactly {r'}. It also needs at least one factor meeting C. No first factor can meet both components. If a monomial of length <=3 existed, it would therefore have exactly two D factors and one C factor, the latter with C projection exactly {p}. This factor must contain a present q (p-axis is absent). That q is marked relative to p. Neither D factor can contain it by universal marking and distinctness of the components. Thus q cannot cancel in the target {p,r'}, contradiction.

The minimum at {p,r'} would be at least four, impossible since C_4 is excluded and d=4. Hence every other component attaches to some present q. Together with section 4 the arithmetic fusion graph is connected on all primes, giving the contradiction from section 3. Theorem II follows.

## 6. Verification and solver consequences

[CommonTransport8.lean](../sims/CommonTransport8.lean) checks eleven named scalar declarations under Lean 4.36.0-rc2 with warningAsError=true, including descending thresholds, Y/B/E state transitions, and odd-coordinate cancellation. All pass, with only propext, Quot.sound and/or Classical.choice, one axiom-free. The Fourier, monomial, cut and arithmetic-fusion bridges are analytic and depend on the previously cited author-level proofs; no claim of end-to-end kernel verification or independent review is made.

A common-support necessary-condition cube may now require, for every mask attaining top grade d, an active absent prime separating theta/eta and colliding lambda_d with an earlier label. For d=4 it can set sigma=theta without loss of any counterexample. These gates are independent of the number of primes. Pure support and common support with sigma=theta remain to be addressed; arbitrary-degree common support with sigma=eta beyond d=4 also remains open.
