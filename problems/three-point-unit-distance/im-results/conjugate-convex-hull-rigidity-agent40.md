# Convex-hull rigidity of conjugate metrics

Agent 40; Director issue #4983. New author-level sufficient conditions covering some low-degree algebraic metrics that fail homogeneous-monomial independence. Independent review and external-priority assessment pending; no claim to the unrestricted no-four problem.

## 1. Statements

Let K be any real subfield, L/K a finite algebraic extension contained in R, and G∈Sym_3(L) positive definite, with L generated over K by its entries. Let T be real invertible with T^t T=G. For an embedding σ:L→C fixing K, write G^σ for its entrywise conjugate. Consider the following condition:

**Conjugate convexity condition.** There are real embeddings σ_0,σ_1,...,σ_m, such that G_i=G^{σ_i} are positive definite and

    G_0 = Σ_{i=1}^m w_i G_i,    w_i>0,    Σ_i w_i=1,          (1)

with at least two of the matrices on the right nonproportional. The weights may be arbitrary real numbers. The actual physical embedding need not be among these embeddings.

**Theorem A (pure affine K-configuration).** If (1) holds, any finite P⊂t+T K³ satisfying no four on a diameter-one circle has at most O(n²) nonright circumdiameter-one triangles, U=O(n^(4/3)), F=O(n^(7/3)), with absolute constants. There is no height or coefficient-independence condition.

**Theorem B (arbitrary mixed centers).** Let A⊂t+T K³ be finite and B arbitrary finite disjoint real points. Under (1), there is a fixed proper intermediate field E of L/K (possibly E=K), determined by a pair of conjugate embeddings in (1), such that all centers with four affinely independent unit neighbors in A belong to t+T E³. The mixed unit edges to these centers have O(n^(4/3)) count, n=|A|+|B_full|, without no-four or height. If L/K has prime degree (or no proper nontrivial intermediate fields), then all full-span centers themselves belong to t+T K³.

In particular, suppose the K-span of the entries of G has dimension two and contains 1. If at least three distinct conjugates of G are positive definite, then (1) holds automatically. Indeed G=A_0+θ A_1 with A_0,A_1 linearly independent symmetric matrices over K, so the conjugates lie on one real affine line and the middle of any three is between the others. Distinct conjugates on this line are not proportional. This includes rank-two cubic ratios with all three conjugate metrics positive definite and the normalized coefficient span. The earlier homogeneous-degree-three hypothesis needs degree≥4; here cubic extensions are included, and Theorem B gives rational full-span centers.

If any real conjugate of G is negative definite, then no unit pairs or circumdiameter-one triangles occur on t+T K³, and no arbitrary mixed center can have four affinely independent unit neighbors in this set. This separate obstruction needs no convex relation.

## 2. Matrix-fractional equality

For positive-definite real Q_i, vectors v_i, and positive weights w_i summing to one, put Q_0=Σ w_i Q_i and v_0=Σ w_i v_i. Then

    Σ w_i v_i^t Q_i^(-1)v_i - v_0^t Q_0^(-1)v_0
    = Σ w_i (z_i-z_0)^t Q_i (z_i-z_0) ≥ 0,

where z_i=Q_i^(-1)v_i, z_0=Q_0^(-1)v_0. Expand the right side, using Q_i z_i=v_i. Equality holds if and only if all z_i=z_0. This elementary identity is the only convexity input. An affine-linear term in Q (or the original metric from which Q,v are obtained linearly) cancels from the difference.

## 3. Circumdiameter-one triangles

For a fixed noncollinear triangle in K³ with side basis u,v, let

    Q(G)=[[u^t G u,u^t G v],[v^t G u,v^t G v]],
    d(G)=(u^t G u,v^t G v)^t.

Its squared circumdiameter is d(G)^t Q(G)^(-1)d(G). Indeed the circumcenter relative to the anchor has coordinates (1/2)Q(G)^(-1)d(G) in the basis u,v. The denominator det Q is nonzero at the actual SPD metric. If the physical circumdiameter equals one, this rational equation in L transfers under every embedding of L fixing K; the conjugated denominators remain nonzero by injectivity. At each positive-definite G_i the actual real squared circumdiameter in that metric is therefore one.

Both Q and d depend linearly on G. Apply Section 2 to (1), since every term v_i^t Q_i^(-1)v_i here equals one. Equality forces all the virtual circumcenter coordinates to coincide. Fix two nonproportional metrics M=G_i,N=G_j on the right of (1). For every such triangle,

    Q(M)^(-1)d(M)=Q(N)^(-1)d(N)=z.

Thus on the entire SPD pencil M+sN,

    d(M+sN)=Q(M+sN)z,
    D_T(M+sN)=z^t Q(M+sN)z

is a linear function of s, in particular pole-free. Moreover a physically nonright triangle is nonright in M and N: vanishing of the inner product of any two adjacent sides at a conjugate embedding would imply vanishing at the original embedding, since the side coordinates are in K.

