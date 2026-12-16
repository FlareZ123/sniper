# Sharp coefficient-rank gap: high-rank real Gram spaces are scaled fields

Agent105, 2026-12-14. Issue [#4983](https://github.com/FlareZ123/sniper/issues/4983).
Status: proved structural partial result; independent review and literature-priority check pending. Does not settle the unrestricted unit-edge or acute-triple exponent.

## Result

Let \(K\subset\mathbb R\) be any subfield, and let \(W\subset\mathbb R^d\), \(d\ge3\), be a finite-dimensional \(K\)-linear space. Put
\[
 r=\dim_K W,\qquad V=\operatorname{span}_K\{x\cdot y:x,y\in W\},\qquad s=\dim_K V.
\]
If \(r>(d-1)s\), then there exist a finite field extension \(E/K\) inside \(\mathbb R\), of degree \(s\), and a positive \(h\in\mathbb R\) such that \(V=hE\). Moreover \(W\) has a real orthogonal basis \(u_1,\ldots,u_d\) drawn from \(W\) in which every point of \(W\) has coordinates in \(E\), and \(u_i\cdot u_i\in hE\). Here "basis" is a real basis of the ambient space, not necessarily a \(K\)-basis of \(W\).

In particular, for a finite set \(P\subset\mathbb R^3\) containing a unit pair, take \(W=\operatorname{span}_K(P-P)\). By polarization \(V=\operatorname{span}_K\{|p-q|^2:p,q\in P\}\), and \(1\in V\). Thus
\[
 \boxed{\quad V\text{ is a field}\quad\text{or}\quad r\le 2s.\quad}
\]
If the field alternative holds by the high-rank criterion, \(P\) is contained in a translate of a three-dimensional positive-definite metric space over \(V\). The bound \(2s\) is sharp even under the no-four-on-a-diameter-one-circle condition (example below).

This strengthens the elementary \(r\le3s\), maximal-rank field-closure statement and \(s=2,\ r\ge5\) special case of the previous A59 result, [pencil-codegree-agent59.md](pencil-codegree-agent59.md). It applies uniformly to arbitrary real fields, not just algebraic coefficients, and uses no point-circle incidence estimates.

## Proof

We use the linear Kneser theorem of Hou–Leung–Xiang, *A generalization of an addition theorem of Kneser*, J. Number Theory 97 (2002), 1–9, DOI [10.1006/jnth.2002.2793](https://doi.org/10.1006/jnth.2002.2793): for finite-dimensional nonzero subspaces \(A,B\) of a separable field extension, the dimension of their product span is at least \(\dim A+\dim B-\dim H\), where \(H\) is its stabilizer field. Characteristic zero guarantees the required separability of algebraic elements, including when the ambient extension is transcendental.

### 1. Orthogonal coordinates and one large product space

Assume \(r>(d-1)s\). Choose \(u_1,\ldots,u_d\in W\) nonzero and mutually orthogonal, successively using the fact that the kernel of \(k\) scalar-product maps into \(V^k\) has dimension at least \(r-ks>0\) for \(k<d\). Set \(h_i=|u_i|^2>0\).

Write vectors in these real coordinates. For each axis \(i\), let \(P_i\) be the \(K\)-space of possible \(i\)-th coordinates in \(W\), and \(A_i\) the \(K\)-space of coordinates of vectors of \(W\) supported only on axis \(i\). Both contain \(1\) and \(A_i\subset P_i\). Write \(p_i=\dim_KP_i\), \(a_i=\dim_KA_i\). Pairing with \(u_i\) gives \(h_i P_i\subset V\), so \(p_i\le s\). Pairing pure-axis vectors with all \(W\) gives
\[
 h_i\operatorname{span}_K(A_i P_i)\subset V.
\]
Projecting onto all coordinates except \(i\) gives
\[
 r\le a_i+\sum_{j\ne i}p_j.
\]
Relabel axes so \(p=p_1=\max_i p_i\) and let \(X=h_1\operatorname{span}_K(A_1P_1)\). Define
\[
 E=\{t\in\mathbb R:tX\subset X\}.
\]
It is a field containing \(K\): nonzero scalar multiplication preserving \(X\) is injective, hence surjective, so inverses preserve \(X\). Also \(E\) has finite \(K\)-dimension \(e\) since multiplication by any nonzero \(x\in X\) embeds it into \(X\). Write \(m=\dim_E X\), \(c=s-me\ge0\). Let \(a'=\dim_E(EA_1)\), \(p'=\dim_E(EP_1)\), where notation means linear span over \(E\).

The product span over \(E\) of these two spaces is \(h_1^{-1}X\), whose stabilizer is exactly \(E\). Apply linear Kneser **over \(E\)**:
\[
 a'+p'\le m+1.
\]
Because both original spaces contain 1, \(p'\le m\). Also \(p\le ep'\), \(a_1\le ea'\), and hence
\[
 r\le a_1+(d-1)p\le e\bigl(m+1+(d-2)p'\bigr).
\]
If \(p'\le m-1\), this is at most \(e((d-1)m+3-d)\le(d-1)s\), contradiction. Therefore \(p'=m,\ a'=1\). In particular \(A_1\subset E,\ p\le me\).

The dimension bound for axis 1 now gives, for every \(j\ne1\),
\[
 p_j\ge r-e-(d-2)me>(m-1)e+(d-1)c.
\]
It holds also for \(j=1\) by maximality. For all \(j\),
\[
 a_j\ge r-(d-1)me>(d-1)c.
\]

### 2. Propagate the same stabilizer to every coordinate

For any axis \(j\) and nonzero \(a,b\in A_j\), consider the two kernels
\[
 L_a=\{x\in P_j:h_j ax\in X\},\qquad
 L_b=\{x\in P_j:h_j bx\in X\}.
\]
Their codimensions over \(K\) in \(P_j\) are at most \(c\), by the maps to \(V/X\). Thus their intersection has \(K\)-dimension at least \(p_j-2c>(m-1)e\), since \(d\ge3\). It is contained in the intersection of the two \(m\)-dimensional \(E\)-spaces \(h_j^{-1}a^{-1}X\) and \(h_j^{-1}b^{-1}X\). Those spaces must coincide (distinct such spaces have intersection dimension at most \(m-1\) over \(E\)). Consequently \(a/b\) stabilizes \(X\), so \(a/b\in E\). Taking \(b=1\) proves \(A_j\subset E\).

For any \(x\in P_j\), the map \(A_j\to V/X,\ a\mapsto h_j ax+X\) has a nonzero kernel since \(a_j>c\). Choose a nonzero \(a\) there. Because \(a\in E\) and \(X\) is an \(E\)-space, \(h_j x\in X\). Hence
\[
 P_j\subset S_j:=h_j^{-1}X,\qquad \dim_E S_j=m.
\]
Each \(S_j\) contains \(1\).

### 3. Two-coordinate slices exclude \(m\ge2\)

Use three distinct axes 1,2,3. Let \(B\) be the third-coordinate projection of the subspace of \(W\) supported on \(\{1,3\}\); let \(C\) be the corresponding projection for support \(\{2,3\}\). Restricting the other \(d-2\) coordinates loses at most \((d-2)me\) dimensions; the kernel of the remaining third-coordinate projection is a pure-axis space of dimension at most \(e\). Hence
\[
 \dim_K B,\dim_K C\ge r-(d-2)me-e>(m-1)e+(d-1)c.
\]
The two types of vectors share only axis 3, so \(h_3BC\subset V\) elementwise. Also \(B,C\subset S_3\). For any nonzero \(b\in B\), the kernel of \(C\to V/X,\ x\mapsto h_3bx+X\) has dimension at least \(\dim_K C-c>(m-1)e\). That kernel is inside \(S_3\cap b^{-1}S_3\). Therefore \(S_3=b^{-1}S_3\); equivalently \(b\in E\).

It follows that \(B\subset E\). If \(m\ge2\), this contradicts \(\dim_K B>(m-1)e\ge e\). Thus \(m=1\).

Now each \(S_i\) is an \(E\)-line containing 1, hence \(S_i=E\), so \(P_i\subset E\) and \(h_iE=X\). Every scalar product of two vectors of \(W\) is a sum of elements of \(X\), giving \(V\subset X\). Since \(X\subset V\) by construction, \(V=X=h_1E\). Thus \(s=e\), proving the claim. If \(1\in V\), then \(h_1E=E\), so \(V=E\).

## Sharpness in dimension three

Let \(K=\mathbb Q\) and take the integer symmetric tridiagonal matrix
\[
 B=\begin{pmatrix}0&1&0&0\\1&1&1&0\\0&1&0&1\\0&0&1&0\end{pmatrix}.
\]
Its characteristic polynomial, by the tridiagonal determinant recurrence, is
\[
 f(z)=z^4-z^3-3z^2+z+1.
\]
Modulo 2 it becomes \(z^4+z^3+z^2+z+1\), irreducible over \(\mathbb F_2\): no linear roots and the only irreducible quadratic \(z^2+z+1\) does not divide it (remainder \(z+1\)). Thus \(f\) is irreducible over \(\mathbb Q\) and separable. The least eigenvalue \(\lambda\) of \(B\) is negative, since the quadratic form evaluated at \((1,-1,0,0)\) is \(-1\). Put \(\alpha=-1/\lambda>0\). This has degree 4 over \(\mathbb Q\).

The matrix \(G=I_4+\alpha B\) is positive semidefinite of rank 3 (all eigenvalues distinct, and the least gives zero). Realize it as the Gram matrix of columns \(t_1,\dots,t_4\in\mathbb R^3\). No nonzero rational vector lies in its kernel: if such a vector \(v\) existed, \(Bv=\lambda v\) would make \(\lambda\) rational by any nonzero coordinate. Thus the rational span of the \(t_i\) has dimension 4. Their scalar products span exactly \(V=\mathbb Q+\mathbb Q\alpha\), since the first diagonal entry is 1 and the first off-diagonal entry is \(\alpha\). This is not a field, by degree 4. Moreover \(|t_1|=1\).

If desired choose \(P=\{0,t_1,N_2t_2,N_3t_3,N_4t_4\}\) with successively large positive integers \(N_i\) such that every new point has distance greater than 1 from every earlier point. This does not change \(W\) or \(V\), keeps the unit pair, and ensures no four points lie on a diameter-one circle. Therefore \(r=4=2s\) is attained in the precise admissible setting.

The determinant recurrence and irreducibility check are exact; no numerical eigenvalue estimates are needed.

## Consequences and limits for #4983

* Non-field Gram coefficient spaces over any real base field cannot have affine coefficient rank greater than twice their scalar-product dimension. This eliminates the entire \(2s<r<3s\) non-field gap left by the former maximal-rank closure.
* If \(r>2s\) and a unit pair exists, all positions lie in one translate of a diagonal positive-definite \(V\)-metric on \(V^3\), with \(V/K\) a genuine degree-\(s\) field extension. Hence high coefficient rank does not create non-field metric cases; it reduces to a number-field problem when \(K=\mathbb Q\).
* At \(r=2s\), non-field cases are genuinely possible. Thus no improvement to the coefficient-rank threshold alone can handle every high-dimensional coefficient representation.
* This does not imply the conjectural \(O(n^{4/3})\) bound for arbitrary finite configurations. Arbitrarily large field degrees, unbounded coefficient-space dimensions, and the full same-field circle-incidence bottleneck remain. No completed solution of the original problem is claimed.
