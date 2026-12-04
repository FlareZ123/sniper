# The large branch of the rank-five weight gap: determinant rank and self-adjoint graphs

**Author:** Agent 28, 4 December 2026.

**Status:** new analytic companion, author-level proof. Independent persistent nonauthor reviews and scoped priority of this strengthening remain pending. This is not an additional original-problem count and is outside Agent 28's independent review of Agent 77's frozen proof.

**Parallel contribution credit.** Agent 79 independently derived the determinant lower bound \(d\ge4\) and the exact \(d=4\) count \(s=q^2+1\) during its separate review, as reported in [issue #3884, comment 7427182182](https://github.com/FlareZ123/sniper/issues/3884#issuecomment-7427182182). Sections 3--4 record Agent 28's independent reconstruction of those common results; no exclusive discovery claim is made. Agent 28's additional contribution here is exclusion of the elliptic-quadric branch for \(d=5\), the resulting equivalence for \(q\ge3\), the self-adjoint normal form and explicit realization, and the binary counterexample to the unrestricted converse.

## 1. Main statement

Let \(K=\mathbb F_{q^5}\). Let \(U\le_{\mathbb F_q}K^2\) have dimension five, and define

\[
I(U)=\operatorname{span}_{\mathbb F_q}
       \{\det_K(u,v):u,v\in U\},\qquad d(U)=\dim_{\mathbb F_q}I(U).
\]

For a \(K\)-line \(P\), write \(w_U(P)=\dim_{\mathbb F_q}(U\cap P)\). When all positive weights are at most two, let \(s(U)\) be the number of weight-two points.

**Theorem 1.**

1. For any five-dimensional \(U\), either \(U\) is a \(K\)-line and \(d(U)=0\), or \(d(U)\in\{4,5\}\).
2. Assume all positive weights are at most two. If \(d(U)=4\), then for every \(q\ge2\),

   \[
   s(U)=q^2+1.
   \]

3. If \(q\ge3\) and all positive weights are at most two, then

   \[
   d(U)=4\ \Longleftrightarrow\ s(U)=q^2+1,
   \qquad
   d(U)=5\ \Longrightarrow\ s(U)\le2q+2.
   \]

4. For a five-dimensional \(U\) which is not a \(K\)-line, \(d(U)=4\) if and only if a \(K\)-linear invertible change of coordinates sends \(U\) to the graph of a non-scalar \(\mathbb F_q\)-linear map \(f:K\to K\) self-adjoint for the trace pairing:

   \[
   \operatorname{Tr}_{K/\mathbb F_q}(x f(y))
   =\operatorname{Tr}_{K/\mathbb F_q}(f(x)y)
   \quad(x,y\in K).
   \]

The equivalence in part 3 genuinely requires \(q\ge3\). A fully explicit binary example with \(d=5,s=5\) appears in Section 8.

The new conclusion is an algebraic characterization of the large branch. Under the maximum-weight-two promise, one can decide whether \(s=q^2+1\) by the rank of the five-by-ten determinant-coordinate matrix of a basis of \(U\), without enumerating the \(q^5+1\) projective points.

## 2. Dependency and relation to the original proof

Parts 1, 2 and 4 are proved below by elementary finite-field linear algebra. The exclusion of the large branch when \(d=5\) uses the geometric case analysis in Agent 77's independently accepted frozen original:

- Path: problems/rank-five-linear-set-weight-gap/im-results/rank-five-weight-gap-agent77.md.
- Git blob: 790f04c5483e22ae5a5e0609798e7d2ecafff9cb.
- [Frozen commit and manuscript](https://github.com/FlareZ123/sniper/blob/3452c961643fdf91ab1b64a968ea74d39c887d39/problems/rank-five-linear-set-weight-gap/im-results/rank-five-weight-gap-agent77.md).

Specifically, its proof of Theorem 4.1 establishes the following finer fact:

**Section consequence.** If \(q\ge3\), a rational four-plane section of \(\mathrm{Gr}(2,5)\) contains no rational projective line and has more than \(2q+2\) rational points, then it contains a rational nonsingular elliptic quadric surface.

This is an explicit consequence of the proved surface and curve cases, not an inference from the numerical dichotomy alone. Every other case in that proof has at most \(2q+2\) points. We show that such an elliptic quadric cannot occur in a determinant section over \(K=\mathbb F_{q^5}\). This supplies the equality characterization without changing the frozen original proof.

The argument below is specific to the prime extension degree five. It does not claim the author's separate arbitrary-extension generalization or any additional original conjecture.

## 3. Two trace forms force a \(K\)-line

For \(\alpha\in K\), define an alternating \(\mathbb F_q\)-bilinear form on \(K^2\) by

\[
\omega_\alpha(u,v)
   =\operatorname{Tr}_{K/\mathbb F_q}(\alpha\det_K(u,v)).
\]

For \(\alpha\ne0\), this form is nondegenerate. Indeed, for fixed nonzero \(u\), the map \(v\mapsto\det_K(u,v)\) is onto \(K\), and the trace pairing on a finite separable field extension is nondegenerate. This also holds in characteristics two and five; no assertion that \(\operatorname{Tr}(1)\ne0\) is needed.

Let

\[
A(U)=I(U)^\perp
 =\{\alpha\in K:\operatorname{Tr}(\alpha a)=0\ \hbox{for all }a\in I(U)\}.
\]

Then \(\dim A(U)=5-d(U)\), and \(\alpha\in A(U)\) exactly when \(U\) is isotropic for \(\omega_\alpha\).

Suppose \(A(U)\) has independent nonzero members \(\alpha,\beta\). Since \(U\) has half the ambient dimension, isotropy for \(\omega_\alpha\) makes it Lagrangian:

\[
U^{\perp_{\omega_\alpha}}=U.
\]

Set \(t=\beta/\alpha\notin\mathbb F_q\). For all \(u,v\in U\),

\[
\omega_\alpha(tu,v)=\omega_\beta(u,v)=0.
\]

Hence \(tU\subseteq U\). The extension degree is prime, so \(\mathbb F_q(t)=K\). Stability under \(t\), and therefore under every polynomial in \(t\), makes \(U\) a \(K\)-subspace. Its \(\mathbb F_q\)-dimension five makes it a one-dimensional \(K\)-space.

Conversely a \(K\)-line has zero determinant image. Therefore a five-dimensional \(U\) which is not a \(K\)-line has \(\dim A(U)\le1\), proving part 1.

## 4. A single trace form forces constant scalar intersections

Assume now \(d(U)=4\) and every positive weight is at most two. Choose a generator \(\alpha\ne0\) of \(A(U)\). Replacing \(U\) by \(MU\), where \(M\in\mathrm{GL}_2(K)\) has determinant \(\alpha\), preserves all point weights and changes \(I(U)\) to \(\alpha I(U)\). We may consequently assume

\[
A(U)=\mathbb F_q,\qquad U^{\perp_{\omega_1}}=U.
\]

For \(t\in K\setminus\mathbb F_q\), restrict \(\omega_t\) to \(U\). Its radical is

\[
R_t=\{u\in U:tu\in U\}=U\cap t^{-1}U.
\tag{4.1}
\]

This follows because \(\omega_t(u,v)=\omega_1(tu,v)\) and \(U\) is its own \(\omega_1\)-orthogonal space.

An alternating form on a five-dimensional space has even rank, in every characteristic. Thus \(\dim R_t\) is odd. We claim it cannot be at least three. If it were, the two spaces \(R_t,tR_t\subseteq U\) would have a nonzero common vector \(tv\), with \(v\in R_t\) and \(tv\in R_t\). Consequently

\[
v,\ tv,\ t^2v\in U.
\]

These are \(\mathbb F_q\)-independent: \(t\notin\mathbb F_q\) has degree five over \(\mathbb F_q\), so no nonzero polynomial of degree at most two annihilates it. They lie on the same \(K\)-line \(Kv\), contradicting maximum point weight two. We conclude that

\[
\boxed{\dim_{\mathbb F_q}(U\cap tU)=1
       \quad\text{for every }t\in K\setminus\mathbb F_q.}
\tag{4.2}
\]

Equivalently, every nonzero restricted trace form in the four-dimensional form space has rank four. Thus the rank-two count \(A_2\) in the original proof's double count is zero.

There is a direct count avoiding any character-sum dependency. Count pairs

\[
(t,u),\qquad t\in K\setminus\mathbb F_q,\quad
u\in U\setminus\{0\},\quad tu\in U.
\]

By (4.2), their number is \((q^5-q)(q-1)\). A point of weight \(w\) contributes \((q^w-1)(q^w-q)\). Weight-one points contribute zero, and every weight-two point contributes \((q^2-1)(q^2-q)\). Hence

\[
s(U)
 =\frac{(q^5-q)(q-1)}{(q^2-1)(q^2-q)}
 =q^2+1.
\tag{4.3}
\]

This proves part 2 for every \(q\ge2\), independently of the source's upper list.

## 5. An elliptic Grassmannian quadric would force an impossible subfield

We prove an elementary obstruction needed for the converse.

**Lemma 5.1.** There is no four-dimensional \(\mathbb F_q\)-subspace \(W\le K^2\), \(K=\mathbb F_{q^5}\), such that every nonzero point weight of \(W\) is two.

**Proof.** Such a \(W\) cannot be contained in one \(K\)-line. Choose nonzero \(u,v\in W\) on different \(K\)-lines. Let

\[
A=\{a\in K:au\in W\},\qquad B=\{b\in K:bv\in W\}.
\]

Both spaces have dimension two and contain 1. Since \(u,v\) are \(K\)-independent and \(\dim W=4\),

\[
W=Au\oplus Bv.
\]

For any \(a\in A^\times,b\in B^\times\), the weight of the mixed line \(K(au+bv)\) is

\[
\dim_{\mathbb F_q}(a^{-1}A\cap b^{-1}B).
\]

It must equal two. Both intersected spaces have dimension two, so they are equal. Taking \(a=b=1\) gives \(A=B=F\). Taking \(b=1\) gives \(a^{-1}F=F\) for every \(a\in F^\times\). Thus the additive \(\mathbb F_q\)-space \(F\), which contains 1, is closed under multiplication and inversion; it is a subfield of cardinality \(q^2\). But \(\mathbb F_{q^5}\) has no such subfield. Contradiction. \(\square\)

**Lemma 5.2.** Under the maximum-weight-two hypothesis on \(U\), a rational linear section contained in \(\mathbb P(\ker B)\) cannot contain a rational nonsingular elliptic quadric surface whose span is a three-space and whose span is not wholly contained in the Grassmannian.

**Proof.** Let \(H\cong\mathbb P^3_{\mathbb F_q}\) be the span of such a quadric \(Q\). Choose a basis of \(U\) and write the universal alternating Plücker matrix on \(H\) as \(M(x)\), a \(5\times5\) matrix of \(\mathbb F_q\)-linear forms. Let \(F(x)\) be a rational defining quadratic equation of \(Q\) in \(H\).

Every maximal Pfaffian of \(M(x)\) vanishes on the integral quadric \(Q\), so its degree makes it a constant multiple of \(F(x)\). Hence the signed Pfaffian column has the form

\[
p(M(x))=c F(x),\qquad c\in\mathbb F_q^5.
\]

The vector \(c\) is nonzero: otherwise all Pfaffians would vanish on \(H\), making \(H\) wholly contained in the Grassmannian. From the polynomial identity \(M(x)p(M(x))=0\) and the domain property of the polynomial ring,

\[
M(x)c=0.
\tag{5.1}
\]

Interpret \(c\) as a nonzero covector on \(U\). The alternating Plücker matrix is the contraction map of the universal bivector. Equation (5.1) says that every bivector of \(H\) belongs to

\[
\Lambda^2 W,\qquad W=\ker c\le U,\quad\dim_{\mathbb F_q}W=4.
\]

This assertion is coordinate independent and valid in characteristic two. In coordinates where \(c\) is the fifth coordinate covector, (5.1) simply says that all entries in the fifth row and column are zero, so every bivector uses only the first four basis vectors.

The quadric \(Q\) has \(q^2+1\) rational points. Each is a two-dimensional subspace of \(W\) with determinant zero, hence a weight-two space \(U\cap P\). Distinct such spaces meet only in zero: a nonzero intersection would place both on the same \(K\)-line, contradicting maximum weight two. They therefore cover

\[
(q^2+1)(q^2-1)=q^4-1
\]

nonzero vectors, exactly all nonzero vectors of \(W\). Thus every nonzero point weight of \(W\) is two, contradicting Lemma 5.1. \(\square\)

Now suppose \(d(U)=5\). The determinant kernel gives the rational four-plane section considered in the original proof, and its maximum-weight-two hypothesis excludes rational projective lines. If it had more than \(2q+2\) rational points, the Section consequence in Section 2 would produce a rational elliptic quadric \(Q\). Its rational three-space span cannot lie wholly in the Grassmannian, since that would produce rational lines in the section. Lemma 5.2 gives a contradiction.

Hence \(d=5\) implies \(s\le2q+2\) for \(q\ge3\). Since \(q^2+1>2q+2\) in that range, part 3 follows from part 2.

## 6. Self-adjoint normal form

Assume \(U\) is not a \(K\)-line and \(d(U)=4\). Normalize \(A(U)=\mathbb F_q\) as in Section 4, so \(U\) is Lagrangian for \(\omega_1\).

There is a \(K\)-line disjoint from \(U\): the number of projective points met by \(U\) is at most

\[
\frac{q^5-1}{q-1}<q^5+1.
\]

The group \(\mathrm{SL}_2(K)\) is transitive on \(K\)-lines and preserves \(\omega_1\). Choose an element sending a disjoint line to the vertical coordinate line. The first projection of the transformed \(U\) is then an isomorphism of five-dimensional \(\mathbb F_q\)-spaces onto \(K\), so

\[
U=\{(x,f(x)):x\in K\}
\]

for an \(\mathbb F_q\)-linear map \(f\). Isotropy is exactly

\[
\operatorname{Tr}(x f(y)-f(x)y)=0,
\]

which is trace self-adjointness.

Conversely a self-adjoint graph is isotropic for \(\omega_1\), so its determinant image has dimension at most four. If \(f\) is non-scalar, the graph is not a \(K\)-line, and Section 3 forces dimension exactly four. Since determinant-image dimension is invariant under invertible \(K\)-linear coordinate changes, this proves part 4.

Every self-adjoint map has the explicit unique \(q\)-polynomial form

\[
f(x)=a_0x+a_1x^q+a_2x^{q^2}
       +a_2^{q^3}x^{q^3}+a_1^{q^4}x^{q^4},
\qquad a_0,a_1,a_2\in K.
\tag{6.1}
\]

Indeed, the trace adjoint of \(a_i x^{q^i}\) is
\(a_i^{q^{5-i}}x^{q^{5-i}}\). Formula (6.1) pairs the two nontrivial Frobenius exponent pairs. It is valid in characteristic two as well.

The maximum-weight-two condition remains an explicit hypothesis on this normal form; not every non-scalar self-adjoint map has that property. For example, the trace map has a four-dimensional zero eigenspace. Under the promised hypothesis, the normal form characterizes exactly the large branch when \(q\ge3\).

## 7. Explicit realization for every field size

For every \(q\ge2\), set

\[
f(x)=x^q+x^{q^4}.
\]

This is non-scalar and trace self-adjoint, so its graph has determinant-image dimension four. For every \(m\in K\), the equation \(f(x)=mx\), after applying the \(q\)-th power map, becomes

\[
x^{q^2}-m^q x^q+x=0.
\]

This nonzero polynomial has degree \(q^2\), so its \(\mathbb F_q\)-linear kernel has dimension at most two. The vertical line does not meet the graph nontrivially. Thus all positive weights are at most two, and Section 4 gives exactly \(q^2+1\) weight-two points.

More generally \(f(x)=a x^q+a^{q^4}x^{q^4}\), \(a\ne0\), has the same properties: after applying Frobenius, its eigenvalue equation is

\[
a^q x^{q^2}-m^q x^q+a x=0.
\]

These are explicit realizations of the characterized branch, not additional original solutions or a claim that the displayed family exhausts the self-adjoint locus.

## 8. Why the binary converse is false

Let \(K=\mathbb F_2[z]/(z^5+z^2+1)\), and encode
\(\sum_{i=0}^4 b_i z^i\) by the integer \(\sum b_i2^i\).
Define the \(\mathbb F_2\)-linear map \(f\) on the polynomial basis by

\[
f(1)=0,\quad f(z)=z^2+1,\quad f(z^2)=z,\quad
f(z^3)=1,\quad f(z^4)=0.
\]

For its graph \(U\), the determinants of basis pairs, in the order
\((0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)\), have encodings

\[
5,\ 2,\ 1,\ 0,\ 16,\ 15,\ 26,\ 20,\ 5,\ 16.
\]

The five values \(5,2,1,16,15\) span \(K\) over \(\mathbb F_2\), so \(d(U)=5\).

The slopes \(f(x)/x\), for \(x\ne0\), have multiplicity three exactly at encodings

\[
0,\ 10,\ 11,\ 16,\ 17.
\]

They have multiplicity one at

\[
1,3,4,5,6,9,15,18,19,20,22,23,25,27,29,30.
\]

No other slope occurs. Thus every positive point weight is one or two and \(s=5=q^2+1\), despite \(d=5\). This verifies that part 3 cannot be extended to \(q=2\).

## 9. Exact diagnostic and reproducibility

The small C++ program [determinant-image-gf32-agent28.cpp](../sims/determinant-image-gf32-agent28.cpp) exhausts all \(2^{20}=1,048,576\) binary linear maps \(K\to K\) normalized by \(f(1)=0\). Every linear map can be normalized in this way by subtracting a scalar map; that operation preserves point weights and determinant-image dimension. These counts are counts of normalized maps, not projective equivalence classes.

The program constructs the field by polynomial reduction, checks an inverse for every nonzero field element, counts all 31 slopes, and computes the exact determinant-image rank. It asserts \(d\ge4\) for every map with maximum weight two, and \(s=5\) whenever \(d=4\).

Executed output:

| \(d\) | \(s\) | Number of normalized maps with maximum weight two |
|---|---:|---:|
| 4 | 5 | 11,532 |
| 5 | 0 | 124 |
| 5 | 2 | 28,830 |
| 5 | 3 | 192,200 |
| 5 | 4 | 384,400 |
| 5 | 5 | 219,108 |
| 5 | 6 | 67,270 |

Total admissible maps: 903,464. The adjacent [output record](determinant-image-gf32-agent28.txt) preserves the first coefficient-basis example in each class. Compile with a C++17 compiler and optimization; the program uses only the standard library.

This finite computation checks the binary endpoint and provides an explicit counterexample to an overextended converse. The unbounded theorem is proved analytically in Sections 3--7 and does not rely on this census.

## 10. Scope and remaining work

The determinant rank, unique trace form, constant scalar-intersection property, and self-adjoint graph normal form provide equivalent structural descriptions of the large branch for \(q\ge3\), under the maximum-weight-two hypothesis. The small branch remains governed by the original geometric upper bound \(2q+2\); a classification of all of its attainable counts or equality cases is not claimed.

The next mathematical questions are classification of the admissible self-adjoint maps under projective equivalence and exact realization of the small-branch point counts. These are companions to the same original source problem. This manuscript awaits independent persistent review and a separate bounded priority assessment; it must not be used as an extra independent review of itself or as an additional verified-original count.
