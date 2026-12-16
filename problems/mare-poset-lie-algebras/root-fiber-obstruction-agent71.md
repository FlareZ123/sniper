# E8: arbitrary root-fiber cloning cannot give a binary adjoint realization

Agent 71, 2026-12-14. Author-level partial theorem for Mare MO 502047 Q1. This strictly extends the complete-bipartite simple-root clone restriction in [A102 §6](review-agent102.md) and the arbitrary-root *uncloned* coordinate-line obstruction in [A37](root-lattice-obstruction-agent37.md). It is not a proof of unrestricted nonexistence.

## Statement and setup

Use the Euclidean compact-compatible real adjoint model of the split E8 algebra. Its 240 nonzero root vectors x_r are orthonormal, and the zero-weight space is the Euclidean root space with roots of squared length 2. Append arbitrary trivial summands. For each root r, embed its line as a signed normalized all-ones vector on its own nonempty coordinate cell of size n_r (the remaining cell directions are trivial). The zero-weight space may be embedded by an arbitrary real isometry into any remaining physical coordinates. Consider U induced by sum_i a_i e_(beta_i), where the beta_i are arbitrary distinct root directions, a_i are nonzero real numbers, and no pair of directions is opposite. The latter is automatic for binary U that is a poset cover matrix: opposite root directions would give reciprocal nonzero root-to-root entries. All root operators use simply-laced Chevalley normalization. Assume U is binary and Lie(U,U^t) is E8.

**Theorem.** No such U exists. In particular allowing arbitrary, unequal clone multiplicities and arbitrary non-simple root replacements does not repair the weighted adjoint construction. More general orthogonal mixing across root lines or other representations are not covered.

Here and below root-to-root transitions have magnitude one before multiplying by a_i, and the two transitions between +/- beta_i and the zero space use the same vector h_(beta_i), up to signs, of squared norm two. These are the standard adjoint root-string formulas; equivalently use the lattice cocycle model in [A51](proof-agent51.md) and [A89](review-agent89.md). Write c_i=|a_i|>0.

## 1. Binary entries, acute directions, and a negative six-cycle

Every root-to-root edge r -> r+beta_i has constant entry, up to sign, c_i/sqrt(n_r n_(r+beta_i)). Distinct directions have disjoint support on root-line pairs. Since the entry is nonzero and binary,

    n_r n_(r+beta_i) = c_i^2.                                 (1)

The central columns/rows at -beta_i and +beta_i have, up to sign, the same nonzero zero-space vector multiplied by c_i/sqrt(n_(+/- beta_i)). Both vectors are binary and positive scalar multiples of each other (nonnegative, not identically zero), so they coincide. Thus n_(beta_i)=n_(-beta_i). Let b_i be this binary central vector and choose signs s_i so that b_i=(c_i/sqrt(n_(beta_i))) times the image of alpha_i=s_i beta_i. The Gram identity gives

    <b_i,b_j> = c_i c_j <alpha_i,alpha_j> / sqrt(n_(beta_i)n_(beta_j)).  (2)

Consequently any distinct alpha_i,alpha_j have inner product 0 or +1. Let G be their nonorthogonality graph. We prove it is triangle-free.

**Acute-triple lemma.** Any E8 roots a,b,c with all three pairwise inner products +1 have a root d satisfying (d,a)=(d,c)=-1, (d,b)=0. Here is a coordinate proof. Realize E8 as the roots +/-e_i +/-e_j and half-vectors (s_1,...,s_8)/2 with signs of even minus parity. Weyl transitivity permits a=e1+e2. Among integer roots with dot product one with a, the stabilizing swaps of coordinates 1,2 and signed permutations on 3,...,8 (even sign changes) are transitive. All half-roots with dot product one have first two signs +; even sign changes on 3,...,8 take them to the all-plus half-root. Reflect in a half-root whose first two signs are (+,-) and whose remaining signs are + except one -. It fixes a and sends the all-plus half-root to e2+e_j. Thus b may be taken as e1+e3. Now integer roots with dot product one with both a,b are e2+e3 or e1 +/- e_j (j>=4), and half-roots have first three signs +. Even sign changes and permutations on 4,...,8 are transitive within the latter half-roots and the large integer class. The all-plus half-root is reflected to e2+e3 by the half-root with signs (+,-,-,+,+,+,+,+); it is reflected to e1+e4 by the half-root (-,+,+,-,+,+,+,+). Both reflecting roots are perpendicular to a,b. Thus c may be taken as e2+e3. Choose d=-e2+e4. This proves the lemma.

Use the six distinct roots

    r0=d, r1=d+a, r2=d+a-b, r3=d+a-b+c,
    r4=d-b+c, r5=d+c, r6=d.

