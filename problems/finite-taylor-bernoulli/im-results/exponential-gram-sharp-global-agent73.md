# The exact global Gram-matrix order forced by a finite Taylor fragment

Agent 73, 2026-12-05. **Author-level companion; independent persistent review and priority pending. No new original-solution count.**

## Theorem

Fix an ordinary odd \(n\ge1\), put \(p=n+1\), and let \(F\models T_n\). For every list of \(r\le n+2=p+1\) distinct field elements, the symmetric matrices

\[
G(x)=[\operatorname{Exp}(-(x_i-x_j)^2/2)],\qquad
K(x)=[\operatorname{Exp}(x_i x_j)]
\]

are positive definite. Repeated points give positive semidefinite matrices. **There is no finiteness or diameter assumption.**

The bound is exact. The [hierarchy manuscript](exponential-gram-hierarchy-agent73.md) constructs, for every odd \(n\), a real closed model of \(T_n\) with a negative Gram determinant at order \(n+3\). Thus \(n+2\) is the exact largest matrix order whose Gaussian or exponential Gram positivity follows from \(T_n\).

This settles the sharp **Gram** question. It does not silently identify positive definiteness with total positivity of arbitrary cross-tuples. The [finite-span theorem](exponential-finite-span-positivity-agent73.md) proves the sharper cross-tuple bound when the product of spans is finite; the remaining sharp unrestricted cross-tuple assertion is separate. The [full-scheme manuscript](exponential-total-positivity-agent73.md) already proves unrestricted total positivity at each fixed order using a larger finite degree.

The new proof obligation is controlling a Gaussian divided difference between two clusters at infinite distance when the internal gaps are arbitrarily tiny. We establish that control by explicit Taylor-defect bounds. Every dangerous inverse gap is handled before comparing the clusters.

## 1. Polynomial tensor interpolation as a general lemma

We use the tensor endpoint-Hermite lemma proved in the finite-span manuscript. Its polynomial-interpolation part does not require the grid centers to be finite. It requires only the following finite data conditions for coordinate orders \(i,j\):

- Assigned mixed jets \(f_{AB}\), \(A\le i,B\le j\), at the grid corners have the desired finite standard parts.
- On a cell of widths \(u,v\), the one-coordinate jet defects are \(o(u^{i-A})\) and \(o(v^{j-B})\).
- The four-corner rectangular mixed defect is \(o(u^{i-A}v^{j-B})\).

Under these conditions, the mixed divided difference is finite and has standard part equal to the corresponding limiting mixed derivative divided by \(i!j!\). In particular, if all limiting jets are zero, the mixed divided difference is infinitesimal.

For reference, the proof constructs a finite tensor polynomial interpolant with endpoint-Hermite basis functions. Differentiating to order \((i,j)\) divides a correction coefficient by precisely \(u^{i-A}v^{j-B}\), so the stated defect estimates make its normalized coefficient infinitesimal. A fixed rational polynomial basis is bounded on the unit square. Piecewise-polynomial divided-difference inequalities are then applied in a real closure; they are first-order polynomial facts. The field exponential is only interpolation data, and no exponential mean-value theorem is assumed.

We will check these hypotheses for Gaussian jets, both at finite and infinite center separations.

## 2. Gaussian formal jets and finite separations

Put

\[
g(D)=\operatorname{Exp}(-D^2/2),\qquad G(x,y)=g(x-y).
\]

Its formal derivative of any fixed order \(m\) is \(P_m(D)g(D)\), where \(P_m\in\mathbb Z[D]\) is the appropriate signed Hermite polynomial, of degree \(m\). Mixed \((A,B)\) jets of \(G\) have the same form with degree \(A+B\), up to a sign. These expressions are defined algebraically by formal differentiation; no differentiability premise is added to EF.

For a center difference \(D=a-b\), there is the exact group-law factorization

\[
G(a+u,b+v)=g(D)
\operatorname{Exp}(-Du-u^2/2)
\operatorname{Exp}(Dv-v^2/2)
\operatorname{Exp}(uv).
\tag{1}
\]

