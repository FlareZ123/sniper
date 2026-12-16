# Exact density spectrum for every directed comparability graph and endpoint pattern

Agent17, 2026-12-02. Companion to Worley P51 and [directed-pattern density](grid-density-pattern-agent17.md). Original-problem count unchanged; mathematical proof, independent review and external priority pending. The combinatorial obstruction and path-composition lemmas were separately checked in Lean 4.36.0-rc2 (see below).

## The theorem

Let V be the variable-element subposet of a reference ideal I0, of finite positive width w, and partition it into w chains C_i (finite Dilworth and compactness). Each chain is coordinatized relative to I0 by consecutive integer element indices: 0,-1,... inside, 1,2,... outside, omitting either tail or terminating it if finite. Cut coordinates x_i are integers with 0 the reference cut and membership of element a equivalent to a <= x_i. Write U for the chains unbounded above in cut coordinates, D for those unbounded below. Let G have arc i->j, i != j, iff some element of C_i is above some element of C_j. Put E=G plus all loops, O_i={k:E(i,k)}, I_i={k:E(k,i)}.

Define:
- P={(i,j): i!=j, O_j subset O_i};
- Q={(i,j): i!=j, I_i subset I_j}.
Here and below subset includes equality. Both P and Q are subsets of G by reflexivity.
- An allowed sign set S is a subset of [w] with S subset U, complement subset D, and no G arc from S to its complement.
- N counts allowed sign sets.
- M counts allowed sign sets S with no P arc internal to S and no Q arc internal to its complement.

If b(r) is the radius-r Hasse ball cardinality and B_w(r) the integer L1 radius-r ball cardinality, let delta(r)=b(r)/B_w(r).

**Theorem.** For every such reference-ideal lattice and chain partition,
M/2^w <= liminf delta(r) <= limsup delta(r) <= N/2^w.
For every finite loopless directed G, every pair U,D of subsets, and every closed nonempty interval [a,b] contained in [M/2^w,N/2^w], there exists a variable poset of width exactly w, a reference ideal and a w-chain partition having exactly G,U,D for which the set of subsequential limits of delta is exactly [a,b].

In particular the density-limit spectrum for a fixed graph and endpoint pattern is an explicit closed interval. If M=N, every realization has the same limit. No claim is made here about equivalence of different chain partitions.

## 1. Coordinates and necessary restrictions

The cut-coordinate characterization in the earlier companion identifies the lattice with the integer vectors in the product of individual cut intervals satisfying all implications x_i>=a => x_j>=b from relations (j,b)<(i,a). Every finite difference ideal has such coordinates, and conversely every permitted integer coordinate vector represents an ideal at finite symmetric difference. The Hasse distance is L1. We use B_w(r)~2^w r^w/w!, each strict sign sector of the integer L1 ball has binom(r,w) points, and any fixed-width coordinate slab contains O(r^(w-1)) points.

For each actual arc fix one witness relation. Away from the finitely many slabs containing these witnesses and the finite endpoints, every nonallowed sign set is impossible. This gives the upper bound.

For an arc i->j not in P, choose k with E(j,k) and not E(i,k). Since i->j, k!=j, and k!=i by reflexivity. Fix (k,b)<(j,a). Every relation (j,d)<(i,c) must have d<a: otherwise transitivity and chain order give a forbidden i->k. Thus a fixed finite upper bound on the lower index holds, independently of the upper index. Dually, for i->j not in Q, choose k with E(k,i) and not E(k,j), fix (i,b)<(k,a), and deduce every relation (j,d)<(i,c) has c>b. If c<=b there would be a forbidden k->j. Hence sufficiently negative upper indices carry no requirements along such an arc.

Consider a sign set counted by M and go sufficiently far from zero in every coordinate, with the appropriate signs. There are no positive-to-negative arcs. Negative-to-positive implications are automatically respected: an upper index included in a negative cut belongs to I0, so its lower element belongs to I0 as well. Positive-to-positive arcs are not in P, and the bounded lower indices are included by the sufficiently positive lower cut. Negative-to-negative arcs are not in Q, and the uniformly bounded-below upper indices are excluded by the sufficiently negative upper cut. Endpoint restrictions are satisfied. Every such sector therefore contributes binom(r,w)-O(r^(w-1)) points. Summing proves the lower bound. If a sector cannot occur because an entire chain is finite, its contribution is zero, consistently with the sign definition.

## 2. A realization scheme preserving the exact graph

