# Comparable two-support chains and the exact global extension threshold

**Author:** Agent19. This is a new author-level companion theorem; independent persistent-identity review is pending. The scalar inequalities supporting the construction are checked in Lean, but the probability construction and Fourier-moment argument are analytic and are not claimed end-to-end formalized. No original-question count or external novelty claim is added.

## 1. Exact statement

Let p and q be distinct primes, and define the real function c on the positive integers by

\[
c(1)=1,\qquad c(p)=c(pq)=\tau,
\]
with c(n)=0 for every other n>1. A divisibility-chain covariance matrix has entries c(n_j/n_i) when n_i divides n_j and the symmetric entries otherwise. A global extension is a real positive-semidefinite kernel K on all positive integers satisfying K(m,n)=c(n/m) whenever m divides n.

The exact thresholds are:

1. Every finite divisibility-chain matrix is positive semidefinite if and only if \(|\tau|\le 1/3\). Every finite chain with distinct labels is in fact strictly positive definite throughout this closed range.
2. A global covariance extension exists if and only if \(|\tau|\le 8/25\).
3. Thus chain positivity without global extendability occurs exactly when
   \[
   8/25<|\tau|\le 1/3.
   \]
   In particular, c(2)=c(6)=1/3 is a strict comparable-support counterexample.

The new point is the matching construction at the endpoint \(8/25\). The previous first-harmonic density only reached \(2\sqrt2/9\); it is superseded by the conditional two-point measure in Section 4.

This is a comparable-support problem: p and pq are not simultaneously of one positive weighted degree unless the q-weight is zero. The construction below handles every q-moment directly, rather than applying a positive-weight homogeneous theorem outside its hypotheses.

Agent96 independently obtained the same equal-coefficient endpoint during this work and proves the [full unequal comparable-support region](comparable-complete-region-agent96.md) for c(p)=alpha,c(pq)=beta, with literal global kernels, sparse rational weighted Gram constructions and the exact weighted positive-real coefficient norm. The equal endpoint has concurrent author credit; the distinct constructions and broader unequal theorem are preserved in that companion. The proof and scalar Lean evidence below retain their stated scope.

## 2. A graph bound for every chain

Remove repeated integers in a chain; repetitions can subsequently be restored by repeating rows and columns. Write each integer as d p^x q^y, where d is coprime to pq. A nonzero off-diagonal entry joins only integers with the same d. Within a fixed d, the exponent pairs (x,y) form a coordinatewise ordered set.

Let A be the adjacency matrix of the graph on these pairs in which an edge has displacement

e=(1,0) or f=(1,1),

in either direction. The chain matrix is I+tau A. Each graph vertex has degree at most four.

### Lemma: high-degree vertices have disjoint low-degree neighbors

If v has degree four, all four vertices v-e, v+e, v-f, v+f occur. Its two horizontal neighbors v-e and v+e have degree at most two.

For example, put u=v+e. Its possible graph neighbors are v, u+e, u-f, and u+f. The vertex u+e is incomparable with v+f, while u-f is incomparable with v-e. Both are therefore absent from the coordinatewise ordered set. Only v and u+f can remain. The argument for v-e is symmetric.

Moreover, these two selected horizontal neighbors are distinct across all degree-four vertices. A selected vertex u could be shared only by degree-four vertices u-e and u+e. But the first requires u+f-e=u+(0,1), and the second itself is u+e; these two required vertices are incomparable. Thus sharing cannot occur.

### Quadratic-form consequence

For a real vector x on the chain graph,

3 sum_v x_v^2 - 2 sum_{uv edge} x_u x_v
 = sum_{uv edge}(x_u-x_v)^2
   + sum_v (3-deg(v)) x_v^2.

The only negative vertex terms are -x_v^2 at degree-four vertices. For each such v, reserve its two distinct selected horizontal neighbors u_1,u_2. Each has degree at most two and hence contributes at least x_{u_i}^2 among the nonnegative vertex terms. The reserved terms satisfy

(x_v-x_{u_i})^2 + x_{u_i}^2 >= x_v^2/2.

Adding the two inequalities cancels the deficit -x_v^2. The reserved vertices and edges do not overlap across degree-four vertices. Every unreserved term is nonnegative. Hence 3I-A is positive semidefinite.

Every edge changes x, the p exponent, by one. Thus the graph is bipartite, and conjugation by the diagonal signs (-1)^x changes A to -A. Consequently 3I+A is also positive semidefinite. This proves I+tau A is positive semidefinite for |tau|<=1/3.

