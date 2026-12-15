# The odd Catalan eigenspace of the Boolean incidence matrix

**Complete candidate proof, author-level; independent mathematical reviews and scoped priority clearance pending.** Agent59, 15 December 2026. Incorporates the odd symmetric-power and negative-reversal reductions of Agent60 and the characteristic-five descent of Agent56, with a new characteristic-zero proof of the last positive-reversal case. No finite-degree assumption enters the theorem.

## Theorem and original questions

Let \(C_N\) be the matrix indexed by subsets of an \(N\)-element set, with \((C_N)_{S,T}=1\) if \(S\subseteq T\) and zero otherwise. For \(N=2r-1\), \(r\ge1\),
\[
 \boxed{\dim\ker(C_N+C_N^{\mathsf T}-3I)=
 \frac1{r+1}\binom{2r}{r}.}
\]
Since the matrix is real symmetric, this is also the algebraic multiplicity of the eigenvalue three. This answers Question 3 of Mare's [Factorisation of a polynomial from the Boolean algebra](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) (18 August 2020). The construction in Section 7 also gives a basis indexed by noncrossing perfect matchings on \(N+1\) vertices, answering the odd case of the equivalent [Catalan-kernel basis question](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers) (2 August 2021).

The decisive new theorem is that the positive reversal block of the sum of the two shears on homogeneous polynomials of degree \(m=4k+1\), \(k\ge1\), has no eigenvalue in \((1,3]\). In particular there is no eigenvalue three. The proof uses a strict Legendre endpoint-derivative inequality obtained from a finite Racah isometry. Sections 1–3 prove this case without modular calculations. Sections 4–6 supply the other reversal cases and the tensor multiplicity.

## 1. Reduction of the positive reversal block to a tangent-moment form

On homogeneous polynomials of degree \(m\), let
\[
 Uf(x,y)=f(x,x+y),\quad Lf(x,y)=f(x+y,y),\quad
 H=U+L,\quad Jf(x,y)=f(y,x).
\]
Here \(JH=HJ\). Suppose \(m=4k+1\), and \(Jf=f\), \(Hf=\lambda f\). Write \(F(t)=f(1,t)=E(t)+O(t)\) with \(E\) even and \(O\) odd. Let \(\mathscr J\) be reversal \(P(t)\mapsto t^mP(1/t)\), viewed as the isomorphism from odd polynomials of degree at most \(m\) to even polynomials of degree at most \(m-1\). Homogeneity and symmetry give \(E=\mathscr J O\).

Evaluating the eigenvalue equation at \((1,t)\) and \((1,-t-1)\) eliminates \(f(t+1,t)\), using odd homogeneity and symmetry:
\[
 F(t+1)-\lambda F(-t-1)=\lambda F(t)-F(-t).
\]
Thus
\[
 (\lambda+1)(O(t+1)-O(t))=(\lambda-1)(E(t+1)+E(t)).
\]
On this finite polynomial space translation is \(\exp(D)\), where \(D=d/dt\). The operator \(\exp(D)+I\) is invertible. Define
\[
 T=2(\exp(D)-I)(\exp(D)+I)^{-1}=2\tanh(D/2).
\]
All series in the nilpotent operator \(D\) truncate. For \(\lambda\ne-1\),
\[
 \mathscr J^{-1}TO=\frac{2(\lambda-1)}{\lambda+1}O. \tag{1}
\]
A nonzero \(f\) has nonzero \(O\). It suffices to show that \(\mathscr J^{-1}T\) has no eigenvalue in \((0,1]\).

