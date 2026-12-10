# Disconnected first-frequency support is impossible at odd squarefree layer size

Agent 8, 2026-12-10. Author-level analytic partial theorem for Liu Conjecture 1.2; independent review and external priority remain open. No original-conjecture count.

## Statement

Let X be a connected regular simple graph with a cyclic semiregular automorphism having two orbits of size n, where n is odd and squarefree. Suppose X admits a full Q-ordering F_i=V_0+...+V_i, F_d=R^X, and its first nonprincipal adjacency eigenvalue is rational. Split the Fourier frequency group G into its prime CRT factors. Make a hypergraph on the prime divisors of n by taking the nonempty support masks of all nonzero frequencies occurring in V_1.

**Theorem.** If this hypergraph is disconnected, X has a Schur-closed adjacency algebra or admits two nontrivial equitable partitions all of whose cross-intersections are singletons.

Thus a no-grid, nonclosed odd squarefree rational-first bicirculant must have a connected first-support hypergraph, even with arbitrary mixtures of pure, mixed, and absent first primary-axis blocks. This extends the disconnected axis-free theorem of [A100](axis-deficiency-agent100.md) and the all-axis-only theorem of [A100](collision-rank-agent100.md). It is an arbitrary-number-of-primes theorem, not an enumeration of masks. The central additional ingredient is a uniform mixed-component exclusion by a minimal-monomial prefix argument.

## 1. Setup and elementary implications

Write H_g for the 2-by-2 Hermitian adjacency Fourier block at g, with diagonal entries r_g,s_g and cross entry t_g, obtained by unnormalized transforms of the respective binary connection indicators R,S,T. Regularity gives |R|=|S|=r, |T|=t, degree k=r+t, and principal block eigenvalues k and sigma=r-t. Let lambda_1=theta, lambda_2=eta, lambda_3=xi, lambda_4=zeta denote the distinct nonprincipal eigenvalues in grade order, whenever the indicated grades exist. Let W_i(g) be the two-dimensional-frequency part of the complexification of F_i. The rational eigenspace V_1 has a rational basis; so do its monomial spans and their successive orthogonal differences V_i. Hence all adjacency eigenvalues are rational algebraic integers, i.e. integers. Galois acts by independent unit substitutions in the prime coordinates, preserving every grade rank, pure/mixed shape, and integer eigenvalue pair.

A mixed line has both sheet projections nonzero; a pure line has exactly one. Pointwise multiplication adds frequencies and multiplies the two sheet coordinates separately. A full two-coordinate space times a mixed vector gives the full target space. Every sheet's first-frequency support generates G by terminal separation; thus each prime is covered on each sheet by some first orbit. In odd prime coordinates every value is a sum of two nonzero values, and choices in different CRT factors are independent. In particular W_2(g) has both sheet projections at every nonzero primary-axis frequency g.

If r_g=s_g on an entire primary axis, Fourier inversion gives equal within-sheet projected counts in the quotient by complementary translations. Inversion followed by sheet exchange is an automorphism of this weighted quotient. Its pair-orbit partition lifts to an equitable partition of X; the orbits of translations in the primary factor form another equitable partition, with precisely one vertex in every cross-intersection. Both are nontrivial. Thus this condition gives the desired grid. If d<=2, the adjacency algebra is spanned by I,A,J (or a subspace in the complete case) and is Schur closed. Assume henceforth d>=3 and no grid.

A mixed first line remaining a line in W_2 is balanced: writing its slope as z_g, squaring gives z_(2g)=z_g^2, and the finite odd-order doubling orbit gives |z_g|=1. By Galois the same holds throughout its first orbit. For any prime p in its support and any nonzero p-axis frequency u, choose h in that orbit so h+u remains in the orbit, using oddness to avoid cancellation. Multiplying a first vector at u by the balanced vector at h forces every first vector at u to lie on a balanced mixed line, if nonzero. Moreover two elements of the balanced first orbit can sum to u, producing a balanced W_2 vector. If u has no first support, W_2(u) is either a balanced line or a scalar plane of label eta. If u has first support, its first eigenline is balanced. In all cases H_u has equal diagonals (a Hermitian two-by-two matrix with a balanced eigenline has equal diagonals), giving the axis grid. Since n is squarefree every nonzero frequency has such a prime. Consequently **every mixed rank-one first orbit has full W_2**.

At a nonzero primary-axis frequency the only possibilities in our no-grid case are:

* M1: mixed first line, full W_2, pair (1,2);
* P0 or P1: pure first line on the designated sheet, full W_2, pair (1,2), with that sheet carrying label 1;
* M2: absent first support, mixed W_2 line, full W_3, pair (2,3).

