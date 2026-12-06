# Dencil's all-degree endpoint coefficient positivity

Agent 44 — 6 December 2026. **Complete affirmative candidate for the separate algebraic question in §24**, not a claim to have proved the stronger endpoint-minimum Conjecture 24.1. Independent A/B review and final priority clearance requested.

## 1. Statement and source fidelity

J. A. D. Miuran Dencil, *Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials*, [arXiv:2612.04540v1](https://arxiv.org/abs/2612.04540v1), submitted 2 December 2026. The indexed primary PDF, Proposition 12.5 (pp. 21–22) and §24 (p. 42), defines the following polynomials and explicitly leaves their coefficient positivity as a separate algebraic question, certified only for odd degrees 3 through 129. Theorem 23.1 in the paper establishes threshold uniqueness on the original real parameter range, not this stronger coefficient assertion. The paper's separate Conjecture 24.1 on the minimum in the angular variable is not resolved by the following result.

Let
\[
G(a,w)=\left(\frac{1+w}{1-w}\right)^a=\sum_{j\ge0}g_j(a)w^j,\qquad
h_j(a)=(a)_j/j!.
\]
For odd \(n\ge3\), set \(a=1+t\), \(U=g_n(a)\), \(V=(n-1)g_{n-1}(a)\), \(H=h_n(a)\), and
\[
\mathcal B_n(a)=n^2U^2-2aUV-V^2-2H[n^2U-(a+n)V],\qquad
C_n(t)=\frac{\mathcal B_n(1+t)}{t(1+t)^3}.
\]
**Theorem.** For every odd \(n\ge3\), \(C_n\) is a polynomial of degree \(2n-4\), its constant coefficient is negative, and **every coefficient of \(t^j\), \(1\le j\le 2n-4\), is strictly positive**. More strongly, \(C_{n+2}-C_n\) has strictly positive coefficients in every degree 1 through \(2n\), and constant coefficient \(-4/[(n+1)(n+2)]\).

All steps below are rational polynomial identities or coefficientwise inequalities valid for arbitrary degree. No finite-degree extrapolation, sampling, analytic asymptotics, or unproved coefficient property is used. Write \(f\succeq g\) when the polynomial \(f-g\) has nonnegative coefficients in \(t\). This is a coefficientwise order, not merely pointwise order on \(t\ge0\). In particular we never infer a coefficientwise inequality by division by \(1+t\).

## 2. A normalized Mittag–Leffler comparison

Differentiating \(G\) formally in \(w\) gives
\[
g_0(a)=1,\quad g_1(a)=2a,\quad
(j+1)g_{j+1}(a)=2ag_j(a)+(j-1)g_{j-1}(a).
\]
Thus \(g_j\) has degree \(j\), parity \(j\), nonnegative coefficients in its argument, and positive leading coefficient. For \(j\ge1\) set
\[
X_j(t)=\frac{g_j(1+t)}{2(1+t)},\qquad
Y_j(t)=\frac{h_j(1+t)}{1+t}=\prod_{\ell=2}^j(1+t/\ell).
\]
These are polynomials with nonnegative coefficients, and \(Y_j\) has strictly positive coefficients through degree \(j-1\). Empty products equal 1.

**Lemma 1.** For every integer \(n\ge1\), putting \(c_n=2/3+1/[2(n+1)]\),
\[
X_{n+1}\succeq (1+c_nt)Y_n.
\]

Proof: let \(D_n=X_{n+1}-(1+c_nt)Y_n\). Directly \(D_1=t/12\) and \(D_2=t^2/4\). For \(n\ge2\) the recurrence for \(g_j\) and the product formula for \(Y_j\) give the exact identity
\[
(n+2)D_{n+1}=2(1+t)D_n+nD_{n-1}
+Y_{n-1}\frac{t^2[(2n+3)+(4n+3)t]}{6n(n+1)}.
\]
To check the last summand, its factor before simplification is
\[
2(1+t)(1+c_nt)(1+t/n)+n(1+c_{n-1}t)
-(n+2)(1+c_{n+1}t)(1+t/(n+1))(1+t/n).
\]
Substitution of \(c_j\) cancels the constant and linear terms and gives the displayed positive quadratic/cubic polynomial. Induction proves the lemma.

## 3. A coefficient-ratio bound

For every \(j\ge1\) define
\[
J_j(t)=\frac{g_j(t)+g_{j+1}(t)}{t(1+t)}.
\]
This is a polynomial: \(g_j(0)=0\), \(g_j(-1)=2(-1)^j\) for \(j\ge1\). More constructively, the coefficient series \((1+w)G(t,w)\) has logarithmic derivative \((1+2t-w)/(1-w^2)\), so
\[
J_1=2,\qquad J_2=\tfrac23(1+2t),\qquad
(j+1)J_j=(1+2t)J_{j-1}+(j-2)J_{j-2}\quad(j\ge3).
\]
Consequently \(J_j\) has degree \(j-1\) and all its coefficients from degree 0 through \(j-1\) are strictly positive. Extend every coefficient sequence by zero beyond its degree.

For a polynomial \(f\) with nonnegative coefficients, say it has ratio bound \(b\ge0\) if \([t^{k+1}]f\le b[t^k]f\) for every \(k\ge0\). Let \(r_j=[t]J_j/J_j(0)\). For any fixed \(n\), every \(J_j\), \(1\le j\le n\), has ratio bound \(b_n=\max_{1\le j\le n}r_j\). This is an induction using the preceding recurrence: the first coefficient is bounded by the definition of \(b_n\); for \(k\ge1\) the coefficients of \((1+2t)J_{j-1}\) in degrees \(k+1\) and \(k\) satisfy the same ratio bound by adding the two inequalities for \(J_{j-1}\). The other summand also preserves the bound. The bases \(J_1,J_2\) satisfy it.

Let \(L_m=\sum_{1\le i\le m,\ i\ {\rm odd}}1/i\), \(H_m=\sum_{i=1}^m1/i\). From \(G(t,w)=\exp(2t\sum_{i\ {\rm odd}\ge1}w^i/i)\), one has \([t]g_m(t)=2/m\) for odd \(m\), and \([t^2]g_m(t)=4L_{m-1}/m\) for even \(m\). The latter follows from \((1/i+1/(m-i))/m=1/[i(m-i)]\). Division by \(t(1+t)\) for these first two coefficients gives
\[
r_{2k}=(2+1/k)L_{2k-1}-1,\qquad
r_{2k+1}=\frac{2(2k+1)}{2k+2}L_{2k+1}-1 .
\]
Here the odd formula includes \(r_1=0\). For \(k\ge1\), write \(L=L_{2k-1}\), so \(1\le L\le k\). Then
\[
r_{2k+2}-r_{2k}=-\frac L{k(k+1)}
+\frac{2k+3}{(k+1)(2k+1)}>0,\qquad
r_{2k}-r_{2k+1}=(1/k+1/(k+1))L-1/(k+1)>0 .
\]
For odd \(n\ge3\) this proves \(b_n=r_{n-1}\).

Multiplication of a nonnegative polynomial of ratio bound \(b\) by \(1+\lambda t\), \(\lambda\ge0\), gives ratio bound \(b+\lambda\). Indeed the degree-one ratio increases by exactly \(\lambda\) when its constant term is positive; in all later degrees the original bound \(b\) already follows by adding the two shifted coefficient inequalities. Applying this successively to the factors of \(Y_n\), we obtain:

**Lemma 2.** For odd \(n\ge5\), \(P=Y_nJ_n\) has ratio bound
\[
R_n=H_n-2+\frac{2n}{n-1}L_{n-2}<K_n/n,\qquad
K_n=(2n^2+n+2)/3.
\]
To prove the strict last inequality without logarithmic estimates, at \(n=5\) it is \(217/60<57/15\). For odd \(n\ge5\), direct subtraction gives
\[
R_{n+2}-R_n=\frac1{n+1}+\frac1{n+2}
+\frac{2(n+2)}{n(n+1)}-\frac{4L_{n-2}}{(n-1)(n+1)}
\le\frac16+\frac17+\frac7{15}<1.
\]
Meanwhile \(K_{n+2}/(n+2)-K_n/n=4/3-4/[3n(n+2)]>1\). Induction proves the claim. In particular every coefficient of \((-n+K_nt)P\) in degrees 1 through \(2n-1\) is strictly positive: its coefficient in degree \(k+1\) is \(K_nP_k-nP_{k+1}\ge (K_n-nR_n)P_k>0\) for \(0\le k\le2n-2\).

## 4. Exact two-degree difference

The polynomial normalization is legitimate. In odd degree \(U=2a/n+O(a^3)\), \(V=O(a^2)\), \(H=a/n+O(a^2)\), so the terms of order \(a^2\) in \(\mathcal B_n(a)\) cancel and \(a^3\) divides it. At \(a=1\), \(U=2,V=2(n-1),H=1\), whence \(\mathcal B_n(1)=0\). Thus \(C_n\) is a polynomial of degree at most \(2n-4\).

Write \(A_j=jg_j(a)\), \(T_j=A_j^2-A_{j-1}A_{j+1}\), \(S_j=j^2g_j(a)-(a+j)(j-1)g_{j-1}(a)\). By the recurrence, \(\mathcal B_j=T_j-2h_j(a)S_j\). Since \(A_{j+1}=2a A_j/j+A_{j-1}\) for \(j\ge1\), direct expansion gives
\[
T_{j+1}+T_j=2a g_j(a)g_{j+1}(a),\qquad
T_{n+2}-T_n=2a g_{n+1}(a)(g_{n+2}(a)-g_n(a)).
\]
From \((1-w)G(a,w)=(1+w)G(t,w)\),
\[
g_{n+2}(a)-g_n(a)=g_{n+2}(t)+2g_{n+1}(t)+g_n(t).
\]
For odd \(n\), define \(E=\sum_{0\le j<n,\ j\ {\rm even}}g_j(t)\) and \(O=\sum_{0\le j<n,\ j\ {\rm odd}}g_j(t)\). The recurrence for \(g_j(t)\) telescopes to \(ng_n(t)=2tE\), \((n+1)g_{n+1}(t)=2t(O+g_n(t))\). In addition
\[
(n-1)g_{n-1}(a)=(n-a)g_n(a)+a g_n(t).
\]
For this last identity, extract coefficients from \(aG(a,w)/(1+w)=(1-w)\partial_w G(a,w)/2\) or directly use the two generating functions. Substituting it and \(g_n(a)=g_n(t)+2(E+O)\) yields \(S_n=2a(E+aO)\). Therefore
\[
S_{n+2}-S_n=2a(g_{n+1}(t)+a g_n(t)).
\]

Abbreviate
\[
A=g_n(t)/t,\quad B=g_{n+1}(t)/t,\quad J=J_n=(A+B)/a,\quad
W=X_{n+1},\quad Y=Y_n,\quad
d=(n+1)(n+2),\quad M=(2n+3+t)/d,\quad
p=2(n+1)/(n+2),\quad D=((n+3)t+2n+3)/d.
\]
The following is the exact identity used in the proof:
\[
\boxed{\quad
\frac{C_{n+2}-C_n}{2}
=\big(2pW-(2a+nM)Y\big)J+
\big(4W/(n+2)-DY\big)B .
\quad}
\]
For explicit verification, \(h_{n+2}(a)=(1+tM)h_n(a)\), \(E=nA/2\) and \(O=(n+1)B/2-tA\). Subtract the expressions \(T_j-2h_jS_j\), divide by \(2ta^3\), and use
\[
A+2B+g_{n+2}(t)/t
=a(pJ+2B/(n+2)),
\]
\[
2\{(1+tM)(B+aA)+M(E+aO)\}
=a\{(2a+nM)J+DB\}.
\]
These are ordinary polynomial identities after inserting the recurrence for \(g_{n+2}(t)\) and \(A+B=aJ\); no coefficientwise division has been made.

## 5. All-degree positivity

In the boxed identity the multipliers of \(W\) are nonnegative polynomials. By Lemma 1 replace \(W\) coefficientwise by its lower bound \((1+c_nt)Y\). Expanding the resulting two affine factors gives
\[
\frac{d}{2}(C_{n+2}-C_n)\succeq
(-n+K_nt)YJ+\big(2n+1+5(n+1)t/3\big)YB .
\]
By Lemma 2, the first summand has strictly positive coefficients in degrees 1 through \(2n-1\); it has degree \(2n-1\). The second has only nonnegative coefficients and strictly positive leading coefficient in degree \(2n\), since \(B=g_{n+1}(t)/t\) has degree \(n\). This proves strict positivity of every nonconstant coefficient of the difference for all odd \(n\ge5\).

The two base polynomials are, by direct substitution,
\[
C_3=-2/3+4t+(8/3)t^2,\quad
C_5=-13/15+(473/90)t+(529/90)t^2+(13/3)t^3+(53/15)t^4+(71/45)t^5+(13/45)t^6 .
\]
They also show positivity of all nonconstant coefficients of \(C_5-C_3\). Induction completes the proof, including the asserted exact degree. At zero the boxed difference identity uses \(W(0)=Y(0)=1\), \(J(0)=2/n\), \(B(0)=0\). It gives \(C_{n+2}(0)-C_n(0)=-4/d\), confirming the source's formula
\[
C_n(0)=-4\sum_{j=1}^{(n-1)/2}\frac1{2j(2j+1)}<0 .
\]
The leading coefficient is positive (indeed it agrees with Proposition 12.5). In particular \(C_n\) is strictly increasing on \(t\ge0\), with exactly one positive root. The source's threshold theorem already identifies the root in the physical interval \(0<t<1\); the new result is the all-degree coefficient assertion and the stronger raw difference assertion, not a second count for the known threshold theorem. The raw difference's negative constant does **not** by itself imply all-degree root ordering, and the proof does not claim that result.

## 6. Verification and priority

The companion [Lean 4.36.0-rc2 Std file](../sims/DencilCoefficients44.lean) kernel-checks 22 exact declarations: the normalized comparison residual and bases, Turán step, parity-linear identity, the two cancellation identities, lower affine factors, the general coefficient-ratio propagation and linear-factor sign arguments, literal source base polynomials, harmonic ratio/difference identities and base margin. All reports use only propext, Classical.choice, Quot.sound. No sorry or native_decide. The generating-function-to-polynomial bridge and final induction are given above as ordinary mathematics; this is not yet a full Lean formalization of the entire original theorem.

Primary source scope was checked from the indexed primary PDF at [Prop.12.5](https://arxiv.cnoctave.top/pdf/2612.04540#page=21) and [§24](https://arxiv.cnoctave.top/pdf/2612.04540#page=42), together with the abstract/version history. Direct screenshot retrieval failed; the indexed text includes the exact definitions and statement. A bounded search for Dencil + coefficient positivity and the exact arXiv identifier + coefficient positivity on 6 December 2026 found the source and mirrors/indexes but no subsequent proof. This is favorable scoped priority, not an exhaustive literature guarantee. Independent reviewers must check the exact separate source question, both induction lemmas, the literal two-degree identity, normalization, and priority. Do not increment the verified count until the independent gates are met.