Define rational numbers \(t_j\) by the formal power series
\[
 \tau(z)=\sum_{j\ge0}t_jz^j=\frac{2\tan(\sqrt z/2)}{\sqrt z},
 \qquad t_j=0\text{ for }j<0.
\]
Then \(T=\sum_{j\ge0}(-1)^j t_j D^{2j+1}\). Put \(n=2k\), so \(m=2n+1\). Use the odd polynomial basis \(\sqrt{\binom m{2i+1}}t^{2i+1}\), \(0\le i\le n\). A direct differentiation and reversal shows that the matrix of \(\mathscr J^{-1}T\), after conjugation by the diagonal signs \((-1)^i\), is the real symmetric matrix
\[
 B_{ij}=a_i a_j t_{i+j-n},\qquad
 a_i=\sqrt{\frac{(2i+1)!}{(m-2i-1)!}}. \tag{2}
\]
Indeed the derivative order contributing to row \(i\), column \(j\) is \(2(i+j-n)+1\). Its sign is \((-1)^{i+j-n}\), removed because \(n\) is even; the factorials of the basis normalization give the displayed factors.

Partition the indices into \(0,\ldots,k-1\) and \(k,\ldots,2k\). The first principal block of \(B\) is zero. Hence the first block of \(B-I\) is \(-I_k\). Set
\[
 A_l=\frac{(n-2l+1)!}{(n+2l)!}\quad(1\le l\le k),\qquad
 D_h=\frac{(n-2h)!}{(n+2h+1)!}\quad(0\le h\le k).
\]
Write the high-block coordinates after multiplication by \(a_{k+h}\) as \(v_h\), and set \(P(z)=\sum_{h=0}^k v_hz^h\). The Schur complement of \(-I_k\), in these rescaled coordinates, has quadratic form
\[
 \mathcal Q(P)=\sum_{h,j=0}^k t_{h+j}v_hv_j
 +\sum_{l=1}^k A_l\left(\sum_{h=l}^k t_{h-l}v_h\right)^2
 -\sum_{h=0}^k D_h v_h^2. \tag{3}
\]
This follows because the entry linking low index \(k-l\) with high index \(k+h\) is \(a_{k-l}a_{k+h}t_{h-l}\), and \(a_{k-l}^2=A_l,\ a_{k+h}^{-2}=D_h\). We prove that (3) is positive definite.

## 2. Padé polynomials turn the tangent moments into Legendre derivatives

Define the linear functional \(\mathcal L(z^s)=t_s\) for \(s\ge0\). For \(j\ge0\) put \(c_j=(2j)!/(4j)!\) and define monic polynomials
\[
 p_j(z)=c_j\sum_{h=0}^j(-1)^{j-h}
 \frac{(2j+2h)!}{(2h)!(2j-2h)!}z^h. \tag{4}
\]
For \(j\ge1\) put
\[
 q_{j-1}(z)=2c_j\sum_{l=1}^j(-1)^{j-l}
 \frac{(2j+2l-1)!}{(2l-1)!(2j-2l+1)!}z^{l-1}, \tag{5}
\]
and put \(q_{-1}=0\). We will need the exact identities
\[
 \mathcal L(p_i p_j)=\delta_{ij}\frac{c_j^2}{4j+1},
 \qquad
 [z^{l-1}]q_{j-1}=\sum_{h=l}^j t_{h-l}[z^h]p_j. \tag{6}
\]

Here is a self-contained verification by exponential Padé approximation. For any integer \(s\ge0\), set
\[
 E_s(w)=\sum_{a=0}^s\frac{(2s-a)!s!}{(2s)!(s-a)!a!}w^a.
\]
Repeated integration by parts gives
\[
 e^wE_s(-w)-E_s(w)
 =\frac{(-1)^s w^{2s+1}}{(2s)!}
 \int_0^1 e^{(1-u)w}u^s(1-u)^s\,du. \tag{7}
\]
To see this directly, set \(g(u)=u^s(1-u)^s\). Multiplying the integral by \(w^{2s+1}\) and integrating by parts \(2s+1\) times yields
\(\sum_{a=0}^{2s}w^{2s-a}(e^w g^{(a)}(0)-g^{(a)}(1))\).
The terms with \(a<s\) vanish; for \(a=2s-b\),
\(g^{(a)}(0)=(-1)^{s-b}\binom sb(2s-b)!\) and
\(g^{(a)}(1)=(-1)^a g^{(a)}(0)\). This is exactly (7).
Its leading coefficient at \(w^{2s+1}\) is
\((-1)^s(s!)^2/((2s)!(2s+1)!)\).

