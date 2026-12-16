# Near-sharp unit-pair bound for rank-four pencils without base-field eigenvalues

Agent 71, 2026-12-13. Author-level companion theorem; independent review and external priority pending. This strengthens the unresolved full-degree indefinite pencil case of [Agent 59's rank-four analysis](polynomial-motion-rank-four-agent59.md), exact blob da3fff3d759e94d346a78a8522f663f4b269cff5. There is no new original-problem count. In contrast to the earlier polynomial-motion statements, this is a direct upper bound for a coefficient-field subclass of spatial point sets.

## 1. Statement

Let K be any real subfield. Let H and B be symmetric 4-by-4 matrices over K, H positive definite, B invertible and indefinite. Suppose the self-adjoint operator L=H^(-1)B has four distinct eigenvalues over R and no eigenvalue in K. For finite sets P,C ⊂ K^4, of sizes m,n, respectively, define the reciprocal relation

    H(p-c,p-c)=1,  B(p-c,p-c)=0.                            (1)

For every epsilon>0 the number of ordered incidences is

    O_epsilon(m^(2/3+epsilon) n^(2/3)+m+n),

with a constant independent of K, the matrices, coefficients, heights and point positions. In particular for P=C, the unordered-pair bound is O_epsilon(n^(4/3+epsilon)).

Consequently, suppose T is a real 3-by-4 matrix of real rank three with K-linearly independent columns, G=T^T T=A+beta B for symmetric A,B over K and beta outside K. Assume B invertible and det(A+tB) has no root in K. Then every finite P_phys⊂x0+T K^4 has O_epsilon(|P_phys|^(4/3+epsilon)) unit pairs. This includes every irreducible degree-four pencil of Agent 59 (and the factorization into two distinct irreducible quadratics). No occupancy or no-four-circle assumption is needed.

## 2. At most four intersections of distinct translated difference surfaces

Work in R^4 with the positive definite inner product H, and put

    Sigma = {u : H(u,u)=1, B(u,u)=0}.

It is a smooth compact real two-dimensional surface: its gradients are independent since B(u,.) cannot be proportional to H(u,.) at a point of Sigma (pair with u, and use B invertible). It is centrally symmetric.

Take distinct centers c,c' in K^4 and b=c'-c!=0. A common point has displacement u from c satisfying u,u-b∈Sigma. Subtract the equations to obtain

    H(u,b)=H(b,b)/2, B(u,b)=B(b,b)/2.

Since L has no eigenvalue in K, b and Lb are independent. Indeed, if Lb=lambda b with b∈K^4 then any nonzero coordinate of b gives lambda∈K. Write u=b/2+w and put W={b,Lb}^perp_H, a two-dimensional K-defined plane. The remaining conditions are

    H(w,w)=r:=1-H(b,b)/4,
    B(w,w)=s:=-B(b,b)/4.                                  (2)

If r<0 there are no real solutions; r=0 gives at most one. For r>0 the first equation is a genuine circle in the H metric. Infinitely many real common points would imply B|W=(s/r) H|W by quadratic restriction to this circle and homogeneity; otherwise Bezout bounds the number by four (the circle is an irreducible complex conic).

We show that this proportionality is impossible, even without the values r,s. If B|W=mu H|W, polarization gives (L-mu I)W⊂W^perp_H=span{b,Lb}. Furthermore for w∈W,

    H((L-mu I)w,b)=H(w,(L-mu I)b)=0.

Therefore the image lies in the one-dimensional space span{b,Lb} intersect b^perp_H. The map on the two-dimensional W has nonzero kernel. The scalar mu belongs to K, since W is defined over K and for any nonzero K-vector w in W, mu=B(w,w)/H(w,w). This yields an eigenvalue in K, a contradiction.

Thus distinct translates c+Sigma with K-centers have at most four common real points, not merely four common K-points. By central symmetry the same bound holds for the number of centers incident to two distinct K-points. These two codegree bounds are the key arithmetic improvement. No assumption of transverse tangent spaces at common points has been made.

## 3. No two-dimensional family of translates can lie in a hypersurface

We prove a geometric lemma for H-positive-definite and B-invertible indefinite with four distinct eigenvalues of L, without the base-field condition.

For every real two-plane W in R^4 there exists u∈Sigma for which T_u Sigma is complementary to W. Indeed, choose an H-orthonormal basis e1,e2 of W, and consider the homogeneous quadratic

    D_W(u) = det [ H(u,e1)    H(u,e2) ;
                   H(Lu,e1)   H(Lu,e2) ].

Its nonvanishing is exactly the complementarity condition, since T_u Sigma={u,Lu}^perp_H. Suppose it vanishes on Sigma. By homogeneity it vanishes on the whole real null cone of B, and hence is a scalar multiple a B(u,u). The last assertion follows from irreducibility of the nondegenerate rank-four quadratic and the Zariski density of its smooth real null cone (there are nonzero real nulls by indefiniteness).

If a=0, D_W is identically zero. Decompose R^4=W⊕U orthogonally in H and write the self-adjoint matrix of L as [M N; N^T J]. For u=(x,y),

    D_W(u)=det(x,Mx+Ny).

Varying x,y shows N=0, since det(x,Ny)=0 for every x requires Ny=0. Then det(x,Mx)=0 for every x implies M scalar (test two independent basis vectors and their sum), so W is a two-dimensional eigenspace. This contradicts the simple spectrum.

If a!=0, put x=0: B|U=0, hence J=0. Nondegeneracy of L implies N is invertible (if Ny=0 then (0,y) is in its kernel). The cross terms in the alleged quadratic identity then give

    det(x,Ny)=2a H(x,Ny)

for all x∈W, y∈U (in orthonormal coordinates). Choose x=Ny!=0, obtaining 0=2a|Ny|², impossible. This proves the geometric lemma.

Now let Z(F) be the zero set of any nonzero real polynomial F of degree at most D on R^4, and define its contained-translate centers

    C_F = {c∈R^4 : c+Sigma ⊂ Z(F)}.

This is a real algebraic set of bounded complexity in terms of D. To see it, expand F(c+u) in monomials in u of degree at most D, restrict these monomials to Sigma, choose a real linear basis of their finite-dimensional restriction space, and equate the resulting polynomial coefficient functions of c to zero. There are at most binom(D+4,4) equations of degree at most D.

If C_F had real dimension >=2 it would contain a smooth real surface patch. At a point c of that patch with tangent plane W, choose u as in the lemma. The derivative of the addition map from the patch times Sigma to R^4 is surjective at (c,u). Its image therefore contains an open set. By definition all of that image lies in Z(F), contradiction. Thus C_F has real dimension at most one.

In fixed ambient dimension and bounded degree, a real algebraic set of real dimension <=1 admits a cover of its real locus by O_D(1) complex algebraic curves and points of total bounded degree. One way to obtain this standard bounded-complexity fact is to decompose complex components, intersect any non-real component with its distinct conjugate, and replace any real higher-dimensional component without smooth real points by its singular locus. Recurse on decreasing dimension. All these operations have bounded degree in fixed ambient dimension by Bezout and bounded-degree decomposition/singular-locus bounds. This gives such a cover of C_F uniformly in the matrix entries.

## 4. Irreducibility of the difference surface

For the partition-boundary argument we also need that any nonidentically zero polynomial restriction to Sigma has real zero locus of dimension at most one. We verify complex irreducibility, including for signature (1,3) when the real surface is disconnected.

Choose H-orthonormal coordinates diagonalizing L, with nonzero distinct eigenvalues lambda_i. The complex affine equations are sum x_i²=1 and sum lambda_i x_i²=0. Solve for x1²,x2²:

    x1² = [lambda2+(lambda3-lambda2)x3²+(lambda4-lambda2)x4²]/(lambda2-lambda1) = P3,
    x2² = [-lambda1+(lambda1-lambda3)x3²+(lambda1-lambda4)x4²]/(lambda2-lambda1) = P4.

Both P3,P4 are irreducible quadratic polynomials over C in x3,x4: their homogeneous three-variable forms (including the constant coordinate) have rank three because every displayed coefficient is nonzero. They are not associates, as comparison of the constant and x3² coefficients would force lambda3(lambda1-lambda2)=0. Therefore their square classes in C(x3,x4) are nontrivial and independent (use valuations at these distinct irreducible factors). Adjoining their square roots gives a field of degree four. Monic reduction in x1,x2 identifies the coordinate ring as a free module over C[x3,x4] on 1,x1,x2,x1x2, embedding into this field. Thus it is an integral domain. The complex surface is irreducible.

Every real smooth two-dimensional patch of this irreducible complex surface is Zariski dense in it (otherwise it would be contained in a proper complex algebraic subset of dimension <=1, whose real smooth strata cannot have real dimension two). Hence a polynomial not identically zero on Sigma cuts it in a real set of dimension at most one. Complexification gives a bounded-degree curve/point intersection by Bezout.

## 5. Partition-boundary incidences

We use standard polynomial partitioning in R^4 and the standard Barone-Basu connected-component bound for a degree-bounded real surface cut by a polynomial of degree D: O(D²) connected components off its zero set, with uniform constant for this fixed surface degree. For the marked planar crossing estimate, see Section 1 of [the reciprocal spherical-curve theorem](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375.

For a polynomial F of degree at most D, write P0=P∩Z(F). First consider c∈C for which c+Sigma is not contained in Z(F). By irreducibility (Section 4), its intersection with Z(F) is covered by O_D(1) bounded-degree irreducible complex curves and finitely many isolated real points. The latter cost O_D(n) incidences. Retain the curves with infinitely many real points and assign each remaining incidence to one such component. A curve component cannot be shared by two centers, because Section 2 bounds their total real intersection by four. Thus we have O_D(n) distinct bounded-degree curves in R^4 with marked point incidences, and any pair of distinct points is co-marked on at most four of the curves (each center marks a point on only one component), by the other codegree bound.

A generic real linear projection to R^2 is injective on the finite marked points, gives distinct irreducible planar curve images and does not increase their degrees. For clarity, this follows by successive generic projections R^4→R^3→R^2. In each step avoid the finitely many directions identifying points or collapsing a curve. For a pair of distinct irreducible complex affine curves, choose a point on one not on the other; avoid directions in the intersection of its projective join with the other curve and the infinity hyperplane. This is a proper subset (the join has dimension at most two and is not contained in infinity), including in the final R^3→R^2 step. Also avoid projection centers on the projective curve closures so the projected images are closed projective curves. These conditions guarantee distinct images. A real-dense curve is conjugation invariant, so its plane image is a real algebraic curve.

After projection, keep only the original marked incidences. The marked crossing argument applies: cut each bounded-degree planar curve into O_D(1) simple arcs and exceptional points, connect consecutive marked vertices along arcs, and retain one edge per parallel class (multiplicity at most four). There are I-O_D(n) edges before bounded-multiplicity reduction, and O_D(n²) crossings by Bezout, with small perturbations at common marked or unmarked vertices. The crossing-number inequality gives

    O_D(|P0|^(2/3) n^(2/3)+|P0|+n)

incidences from noncontained surfaces.

For contained surfaces their centers lie in C_F. Use the bounded-degree curve cover of Section 3. A curve containing at most four actual centers contributes at most 4|P0| incidences. On a curve containing more than four centers, any translate p+Sigma either intersects it in O_D(1) points, or contains it. At most one p∈P0 can contain this curve, since two such p would have more than four common centers, contrary to Section 2. Its contribution is at most O_D(|P0|+n). Isolated points also cost O_D(|P0|). Thus the total partition-boundary contribution satisfies

    I_boundary = O_D(m^(2/3)n^(2/3)+m+n).                    (3)

This treats surfaces entirely inside the boundary without a pairwise tangent-transversality assumption. The contained-center dimension lemma is essential.

## 6. Induction on the points

Both pair-codegree bounds imply the elementary Kővári-Sós-Turán estimates I=O(m sqrt(n)+n) and I=O(n sqrt(m)+m) by counting pairs of incident points or centers. Thus if m<=sqrt(n) or n<=sqrt(m), the desired bound follows from O(m+n). In the remaining regime m^(2/3)n^(2/3) >= max(m,n).

Fix epsilon>0 and take a sufficiently large constant partition degree D (depending only on epsilon). The polynomial partition theorem gives O(D^4) cells with at most O(m/D^4) points each. Let m_i,n_i be the numbers of points and surfaces intersecting each cell, respectively. Then sum m_i<=m and sum n_i=O(D² n) by the surface component bound. All m_i<m for sufficiently large D. Hölder gives

    sum_i m_i^(2/3+epsilon) n_i^(2/3)
    <= (O(m/D^4))^(2/3+epsilon) (O(D^4))^(1/3) (O(D² n))^(2/3)
    = O_epsilon(D^(-4epsilon)) m^(2/3+epsilon)n^(2/3).

Choose D so the coefficient is at most 1/4. Induct on m with bound A m^(2/3+epsilon)n^(2/3)+B(m+n), for all n, with B an absolute constant large enough for the two KST extreme regimes. In the remaining regime, the inductive main sum is at most A/4 times the desired main term, and the linear sums are O(BD²(m+n)). The boundary term (3) and these fixed-constant linear terms are absorbed by the remaining 3A/4 of the main term by taking A large depending on D and epsilon. This establishes the induction (the empty and one-point cases are included in the elementary bounds).

The proof gives the stated uniform O_epsilon(m^(2/3+epsilon)n^(2/3)+m+n) bound.

## 7. Transfer to the irrational Gram pencil

Let G=A+beta B=T^T T as in Section 1. For a K-vector difference w, the physical unit condition is equivalent to A(w,w)=1 and B(w,w)=0 by independence of 1,beta. We need H=A+t0 B positive definite for some t0∈K. Agent 59's pencil theorem proves that beta is a simple determinant root in this rank-three PSD situation with K-linearly independent columns. In a real congruence with G=diag(I3,0), write B=[C b; b^T a]. Simplicity means a!=0. Completing the square in the kernel coordinate gives

    G+sB congruent to diag(I3+s(C-bb^T/a), s a).

For small s of the sign making s a>0, this is positive definite. Density of K in R gives t0∈K in that open interval around beta+s. Then H=A+t0 B is K-valued and positive definite, and the physical unit condition becomes (1).

The matrix L=H^(-1)B is H-self-adjoint with nonzero real eigenvalues. Its eigenvalues correspond bijectively to the roots t of det(A+t B) via lambda=1/(t0-t). There is no eigenvalue in K by the no-K-root assumption. The degree-four determinant has real roots, including the simple beta root and every root of its separable minimal polynomial over K. Because it has no linear factors over K, it is either an irreducible quartic or a product of two irreducible quadratics (a repeated quadratic is excluded by the simple beta root). Thus its four roots, and the four eigenvalues of L, are distinct. B must be indefinite if nonzero unit differences exist; if B is definite there are no such differences, and the asserted bound is trivial.

Since T is injective on K^4, each physical point has a unique coefficient point and the incidence theorem transfers directly. This proves the claimed near-sharp spatial unit-pair bound in the full-rank no-base-root pencil case.

## 8. Scope and dependencies

The geometric input is standard polynomial partitioning (Guth-Katz), the fixed-surface-dimension Barone-Basu sign-condition component bound, and the marked crossing lemma proved in the earlier A71 manuscript. The earlier rank-four simple-root result of A59 is used only for the transfer to PSD Gram matrices. This is not an application of the Solymosi-Tao or Zahl pseudoflat incidence theorems, since those require tangent transversality at selected incidences; we instead prove and use a separate contained-translate lemma. For background see Solymosi–Tao, *An incidence theorem in higher dimensions*, arXiv:1103.2926, and Zahl, *A Szemeredi-Trotter type theorem in R^4*, arXiv:1203.4600.

The full-rank pencils with a K-root and singular indefinite isotropic B remain outside this theorem; these allow exceptional pairs and need additional analysis. The general K-rational rank-three metric and the unrestricted unit-pair/acute-triple exponents remain open. No new complete-original count. All arguments are prose, independent review and scoped external priority pending.
