# A cubic-subfield obstruction in degree nine for all q > 49

**Status:** Author proof, Agent25, 2026-12-07. Independent review and priority check pending. This is a new restricted obstruction for the four-`U_{1,2}(q)` case of [AJNZ, §5 first bullet](https://doi.org/10.5070/C66165691); it does not resolve the unrestricted extension-degree question. No count increment. The earlier finite obstruction for q=4 in [aligned-cut-quaternary-nine-agent25.md](aligned-cut-quaternary-nine-agent25.md) uses enumeration; the present argument is uniform and analytic.

## Theorem

Let F = GF(q), E = GF(q^3), K = GF(q^9), with q > 49. Suppose four two-dimensional F-subspaces of K are compatible, i.e. every selection of nonzero K-scalars for the four pencils has sum dimension at least 5 over F. Then none of the four pencils is scalar-equivalent to a pencil in E. In particular any degree-nine representation of the direct sum of four U_{1,2}(q) over such a field must have all four normalized ratios of degree nine over F.

There are also restrictions not requiring the subfield hypothesis: for every pair of full-degree ratios c,d, the unique Möbius map g in PGL_2(E) sending c to d must satisfy g(P^1(F)) disjoint from P^1(F). If three or four of the pencils are full-degree, then any two of their normalized ratios together with 1 are E-linearly independent.

We use the exact carrier criterion of [quotient-incidence-agent46.md](quotient-incidence-agent46.md): compatibility is equivalent to nonexistence of a four-dimensional F-space containing a nonzero scalar copy of each pencil. We also use the aligned-cut obstruction proved directly below. Only distinct scalar classes need be considered: if two coincide, they can be placed in one 2-plane and each of the other two can be scaled to meet it, yielding a carrier of dimension at most four. Each pencil is written A(r)=span_F(1,r), with r outside F; changing r by PGL_2(F) preserves the scalar class. Every ratio in E minus F has degree three, and every ratio outside E has degree nine. There is only one scalar class of F-planes in E: multiplication by E* acts transitively on them, since the stabilizer of a plane is F* (any larger stabilizer contains a generator of E/F and would force the plane to be an E-space), and the orbit size (q^3-1)/(q-1) equals the number of F-planes in E.

## 1. Rootless biform and Frobenius factorization

Normalize an arbitrary pair of the four ratios to a,b and put W=span_F(1,a,b). Since scalar classes are distinct, dim W=3. If c,d are the other two ratios, then W+cW+dW is a direct sum: a nonzero relation x+cy+dz=0 for x,y,z in W produces a carrier W+F cy containing the pencils for a,b,c,d, if y,z are both nonzero. If one of y,z is zero, one pencil lies in W and the last can be scaled to contain a nonzero point of W, again giving a carrier of dimension at most four. If both are zero, x is zero. This applies to every independent PGL_2(F) choice of slopes and every partition into pairs. At extension degree nine this direct sum is K.

Write w=(w_1,w_2,w_3) for an F-basis of W, regarded as a row in K^3. There are unique 3-by-3 matrices P_0,P_1,P_2 over F such that
```
cd w = w P_0 + c w P_1 + d w P_2.
```
For t,u in F replace c,d by 1/(c-t),1/(d-u). Multiply the resulting nine basis columns by (c-t)(d-u), obtaining the blocks (c-t)(d-u)w, (d-u)w, (c-t)w. In the basis (w,cw,dw), elimination yields the first block's remaining top coordinates
```
M(t,u)=P_0+t P_1+u P_2-tu I.
```
Thus D(t,u)=det M(t,u) is nonzero for every rational t,u. Its homogenization has bidegree (3,3), leading coefficient -1 at the double infinity (also nonzero in characteristic two). At t=infinity the remaining polynomial is det(P_1-u I), which is nonzero for rational u: use c and 1/(d-u), multiply by d-u, and eliminate the blocks (d-u)w,c(d-u)w,w. At u=infinity similarly obtain det(P_2-t I). Hence the bihomogeneous D has no zero on P^1(F) x P^1(F).

Every F-rational specialization in one argument is an irreducible homogeneous cubic in the other, since reducibility over F would give a linear factor and therefore a rational projective root. In any factorization over F into bihomogeneous factors, specialization is nonzero on each such fiber, so each factor has degree 0 or 3 in each argument. Consequently either D is the product of two pure irreducible homogeneous cubics (one in each argument), or D is irreducible of bidegree (3,3) over F.

In the latter case D cannot be geometrically irreducible: the smooth projective normalization would be geometrically irreducible of genus at most the arithmetic genus (3-1)(3-1)=4 of a (3,3)-curve on P^1 x P^1. For q>=64 the Hasse–Weil bound gives at least q+1-8 sqrt(q)>0 rational points, each mapping to a rational zero of D. In fact the same conclusion holds for every q>49: for genus at most three use Hasse–Weil (q+1-6 sqrt(q)>0), and for genus four use Howe–Lauter–Top, *Pointless curves of genus three and four*, Séminaires et Congrès 11 (2005), 125–141, Theorem 1.2 ([official publication](https://smf.emath.fr/node/43607), [arXiv:math/0403178](https://arxiv.org/abs/math/0403178)), which excludes pointless smooth projective geometrically irreducible genus-four curves over precisely this range. The q>=64 result thus uses only the classical Hasse–Weil bound; the strengthened cutoff imports the published genus-four theorem. Because F is perfect, the geometric irreducible components of an F-irreducible divisor are distinct and form one Frobenius orbit. Their equal bidegrees sum to (3,3); non-geometric irreducibility forces exactly three conjugate (1,1) components, each definable over E. An absolutely irreducible (1,1) equation is the graph of a projective linear automorphism; the bilinear coefficient matrix is invertible, since rank one factors into two linear forms. Thus D is a nonzero F-scalar times the product of three Frobenius-conjugate graph equations over E.

The identity defining P_i also gives w M(c,d)=0; hence D(c,d)=0 over K.

* If c,d both lie outside E, pure cubic factors cannot vanish at them. Therefore D factors as the norm of the graph of some g in PGL_2(E) sending c to d. This g is unique: PGL_2(E) acts freely on K minus E because any nonidentity element fixing a point gives a polynomial of degree at most two over E; here the point has degree three. Its order is q^9-q^3, equal to the size of K minus E, so the action is sharply transitive. The graph has no F-rational points, hence g(P^1(F)) and P^1(F) are disjoint. In particular g cannot be affine, since an affine graph contains (infinity,infinity). If 1,c,d were E-dependent, d would be affine in c, contradiction by uniqueness. The same holds for any choice of F-Möbius slopes.
* If c=s is in E minus F and d is outside E, the graph factorization is impossible: each E-Möbius map sends P^1(E) to itself, whereas D(s,d)=0. Thus D is a product of pure cubics, and the cubic in t is the minimal polynomial of s up to scalar. In particular det(P_2-s I)=0, and the eigenvalues of P_2 over E are precisely s,s^q,s^(q^2), all distinct.

These statements prove the additional restrictions in the theorem and are the input to the subfield exclusion.

## 2. A rank-one residual forces an E-line

Assume one ratio s lies in E minus F. The other three, a,b,d, are outside E since there is just one scalar class in E. Select any two of these three for the aligned W; relabel the remaining full-degree ratio as x. By Section 1, the three F-basis elements w of W are also an E-basis of K.

Use c=s and d=x in the defining identity and write xw=w B for the E-matrix of multiplication by x. (B is a 3-by-3 matrix over E, not over F.) E-linear independence gives
```
P_0+s P_1=B(s I-P_2).
```
Apply the q- and q^2-Frobenius automorphisms to this matrix identity over E; the P_i are fixed, while s runs through its three conjugates. For an eigenvector v of P_2 of eigenvalue s^(q^i), the corresponding identity shows (P_0+P_1 P_2)v=0. The eigenvectors form a basis, so P_0=-P_1 P_2. Substitution gives (B-P_1)(s I-P_2)=0. Because s I-P_2 has rank 2 over E, B-P_1 has rank at most one. Its rank is not zero: otherwise multiplication by x on K/E would have a matrix over F, and Cayley–Hamilton would give a degree-three annihilating polynomial over F for x, contrary to its degree nine.

The image of this residual matrix, transported by the E-basis w, is therefore a single E-line lambda E in K. It follows that
```
W+xW = W+lambda E
```
as F-spaces: the left side is contained in the right side, the left dimension is six by the aligned cut, and the right dimension is at most six. In particular W+xW contains an E-line. This holds for every permutation of the three full-degree ratios and all independent F-Möbius changes of slopes.

## 3. Six-row tensor restrictions

Let L be an algebraic closure of F. Under the separable splitting K tensor_F L = L^9, coordinates of z in K are z^(q^i), i=0,...,8. Partition the rows into three triples by i modulo 3. An E-line lambda E, after extension of scalars to L, contains a nonzero vector supported entirely on each triple: E tensor_F L = L^3 acts separately on these triples and every coordinate of lambda is nonzero. Thus, for any two triples R of rows, projection of W+xW onto those six rows has rank at most five, since it is a six-dimensional space containing a nonzero vector supported on the omitted triple.

Fix R and the three full-degree ratios a,b,d. Let Phi_R be the linear evaluation map from the eight-dimensional L-space of polynomials multiaffine in variables A,B,D onto the six rows of their conjugate triples (a^(q^i),b^(q^i),d^(q^i)), i in R. Use the preceding rank condition with x=a and W=span_F(1,1/(b-t),1/(d-u)) for t,u in F. After multiplying the six rows by the respective nonzero (b^(q^i)-t)(d^(q^i)-u), the six columns are evaluations of
```
span_L(1,A) tensor span_L((B-t)(D-u), D-u, B-t).
```
The latter three-dimensional subspace consists exactly of the B,D-multiaffine polynomials vanishing at (t,u). The determinant of the six columns is a polynomial of bidegree at most (2,2) in t,u: add t times the second two-column block to the first, so that only the third block depends on t, and argue symmetrically for u. It vanishes on F x F, so (q>2) is identically zero over L. This is true with any of the three ratios as the singled-out variable.

If Phi_R had rank six, its kernel would have dimension two; choose independent multiaffine polynomials f,g spanning it. The restriction to each of the displayed six-dimensional subspaces is singular at every (t,u) in L^2 by the polynomial identity. Equivalently, evaluating f,g in the variables B,D at (t,u) produces linearly dependent linear polynomials in A: the two-dimensional kernel of Phi_R has nonzero intersection with the subspace that vanishes at (B,D)=(t,u). The two-by-two determinant of their A-coefficients is therefore identically zero, implying f/g belongs to L(B,D) (as rational functions, including the case of constant A-coefficients). Applying the other two singled-out variables shows f/g also belongs to L(A,D) and L(A,B). The intersection of these three rational-function fields in L(A,B,D) is L, contradicting independence of f,g. Hence rank Phi_R <= 5 for every pair of triples R.

## 4. A common nonsplit torus

The three ratios a,b,d all lie outside E, so there are unique M,N in PGL_2(E) taking a to b,d respectively. Choose invertible matrix representatives, still denoted M,N, and use v(z)=(z,1)^T. The rank Phi_R is the rank of the six row tensors represented, up to nonzero scalars, by v(a_i) tensor v(b_i) tensor v(d_i), with conjugate triples indexed by i. Apply the invertible transformation I tensor M^(-1) tensor N^(-1) to these tensors.

Take R to be the groups i=0 mod 3 and i=1 mod 3. Group zero becomes three pure cubes v(z_j) tensor v(z_j) tensor v(z_j) with distinct z_j. Their span V_0 is three-dimensional: the coordinates containing 1,z,z^2 give a Vandermonde matrix. Group one becomes
```
v(y_j) tensor G v(y_j) tensor H v(y_j),
G=M^(-1) M^q, H=N^(-1) N^q,
```
where y_j=a^(q^(1+3j)) have degree three over E. Its span V_1 also has dimension three by invertibility and the Vandermonde argument. Since the union rank is at most five, V_0 intersects V_1 nontrivially.

G,H are both nonscalar and distinct projectively. Indeed a projective E-matrix fixed by q-Frobenius is represented over F (divide by any nonzero entry). If G were scalar, M would descend to F; if G and H were projectively equal, N M^(-1) would descend to F. Either possibility contradicts distinct scalar classes, and similarly for H. Moreover the exact matrices satisfy G G^q G^(q^2)=I and H H^q H^(q^2)=I, by telescoping.

A nonzero vector in V_0 intersect V_1 is a linear combination of the three group-one tensors with coefficients lambda_j. Apply exterior multiplication to the first and second factors, and separately to the first and third: these annihilate the pure cubes of V_0. Removing the invertible H or G from the remaining factor gives
```
sum_j lambda_j p_G(y_j) v(y_j)=0,
sum_j lambda_j p_H(y_j) v(y_j)=0,
p_T(z)=det(v(z),T v(z)).
```
The fixed-point polynomial p_T is a quadratic (degree at most two) over E, zero identically precisely for scalar T. Since y_j have degree three over E, both p_G(y_j) and p_H(y_j) are nonzero. The 2-by-3 matrix with columns v(y_j) has a one-dimensional kernel, all of whose nonzero vectors have every coordinate nonzero (any two columns are independent). Thus all lambda_j are nonzero and the values of p_H are proportional to those of p_G at these three distinct points. Two quadratic polynomials with proportional values at three points are proportional identically, with proportionality in E since their coefficients are in E. Explicitly p_T(z)=T_21 z^2+(T_22-T_11)z-T_12. This map has kernel the scalar matrices, also in characteristic two. We conclude
```
H=h_0 I+h_1 G, with h_0,h_1 in E*.
```

By the cocycle equation, H H^q=(H^(q^2))^(-1) lies in span_E(I,G G^q): indeed H^(q^2) is a linear combination of I and G^(q^2), its inverse is in that same span by the two-by-two Cayley–Hamilton identity, and G^(q^2)=(G G^q)^(-1) likewise lies in span(I,G G^q). Expanding H H^q, the two nonzero middle coefficients show that I,G,G^q,G G^q are linearly dependent.

We record the elementary consequence: for nonscalar two-by-two matrices T,U, dependence of I,T,U,TU implies a common eigenline over the algebraic closure. In a basis diagonalizing T with distinct eigenvalues alpha,beta, the off-diagonal entries of U and TU in the quotient by span(I,T) have determinant (beta-alpha) U_12 U_21. Dependence implies one of U_12,U_21 is zero, giving a common eigenline. Otherwise use a Jordan basis T=alpha I+J with J_12=1 and other entries zero. Modulo span(I,J), U and JU have coordinates (U_21,U_11-U_22) and (0,U_21), so dependence implies U_21=0. This exhausts the nonscalar cases in any characteristic.

Apply to G,G^q. A common fixed point is also fixed by G^(q^2) by their cocycle. The common fixed-point set is consequently Frobenius-stable, nonempty, and has at most two points since G is nonscalar. It contains no F-point p: G(p)=p would give M(p)^q=M^q(p)=M G(p)=M(p), contradicting the disjoint F-sublines of Section 1. Therefore this set consists of two Frobenius-conjugate quadratic points p,p^q. Both are fixed by G and H (the latter is a linear combination of I and G). It follows that
```
M(p)^q = M^q(p^q)=M G(p^q)=M(p^q),
```
and likewise for N. Their images are distinct degree-two conjugate points. Compose M and N separately on the left with F-Möbius maps taking M(p) and N(p) to p: even affine maps suffice, since each non-F element of GF(q^2) is an F-affine function of any other. This changes neither scalar pencil class and also sends the conjugate images to p^q. Now both M and N stabilize the two quadratic eigenlines individually.

Let J be the companion matrix [[sigma,-nu],[1,0]] over F of the irreducible quadratic with roots p,p^q, so its projective eigenlines are v(p),v(p^q). The matrices fixing these two lines individually commute with J. The centralizer of this nonscalar matrix over E is E[J] (a cyclic vector and its image form a basis), a field isomorphic to E'=GF(q^6), since the quadratic remains irreducible over the odd-degree extension E/F. Thus M,N belong to the same quadratic field torus E[J]* after permissible F-slope changes.

## 5. The forbidden carrier

Identify the coefficient-column space E^2 of linear forms u a+v with E' so that F^2 maps to F'=GF(q^2), and E[J^T] acts as multiplication in E'. This is explicit: choose any nonzero column in F^2, which together with its J^T-image is an F-basis (irreducible quadratic), and hence an E-basis; send these two columns to 1 and a root of that quadratic. Evaluation (u,v) -> ua+v embeds E^2 into K, as a has degree three over E. After clearing the denominators of the Möbius expressions for b,d, the three full-degree pencils thus correspond to xi_i F' in E' for nonzero xi_i, including xi_1=1. The denominator clearing and any subsequent E*-scaling are allowed K*-scalings of pencils.

The fourth pencil, whether full-degree or in E, can also be scaled into the coefficient space E^2: in the full-degree case use its unique E-Möbius map from a and clear its denominator, and in the subfield case it already belongs to E inside E+Ea. Its image under the above E-linear identification is an F-plane U in E'. The F'-span of U has dimension at most two, and hence lies in an F'-hyperplane C of E' (dimension two over F', four over F). Write C=ker Tr_(E'/F')(lambda ·) for some lambda in E'^*, by nondegeneracy of the field trace pairing. For each of the three xi_i, the F-linear map E -> F', e -> Tr_(E'/F')(lambda e xi_i), has domain dimension three and codomain dimension two. Choose a nonzero e_i in its kernel. Then C contains e_i xi_i F', since it is an F'-space; it also contains U by construction. Thus the image of C is an F-four-space containing all four pencils up to nonzero scalars. This contradicts the carrier criterion.

This proves the subfield exclusion. More generally, **for every q, three full-degree pencils whose relative E-Möbius maps, after permissible F-slope changes, belong to a common F-defined nonsplit torus E[J]^* cannot be compatible with ANY fourth pencil in K.** The fourth need not belong to the torus. This carrier argument does not use Hasse–Weil or any restriction on q.

In particular, for q>49 a compatible four-full-degree quadruple must have rank six on each pair of embedding triples for the eight-column product evaluation of every three of its pencils. Indeed if any such rank is at most five, the common-torus argument in Section 4 applies (choose the first group as reference, and use q or q^2-Frobenius for the other). For q^2-Frobenius the common fixed-point set is stable under both q^2 and q^3 (the matrices are over E), and therefore under q, giving exactly the same conjugate quadratic pair. The three-pencil torus obstruction just proved gives a carrier with the fourth. This is a new necessary restriction in the all-full-degree case, not an exclusion of all such cases.

## 6. Joint norm identity for all four full-degree pencils

There is a useful stronger consequence of Section 1. Let U_i=F^2 denote the coefficient space with basis (1,r_i), and let x_i be a projective functional on U_i. Put H_ij(x_i,x_j)=ker(x_i tensor x_j), a three-space in U_i tensor U_j. Its volume element is obtained by contracting a fixed four-volume with x_i tensor x_j. For a partition ij|kl, define J_ij|kl to be the determinant of multiplication on H_ij tensor H_kl into K, with these induced volumes and a fixed F-basis of K. It is multihomogeneous of degree three in each x_i: the determinant line of a tensor product of two three-spaces is the tensor product of the cubes of their determinant lines. Concretely, in the affine chart with x_i=(1,t_i), H_ij has basis (Z_i-t_i)(Z_j-t_j), Z_i-t_i, Z_j-t_j; elementary column elimination leaves at most three columns depending on any given parameter. Every rational choice gives nonzero determinant by the aligned-cut obstruction.

Assume all r_i have degree nine and q>49. For fixed rational x_i,x_j, the polynomial in x_k,x_l vanishes at ((1,r_k),(1,r_l)): in the identity embedding of K every product in H_kl then evaluates to zero, so the split multiplication matrix has a zero row. By Section 1, the biform is proportional to the fixed norm N_E/F(ell_kl), where ell_kl is the unique graph equation of the E-Möbius map taking r_k to r_l. Similarly for any fixed rational x_k,x_l. Choose one rational pair x_k^0,x_l^0, with nonzero norm value, to determine the proportionality scalar in the first factor; the second application of Section 1 shows that this scalar is a constant times N_E/F(ell_ij). Interpolation on the rational projective grids proves the polynomial identity
```
J_ij|kl(x_1,x_2,x_3,x_4) = C_ij|kl N_E/F(ell_ij(x_i,x_j)) N_E/F(ell_kl(x_k,x_l)),
```
where C_ij|kl is a nonzero constant in F depending on fixed volume and graph normalizations. To justify interpolation, a homogeneous form of degree three in two coordinates vanishing at more than three distinct projective points is zero; apply this successively to each variable (q+1>3). The identity is therefore valid over the algebraic closure, not just for rational slopes, and for all three pair partitions. It gives a finite set of coefficient constraints (at most 4^4 per partition) for any all-full-degree candidate.

A further necessary condition, valid for every odd extension degree and all q, is [the odd-degree triple-product rank obstruction](triple-product-rank-odd-agent25.md): each compatible triple of pencils has F-product span of dimension at least seven. This condition is distinct from the rank-six tests on pairs of embedding groups.

## Verification and remaining frontier

The algebraic scalar identities used in the block elimination, eigenvalue residual, multiaffine ratio identity, proportional fixed-point polynomials, and the two normal forms of the common-eigenline lemma have kernel-checked Lean proofs in [SubfieldNine25.lean](../sims/SubfieldNine25.lean) (Lean 4.36.0-rc2, only standard logical axioms; no sorry or native_decide). This is a partial formalization: the geometric genus/Hasse–Weil step, finite-field linear algebra, tensor rank and trace carrier arguments remain ordinary mathematical proofs as above.

The theorem eliminates all q>49 with a cubic-subfield pencil (q>=64 without the additional literature theorem). It leaves q<=49 apart from existing small-field results, and for q>49 it leaves four full-degree pencils subject to the no-torus-triple, two-group rank-six, pairwise disjoint-subline and joint norm determinant constraints. No new claim of an exact m=9 threshold, general m=10 or m=11 exclusion, or original-problem resolution is made.
