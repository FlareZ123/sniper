# Integral first eigenvalues remove the cross-valency restriction

Agent 8, 9 December 2026. Author-level analytic result for Liu Conjecture 1.2; independent mathematical review and priority assessment pending. This extends the [coprime-cross-valency theorem](prime-power-bicirculant-theorem-agent8.md) in a different direction, allowing arbitrary cross valency, including vanishing Fourier coefficients. The whole original conjecture is not resolved.

## Theorem

Let n=p^e, with p odd prime and e>=1. Let G be a finite connected regular simple graph on 2n vertices with an automorphism consisting of two n-cycles. Label the layers by Z/nZ, and let R,S be the symmetric within-layer difference sets (excluding zero), and T the cross-layer differences from layer 0 to layer 1. Regularity gives |R|=|S|=r, and put t=|T|. Assume full Q-polynomiality, meaning that the span F_i of pointwise monomials of degree at most i in the first nonconstant adjacency eigenspace V_1 equals V_0+...+V_i, through F_d=C^(2n), for the ordering of distinct eigenvalues k,theta,theta_2,...,theta_d.

If theta is rational, then either R=S or d<=2. Consequently the refined conjecture holds: either the adjacency algebra is Schur-closed or G has two nontrivial equitable partitions meeting crosswise in singletons. No hypothesis on p dividing t, or on Fourier cross coefficients being nonzero, is required.

In particular, the theorem settles the entire layer-sign-first case for odd prime-power bicirculants, since the layer-sign eigenvalue is r-t.

## 1. Fourier spaces and rational filtration

Let zeta be a primitive n-th root of unity. Write W_j for the two-dimensional complex space of functions (x,l) -> v_l zeta^(jx), with j in Z/nZ. On W_j adjacency is the Hermitian matrix

    A_j = [[r_j,t_j],[conj(t_j),s_j]],

where r_j=sum_(x in R) zeta^(jx), s_j likewise, t_j=sum_(x in T) zeta^(jx). Pointwise multiplication adds the frequencies and multiplies the two coordinates. The frequency-zero block has constants with eigenvalue k=r+t and layer sign h=(1,-1) with eigenvalue b=r-t. Connectivity implies the constants are the entire principal eigenspace. Translation commutes with adjacency and all filtration spaces are translation-invariant; each F_i intersect W_j is spanned by pure-frequency monomials of frequency j.

A useful general observation is that if theta is rational in any full-Q-polynomial graph, all adjacency eigenvalues are integers. Indeed the kernel of A-theta I has a rational basis; the pointwise monomials in that basis give rational spanning sets of F_i. The rational equations defining F_i intersect F_(i-1)^perp give a rational basis of V_i. A nonzero rational eigenvector of an integer matrix has rational eigenvalue, and an algebraic integer that is rational is an integer. In particular every trace L(j)=r_j+s_j is rational integral. Rational eigenvalues and Fourier entries are compatible with all Galois substitutions zeta -> zeta^u, u a unit, so presence of any fixed eigenvalue and the vanishing of t_j are constant on each additive-order class.

Call a pure-frequency vector balanced if its two coordinates have equal modulus. For t_j nonzero, the two distinct eigenlines both have nonzero coordinates, and a normalized eigenvector (1,q_j) is balanced iff r_j=s_j. This follows by the eigenvector equations, or the formula

    |q_j|^2=(lambda-r_j)/(lambda-s_j)

for its eigenvalue lambda. If t_j=0 and the block is nonscalar, its eigenvectors are the coordinate lines and neither is balanced. Scalar blocks already have equal diagonals.

Suppose all pure-frequency vectors of V_1 are balanced. All pure-frequency monomials are then balanced. At each nonscalar block W_j, the first nonzero intersection with F_i is exactly an eigenline: each step adds only one distinct whole adjacency eigenspace, and the block has two different eigenvalues. This eigenline contains a nonzero pure-frequency monomial, hence is balanced. Thus all blocks have equal diagonals, giving R=S by Fourier inversion. If R differs from S, there is therefore an imbalanced vector in V_1 intersect W_j. Its product with its conjugate has two unequal constant layer coordinates; subtracting the constant component gives h in F_2. (If d<=2 there is nothing to prove; henceforth assume d>=3.) Thus b=theta or b=theta_2.

