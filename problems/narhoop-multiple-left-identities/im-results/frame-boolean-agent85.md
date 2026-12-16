# Two-residual narhoops on frames and Boolean powersets

Agent 85, 2026-12-06. Author-level companions to the already internally verified Jipsen--Kinyon infinite-left-identity original (arXiv:1810.06785v1, after Theorem 7). The Boolean relation, identity-cardinal and simplicity classifications below are new results in this dossier; independent review and external priority remain pending. No new original count.

## 1. Distributivity is forced by one-sided divisibility

Let A be an integral narhoop, so the distinguished left identity 1 is top and the derived operation is meet (source Theorem 8). Suppose a second residual exists, written x\\z, with xy<=z iff y<=x\\z. Do not assume associativity, right identity, commutativity, or dual divisibility.

For all x,y, xy<=y by first-coordinate monotonicity and 1y=y. For all t<=s, (t/s)s=t by the source order law. Thus each left translation L_x(y)=xy is a left adjoint bounded pointwise by its argument; the family is rich enough to send any s to any t<=s.

**Theorem 1.** If a family S of elements has an existing supremum s, then for every a the supremum of {a∧b:b∈S} exists and equals a∧s. Indeed set x=(a∧s)/s. Then xs=a∧s. For b∈S, monotonicity in the second coordinate gives xb<=xs<=a, and the previous bound gives xb<=b. Hence xb<=a∧b. If z bounds all a∧b, it bounds all xb; by left residuation all b<=x\\z, hence s<=x\\z and a∧s=xs<=z. The other upper-bound inequality is immediate. This also covers the empty family whenever its supremum exists.

This extends the familiar distributivity consequence of divisibility in associative residuated lattices to the precise one-sided, nonassociative, not-necessarily-right-unital setting. The lattice-theoretic criterion (sufficiently many downward join-endomorphisms) is classical; cf. Berman's criterion as Proposition 4.1 in [Jipsen--Tsinakis, A survey of residuated lattices](https://www1.chapman.edu/~jipsen/reslat/rljt020206.pdf), §4; and [Jipsen--Montagna, Embedding theorems for normal divisible residuated lattices](https://math.chapman.edu/~jipsen/talks/Tbilisi2008/JipsenTbilisi2008slides.pdf), slide 5. We do not claim novelty for that general distributivity mechanism.

**Sharp height bound.** If the integral underlying meet-semilattice has finite height h (number of strict order steps), it is a complete lattice: for any S choose a minimal upper bound u (top is an upper bound and descending chains have length <=h); for any other upper bound v, u∧v is again an upper bound and must equal u. This gives every supremum, including bottom as the supremum of the empty set. Theorem 1 makes it distributive. Every nonzero element is a finite join of nonzero join-irreducibles by induction on its height. In a distributive lattice each join-irreducible is join-prime for finite joins. Given n distinct join-irreducibles, order them in a linear extension of their induced partial order; each is not below any preceding one and hence not below their join. The prefix joins form n strict steps from 0, so n<=h. Thus there are at most h join-irreducibles and at most 2^h elements, with equality attained by the Boolean powerset of h points with multiplication meet. In particular every finite-height integral narhoop with both residuals is finite and has a unique left identity (source Theorem 7). No finiteness assumption on width or underlying cardinality was needed.

The source Theorem 8(2) also gives the principal ideal ↓1 as an integral subnarhoop of an arbitrary unital narhoop. We do NOT infer the same obstruction for a nonintegral two-residual algebra: restriction of the second residual to that ideal needs justification. The integral result and sharp bound are exact.

## 2. Complete underlying lattices: frame criterion

A complete lattice supports some integral narhoop with both residuals iff it is a frame (finite meets distribute over arbitrary joins). Necessity is Theorem 1. For sufficiency, any frame has Heyting implication u⇒v, the greatest x such that u∧x<=v, and multiplication meet with both residuals implication is a narhoop.

More precisely a frame L supports such a structure with multiple left identities iff it has a surjective arbitrary-join-preserving endomorphism f:L→L with f(e)=1 for some e≠1. Necessity: take f(x)=x*1, a surjective left adjoint by right divisibility; any additional left identity is in its top fibre. Sufficiency: let g be the right adjoint of f, so f(g(z))=z by surjectivity. Put
```
x*y = f(x) ∧ y
z/y = g(y⇒z)
x\\z = f(x)⇒z.
```
Both residuations follow by adjunction. Since (y⇒z)∧y=z∧y, the derived meet is z∧y and the source order law holds. The left identities are exactly f^{-1}(1). These formulas are a construction on arbitrary frames; on an arbitrary frame we do not claim all narhoop multiplications have this form. On complete atomic Boolean lattices they do, as shown next.

## 3. Exact powerset classification