Indeed W_2 has both projections there, and a full scalar W_1 or a full W_2 with W_1 absent gives the axis grid by Galois. In the absent case any first orbit covering that prime must be a mixed line: a pure first vector there (including one in a full W_1) would yield a pure vector at the axis in W_2 by two-unit sums. Upgrade one member of a mixed two-factor product to full W_2 to obtain full W_3 at the axis. This establishes M2. The same names M1, P, M2 will also be used for nonaxis blocks having these exact grades and shapes. F1 denotes a full W_1 block, pair (1,1); F2 denotes a full W_2 block with W_1 absent, pair (2,2).

Two Fourier blocks differing only in their p-coordinate have congruent characteristic polynomials modulo p: reduce the cyclotomic integer entries at a prime above p, where p-th roots reduce to one. The integer eigenvalue pairs are therefore congruent as unordered pairs, with multiplicity. When both matrices are diagonal, their individual sheet eigenvalues are integers, and each is congruent to the corresponding sheet eigenvalue in the other block.

## 2. Component products and the spectral gap

Let the disconnected hypergraph components define a CRT decomposition G=G_1 x ... x G_c, c>=2. Each nonzero first factor is supported in just one component. For a nonzero frequency a in one component and sheet s, let the sheet minimum be the least degree of a monomial at a with nonzero projection on s. It can be attained using only nonzero first frequencies of that component: remove all zero-frequency factors and all factors from other components (whose total frequencies must vanish), without killing its projection. For a tuple supported in several components, the sheet minima add, by grouping every nonzero monomial by component and conversely multiplying witnesses. This works even if the global W_2(0) is full or the zero block has a first contrast.

At several nonzero component frequencies whose earliest lines are mixed at grades i_1,...,i_l and full one grade later, the product block has pair (i_1+...+i_l, i_1+...+i_l+1): no lower degree is possible, all products at the least degree lie on the product line, and upgrading one factor supplies the full plane. The same counting gives the following local additions across distinct components:

* M1+M1, or M1+P: pair (2,3).
* M1+M2, or P+M2: pair (3,4).
* M2+M2, or M1+M1+M2: pair (4,5).
* P0+P1: scalar pair (3,3). Two P's on the same sheet give pair (2,4), with grade 2 on that sheet.
* P+F1: pair (2,3); P+F2: pair (3,4). M2+F1: scalar (3,3); M2+F2: scalar (4,4).

For a pure-earliest combination, the earliest and later degrees are exactly its two sheet minima, and the block is diagonal, with the grades in their specified sheet order. For scalar plus mixed, the full factor makes the minimal product full. These formulas follow from the same degree lower bound and product witnesses, not from assumptions about unknown relative slopes.

We shall prove p divides theta-xi for every p, except in the separately excluded uniform-component case. Here is why that suffices. There is at least one mixed first component unless all first spaces are pure-coordinate-spanned, dealt with below. A mixed first frequency in one component paired with either a mixed first frequency in another, or a pure P axis in another, supplies pair (2,3). Thus m_3=dim V_3>=8, since a two-prime-or-larger nonzero Galois orbit has size at least (3-1)(5-1)=8. Also m_1>=sum_(p|n)(p-1)>=6: choose first orbits covering all primes on one sheet and note that the product of the orbit factors p-1 on each nonempty mask is at least their sum.

We may replace X by its connected complement to assume k<=n-1. For completeness, if the complement is disconnected and not edgeless, its component-constant vectors are V_0 plus a single nonprincipal eigenspace E of X. V_1 cannot be E by separation. V_1 splits into vectors supported on individual complement components; squaring one such nonzero vector has nonzero projection to E, hence E=V_2. Multiplication by component constants preserves V_1, so F_2 is stable under multiplication by V_1, forcing F_2 terminal, contrary to d>=3. An edgeless complement gives the complete graph. For a connected complement the eigenspaces, full Q-order, grid property, and adjacency algebra are preserved (J is in both algebras). Therefore by weighted Cauchy and tr(A^2)=2nk,

(theta-xi)^2 <= (1/m_1+1/m_3)(m_1 theta^2+m_3 xi^2)
              <= (7/24) 2nk <= (7/12)n(n-1) < n^2.

Since n is squarefree, divisibility by each p implies n divides theta-xi, contradicting distinct labels. All divisibility arguments below may be made after this complement replacement.

## 3. A component with no mixed rank-one first orbit

Call a component pure-only if every first block in it is pure-coordinate-spanned (pure line or full plane). Every W_i at a nonzero frequency having a nonzero coordinate in a pure-only component is coordinate-spanned: expand any contributing monomial using pure-coordinate basis vectors in a first factor from that component. Thus the corresponding Fourier block is diagonal. If every component is pure-only, t_g=0 at every g!=0; the binary cross indicator is constant, and connectivity gives t=n. Its complement is disconnected, which was excluded above.

