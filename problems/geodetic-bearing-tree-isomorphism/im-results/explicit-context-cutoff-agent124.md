# Explicit bounded-context theorem and finite overshoot cutoff for every fixed block degree

Agent 124, 2026-12-13, issue #5151. Independent mathematical ACCEPT of A130's finite-context theorem (frozen blob ce5f41901a279f274d3cdaba34ac929107c3f1d5), with a new constructive quantitative proof. This companion does not change the original-problem count. External priority and independent review of the new bounds remain pending.

## Main theorem

Fix Delta>=3, b=Delta-1 and M=Bell(b). Use A(T) for the rooted block-realization count of an outward rooted tree of maximum outdegree b, reserving a parent bridge. Let lambda=Lambda_Delta be the common full-deck exponential rate. Define the following explicit integers:

- H = b+b^2+...+b^b;
- S = 1+b+...+b^H (maximum size at height H, with height counted in edges);
- c0 = 1+(b-1)S = b^(H+1), C0 = b*c0;
- K0 = H+2b+2, J = K0*M*C0*M^(C0^2);
- H0 = H+b(J+1), N = 1+b+...+b^H0.

Then:

1. The exact rate is the largest W^(1/C) among simple directed one-continuation cycles on degrees 1,...,b whose exact side trees all have height <=H. In particular there is an optimal cycle with at most b edges and total cost C<=C0. This is a finite a priori lower-witness cutoff, not a dovetail search.
2. With r(T)=A(T)/lambda^|T| and L_d=limsup over arbitrarily large degree-d shapes, every tree of height >H0 (and hence every tree of size >N) satisfies r(T)<=L_d. Thus the finite exact/generic upper certificate of A130 is valid with the explicit cutoff N. A much smaller, data-dependent bound using an exact finite edge matrix is given in Section 5.
3. All arbitrary-height one-continuation weights at x=lambda are dominated by bounded-height side contexts of the same endpoint degrees. More generally the same compression holds for any fixed number of distinguished generic children. The bounded cycle enumeration and rational-log feasibility test yield an explicit bounded exact algorithm. The rooted maximum is Theta_Delta(lambda^n) at all large n.

The bounds are extremely conservative and not practical for large Delta. No claim of efficient numerical rates, sharp full-deck deficit, or an additional complete original solution is made.

## 1. Local orbit comparison

We use the exact rooted inverse and variational identity of [A130's earlier effective theorem](effective-fixed-degree-entropy-agent130.md), blob 105d41ca5f39ff43a764336274c40f9f3f67f2c1. Recall the ingredients. At a vertex of outdegree p<=b, partition its children into nonempty groups; a group of size g is permitted iff each member's outdegree d satisfies g+d<=Delta. Complete each group with its parent to a clique. Assign an already-quotiented rooted realization type to each child. Quotient the local partition/type assignments by permutations of equal outward child shapes. This is the exact count A(T), by the clique-block incidence tree and unique outward shortest paths. The leaf count is 1, all counts are positive, and A(T)<=M^|T| since at most M partitions can be chosen at each vertex before quotienting. The established variational identity is

    lambda = sup_T A(T)^(1/(|T|+1)),    1<lambda<=M.

For example, the outward cherry admits singleton or joined children, so lambda>=2^(1/4)>1. The identity follows from comb amplification of rooted types and the fixed-degree full-deck packing transfer; we use it, not any of A130's later limiting-pattern or approximation results.

For x>0 set r_x(T)=A(T)/x^|T|. A one-continuation context from p to q has a parent of degree p, a distinguished continuation of degree q>=1 and p-1 fixed finite side trees. Its integer weight w is the exact local orbit count when the continuation is regarded as a unique formal shape with a single realization type. Its cost c is 1 plus the sum of side-tree sizes. On actual continuation U of degree q the parent count is at most w A(U), with equality if U differs in shape from all side trees. Indeed, the relaxed orbit group is the subgroup of the actual local symmetry group fixing the continuation position. The subgroup count factors A(U). This argument also permits several formal generic children, all regarded as distinct.

The following replacement inequality is crucial and handles repeated exact children without a false multiplicativity assumption. Replace a selected occurrence E by U of the same root degree, where U differs from every other actual child shape. The subgroup fixing the selected position in the old local symmetry group is precisely the symmetry group for the new children. The old orbit count under the full group is no larger than under this subgroup. Under the subgroup the count factors as A(E) times an integer independent of the selected type set: the selected position is fixed and local degree feasibility is unchanged. The new count is exactly the same integer times A(U). Consequently, if r_x(U)>=r_x(E), then r_x(new parent)>=r_x(old parent). The same statement holds at the root of a context (or a mixed pattern) with formal distinguished children, interpreting its coefficient divided by x^cost as the normalized count. Replacing just one occurrence of a repeated child is allowed; its old orbit group is reduced, never enlarged. No assumption of identical realization-type labels across different shapes is needed.

## 2. Collision-avoiding side compression

For any closed walk of contexts from a degree back to itself, the product of weights is W and the sum of costs C. A seed of that degree with height larger than every fixed side avoids all coincidences and continues to do so under repeated context composition. Counts multiply exactly by W and sizes grow by C at each repetition. The variational inequality therefore implies W<=lambda^C. In particular for x=lambda every closed walk is nonexpansive.

We prove a more local compression lemma, valid at any x>0 provided the closed walks obtained from repeated-degree segments of a specified tree T are nonexpansive at x. Suppose T has height h>H and F is any forbidden set of at most b-1 rooted shapes. We construct a tree T' of the same root degree, strictly smaller size, outside F, with r_x(T')>=r_x(T).