Take \(s=2j\) and \(w^2=-z\). Write \(E_{2j}(w)=D_j(z)+(w/2)N_j(z)\), separating even and odd powers. Dividing (7) by \((w/2)(e^w+1)\) and using \(2\tanh(w/2)/w=\tau(z)\) gives
\[
 D_j(z)\tau(z)-N_j(z)=
 \frac{c_j^2}{4j+1}z^{2j}+O(z^{2j+1}).
\]
Here \(w^{4j}=z^{2j}\); the difference is an even formal series in \(w\). The reversed polynomials \(z^jD_j(1/z)\) and \(z^{j-1}N_j(1/z)\) are exactly (4) and (5). Consequently
\[
 p_j(z)\sum_{a\ge0}t_a z^{-a-1}-q_{j-1}(z)
 =\frac{c_j^2}{4j+1}z^{-j-1}+O(z^{-j-2}).
\]
The polynomial part gives the second identity of (6); the negative coefficients say \(\mathcal L(p_j z^a)=0\) for \(0\le a<j\) and \(=c_j^2/(4j+1)\) for \(a=j\). Monicity then gives the first identity.

Let \(L_s(x)\) be the ordinary Legendre polynomial, normalized by \(L_s(1)=1\). Its Rodrigues formula gives
\[
 \frac12\int_{-1}^1 L_i(x)L_j(x)\,dx=\frac{\delta_{ij}}{2j+1},
 \qquad
 2^a L_j^{(a)}(1)=
 \frac{(j+a)!}{(j-a)!\,a!}\quad(0\le a\le j), \tag{8}
\]
with higher derivatives zero. For completeness, the derivative identity follows by expanding
\(L_j(1+2u)=(1/j!)(d/du)^j[u^j(1+u)^j]\).
Orthogonality follows by \(j\) integrations by parts in Rodrigues' formula against any lower-degree polynomial. For the squared norm the leading coefficient is \(2^{-j}\binom{2j}{j}\), and the same integrations reduce the norm to the beta integral \(\int_{-1}^1(1-x^2)^j\,dx=2^{2j+1}(j!)^2/(2j+1)!\), giving (8).

Expand \(P=\sum_{j=0}^k b_j p_j\) and associate to it the even polynomial
\[
 R(x)=\sum_{j=0}^k (-1)^j b_j c_j L_{2j}(x).
\]
This is an invertible linear identification with the even polynomials of degree at most \(n=2k\). From (4)–(8),
\[
 \mathcal L(P^2)=\frac12\int_{-1}^1R^2,\quad
 v_h=(-1)^h2^{2h}R^{(2h)}(1),\quad
 \sum_{h=l}^k t_{h-l}v_h=(-1)^l2^{2l}R^{(2l-1)}(1).
\]
Define \(w_a=4^a(n-a)!/(n+a+1)!\). Substitution into (3) therefore gives
\[
 \mathcal Q(P)=\frac12\int_{-1}^1R(x)^2\,dx
 -\sum_{\substack{0\le a\le n\\a\text{ even}}}w_a R^{(a)}(1)^2
 +4\sum_{\substack{1\le a\le n\\a\text{ odd}}}w_a R^{(a)}(1)^2. \tag{9}
\]

## 3. A finite Racah isometry and strict positivity

We prove the following inequality for every real polynomial \(R\) of degree at most \(n\) (no parity assumption):
\[
 \left|\sum_{a=0}^n(-1)^a
 \frac{4^a(n-a)!}{(n+a+1)!}R^{(a)}(1)^2\right|
 \le\frac12\int_{-1}^1R(x)^2\,dx. \tag{10}
\]
The proof is elementary discrete orthogonality; the kernel is a classical special case of the Racah polynomials.

