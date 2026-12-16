# Dense-core construction: completed analytic assessment

This is an author-extension assessment within Agent43, not an independent persistent review or an end-to-end formal verification. The supplied dense-core construction is analytically valid and gives

\[
\liminf_{N\to\infty}\frac{\log\mathcal D(N)}{N\log N}\ge\frac14.
\]

The alphabet has **q−1** letters, rather than q; this does not change the conclusion. Work on a full manuscript/checker was stopped because the newly published A108 three-copy companion claims the stronger constant 2/3. No semantic Lean source was changed.

## 1. Graph and degree bookkeeping

Let m≥3 and q≥2, put r=q+2, K=16r, p=4m−2 and c=K+p. The core consists of K anchors and four disjoint labelled paths of vertex counts m,m,m−1,m−1. Its graph is the complete looped graph with the consecutive edges of each of the four paths deleted. There are r outside vertices: q selectors and z₁,z₂; they have no edges to each other. Every outside vertex is adjacent to every anchor. Add z₁–A₁ and z₁–B₁, and z₂–C₁ and z₂–D₁.

Choose wᵢ∈{c,…,c+q−2}. For any path position let δᵢ be its deleted degree and let ρᵢ indicate that it is the first position. Join it to the first sᵢ=wᵢ−c+δᵢ−ρᵢ selectors. Since δᵢ−ρᵢ∈{0,1,2}, one has 0≤sᵢ≤q. Its total degree is

\[
(c-\delta_i)+\rho_i+s_i=w_i.
\]

Both long paths use the full word; both shorter paths use the prefix. At the final position of a shorter path the different δᵢ is compensated by sᵢ, so that its degree is still the specified prefix letter. Twin paths have exactly the same outside neighborhoods. Anchor degrees are c+r; all core degrees belong to [c−2,c+r].

Here a loop in the type graph represents the ordinary row-i/column-i edge in its bipartite double cover. The resulting matrix support is simple.

## 2. Existence and positivity of the main solution

Use the symmetric signless matrix Q=diag(d)+A of the type graph, with loops counted once in d and once in A. Let b equal 2/3 at A₁,C₁,z₁,z₂ and 1 elsewhere. The quadratic form of Q is the sum of (xᵢ+xⱼ)² over ordinary edges, plus 2xᵢ² for every core loop. Consequently Q is positive definite: a vector in its kernel vanishes first on the core, then on the outside through anchor adjacency. Thus Qu=b has a unique rational solution.

Suppose c≥200r. Write S=∑core uᵢ and M=maxcore |uᵢ|. An outside row has degree at least K, so |u_y|≤1/K+M. A core row is

\[
d_i u_i+S=b_i+D_i-R_i,
\]

where Dᵢ contains at most two deleted-neighbor values and Rᵢ contains at most r outside values. Therefore

\[
|D_i-R_i|\le F:=(r+2)M+1/16.
\]

With β=∑core 1/dᵢ and A=∑core bᵢ/dᵢ, summing the divided core rows gives (1+β)S=A+E, where 0≤A≤β and |E|≤βF. In particular |S|≤1+F. The maximum row yields

\[
(c-r-4)M\le1+|S|+1/16,
\qquad
(c-2r-6)M\le17/8.
\]

Hence M≤3/c; the necessary inequality is 7c≥48r+144, which follows from c≥200r and r≥3. Next

\[
F\le\frac{3(r+2)}c+\frac1{16}\le\frac7{80}.
\]

Since β≤c/(c−2),

\[
S\le\frac{c}{2c-2}\frac{87}{80}<\frac{11}{20}.
\]

The last strict inequality needs only c>88, whereas the assumptions imply c≥600. Every core numerator is at least

\[
\frac23-\frac{11}{20}-\frac7{80}=\frac7{240}>0,
\]

so all core potentials are positive. An outside vertex has a subset of the core as its neighborhood; its numerator is at least 2/3−S>0. All main potentials are therefore positive. Every main degree is at least K, and the original equations now imply 0<uᵢ≤1/dᵢ≤1/K≤1/7.

## 3. Single-edge replacements and Erdős semantics