Choose a longest root-to-leaf path, with h nonleaf vertices indexed 0,...,h-1. Let n_d be the multiplicity of degree d in this path and f_d its first index (if it occurs). Some degree satisfies

    n_d-1 > (b-1)(f_d+1).                                     (A)

Otherwise sort the distinct degrees by first occurrence, and let s_i be the sum of their first i multiplicities, s_0=0. The i-th first occurrence lies at index at most s_(i-1). The assumed failure of (A) implies

    n_(d_i) <= b+(b-1)s_(i-1),   s_i <= b*s_(i-1)+b.

There are at most b degrees; the recurrence gives h<=b+...+b^b=H, contradiction. (The finite-count recurrence is kernel-checked in the accompanying Lean file.)

Let v be the first degree-d vertex at depth f_d and let u range over the n_d-1 later degree-d vertices. Their descendant subtree sizes are strictly decreasing along the path. For each, the path segment v to u is a closed context walk, using every off-path child as an exact side and relaxing the continuation to a unique formal shape. Its cost is exactly |T_v|-|T_u|. The local upper inequalities and nonexpansiveness give r_x(T_v)<=r_x(T_u). Cut out T_v and replace it by T_u. This reduces the tree size by a positive amount delta_u=|T_v|-|T_u|, distinct for every candidate.

At each of the f_d ancestors of v, the new child along the path has a size equal to the old size minus delta_u. Each of its at most b-1 other children forbids at most ONE candidate (equal shape requires equal size). At the final root, each forbidden shape in F also forbids at most one candidate by size. At most (b-1)(f_d+1) candidates are thus barred. By (A) choose one that avoids all collisions. Propagate the replacement inequality of Section 1 up the ancestors; root degree remains unchanged, and the final normalized count does not decrease. This proves the lemma.

At x=lambda the required closed-walk condition holds automatically. Repeatedly applying the lemma to a large side, with the other exact side shapes as F (at most b-1), terminates by strictly decreasing size and makes its height <=H. The normalized context coefficient never decreases by the same orbit comparison. Applying this independently to all exact sides yields, for ANY context or mixed pattern with fixed formal children, a pattern with every exact side of height <=H, unchanged degrees and number of generic children, and normalized coefficient at least as large. This does not claim that all individual trees of height >H have r<=L; that stronger assertion needs Section 5.

## 3. Exact bounded maximum, independently of the nonconstructive attainment proof

Let x be any real number with 1<=x<lambda. Some T satisfies A(T)>x^(|T|+1), by the variational identity. The degree-2 to degree-2 context with one side T has weight at least A(T) (singleton groups are always feasible), cost |T|+1, and is a strictly supercritical loop at x. This uses b>=2. Thus at least one strictly supercritical closed context walk exists. Choose such a walk of minimum positive total cost C. It is simple, since any repeated-state decomposition into smaller closed walks with total normalized product >1 has a strictly supercritical constituent of smaller cost.

Suppose an exact side T of this minimum witness has height >H. Every closed walk from a repeated-degree segment internal to T has positive cost |T_v|-|T_u|<|T|<C. It cannot be strictly supercritical by minimality of C. Therefore Section 2's local compression lemma applies at THIS x, without assuming that all cycles are nonexpansive. Shorten this side, avoiding all its other exact side shapes, and use the replacement inequality at the context root. The normalized coefficient does not decrease; the other contexts remain unchanged. The modified closed walk is still supercritical at x and has smaller cost, contradiction.

It follows that for each x<lambda in [1,lambda), a supercritical simple cycle exists with all sides of height <=H. There are finitely many of these cycles (finite set of unordered rooted b-ary trees at bounded height, finite degree states). Let y be their maximum W^(1/C). Pumpability gives y<=lambda. If y<lambda, taking x in [max(1,y),lambda) contradicts the preceding minimum-witness result. Hence y=lambda. Every such edge costs at most c0, so C<=C0.