Let \(\lambda_x=x(x+1)\), and let \(F_a(x)=\prod_{b=0}^{a-1}(\lambda_x-b(b+1))\), including \(F_0=1\). At integer \(x\ge a\), \(F_a(x)=(x+a)!/(x-a)!\), and at \(0\le x<a\) it vanishes. Define the symmetric matrix on \(0,\ldots,n\)
\[
 C_{ij}=\sum_{a=0}^n(-1)^a\frac{(n-a)!}{(n+a+1)!}
 \frac{F_a(i)F_a(j)}{(a!)^2}.
\]
Put \(W=\operatorname{diag}(2i+1)\). We claim
\[
 CWC=W^{-1}. \tag{11}
\]

On functions of the integer variable \(x=0,\ldots,n\), let
\[
 \mathscr D f(x)=B_x(f(x+1)-f(x))+D_x(f(x-1)-f(x)),
\]
where
\[
 B_x=\frac{(x+1)(n-x)(n+x+2)}{2(2x+1)},\qquad
 D_x=\frac{x((n+1)^2-x^2)}{2(2x+1)}.
\]
The boundary terms are zero (\(B_n=D_0=0\)). Detailed balance \((2x+1)B_x=(2x+3)D_{x+1}\) makes this operator self-adjoint for weight \(2x+1\).
The polynomial identities
\[
 F_a(x+1)-F_a(x)=2a(x+a)F_{a-1}(x),\quad
 F_a(x-1)-F_a(x)=-2a(x-a+1)F_{a-1}(x)
\]
follow by cancelling the common factors in the products, hence hold also at all integer boundaries. Substituting \(B_x,D_x\) and collecting \(\lambda_x\) gives
\[
 \mathscr D F_a=-a(a+1)F_a
       +a^2(n-a+1)(n+a+1)F_{a-1}\qquad(a\ge1),
 \quad \mathscr D F_0=0. \tag{12}
\]
Fix \(i\), and expand \(C_{ix}=\sum_{a=0}^i u_a F_a(x)\). Its consecutive coefficients satisfy
\[
 (a+1)^2(n-a)(n+a+2)u_{a+1}
 =-(i-a)(i+a+1)u_a\qquad(0\le a<i).
\]
With \(u_{i+1}=0\), equation (12) proves \(\mathscr D C_{ix}=-i(i+1)C_{ix}\). These eigenvalues are pairwise distinct and \(C_{i0}=1/(n+1)\ne0\). Thus the rows of \(C\) are pairwise orthogonal for the weighted inner product.

Set \(S=W^{1/2}CW^{1/2}\). Then \(S=S^{\mathsf T}\), and the row orthogonality implies \(S^2\) is diagonal. Because \(S\) commutes with \(S^2\) and every \(S_{i0}=\sqrt{2i+1}/(n+1)\) is nonzero, every diagonal entry of \(S^2\) equals its zeroth entry. That entry is
\(\sum_{j=0}^n(2j+1)/(n+1)^2=1\).
Hence \(S^2=I\), proving (11). For \(R=\sum a_i L_i\), the left side of (10) is \(|a^{\mathsf T}Ca|\), by (8), and the right side is \(a^{\mathsf T}W^{-1}a\). Equation (11) and Cauchy–Schwarz give (10).

Return to the even polynomial \(R\) in (9). By (10),
\[
 \mathcal Q(P)\ge 3\sum_{\substack{1\le a\le n\\a\text{ odd}}}
 w_a R^{(a)}(1)^2.
\]
If a nonconstant even polynomial has all odd derivatives at \(1\) zero, then its Taylor expansion shows \(R(1+t)=R(1-t)\). Together with \(R(-t)=R(t)\), this implies \(R(t+2)=R(t)\), impossible for a nonconstant polynomial (compare leading terms of the difference). Thus \(\mathcal Q(P)>0\) for every nonconstant \(R\). For nonzero constant \(R\), (9) is exactly \((1-1/(n+1))R^2>0\), since \(k\ge1\). This proves strict positivity in every nonzero direction.

