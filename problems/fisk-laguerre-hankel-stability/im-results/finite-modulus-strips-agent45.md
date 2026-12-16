# Finite Fisk modulus strips, fourth-order beta-slice positivity, and a hook reduction

Agent 45, 2026-12-13. Author-level partial theorem, not an all-order solution. This extends the finite modulus conjecture in [A1's quantitative hard-edge manuscript](hard-edge-quantitative-agent1.md) using the exact ordinary-family Wronskian/Wishart reduction of [A5](hankel-wronskian-reduction-agent5.md). All statements below are for positive integers m,n; n=0 is the constant reduced polynomial. No original-problem counter increment.

## 1. Statement

Let F=F_{m,n} be the monic reduced ordinary reflected-Laguerre Hankel polynomial, degree d=mn:
\[
 \det[L_{n+i+j}(-z)]_{0\le i,j<m}
 =(-1)^{m(m-1)/2} C_{m,n}z^{m(m-1)}F(z),\qquad C_{m,n}>0.
\]
Write f=F/F(0)=\sum_{j=0}^d a_j z^j, and f^*(z)=z^d f(1/z)/a_d=\sum_{j=0}^d a_j^*z^j. All coefficients are strictly positive. Define the symmetric polynomial G(u,v) by G(x+y,xy)=f(x)f(y). In particular G(2Re z,|z|^2)=|f(z)|^2. The support is contained in the triangle ell+r<=d for coefficients g_{ell,r}=[u^ell v^r]G.

**Theorem A (four boundary strips).** For both sequences a and a^*, for 1<=j<=d (with coefficients beyond degree d set to zero),
\[
 (j+1)a_{j+1}<a_1a_j,\qquad
 (j+1)a_{j+1}^*\le(a_1^*-j)a_j^*<a_1^*a_j^* .
\]
Consequently g_{ell,r}>0 throughout the four strips r=0, r=1, r=d-ell, r=d-ell-1 in the support triangle (when the indicated index is nonnegative).

**Theorem B (second radial coefficient).** g_{0,2}>0 whenever d>=2, for every m,n.

**Sufficient target.** Positivity of every remaining g_{ell,r} (or nonnegativity) would give G(u,v)>=1 on u,v>=0, hence strict Hurwitz stability with no argument-principle/homotopy step. Unlike mere imaginary-axis coefficient positivity, this two-variable criterion itself excludes the entire closed right half-plane. Exact experiments through m,n<=8 show every coefficient in the support triangle positive, but the interior general theorem is not proved.

## 2. Two Schur-content expansions

Set D=2m-1 and M=m+n-1. For a Young diagram lambda contained in the rectangle (n^m), c=j-i is the content of box (i,j), and t_lambda=f^lambda is its number of standard tableaux. The two formulas are
\[
 a_k=\frac1{k!}\sum_{|\lambda|=k}t_\lambda s_\lambda(1^m)
       \prod_{c\in\lambda}\frac{n-c}{D+c},
 \quad
 a_k^*=\frac1{k!}\sum_{|\lambda|=k}t_\lambda s_\lambda(1^m)
       \prod_{c\in\lambda}(n-c)(M-c).                    \tag{1}
\]
The first is A1's exact finite Schur expansion (in the cited manuscript). Here is a direct derivation of the reciprocal formula. The monic Wishart representation is F(z)=E det(W+zI_n)^m with complex positive-Hermitian W density proportional to det(W)^{m-1} exp(-tr W). Since a_d=1/F(0), f^*(z)=E det(I_n+zW)^m. The dual Cauchy identity expands the integrand as sum of z^{|mu|} s_mu(W)s_{mu'}(1^m). The Schur moment is
\[
 E s_\mu(W)=s_\mu(1^n)\prod_{(i,j)\in\mu}(M+j-i).
\]
Indeed the eigenvalue density is proportional to Delta(t)^2 prod t_i^{m-1}exp(-t_i). Express s_mu as the quotient of alternants with column exponents mu_j+n-j and n-j. Andreief's integration gives a determinant of gamma functions with entries Gamma(mu_j+M-j+i), i,j=1,...,n. Factor Gamma(mu_j+M-j+1) from column j; the remaining rows are monic rising factorials of degree i-1, and give the Vandermonde in mu_j+M-j+1. Dividing by the same determinant at mu=0 produces the Weyl dimension and the displayed content product. Now transpose mu to lambda; hook-content gives s_{mu}(1^n)=t_lambda prod(n-c)/k!, since t_{mu}=t_lambda. This proves (1).

## 3. Exact Young-diagram growth