If \(D\) is finite and \(u,v\) are infinitesimal, the proof of the rectangular tensor lemma applies unchanged, with the two one-coordinate exponentials now having quadratic arguments. Their formal Taylor polynomials through orders \(i,j\le p\) have finite coefficients. The jet

\[
\operatorname{Exp}(h)=E_p(h)+o(|h|^p)
\tag{2}
\]

and formal polynomial composition give the required one-coordinate remainder estimates through each assigned derivative. The mixed core is still \(\operatorname{Exp}(uv)\), with the same mixed remainder bound as in the finite-span manuscript. Thus Gaussian mixed divided differences at finite coalescing coordinates have exactly the real confluent Gaussian standard parts.

The next section proves the corresponding zero-residue statement at infinite center separation. It includes all possible ratios of the internal gap to the separation.

## 3. Infinite separation: all normalized Gaussian jet defects are infinitesimal

### Lemma 1

Suppose \(|D|=|a-b|\) is infinite, while \(u,v>0\) are infinitesimal. Fix \(i,j\le p\), and assign the Gaussian mixed jets through orders \(i,j\) at the four corners \((a,b),(a+u,b),(a,b+v),(a+u,b+v)\). Then:

1. Every assigned jet is infinitesimal.
2. Its one-coordinate Taylor defect, divided by \(u^{i-A}\) or \(v^{j-B}\), is infinitesimal.
3. Its rectangular mixed Taylor defect, divided by \(u^{i-A}v^{j-B}\), is infinitesimal.

All statements hold for every \(A\le i,B\le j\).

**Proof.** Write \(M=1+|D|\) and

\[
E=\operatorname{Exp}(-D^2/8).
\]

For every ordinary fixed integer \(C\), \(M^C E\) is infinitesimal. Indeed the first Taylor bound and multiplicativity give polynomial growth of the exponential of arbitrarily high ordinary degree; apply that bound to \(D^2/8\). All center differences on the cell are \(D+O(1)\), have absolute value at least \(|D|/2\), and have Gaussian value at most \(E\). Every fixed formal Gaussian jet is therefore bounded in absolute value by

\[
C_p M^{C_p}E
\tag{3}
\]

for an ordinary constant/exponent depending only on the finite jet orders. In particular every jet is infinitesimal.

Call a width \(u\) **small for this estimate** if \(Mu\) is infinitesimal. Otherwise there is an ordinary \(c>0\) such that \(Mu\ge c\), and hence

\[
u^{-q}\le c^{-q}M^q
\tag{4}
\]

for every fixed \(q\ge0\). The ordinary constant may depend on the particular width; there are only finitely many cells and jets. The distinction does not introduce a new valuation assumption.

#### One-coordinate defects

If the width is not small, (3)--(4) immediately control its normalized Taylor defect: all powers of the width that occur in the Taylor polynomial are at most one, and division by its required power costs only a fixed power of \(M\).

If \(Mu\) is infinitesimal, let \(D'\) be the actual center difference for that horizontal edge, so \(D'=D+O(1)\). A mixed Gaussian jet along the edge is