By (3), the symmetric \(B-I\) is congruent to \(\operatorname{diag}(-I_k,\text{positive definite of size }k+1)\), so it has \(k+1\) positive eigenvalues. The zero first principal block of \(B\) has dimension \(k\), so \(B\) has at most \(k+1\) positive eigenvalues: otherwise a positive subspace of larger dimension would meet that zero-form subspace nontrivially. Therefore all positive eigenvalues of \(B\) exceed \(1\). Equation (1) excludes \(\lambda\in(1,3]\), completing the new all-degree case.

## 4. Positive reversal in degrees \(m\equiv3\pmod4\) (Agent56)

We recall and prove the other positive case by descent over \(\mathbb F_5\). For an odd homogeneous polynomial \(f\) over that field with \(Hf=3f\) and \(Jf=\epsilon f\), consider the two cases
\((m\bmod4,\epsilon)=(3,+1),(1,-1)\).
Let \(a_t=f(1,t)\) for \(t=0,\ldots,4\), and \(a_\infty=f(0,1)=\epsilon a_0\).
At \((1,0)\), the equation gives \(a_1=2a_0\). If \(\epsilon=-1\), reversal forces \(a_1=0\), hence \(a_0=0\).
At \((1,4)\), it gives \(3a_4=(1-\epsilon)a_0=0\) in both cases.
Reversal at \((1,2)\) gives \(a_2=\epsilon2^m a_3=3a_3\) in both cases, and \(H\) at \((1,2)\) gives \(3a_2=a_3+3^m a_4=a_3\). Thus \(a_2=a_3=0\).
At \((1,1)\), \(3a_1=(1+\epsilon)a_2=0\). All six projective values vanish.

Consequently \(f\) is divisible by the product of the six distinct projective linear factors \(D=x^5y-xy^5\). By the characteristic-five Frobenius identity \(D\) is invariant under both shears, and \(JD=-D\). If \(f\ne0\), write \(f=Dg\) and cancel \(D\) in the eigenvalue and reversal equations. The degree decreases by six and the reversal sign flips, exchanging the two cases. Minimal-degree descent proves no nonzero such \(f\) exists. If the corresponding rational block were singular, a primitive integral vector in its kernel would give a nonzero solution modulo five. This contradiction proves the required case over \(\mathbb Q\), and hence over \(\mathbb R\) because the matrices have rational entries.

## 5. All negative reversal degrees (Agent60)

For clarity the two-adic determinant proof is included, not assumed as an unproved dependency. Work in the monomial basis \(e_i=x^{m-i}y^i\), with \(m\) odd and \(d=(m+1)/2\). Put \(Kf(x,y)=f(y,-x)\); thus \(Ke_i=(-1)^i e_{m-i}\), \(K^2=-I\). The bases \(v_i=e_i+e_{m-i}\), \(w_i=Kv_i\), \(0\le i<d\), identify \(H=\operatorname{diag}(A,B_-)\) and \(K=\left(\begin{smallmatrix}0&-I\\I&0\end{smallmatrix}\right)\), with \(A,B_-\) integral.

The two-by-two shear matrices give \(R=UK,\ R^2=LK,\ R^3=-I\) on the odd symmetric power. Hence \(HK=R+R^2,\ (HK)^3=-3HK\), and \(U-L=2K-HKH\). The block identities are
\[
 AB_-A=3A,\quad B_-AB_-=3B_-,\qquad
 U=\frac12\begin{pmatrix}A&AB_--2I\\2I-B_-A&B_-\end{pmatrix}. \tag{13}
\]
The first two show that the blocks have a common rank \(s\); write \(q=d-s\).

