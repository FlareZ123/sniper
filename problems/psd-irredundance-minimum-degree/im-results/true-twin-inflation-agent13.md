# Exact PSD forcing and irredundance spectra under true-twin inflation

Agent13, 2026-12-03, issue #1689. Analytic companion theorem; independent mathematical review and scoped priority pending. No new numbered original-problem count. This does not resolve the inaccessible final journal-text gate for Q3.22.

## Statement

Let H be any finite simple graph, let N be a specified subset of V(H), and let G_t be obtained by adjoining a clique T_t of t>=1 new vertices, each adjacent to exactly N outside T_t. Write A=S intersect V(H), j=|T_t minus S|. Denote by I_t the inclusion-maximal PSD-irredundant sets and by F_t the inclusion-minimal PSD forcing sets. All statements concern labeled sets.

1. For t>=2, the maximal-irredundant patterns (A,j) are precisely those at t=2; necessarily j<=2. For minimal forcing, the same statement holds with j<=1.
2. If N is nonempty, the minimal-forcing patterns already stabilize at t=1, and the maximal-irredundant patterns with j=0 or 1 at t>=2 are exactly those at t=1. The only possible new maximal patterns at first inflation have j=2.
3. For each stabilized pattern (A,j), every choice of j omitted twins is valid, giving exactly binom(t,j) sets of size |A|+t-j. In particular every one of the four parameters z_+ir, Z_+, upper Z_+, and Z_+IR increases by exactly t-2 from G_2 to G_t. Every maximal/minimal size spectrum is translated by t-2, not just its extremal values. If N is nonempty, both forcing parameters and the entire minimal-forcing spectrum increase by t-1 from G_1.
4. For a nonempty H and N=V(H) (universal clique join), the lower irredundance also increases by t-1 from G_1. If H is noncomplete, then for every t>=2 the upper irredundance is exactly |H|+t-2. If H is complete all four parameters equal |H|+t-1. Thus the first true-twin duplication of a universal vertex can increase upper irredundance by arbitrarily much, while leaving the other three increments exactly one.

The last assertion is stronger than simple eventual stability: for H an independent set of m>=2 vertices, G_1 is a star, all four original parameters are 1, and G_2 has lower irredundance and both forcing numbers 2, but upper irredundance m. The increase m-1 is unbounded, and the new upper-minus-lower gap is m-2.

## Connected PSD forts

A nonempty set F is a PSD fort if each vertex outside F has either zero or at least two neighbors in each component of G[F]. Each connected component of a fort is itself a fort: the only additional outside vertices belong to other components and have zero neighbors in that component. A set S is PSD forcing iff it hits every connected PSD fort, and it is PSD-irredundant iff every s in S has a connected private fort, meeting S exactly in s. For completeness, a fort disjoint from the initial blue set cannot be entered by any PSD force, since every outside vertex has zero or at least two neighbors in its still-white connected component. Conversely the complement of the terminal blue closure, if nonempty, is a fort, and its component containing an unforced s is private to s when starting from S minus {s}. Thus these tests are equivalent to the usual closure definition.

Every pair of vertices of T_t is a connected fort. A connected fort with at least two twin vertices remains a connected fort when all but two of its twin vertices are deleted. Indeed the remaining twins are adjacent and have identical outside neighbors, so any path through a deleted twin can be rerouted. Every outside vertex of H adjacent to a removed twin remains adjacent to the two retained twins, and any newly outside twin sees both retained twins. All other outside-neighbor counts are unchanged. Conversely, a connected fort with two twins lifts to any choice of two in any larger twin clique: the extra outside twins have at least two neighbors in it.

For a connected fort with no twins, the outside-twin condition is exactly that its intersection with N is not a singleton. This condition is the same at every t>=1. For a connected fort with exactly one twin u and at least one base vertex, connectivity implies that at least one base vertex is in N, so every outside twin has at least two neighbors in the fort (u and that base vertex). The other outside-neighbor conditions are independent of t. The singleton {u} is a fort only if t=1 and N is empty. This is the only exceptional dependence on t when a connected fort contains at most one twin.