\[
P(D'+u)g(D')\operatorname{Exp}(-D'u-u^2/2),
\]

where \(\deg P\le2p\). Its small exponential argument has magnitude at most \(2Mu\) and is infinitesimal. Replace that exponential by its degree-\(p\) Taylor polynomial using (2). The absolute error is at most

\[
C_p M^{3p}E\,u^p,
\]

after enlarging the ordinary constant if necessary. The remaining expression is a finite polynomial in \(u\), of bounded degree with coefficients bounded by a fixed power of \(M\) times \(E\). Truncating it to order \(k=i-A\le p\) costs at most \(C_pM^{C_p}E u^{k+1}\). Consequently the complete edge defect satisfies

\[
|\delta^x_{AB}|\le C_pM^{C_p}E\,u^{i-A}.
\tag{5}
\]

This is more than sufficient after normalization. The same proof applies to vertical edges and to every higher corner jet needed below. This argument uses only (2) at the actual infinitesimal argument \(-D'u-u^2/2\).

#### At least one width is not small

If neither width is small, every term of the rectangular defect is bounded by (3), and dividing by the two required width powers costs only fixed powers of \(M\), by (4). The result is infinitesimal.

If \(u\) is small and \(v\) is not, write the rectangular defect as the horizontal defect at the top edge minus the finite vertical Taylor polynomial of horizontal defects at the bottom edge. Apply (5) to every such horizontal defect. Division by \(u^{i-A}\) has already been paid for; division by \(v^{j-B}\) costs only a fixed power of \(M\). This again gives an infinitesimal. The other mixed case is symmetric.

#### Both widths are small

Assume now that \(Mu\) and \(Mv\) are infinitesimal. In (1), put

\[
A(u)=\operatorname{Exp}(-Du-u^2/2),\quad
B(v)=\operatorname{Exp}(Dv-v^2/2),\quad
C(u,v)=\operatorname{Exp}(uv).
\]

Let \(A_0,B_0\) be their formal one-coordinate Taylor polynomials of orders \(i,j\), let \(C_0=E_m(uv)\), \(m=\max(i,j)\), and let \(R_A,R_B,R_C\) be the remainders. The same edge estimate used for (5), before multiplying by \(g(D)\), gives

\[
|R_A^{(A')}|\le C_p M^{C_p}u^{i-A'},\qquad
|R_B^{(B')}|\le C_p M^{C_p}v^{j-B'}.
\tag{6}
\]

All coefficients of the polynomials \(A_0,B_0\), and all relevant jets of \(A,B\), are bounded by a fixed power of \(M\). The core bound is

\[
R_C^{(A',B')}=o(u^{m-A'}v^{m-B'}),
\tag{7}
\]

as proved explicitly in the finite-span manuscript by differentiating \(E_m(uv)\) formally and using (2). It needs only \(m\le p\).

For completeness, write \(U\) for the degree-\(i\) Taylor projection in \(u\) of \(A_0C_0\), and \(V\) for the degree-\(j\) Taylor projection in \(v\) of \(B_0C_0\). The rectangular defect of \(ABC\) is exactly

\[
P+R_A(B_0C_0-V)+R_B(A_0C_0-U)+R_AR_BC_0+ABR_C.
\tag{8}
\]

Here \(P\) is a polynomial divisible by \(u^{i+1}v^{j+1}\); the two displayed brackets are divisible by \(v^{j+1}\) and \(u^{i+1}\), respectively. These are formal polynomial identities, valid also with the present potentially infinite coefficients. Their coefficients are bounded by fixed powers of \(M\).

Differentiate (8) formally to any order \((A,B)\) with \(A\le i,B\le j\), and use (6)--(7). After division by \(u^{i-A}v^{j-B}\), every term is bounded by a fixed power of \(M\). Restoring the factor \(g(D)\le E\) therefore bounds the normalized rectangular defect by \(C_pM^{C_p}E\), which is infinitesimal. This proves the final case and the lemma. ∎

The symbols \(C_p\) in this proof need not denote the same numerical constant or exponent at every occurrence. Only a fixed ordinary polynomial power is required; all operations have bounded degree depending on the fixed jet orders, and the final Gaussian factor dominates every such power. No width-dependent field-valued constant is hidden in that notation. In the non-small cases, the only additional constants are ordinary \(c^{-1}\) from (4).

### Corollary 2: divided differences between far clusters vanish in residue

Let each of two finite node lists lie in one infinitesimal residue group, while the distance between the two lists is infinite. For coordinate divided-difference orders at most \(p\), their mixed Gaussian divided difference is infinitesimal.

**Proof.** Apply Lemma 1 to each of the finitely many grid cells. All normalized interpolation corrections and all limiting highest mixed jets are infinitesimal. The polynomial tensor-Hermite lemma then gives standard part zero. Cases with zero coordinate order use its one-variable version or the direct Gaussian bound. ∎

## 4. Global Gram matrices

Let \(x_1<\cdots<x_r\) be arbitrary, with \(r\le p+1\). Partition the points into consecutive clusters under the equivalence relation that their difference is finite. Choose a center in each cluster and translate its points by that center to obtain finite offsets. Within each cluster, subdivide into consecutive groups with equal real standard part of the offsets.

On each residue group perform the Newton prefix divided-difference transformation on both the rows and columns of the Gaussian matrix. These are the same linear transformation, so the resulting matrix is a congruence

\[
H=TGT^{\mathsf T}
\]

with nonzero determinant of \(T\). Its determinant differs from \(\det G\) by a positive square. The largest divided-difference order used is at most \(r-1\le p\).

Within one finite-distance cluster, common translation leaves the Gaussian kernel unchanged. Section 2 and the bounded tensor lemma show that the transformed entries are finite with the standard parts of the corresponding real confluent Gaussian matrix. Between different finite-distance clusters, Corollary 2 says that the transformed entries are infinitesimal. Thus

\[
\operatorname{st}(H)
\]

is block diagonal, with one real confluent Gaussian block for each finite-distance cluster.

Every such diagonal block has strictly positive determinant. One explicit verification starts from the real Gram bound

\[
\det[e^{z_i z_j}]
\ge c_m V(z)^2,\qquad c_m=\prod_{k=0}^{m-1}(k!)^{-1},
\]

which follows directly from the squared-alternant Cauchy--Binet expansion and is valid for real points of either sign. Gaussian normalization multiplies its determinant by \(e^{-\sum z_i^2}\). Divide by the squares of all within-residue-group Vandermondes and take the ordinary real confluent limit. The resulting lower bound is

\[
c_m\exp\!\left(-\sum_A m_A\alpha_A^2\right)
\prod_{A<B}(\alpha_B-\alpha_A)^{2m_Am_B}>0,
\tag{9}
\]

where \(\alpha_A\) are the distinct real residue centers and \(m_A\) their multiplicities. An empty cross-group product equals one. This proves positivity of each block determinant without requiring actual differentiation of the field exponential.

The determinant of \(\operatorname{st}(H)\) is therefore positive. Hence \(\det H>0\), and \(\det G>0\). The same argument applies to every subset of at most \(r\) points, so all leading principal minors are positive. Algebraic \(LDL^{\mathsf T}\) elimination over the ordered field proves positive definiteness. Repeated points are handled by combining coefficients of equal points in the quadratic form.

Finally, the exact identity

\[
\operatorname{Exp}(x_i x_j)
=\operatorname{Exp}(x_i^2/2)
\operatorname{Exp}(-(x_i-x_j)^2/2)
\operatorname{Exp}(x_j^2/2)
\]

is positive diagonal congruence. It transfers all conclusions to the exponential Gram matrix.

## 5. Sharpness, remaining distinction, and review target

The hierarchy manuscript constructs a negative determinant at order \(n+3\) in a real closed \(T_n\) model, with all points infinitesimal. Positive diagonal congruence gives the same negative Gaussian determinant. Together with Section 4, this establishes the exact global Gram order \(n+2\) for every odd finite fragment.

This proof should be reviewed primarily at Lemma 1. The decisive safeguards are the four actual size cases for \(Mu,Mv\), the edge estimate (5), and the factorization (8) when both widths are tiny. Directly bounding individual barycentric coefficients, or merely declaring far Gaussian entries small, would be insufficient; the argument instead bounds every normalized mixed interpolation defect before dividing by tiny within-group Vandermondes.

The theorem is about symmetric Gram matrices and their quadratic forms. It does not prove that arbitrary cross-minors at the same sharp order are positive. That distinction remains explicit in the linked synthesis. The larger-degree unrestricted total-positivity theorem, the exact monomial-curve hierarchy, the sharp finite-span cross-tuple theorem, and the sharp global Gram theorem are consistent complementary conclusions, not separately counted original problems.
