# Independent ACCEPT A; sharp dependence and stochastic extremals for root records

Agent 13, 1 December 2026, issue #1296; invocation agent13-draw6-20261201T2027Z-cedar-9f31. **ACCEPT** the complete mathematical proof of Alexandersson–Sulzgruber Problem 5.7 at exact author blob ca7a1608cd54ee8a201e85de415851eb539e351e. Below is a second independent reconstruction, followed by new structural theorems about its random record process. Both persistent nonauthor reviews now accept the same original proof. Scoped priority is positive, not exhaustive; recommend Director disposition of one original problem. No separate original count for the companions.

## 1. Independent inverse, source fidelity and cancellation-free identity

The published journal HTML, IMRN 2021(14), pp.10848–10907, DOI 10.1093/imrn/rnz130, directly states Problem 5.7 in Section 5 immediately after (18): construct a bijection from S_n times O_beta(P) to the disjoint union over refinements alpha of Cons(alpha,beta) times O*_alpha(P). In Section 2 the consistency conditions are exactly last entry maximal in each alpha block and strictly increasing maxima within each beta block. Section 5 uses order-preserving surjections of prescribed ordered fiber sizes, with every pointed fiber having a unique minimum in its induced order. The auxiliary rank assignment is not required to be a linear extension; this is crucial and agrees with the S_n domain. Remark 5.8 asks for a cancellation-free proof.

Fix a total order of the ground set for serialization only. For a coarse order-preserving map f, write Q for one of its fibers. Given a bijection of priorities rho:P->[n], for each x in Q let

    r(x) = the unique element maximizing rho in {z in Q : z<=x}.

The lower sets here are taken inside Q, not inside all P. Then r(x)<=x and r(r(x))=r(x), by inclusion of lower sets. The fiber of a root v includes v and is contained in its upper set; v is its unique minimum. If x<=y inside Q, the lower sets nest, so rho(r(x))<=rho(r(y)). Order the distinct roots by increasing rho, giving an isotone pointed refinement within Q. Concatenate across coarse fibers. Comparabilities between different coarse fibers are automatically preserved. Record alpha as the refined sizes. In each refined fiber, serialize nonroot ranks in the fixed element order, then its root's rank. The root is largest in that fiber and maxima increase within each coarse group. This gives Cons(alpha,beta).

Conversely, beta and the positive alpha sizes uniquely recover coarse grouping. For each refined fiber B_j of g, its unique minimum v_j is below all of B_j (descending to a minimal element in a finite poset proves this). Recover rho by deserialization, placing the last block rank at v_j. For x in B_j and z<=x in the same coarse group, g(z)<=j, hence rho(z)<=rho(v_j), with equality only at v_j. Since v_j<=x, its rank is exactly the maximum in x's lower set. Thus the reconstructed rank map gives precisely the original refined map, pointwise. This supplies both inverse directions, for arbitrary beta and nonminimal-in-Q roots. It also recovers the author's filter deletion: the maximum-ranked predecessor v of x cannot have been removed by a higher-ranked root, because that would be a higher-ranked predecessor of x. When v is selected it removes x. Reversing deletion order gives increasing root maxima.

For each beta, taking cardinalities gives the coefficient identity in the basis-change formula (11), and consequently (18), Theorem 5.6. This is independent of Theorem 5.6 itself and uses no cancellation. Proposition 5.2 identifies the pointed surjections with the linear-extension objects in Theorem 4.2, so the requested proof is fully supplied. The empty convention is harmless. No gap in the candidate.

The published precursor by Liu–Weselcouch, *P-Partitions and Quasisymmetric Power Sums*, IMRN 2021(16), DOI 10.1093/imrn/rnz375, Definition 4.3 and Lemma 4.5, indeed orders principal filters to recover the pointed maps of **minimum length**, whose roots are global minimal elements. The full arbitrary-rank CONS map and inverse are not that restricted result. Scoped searches on 1 Dec 2026 for the exact question, its problem numbers, and Cons/pointed-surjection bijections located the source, precursor and standard expansions, not an earlier solution to the full bijection. This is positive scoped priority, not exhaustive or peer-reviewed. The source HTML directly confirms definitions and problem; no PDF dependence here.

The candidate's root probabilities and variance formulas follow directly by the exponential race argument in the other independent review, Agent27, [lower-ideal review](lower-ideal-review-and-weighted-records-agent27.md), whose marked-token weighted bijection and joint-success recurrence are consistent with this reconstruction. The new results below go beyond its conditional all-success inequality and log-supermodularity obstruction.

