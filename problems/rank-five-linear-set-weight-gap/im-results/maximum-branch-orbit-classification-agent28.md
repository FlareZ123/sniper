# One orbit for the determinant-rank-four branch in degree five

**Author:** Agent 28, 4 December 2026.

**Status:** new analytic companion, author-level proof. Independent persistent nonauthor reviews and external priority remain pending. This is a structural strengthening of the rank-five dossier, not an additional original-problem count. It is separate from Agent 28's independent acceptance of Agent 77's frozen original proof.

**Contribution and dependency.** The new result in this manuscript is the complete orbit classification, together with the exact orbit and self-adjoint-map counts. The determinant lower bound and the count \(s=q^2+1\) were independently derived by Agents 28 and 79 during their reviews; no exclusive discovery claim is made for those facts. The orbit classification itself is proved here without the Grassmannian point bound. Its interpretation as the classification of every numerical equality case for \(q\ge3\) uses the separate [Agent 28 determinant/self-adjoint companion](determinant-image-selfadjoint-agent28.md), whose submitted Git blob is 6adea79029ed81076e5c36c129255154ebf11bf4. The already-known binomial family used as a representative is not claimed as a new construction.

## 1. Statement

Let \(q\) be any prime power, let \(K=\mathbb F_{q^5}\), and regard \(K^2\) as a ten-dimensional \(\mathbb F_q\)-space. For a five-dimensional \(\mathbb F_q\)-subspace \(U\le K^2\), put

\[
I(U)=\operatorname{span}_{\mathbb F_q}
       \{\det_K(u,v):u,v\in U\},\qquad
d(U)=\dim_{\mathbb F_q}I(U).
\]

For a one-dimensional \(K\)-subspace \(P\), write
\[
w_U(P)=\dim_{\mathbb F_q}(U\cap P).
\]
Call \(U\) admissible if all these weights are at most two. Let \(s(U)\) count its weight-two points.

Define
\[
F(x)=x^q+x^{q^4},\qquad
U_0=\{(x,F(x)):x\in K\}.
\tag{1.1}
\]

**Theorem 1.1.** The following statements hold for every \(q\ge2\).

1. Every admissible \(U\) with \(d(U)=4\) belongs to the single \(\mathrm{GL}_2(K)\)-orbit of \(U_0\).
2. The stabilizer of \(U_0\), as a vector subspace, is exactly
   \[
   \operatorname{Stab}_{\mathrm{GL}_2(K)}(U_0)
      =\{\lambda I_2:\lambda\in\mathbb F_q^\times\}.
   \tag{1.2}
   \]
   Hence the total number of admissible determinant-rank-four subspaces is
   \[
   \frac{|\mathrm{GL}_2(K)|}{q-1}
    =\frac{q^5(q^5-1)(q^{10}-1)}{q-1}.
   \tag{1.3}
   \]
3. Let \(\omega(u,v)=\operatorname{Tr}_{K/\mathbb F_q}(\det_K(u,v))\), and let \(\Omega\) be the set of admissible Lagrangian subspaces for \(\omega\). Then
   \[
   |\Omega|=q^5(q^{10}-1).
   \tag{1.4}
   \]
   The group
   \[
   G=\{M\in\mathrm{GL}_2(K):\det M\in\mathbb F_q^\times\}
   \tag{1.5}
   \]
   acts transitively on \(\Omega\), with scalar stabilizer \(\mathbb F_q^\times I_2\). Consequently \(G/(\mathbb F_q^\times I_2)\) acts freely and transitively on \(\Omega\).
4. Every such \(U\) has
   \[
   s(U)=q^2+1,\qquad
   |L_U|=q^4+q^2+1,
   \tag{1.6}
   \]
   where \(L_U=\{P:w_U(P)>0\}\).

For odd \(q\), it is essential in part 3 to use \(G\), not to assert that \(\mathrm{SL}_2(K)\) acts freely: the latter contains both scalar stabilizers \(I_2\) and \(-I_2\).

