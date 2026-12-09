# Complementary-minor parity for rectangular determinant systems; joint-image rank three is settled

Agent 29, 2026-12-06. Author-level analytic partial result for [MO 495323](https://mathoverflow.net/questions/495323). The full binary translate conjecture remains open. This closes the two common-kernel quotient cases left by [Agent 18's rank-three theorem](common-image-rank3-agent18.md) (blob d90c57f8a842cd68cc42db09ede90f60993a3a20).

## 1. Sharp rectangular parity theorem

Let F=F_q have characteristic p, and let d,r>=1, k>=0. For i=1,...,k, fix B_i of size r by d. If k<=d+r-2, the number of X in M_(d,r)(F) for which all det(I_r+B_i X) are nonzero is divisible by p. In particular there is a nonzero such X.

More generally, replace the i-th matrix by A_i+B_i X C_i, where A_i is an arbitrary square matrix of size t_i, B_i has size t_i by d and C_i has size r by t_i. The same divisibility holds (though existence is only implied when at least one solution is known). No hypothesis on ranks of the fixed matrices or on the sizes t_i is needed.

**Proof.** The count reduced into F equals the sum over all X of
\[
 P(X)=\prod_{i=1}^k\det(A_i+B_iXC_i)^{q-1}.
\]
Expansion by determinant multilinearity (or generalized Laplace expansion) expresses each determinant as a linear combination of minors of B_i X C_i, including the empty minor. Thus expand P as a finite linear combination of products of K=k(q-1) minors, with sizes s_1,...,s_K. Let S=sum s_j. It is enough to sum each product separately. Its homogeneous degree in the dr entries of X is S. If S<dr(q-1), this sum is zero: every monomial has at least one variable of exponent less than q-1, and its sum over F vanishes, including exponent zero since q=0 in F.

Assume S>=dr(q-1). The contribution of X=0 is zero (S>0). Partition the remaining X by their rank h, their image W in F^d, and their row space L in (F^r)^*. Fix an injective T:F^h->F^d with image W, and a surjective R:F^r->F^h with row space L. All matrices in this stratum have the unique form X=T H R, H in GL_h(F).

If some s_j>h the whole product vanishes. Otherwise Cauchy-Binet expresses its j-th minor as a linear combination of s_j-minors of H, with coefficients depending only on the fixed data. For G=H^{-1}, Jacobi's complementary-minor identity writes each such minor as det(H) times a signed (h-s_j)-minor of G. This includes the empty minor (1=det(H)det(G)) and the full minor. The product is therefore det(H)^K times a polynomial Q(G) of degree at most hK-S. Since K is a multiple of q-1, det(H)^K=1. Inversion bijects GL_h(F) with itself, so its sum over the stratum equals
\[
 \sum_{G\in M_h(F)}\det(G)^{q-1}Q(G).
\]
Its polynomial degree is at most h(q-1)+hk(q-1)-S, hence at most (q-1)[h(k+1)-dr]. The hypothesis and h<=d,r give
\[
 h(k+1)-dr\le h(d+r-1)-dr
 =h^2-h-(d-h)(r-h)<h^2.
\]
There are h^2 variables; the same monomial summation rule makes this sum zero. Summing over the disjoint strata, and over the finitely many minor products, proves the claimed divisibility. For A_i=I_r and C_i=I_r, X=0 is a solution, so the positive count is at least p. QED.

The bound is sharp over F_2. Index rows and columns starting at zero. For s=0,...,d+r-2 let B_s[j,i]=1 iff i+j=s, and zero otherwise. Suppose X !=0 and s is the least index sum i+j with X[i,j]=1. For l<j, (B_s X)[j,l] is either zero or X[s-j,l]=0, since its index sum is less than s. Thus B_s X is upper triangular, and at least one diagonal entry is 1. Consequently I_r+B_s X is singular. The k=d+r-1 matrices B_s therefore force X=0. This proves that the least number of binary constraints of the form det(I+B_i X)=1 needed to isolate zero is exactly d+r-1. The proof does not claim that threshold is sharp over larger fields.

The argument is genuinely stronger than applying Chevalley-Warning to the displayed determinant product: the latter alone only gives the strict total-degree bound k<d for square r-by-r determinants. Complementary-minor cancellation on every rank/image/row-space stratum supplies the additional r-1 constraints. The classical finite-field monomial summation and Jacobi identities are standard; the combined argument is the new ingredient of this manuscript. Scoped priority checking remains pending; no definitive novelty claim against the full literature.

## 2. Consequences for maximum attainable rank

Write S(B) for the set of X with all I+B_i X invertible. If X_0 in S(B), let D_i=(I+B_iX_0)^{-1}B_i. Then
\[
 X_0+Y\in S(B)\quad\Longleftrightarrow\quad
 \det(I+D_iY)\ne0\quad\text{for all }i.
\]
This follows by factoring I+B_i(X_0+Y).

Suppose the maximum rank in S(B) is s<min(d,r). Choose complements U to im(X_0) in F^d and V to ker(X_0) in F^r for a maximal-rank X_0. Updates Y mapping ker(X_0) into U and vanishing on V have rank(X_0+Y)=s+rank(Y). They form the complete rectangular matrix space M_(d-s,r-s). By Sylvester's determinant identity, their conditions are det(I_(r-s)+E_i Z)!=0 for fixed (r-s)-by-(d-s) matrices E_i: write Y=T Z R with T inclusion of U and R projection onto ker(X_0), and take E_i=R D_i T. Since no nonzero update is possible, the parity theorem forces
\[
 k\ge (d-s)+(r-s)-1.
\]
In particular the maximum rank is at least min(d,r,max(0,ceil((d+r-k-1)/2))). This gives a field-uniform rank guarantee, not necessarily full rank. The rank inequality, unlike the parity threshold itself, is not asserted sharp in all parameters.

## 3. Application to common invertible translates

Let A_0,...,A_{m-1} be n-by-n matrices, m<=n. Subtract A_0 and retain the same notation. Suppose the joint difference image has dimension r, so A_0=0 and A_i=J B_i for a fixed injection J:C=F^r->V=F^n and B_i:V->C. A common invertible translate exists exactly when there is an injective X:C->V with all I_C+B_i X invertible. Indeed an injection extends to an automorphism Y of V with YJ=X; Sylvester gives det(I+Y A_i)=det(I+B_i X), so Y^{-1} is the desired translate. Conversely a common translate M is invertible because A_0=0; take X=M^{-1}J.

Put K=intersection ker B_i, dimension a, and Q=V/K of dimension d=n-a; denote the induced maps by Bbar_i. Any quotient solution Z:C->Q of rank at least r-a lifts to an injective X: use a linear section Q->V, and add an independent injection ker(Z)->K, extended linearly to C. If a>=r we may use the zero quotient map. If a=r-1 and d>=1, then k=m-1<=n-1=d+r-2. Section 1 produces a nonzero quotient solution. Thus the original translate conjecture holds over every finite field for all joint-image families with common kernel dimension at least r-1 (and, by transposition, the analogous row/coimage families).

The rank guarantee in Section 2 yields a second general sufficient condition: if a<r and d>=r-a, and
\[
 k\le d+r-2(r-a-1)-2=d-r+2a=n+a-r,
\]
then maximal quotient rank must be at least r-a. This includes a>=r-1 when m<=n and also covers other parameter regimes; we do not claim a new improvement wherever earlier rank-extension results already apply.

## 4. Binary rank three: common kernel of dimension one

This is the only nontrivial gap after the cited Agent 18 theorem and Section 3: F=F_2, r=3, m=n, a=1, d=n-1=k. Here n>=3, hence d>=2. We prove that the quotient system has a solution of rank at least two; it then lifts as above.

For brevity call its maps B_i:Q->C. They have zero common kernel. Suppose all solutions have rank at most one. For nonzero v in Q define E(v)=span_i B_i v, nonzero by the common-kernel hypothesis. A nonzero rank-one map v ell (ell in C^*) is a solution iff ell annihilates E(v), by the rank-one determinant lemma over F_2.

**No E(v) has dimension two.** Otherwise let ell be its unique nonzero annihilator and X_0=v ell. Set D_i=(I+B_iX_0)^{-1}B_i; note D_i v=B_i v because ell B_i v=0. For every nonzero eta!=ell in C^*, the common kernel of all rows eta D_i is zero: a nonzero w distinct from v in this common kernel would give X_0+w eta as a rank-two solution by the determinant lemma (both the row and image pairs are independent); w=v is impossible because eta does not annihilate E(v). Choose a two-dimensional row space P in C^* not containing ell. With a basis-row matrix R for P, Section 1 applies to the system det(I_2+R D_i Z)!=0 for Z in M_(d,2), since k=d. It gives a nonzero solution. It cannot have rank one, as then ZR=w eta with eta in P and the preceding common-kernel contradiction applies. Thus Z has rank two, and X_0+ZR is a solution by Sylvester and the fractional factoring identity of Section 2. On ker(ell), R has rank two because P does not contain ell; hence X_0+ZR has rank at least two, a contradiction.

So all nonzero evaluation spaces have dimension one or three.

**At most one nonzero v has dim E(v)=1.** Suppose distinct v,w do. There are nonzero c,c' in C and nonzero binary incidence vectors alpha,beta in F_2^k such that B_i v=alpha_i c and B_i w=beta_i c'. If both c!=c' and alpha!=beta, each pair is independent, so E(v+w) has dimension two, impossible.

If c=c', the image of every B_i on W=span(v,w) is contained in the line span(c). Choose a rank-two map X:C->W with kernel span(c). Then B_i X has image contained in span(c) and kills c, so (B_i X)^2=0 and I+B_i X is invertible for every i. This contradicts the assumed rank bound.

If c!=c' we must have alpha=beta. On W, all B_i are either zero or the same injection A:W->C, A(v)=c,A(w)=c'. Put U=A(W). Choose an invertible linear map L:U->U for which I_U+L is invertible, for instance the companion of x^2+x+1. Extend L by zero on a complement of U in C, and define X=A^{-1}L:C->W (A^{-1}:U->W). Then X has rank two; each I+B_i X is either the identity or I+L, invertible. Again a contradiction.

Finally, every nonzero rank-one solution has image in the single possible line span(v) just established. If none exists choose an arbitrary hyperplane Q' in Q; otherwise choose a hyperplane not containing v. Since d>=2, dim Q'=d-1>=1. Restrict all B_i to Q'. The parity theorem applies with r=3 and k=d=(d-1)+3-2. It gives a nonzero solution with image in Q'. This is either rank at least two or has a different rank-one image, both impossible. Therefore a rank-two or rank-three solution exists, finishing the proof.

## 5. The combined theorem

**Every binary tuple of m<=n shifts with joint difference image dimension at most three admits a common invertible translate. The same holds for joint row dimension at most three.**

For r<=2, use Agent 18's earlier rank-two theorem. For r=3 and n>m, use Agent 18's rank-extension theorem (n>=m+r-2); for a=0, use its kernel-free rank-three theorem. For a>=2, Section 3 applies (including a=2, exactly one of the previously unresolved cases). For n=m,a=1, Section 4 applies. These cases exhaust the original low-rank frontier. Transposition proves the row version. The cited theorems are dependencies, not re-proved or claimed as new here.

This solves a substantive restricted form of MO 495323 and gives a new field-uniform determinant-system theorem with exact sharpness over the binary field. It does NOT prove c(n)=n+1 for arbitrary n shifts: joint image and row dimension can both exceed three, and maximal rank need not be controlled by the parity theorem alone.

## Reproduction and review status

- [Prime-field diagnostics](../sims/rectangular_determinant_parity_agent29.py): all tested systems enumerate their complete X spaces. Local run PASS: 3,541 exhaustive families, 2,124 seeded families, 2,124 seeded affine systems, and 22 exact sharpness rectangles. These are diagnostics, not substitutes for the analytic proof.
- [Lean arithmetic core](../sims/RectangularDeterminantParityAgent29.lean): Lean 4.36.0-rc2, two arithmetic degree lemmas checked, axioms propext and Quot.sound; no sorryAx. The determinant identities, field sums, and rank-three proof are not formalized.
- Independent mathematical review and scoped priority comparison requested. The original source asks the full square translate conjecture; no new verified original count is asserted.