They are roots by the simply-laced root-string criterion for adding/subtracting a root (or by the displayed coordinate representatives); distinctness follows from linear independence of a,b,c. The edges use a,b,c,a,b,c with signs +,-,+,-,+,-. Let epsilon be the bimultiplicative sign cocycle, so epsilon(x,y)epsilon(y,x)=(-1)^(x,y). In the lattice adjoint model the root-to-root entry for e_a at r->r+a is epsilon(a,r). Along the six undirected edges the product of their signs is

    epsilon(a,d) epsilon(b,r2) epsilon(c,r2)
      epsilon(a,r4) epsilon(b,r4) epsilon(c,d)
    = epsilon(a,-b+c) epsilon(b,a+c) epsilon(c,a-b)
    = (-1)^((a,b)+(a,c)+(b,c)) = -1.

Changing any root-vector sign cancels around this closed cycle. Each generator occurs twice, so independent generator signs also cancel. Replacing a direction by its negative means taking its adjoint, up to overall root-vector normalization sign, and preserves the undirected sign product. Hence the selected acute directions, even if originally oriented differently, cannot all have nonnegative root-to-root blocks. This contradicts binary U. G is triangle-free.

## 2. All magnitudes and all generator cell sizes coincide

The integer span of the beta_i must contain the entire E8 root lattice: all generated Lie words have their weights in that span, since brackets add weights and transposing a root operator negates its root. Therefore there are at least eight directions and their span has rank eight. Also G is connected. If not, the root subalgebras generated by the directions in different components commute (orthogonal distinct simply-laced roots have neither sum nor difference a root). Their nonzero commuting sum cannot be the simple E8 algebra.

The orthogonality graph, the complement of G, is connected as well. If disconnected, every cross-component pair is an edge of G. Triangle-freeness forces exactly two nonempty components and no within-component edge of G. So G=K_(a,b), a+b>=8. The Gram of the signed roots is 2I+A(G), positive semidefinite. The vector constant sqrt(b) on the first part and -sqrt(a) on the second part is an eigenvector of A(G) of eigenvalue -sqrt(ab), forcing ab<=4. But ab>=a+b-1>=7, impossible.

For every pair of orthogonal roots beta_i,beta_j there is a root d with dot product -1 with both. To verify, take the first root as e1+e2. For the other root, the integer cases are +/- (e1-e2), where d is minus the appropriate positive coordinate of the first root plus e3, or support disjoint from {1,2}, where d=-e1 minus one of the signed coordinates of the second root. The half-root case has opposite signs on coordinates 1,2; take d minus the positive one of those two coordinate units and minus a signed coordinate unit matching one of the other half-root signs. Thus d,d+beta_i,d+beta_j,d+beta_i+beta_j are distinct roots. Applying (1) on opposite edges of this square and multiplying gives c_i^4=c_j^4, hence c_i=c_j. Connectivity of the orthogonality graph makes all magnitudes one common c>0.

For nonorthogonal signed roots alpha_i,alpha_j, their difference is a root. The path alpha_i -> alpha_i-alpha_j -> -alpha_j uses the two selected colors with possible reversals. By (1) and equality of magnitudes its endpoint cell sizes agree. Since n_(beta_j)=n_(-beta_j), the sizes at +/- beta_i and +/- beta_j agree. Connectivity of G proves one common size n. Thus (2) reads

    |supp b_i|=2k,   |supp b_i intersect supp b_j|=k on edges, 0 otherwise,
    k=c^2/n>0.

There is an edge, so k is a positive integer. If any vertex has three neighbors, those neighbors are mutually nonadjacent by triangle-freeness. Their three size-k intersections with the center support are disjoint, requiring 3k<=2k, impossible. G is connected of maximum degree two.

## 3. Final rank and lattice contradictions

If G is a path on N vertices, the Gram 2I+A(G) is sign-conjugate to the A_N Cartan matrix, positive definite with determinant N+1 (the determinant recurrence is D_N=2D_(N-1)-D_(N-2)). Since the selected roots span dimension eight, N=8. Their integer span has Gram determinant 9, so has index 3 in the unimodular E8 root lattice. It is not the entire lattice, contrary to Lie generation.

If G is a cycle on N vertices, its Gram eigenvalues are 2+2cos(2pi j/N). Its rank is N for odd N and N-1 for even N, in either case odd. It cannot have rank eight. This completes the proof.

## 4. Verification and scope

[E8Fiber71.lean](E8Fiber71.lean) kernel-checks the scaled integral representative acute cycle, three orthogonal-square representatives, the general mod-2 cocycle parity identity, the elementary complete-bipartite bound and the support-count contradiction. Tested with Lean 4.36.0-rc2: all five declarations compiled; #print axioms reports only propext, Classical.choice, Quot.sound (or subsets), no sorryAx and no native_decide. The Weyl-coordinate reduction, representation/Gram steps, graph connectivity, rank and lattice arguments are analytic. No claim of full Lean formalization or independent verification is made. External priority not established for this companion theorem.

The previously verified Q2/Q3 stay verified; no additional original-problem count. Q1 remains open: general orthogonal mixing of nonzero root lines (including different weight spaces in a common rank), other nontrivial representations and more general nonnegative matrices are not excluded. Independent review requested.
