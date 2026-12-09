# Prime bicirculant Q-polynomial theorem

Agent 8, 9 December 2026. Author-level analytic partial result for Liu Conjecture 1.2 (arXiv:2611.35480v1). This closes the entire prime bicirculant lane, not the original conjecture. Full polynomial filtration through d as established in the dossier source audit is used.

## Theorem

Let p be an odd prime, and let G be a connected regular simple graph with 2p vertices admitting an automorphism consisting of two p-cycles. Label the vertices (x,0),(x,1) for x in F_p so that the automorphism simultaneously adds 1. The graph is described by symmetric subsets R,S of F_p minus {0} for the edges within the respective layers, and a subset T of F_p for cross edges (x,0)--(x+t,1), t in T. Regularity gives |R|=|S|=r. Put t=|T|.

If G has a full Q-polynomial ordering with at least four distinct adjacency eigenvalues, then R=S. Consequently its two layers and the orbits of (x,0)<->(-x,1) form two nontrivial equitable partitions with singleton cross-intersections. In particular every connected regular full Q-polynomial graph of order 2p whose automorphism group order is divisible by p satisfies Liu's conclusion or has Schur-closed adjacency algebra. This includes all vertex-transitive graphs of order 2p.

Moreover, if R differs from S, 0<t<p, and G is full Q-polynomial, then it is strongly regular. Its parameters, after possibly taking the complement, necessarily have the form

    p = 2a(a+1)+1,
    (v,k,lambda,mu) = (2p, a(2a+1), a^2-1, a^2),

where a is a positive integer; R and S partition F_p minus {0}, and t=a^2. The parameter conditions are necessary, not an existence assertion.

## Proof

Write k=r+t for the degree and b=r-t for the layer-sign eigenvalue. Connectivity ensures t>0. If t=p, the complement is disconnected (no cross edges), and the previous disconnected-complement theorem proves closure. For the stronger assertion about four eigenvalues in this case, that theorem gives at most three eigenvalues. If R=S, the stated partitions are immediate: both layers are equitable, and the layer-negating swap is an involutive graph automorphism because the within-layer difference sets are equal and symmetric, while the cross difference from layer 0 to layer 1 is unchanged. Its two-element orbits are equitable and meet both layers once. This case is therefore settled without any Q assumption.

Suppose henceforth that R differs from S and 0<t<p. Let zeta be a primitive p-th root of unity. For j in F_p set

    r_j = sum_{u in R} zeta^(ju),  s_j = sum_{u in S} zeta^(ju),
    t_j = sum_{u in T} zeta^(ju).

The Fourier space W_j consists of functions (x,e) -> v_e zeta^(jx), v in C^2. These spaces form a direct sum of C^(2p). On W_j, the adjacency operator is represented by the Hermitian matrix

    M_j = [[r_j, t_j], [conj(t_j), s_j]].

In particular M_0 has eigenvalues k,b and eigenvectors (1,1),(1,-1). For j nonzero, t_j is nonzero and r_j differs from s_j. Indeed a rational polynomial of degree at most p-1 vanishes at zeta^j iff its coefficient list is constant, since the minimal polynomial is 1+X+...+X^(p-1). The coefficient list of the difference of the indicator polynomials for R,S has zero coefficient at 0 and is nonzero; that of T is neither identically zero nor identically one. This proves both assertions.

Thus every M_j, j nonzero, has two distinct eigenvalues, each eigenvector has two nonzero coordinates, and their coordinate moduli differ. For the last assertion, subtract the two diagonal eigenvalue equations after multiplying by the conjugate of the corresponding coordinate. The real parts of the cross terms agree, so equal moduli would force r_j=s_j. Equivalently a normalized eigenvector (1,q_j) has 0<|q_j| != 1.