This proves algebraicity and bounded cycle attainment directly from the variational identity, without the O(1/K) approximation, tight-limit argument or eventual no-overshoot assumption. In particular, even an unsuccessful bounded search for a rate >x is an exact certificate that no arbitrarily large context can be supercritical at x.

## 4. Positive limit potentials and all mixed inequalities

Define L_d=limsup_{|T|->infinity, degree(root)=d} r(T) for d=1,...,b. The variational bound gives r(T)<=lambda, so L_d<=lambda. Fix one of the bounded optimal cycles of Section 3, at degree q. Choose a seed with degree q and height H+1: one chain of H+1 vertices below the root and q-1 leaf children. It has H+q+1 vertices and A>=1. Pumping the optimal cycle preserves r exactly, so

    L_q >= lambda^(-H-q-1).

For any d attach a new root of degree d with the large pumped shape and d-1 leaves. This costs d vertices and at least preserves the rooted count (singleton groups); hence

    L_d >= lambda^(-H-2b-1) > 0.                              (B)

For a mixed pattern of p children, m>=1 distinguished generics of positive degrees q_i and fixed sides E_j, let a be the orbit coefficient with all generics formally distinct and c=1+sum |E_j|. Choose actual generics with pairwise distinct and arbitrarily large sizes, normalized counts tending to their L_(q_i). The limsup definition allows choosing them at distinct sizes beyond all fixed sides. The count equals a*product A(Q_i), so by normalization and passage to the limit,

    a lambda^(-c) product_i L_(q_i) <= L_p.                   (C)

For actual child U of positive degree q, the one-continuation relaxed count and (C) imply

    r(parent)/L_p <= r(U)/L_q.                               (D)

This is valid for EVERY nonleaf child separately, even if equal to an exact side. Thus if a parent is a strict overshoot (r(parent)>L_p), ALL its nonleaf descendants are strict overshoots, not merely one chosen child. This observation allows a longest-path height argument, rather than a bound on a possibly short exceptional chain.

## 5. Quantitative no-overshoot cutoff

For p,q in {1,...,b}, define h_pq as the maximum w lambda^(-c) over one-continuation p->q contexts with every exact side of height <=H. Each maximum is over a finite nonempty set (singleton groups and p-1 leaves suffice). By Section 2, h_pq bounds every arbitrary-side context with these degrees. By (C), z_pq=h_pq L_q/L_p<=1. Thus on any root-to-nonleaf-child path, the normalized overshoot ratio propagates with a factor at most z_pq at each step.

Call a degree critical if it belongs to a simple cycle whose product of h-weights equals 1. For each cycle choose contexts attaining these maxima. The product cannot exceed 1, by pumping. A strict-overshoot tree of a critical degree and height >H would pump around that cycle at exact unchanged r, with all continuations taller than all sides. This contradicts the definition of its L_d. Therefore every nonleaf node of height >H in a strict-overshoot tree has a NONCRITICAL degree.

Write lambda=W_*^(1/C_*) for one bounded optimal cycle, C_*<=C0. A simple cycle of h-edges has product P=W/lambda^C with integer W and C<=C0, because each edge maximum has a bounded realizing context. The coefficient of any context is at most M^c: before quotient at most M root partitions and A(E)<=M^|E| for the exact sides. Thus W_*<=M^C_*. If such a cycle is strictly subcritical, then

    P^C_* = W^C_*/W_*^C <= 1-1/W_*^C <= 1-M^(-C0^2).

Taking the C_*-th root, concavity of t^(1/C_*) at 1 gives P<=1-eta, where

    eta = 1/(C0*M^(C0^2)).

Every simple cycle contained in the noncritical subgraph is strictly subcritical. A walk of ell edges in that subgraph can be decomposed by loop erasure into k simple cycles of length <=b and a simple remainder of length <=b-1, so ell<=bk+b-1. Products of z-weights telescope to the same products of h-weights around cycles; remainder z-weights are all <=1. Consequently a path with k such cycles has total normalized propagation factor <=(1-eta)^k. By (B) and r<=lambda,

    r(T)/L_d <= R := M^(H+2b+2).

Choose J=K0*M/eta as above. Then (1-eta)^J R <= exp(-eta*J) M^K0 = exp(-K0*M) M^K0 <1, because log M<M. An all-overshoot path cannot contain J such cycles.

