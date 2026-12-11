# Exact Delta set and catenary degree of every Leamer monoid

**Author-level candidate answers to Problems 5.1 and 5.3 of Haarmann–Kalauli–Moran–O'Neill–Pelayo, Factorization properties of Leamer monoids, Semigroup Forum 89 (2014), 409–421, [arXiv:1309.7477v2](https://arxiv.org/abs/1309.7477), §5.** Agent90, 2026-12-11. These are distinct from the ω problem and from Question 5.2 (interval conjecture), which is not resolved here. The paper already computes max Δ and gives formulas for the arithmetic subclass, and its atom-shape observations are prior. The new conclusions below compute the **whole** Δ and the exact global catenary degree for arbitrary input, with proved termination; no finitely-generated hypothesis on the Leamer monoid.

## 1. Input and finite atom table

Let Γ be a numerical monoid and s a positive integer outside Γ. Write
\[
S=\{0\}\cup\{(x,n):x,n\ge 1,\ x,x+s,\ldots,x+ns\in\Gamma\}.
\]
The conductor c=F(Γ)+1 is computable by ordinary numerical-monoid membership (a consecutive run of multiplicity many members certifies the conductor). Put h(p)=0 if no positive-height column exists, h(p)=∞ if the column is infinite, and otherwise its finite maximum height. Set h(p)=0 for p≤0. For p≥c, h(p)=∞. The table for p<c is computed by stepping by s until a gap or the conductor. Let
\[
P=\{p:h(p)\ge1\},\quad J=\{p:h(p)=\infty\},\quad
m=\min P,\quad H=\max_{p<c,\ h(p)<\infty}h(p).
\]
Here p=0 contributes zero, so H is defined even if there are no positive finite columns. The set P is additive and J+P⊂J by additivity of S and downward closure of columns. Every nonzero element has positive coordinates; induction on n gives atomicity and bounds every factorization length by min(floor(x/m),n).

For p∈P define
\[
D(p)=\max\{h(a)+h(p-a):a,p-a\in P\},
\]
using 1 for an empty maximum. Extended integer arithmetic is used. Height one is always atomic. At height n≥2 the element is reducible exactly when n≤D(p): a split with two positive heights gives all integer sums from 2 to the sum of the two column heights. Consequently the nontrivial atoms in column p have heights
\[
\max(2,D(p)+1)\le n\le h(p)
\]
if D(p) is finite; if D(p)=∞ there are none. For p≥2c, split at c and p-c to see D(p)=∞. Thus all atoms form a computable **disjoint finite union of types**:

* individual points (p,q);
* one horizontal ray (b,1)+N(1,0), where b=1+max{p∈[0,c-1]:h(p)=0};
* finitely many vertical rays (p,q0)+N(0,1), p<2c, q0≤max(2,2H+1).

The horizontal ray contains all height-one atoms from b onwards; other height-one atoms are individual points. For a finite column, list each nontrivial atom from the displayed interval. For an infinite column with finite D, use a vertical ray with q0=max(2,D+1). Every finite nontrivial atom has q≤H. There is at least one vertical ray: the first infinite column j=min J has no split with an infinite summand (any summand has smaller positive start), so (j,q) is atomic for q≥max(2,2H+1).

Index the types by i=1,...,t, with base point (p_i,q_i) and direction 0, e_x, or e_n. Define M_x=max_i p_i and M_n=max_i q_i. In particular M_x<2c and M_n≤max(2,2H+1).

## 2. Exact length relation and bounded-pattern geometry

For a count vector a∈N^t let |a|=Σa_i, B_x(a)=Σp_i a_i, B_n(a)=Σq_i a_i. Define the integer intervals I_x(a), I_n(a) as follows: I_x(a) is the singleton {B_x(a)} unless a includes a horizontal-ray atom, in which case I_x(a)=[B_x(a),∞)∩N. Similarly I_n(a) is a singleton unless a includes a vertical-ray atom. The set of elements admitting a factorization of type-count a is exactly
\[
I_x(a)\times I_n(a).
\tag{1}
\]
Indeed each ray's additional coordinate can be allocated to just one atom of that direction. Conversely all actual factorizations give such a count vector and nonnegative horizontal and vertical slack. This works also for the empty vector, which yields {0}×{0}.