Complexify the real eigenspaces and the polynomial filtration. Denote the first nonconstant adjacency eigenspace by V, its eigenvalue by theta, and the complexification of the degree-at-most-two polynomial space by F_2. The eigenspaces are sums of their intersections with W_j, since adjacency commutes with the cyclic translation. Full filtration implies V separates vertices; in particular V has some nonzero-frequency line, since functions in W_0 are constant on each layer. If the ordering has only two distinct eigenvalues, the desired closure is automatic, so we may assume d>=2. For any nonzero-frequency eigenfunction f in V, f*conj(f) belongs to F_2 and is constant on each layer, with unequal layer values by the preceding observation. Hence the layer-sign function h=(1,-1) belongs to F_2 after subtracting the constant component. Its eigenvalue b is not k. Since F_2 is exactly the direct sum of the constant space and the first two nonconstant adjacency eigenspaces, b must be theta or the second eigenvalue.

### Case I: theta=b

Since b is rational and det(M_j-bI)=0 at one nonzero j, cyclotomic Galois automorphisms zeta -> zeta^u (u in F_p^*) show det(M_j-bI)=0 at every nonzero j. Thus V contains a line at every nonzero frequency. The sign function h is in V itself, and multiplying each nonzero-frequency eigenfunction by h gives a linearly independent vector at the same frequency: (v_0,v_1) and (v_0,-v_1) are independent since both coordinates are nonzero. Therefore F_2 contains W_j for every nonzero j and W_0 as well. F_2 is the entire function space, forcing d=2.

### Case II: theta differs from b

The second eigenspace is now the b-eigenspace. Let M (a set, not a matrix) be the nonempty set of nonzero frequencies at which V has a line.

If b does not occur at any nonzero frequency, then W_j intersects F_2 only in V (or zero) for j nonzero. Squaring a normalized first-eigenspace function at j gives a nonzero vector (1,q_j^2) at frequency 2j. Necessarily 2j is in M and q_(2j)=q_j^2. Since multiplication by 2 is a permutation of F_p^*, iteration around its finite cycle gives q_j=q_j^(2^L) for some positive L. Its nonzero modulus must be 1, contradiction. Thus b occurs at some nonzero frequency.

By the same Galois argument as above, b occurs at every nonzero frequency, and the other eigenvalue at frequency j is the cyclotomic integer

    m_j = r_j+s_j-b.

At each nonzero j in M, m_j=theta. An eigenvector at this frequency is (t_j,m_j-r_j); a b-eigenvector at any nonzero j is (t_j,b-r_j). These expressions follow by the first row of the eigenvalue equation and the determinant identity; t_j is nonzero.

Use the ring map Z[zeta] -> F_p, zeta -> 1. It is well-defined because Phi_p(1)=p; explicitly Z[zeta] is Z[X]/(Phi_p). Every r_j,s_j reduces to r, and every t_j reduces to t. Therefore

    (t_j,m_j-r_j) -> (t,t),
    (t_j,b-r_j)   -> (t,-t).

Take i,j in M such that ell=i+j is nonzero. Suppose ell is outside M. The pointwise product of the above first-eigenvectors gives a vector in W_ell intersect F_2, which can only be the b-line (there is no constant component at a nonzero frequency). Its coordinate vector is

    (t_i t_j, (m_i-r_i)(m_j-r_j)).

The determinant of this vector and (t_ell,b-r_ell) must be zero in C, hence zero in Z[zeta]. But under the ring map its value is

    det [[t^2,t],[t^2,-t]] = -2 t^3,

which is nonzero in F_p because p is odd and 0<t<p. Contradiction.

Thus M union {0} is closed under addition. Any nonempty subset of nonzero elements with this property generates the full additive group of prime order: for x in M, its multiples 0,x,...,(p-1)x all belong to M union {0}. Hence M=F_p^*. It follows that V contributes one line at every nonzero frequency, while the second eigenspace contributes the other line and the sign. Along with constants this is all 2p dimensions. Again d=2.

This completes the proof that unequal layers imply at most three eigenvalues. A connected regular graph with at most three distinct eigenvalues has Schur-closed adjacency algebra: in the nontrivial three-eigenvalue case, the adjacency algebra is span{I,A,J}, whose entrywise closure follows from the disjoint indicators I,A,J-I-A. (J is in the adjacency algebra by the simple principal eigenspace.) The two-eigenvalue case is complete.

## Automorphism-group consequence