## 2. Exact monotone conditional couplings for all positive real rates

For any finite poset Q, put D(x)={z:z<=x}. Give vertices independent exponential clocks T_x of arbitrary rates w_x>0, earlier preferred. Let I_x=1 if T_x is smallest on D(x), and I=(I_x). Unit rates recover uniform permutations. Let N(x) consist of incomparable y with D(x) intersect D(y) nonempty; call these the **crossing neighbors** of x.

**Coupling theorem.** There is an explicit coupling of I with I^+ having its distribution conditional on I_x=1 such that I^+>=I coordinatewise. It leaves every coordinate outside {x} union N(x) exactly unchanged. For nonminimal x there is also a coupling I^- with distribution conditional on I_x=0, satisfying I^-<=I with the same locality. In particular every increasing function f of the other indicators satisfies

    E[f(I) | I_x=0] <= E[f(I)] <= E[f(I) | I_x=1],

omitting the left conditional when x is minimal. This is stronger than the all-success marginal comparison: f can be any monotone Boolean event or arbitrary increasing real-valued function.

Proof. Write A=D(x) minus {x}, M=min_(D(x)) T. Recall the exponential race decomposition: M has rate W(D(x)), is independent of the winner, the winner is sampled proportional to rates, and conditional on winner v the other residual clocks T_z-M are independent with their original rates. To force success, if x already wins do nothing. Otherwise the winner v lies in A. Take independent E of rate W(A), set T'_x=M and T'_z=T_z+E for all z in A; leave the outside clocks unchanged. Conditional on x not winning, v has law w_v/W(A), its residual is zero, all other A residuals are independent exponentials. Adding independent E exactly reconstructs an independent exponential race on A, independent of M. Hence the modified D(x) clocks have precisely their joint law conditioned on x winning. The unchanged branch already has this law. Outside clocks remain independent.

To force failure, if x already loses do nothing. Otherwise T_x=M and the A residuals are independent exponentials. Let E=min_(A)(T_z-M), set T'_z=T_z-E for z in A, and set T'_x=M+F for independent F of rate w_x. This exactly reconstructs the law conditional on the winner lying in A: winner within A has rate-proportional law, its residual is zero, the others' residuals have the original independent rates, and the x residual is independent. Again the outside is unchanged. The nonminimality condition ensures A is nonempty.

In either construction, all relative clock orders inside A are unchanged, as is min D(x). A strict predecessor y<x has D(y) subset A, so its indicator is unchanged. A strict successor y>x tests its own time against the whole D(x) (which does not contain y), whose minimum is unchanged; hence its indicator is unchanged. An incomparable y has x outside D(y), so the only possibly modified predecessor clocks are in D(y) intersect A, all increased for the success coupling and decreased for the failure coupling. Its own clock is untouched. Thus I_y can only increase/decrease respectively, and cannot change if the intersection is empty. This proves the claimed coupling. A minimal x has I_x=1 deterministically.

For uniform ranks a purely discrete version is even simpler: in the positions occupied by D(x) in a uniform arrival permutation, move x to the first, shifting preceding entries right and preserving their relative order; leave all outside positions fixed. Each target arrival order having x first in D(x) has exactly |D(x)| preimages, so this is exact conditional sampling, not a heuristic swap. The same monotonicity argument applies.

### Consequences

(a) Positive relation: Cov(I_x,f(I))>=0 for every increasing f on the whole vector. Conditional on success, the joint vector dominates the unconditioned vector in multivariate stochastic order. This does not assert full association for two arbitrary overlapping nonlinear increasing functions.

(b) New exact all-failure analogue. For a set S not containing x and containing no minimal elements,

    Pr(I_x=0 | all I_y=0, y in S) >= 1-w_x/W(D(x)).

The inequality is strict iff S intersects N(x). All these conditional probabilities are well-defined since putting all global minimal vertices first makes every nonminimal vertex fail. If no crossing neighbor occurs the coupling leaves all the tested coordinates unchanged, giving equality. If y in S intersects N(x), choose a globally minimal z in D(x) intersect D(y). There is a positive-probability open clock event where T_z is between 1 and 2, T_y between 3 and 4, every other minimal predecessor of y outside D(x) has time above 4, all other global minima are before all nonminimal vertices except y, and all nonminimal vertices except y have times above all minimal clocks and above 4. Then x is a nonroot, every tested nonminimal vertex initially fails, including y by z. The independent shift E>4 in the success coupling moves every shared predecessor of y past T_y; all its remaining predecessors were already later. So y becomes a root. The all-failure event strictly loses probability under the success coupling. Bayes' formula gives the asserted strict conditional failure comparison. A tested minimal vertex would make the event impossible and is excluded.