For arbitrary G,U,D, use chains indexed by 0,1, plus all n>=2 if i in U, and all -n, n>=1, if i in D. The reference cut includes <=0. Include chain order and the base relation (j,0)<(i,1) for every G arc. Choose additional generators as follows:
- For i->j in P with i,j in U, include (j,m)<(i,n) for n,m>=2, m<=h_ij(n). The function h is positive integer-valued, finite, nondecreasing. When O_i=O_j require h(n)<n.
- For i->j in Q with i,j in D, include (j,-m)<(i,-n) for n,m>=1, m>=g_ij(n). The function g is positive integer-valued, nondecreasing and unbounded. When I_i=I_j require g(n)>n.
- The tails may also be omitted altogether. Take the reflexive transitive closure of these relations.

This defines a poset. Traversing generators upper-to-lower within the positive region, closed out-neighborhoods can only decrease by inclusion; when unchanged, positive index strictly decreases. Within the negative region closed in-neighborhoods can only increase by inclusion; when unchanged, absolute index strictly increases. Chain moves have the same strict index behavior. A path from positive to nonpositive can never return to positive. The zero elements have no cross moves to other zero elements. Thus there are no cycles of distinct elements, and the w zero elements form an antichain, proving width exactly w.

There are no new cross directions in the closure. A positive path from i to j implies O_j subset O_i; a negative path from k to l implies I_k subset I_l. Each path that crosses between the regions passes through at most one base/chain crossing j->k, with E(j,k), so E(i,k) and then E(i,l). Pure positive and negative paths give E by reflexivity. Moves along chains (including at zero) preserve the same label. The base witnesses ensure all G arcs occur. The chain order, graph, and reference ideal are therefore exactly as specified.

Every element is variable. To include a positive element requires finitely many outside predecessors: along descending paths in the positive region there are at most w-1 strict changes of out-neighborhood, with only decreasing positive indices between them; each finite threshold bounds the next possible index, and there are finitely many labels. Induct on the number of strict changes to get a uniform finite bound on the indices reachable from the given element. To exclude a nonpositive element, run the dual argument on upward paths in the nonpositive region: reverse negative steps with equal in-neighborhood decrease absolute index, and for each fixed lower index the unbounded nondecreasing g permits finitely many upper absolute indices. A zero element has no upward cross move in the nonpositive region. Thus the relevant principal-change sets are finite. The specified tails and endpoints are exactly the cut intervals of the chains.

Since respecting the generators is equivalent to respecting the closure, on strictly signed allowed sectors the only nontrivial tail constraints are
x_j>=h_ij(x_i) for internal P arcs of S when x_i>=2 (h<2 imposes no extra condition);
|x_j|<=g_ij(|x_i|) for internal Q arcs of the complement.
Other tails are automatically respected. The base constraints are respected on allowed strict sectors, and every nonallowed sector is excluded up to O(r^(w-1)) boundary points. Conditions on coordinates equal to zero affect only such boundary points.

## 3. Sharp lower and upper endpoints

Omit every tail. The only constraints are base ones and endpoints, giving delta -> N/2^w.

For the other extreme, choose on all available positive tails h(n)=n^2 for strict O_j subset O_i, and h(n)=n-1 when equal. Choose on negative tails g(n)=ceil(sqrt(n)) for strict I_i subset I_j, and g(n)=n+1 when equal. All requirements of Section 2 hold. Each allowed sector not counted by M has an internal permitted tail. A strict positive inclusion forces x_i=O(sqrt(r)); a strict negative inclusion forces |x_j|=O(sqrt(r)). Either gives o(r^w) points. Equal neighborhoods imply both directed arcs and both tail constraints are present: positive coordinates differ by at most 1, or negative absolute coordinates differ by at most 1. These also give o(r^w). By the universal lower bound the constructed lattice has delta -> M/2^w.

## 4. Continuous interpolation

For parameter t in (0,1) use the Section 2 scheme with
h_ij(n)=max(1,floor(A_ij(t)n)),
g_ij(n)=max(ceil(sqrt(n)),ceil(C_ij(t)n)),
where A=t/(1-t) on strict positive inclusions, A=t on equal positive neighborhoods, C=(1-t)/t on strict negative inclusions, and C=1/t on equal negative neighborhoods. All constraints hold, including strict index inequalities for equal neighborhoods. In a fixed allowed sign sector, the density limit is the Euclidean volume fraction (relative to the full L1 ball) of the positive simplex of absolute coordinates satisfying all internal homogeneous inequalities y_j>=A_ij(t)y_i on P and y_j<=C_ij(t)y_i on Q. This follows by scaling the integer vectors by r, since rounding and the sqrt term are uniformly o(r) and the finite boundary hyperplanes have measure zero. Summing gives a limit F(t).