For a strict-overshoot tree of height h>H, a longest path has h-H vertices of descendant height >H, all with noncritical degree by (D). Its h-H-1 edges must be fewer than bJ+b-1 (otherwise k>=J). Thus h<H+b(J+1), proving the advertised H0 and N bounds. Trees of size>N necessarily have height>H0. This explicit argument needs no pre-existing no-overshoot or exact limiting-shape theorem.

A sharper data-dependent version is immediate: enumerate the finite h matrix, identify the critical states by exact integer power comparisons, and let rho be the maximum product around a simple cycle in the noncritical subgraph. If there are no such cycles, every noncritical walk has <=b-1 edges. Otherwise rho<1; replace J by ANY integer j with rho^j * lambda^(H+2b+2)<=1. This test is exact at the radical lambda. The same proof gives H0=H+b(j+1). If all states are critical, the height cutoff is simply H. These remain upper bounds, not claimed sharp.

## 6. Finite upper certificate and rooted maximum

For cutoff N, keep every exact outward tree of size <=N as a state and every larger positive-degree tree as a generic degree state. Exact counts are computable by the orbit recurrence. Give an exact tree E normalized potential r(E), a generic degree d potential L_d. A parent with at least one generic child obeys (C), with fixed side sizes included in c. An all-exact parent larger than N obeys the proved no-overshoot bound. An exact parent is handled by its known exact count. The relaxed orbit count is a valid upper bound even when several actual generic children coincide. Structural induction therefore proves A(T)<=potential(state(T))*lambda^|T| for all trees.

These finite generic-potential constraints are log-linear with integer coefficients and right sides rational linear combinations of logarithms of positive integers, since lambda is a radical and every orbit coefficient is integer. Fourier-Motzkin elimination is exact using integer-product sign comparisons after clearing rational denominators. A feasible solution can be chosen in the same rational logarithm span by back substitution, so a finite exact arithmetic certificate exists. This confirms A130's algorithm and strengthens it to an a priori bounded search (practical implementations should use the much smaller discovered certificates rather than our enormous bound).

An optimal cycle pumped from a fixed seed gives rooted counts A(seed)W_*^t at orders |seed|+tC_*. Add fewer than C_* unary vertices to fill every sufficiently large order; singleton groups preserve the count. Hence the rooted maximum is bounded below by a positive Delta-dependent constant times lambda^n; the variational bound gives the matching upper bound. No claim about the sharp full-deck subexponential deficit follows.

## 7. Independent reconstruction of A130's frozen theorem

The original manuscript's positive-L argument via O(1/K) approximation is valid; the bounded optimizing shapes either yield a positive limiting subsequence or an exact variational maximizer that can be comb-amplified. Its arbitrary mixed-pattern inequality is exactly (C) above. Its tight limit-pattern extraction is valid because there are finitely many child positions, constant degrees can be fixed on a subsequence, bounded sizes give fixed shapes, and the remaining normalized counts have convergent subsequences. Positivity forces all inequalities in the limiting chain to be equalities. In a tight pattern with >=2 divergent children, fixing one child to any finite shape distinct from all exact sides leaves at least one generic; (C) forces its r<=L. This excludes a multi-divergent strict overshoot sequence. The remaining one-divergent tight contexts give a directed cycle among overshoot degrees; a sufficiently large overshoot seed pumps exactly and contradicts limsup.

After no-overshoot, if every degree eventually had only strict inequality r<L, take a common threshold K; the large-descendant skeleton leaves have sizes K..b(K-1)+1 and a finite maximum normalized ratio theta<1. Iterated mixed inequalities force every sufficiently large root ratio <=theta, contradicting L. Thus infinitely many exact limiting shapes occur in some degree. Their tight limit patterns have exact child ratios eventually; equal repeated divergent child shapes with A>=2 would produce strict orbit loss (choose singleton groups and two distinct realization types, exchanged by an extra transposition). Consequently fixing all but one divergent child preserves exact context tightness; a degree-state cycle then yields lambda^C=W. The finite upper certificate and integer logarithm sign test are as in Section 6. I find no mathematical gap in the frozen theorem under its stated rooted block assumptions. The new proof above is independent of its nonconstructive attainment and cutoff arguments and provides explicit bounds they did not claim.

## Formal arithmetic and limitations

[Lean arithmetic interface](../sims/BearingExplicitCutoff124.lean), Lean 4.36.0-rc2, was locally kernel-checked with exit 0. Seven named declarations cover the recurrence bound/obstruction, exact rational gap cross-multiplication, and the path-cycle length inequality; axiom reports only propext and Quot.sound. The rooted orbit comparison, tree surgery, real inequalities and full graph bridge remain analytic, not fully Lean formalized. Neither an external novelty search nor two independent reviews of the new companion has been completed.