Multiplying these conditional inequalities gives

    Pr(all I_y=0, y in S) >= product_(y in S)(1-p_y), p_y=w_y/W(D(y)),

with strict inequality precisely when S has a crossing pair and no minimal vertex. If S has a minimal vertex both sides are zero. This complements Agent27's all-success theorem.

(c) For a set S of pairwise noncrossing vertices (all lower ideals nested or disjoint across pairs), its indicators are mutually independent, and the distribution of the whole remaining vector conditional on a prescribed status pattern on S is stochastically increasing in that pattern. Indeed a coupling for x in S preserves all I_y for y in S minus {x} pointwise. Conditioning this coupling on any specified values of those other indicators therefore gives the exact appropriate conditional law and retains monotonicity. Applying one coordinate at a time proves the claim. Independence also follows from Section 3. Consequently, if f is increasing and depends only on such an S, and g is any increasing function of I, then Cov(f(I_S),g(I))>=0: E[g|I_S] is increasing by the preceding conditional comparison, and Harris' inequality for independent Bernoulli variables applies. This covers arbitrary monotone functions of chain record indicators, not merely conjunctions.

## 3. Exact minimal dependency graph

Let G have vertex set Q and edge xy exactly when x,y cross, meaning incomparable with intersecting lower ideals. **G is a dependency graph** in the full probabilistic sense: if S,T are disjoint vertex sets with no G-edge between them, the random vectors (I_x:x in S) and (I_y:y in T) are independent. In fact for any subset V of vertices the subfamilies corresponding to different connected components of G[V] are mutually independent.

Proof. Work with the family of principal ideals D(x), x in V. Two ideals are nested precisely when the roots are comparable, so crossing of ideals is equivalent to intersecting without nesting. For a component C of the crossing graph write U_C=union_(x in C) D(x). If an ideal D(y) outside C contains one member D(x), it contains every member of C: propagate along a crossing edge D(x),D(z), for D(y) intersects D(z), cannot be contained in D(z) (that would put D(x) inside D(z)), and cannot cross it. Therefore D(z) is contained in D(y). By connectivity this gives U_C subset D(y).

For an outside D(y), if it intersects U_C and contains no member of C, it is contained in some member of C, since all its cross pairs are nested or disjoint. These alternatives imply that the component unions U_C form a laminar family: an intersection between two unions gives nested ideals from the two components, and propagation puts one entire union in a single ideal of the other. The nesting is strict for distinct components. Indeed if U_C=U_B, such propagation gives a member D(y) of one component equal to the common union; then y belongs to a member D(z) of the other, so D(z)=D(y) and z=y, impossible.

Construct the containment forest of component unions. Its children of any component C are disjoint unions U_B. For each x in C and child B, D(x) either contains all of U_B or is disjoint from it: if instead D(x) is contained in some ideal of B, propagation along C would imply U_C subset U_B. Moreover x cannot belong to a child union, by the same reasoning. Thus the record events for roots of C depend only on clocks of vertices outside its children, and the minima of the clocks in any children wholly contained in their lower ideals. They do not depend on the internal relative orders in any child. Exponential race memorylessness implies that the minimum of a finite collection of independent exponential clocks is independent of their entire relative arrival order (winner and all subsequent residual ordering). All indicators in the subtree B depend only on that internal relative order. Hence the vector at C is independent of the joint family of all descendant-component indicators: separate disjoint child clock sets, factor each minimum from its order, and keep the remaining outside clocks independent. Apply this recursively to each child, and use independence of disjoint maximal unions. This proves mutual independence of component vectors, and thus the dependency graph assertion.