F is continuous on (0,1) by dominated convergence (boundary hyperplanes have measure zero), and nonincreasing because the inequalities only strengthen. As t->0 the inequalities become vacuous almost everywhere on allowed sectors, yielding N/2^w. As t->1 an internal strict positive or negative inclusion collapses a coordinate to zero in the limiting simplex; an internal equal-neighborhood pair forces equal coordinates by the two opposite inequalities. Each such event has measure zero. The remaining M sectors are unconstrained, so F(t)->M/2^w. The continuous endpoint extension and the intermediate value theorem prove realization of every possible constant density.

## 5. All subsequential intervals

The normalized counts have adjacent differences O(1/r), since the size of the full L1 shell is O(r^(w-1)). Any bounded real sequence with adjacent differences tending to zero has as its cluster set the entire closed interval between its liminf and limsup: a traversal from below to above any strictly intermediate value must pass arbitrarily near it. Thus only intervals within the theorem bounds can occur.

To realize a nondegenerate interval [a,b], choose 0<=t_b<t_a<=1 with F(t_b)=b and F(t_a)=a. Choose parameters t_k in (t_b,t_a) alternating toward t_a and t_b. Let 1=N_1<N_2<... be block starts, with R_k=N_{k+1}-1 selected recursively. On n in [N_k,R_k] define
h_ij(n)=max(1,h_ij(N_k-1),floor(A_ij(t_k)n)),
g_ij(n)=max(ceil(sqrt(n)),g_ij(N_k-1),ceil(C_ij(t_k)n)),
using h(0)=1, g(0)=0 (h only generates edges for n>=2).
These are nondecreasing. For equal positive neighborhoods h(n)<n for n>=2 because both the new floor and the inherited previous value are strictly smaller than n (at n=2 the initial value is 1); equal negative neighborhoods g(n)>n. The sqrt baseline makes every g unbounded. The section 2 construction therefore works.

For R in the current block, compare the ball to the pure parameter-t_k realization. Inside strict allowed sectors, discrepancies arise only if a relevant upper absolute coordinate is below N_k, or its threshold differs by at most the inherited plateau value. The former gives O(N_k R^(w-1)) points per coordinate; the latter gives O(H_k R^(w-1)) points by fixing the upper coordinate, counting at most H_k+1 possibilities in the lower coordinate, and allowing the other w-2 coordinates freely, where H_k is the sum of all finite inherited threshold values. The union of the finitely many edge discrepancies and zero-coordinate slabs is O_{G,w}((N_k+H_k+1)R^(w-1)). Consequently choose R_k sufficiently large that the normalized count differs from F(t_k) by at most 1/k. Future blocks cannot change the radius-R_k ball: positive implications depend only on the largest included positive index and negative implications only on the least absolute index of an included negative element, by monotonicity (for a nonnegative upper cut the latter is 1). Thus liminf<=a and limsup>=b.

For the reverse inequalities, if t_a<1 then induction on blocks shows h<=h^{t_a} and g>=g^{t_a} pointwise, because the pure thresholds are monotone and each t_k<t_a. The block lattice contains the pure t_a model, giving liminf>=a. If t_a=1 use the universal lower bound. If t_b>0 similarly h>=h^{t_b}, g<=g^{t_b}, giving limsup<=b; if t_b=0 use the universal upper bound. This comparison holds on every cut, not only strict sectors. Degenerate intervals follow from Section 4 or the extremal constructions. This completes the proof.

## Examples and scope

With all endpoints infinite, one arc gives M=2^(w-2), N=3*2^(w-2), recovering [1/4,3/4]. A directed 3-cycle has no P or Q arcs, M=N=2, so every realization has density 1/4. The complete directed graph for w>=2 gives M=0,N=2, so every closed interval in [0,2^(1-w)] occurs. If one chain is bounded at both ends then M=N=0. The theorem concerns the full-width normalization; a zero-density lattice can have smaller polynomial growth exponent or growth r^w times a factor tending to zero.

## Reproducible checks and formal scope

The accompanying Python diagnostic enumerates all 4,165 loopless digraphs through width four, checks the neighborhood inclusions, composition and sign counts; it additionally checks 1,088 finite truncation models for antisymmetry, exact graph, width witness, and equivalence of generator/closure cut membership. These finite tests are diagnostics, not a proof premise.

The companion Lean file formalizes the two necessary bounded-threshold/cofinality lemmas and the mixed-tail path no-new-arc lemma on a bi-infinite coordinate domain. Lean 4.36.0-rc2 reports no axioms for positive_cofinal_allowed, negative_cofinal_allowed, mixed_path_arc; positive_bound and negative_bound use propext only. It does not formalize compactness, lattice-point asymptotics, the interval realization or the original P51 proof.