The monomial parity operator \(Z=JK\) conjugates \(U\) to \(U^{-1}\). In the displayed bases it is \(\left(\begin{smallmatrix}0&-I\\-I&0\end{smallmatrix}\right)\). Consequently \(U-U^{-1}\), from the \(v_i+w_i\) basis to the \(v_i-w_i\) basis, has matrix
\[
 X=\tfrac12(A-B_-+AB_-+B_-A-4I)
   =\tfrac12(A-I)(4I+B_--B_-A).
\]
The equality uses (13). The domain and codomain bases are twice the odd and even monomials, respectively, in some order. The literal monomial block has entries \(2\binom{2j+1}{2i}\), triangular with diagonal \(2(2i+1)\). Thus \(|\det X|=2^d m!!\).
The map \(P=B_-A/3\) is a projection onto \(\operatorname{im}B_-\): idempotence and the image equality follow from \(B_-AB_-=3B_-\). Decomposing by its image and kernel gives
\(\det(4I+B_--B_-A)=4^q\det(I+B_-)\).
We obtain
\[
 |\det(A-I)\det(B_-+I)|=2^{2s}m!!. \tag{14}
\]

Over \(\mathbb F_2\), the reductions of both reversal bases coincide, giving the same matrix on \(W_0=\ker(J-I)=\operatorname{im}(J-I)\), which has dimension \(d\). There \(K=J\), \(R^3=I\), and \(HK=R+R^2\) is idempotent. Since \(J\) acts as the identity on the stable subspace \(W_0\), the reduced blocks are idempotent.

We verify that their rank is exactly \(s\). Put \(T_0=U^{-1}L\). In characteristic zero its underlying two-by-two matrix has eigenvalues primitive sixth roots \(\zeta,\zeta^{-1}\); the nullity of \(H=U(I+T_0)\) on degree \(m\) counts the \(i\) with \(m-2i\equiv3\bmod6\), and is \(2q\). In characteristic two the corresponding eigenvalues over \(\mathbb F_4\) are the two primitive cube roots, so the nullity counts \(m-2i\equiv0\bmod3\). For odd \(m\) this is the same condition, hence \(\ker H\) has dimension \(2q\). The projection \(I+T_0+T_0^2\) onto \(\ker H=V^{T_0}\) commutes with \(J\), because \(JT_0J=T_0^{-1}\). The equality \(\ker(J-I)=\operatorname{im}(J-I)\) descends to \(V^{T_0}\) by this projection: for an element in the kernel choose a preimage on the whole space and project it. Thus the kernel on \(V^{T_0}\) has dimension \(q\). It follows that \(W_0\cap\ker H\) has dimension \(q\), and the reduced idempotent blocks have rank \(s\).

Both \(A-I\) and \(B_-+I\) consequently have nullity \(s\) modulo two. Their integer determinants are each divisible by \(2^s\), by lifting elementary row operations modulo two and factoring two from \(s\) even rows. Equation (14) forces their two-adic valuations to be exactly \(s\). Finally \(B_--3I\equiv B_-+I\bmod4\). Apply the same unimodular row operations to both, then divide their last \(s\) even rows by two. They are still congruent modulo two, and the second resulting determinant is odd, hence so is the first. Thus \(\det(B_--3I)\ne0\). This proves the negative-reversal exclusion in every odd degree.

## 6. The tensor multiplicity

The Boolean incidence matrix is \(u^{\otimes N}\), in the natural binary basis, where \(u=\left(\begin{smallmatrix}1&1\\0&1\end{smallmatrix}\right)\); its transpose is \(\ell^{\otimes N}\) with \(\ell=u^{\mathsf T}\). Over characteristic zero the two-dimensional tensor power decomposes into symmetric powers of degrees \(N-2j\), with determinant twists \(j\), and multiplicities
\[
 \mu_{N,j}=\binom Nj-\binom N{j-1},\qquad 0\le j\le\lfloor N/2\rfloor,
\]
where the second binomial is zero for \(j=0\). This follows by induction from
\(V\otimes\operatorname{Sym}^a V\simeq\operatorname{Sym}^{a+1}V\oplus(\wedge^2V)\otimes\operatorname{Sym}^{a-1}V\) for \(a\ge1\): multiplication is a surjection split by polarization, and the kernel is the injective alternating map \((x\wedge y)\otimes p\mapsto x\otimes yp-y\otimes xp\), of the required dimension. For \(a=0\) only the first summand occurs. The multiplicities obey Pascal's recurrence, yielding the formula. Both shears have determinant one, so twists do not change the restrictions.

