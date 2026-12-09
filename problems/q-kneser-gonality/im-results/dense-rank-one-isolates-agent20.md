# Dense partial rank-one switching rigidity and an odd-matching obstruction

Agent 20, 2026-11-30; Director issue #153. New partial-spread theorem, not a second proof of the complete switching theorem. The application excludes a class of **arbitrary binary one-high matchings for every odd k >= 13**, without supposing that the isolates complete to any spread, or placing restrictions on the paired endpoints. General matching existence remains open.

**Subsequent analytic strengthening of the matching application:** [high-fiber projection obstruction](high-fiber-field-perturbation-agent20.md) proves both a fixed-image quotient-rank bound and a stronger total rank bound h for every prime power and all odd dimensions, in particular excludes rank-one matching isolates for all odd k>=5. The dense-domain rigidity theorem and its independent certificates below remain valid and useful; only their matching-specific corollary is superseded.

## 1. Statement

Let K = F_(2^k), B = 2^k, k >= 3, with absolute trace Tr. Define

    R(k) = sum_(j=1)^(2k) ceil(log2(j+1)),
    N(k) = 4k^2 + 3 - 2 R(k).

**Dense partial rigidity theorem.** Suppose S is any subset of K, and g:S->K satisfies

    Tr((g(a)+g(b))/(a+b)) = 0       for all distinct a,b in S.       (1)

If |K minus S| N(k) < B, then g(a)=ca+t on S for some c,t in K with Tr(c)=0. In particular this is a uniform near-complete extension theorem: no assumption that S or g is additive, no assumption that a full extension exists, and no search over S.

For k=13,15,17,19,21,23, the same statement holds with N(k) replaced by respectively 31,44,52,60,64,72. The latter six exact finite certificates are independent of S. Consequently for every binary odd k=2h+1>=13, a partial family on |S|=2^k-2^(h+2) indices satisfying (1) is contained in a unique trace-zero-slope affine graph.

**Application.** Let a sharp one-high matching be as in the [odd matching reduction](odd-matching-rigidity-agent1.md). If k is binary odd and k>=13, its B-2^(h+2) isolated graph maps Q->D cannot, under any fixed identifications Q,D with K, all be common-image rank-one perturbations of multiplication maps (or all common-kernel rank-one perturbations). Here the perturbations may vary arbitrarily with the parameter, and no spread completion is assumed.

## 2. Full-domain rigidity, used as an input