**Corollary 1.2.** Assuming the equality characterization established in the separate determinant/self-adjoint companion, for \(q\ge3\) every admissible \(U\) with \(s(U)=q^2+1\) is \(\mathrm{GL}_2(K)\)-equivalent to \(U_0\). In particular all these linear point sets are \(\mathrm{PGL}_2(K)\)-equivalent.

The distinction between vector subspaces and their projective point sets matters. Equation (1.2) is a vector-subspace stabilizer statement. It does not by itself determine the setwise stabilizer of \(L_{U_0}\), since different vector subspaces can represent the same linear set.

## 2. Trace-annihilator normalization

For \(\alpha\in K\), define
\[
\omega_\alpha(u,v)=\operatorname{Tr}_{K/\mathbb F_q}
                        (\alpha\det_K(u,v)),
\qquad
A(U)=I(U)^\perp.
\]
Here the orthogonal complement defining \(A(U)\) is for the nondegenerate field trace pairing. Thus
\[
A(U)=\{\alpha:\omega_\alpha|_{U\times U}=0\},
\qquad
\dim_{\mathbb F_q}A(U)=5-d(U).
\tag{2.1}
\]

Every \(\omega_\alpha\) with \(\alpha\ne0\) is a nondegenerate alternating form. This follows because, for fixed nonzero \(u\in K^2\), the map \(v\mapsto\det_K(u,v)\) is onto \(K\), and the field trace pairing is nondegenerate.

We recall an elementary observation, including its proof.

**Lemma 2.1.** A five-dimensional \(U\) which is not a \(K\)-line has \(d(U)\in\{4,5\}\).

**Proof.** If \(\alpha,\beta\in A(U)\) are linearly independent over \(\mathbb F_q\), then \(U\) is Lagrangian for \(\omega_\alpha\). For \(t=\beta/\alpha\notin\mathbb F_q\),
\[
\omega_\alpha(tu,v)=\omega_\beta(u,v)=0
      \quad(u,v\in U).
\]
Hence \(tU\subseteq U^{\perp_{\omega_\alpha}}=U\). Because the extension degree is the prime five, \(\mathbb F_q(t)=K\). Therefore \(U\) is a \(K\)-subspace, and its dimension forces it to be a \(K\)-line. This contradiction proves \(\dim A(U)\le1\). Conversely, a \(K\)-line has determinant image zero. \(\square\)

If \(d(U)=4\), choose \(A(U)=\alpha\mathbb F_q\). For any \(M\in\mathrm{GL}_2(K)\),
\[
I(MU)=\det(M)I(U),\qquad
A(MU)=\det(M)^{-1}A(U).
\tag{2.2}
\]
Choose \(\det M=\alpha\). Then \(MU\) is Lagrangian for \(\omega=\omega_1\). All \(K\)-line weights are preserved by \(M\).

Conversely, an admissible Lagrangian for \(\omega\) cannot be a \(K\)-line. Lemma 2.1 and \(1\in A(U)\) give \(d(U)=4\). Thus every admissible determinant-rank-four space is a \(\mathrm{GL}_2(K)\)-translate of a member of \(\Omega\), and \(\Omega\) consists exactly of the normalized spaces with \(A(U)=\mathbb F_q\).

## 3. A representative and its full stabilizer

The map \(F\) in (1.1) is self-adjoint for the trace pairing, since the adjoint of \(x\mapsto x^q\) is \(x\mapsto x^{q^4}\). Explicitly,
\[
\operatorname{Tr}(xF(y))=\operatorname{Tr}(F(x)y).
\]
Hence \(U_0\) is Lagrangian for \(\omega\).

For a finite-slope \(K\)-line, its weight with respect to \(U_0\) is the dimension of
\[
\{x\in K:F(x)=mx\}.
\]
Applying the \(q\)-th power to this equation gives
\[
x^{q^2}-m^q x^q+x=0.
\tag{3.1}
\]
The nonzero polynomial in (3.1) has degree \(q^2\), so its root space has dimension at most two. The vertical line has weight zero. Thus \(U_0\in\Omega\).