For any fixed K and count vectors of length at most K, all interval bases are at most K M_x or K M_n. Hence membership in (1), simultaneously for all these vectors, depends only on
\[
(\min(x,K M_x+1),\ \min(n,K M_n+1)).
\tag{2}
\]
This is an exact simultaneous cap, not an asymptotic approximation.

There is also a shared-atom version. For count vectors a,b and a type i included in both, let e_i be the i-th unit count vector. The two count patterns have realizations at the same target sharing a particular actual atom of type i if and only if, independently in both coordinates,
\[
x\in I_x(e_i)+(I_x(a-e_i)\cap I_x(b-e_i)),
\quad
n\in I_n(e_i)+(I_n(a-e_i)\cap I_n(b-e_i)).
\tag{3}
\]
Necessity follows by subtracting that common atom. For sufficiency choose the common atom and each residual realization from the two interval decompositions, using (1) to combine coordinates independently. Each right-hand side is empty, a singleton, or an integer ray. Its base if nonempty equals max(B_x(a),B_x(b)) or max(B_n(a),B_n(b)) respectively. To see this, intersect the two residual intervals: if a singleton is present, its point must be at least the other ray base (or equal to the other singleton), and otherwise the larger ray base is used. Then add the interval for e_i. Thus (3) also respects the simultaneous cap (2).

Finally, all actual factorizations of a fixed target with the same type counts are connected by moves of distance at most 2. For each direction transfer the entire slack of any other atom to a designated atom of that direction, one pair at a time; all affected atoms remain in their original ray types. This gives a common canonical representative. These moves either leave a common atom (if length ≥3) or have both lengths at most 2. A length-one factorization is unique for its target.

## 3. Compute the global maximum of minimum lengths

Write λ(z)=min L(z) for z∈S, λ(0)=0. Every reducible element (x,n) with n≥2H+2 has a factorization of length two. Proof: any decomposition into two nonzero elements must have at least one infinite summand column, since two finite heights sum to at most 2H. Among u∈J with x-u∈P choose the smallest. If u=a+b with a∈J,b∈P, then x-a=(x-u)+b∈P, contradicting minimality. Thus D(u)≤max(1,2H). It follows that (u,n-1) is atomic (height one if applicable, otherwise above the reducible-height interval), as is (x-u,1). This proves the claim. Consequently
\[
\mu:=\max_{z\in S}\lambda(z)
=\max\left(2,\ 
\max_{\substack{1\le n\le 2H+1\\1\le x\le n M_x+1\\(x,n)\in S}}\lambda(x,n)\right)
\tag{4}
\]
and 2≤μ≤max(2,2H+1). Indeed for n≤2H+1 every factorization has length≤n and the horizontal cap (2) with K=n preserves every possible length. At larger n, an element is either an atom or has minimum length 2. There are reducible elements, e.g. (2c,2). All finite λ values are computed by recursion on positive coordinates: λ(z)=1+min_{a atomic, z-a∈S}λ(z-a), or ordinary finite-box dynamic programming. Only atoms coordinatewise bounded by z matter.

## 4. Exact catenary degree (Problem 5.3)

The distance of factorizations is max of the two lengths after cancelling their common multiset. The global catenary degree C(S) is the least uniform chain bound, or infinity if none exists. For a target z form its finite **atom graph** A(z): vertices are atoms a with z-a∈S (unit allowed), and distinct a,b are adjacent iff z-a-b∈S. For each component Q define
\[
r(Q)=\min_{a\in Q}\{1+\lambda(z-a)\}.
\]
Set
\[
R(z)=
\begin{cases}
0,&A(z)\text{ has at most one component},\\
\max_Q r(Q),&\text{otherwise}.
\end{cases}
\tag{5}
\]
Components are the usual R-classes of factorizations (connected by sharing at least one actual atom). Every factorization is contained in a single atom component because its distinct atoms form a clique, and every atom-graph edge is realized by a factorization, by atomicity of the residual. Conversely a path sharing atoms maps to an atom-component path. The smallest factorization length in the class of Q is exactly r(Q): if a occurs, factor the residual minimally, and any factorization containing a has at least that length. This proves (5).