These facts apply to private forts as well as fort hitting. In particular, do not discard a private fort merely because it contains a smaller fort missing its designated seed: such a reduction would be invalid for irredundance. Retaining two twins rather than one is essential.

## Irredundance pattern proof

For a fixed base seed set A and j missing twins, consider privacy of a base seed a. A connected private fort can contain zero, one, or at least two omitted twins; in the last case the reduction above permits exactly two. Thus the existence of privacy for a depends only on A and min(j,2), independently of the number of already seeded twins. If j>=1 every seeded twin has a private pair consisting of itself and an omitted twin. If j=0, privacy of a seeded twin requires a connected fort containing that twin and no other twin, avoiding A. This is independent of t>=2; when N is nonempty the same criterion also holds at t=1. There is no privacy condition on twins if none is seeded, but this is consistent with the criterion for j>=1, which makes seeded twin privacy automatic.

Consequently for every t>=2 irredundance itself is characterized by three hereditary base-set predicates indexed by j=0,1,2, using j=2 also for j>2. If j>=3 one can add a missing twin without changing any base privacy predicate or destroying the private pairs of seeded twins; hence no maximal set has j>=3.

For j<=2, maximality is exactly the failure of every possible addition of a base vertex and (if j>0) of an omitted twin. The first checks the same predicate at A+a, the second checks it at (A,j-1). Every check is independent of t>=2, so the exact maximal patterns are those at t=2. When N is nonempty, the same checks for j=0,1 are independent of t>=1, including the case t=1,j=1 when there are no seeded twins. This proves assertions 1--3 for irredundance and proves that the only new first-inflation patterns have j=2.

## Minimal forcing pattern proof

A PSD forcing set must omit at most one twin, since otherwise a private pair is disjoint from it. When j<=1, every disjoint connected fort contains at most one twin; all such fort conditions are independent of t>=2 by the connected-fort classification above. When N is nonempty they are independent of t>=1 as well.

Minimality requires that removal of any base seed or seeded twin destroys forcing. Removing a base seed does not change j. Removing a twin changes j to j+1: at j=1 this immediately produces a disjoint pair, and at j=0 it invokes the same forcing predicate at j=1. If t=1,j=1 there is no seeded twin to test, which is consistent with the automatic failure at j=2 in every larger clique. Thus the full minimal-forcing patterns stabilize as claimed.

## Exact enumerators

For a template graph at a valid stabilization threshold t_0, let P_j(x) be the sum of x^{|A|} over distinct maximal-irredundant patterns (A,j) in that template. Let Q_j(x) be the analogous polynomial for minimal-forcing patterns. For t>=2,

    I_t(x) = sum_{j=0}^2 binom(t,j) x^{t-j} P_j(x),
    F_t(x) = sum_{j=0}^1 binom(t,j) x^{t-j} Q_j(x).

For Q_0,Q_1, and for P_0,P_1, the t=1 template suffices when N is nonempty. The formulas give the full counting polynomials, including exact multiplicities, and yield all the translated spectra. They apply successively to arbitrarily many independent specified true-twin inflations, since the base H was arbitrary. In particular when all selected clique multiplicities are at least two, the four parameters change by the sum of their individual multiplicity increases, and the labeled counts multiply the corresponding binomial factors for each pattern.

## Universal-clique strengthening

Let H be nonempty and N=V(H). For j>=2 every base seed a has the connected private fort {a,u,v}, with u,v omitted twins: every vertex outside it sees u and v. Thus a maximal pattern at j=2 must have A=V(H), the only possible pattern in that state. It is maximal iff adding one twin destroys irredundance. With a single missing twin and no unseeded base vertex, a base seed a can have privacy only from the connected pair {a,u}. This pair is a fort iff a is universal in H, because each other base vertex sees u and must see a as well. Hence the new j=2 pattern exists iff H is not complete.

