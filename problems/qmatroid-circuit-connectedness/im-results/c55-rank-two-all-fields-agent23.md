# C55 in rank or corank at most two over arbitrary fields (A23)

**Theorem.** For a q-matroid of rank <=2 or corank <=2 over an arbitrary field, with any involutive anti-isomorphism perp of the subspace lattice, suppose that no circuit and cocircuit intersect in dimension one (N). Then the circuit relation of Ceria–Jurrius Definition 50 is transitive, in both M and M*. This strengthens the finite-field theorem in [the earlier A23 manuscript](c55-low-rank-sparse-paving-agent23.md). No independent review yet; general C55 remains open.

The source explicitly allows arbitrary fields (Section 2) and arbitrary involutive lattice anti-isomorphisms (Definition 5), DOI https://doi.org/10.1007/s10801-023-01283-x. We use only lattice dimension identities and rank axioms, so no finite-field counting or representability is required.

## 1. Reduction to a uniform-dimensional spread

Rank zero/one and the rank-two case with a nonzero loop space were handled by the earlier proof, which uses only linear independence, complements, adding loop vectors and rank axioms in these cases. No cardinality argument occurs there; it applies over arbitrary fields and arbitrary perp. In particular with loops in rank two, N forces the loop quotient to be free and circuits and cocircuits are all lines. In rank one N forces either the uniform loopless case or a free one-dimensional loop quotient. In either case both relations are transitive.

Suppose M is loopless of rank two. Its rank-one flats B partition the nonzero vectors: every line has rank one and lies in its unique closure, distinct rank-one flats meet in zero. They are exactly the hyperplane flats, and B^perp is a cocircuit. If every block is a line then M is uniform. Otherwise choose a block B of dimension d>=2.

Put rho(A,B)=dim A-dim(A intersect B^perp). By involution and the dimension formula this is symmetric in A,B. For any block A with dimension >=2, every plane in A is a circuit, hence N implies A intersect B^perp is either zero or all A for every block B. Equivalently rho(A,B) is zero or dim A. If both blocks have dimension >=2 and rho is nonzero, they have equal dimension.

No block A can be a line: choose a vector x outside the union of the two proper subspaces A^perp and B^perp (two proper subspaces never cover a vector space, even over F2). Its block E satisfies rho(E,B)>0, and by symmetry dim E>=rho(B,E)=d>=2. But rho(E,A)>0 would force rho(E,A)=dim E>dim A, impossible. For any A, now also of dimension >=2, choose x outside A^perp union B^perp; its block E pairs nontrivially with both, so dim A=dim E=d. Thus the blocks form a d-spread, d>=2.

## 2. A closed-subspace geometry without counting

Call a subspace closed in the spread sense if it is a union of full blocks and zero. Intersections of closed subspaces are closed. For each block B, B^perp is closed, since each block A either is contained in B^perp or has zero intersection with it, as just proved. For any closed S, S is the sum of its blocks, so S^perp is the intersection of their orthogonal complements and is closed. (Finite dimension allows a finite subfamily spanning S.) Consequently sums of closed subspaces are closed, by applying perp to intersections of complements.

A block not contained in a closed subspace meets it in zero. Starting from zero and adjoining blocks until the given closed subspace is spanned, dimensions increase by d each time. Hence every closed subspace has dimension a multiple of d, and any closed S has a closed complement W in V by the same greedy procedure. In particular n=dim V is a multiple of d. Every closed subspace T of dimension n-d is a cocircuit: T^perp is closed of dimension d, so is one block. More generally, if S is closed and T<=S is closed of codimension d in S, choose a closed complement W to S; D=T+W is a cocircuit and D intersect S=T.

## 3. No three-dimensional circuits

Assume a 3-space C is a circuit. Since every plane within a block is dependent, C meets each block in dimension at most one. Choose a basis x,y,z of C and denote their blocks X,Y,Z. They are distinct. The closed space S=X+Y has dimension 2d.

If z lies in S, then C<=S. Choose a cocircuit D with D intersect S=X using the complement construction. Its intersection with C is exactly the line of x, contradiction.

Otherwise Z meets S in zero, and S'=X+Y+Z is closed of dimension 3d. In Y+Z choose w in Z outside the line of z (possible since d>=2), and let E be the block of y+w. The closedness of Y+Z implies E<=Y+Z. It is distinct from Y and Z, hence disjoint from both. Projection to Y identifies E with the graph of a linear map f:Y->Z satisfying f(y)=w. Thus E meets U=span(y,z) trivially: a nonzero alpha*y+beta*z in E would have alpha nonzero and imply f(y)=(beta/alpha)z, contrary to w's choice. Let T=X+E, closed of dimension 2d in S'. Choose a cocircuit D with D intersect S'=T. Since C=span(x) direct-sum U, and X is disjoint from Y+Z, C intersect D=span(x), contradiction.

There are no 3-circuits. Since rank is two, every circuit has dimension at most three, and looplessness excludes one-dimensional circuits. The circuits therefore are exactly the 2-spaces within the blocks. Distinct points are in a common circuit precisely when their blocks agree. This is transitive.

## 4. Dual and a stronger dimension consequence

The spread-closed geometry also implies n=2d in the nonuniform loopless rank-two case. If n>=3d, choose three independent blocks X,Y,Z by the greedy procedure and nonzero x,y,z in them. C=span(x,y,z) meets every block in dimension <=1: any 2-space in C meets span(x,y) nontrivially, so its containing block would lie in X+Y (which is closed), forcing that plane to be span(x,y), impossible because x,y have distinct blocks. Thus every plane in C is independent, so C is a 3-circuit, contradiction. Since at least two blocks exist, n=2d. Every block complement is then a closed d-space, hence a block; the cocircuits are exactly the blocks. Their point relation is also the block partition, proving transitivity on the dual side even when its rank exceeds two.

When rank or corank <=2, apply the above to M or M*: N is invariant under duality, and the theorem gives both sides. Over finite fields the earlier counting argument further forces d=2, n=4. This proof deliberately does not assert that restriction for infinite fields. Uniform/free-loop cases were already addressed.

## Status

Analytic proof; the earlier [Lean relational partition core](../sims/QConn55Core23.lean) and [polarity dimension core](../sims/QConnPaving23.lean) verify the numerical/relational steps only. Independent review requested; no complete C55 disproof/proof or verified-count increment.