Let I be a nonempty set and L=P(I) with inclusion, 0=∅, 1=I. Write R(i)={j:iRj} for a binary relation on I, C_j={i:iRj} for its j-th column, and
```
f(A)=R[A]=union_{i∈A} R(i),
h(B)=R^{-1}[B]={i:R(i)∩B≠∅},
g(B)=I\h(I\B)={i:R(i)⊆B}.
```
Every integral narhoop structure with both residuals on this underlying order is given uniquely by a relation R satisfying the private-witness property
```
for every j∈I there exists i∈I with R(i)={j}.
```
The operations are
```
A*B=f(A)∩B,
Z/B=g((I\B)∪Z),
A\\Z=(I\f(A))∪Z.
```
Necessity: both left and right translations preserve arbitrary unions. Since A*B⊆B, each singleton product {i}*{j} is either ∅ or {j}; define iRj iff it is {j}. Expanding both sets as unions of singletons gives the product formula. Right divisibility makes f=T_I surjective onto P(I). Surjectivity onto each singleton {j} requires an input i with R(i)={j}. Conversely private witnesses imply f(g(B))=B for every B. The residual formulas are direct adjoints; either §2 or f(g((I\B)∪Z))∩B=Z∩B proves the exact source order law. Residuals are unique, so this is a bijection between relations with the displayed property and narhoop structures on the fixed powerset.

Left identities are exactly A with f(A)=I, equivalently A meets every column C_j. Thus the complement of the identity family is the union of principal Boolean downsets ↓D_j, D_j=I\C_j. The D_j are exactly its maximal elements: private witnesses make them pairwise incomparable. A prescribed family of identities is realizable iff its complement is a union of downsets generated by |I| maximal elements D_j with for each j a point outside D_j but inside every other D_l. Necessity is above; sufficiency takes C_j=I\D_j. This is a complete left-identity-set characterization.

## 4. Exact cardinal spectra of left identities

Call an input i indispensable if I\{i} is not a left identity, and put F=the set of all other inputs (redundant inputs). An indispensable input is precisely a singleton column C_j={i}. Since such a column must have a private witness, i belongs to no other column; different indispensable inputs have distinct singleton columns. Every nonsingleton column lies entirely in F and has a private point there.

All left identities contain I\F. Their missing sets M⊆F are exactly those containing no nonsingleton column C_j in full. Choose one private point p_j in each nonsingleton column and let P be their set. Each column meets P in exactly its own private point, and has at least one further point outside P. Thus both P and F\P are valid missing sets, as are all their subsets. Consequently:
- if F is infinite, the number of identities is exactly 2^{|F|}: the upper bound follows from containment of all indispensable inputs; for the lower bound one of P,F\P has size |F|;
- if F is finite, the number is the finite independence count of the hypergraph of nonsingleton columns, each edge having its own private point.

On an infinite I of cardinal κ, the infinite possible identity cardinalities are therefore exactly 2^λ for infinite λ<=κ. Every such cardinal is attained by choosing F⊆I of size λ with |I\F|=κ, choosing a bijection I\F→I, and taking singleton rows given by the bijection and empty rows on F. Then all subsets containing I\F are identities.

Every positive finite number N is also attained, despite the private-witness constraint. It suffices to realize odd N>1 and multiply by a power of two using unconstrained redundant inputs. Write the binary expansion
```
N = 1 + sum_{l=0}^{r-1} 2^{b_l},   b_0>b_1>...>b_{r-1}>=1.
m = b_0-r+1 >=1,
k_l = b_0-b_l-l (0<=l<r),  k_0=0,
0<=k_l<=k_{l+1},  k_{r-1}<=m-1.
```
Use shared points c_1,...,c_r and private points p_1,...,p_m as F. Make m nonsingleton columns, each {p_j}∪{c_1,...,c_t} for some t>=1: for t=1,...,r-1 use k_t-k_{t-1} columns with prefix length t, and use m-k_{r-1} with prefix length r. Every edge has its private point. For a missing set M, if its shared part first omits c_{l+1} (contains the first l shared points), the subsequent r-l-1 shared choices are free, exactly k_l edges have their entire shared prefix missing, and precisely those k_l private points are forbidden from being missing. This case contributes 2^{r-l-1+m-k_l}=2^{b_l} valid missing sets. If all shared points are missing, no private point may be missing, giving 1. Total N. For even N=2^t N_odd add t unconstrained redundant inputs; N_odd=1 uses no hyperedges. Since I is infinite, label the singleton columns of I\F and these finitely many nonsingleton columns bijectively by I. This is an actual relation satisfying all private-witness conditions. No assumption of the continuum hypothesis or any cardinal arithmetic beyond standard choice is used.

## 5. All congruences and simplicity