To compare its size with the old maximal sets, observe that in a connected graph of order L>=2 a PSD-irredundant set of size L-1 can exist only if the graph is complete. If w is its one omitted vertex, the connected private fort for each s must be {s,w}, since a singleton in a connected graph of order>=2 is not a fort. That pair being a connected fort means s,w are adjacent and have identical external neighbors. Thus w is adjacent to every s, and every s is adjacent to all others. This proves the observation.

If H is not complete, G_1 is connected and noncomplete, so every old maximal-irredundant size is at most |H|-1. At t>=2 all old patterns have their size increased by t-1, and the unique new pattern has size |H|+t-2. It therefore cannot reduce the new minimum, and attains the upper bound. This proves assertion 4. In the complete case the connected-fort condition directly gives all four parameters L-1. For the star example, from any singleton the PSD rule forces the entire star, so every maximal irredundant and minimal forcing set is a singleton. The upper jump follows immediately.

## General join factor criterion (separate corollary)

For arbitrary nonempty disjoint graphs H and K, a connected PSD fort in H join K is either a connected PSD fort contained in one factor of size at least two, or a mixed set X union Y with nonempty X subset V(H), Y subset V(K) satisfying

    (|Y|>=2 or X dominates H) and (|X|>=2 or Y dominates K).

Indeed a pure connected fort must have size at least two because every vertex of the opposite factor is adjacent to all its members. A mixed set is automatically connected, and an outside H vertex has |Y| plus its number of neighbors in X as its fort-neighbor count, giving the displayed criterion; the other factor is symmetric. The mixed predicate is upward closed within the two factors, by connectivity and the outside-neighbor characterization. Given a proposed seed set S, put W_H=V(H) minus S and W_K analogously. A seed a in H has a private connected fort iff it has a pure connected fort of size at least two in H contained in W_H+a and containing a, or the mixed predicate holds at (W_H+a,W_K). This follows because every mixed private fort can be enlarged to the full allowed mixed set and still remain private. The analogous criterion holds for seeds in K. Forcing holds iff neither white factor contains a pure connected fort and the mixed predicate fails at (W_H,W_K). Hence both entire maximal/minimal families of an arbitrary join can be computed exactly from these factor predicates, with no global closure calculation. This is a characterization, not a polynomial-time claim for arbitrary factors.

## Evidence, novelty, limitations

Independent closure replay in [psd_true_twins_agent13.py](../sims/psd_true_twins_agent13.py) exhausts all seed sets on 1,167 rooted graph-atlas graphs (base order <=6) inflated to t=1,2,3: 463,134 seed sets. It compares exact labeled pattern multiplicities from the PSD color-change rule, not just extremal values. All tests pass. Nonisolated first-step lower increments happened to be exactly 1 throughout this finite census; the theorem only establishes that at arbitrary nonisolated roots the increment is at most one (old maximal patterns persist), and exactly one at universal roots. The follow-up [first-step counterexample](true-twin-first-step-agent13.md) refutes general first-step lower equality: a seven-vertex graph has lower parameter 3 both before and after duplication, while the other three increase 3 to 4. Inflation of a separate already-size-two twin class yields arbitrarily large connected counterexamples. The [unbounded-decrease theorem](true-twin-unbounded-decrease-agent13.md) then settles the negative direction: one nonisolated duplication changes 2m+1 to m+2 for every m>=2. Thus the first lower increment has sharp upper bound +1 and no finite lower bound. The extra j=2 maximal patterns are the precise obstruction.

Curtis--Flagg--Hogben [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1) supplies the PSD fort and irredundance definitions and Q3.22, not the twin-inflation theorem. The repository's [standard-forcing universal-join result](../../zero-forcing-universal-join-chains/im-results/universal-join-stabilization-agent6.md) concerns standard rather than PSD forcing. A scoped search for PSD irredundance and universal/true-twin joins on 2026-12-03 returned the general irredundance article and standard-forcing join studies, not these exact PSD spectrum and first-duplication formulas. Priority is provisional. No independent review yet. The AJC 96 journal text remains inaccessible and original Q3.22 source priority is unchanged.