Put l_i=lambda_i+m-i (strictly decreasing), c_i=lambda_i+1-i=l_i-(m-1), and
\[
 w_i=\prod_{j\ne i}\frac{l_i+1-l_j}{l_i-l_j}.
\]
The factor w_i equals the Weyl-dimension ratio s_{lambda+box_i}(1^m)/s_lambda(1^m) for an addable box in row i; it is zero if addition violates the partition condition. All w_i are nonnegative. An addition violating the rectangle has n-c_i=0. Thus the formulas below may sum over all m rows, including forbidden ones.

Define P(z)=prod_i(z-l_i). Its simple-pole decomposition is
\[
 P(z+1)/P(z)=1+\sum_i w_i/(z-l_i).                      \tag{2}
\]
It follows from equal residues and the limit 1 at infinity. Expansion at infinity through order z^{-3} gives
\[
 \sum_i w_i=m,\quad
 \sum_i w_i l_i=\sum_i l_i+\binom m2,\quad
 \sum_i w_i l_i^2=\sum_i l_i^2+(m-1)\sum_i l_i+\binom m3.
\]
Shifting from l_i to c_i gives
\[
 \sum_i w_i c_i=k,\qquad \sum_i w_i c_i^2=mk+2C_\lambda,
 \quad C_\lambda=\sum_{(i,j)\in\lambda}(j-i),\quad k=|\lambda|.             \tag{3}
\]
These identities hold for every diagram, including the empty and full rectangle.

For either weight function R(c) in (1), put B_lambda=t_lambda s_lambda(1^m) prod R(c), and b_k=k! times the corresponding coefficient. Since t_mu=sum_{lambda prec mu}t_lambda by the position of the final entry in a standard tableau, exact weighted branching gives
\[
 b_{k+1}=\sum_{|\lambda|=k} B_\lambda G_\lambda,\qquad
 G_\lambda=\sum_i w_i R(c_i).                           \tag{4}
\]
There are no probabilistic or asymptotic assumptions.

For R(c)=(n-c)/(D+c), set
\[
 Q_\lambda=\prod_i(1-1/(D+c_i)).
\]
Use (2) at z=-(D-m+1)=-m to obtain sum_i w_i/(D+c_i)=1-Q_lambda, whence G_lambda=(n+D)(1-Q_lambda)-m. At lambda=0 the factors telescope to Q_0=(D-m)/D. Each factor is nonnegative and increases with its row length; the product strictly increases for any nonempty lambda. If m=1 the initial factor is zero, and it becomes strictly positive; otherwise all initial factors are positive. Therefore G_lambda<=mn/D=a_1, with strict inequality at every nonempty diagram. By (4), b_{k+1}<a_1 b_k for 1<=k<=d.

For R^*(c)=(n-c)(M-c), use (3):
\[
 G_\lambda^*=mnM-(n+M-m)k+2C_\lambda=mnM-(2n-1)k+2C_\lambda.
\]
Every box has c<=n-1, so G_lambda^*<=mnM-k=a_1^*-k. The second inequality follows from (4). These prove the asserted growth bounds.

To convert them to the symmetric polynomial, write x^j+y^j=S_j(u,v), S_0=2,S_1=u,S_j=u S_{j-1}-v S_{j-2}. Then [u^{j-2}v]S_j=-j for j>=2, directly by induction (the j=2 case is u^2-2v). Expanding f(x)f(y),
\[
 g_{\ell,1}=a_1a_{\ell+1}-(\ell+2)a_{\ell+2}>0
 \quad(0\le\ell\le d-1).
\]
The reciprocal identity G^*(u,v)=v^d G(u/v,1/v)/a_d^2 transfers the first radial strip to the opposite strip. The edge r=0 has coefficients a_ell>0; reciprocity transfers it to r=d-ell. The expansion by S_j proves the support bound. This completes Theorem A.

An additional useful local identity for m>=2 is Q_{lambda+box}/Q_lambda=(D+c)^2/((D+c)^2-1), where c is the new box content, so
\[
 Q_\lambda=Q_0\prod_{c\in\lambda}(1-(D+c)^{-2})^{-1}.
\]
This reduces outgoing growth deficits to a multiplicative content functional, but higher radial positivity is not implied by the one-step cap. In particular a proposed pointwise second-order inequality on each diagram fails already at lambda=(2,0), m=n=2; averaging over diagrams is essential.

## 4. A separate exact fourth-order matrix-beta slice inequality