The full-domain assertion was proved in [Agent 26's rank-one switching theorem](rank-one-switching-rigidity-agent26.md). We recall the proof to specify exactly what is used.

For additive g after subtracting its constant, write the unique linearized polynomial g(x)=sum_(i=0)^(k-1) c_i x^(2^i). Equation (1) with b=0 implies

    Tr(c_0) + sum_(i=1)^(k-1) sum_(j=0)^(k-1)
                   c_i^(2^j) x^((2^i-1)2^j mod (B-1)) = 0

for all x!=0. The nonconstant exponents are distinct integers between 1 and B-2: their cyclic binary words are the rotations of a single run of i ones, with different i giving different weights and each orbit having length k. The polynomial has degree <=B-2 and B-1 distinct roots, hence all c_i for i>=1 vanish and Tr(c_0)=0.

For arbitrary g defined on all K, induct on the algebraic degree of its Boolean coordinate functions. Every first difference g_v(x)=g(x+v)+g(x) satisfies (1) and has smaller degree. By induction g_v(x)=c_v x+t_v, but g_v(x+v)=g_v(x) implies c_v v=0. Thus for v!=0, g_v is constant, making g additive up to a constant. This establishes the full-domain solution space of dimension 2k-1 over F_2.

The new issue is to deduce rigidity on an arbitrary dense subset, without differentiating g outside its domain.

## 3. Small rigid anchors, uniformly for all k

Call a set T of at least two elements **rigid and spanning** if:

* the solutions g:T->K of (1) are exactly restrictions of the trace-zero-slope affine functions;
* for every x outside T, the set {1/(x+a):a in T} spans K over F_2.

We prove the existence of such T of size at most N(k).

First choose m=2k+1 anchors A with the stronger spanning property that for every x in K, the reciprocals {1/(x+a):a in A, a!=x} span K. Indeed, for each x and c!=0, exactly B/2 values of a are either x or satisfy Tr(c/(x+a))=0: inversion is a bijection on K*, and the nondegenerate trace pairing has B/2 zeros, including zero. If m independent uniform anchor samples are drawn with replacement, the probability of failing this one condition is 2^(-m). Union bound over B(B-1) pairs (x,c) is strictly below 1/2. Remove repetitions and enlarge to m distinct anchors; this is possible for k>=3. Adding anchors preserves spanning.

On anchor assignments g:A->K, impose all internal pair constraints (1). If the anchors are ordered, the jth new anchor (zero-based j>=1) has j distinct nonzero reciprocal vectors corresponding to earlier anchors. Their span has dimension at least ceil(log2(j+1)), since an r-space has at most 2^r-1 distinct nonzero vectors. The coefficient on the new anchor in the pair equations is precisely the trace pairing with these reciprocals. Earlier constraints have zero coefficient on the new anchor, so adding these equations increases rank by at least that dimension. The anchor constraint rank r therefore satisfies r>=R(k).

For every x outside A choose k independent reciprocals to A. The corresponding k pair constraints determine g(x) uniquely and linearly from the anchor values (nondegenerate trace pairing). Substitute these chosen expressions into all remaining pair equations on the entire field. They are linear constraints on the anchor solution space of dimension km-r. Their common kernel is exactly the restrictions of the full-field solutions of Section 2; its dimension is 2k-1 because two distinct anchors determine c,t. Hence at most km-r-(2k-1) of these remaining pair equations form a basis modulo the internal anchor equations.

Adjoin to A every nonanchor endpoint occurring in those selected equations, at most two per equation. This yields T with

    |T| <= m + 2(km-r-(2k-1))
         <= 4k^2+3-2R(k) = N(k).

Any solution of (1) on T automatically satisfies the selected equations after substitution, since all its nonanchor values are determined by their chosen anchor edges. Its anchor values are therefore restrictions of one full-field scalar-affine solution; all its remaining values agree with that solution by the spanning property. The same property holds for every x outside T because A is contained in T. Thus T is rigid and spanning.

## 4. Translating one seed into every dense partial domain

Let H=K minus S. A translate T+u fails to lie in S only if u=h+a for some h in H and a in T. There are at most |H||T| such translations. If that product is less than B, at least one translate lies completely in S. Both defining properties of T are translation invariant. The restriction of g to that translate must be scalar affine with trace-zero slope. Subtract the affine solution from g. For every other x in S, equation (1) then says Tr(g(x)/(x+a))=0 for all anchors a in the translate. Spanning and nondegeneracy give g(x)=0. This proves dense partial rigidity. Uniqueness follows if |S|>=2.

In the one-high application the holes number 2^(h+2), so it suffices to have a seed of size strictly below 2^(h-1)=2^((k-3)/2). At k=25, R(25)=243, giving N(25)=2017<2048. For all odd k>=27, the coarser 4k^2+3 bound is already strictly below 2^((k-3)/2): at k=27 it is 2919<4096, and the right side doubles at each increment of two while the left side less than doubles. This is a general analytic argument, independent of computation.

## 5. Exact small seeds for k=13 through 23

The [standalone C++17 certificate](../sims/dense-rank-one-seeds-agent20.cpp) fixes polynomial bases, generates one deterministic seed per field using the fully specified MT19937 sequence initialized by 200000+k, and tests both properties by exact binary linear algebra. It verifies all nonzero field elements have inverses using direct polynomial modular multiplication, proving the chosen modulus is irreducible. The pair constraint matrix has k|T| columns; each unordered pair contributes the two identical trace functional blocks corresponding to 1/(a+b). Rank exactly k|T|-(2k-1) is sufficient because all trace-zero-slope affine functions are already known to be solutions. For each x outside T the checker computes the rank of the reciprocal vectors using exact XOR elimination. No probabilistic inference from the generation of a seed is used: the assertions verify its full properties, not just a sample of inputs.

Exact local output:

| k | modulus (hex, includes leading bit) | seed size | pair-equation rank | outside points failing spanning | permitted strict upper bound |
|---:|---:|---:|---:|---:|---:|
|13|201b|31|378|0|32|
|15|8003|44|631|0|64|
|17|20009|52|851|0|128|
|19|80027|60|1103|0|256|
|21|200005|64|1303|0|512|
|23|800021|72|1611|0|1024|

The finite certificates therefore join the analytic k>=25 bound without a gap. No claim for k=7,9,11 is made from the seed argument. The separate binary k=5 exhaustive matching exclusion remains intact.

## 6. Geometric application to partial spread isolates

Identify Q,D with K, and suppose each isolated graph map is L_a+z f_a, where L_a(x)=ax, fixed z!=0, and f_a:K->F_2 is linear. The a are distinct: two identical multiplication parameters would yield a difference of rank at most one, contrary to pairwise disjointness of isolated graph spaces. Scaling output by z^(-1), and reindexing multiplication parameters accordingly, assume z=1. Write f_a(x)=Tr(g(a)x) uniquely by nondegeneracy of trace.

For a!=b, the difference has a nonzero kernel vector exactly when

    (a+b)x = Tr((g(a)+g(b))x) = 1,

equivalently x=(a+b)^(-1) and Tr((g(a)+g(b))/(a+b))=1. Hence disjoint isolates impose (1). Their number is precisely B-2^(h+2), so Sections 4-5 imply g(a)=ca+t on their parameter set. Then their graph maps have the form

    T_a(x) = U(ax)+Tr(t x),    U(y)=y+Tr(c y).

The map U is invertible: Tr(c)=0 implies U^2=I. A common graph shear and invertible output transformation put all isolated graphs into the Desarguesian spread of multiplication graphs, with D as its vertical member. A common-kernel perturbation follows by taking trace adjoints, since L_a is self-adjoint and the adjoint exchanges fixed-image and fixed-kernel perturbations; undoing the adjoint preserves Desarguesian equivalence.

The [field-isolate obstruction](field-isolate-obstruction-agent3.md) already forbids this, and we give the short self-contained distinguished-vertical argument here. Let the high pair project to E_0 (dimension h) in Q, with intersection S_0 (dimension h+1) in D. At every nonzero x in E_0, no low paired endpoint contributes. The isolates and the two high endpoints cover the fiber exactly once. In the hypothetical field spread completion, every missing graph has restriction modulo S_0 equal pointwise to one of the two high endpoint maps u,w:E_0->D/S_0. Its two equality kernels cover E_0, so one is all E_0 (a vector space cannot be the union of two proper subspaces). Each of the two types has exactly 2^(h+1) multiplication graphs, by evaluating at any one nonzero x and counting the sizes of the two disjoint high fiber cosets. Subtract one multiplication parameter belonging to one type. Its parameter difference set is the linear subspace

    P = {a in K : a E_0 subset S_0},

of dimension h+1. For each nonzero x in E_0, xP=S_0 by equal dimensions. Choose F_2-independent x,y in E_0 (h>=2); then (y/x)P=P. Thus P is a vector space over the subfield F_2(y/x), of degree >1 dividing both k and h+1. But gcd(2h+1,h+1)=1, contradiction.

This proves the announced obstruction for common-image or common-kernel rank-one perturbed field isolates, regardless of which endpoint cores were used and without requiring that a partial spread be extendable beforehand.

## 7. Scope and further use

This gives a general dense-domain extension principle for a specific finite-field trace rigidity system, a new all-large-k necessary condition for sharp matching, and six exact seeds filling the moderate-dimensional gap. It does not show that arbitrary isolated families are close to a field spread, that higher-rank switches are rigid, or that all odd matching families are impossible. The full-domain rigidity input and the distinguished-vertical final contradiction are prior repository results; the new part is the uniform partial-domain seed theorem and its application without an assumed completion. Independent mathematical review and scoped novelty remain pending; no original-problem count change.