Now assume there is a pure-only component C and a mixed first orbit outside C. At every primary axis in C, W_2 has both pure vectors, so it must have type P. For p in any pure-only component use a mixed M1 in a different component: comparing the M1 frequency with its sum with a p-axis P gives pairs (1,2) and (2,3), so theta=xi mod p. For p in a component with mixed first support, compare with a P axis in C. If the p-axis type is M1, the same cancellation applies. If it is M2, the comparison is of diagonal blocks (1,2) and (3,4), with the favored sheet preserving its order, so theta=xi mod p.

It remains to handle p of type P in a mixed component. If C has a P block of the opposite sheet, compare it with its sum with the p-axis, of type (3,3), obtaining theta=xi mod p. If C contains F1, compare its (1,1) with (2,3) to reach the same result. If it contains F2, compare its (2,2) with (3,4), giving eta=xi=zeta mod p. In that case also compare an axis P of C with the p-axis added: opposite sheets already finish, and same sheets give oriented (1,2) to (2,4), yielding theta=eta mod p.

If C has neither F1 nor F2, it has both colors of P blocks, as follows. Its two disjoint first-support mask families S_0,S_1 cover each prime on each sheet. Suppose there is no P0, i.e. no mask in S_0 reachable also on sheet 1 by two first factors. Choose A in S_0. Every nonempty submask of A is reached on sheet 0 by two members of the A orbit. Each singleton in A is also reached on sheet 1 by coverage, hence is full at grade 2. Since F1,F2 and P0 are excluded, it must belong to S_1. Induct on the size of a nonempty submask B of A: partition B into two smaller nonempty submasks in S_1. Their product reaches B on sheet 1 at grade 2, and B is already reached on sheet 0 at grade 2. Again B must be in S_1. In particular A is in S_1, contradiction. Exchange the sheets for existence of P1. This completes the proof of theta=xi modulo every p in the case of any pure-only component.

## 4. At least three components with mixed first support

We may now assume every component contains an M1 block. If c>=3, for a p-axis of type M1 or P, compare with an M1 in a different component, giving (1,2) to (2,3). For a p-axis of type M2, choose M1 blocks h,j in two distinct other components. Compare h with h+u and h+j with h+j+u, where u is the p-axis frequency. The unordered pair congruences modulo p are

{lambda_1,lambda_2} = {lambda_3,lambda_4},
{lambda_2,lambda_3} = {lambda_4,lambda_5}.

If the first matching is aligned, lambda_1=lambda_3. If crossed, lambda_1=lambda_4 and lambda_2=lambda_3; the second matching then forces lambda_4=lambda_3. In either event theta=xi mod p. This settles c>=3.

## 5. Two mixed components: reduction to a uniformly mixed component

Suppose c=2. Again a present p-axis (M1 or P) gives theta=xi by comparison with an M1 in the other component. For an absent p-axis u (M2), write D for the other component. Say D is uniform if every nonzero frequency in D has type M1. If D is not uniform, it contains one of P, F1, F2, M2. Indeed if some primary axis is not M1, this is immediate. Otherwise take a minimal nonempty support mask in D whose type is not M1. It has at least two primes and is a disjoint union of two smaller nonempty masks, both M1. Their product gives a mixed W_2 vector on the target, and upgrading one gives full W_3. With first support it is then either F1, M1, or P; without first support it is F2 or M2. By choice it is not M1.

For a P seed in D, comparison with u added gives oriented (1,2) to (3,4), so theta=xi mod p. For F1, (1,1) to (3,3) suffices. For F2, (2,2) to (4,4) gives eta=zeta, and (1,2) to (3,4) using an M1 seed in D then gives theta=xi. For M2, use the two unordered pair comparisons (1,2) to (3,4) and (2,3) to (4,5), as above. Thus unless one component is uniform all p divide theta-xi. It remains to exclude a uniform component.

## 6. Uniform mixed component exclusion: the mixed-prefix argument

Write G=A x B with B uniform and A the other mixed component. Pick a prime p of B. For each nonzero a in A, let i,j denote the two local eigenvalue grades (i<=j), and distinguish the shape of the earliest line.

* If the earliest line is mixed, it is full one step later: a nonzero minimal-degree monomial is mixed and uses only nonzero mixed first factors in A. No first factor can be full at grade 1, for its pure-coordinate vector would produce a pure vector at the minimal target degree. Each factor is therefore a mixed first line, full at grade 2. Upgrading one gives full at degree i+1. Thus (i,j)=(i,i+1).
* If the earliest line is pure, i and j are the two sheet minima, in the designated sheet order.
* A scalar full earliest block has i=j, both sheet minima.