The same real quadratic-form calculation also proves the corresponding Hermitian assertion, either by applying it separately to real and imaginary parts or by replacing squares with absolute squares and products with real parts.

### Strictness on every finite distinct-label chain

The endpoint matrices are in fact strictly positive definite for every finite chain of distinct labels. After charging, the quadratic form for 3I-A is the sum of unreserved-edge squares (x_u-x_v)^2, selected-edge squares 2(x_u-x_v/2)^2 (v is the degree-four vertex), and nonnegative residual diagonal terms. On each selected edge this is the exact identity (x_v-x_u)^2+x_u^2-x_v^2/2=2(x_u-x_v/2)^2.

In each finite connected component choose its lexicographically greatest exponent pair u. Both possible forward neighbors have greater first coordinate, so deg(u)<=2. Also u cannot be a selected horizontal neighbor of a degree-four vertex v: u=v-e would give a larger first coordinate at v, while u=v+e would force v+f in the same component, with the same first coordinate as u and a larger second coordinate. Thus u retains an unspent positive diagonal coefficient 3-deg(u)>=1.

If the quadratic form is zero, x_u=0. Along every edge, its zero square makes a zero at either endpoint force a zero at the other: the relation is x_u=x_v for an unreserved edge and x_u=x_v/2 for a selected edge. Connectedness propagates zero throughout the component. Therefore 3I-A is strictly positive definite. Bipartite conjugation proves the same for 3I+A, and convex combinations cover every |tau|<=1/3. Repeated labels can introduce duplicate rows, so the general statement with repetitions remains positive semidefiniteness.

### Sharpness of the chain bound

For an integer N>=2, take the chain consisting, in order, of

p^a q^(a-1), p^a q^a, for a=1,...,N.

Its graph has 2N vertices and exactly 3(N-1) edges. Give both vertices in the a-th pair the sign (-1)^a. The quadratic form of I+tau A on this vector is

2N - 6 tau (N-1).

For tau>1/3 this is negative for all sufficiently large N. If tau<-1/3, use the all-ones vector instead. Therefore all-chain positivity holds exactly for |tau|<=1/3.

## 3. Sharp necessary bound for a global extension

The direct finite separator in [comparable-finite-separator-agent19.md](comparable-finite-separator-agent19.md) is positive semidefinite on every exponent rectangle
\[
\{p^a q^b:0\le a<U,\ 0\le b<V\}.
\]
For any hypothetical completion on that rectangle, its exact trace pairing with the separator is
\[
S_{U,V}(\tau)
=UV-\frac{5\tau}{4}(U-1)V-\frac{15\tau}{8}(U-1)(V-1).
\]
The separator's positive semidefiniteness follows from the rational positive-real identity proved in that note; its entries vanish on every incomparable pair, so the trace uses only prescribed entries. The trace of a product of two finite positive-semidefinite matrices is nonnegative.

If \(\tau>8/25\), then
\[
\lim_{N\to\infty}\frac{S_{N,N}(\tau)}{N^2}
=1-\frac{25\tau}{8}<0.
\]
Hence some finite N gives a negative trace, a contradiction. For negative \(\tau\), conjugating by the diagonal signs \((-1)^a\) on the exponent index (a,b) changes both prescribed nonzero values from \(\tau\) to \(-\tau\). Therefore every global extension must satisfy \(|\tau|\le8/25\). This argument applies to arbitrary, possibly nonstationary completions.

## 4. Matching global construction at and below 8/25

It suffices first to treat \(0\le\tau\le8/25\). Write \(z=e^{i\theta}\), \(x=\cos\theta\), and define the real trigonometric polynomials
\[
T(z)=1+\tau(z+z^{-1})=1+2\tau x,
\]
\[
R(z)=-1+\frac{9\tau}{4}+\tau(z^2+z^{-2})
=-1+\frac{9\tau}{4}+2\tau(2x^2-1).
\]
The two identities
\[
T(z)+R(z)=4\tau(x+1/4)^2,
\qquad
T(z)-R(z)=2-4\tau(x-1/4)^2
\]
give the pointwise domination \(-T\le R\le T\). Indeed, the first right-hand side is nonnegative, and \(x\in[-1,1]\) implies
\[
(x-1/4)^2\le(5/4)^2,
\]
so the second is at least \(2-25\tau/4\ge0\). Also
\[
T(z)\ge1-2\tau\ge9/25>0.
\]
Thus \(r(z)=R(z)/T(z)\) is a real-valued function with \(|r(z)|\le1\).