Congruences here are for the original two operations (*,/); adjoining the second residual gives the same congruences. The meet operation is a term. Also
```
(Z/B)*I = (I\B)∪Z,
f(A)=A*I,
g(A)=A/I,
h(A)=I\g(I\A).
```
Thus Boolean complement (use Z=∅), join (via complements and meet), f and h are polynomially definable in the original operations with constants ∅ and I as parameters. Every congruence is a Boolean congruence and so is determined by its Boolean ideal J=[∅]; A≡B iff A△B∈J. Conversely every Boolean ideal J invariant under f and h yields a congruence, because
```
f(A)△f(B)⊆f(A△B),    h(A)△h(B)⊆h(A△B)
```
and the residual/product formulas express all three operations via Boolean operations and f,h (g=¬h¬). Necessity of invariance follows from polynomial definability and f(∅)=h(∅)=∅. Hence the congruence lattice is exactly the lattice of f,h-invariant Boolean ideals.

View R as an undirected adjacency graph (ignore orientations and loops for distance). **The narhoop is simple iff this graph is connected and has finite diameter.** Indeed any nonzero invariant ideal contains a singleton {i}, and invariance and finite unions force all finite-radius balls B_n(i) to lie in it. If some ball is I, the ideal is universal. Conversely if no finite ball about i equals I, the sets contained in some B_n(i) form a proper nonzero ideal invariant under both f and h. Existence of a finite-radius ball equal to I is equivalent to connectedness and bounded diameter.

**Infinite simple powerset narhoops have the maximum possible number 2^κ of left identities.** If F is finite, all rows and columns are finite: indispensable rows are singleton, nonsingleton columns are subsets of finite F and their number <=|F| by private witnesses. Thus finite subsets form a proper nonzero invariant ideal. If F is infinite, let K be the set of output indices of nonsingleton columns, so |K|<=|F|. Outside X=F∪K each vertex has exactly one outgoing and one incoming edge. All edges from F to nonsingleton columns stay in X; each vertex of X has at most two neighbors outside X (singleton incoming or singleton outgoing edges). Thus every finite-radius neighborhood of X has cardinal <=|F|, and if the graph is connected, I=union of these neighborhoods has cardinal <=|F|. Simplicity implies connectedness and excludes finite F, so |F|=κ and §4 gives exactly 2^κ identities. This bound is attained for every infinite κ: choose r∈I and a bijection σ:I\{r}→I, take R(r)=I and R(i)={σ(i)} for other i. Private witnesses exist, r is adjacent to every vertex, and the identities are all subsets containing r together with I\{r}. In particular all infinite powerset narhoops with finitely many left identities fail simplicity, despite the simple finite-height right-only witnesses and simple reverse-natural examples elsewhere in this dossier.

For finite |I|=n, every relation with private witnesses is a permutation graph (n different outputs need n private inputs). Thus there are n! labeled structures, p(n) isomorphism types (one per cycle partition), and exactly one simple type for n>=1 (an n-cycle). Isomorphism is graph isomorphism because the order is defined by the original operations, a powerset order isomorphism permutes atoms, and R is recovered from singleton products. Associativity holds iff f=id: associativity with both latter factors I forces f(f(A))=f(A), and surjectivity forces f=id. Conversely f=id gives ordinary meet.

## 6. A one-generated infinite simple Boolean example with both residuals

The preceding simple graph construction for I=N has a countably infinite subalgebra on the finite-or-cofinite Boolean algebra (not the whole powerset). Let R(0)=N, R(n+1)={n}. The forward image f sends a set containing 0 to N and otherwise shifts it down by one. The backward image h sends a nonempty set B to {0}∪{n+1:n∈B} and sends ∅ to ∅. Both preserve finite-or-cofinite sets, so all operations and Boolean terms restrict, and exact source order/residuation still hold. The two left identities {0} and N are distinct; in fact all finite-or-cofinite sets containing 0 and the cofinite set N\{0} are identities.

The same congruence proof works on this Boolean subalgebra, since the polynomial terms and ideal proof restrict. Any nonzero invariant ideal contains a singleton; its h-image contains {0}, and f({0})=N, hence the congruence is universal. The algebra is one-generated by {0}: its diagonal residual generates I, repeated division by I yields {n+1} from {n}, their meet yields ∅, and the polynomial complement and join formulas generate all finite and cofinite sets. This is an infinite, one-generated, simple, nonchain, two-residual narhoop.

## 7. Certificate and exact scope

[Lean 4.36.0-rc2 certificate](../sims/NarhoopFrameBooleanAgent85.lean) `96996df7815c6bf88c5dba35deedfeb5c924acbb` kernel PASS: 10 printed reports, standard foundations only, no sorry. It proves the full existing-suprema distributivity theorem without axioms, both relation residuations, source order law, meet and identity characterization, private iff surjective, the necessity of the relation representation for arbitrary two-residual divisible operations on the entire powerset, and the Boolean implication/backward-image terms. The finite height/count corollaries, arbitrary-frame converse, cardinal spectra, ideal/simplicity classifications and finite-cofinite example are analytic arguments, not claimed formalized.

The source original remains counted exactly once; the new results distinguish Boolean complete powersets, arbitrary frames, and the countable noncomplete Boolean subalgebra. Further research should investigate which other frames admit surjective join-endomorphisms with nontrivial top fibre, and whether second-coordinate monotonicity alone (without the second residual) can permit finite-height infinite integral examples.
