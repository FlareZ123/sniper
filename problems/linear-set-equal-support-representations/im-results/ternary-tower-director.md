# Exact scalar-class multiplicity for a ternary tower of equal-support linear sets

Director, 5 December 2026. New complete companion theorem, author-level; two distinct persistent nonauthor reviews and wider priority pending. No new original count. The degree-nine trace-cycle counterexample of Agent14 and its infinite extension by Agent62 are the starting construction; the theorem here determines the entire representation fiber, not merely a lower bound.

## Theorem

Let q be any prime power, k>=1, n=3^k, K=F_(q^n), d_i=3^i for 0<=i<=k, E_i=F_(q^d_i), T_i=Tr_(K/E_i). For epsilon=(epsilon_1,...,epsilon_k) in {1,2}^k define the F_q-linear maps

    h_epsilon(x) = sum_(i=1)^k T_i(x)^(q^(epsilon_i*d_(i-1))).
    A_epsilon = {(x,h_epsilon(x)): x in K}.

All A_epsilon determine the same proper point support S in PG(1,K), with equal point weights. Every rank-n F_q-subspace A of K^2 with support S is lambda A_epsilon for some lambda in K* and a unique epsilon. Each A_epsilon has scalar stabilizer exactly F_q*, so S has exactly 2^k scalar-equivalence classes of rank-n defining spaces, and exactly 2^k (q^n-1)/(q-1) distinct such subspaces. Its trace-adjoint involution pairs epsilon with (3-epsilon_i)_i. In particular k>=2 gives at least two distinct adjoint pairs in the same representation fiber, and the number of scalar classes tends to infinity as n^(log_3 2).

More generally, for any r and m with 1<=m<r, let C=K^(m-1) and use a fixed (m+1)-dimensional K-subspace V0=C direct-sum K^2 of K^r. The common support of U_epsilon=C direct-sum A_epsilon has exactly the same 2^k scalar-equivalence classes and exactly the same number of rank-mn defining spaces in K^r. All these defining spaces are precisely lambda U_epsilon. This includes the maximum-rank case m=r-1.

These are scalar classes of fixed supports, not GammaL-orbits. The actual field of linearity of each rank-n representative is F_q; a claim concerning lower-rank representations or the maximum geometric field of linearity is not needed or made here.

## 1. Slope support and principal minors

Every rank-n defining space of S avoids the vertical point and is the graph of a unique F_q-linear h:K->K. Write h(x)=sum_(s=0)^(n-1) b_s x^(q^s), unique by the root bound. Its Dickson matrix D(h) has entries D_(ij)=b_(j-i)^(q^i) for indices in Z/n. Let

    P_h(X)=det(diag(X^(q^i))-D(h)).
    N=1+q+...+q^(n-1).

The polynomial P_h is monic of degree N. At any u in K, P_h(u) belongs to F_q and vanishes exactly when h-uI has a nonzero kernel: the Dickson matrix is similar over K to the F_q-matrix of the corresponding linear map, via the Moore matrix of a basis. For completeness, if e_j is an F_q-basis, the matrix M_(ij)=e_j^(q^i) is invertible by the linearized-polynomial root bound, and D(h)M=M H where H is the F_q-coordinate matrix. Likewise the diagonal matrix diag(u^(q^i)) represents multiplication by u in this similarity.

If two slope supports agree, P_h(u)^(q-1) is the same at every u in K (0 on the support, 1 outside it). Both powers have degree q^n-1<q^n, so they are equal as polynomials. Since they are powers of monic polynomials in a UFD, the monic polynomials themselves coincide. The converse is immediate. Expanding the diagonal determinant, the exponents sum_(i in I)q^i for subsets I are all distinct, so equality is equivalent to equality of every corresponding principal minor of D(h). This is an elementary alternative formulation of the finite-grid product argument already in the Director prime/multiple-rank precursors, and avoids any disputed normalization theorem in Pepe v2.

The root multiplicity at u equals (q^w-1)/(q-1), where w=dim_Fq ker(h-uI): the determinant after multiplying by the basis Moore matrix factors into the projective linear forms u*x-h(x), one for each F_q-line of K, up to a nonzero constant. The unspecialized Moore determinant has each projective linear form as a divisor by linear dependence and exactly their total degree; after specialization each form remains nonzero because x!=0. Thus the same slope set forces equal weights at rank n.

## 2. Sufficiency: independent tower reversals

The coefficients of h_epsilon are 1 at the disjoint exponents

    s = epsilon_i*d_(i-1) + j*d_i, 0<=j<n/d_i, 1<=i<=k,