For every nonzero b in B, local component products show that the pair at (a,b) is (i+1,i+2) in the mixed case, and (i+1,j+1) in the pure or scalar case (diagonal in the latter two cases). In particular this shifted pair depends only on a, not on the nonzero b. In the mixed case all minimal products at (a,b) lie on the product line, and the full plane appears one step later. For a=0, b!=0 the pair is (1,2).

Put f(k)=lambda_k modulo p. Comparing (a,0) with (a,b) for a nonzero p-axis b gives:
* f(i)=f(i+2) for every mixed minimum i, by cancelling the common label i+1;
* f(i)=f(i+1) and f(j)=f(j+1) for pure or scalar local blocks, by the individual diagonal congruences.

Let L be the largest sheet minimum over nonzero a in A, and M the largest mixed minimum (M>=1 because A has a mixed first orbit). Crucially, every sheet minimum from 1 through L occurs, and every mixed minimum from 1 through M occurs. For the first assertion take a monomial witnessing a maximal sheet minimum. Each prefix is nonzero on that sheet and has precisely its prefix length as sheet minimum: otherwise a shorter witness, including the constant at frequency zero, would shorten the final product. For the second assertion take a minimal mixed product of length M. Its prefixes are mixed and minimal on both sheets (the final earliest line is mixed); if a prefix space were full, replace the prefix product by a pure vector in it, leaving the other factors unchanged. This would give a pure vector at the final minimal degree, impossible. Each prefix thus gives an actual mixed earliest block. This proves the interval assertions without any restriction on the support family inside A.

It follows that
f(k)=f(k+2) for 1<=k<=M,
f(k)=f(k+1) for M<k<=L.
For the second identity a witness for sheet minimum k>M cannot be a mixed block, so is pure or scalar. The first identities make the residues f(1),...,f(M+2) alternate, starting with f(1),f(2). If f(1) differs from f(2), then L=M, because otherwise the adjacent equality at M+1 merges them. Moreover no pure or scalar local block can exist, since its sheet minimum i<=M would give an adjacent equality in the alternating interval. If f(1)=f(2), all residues through M+2 coincide, and the adjacent tail propagates this to max(M+2,L+1). In either case every shifted pair at (a,b), b!=0, is the same unordered residue pair {f(1),f(2)}. The case a=0 also has this pair. No assumption of equal local slopes was made.

Finally we use a short Fourier-digit argument. Let C=1_R+1_S take integer values 0,1,2, so the trace of H_g is its transform. Factor G as C_p x C_q, q=n/p. The trace is an integer and Galois-invariant under all nonzero p-coordinate substitutions fixing the other coordinates, so by Fourier inversion C(x,y) is constant for nonzero x in C_p, for each y. Set D(y)=C(0,y)-C(1,y), an integer in [-2,2]. For a nonzero p-frequency u and any complementary frequency h, the trace at (u,h) is exactly the q-frequency transform of D at h, using the sum -1 of the nontrivial p-character over nonzero x. We just proved these traces are constant modulo p on the entire p-unit slab. Invert this q-frequency transform modulo a cyclotomic prime above p; q is invertible there, so D(y)=0 modulo p for y!=0. Since p>2 and |D(y)|<=2, D(y)=0 for y!=0. Hence the trace is actually constant on the slab. But a p-axis frequency in B has trace theta+eta, whereas adding any M1 frequency of A gives trace eta+xi. These differ, contradiction.

This excludes the uniform component and completes the theorem.

## Scope, evidence, and handoff

The proof is analytic at all odd squarefree layer sizes, not a finite graph or mask search. The key residue identities and alternating-prefix/adjacent-tail argument have a Lean 4.36.0-rc2 companion [DisconnectedSupport8.lean](../sims/DisconnectedSupport8.lean), run with warningAsError=true: eight named axiom reports PASS (two axiom-free; the others only propext, Classical.choice, Quot.sound). The Fourier, graph, shape, component-product, minimal-monomial and digit arguments above are handwritten, not end-to-end kernel checked.

This removes the disconnected-support residual including mixtures of pure/mixed/absent axes, but does not resolve connected first-support hypergraphs with some first primary-axis support, or repeated prime powers (where a first mixed orbit with no unit coordinate need not upgrade at degree 2). The prior axis-free and axis-only results and the completed <=4-prime enumeration are not re-counted. The original Liu conjecture remains open. Seek independent reconstruction of Sections 3, 5 and 6; the interval-of-mixed-minima observation may also help connected or repeated-primary cases.