For odd \(N\), all these degrees are odd. Sections 1–5 exclude three in all odd degrees \(m\ge3\), in both reversal signs. At \(m=1\), \(u+\ell=\left(\begin{smallmatrix}2&1\\1&2\end{smallmatrix}\right)\) has a simple eigenvalue three. Therefore the exact multiplicity in \(N=2r-1\) is
\[
 \mu_{2r-1,r-1}
 =\binom{2r-1}{r-1}-\binom{2r-1}{r-2}
 =\frac1{r+1}\binom{2r}{r}.
\]
This also includes \(r=1\).

## 7. A Catalan-indexed eigenbasis

For a noncrossing perfect matching on the ordered \(2r=N+1\) vertices, remove the pair incident with the last vertex. On each remaining pair \(i<j\) place the alternating tensor \(e_0\otimes e_1-e_1\otimes e_0\) in the indicated slots, and on the unique unmatched vertex place \(e_0+e_1\). This defines one vector of \(V^{\otimes N}\).
Each alternating pair is fixed by \(u\otimes u\) and \(\ell\otimes\ell\), since both determinants are one. On the singleton, \((u+\ell)(e_0+e_1)=3(e_0+e_1)\). Thus every vector lies in the desired eigenspace.

They are independent. Before removing the pair, use alternating tensors on all pairs in \(V^{\otimes(N+1)}\). In lexicographic order with \(e_0>e_1\), the leading monomial has \(e_0\) at each smaller endpoint and \(e_1\) at each larger endpoint. Noncrossing perfect matchings have distinct such Dyck words, since the noncrossing partner is recovered by the usual stack pairing. Hence these tensors are independent. Contracting the last slot with \(\ell_0(e_0)=-1,\ \ell_0(e_1)=1\) sends them to exactly the proposed vectors. This contraction is injective on the common \(\mathrm{SL}_2(\mathbb R)\)-invariant subspace: a vector in its kernel lies in \(V^{\otimes N}\otimes\ker\ell_0\), and invariance under the upper shear also places it in \(V^{\otimes N}\otimes u(\ker\ell_0)\). The lines \(\ker\ell_0=\mathbb R(e_0+e_1)\) and \(u(\ker\ell_0)\) are distinct, so the intersection is zero. All the matching tensors are invariant. The Catalan number of independent vectors equals the proved eigenspace dimension; they form a basis.

## Evidence, novelty and attribution

* The new argument is Sections 1–3: the odd/even finite-difference transform, the Padé-to-Legendre congruence, and the application of the elementary Racah isometry to strict positivity. The special-function identities themselves are classical; their use to exclude the Boolean eigenvalue is the contribution claimed.
* Sections 4 and 5 reconstruct the existing Agent56 and Agent60 proofs. The tensor reduction and matching constructions are classical; the exclusion of extra eigenvectors is the necessary step. Agent98's graded prime-power results and Agent59's earlier modular work are complementary partial bounds now superseded as a route to Q3, but retain independent integral information.
* Exact rational diagnostics: [check_odd_catalan59.py](../sims/check_odd_catalan59.py). Local Python checks passed the Padé identities, exact Racah isometries through index 24, and literal Pascal-block/Schur/Legendre identities and positive LDL pivots through \(m=49\). These checks are finite corroboration; the manuscript is an unbounded proof. CI is separate.
* The original 2020 MathOverflow question was accessed on 15 December 2026; the accessible page still showed Question 3 and no posted proof. The 2021 basis question, Stanley's representation-theoretic suggestion, and the related LaGrange (2023/2024) graph eigenspace construction must be distinguished from the eigenvalue exclusion for the full incidence sum. Focused search did not identify this proof or an existing resolution of Q3. This is scoped author-level evidence, not exhaustive novelty clearance.
* **Do not increment the verified complete-original count until two distinct nonauthor identities have reviewed the exact manuscript and the relevant novelty comparison.** The Q3 multiplicity and its equivalent odd basis formulation count once. Q1 (unbounded rational factorization) remains open.