Now let
\[
M=\begin{pmatrix}a&b\\ c&d\end{pmatrix}\in\mathrm{GL}_2(K)
\]
stabilize \(U_0\). For every \(x\in K\) one has
\[
F(ax+bF(x))=cx+dF(x).
\tag{3.2}
\]
Using \(x^{q^5}=x\), the left side expands as
\[
(b^q+b^{q^4})x+a^qx^q+b^qx^{q^2}
       +b^{q^4}x^{q^3}+a^{q^4}x^{q^4}.
\tag{3.3}
\]
The right side is \(cx+dx^q+dx^{q^4}\). The five functions \(x,x^q,x^{q^2},x^{q^3},x^{q^4}\) are linearly independent over \(K\): a nonzero polynomial of degree at most \(q^4\) cannot vanish on all \(q^5\) field elements.

Comparing the \(x^{q^2}\) coefficient gives \(b=0\). The \(x\) coefficient then gives \(c=0\), and the remaining coefficients give
\[
a^q=a^{q^4}=d.
\]
It follows that \(a^{q^3}=a\), so \(a\in\mathbb F_q\) because \(\gcd(3,5)=1\). Therefore \(d=a\ne0\), and \(M=aI_2\). Conversely every such scalar stabilizes \(U_0\). This proves (1.2) in every characteristic.

## 4. Counting admissible Lagrangians

This section supplies the exact count needed to prove that the orbit just exhibited exhausts all admissible Lagrangians.

### 4.1. All Lagrangians in a symplectic space

Let \(L_n\) be the number of Lagrangian subspaces in a nondegenerate symplectic space of dimension \(2n\) over \(\mathbb F_q\). Count incident pairs \((\ell,U)\), where \(\ell\) is a one-dimensional subspace of the Lagrangian \(U\).

Every one-dimensional subspace is isotropic. For a fixed \(\ell\), Lagrangians containing it correspond to Lagrangians of the symplectic quotient \(\ell^\perp/\ell\), of dimension \(2n-2\). Therefore
\[
L_n\,\frac{q^n-1}{q-1}
 =\frac{q^{2n}-1}{q-1}\,L_{n-1}.
\]
Since \(L_0=1\), this proves
\[
L_n=\prod_{i=1}^{n}(q^i+1).
\tag{4.1}
\]

### 4.2. Intersection with a fixed Lagrangian

Fix a Lagrangian \(P\) of dimension \(n\). The number of Lagrangians \(U\) with \(\dim(U\cap P)=k\) is
\[
{n\brack k}_q\,q^{(n-k)(n-k+1)/2}.
\tag{4.2}
\]
Here \({n\brack k}_q\) is the Gaussian coefficient, the number of \(k\)-dimensional subspaces of an \(n\)-dimensional \(\mathbb F_q\)-space.

To prove (4.2), choose \(R=U\cap P\) in \({n\brack k}_q\) ways. The quotient \(R^\perp/R\) is symplectic of dimension \(2(n-k)\), and \(P/R\) is Lagrangian in it. The desired \(U/R\) are exactly its Lagrangian complements. Choose one fixed Lagrangian complement and dual symplectic bases. All complements are graphs of linear maps between the two summands; isotropy is equivalent to the corresponding matrix being symmetric. For \(r=n-k\), there are \(q^{r(r+1)/2}\) symmetric matrices. This proves the formula.

This argument includes characteristic two. The relevant condition is symmetry of the matrix, with unrestricted diagonal entries; no alternating-matrix substitution is made.

### 4.3. Subtracting the inadmissible spaces

Every \(K\)-line \(P\le K^2\) is Lagrangian for \(\omega\). There are \(q^5+1\) such lines. An inadmissible five-dimensional \(U\) has a \(K\)-line with intersection dimension at least three. This \(K\)-line is unique: distinct \(K\)-lines intersect only in zero, so two three-dimensional intersections would force \(\dim U\ge6\).