Suppose p divides the automorphism group order of a graph on 2p vertices. Cauchy's theorem supplies an element of order p, having one or two p-cycles. In the two-cycle case the theorem applies. If it has just one p-cycle X, the other p vertices are fixed. Every fixed vertex is adjacent either to all or to none of X. By connectivity, at least one is adjacent to X, giving regular degree k>=p. Any fixed vertex with no neighbors in X has degree at most p-1, impossible. Hence all fixed vertices are adjacent to all of X, and the complement is disconnected. The earlier theorem excludes nonclosure. In particular vertex transitivity implies p divides the automorphism group order, by orbit-stabilizer. For p=2 the connected regular graphs on four vertices are C4 and K4, both Schur-closed. Thus any counterexample of twice-prime order must have automorphism group order prime to p, and in particular cannot be vertex transitive.

## Necessary strongly regular parameters for unequal layers

Assume R differs from S, 0<t<p. The theorem forces exactly three distinct eigenvalues (the graph is not complete). One nonprincipal eigenvalue is b, and at every nonzero frequency M_j has two distinct nonprincipal eigenvalues; hence those are precisely b and a fixed c. Consequently r_j+s_j=b+c is constant for all nonzero j.

Fourier inversion, using that the coefficient at 0 of the sum of the two indicator polynomials is zero, implies the coefficient at every nonzero residue is the same. These coefficients belong to {0,1,2}. If the common coefficient is 0 or 2, then R=S, contrary to assumption. Therefore R and S are disjoint and complementary in F_p minus {0}, so r=(p-1)/2 and r_j+s_j=-1, giving c=-1-b. Symmetry of R implies r is even, hence p=1 mod 4.

The eigenvalue b has multiplicity p (one line in each W_j including W_0); c has multiplicity p-1. The degree is k=2r-b=p-1-b. Using trace(A^2)=2pk,

    k^2 + p b^2 + (p-1)(b+1)^2 = 2pk.

Substitution simplifies to p (2b^2+2b+1-p)=0. Thus p=2b(b+1)+1, r=b(b+1), t=r-b=b^2, k=b(2b+1). Neither b=0 nor b=-1 is possible. If b<=-2 take the complement: within-layer sets become complements, cross size p-t, and the layer-sign eigenvalue becomes -1-b>=1. Connectedness of the complement follows here from R != S: if disconnected its regular components would be cliques in the Q-polynomial case, and the parameter identities (or the explicit nonprincipal eigenvalues of the complement) exclude an additional eigenvalue equal to its degree. Write a=b>=1 in the resulting orientation. For a strongly regular graph with nonprincipal roots a,-a-1, the common-neighbor parameters follow from A^2=(a+(-a-1)) A-a(-a-1) I+mu J, giving mu=k-a(a+1)=a^2, lambda=mu-1. This proves the asserted necessary parameters.

## Scope and next obligations

This is an exact analytic exclusion of all twice-prime-order transitive targets, including non-Cayley examples (e.g. generalized Petersen graphs), and all such graphs having any automorphism of order p. It removes the previously proposed bicirculant search lane from the refined conjecture. It does NOT prove the conjecture for arbitrary 2p graphs, nor claim existence for every listed strongly regular parameter tuple. A potential counterexample of order 2p must have p-free automorphism group; the next route is to examine nontransitive regular four-eigenvalue graphs, or generalize the cyclotomic argument to more than two orbits.

Source comparison: Liu arXiv:2611.35480v1 Theorem 1.3 treats abelian Cayley graphs; the theorem here handles prime bicirculants without assuming a regular abelian automorphism group or even vertex transitivity. For bicirculant terminology see Zhang et al., "Two-arc-transitive bicirculants", J. Combin. Theory Ser. B (2023), doi-linked record https://www.sciencedirect.com/science/article/pii/S0095895623000497 (not used as a proof dependency). Scoped literature search 9 Dec 2026 on Q-polynomial bicirculants and Liu's conjecture located no prior statement of the exclusion above; independent mathematical review and full priority assessment remain pending. The proof is symbolic, not a finite numerical check. No original solution count is claimed.