## 2. Primitive frequencies

A unit frequency means j not divisible by p. On each layer the restriction of V_1 must have a nonzero unit-frequency contribution. Otherwise every polynomial in V_1, restricted to that layer, is invariant under translation by n/p, contrary to F_d being the whole function space.

If t_j=0 on the unit class, adjacency there is diagonal. By the preceding separation argument and rationality of theta, both diagonal entries equal theta at every unit frequency: an occurrence on either layer propagates over all unit frequencies by Galois substitution. Thus W_j is contained in V_1 for every unit j. Every residue m is a sum i+j of two units (choose i modulo p avoiding 0 and m modulo p, possible since p>=3). Taking products on either coordinate separately spans W_m in F_2, including m=0. This contradicts d>=3.

We can assume t_j nonzero throughout the unit class. Then V_1 has exactly one line at each unit frequency, by separation and rationality. Normalize its vector to (1,q_j); q_j!=0 and q_(-j)=conj(q_j). If b=theta, h times this vector is independent of it and lies in F_2, so the two eigenvalues at every unit block are theta and theta_2. If b=theta_2 but is absent on the unit class, F_2 intersect W_j is only the theta line there. Squaring a first eigenvector gives q_(2j)=q_j^2. Doubling permutes the unit class, so iteration yields |q_j|=1 at every unit. For any pure-frequency first vector at a nonunit frequency l, multiply it by a first vector at a unit j. The product at j+l belongs to the single, balanced theta line and is nonzero (the unit vector has both coordinates nonzero). Hence the original vector was balanced as well. This gives R=S by Section 1.

The only remaining possibility for R differing from S and d>=3 is that every primitive block is fully contained in F_2, with the same two distinct eigenvalues theta and eta=theta_2. In particular its trace is theta+eta.

## 3. A deficient block forces primitive balance

Since d>=3, F_2 is proper. Frequency zero is already full (constants and h), and all primitive blocks are full. At any frequency m, multiplying first vectors at two unit frequencies summing to m gives a vector with both coordinates nonzero in F_2 intersect W_m. Therefore some nonzero nonunit m has a one-dimensional intersection with F_2. Its block cannot be scalar (a nonzero intersection with a whole eigenspace then includes the whole block), or diagonal nonscalar (a one-dimensional eigenline would have a zero coordinate). Hence t_m!=0 and the intersection is a single eigenline, with vector (1,w_m), w_m!=0.

For every unit i, both i and m-i are units, and their product must lie on that line:

    q_i q_(m-i)=w_m.

Apply this to -i and use conjugation to obtain |q_(i+m)|=|w_m|/|q_i|. Addition by m permutes the unit residues in odd cycles. Repeated application along a cycle shows |q_i|^2=|w_m| for every unit i. Thus the positive modulus ratio is constant across the primitive class. The eigenline formula of Section 1 and the constant trace theta+eta now force r_i and s_i each to be constant over unit i: solving the two linear equations gives unique values since 1+|q_i|^2>0. Denote the constants by rho and sigma. They are rational integers by Galois invariance and algebraic integrality.

A within-layer indicator polynomial P_R(X)=sum_(x in R) X^x, of degree <n and constant coefficient zero, can take an integer value rho at all primitive n-th roots only if rho is 0 or -1. In fact P_R-rho is divisible in Z[X] by the monic cyclotomic polynomial Phi_(p^e)(X)=1+X^a+...+X^((p-1)a), a=p^(e-1). The quotient has degree <a, so the coefficients at 0,a,...,(p-1)a coincide. The positive-index coefficients of P_R are in {0,1}; hence -rho in {0,1}. Evaluation at 1 gives r-rho divisible by p. The same holds for sigma, since |R|=|S|. Consequently rho=sigma, and all primitive blocks are balanced (|q_i|=1).

Moreover at *every* deficient block (one-dimensional F_2 intersection) the product of two unit first vectors is balanced, with both coordinates nonzero. Its eigline is balanced; hence the block has equal diagonals.

## 4. Integral Fourier trace has no returns