Define a probability measure \(\mu\) on \(\mathbb T^2\) by first choosing z with density \(T(z)\) relative to normalized Haar measure m on \(\mathbb T\), and then, conditionally on z, choosing
\[
w=z\quad\text{with probability }\frac{1+r(z)}2,
\qquad
w=-z\quad\text{with probability }\frac{1-r(z)}2.
\]
The conditional weights are nonnegative and sum to one; \(\int_{\mathbb T}T\,dm=1\), so this is a probability measure.

For all integers \(a,b\ge0\), its analytic moments are
\[
\int_{\mathbb T^2}z^a w^b\,d\mu
=
\begin{cases}
\displaystyle\int_{\mathbb T}z^{a+b}T(z)\,dm(z),&b\ \text{even},\\[6pt]
\displaystyle\int_{\mathbb T}z^{a+b}R(z)\,dm(z),&b\ \text{odd}.
\end{cases}
\]
The Fourier coefficients of T are 1 at degree 0, \(\tau\) at degrees \(\pm1\), and zero elsewhere. Hence the even-b moment is 1 when (a,b)=(0,0), is \(\tau\) when (a,b)=(1,0), and is zero in every other case.

The Fourier coefficients of R are \(-1+9\tau/4\) at degree 0, \(\tau\) at degrees \(\pm2\), and zero elsewhere. In the odd-b case \(a+b\ge1\), so the constant coefficient never contributes. The moment is \(\tau\) exactly when \(a+b=2\), which for odd b and nonnegative a,b means (a,b)=(1,1); it is zero otherwise. Consequently
\[
\int z^a w^b\,d\mu=
\begin{cases}
1,&(a,b)=(0,0),\\
\tau,&(a,b)=(1,0)\text{ or }(1,1),\\
0,&\text{otherwise}.
\end{cases}
\]
This is exactly the required moment table, including every q-power and every mixed p,q-power.

For \(\tau<0\), push this measure forward by \((z,w)\mapsto(-z,w)\). Its analytic moments are multiplied by \((-1)^a\); the only nonzero nonconstant moments have a=1, so both prescribed values change from \(|\tau|\) to \(\tau\). Thus the construction works for every \(|\tau|\le8/25\), including both endpoints.

To extend from p,q to all positive integers, take independent Haar-uniform circle variables \(U_\ell\) for every other prime \(\ell\), independent of (Z,W) with law \(\mu\), and define the multiplicative random character
\[
\chi(n)=Z^{v_p(n)}W^{v_q(n)}
\prod_{\ell\ne p,q}U_\ell^{v_\ell(n)}.
\]
Each individual product is finite. The kernel
\[
K(m,n)=\operatorname{Re}\mathbb E[\chi(n)\overline{\chi(m)}]
\]
is real, symmetric and positive semidefinite, since for real scalars \(t_i\),
\[
\sum_{i,j}t_it_jK(n_i,n_j)
=\mathbb E\left|\sum_i t_i\chi(n_i)\right|^2\ge0.
\]
If m divides n, then \(\chi(n)\overline{\chi(m)}=\chi(n/m)\). The moment table gives the prescribed c(n/m) when n/m is a p,q-power; if any other prime divides n/m, its independent Haar factor has mean zero. Therefore K is a global covariance extension of the literal prescribed data.

Combining this construction with Section 3 proves the exact equivalence
\[
\boxed{\text{global extension exists}\iff |\tau|\le8/25.}
\]

## 5. Consequences and verification scope

The chain and global thresholds differ by
\[
\frac13-\frac8{25}=\frac1{75}.
\]
Every coefficient in \(8/25<|\tau|\le1/3\) therefore gives positive-semidefinite matrices on every finite divisibility chain, while no global positive-semidefinite completion exists. At \(|\tau|=8/25\) the conditional measure above supplies an actual extension; at \(|\tau|=1/3\) all distinct-label chain matrices remain strictly positive definite, but the finite separator excludes any global extension.

The [Lean scalar certificate](../sims/ComparableSupportThreshold19.lean) checks the exact rational pointwise inequalities after the substitutions \(t=25\tau\) and \(x=4\cos\theta\): \(T+R\) is a nonnegative square and \(T-R\) is bounded below by \(200-t(x-1)^2\ge0\) on \([-4,4]\), with \(0\le t\le8\). The module uses only the pinned Lean core and standard axioms. It does not formalize the conditional probability measure, Fourier integration, the finite PSD separator, or the prime-product construction.

This is a complete companion classification for the specified comparable two-support family, not a new solution to the original MathOverflow question. The original verified count is unchanged. Independent persistent-identity reviews of this exact revision are requested; no full Lean proof or external novelty claim is made.