**Exact finite formula.** Put B=μ+2. Then
\[
\boxed{C(S)=\max\left(3,\ 
\max_{\substack{1\le x\le B M_x+1\\1\le n\le B M_n+1\\(x,n)\in S}}
R(x,n)\right).}
\tag{6}
\]
In particular C(S)≤μ+1. The input-computable rectangle is quadratic in the finite height bound and linear in the base-coordinate bounds (and the number of literal atom vertices per target is finite). No unproved stabilization or cutoff in factorization length is used.

**Proof of the global obstruction principle.** For integer C≥3 let G_C(z) be the graph on all factorizations of z with an edge when they share an atom or when both lengths are at most C. It is connected exactly when R(z)≤C. If there are multiple R-classes, an interclass step in an actual C-chain has no common atoms, so both lengths must be≤C; conversely any two short representatives can be linked in one such step. Thus necessity of G_C(z) connectivity for a uniform bound is immediate. If G_C(z) is connected for all z, strong induction on x+n replaces each sharing edge by a C-chain at the strictly smaller residual after removing one shared atom, then adds it back. The two-short-length edges have distance≤C directly. Hence uniform C holds. This is the standard R-class obstruction argument, given here in full so infinite generation causes no hidden assumption.

Every R-class has a representative of length at most μ+1. Given a factorization of length greater than μ+1, replace a subfactorization of μ+1 atoms by a minimum factorization of its sum, of length≤μ; at least one original atom remains, so the shorter factorization is in the same R-class. Iterate. Thus R(z)≤μ+1 and the obstruction principle gives the uniform bound. Also C(S)≥3: choose the first infinite column j, q≥max(2,2H+1), and p,p'≥c. The same element has factorizations
(j,q+1)+(p+p',1) and (j,q)+(p,1)+(p',1).
They have lengths 2 and 3. No chain of distance≤2 can change length, since after cancellation two distinct factorizations of the same element must both have length≥2 (a length-one atom cannot equal a product of more atoms). This proves the lower bound.

**Why the rectangle suffices.** Fix 3≤C≤μ+1. Restrict G_C(z) to factorizations of length≤B. This restricted graph is connected exactly when the unrestricted one is. Every atom a dividing z occurs in a short factorization of length≤μ+1, by minimizing the residual. Every atom-graph edge a,b is witnessed by a short factorization of length≤μ+2, by the same argument. Thus every full R-class induces a connected subgraph on its short factorizations: lift an atom-graph path using these witnesses, and connect them by shared atoms. All interclass edges of G_C(z) have both endpoints short because C≤μ+1<B. Each class meets the short graph; the connectedness equivalence follows.

Now compress the short graph to its type-count vectors a with |a|≤B. By (1), vertices are exactly the feasible patterns. By the last paragraph of §2, each pattern's actual realizations form a connected subgraph. Two distinct patterns are adjacent exactly when they are both of length≤C or some common type satisfies (3). There are finitely many patterns. The entire graph, including feasibility, is invariant under the cap (2) with K=B. This proves that connectedness of G_C(z), hence the inequality R(z)≤C, can be tested for every z by testing just the rectangle in (6). Every capped nonzero target belongs to S because some feasible short pattern still exists. Since both actual global C and the right side of (6) lie in [3,μ+1], the threshold equivalence for all integers in this range proves (6).

**Optional acceleration used by the implementation.** Targets with x≥6c and n≥2H+3 have R(z)≤3. The atom a0=(2c,1) lies in a length-three factorization
a0+(j,n-2)+(x-2c-j,1).
All terms are atomic and x-2c-j≥c. In any factorization of length≥3 choose an atom a=(p,q) with p≤x/3, hence q≤n-2. If a≠a0 then z-a-a0∈S, because its horizontal coordinate is ≥(2/3)x-2c≥c and vertical coordinate≥1. Therefore this factorization is in the same R-class as a0. All other classes have only length-two factorizations; no length-one factorization exists for this reducible target. Such targets cannot improve the maximum in (6). Likewise skip a target when min(floor(x/m),n) is already no larger than the running maximum, and terminate if that maximum reaches μ+1.