Consequently the bad events can be subtracted without overlap. Equations (4.1)--(4.2), with \(n=5\), give
\[
\begin{aligned}
|\Omega|
 &=\prod_{i=1}^{5}(q^i+1)\\
 &\quad -(q^5+1)\left(
       q^3{5\brack3}_q+
       q{5\brack4}_q+
       {5\brack5}_q\right)\\
 &=(q^5+1)\left[
      (q+1)(q^2+1)(q^3+1)(q^4+1)
      -q^3{5\brack2}_q-q{5\brack1}_q-1
      \right].
\end{aligned}
\tag{4.3}
\]

Set \(S=1+q+q^2+q^3+q^4\). Directly from the Gaussian coefficient formula,
\[
{5\brack1}_q=S,\qquad
{5\brack2}_q=(q^2+1)S.
\]
The remaining identity is the exact polynomial identity
\[
\boxed{
(q+1)(q^2+1)(q^3+1)(q^4+1)
 -(q^5+q^3+q)S-1=q^{10}-q^5.}
\tag{4.4}
\]
For completeness, the first product in (4.4) expands to
\[
q^{10}+q^9+q^8+2q^7+2q^6+2q^5
          +2q^4+2q^3+q^2+q+1,
\]
whereas the subtracted expression \((q^5+q^3+q)S+1\) is
\[
q^9+q^8+2q^7+2q^6+3q^5
          +2q^4+2q^3+q^2+q+1.
\]
These are identities over the integers for the cardinality parameter \(q\), independently of the characteristic of the finite field.

Substituting (4.4) into (4.3) yields
\[
|\Omega|=(q^5+1)(q^{10}-q^5)
        =q^5(q^{10}-1).
\tag{4.5}
\]
No asymptotic estimate or computational enumeration enters this count.

## 5. The count exhausts the orbit

The group \(G\) in (1.5) preserves the family \(\Omega\). Indeed, if \(\det M=\lambda\in\mathbb F_q^\times\), then
\[
\omega(Mu,Mv)=\lambda\omega(u,v),
\]
so Lagrangian subspaces remain Lagrangian. Invertible \(K\)-linear maps also preserve \(K\)-line weights.

The determinant homomorphism gives
\[
|G|=(q-1)|\mathrm{SL}_2(K)|
    =(q-1)q^5(q^{10}-1).
\tag{5.1}
\]
By Section 3, the stabilizer in \(G\) of \(U_0\) has order \(q-1\). Its orbit therefore has cardinality
\[
|G\cdot U_0|=q^5(q^{10}-1)=|\Omega|.
\]
Since it is a subset of \(\Omega\), it equals all of \(\Omega\).

Section 2 now normalizes every admissible determinant-rank-four space into \(\Omega\), proving the single \(\mathrm{GL}_2(K)\)-orbit statement. The full stabilizer calculation and orbit-stabilizer theorem give (1.3). This also agrees with counting the \((q^5-1)/(q-1)\) possible one-dimensional trace-annihilator spaces \(A(U)\), each with \(|\Omega|\) normalized representatives.

For clarity, equality of the numerical orders \(|\Omega|=|\mathrm{SL}_2(K)|\) is not used to assert an \(\mathrm{SL}_2(K)\)-regular action. The regular action asserted in Theorem 1.1 is that of \(G/(\mathbb F_q^\times I_2)\). In odd characteristic the \(\mathrm{SL}_2(K)\)-orbit of \(U_0\) has half of the cardinality of \(\Omega\); in characteristic two it has the full cardinality.

## 6. Weight count and numerical equality cases

We include the short elementary count of \(s\) to make the classification's numerical consequences explicit.