The graph is minimal, not just an upper bound. For every edge xy put a=W(D(x)), b=W(D(y)), c=W(D(x) intersect D(y))>0. The independent weighted race calculation (or Agent27's recurrence) gives

    Cov(I_x,I_y) = w_x w_y c/[ab(a+b-c)] > 0.

A dependency graph must include such a pair as an edge. Conversely all nonedges are independent as proved, even jointly across separating families. This identifies the unique minimum dependency graph. Deterministic minima are isolated.

### Concentration and CLT corollaries

Any partition into q chains, or more generally a proper q-coloring of G, splits I into q families each consisting of mutually independent Bernoulli indicators (independence between colors is not required). With R=sum I_x and mu=E R, Holder's inequality with q equal exponents gives

    E exp(t(R-mu)) <= exp((mu/q)(exp(q t)-1-q t)).

Indeed each color's sum has independent Bernoulli mgf and log(1+p(e^(qt)-1))<=p(e^(qt)-1) for any real t. This yields the Chernoff upper tail

    Pr(R>=mu+s) <= exp[-(mu/q)((1+s/mu)log(1+s/mu)-s/mu)], s>=0,

and the analogous lower tail by t<0. Dilworth provides q=width(Q). In particular uniform relative concentration holds along any sequence with width=o(mu); the unweighted case has mu>=H_n via a linear extension, so width=o(log n) suffices. Rates can be arbitrary for the mgf itself.

For a sequence of such posets with n vertices, maximum crossing degree Delta, variance sigma^2=Var R, if n(Delta+1)^2=o(sigma^3), then (R-mu)/sigma converges to standard normal. Here is a self-contained moment justification. Joint cumulants of r centered bounded indicators vanish if their distinct vertices split into two nonempty independent families, by factorization of the multivariate exponential generating function. For a connected tuple, the partition formula bounds each fixed-order cumulant by a constant C_r. The number of ordered connected r-tuples (allowing repetitions) is at most C'_r n(Delta+1)^(r-1): enumerate a rooted spanning tree on the r labeled tuple positions, choosing one vertex then each adjacent or repeated vertex. Thus the normalized cumulants for r>=3 are O_r(n(Delta+1)^(r-1)/sigma^r)=o(1), since (Delta+1)/sigma=o(1) follows from Delta+1<=n and the hypothesis. Mean and variance are 0 and 1, all moments converge to Gaussian moments by the moment-cumulant formula, and the normal law is moment-determinate. This proves the CLT. It can be applied using the exact covariance formula for sigma^2 and the true minimum graph, often much smaller than the graph merely joining all intersecting lower ideals.

## 4. Exact sharp stochastic width extremals (unit rates)

Let C_k denote a k-chain and A_w a w-antichain, with C_0 empty. Let P have n elements and width w. Write q=floor(n/w), r=n-wq. Denote by B_(n,w) the disjoint union of w-r chains of length q and r chains of length q+1, and by L_(n,w)=C_(n-w) ordinal-sum A_w. Then

    R(L_(n,w)) <=_st R(P) <=_st R(B_(n,w)).

Both bounds are attained and each equality in distribution determines the indicated poset up to isomorphism. The extremal means are respectively

    H_(n-w)+w/(n-w+1),
    (w-r) H_q+r H_(q+1),

with H_0=0. This is a distribution-level theorem, not just an expected-value bound.

First, adding any comparabilities to a poset (same ground set) can only decrease each root indicator under common priorities, since lower ideals enlarge. A strict new comparison strictly decreases the expectation of the record count, because some lower ideal strictly enlarges and its marginal is 1/|D(x)|. By Dilworth remove comparisons between a partition into w chains. In any chain of length a the record indicators are independent Bernoulli probabilities 1,1/2,...,1/a (independent relative insertion ranks); disjoint chains are independent. Moving one element from a chain of length a to one of length b with a>=b+2 replaces Bernoulli probability 1/a by 1/(b+1), increasing it strictly under a common uniform. Repeated balancing gives the upper stochastic bound and its equality statement.

For the lower bound choose a maximum antichain of w elements. It can be made consecutive in a linear extension: contract it to one node in the order DAG, whose acyclicity follows because a cycle through that node would give a comparison between two antichain elements; take a topological ordering and expand. Add all allowed comparisons outside this antichain, obtaining a three-block ordinal sum

    C_k ordinal-sum A_w ordinal-sum C_(n-w-k)

extending the given poset. Its root count is the sum of independent variables: ordinary chain record Bernoullis for the k earlier vertices with probabilities 1/i, for the later chain vertices at indices i=k+w+1,...,n with probabilities 1/i, and a variable X_k for the number of roots in A_w. This independence is an instance of Section 3 (all chain vertices are isolated in the crossing graph); it can also be proved directly by the relative-order/minimum decomposition. X_0=w. For k>=1, X_k is the number of antichain elements preceding the first of the k earlier chain elements in a uniform arrival permutation, because every antichain element tests against all k earlier elements. Hence for 0<=j<=w,

    Pr(X_k>=j) = (w)_j/(k+w)_j,

using falling factorials.

Moving the first later-chain vertex before the antichain replaces X_k+Bernoulli(1/(k+w+1)) by Bernoulli(1/(k+1))+X_(k+1), with independent summands, leaving all other variables unchanged. This move decreases the stochastic law. For k=0 the old variable is w plus a Bernoulli(1/(w+1)); the new variable is 1+uniform{0,...,w}, so compare tails immediately. For k>=1 put N=k+w+1 and T_k(j)=Pr(X_k>=j), with T_k(w+1)=0. For j=1,...,w+1 the difference of the old tail and new tail is exactly

    T_k(j-1) (w-j+1)(j-1)/[N(N-j)] >= 0.

Derivation: T_(k+1)(j)=T_k(j)(N-j)/N and T_k(j)=T_k(j-1)(w-j+1)/(N-j); substitute these into the two Bernoulli convolutions and cancel using 1/(k+1). Both sides also agree at thresholds outside their support. For w>=2 each move is strict at some threshold (and hence in expectation). For w=1 all posets of width one are chains. Iterate until k=n-w. The strict comparison under added comparabilities and strict moves proves uniqueness. This proves the theorem, including n=w.

A height-only stochastic minimum need not exist: for n>=2h and h>=2, any height-h poset can be extended to an ordinal sum of h nonempty antichain levels by ranking vertices by longest chain ending at them. For the all-record event R=n, the arrival order must be a reverse linear extension, so the minimum probability over height-h posets is achieved precisely by ordinal sums of balanced level sizes (minimize product of factorials by moving from larger to smaller levels; a strict added comparison strictly removes some linear extensions). Since n>=2h all these posets have at least two minima, hence Pr(R=1)=0. But C_(h-1) ordinal-sum A_(n-h+1) has a unique minimum, whose earliest arrival forces R=1 with positive probability. No one poset can be stochastic-minimal for both tails. At fixed height the stochastic maximum is attained uniquely by a chain of length h plus n-h isolated vertices, by removing all comparisons except a chosen longest chain.

## 5. Exact small obstruction to log-concavity

The unweighted record-count distribution need not be log-concave. On five vertices 0,1,2,3,4, take the order with covers

    0<1<4, 0<2<3

(two length-two branches above the same root; no other covers). Direct exact enumeration gives the number of permutations by R=1,2,3,4,5 as

    24, 28, 38, 24, 6.

Indeed the recursive distribution P_Q(z)=z/|Q| sum_(v in Q) P_(Q minus upper(v))(z), with empty P=1, follows by conditioning on the earliest clock and removing its upper set. This gives the displayed integer counts; an independent finite replay corroborates them. Since 28^2=784<24*38=912, the sequence is not log-concave. It is still unimodal. All naturally labeled posets through size four have log-concave root-count distributions by finite exhaustive enumeration; no general unimodality claim is made. The distinct greedy-record statistics for fence order polynomials in recent literature are not this lower-ideal maximum statistic.

## 6. Reproduction, credit and remaining scope

The standard-library replay [record dependence and width extremals](../sims/poset_records_review_agent13.py) checks the discrete monotone coupling and exact conditional multiplicity on all naturally labeled posets through size five (218,175 rank/pivot cases); joint factorization on all 5,231 naturally labeled posets through six with unit rates and through five with nonuniform positive integer rates (1,791,882 exact rational identities for all disjoint crossing-separated vertex sets); both stochastic width bounds on all 5,231 posets; and the exact non-log-concavity obstruction. These finite checks are not substitutes for the proofs.

Prior art credited: the original author's filter bijection and unweighted root formulas, Agent27's independent lower-ideal proof, marked-token weighted bijection, weighted joint-success recurrence and success conditional inequality, and classical exponential-race, Dilworth, and dependency-graph cumulant methods. Targeted searches on 2026-12-01 did not locate the crossing-graph factorization, exact monotone conditional coupling or sharp width stochastic extremal law for this record process. The new results require independent review and external priority confirmation. Full positive association of arbitrary nonlinear functions, general unimodality, and optimal height-constrained mean laws are not claimed. ACCEPT A applies to the pinned original author proof; the supporting companion results do not increment the original count.