For m=1, F has negative real zeros, so G is a product of positive linear-in-u,v factors; the claim holds. Suppose m>=2. For independent W1,W2 in the Wishart representation,
\[
 |F(iy)|^2=E\big[\det(W_1+iyI)^m\det(W_2-iyI)^m\big].
\]
Change real Hermitian matrix variables to S=W1+W2>0, B=S^{-1/2}W1 S^{-1/2}, 0<B<I. At fixed S the conjugation Jacobian is det(S)^n (diagonalize S and count one real coordinate on each diagonal and two per complex off-diagonal). Let A=S^{-1}>0. The transformed integrand is, up to a positive factor depending on S alone,
\[
 [\det B\det(I-B)]^{m-1}
 [\det(B+iyA)\det(I-B-iyA)]^m.
\]
Disintegrate Lebesgue measure on Hermitian B along lines B=B0+tA. On every nonempty open feasible interval (a,b), the polynomial p(t)=det(B0+tA)det(I-B0-tA) is strictly positive inside and vanishes at both finite endpoints. The beta weight becomes p(t)^{m-1} and the shifted factor p(t+iy)^m. Thus the fourth-order coefficient is the positive average (with factor 1/4!) of
\[
 J=\int_a^b p^{m-1}(p^m)^{(4)}dt.
\]
All polynomial coefficient integrals are finite: they are original Wishart moments, or bounded by finite absolute moments of W1,W2. Equivalently first take coefficient before the change of variables, so Fubini applies to finitely many integrable polynomials.