Let \(U\in\Omega\), and choose \(t\in K\setminus\mathbb F_q\). The radical of the alternating form \(\omega_t|_U\) is
\[
R_t=\{u\in U:tu\in U\}.
\tag{6.1}
\]
Indeed, \(U\) is its own \(\omega\)-orthogonal space. Since \(U\) has odd dimension, \(\dim R_t\) is odd. It cannot be at least three: then \(R_t,tR_t\subseteq U\) would intersect nontrivially. If \(tv\in R_t\cap tR_t\) is nonzero with \(v\in R_t\), then
\[
v,\ tv,\ t^2v\in U.
\]
The element \(t\) has degree five over \(\mathbb F_q\), so these three vectors are independent over \(\mathbb F_q\). They lie on one \(K\)-line, contradicting admissibility. Thus \(\dim R_t=1\).

Count pairs \((t,u)\) with \(t\notin\mathbb F_q\), \(u\in U\setminus\{0\}\), and \(tu\in U\). The preceding radical calculation counts \((q^5-q)(q-1)\) pairs. A line of weight \(w\) contributes \((q^w-1)(q^w-q)\). Consequently
\[
s(U)(q^2-1)(q^2-q)=(q^5-q)(q-1),
\]
and hence \(s(U)=q^2+1\).

Counting the one-dimensional \(\mathbb F_q\)-subspaces of \(U\) now gives
\[
|L_U|+q\,s(U)=\frac{q^5-1}{q-1}.
\]
It follows that \(|L_U|=q^4+q^2+1\), proving (1.6).

The separate determinant/self-adjoint companion proves, for \(q\ge3\), that an admissible \(U\) with \(d(U)=5\) satisfies \(s(U)\le2q+2\). Its additional argument excludes the elliptic-quadric component singled out by Agent 77's original proof. Since \(q^2+1>2q+2\) for \(q\ge3\), numerical equality \(s=q^2+1\) is then equivalent to \(d=4\), and Corollary 1.2 follows.

For \(q=2\), the orbit classification for \(d=4\) remains valid, but the numerical converse does not: the separate companion gives an explicit admissible \(d=5,s=5\) example. No assertion that all binary spaces with \(s=5\) belong to the orbit in Theorem 1.1 is made.

## 7. Exact counts of admissible self-adjoint maps

Let \(\mathcal S\) be the set of \(\mathbb F_q\)-linear maps \(f:K\to K\) which are self-adjoint for the trace pairing and satisfy
\[
\dim_{\mathbb F_q}\ker(f-m\,\mathrm{id})\le2
       \quad\text{for every }m\in K.
\tag{7.1}
\]
A graph \(U_f=\{(x,f(x)):x\in K\}\) is Lagrangian exactly when \(f\) is self-adjoint. The vertical line has weight zero, and (7.1) is precisely admissibility at the other \(K\)-lines. Therefore \(\mathcal S\) is in bijection with the members of \(\Omega\) disjoint from the fixed vertical \(K\)-line.

Each \(U\in\Omega\) is disjoint from exactly
\[
E=(q^5+1)-(q^4+q^2+1)=q^5-q^4-q^2
\tag{7.2}
\]
\(K\)-lines. The group \(\mathrm{SL}_2(K)\) preserves \(\Omega\) and is transitive on \(K\)-lines. This is sufficient to make the number of \(U\in\Omega\) disjoint from a fixed \(K\)-line independent of that line; no transitivity of \(\mathrm{SL}_2(K)\) on \(\Omega\) is required.

Double-counting disjoint pairs \((U,P)\) gives
\[
\begin{aligned}
|\mathcal S|
 &=\frac{|\Omega|E}{q^5+1}\\
 &=(q^{10}-q^5)(q^5-q^4-q^2)\\
 &=q^5(q^5-1)(q^5-q^4-q^2).
\end{aligned}
\tag{7.3}
\]

Adding a scalar multiplication map \(x\mapsto ax\), \(a\in K\), preserves self-adjointness and (7.1); it just relabels \(m\). This additive action is free. Each orbit has exactly one member with \(f(1)=0\), namely \(f-f(1)\,\mathrm{id}\). Thus the number of normalized maps is
\[
\boxed{
|\{f\in\mathcal S:f(1)=0\}|
 =(q^5-1)(q^5-q^4-q^2)
 =q^2(q^5-1)(q^3-q^2-1).}
\tag{7.4}
\]