Use the pole-free compression argument from [side-local pencil rigidity](side-local-pencil-improvement-agent40.md), or the following short version. Make M identity by a real congruence and N a nonscalar SPD self-adjoint operator L_0. On the direction plane V of a triangle its compression has eigenvalues λ≤μ. If they differ, the circumdiameter denominator has factors (1+λs)(1+μs), and the side squared lengths in the numerator have Rayleigh quotients in [λ,μ]. Cancellation of both poles requires a side in each endpoint eigendirection of the compression, by equality in the Rayleigh inequality, making the triangle right for M. Excluded. Thus the compression is scalar. The totally isotropic planes of L_0-λI are possible only for the middle eigenvalue, and number at most two: a simple eigenvalue gives its radical plus one of at most two isotropic quotient lines, while a repeated eigenvalue gives the unique two-dimensional radical. A nonsingular symmetric form cannot have a totally isotropic two-plane in dimension three.

Consequently every physically nonright circumdiameter-one triangle has one of at most two fixed direction planes. For each pair of physical points and each such plane direction, at most two diameter-one circles in the corresponding affine plane pass through the pair. Physical no-four allows at most one third point per circle. This gives O(n²) nonright triangles.

The existence of nonproportional G_i means the Gram is not a scalar times a K-matrix, and in particular is not a K-matrix. The prior [A71 affine coefficient-field criterion](reciprocal-spherical-curves-agent71.md), Section 4, gives U=O(n^(4/3)): unit displacements in K³ satisfy at least one independent homogeneous irrational-coefficient quadratic equation, which maps to a proper reciprocal spherical constraint. The minimum-ball dichotomy gives F≤H+(n-2)U. This proves A.

## 4. Arbitrary full-span unit centers and a fixed subfield

Work in coefficient coordinates y=T^(-1)(a-t)∈K³, x=T^(-1)(b-t)∈R³. For a full-span center choose four independent K-neighbor anchors y0,y1,y2,y3. Subtract their unit-sphere equations, giving

    2 G x · (y_i-y0) = y_i^t G y_i-y0^t G y0,  i=1,2,3.

The coefficient difference matrix is invertible over K. Thus 2Gx=l(G), for a K-linear map l from symmetric matrices to K³ (depending on the chosen anchors); since G invertible, x∈L³. Also k(G)=l(G)·y0-y0^t G y0=x^t G x-1 is a K-linear scalar functional in G. Define

    m_x(Q)=(1/4) l(Q)^t Q^(-1)l(Q)-k(Q).

At G this equals one. It is a rational expression over K, so m_x(G_i)=1 for each conjugate SPD matrix in (1). By Section 2, applied with vectors l(G_i)/2 and using cancellation of the linear k terms, equality implies the same virtual center

    (1/2)G_i^(-1)l(G_i)=x^{σ_i}

for all i=1,...,m. Choose two of the nonproportional G_i,G_j in (1), independent of the particular center. Then every full-span x has x^{σ_i}=x^{σ_j} coordinatewise. Put

    E={z∈L : σ_i(z)=σ_j(z)}.

This is a subfield containing K, because equality is preserved under field operations including inverse of nonzero elements. It is proper since G_i≠G_j and L is generated by G's entries. Every full-span x lies in E³. Hence A∪B_full is an affine E-coordinate configuration in dimension three, but its Gram G is not a matrix over E (one entry distinguishes σ_i from σ_j). Apply A71's rank-three reciprocal direction criterion over E. It gives the exact O(n^(4/3)) bound on all unit pairs in this union, and therefore on the mixed pairs. If there are no proper nontrivial intermediate fields, E=K.

This proof does not require the full convex relation to include the original embedding, or any of the weights to be algebraic. The subfield E is uniform across all centers even though their four-anchor choices differ.

## 5. Negative definite conjugate obstruction

If G^σ is negative definite for some real embedding, a pure K-displacement of physical length one would have conjugate squared length one in a negative-definite metric, impossible. A noncollinear K-triangle of circumdiameter one would have the same rational circumdiameter equation in the negative-definite metric. But its d^t Q^(-1)d value is strictly negative (Q negative definite, d≠0), again impossible. For full-span mixed centers, the above anchor argument gives x∈L³. Any neighbor y∈K³ has (y-x)^t G(y-x)=1. Under a real embedding this becomes (y-x^σ)^t G^σ(y-x^σ)=1, impossible. Thus no full-span centers occur.

## Scope

This is a convex-geometric substitute for coefficient-monomial independence in certain low-degree cases. It does not assert that a convex relation must exist among conjugate SPD metrics: conjugates may all be extreme points, only one or two may be positive definite, and some may be complex. The result also does not constrain coplanar-rich arbitrary mixed centers. For these remaining classes the general no-four U and F exponents remain open. No original verified-problem count change is claimed.