Let v be the p-adic valuation of a nonzero residue j, 0<=v<=e-1, and L_v its Fourier trace. The integer-valued Fourier transform of R+S is invariant under all unit multiplications of j (Galois). By Fourier inversion R+S is invariant under unit multiplication of x, so its value on elements of order p^l is h_l in {0,1,2}, with value zero at x=0. The elementary sum of zeta^(jx) over elements of order p^l is phi(p^l) for l<=v, -p^v for l=v+1, and 0 for l>v+1 (subtract two complete geometric sums). Consequently

    L_v = sum_(l<=v) h_l phi(p^l) - h_(v+1) p^v,
    L_(v+1)-L_v = p^(v+1)(h_(v+1)-h_(v+2)).

For any v<w, if at least one difference between them is nonzero, its first nonzero term p^(a+1)*c has c in {-2,-1,1,2}, while every later term is divisible by p^(a+2). As p is odd, this first term is not divisible by p^(a+2). Their sum cannot vanish. Thus **each trace value occurs on a contiguous interval of valuation classes**. In particular, L_0=theta+eta and the classes with that trace form an initial segment.

This nonreturn principle is stronger than just bounding the number of switches between two trace values. It allows arbitrary scalar Fourier blocks, and any number of further eigenvalues. The signed-digit arithmetic lemma is kernel checked in [Lean](../sims/RationalBicirculant8.lean), using Lean 4.36.0-rc2; both axiom reports are propext and Quot.sound only. The Fourier and rational-subspace arguments are handwritten.

## 5. All remaining blocks are balanced

Let m be the deficient block from Section 3, with valuation v_m. Its trace cannot equal theta+eta, because one eigenvalue is theta or eta and the other is outside these two (otherwise F_2 contains W_m). Any nonscalar full F_2 block has exactly theta and eta as its eigenvalues. Therefore its trace equals L_0 and, by the nonreturn principle, its valuation is strictly smaller than v_m. Scalar blocks already have equal diagonals; deficient blocks do too.

Take any nonscalar full F_2 block at frequency j. Since its valuation is smaller than v_m, every frequency in j+<m> has the same additive order as j. All have both eigenvalues theta and eta, and the vanishing/nonvanishing of the cross coefficient is constant on that class.

If t_j=0, the theta eigenvector is a coordinate line. The theta line occupies the same layer for all residues of the same order, since diagonal values theta and eta are rational and Galois invariant. In particular the first vectors at j and m-j lie on the same coordinate line; their nonzero product at m lies on a coordinate line too. This contradicts the unique balanced F_2 line at m.

If t_j!=0, write the normalized first eigenvectors (1,q_l) over the class. For l in j+<m>, both l and m-l belong to that class. Their product in F_2 gives q_l q_(m-l)=w_m. By conjugation, |q_(l+m)|=|w_m|/|q_l|=1/|q_l|. The cycle under addition by m has odd length, so |q_l|=1. Hence this block also has equal diagonals.

Every block is now balanced or scalar, so Fourier inversion implies R=S, contradicting the original assumption. This completes the proof.

## 6. Consequences and limits

When R=S the layers are equitable by regularity, and the involution (x,0)<->(-x,1) is a graph automorphism: it preserves within-layer differences by symmetry, and preserves each cross difference after swapping and negating. Its two-element orbits form the other equitable partition; each orbit meets each layer once. Both partitions have more than one cell since n>=3.

When d<=2, connected regularity makes J an adjacency polynomial (principal spectral projection); the adjacency algebra is span{I,A,J}, or span{I,J} for a complete graph. These spaces are entrywise closed. This proves Liu's conclusion in the stated class.

The theorem requires rational theta, equivalently an entirely integral adjacency spectrum under full Q-polynomiality. The earlier theorem covers p not dividing t with no rationality assumption. Combined, the outstanding odd-prime-power bicirculant lane is p dividing t with irrational theta, necessarily b=theta_2 if R differs from S and d>=3. The proof does not claim that every full Q-polynomial bicirculant has integral spectrum, nor that the original conjecture is settled. Source: Ivy Liu, arXiv:2611.35480v1, Conjecture 1.2; source endpoint and prior evidence are in the dossier. New mathematical argument is self-contained; external priority and independent review remain open.