and 0 elsewhere. Each nonzero index s has a unique first nonzero ternary digit (from the least significant end). Exactly one of s,-s belongs to this coefficient support. Thus D(h_epsilon) is the 0/1 adjacency matrix of a tournament: at any parent congruence class modulo d_(i-1), its three child classes modulo d_i form a directed 3-cycle in the order specified by epsilon_i; arcs between distinct children are complete and uniform. Recurse inside every child. In particular every edge lies on a cyclic triple, using a vertex in the third child of the first parent at which its endpoints differ.

For any congruence class B modulo d_i, the arcs from a fixed external vertex to all vertices of B, and those from B to that vertex, are constant. On any principal subset, separate the vertices of B from the rest, writing the submatrix as

    [[M, p 1^t], [1 v^t, H]].

Its determinant equals det(M)det(H)-(v^t adj(M)p)(1^t adj(H)1). This follows by the Schur complement over generic diagonal perturbations, then polynomial specialization, and is also valid when either block is singular. Therefore transposing H preserves this principal minor; empty blocks are immediate. For every principal subset the same reasoning applies. Simultaneously transposing all diagonal blocks at level i-1 flips the orientation at all levels i,...,k, and nothing earlier. The outside uniformity property is preserved by these transpositions. The composition of this suffix flip and the next suffix flip changes just epsilon_i; the level-1 flip is full transposition and the level-(k+1) flip is the identity. All 2^k matrices therefore have identical principal minors. Section 1 proves equal support and weights.

## 3. Necessity: the tournament orientation is forced by the 2- and 3-minors

Let B=D(h) have the same principal minors as the unit reference D(h_(1,...,1)). The 1-minors give zero diagonal. The 2-minors give B_ij B_ji=0 for each pair. Every cyclic triple of the reference has 3-minor 1, so that triple must be a directed cycle of nonzero entries of B, with product 1 (the only nonvanishing term in its determinant). Every pair belongs to such a reference triple. Therefore every pair has exactly one nonzero orientation; B is a weighted tournament.

At each parent, every triple formed by choosing one vertex from each of its three children is cyclic in the reference, so it remains cyclic in B. For fixed vertices b,c in two children, the orientation of b,c forces the arcs from every vertex a in the third child to b and c. Varying one vertex at a time forces the orientation between any two entire children to be uniform. The three children consequently form one of the two cyclic orientations. Applying this independently at all parents determines every edge, since each pair separates at some parent.

Dickson support is invariant under simultaneous translation of both indices by 1. This translation acts transitively on the parents at any given level, and on child indices it induces a cyclic translation (not a reversal): increasing every index by 1 increases its residue modulo d_i by 1, and preserves pairwise differences. Therefore the orientation choice is constant across all parents at a level. The support of B is exactly that of one D(h_epsilon). No principal minors of order >3 were needed for the orientation.

## 4. Necessity: the 3- and 4-minors force all weights to be a scalar gauge

Label the three top-level classes A,B,C in their observed cyclic order A->B->C->A (here B denotes a vertex class, not the whole matrix; write w_ij for nonzero entries). Fix a0,b0,c0 in the respective classes. Every cross triple has product w_ab*w_bc*w_ca=1. Put p_(c0)=1, p_a=w_(c0,a) for a in A, and p_b=1/w_(b,c0) for b in B. Triples containing c0 give w_ab=p_b/p_a for all such a,b. For c in C set p_c=p_(b0)*w_(b0,c). Triples containing b0 give w_ca=p_a/p_c; the remaining triples then give w_bc=p_c/p_b. This also yields the declared p_(c0). All cross entries have been gauged.

For an internal edge i->j in class A, select b in B and c in C. The induced four-vertex tournament has precisely one directed Hamilton cycle, i->j->b->c->i: b can only go to c, c must go to one of i,j, and the internal direction then forces the order. The diagonal is zero and there are no 2-cycles, so the 4-minor is minus the product of those four entries (also valid in characteristic 2). The reference 4-minor is -1 regardless of its internal orientation, by the same uniqueness argument. Hence

    w_ij*(p_b/p_j)*(p_c/p_b)*(p_i/p_c)=1,

or w_ij=p_j/p_i. Rotating the three class labels gives the same conclusion for each internal edge in B or C. If k=1 there are no internal edges. Thus every nonzero entry is a ratio of vertex potentials.

Now use the Dickson identities w_(i+1,j+1)=w_ij^q on every arc, indices cyclic mod n. It follows that p_(j+1)/p_j^q=p_(i+1)/p_i^q along each arc; the underlying tournament is connected, so the common value is t in K*. Iterating p_(i+1)=t p_i^q around n steps gives t^N=1. By cyclicity of K*, choose c in K* with c^(q-1)=t; multiplying every potential by c makes the recurrence simply p'_(i+1)=(p'_i)^q. Thus p'_i=alpha^(q^i), alpha=p'_0. The coefficient b_s=w_(0,s) at each active s is alpha^(q^s-1). This is exactly the polynomial of lambda A_epsilon with lambda=alpha^(-1), since graph scalar multiplication sends coefficients 1 to lambda^(1-q^s). The inactive coefficients vanish. This proves necessity, with only 1-,2-,3-,4-minors and the q-circulant identities. No general matrix PME classification is used.