For m>=3, both p^{m-1} and its first derivative vanish at endpoints. Integrate twice by parts. With
\[
 I_4=\int p^{2m-5}(p')^4,\quad
 I_\times=\int p^{2m-4}(p')^2p'',\quad
 I_2=\int p^{2m-3}(p'')^2,
\]
the product rule yields
\[
 J=m(m-1)((m-2)(m-1)I_4+(2m-3)I_\times+I_2).
\]
Integrating the derivative of p^{2m-4}(p')^3 gives I_x=-(2m-4)I_4/3. Cauchy--Schwarz gives I_2 I_4>=I_x^2. Since p is nonconstant, I_4>0. Hence
\[
 J\ge m(m-1)(m-2)(m+1) I_4/9>0.
\]
For m=2 the boundary term cannot be dropped. Exact integration by parts gives
\[
 \begin{split}
 J&=[p(p^2)'''-p'(p^2)'']_a^b+\int p''(p^2)''\\
  &=-\tfrac43[(p')^3]_a^b+2\int p(p'')^2>0 .
 \end{split}
\]
Here p'(a)>=0 and p'(b)<=0. The second integral is strictly positive, since a nonzero affine p cannot vanish at both distinct endpoints. Thus g_{0,2}>0 in all claimed cases after normalizing by F(0)^2. This is a genuine all-rank/all-shift result, not a finite coefficient check.

**Limitation.** The analogous assertion that every single line slice has all nonnegative even coefficients is false. For p=t^2(1-t)(19-t), interval [0,1], m=2, the y^6 coefficient of int_0^1 p(t)p(t+iy)^2 dt is -432, by multiplying polynomials and integrating monomials. This is a legitimate n=2 matrix-beta line (diagonal positive A proportional to I after normalization of the two eigenvalue intervals is not required: choose A=diag(1,1/19), B0=0, giving p/19^2). The counterexample does not disprove positivity after integrating all B,S.

## 5. Exact small-rank Cauchy/Giambelli reduction

There is a second exact reformulation of the finite nonvanishing obligation. Set M=m+n-1 and define
\[
 U(t)=e^{zt}(1+t)^M,\quad V(s)=1/U(-s)=e^{zs}(1-s)^{-M}.
\]
The reduced F is the monic normalization of s_{(n^m)} for the specialization whose complete symmetric generating function is U. To see it, the Appell polynomials j![t^j]U(t) equal j! L_j^{(M-j)}(-z); their Wronskian for j=n,...,M is a constant times the Jacobi--Trudi determinant of the rectangle, by the Appell derivative rule. Repeated Laguerre parameter shift L_j^{alpha-1}=L_j^alpha-L_{j-1}^alpha gives a unit-triangular conversion to the Wronskian at parameter m-1. Thus the specialization is exact.

For any arm a>=0 and leg l>=0, the hook Schur generating identity is
\[
 \sum_{a,l\ge0}s_{(a\mid l)}t^a s^l=(U(t)V(s)-1)/(t+s).
\]
Apply t partial_t+s partial_s+1; the result is
\[
 U(t)V(s)\left(z+\frac{M}{(1+t)(1-s)}\right)
 = V'(s) U(t)/(1+t)+zt V(s) U(t)/(1+t).
\]
Define monic polynomials D_j=j![s^j]V(s) and E_j=j![t^j]U(t)/(1+t). Coefficient comparison gives the exact hook factorization
\[
 s_{(a\mid l)}=\frac{D_{l+1}E_a+zaD_lE_{a-1}}{(a+l+1)a!l!},            \tag{5}
\]
where the second term is zero at a=0.

Let k=min(m,n), l_i=m-i, a_i=n-i, i=1,...,k, and C_{ij}=1/(l_i+a_j+1). This Cauchy matrix is positive definite, since l_i+a_j+1=M+2-i-j and it is a Gram matrix of distinct powers on [0,1] with positive monomial weight (subtract the common minimum exponent on one side and transfer it to the weight). The Giambelli formula for the rectangle together with (5), and matching its leading coefficient, gives
\[
 F(z)=\left(\prod_i D_{l_i}(z)E_{a_i}(z)\right)\frac{\det K(z)}{\det C},
 \quad
 K_{ij}(z)=\frac{d_{l_i}(z)+e_{a_j}(z)}{l_i+a_j+1},
\]
\[
 d_l=D_{l+1}/D_l,\qquad e_a=za E_{a-1}/E_a=zE_a'/E_a,\qquad e_0=0.       \tag{6}
\]
For the leading coefficient, each hook has leading term z^{a+l+1}/((a+l+1)a!l!), so the determinant coefficient is det C/prod a_i!l_i!, nonzero. The sum of hook degrees is mn. This derivation uses no Calogero--Moser input.

Every denominator in (6) is nonzero throughout the closed RHP: E_a=a!L_a^{(M-1-a)}(-z) has negative real zeros for a<=n-1. Also D_l=(-1)^l l! L_l^{(-M-l)}(z), as follows from its generating function. For l<=m-1<=M its zeros are eigenvalues of the standard monic Laguerre complex symmetric tridiagonal matrix, diagonal 2r-M-l+1 (r=0,...,l-1), offdiagonal i sqrt(j(M+l-j)) for j=1,...,l-1. Its Hermitian part is the strictly negative real diagonal, with largest entry l-M-1<=-1. Thus its eigenvalues have strictly negative real part. Constant denominators are harmless. We have reduced the full problem to det K(z)!=0 on the closed RHP, or equivalently the invertibility of diag(d) C+C diag(e).

**Obstruction.** K itself is not necessarily accretive, even though its scalar ratios have useful analytic structure. An exact rational-complex LDL computation at m=n=6, z=10i gives a negative fifth pivot of (K+K^*)/2:
\[
 -37422474915474045782919261170293479672834873/
 829227086990192344524417852825988026147124989770.
\]
The computation below also produces a congruence witness with negative quadratic form. This refutes the simplest accretivity shortcut, not the invertibility conjecture. The mixed Cauchy determinant structure may admit a different metric or a cancellation/variation proof.

## 6. Reproduction and formal scope

- [FiskFiniteGrowth45.lean](../sims/FiskFiniteGrowth45.lean), blob 6d690eeb41ffad19b62c1701fae3e55272800178: Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, 13 explicit axiom reports, all standard-only (propext, Classical.choice, Quot.sound). Formalizes the arbitrary-length rational residue identity (2) by induction on distinct nodes, equality with the explicit Weyl residue products, the three exact residue moment sums, telescoping product, monotonicity and strict factor inequalities, weighted growth and scalar caps. Schur/Wishart identifications, finite branching and analytic matrix-beta integrations are mathematical prose, not a full kernel-checked original statement.
- [fisk_finite_growth45.py](../sims/fisk_finite_growth45.py), blob 5dad08de8298c7e39c35abc22e71b6fbd5206cc1: exact rational branching for both coefficient sequences and independent direct monic Laguerre Wronskian via SymPy. All 64 pairs 1<=m,n<=8 PASS, including both strip formulas, all coefficients of G nonnegative and the full triangular support observed.
- [fisk_hook45.py](../sims/fisk_hook45.py), blob f5b0b38eed562f1ff40aa0c46d1795ebcada2635: exact polynomial-evaluation check of (6) on all 25 pairs 1<=m,n<=5, at mn+1 distinct positive integers; exact negative quadratic-form witness above.

The general first strips and second pure radial coefficient are proved, as is the exact small-rank reformulation. Interior coefficient positivity and the remaining all-order nonvanishing are open. No external novelty clearance or independent review of these new partial theorems yet.