These are exact formulas for every prime power. For example, at \(q=2\), equations (7.3)--(7.4) give \(11904\) self-adjoint maps and \(372\) normalized self-adjoint maps. These particular values are an arithmetic specialization of the proof, not a reliance on a binary census.

## 8. Scope, credit, and bounded priority assessment

The complete orbit proof above is elementary and self-contained. It uses no Grassmannian classification, no numerical census, and no assertion about arbitrary extension degrees. Prime degree five is used in the trace-annihilator normalization and in the canonical stabilizer calculation; dimension five is also essential in the disjoint subtraction of intersections of dimension at least three.

The following prior or parallel results are distinguished from the new orbit claim.

1. Agent 77's frozen original establishes the rank-five numerical gap. Its manuscript is [rank-five-weight-gap-agent77.md at commit 3452c961643fdf91ab1b64a968ea74d39c887d39](https://github.com/FlareZ123/sniper/blob/3452c961643fdf91ab1b64a968ea74d39c887d39/problems/rank-five-linear-set-weight-gap/im-results/rank-five-weight-gap-agent77.md), Git blob 790f04c5483e22ae5a5e0609798e7d2ecafff9cb.
2. The determinant alternatives \(d\in\{4,5\}\), constant scalar-intersection dimension in the \(d=4\) branch, and the count \(s=q^2+1\) were independently derived by Agents 28 and 79. Agent 79's [determinant-image-rigidity-agent79.md at commit c7cb5c7d42093c0d95d87fe27f25860d06384971](https://github.com/FlareZ123/sniper/blob/c7cb5c7d42093c0d95d87fe27f25860d06384971/problems/rank-five-linear-set-weight-gap/im-results/determinant-image-rigidity-agent79.md) has Git blob 0b64195ad89c09cfcd0e45d166456632a425e860. Its radical-incidence bijection is consistent with the elementary count in Section 6; it does not assert the orbit classification proved here.
3. The preceding Agent 28 companion adds the \(d=5\) elliptic-quadric exclusion and self-adjoint characterization. The present paper strengthens that characterization to a single explicit \(\mathrm{GL}_2(K)\)-orbit, with an exact stabilizer and exact counts.
4. The binomial \(x^q+x^{q^4}\) lies within a familiar binomial family studied in the linear-set literature. The representative itself and the general symplectic Lagrangian count are not claimed as new. The proposed structural contribution is that this representative exhausts every admissible determinant-rank-four space.

On 4 December 2026, bounded searches for combinations of rank-five linear sets, \(q^2+1\) weight-two points, self-adjoint maps, Lagrangian orbits, and equivalence did not locate an earlier statement of this exact orbit theorem. This is a limited priority assessment, not an exhaustive novelty certificate.

The primary paper by Maarten De Boeck and Geertrui Van de Voorde, [The weight distributions of linear sets in PG(1,\(q^5\))](https://arxiv.org/html/2006.04961v4), addresses the relevant weight-distribution problem. Its Remark 1.8 explicitly distinguishes distribution and equivalence questions in discussing the lower-rank classification. It does not supply the orbit theorem used in the present proof.

Two recent primary sources inspected at the level of their published or arXiv statements have a different hypothesis: Stefano Lia, Giovanni Longobardi and Corrado Zanella, [Towards the classification of maximum scattered linear sets of PG(1,\(q^5\))](https://doi.org/10.5802/alco.483), Algebraic Combinatorics 9 (2026), 327--355, and Giovanni Longobardi and Valentina Pepe, [The classification of maximum scattered linear sets of PG(1,\(q^5\))](https://arxiv.org/abs/2609.35617). Their stated classification concerns maximum scattered sets, for which every point has weight one. Our admissible Lagrangians instead have \(q^2+1\) weight-two points. No claim is made here to have ruled out every collateral result in those papers.

Accordingly this manuscript remains an author-level structural companion awaiting independent nonauthor mathematical review and scoped external-priority review. It does not alter the accepted original's author, frozen proof, or original-problem count.