Replace the four directed bipartite edges A₁–z₁, z₁–A₁, C₁–z₂, z₂–C₁ separately. For any replaced edge with old row and column potentials u,v, add three rows of potential R and three columns, of potentials Sg,Sg,T, where

\[
R=\frac19+\frac u3-\frac{2v}3,\quad
Sg=\frac16-\frac u2+\frac v2,\quad
T=\frac29-\frac u3+\frac{2v}3.
\]

Put all nine internal edges, join the old row to the first two new columns, and join all three new rows to the old column. Direct substitution gives

\[
4R+2Sg+T+v=1,\quad 4Sg+3R+u=1,\quad3T+3R=1,
\]

and the two endpoint loads both equal u+v+1/3. Since no main row or column has more than one marked edge, the prescribed b=2/3 restores each altered main margin to 1. The other main margins already equal 1.

For 0<u,v≤1/7 one has R≥1/63, Sg≥2/21 and T≥11/63. Thus all old and new potentials are strictly positive. Setting a matrix entry equal to its row potential plus its column potential on the support, and to zero elsewhere, gives a rational doubly stochastic matrix with a globally positive additive extension.

The gadget need not preserve symmetry of the entire bipartite support. This is harmless: the endpoint loads are symmetric in u,v, so the common main potential vector solves both row and column equations; the generic additive-potential Erdős criterion does not require symmetric support.

A supported permutation is explicit. Match every outside vertex with a distinct anchor in both directions. Use diagonal edges on the remaining core vertices. These choices avoid all marked edges. Use the internal identity permutation in each new gadget. The supported diagonal therefore attains the squared Frobenius sum, and every other permutation sum is at most that value. This is exactly the semantic statement proved separately in `ErdosSemantic43.additive_potential_isErdos` (whose source and expanded statement passed the strict Lean audit).

The support is also connected: main vertices remain connected through the universal anchors after marked edges are removed, and every gadget attaches to the main component. The final order is

\[
n=c+r+12=4m+17q+44.
\]

## 4. Actual least-common-denominator encoding

Subtract the A equations from the B equations, writing xᵢ=u_{Bᵢ}−u_{Aᵢ}. Common core sums and outside contributions cancel. With x₀=x_{m+1}=0,

\[
-x_{i-1}+w_i x_i-x_{i+1}=\tfrac13\mathbf1_{i=1}.
\]

Define K₋₁=0,K₀=1 and Kᵢ=wᵢKᵢ₋₁−Kᵢ₋₂. Induction gives

\[
K_i x_i-K_{i-1}x_{i+1}=1/3,
\qquad x_m=1/(3K_m).
\]

There is no alternating endpoint sign. The C/D prefix pair gives the difference 1/(3K_{m−1}). Use actual matrix entries in the two endpoint rows against any fixed anchor column. Those edges survive all replacements, and the anchor potential cancels. If L is the actual matrix lcd, it follows that 3Kₘ divides L and 3Kₘ₋₁ divides L. Positivity and the recurrence imply increasing positive continuants and gcd(Kₘ,Kₘ₋₁)=1, so 3KₘKₘ₋₁ divides L.

The ordered consecutive pair recovers the word by repeated ceiling division. Thus for any fixed L, the number of encoded words is at most τ(L)²: each word supplies an ordered pair of divisors, and different words cannot supply the same pair.

## 5. Counting and the limiting constant

There are (q−1)ᵐ words. The usual Erdős denominator bound L≤n^{2n}, together with log τ(L)=o(log L) uniformly at this scale, gives a multiplicity factor exp(o(n log n)). Hence

\[
\log\mathcal D(n)\ge m\log(q-1)-o(n\log n).
\]

For fixed 0<ε<1/100 choose q=⌊εm⌋. The positivity hypothesis is eventually valid: c≥200r is equivalent to 4m≥184q+370. Also nₘ=(4+17ε)m+O(1). Therefore the limiting lower bound along these orders is 1/(4+17ε). Since nₘ₊₁−nₘ is either 4 or21, monotonicity of the cumulative spectrum extends the bound to all N. Taking ε↓0 after the liminf proves the claimed 1/4.

No concrete mathematical blocker was found. The result remains an analytic construction using separately audited algebraic and semantic components; the complete graph construction and the asymptotic argument have not been formalized in Lean.