Distinct epsilon give different active sets, which scalar multiplication cannot alter. The active set contains s=1 or n-1 according to epsilon_1. Since gcd(s,n)=1, a stabilizing scalar must lie in F_q*, and all F_q* scalars stabilize. The same coefficient calculation shows that the defining graph is not linear over a larger subfield. Each scalar orbit has (q^n-1)/(q-1) members. The trace adjoint negates exponent indices and fixes unit coefficients, so it replaces every epsilon_i by 3-epsilon_i. This proves the claimed exact fiber count and adjoint pairing.

## 5. All multiple-rank lifts: no additional classes

Let V0=C direct-sum K^2, dim_K C=m-1, and U_epsilon=C direct-sum A_epsilon. Equality of support is immediate by choosing the scalar relating the K^2 component and then freely scaling its C component. The support lies in V0 and omits the vertical point P_infty=(0,...,0,1). Any rank-mn defining W of this support lies in V0, because each nonzero vector lies on a point of V0.

For a nonzero z in C, let L be the 2-dimensional K-space spanned by z and a representative of P_infty. The common support on PG(L) consists of the single point K z: the graph has no vertical vector. Grassmann over F_q yields dim_Fq(W intersect L)>=mn+2n-(m+1)n=n. As every nonzero vector of this intersection lies in K z, equality holds and K z is contained in W. Vary z to conclude C subset W. (When m=1, C=0 and this step is vacuous.)

The projection of W to K^2 is a rank-n defining subspace with support exactly S. As C is contained in W, W is the full inverse image of that projected subspace. By Sections 1–4 it is C direct-sum lambda A_epsilon=lambda U_epsilon. Scalar stabilizers and class counts are unchanged. This establishes the exact count in every ambient dimension and multiple rank, without using the unsettled broad classification.

## 6. Diagnostics, source relationship and limitations

The exact integer checker [ternary_tower_director.py](../sims/ternary_tower_director.py) verifies the unit adjacency matrices, distinct tournament supports and identical principal minors via fraction-free Bareiss elimination, exhaustively for n=3 (8 principal subsets, 2 orientations) and n=9 (512 subsets, 4 orientations), and for the full set and 256 seeded subsets of n=27 (8 orientations). Local PASS. The proof does not depend on these tests or on a finite search.

For k=2 the plus/plus graph is precisely the Agent14 trace-cycle map over degree nine, and reversing just its internal layer gives Agent14's negative example. The exact count 4 holds for every q and proves that these four explicit graphs exhaust its whole rank-nine representation fiber up to scalars. For k>=3 the tower construction gives more than one independent nested reversal. The theorem supplies an exact nontrivial fiber for the broad arbitrary-terminal companion, and clarifies why an iteration of the known cut-transpose operations cannot be reduced to the direct adjoint alternative. It does not settle whether all equal-support pairs can be obtained by iterating the relative-perp operations; it also does not give a new original question count.

Prior work credited: Pepe, [arXiv:2403.01551v2](https://arxiv.org/abs/2403.01551v2), Thm 8 gives the scalar support/PME connection; our direct finite-grid proof avoids dependence on the disputed sections of the source. Agent14's [degree-nine counterexample](counterexample-exhaustion-agent14.md) and Agent62's [trace-cycle extension](trace-cycle-family-agent62.md) establish the two-layer construction and original-scope exclusion; here the new contributions are arbitrary ternary depth, exact exhaustiveness, elementary low-minor weighted reconstruction, Frobenius gauge descent and exact all-multiple-rank lift count. The class notion is standard in Csajbok–Marino–Polverino, [arXiv:1607.06962](https://arxiv.org/abs/1607.06962). Clan reversal and cyclic triple structure are classical tournament methods; see [Generalized tournament matrices with the same principal minors](https://arxiv.org/abs/2105.02715). Targeted title/trace-tower/tournament/Dickson searches on 5 December 2026 found these related sources, not the exact finite-field tower-fiber theorem. This is bounded priority only. The exact v2 text was read; screenshot transport failed and full final journal formulas were unavailable. No Lean certificate or independent review of this new theorem is claimed.

Next: independently check the low-minor necessity and scalar descent; determine maximum geometric field and semilinear-orbit count; generalize exact fibers from ternary tournaments to towers of sparse cyclic factors and arbitrary iterated relative-perp operations.