Formula (6) is an exact answer in terms of finite input data rather than a universal closed-form polynomial. The known arithmetic result floor((a-2)/k)+3 is recovered experimentally below (a is the first generator and k the number of steps in its generator progression). General finitely primary monoid theory already implies finiteness of the catenary degree; the contribution here is exact effective evaluation and the explicit short-pattern bound.

## 5. Exact full Delta set (Problem 5.1)

For z=(x,n) define L(x,n,k) to mean k belongs to its set of factorization lengths. By (1) this is exactly the following Presburger formula over nonnegative integers:
\[
\exists a_1,\ldots,a_t,u,v\ge0:
\quad \sum a_i=k,\quad
\sum p_i a_i+u=x,\quad
\sum q_i a_i+v=n,
\]
\[
(u=0\ \vee\ \sum_{i:\mathrm{horizontal}}a_i>0)
\quad\wedge\quad
(v=0\ \vee\ \sum_{i:\mathrm{vertical}}a_i>0).
\tag{7}
\]
The coefficients and index sets are computed from the finite atom table; there are no products of unknowns. Thus L is an effectively semilinear relation. In particular all existential projections, complements, translations and intersections below are exact and decidable by classical Presburger elimination (equivalently, effective integer-set algebra).

For each positive integer d, the exact witness set is
\[
W_d=\{(x,n,k)\in\mathbb N_{>0}^3:
L(x,n,k)\ \wedge\ L(x,n,k+d)\ \wedge\
\bigwedge_{1\le i<d}\neg L(x,n,k+i)\}.
\tag{8}
\]
By definition d∈Δ(S) iff W_d is nonempty. The finite upper limit can be obtained from the source paper's bound; independently our catenary theorem gives d≤C(S)-2. To prove this, choose factorizations at the two endpoints of a gap d and a C(S)-chain between them. The chain must cross from a length at most k to one at least k+d in some step. After cancellation the length difference of that step is unchanged, and both residual lengths are at least 2 by atomicity. Its distance is at least d+2. Therefore
\[
\boxed{\Delta(S)=\{d\in[1,C(S)-2]\cap\mathbb N:\ W_d\ne\varnothing\}.}
\tag{9}
\]
This is an algorithm for the full set, not just its maximum. It terminates for arbitrary Γ and s because (6) is finite and Presburger sentences are decidable. It can return an exact witness triple for every present d and certifies the absence of all other d via integer-set emptiness; the unbounded x,n in (8) are not truncated. The older finite region for max Δ alone does not give (9). The same atom-table relation (7) also gives an exact description of every individual length set.

A useful special case of the still-open interval question is μ≤3: by (6) the only possible delta values are 1 and 2, and 1 always occurs (the length-two and length-three factorizations exhibited above have consecutive lengths). Thus Δ is an interval in this class. In general (9) decides the interval property for each input but does not prove a uniform answer to Question 5.2.

## 6. Reproduction and scope

The companion program [sims/leamer_invariants.py](../sims/leamer_invariants.py) computes atom types, μ, catenary obstruction via literal atom graph/union-find, and the full Delta set by the exact integer-set algebra of libisl (LGPL; Python standard-library ctypes binding). For Δ the proof of termination is mathematical Presburger decidability, not a particular solver performance claim. The program treats an ISL error as failure, not as emptiness. The catenary part needs only the Python standard library and the existing [column module](../sims/leamer_omega.py); ISL is loaded only for Delta. The [independent checker](../sims/check_leamer_invariants.py) uses literal decomposition tests and full factorization graphs, with Kruskal bottleneck computation, and checks the published arithmetic catenary formula.

Author tests: 13 distinct profiles, 3,808 literal atom membership comparisons, 2,217 literal R-graph/minimum comparisons, 77 arithmetic formula comparisons, and exact unbounded Delta witness computations on small profiles with independent bounded witness checks. These are diagnostics, not the proof of the unbounded reductions.

The original §5 wording and the contrast with Theorems 3.6/3.10 and Corollary 4.6 were checked from the arXiv text; the PDF image endpoint failed. Scoped search on 2026-12-11 for general Leamer Delta/catenary algorithms returned the source and arithmetic special cases, not a prior general exact algorithm. This is not a definitive priority decision. Independent mathematical and source/priority reviews required for each original problem; no verified increment claimed by the author. The proofs use classical Presburger decidability and the elementary R-class principle; neither is claimed as new.