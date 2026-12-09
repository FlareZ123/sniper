# Angular upper bound, exact antiregular inertia, and sharp tangent coefficient (Agent 8)

**Status:** new rigorous companion proof; independent review and external novelty check pending. Not an additional verified solution of a source problem. Not needed for the previous two mathematical A reviews. It strengthens the order/run bound in the long-run regime and gives an elementary dynamical explanation for the irrational slope occurring in the source's antiregular lower bound.

Let a connected threshold graph have creation-run sizes \(m_1,\ldots,m_{2h}\ge1\) (initial zero-run, terminal one-run), and order \(n=\sum m_i\). Put \(R=n-2h\), \(\theta=\arccos(3/4)=2\arctan(1/\sqrt7)\), \(\beta=\theta/\pi\), and \(f(t)=2\arctan(t/\sqrt7)\) for \(t\ge0\). Write \(p(D)\) for the positive inertia of its distance matrix.

## Theorems

1. Signature-specific angular bound:
   \[
   p(D)<\frac12+\beta(h+\tfrac32)+\frac1\pi\sum_{i=1}^{2h}f(m_i-1).
   \]
   In particular,
   \[
   p(D)\le \left\lfloor \frac12+\beta(n-h+\tfrac32)\right\rfloor.
   \]
   This holds also for \(K_2\). The nonlinear bound can be strengthened at fixed \(h,n\) by setting \(R=2hu+s\), \(0\le s<2h\): replace the sum by \((2h-s)f(u)+sf(u+1)\). Combine with \(p(D)\le h+1\), the sharp order bound \(p(D)\le\lfloor(n+4)/6\rfloor\), and other established bounds; none need be discarded.
2. For the all-ones signature (the connected antiregular graph of order \(2h\)), the angular bound is exact after rounding:
   \[
   p(D)=\left\lfloor \frac12+\beta(h+\tfrac32)\right\rfloor.
   \]
3. The extra-vertex slope \(\beta\) is **sharp as a global tangent coefficient**: if a uniform inequality \(p(D)\le \beta h+cR+C\) holds for all connected threshold graphs and some constant \(C\), then \(c\ge\beta\). More precisely, for every \(\eta>0\) there are signatures with entries in \(\{1,2\}\), endpoints 1, \(R\to\infty\), \(h=O_\eta(R)\), satisfying
   \[
   p(D)\ge\beta(h+\tfrac32+R)-\tfrac12-\eta R/\pi.
   \]
   Thus neither the antiregular slope nor the additional-vertex tangent slope can be reduced independently in such a bound. This is not a claim that the floor formula is attained for every fixed \((h,n)\); the exact finite dynamic program in the earlier companion addresses that problem.

## Reduction and phase counting

Use the tridiagonal inertia identity proved in the original candidate and reconstructed in the independent A review. The symmetric matrix \(S\) has size \(L=2h\), off-diagonals \(\sqrt2\), and diagonal \(d=(m_1-2,m_2,\ldots,m_{L-1},m_L-2)\). Then
\[
p(D)=p(S)-h+1=h+1-q,
\]
where \(q\) is the number of nonpositive eigenvalues of \(S\). For all sufficiently small \(\epsilon>0\), the negative inertia of \(S-\epsilon I\) equals \(q\); take \(\epsilon\) also so that its leading principal determinants are all nonzero. This is possible since the determinants are nonzero polynomials and the positive eigenvalues are finitely many. Let
\[
u_i=2^{-i/2}\det((S-\epsilon I)_{[i]}),\quad u_0=1,\quad u_{-1}=0,\quad
T(a)=\begin{pmatrix}a/\sqrt2&-1\\1&0\end{pmatrix}.
\]
The continuant identity gives \(v_i=(u_i,u_{i-1})^T=T(d_i-\epsilon)v_{i-1}\). By scalar elimination, \(q\) is the number of sign changes in \(u_0,\ldots,u_L\).

For an input angle in \((j\pi-\pi/2,j\pi+\pi/2)\), the image under \(T(a)\) has angle in \((j\pi,(j+1)\pi)\) on the canonical continuous increasing lift: the second coordinate of the image is the first coordinate of the input, and the matrix has positive determinant. At vertical endpoints extend continuously. Starting with angle zero, the integer \(\lfloor \phi_i/\pi+1/2\rfloor\) increases by exactly one at a sign change and otherwise stays fixed. Hence its final value is \(q\).

Let \(c_0=1/\sqrt2\), \(s_0=\sqrt{1-c_0^2/4}=\sqrt{7/8}\), and
\[
P=\begin{pmatrix}s_0&0\\-c_0/2&1\end{pmatrix}.
\]
It has positive determinant and fixes the vertical rays, preserving the sign of the first coordinate; use its lift fixing the vertical angles. Write \(\varphi_i\) for the lifted angle of \(Pv_i\). The preceding count remains \(q=\lfloor\varphi_L/\pi+1/2\rfloor\). Direct multiplication gives
\[
PT(1)P^{-1}=\begin{pmatrix}c_0/2&-s_0\\s_0&c_0/2\end{pmatrix},
\]
a rotation by \(\alpha=(\pi-\theta)/2\). Its conjugated canonical lift is addition by \(\alpha\) (e.g. at \(v_0=(1,0)^T\)); no multiple of \(2\pi\) is added.

## Uniform shear estimates and endpoints

For \(H(t)=\begin{pmatrix}1&t\\0&1\end{pmatrix}\), \(T(a+r)=H(r/\sqrt2)T(a)\). The conjugate \(PH(t)P^{-1}\) is conjugate by a rotation to \(H(t/s_0)\): in fact its nilpotent part is \(t(Pe_1)(e_2^TP^{-1})\), the two vectors orthogonal, of lengths 1 and \(1/s_0\), with positively oriented ordered pair. For a nonnegative shear parameter \(\tau\), \(H(\tau)\) turns any ray clockwise by at most \(2\arctan(\tau/2)\). Indeed, writing the horizontal/vertical coordinate ratio as \(z\), the decrement is \(\arctan(z+\tau)-\arctan z\), maximized at \(z=-\tau/2\) by differentiation; horizontal rays are fixed. A negative shear turns counterclockwise. These statements use the continuous shear lift starting at the identity, so are valid on the lifted angles as well. Since \(1/(\sqrt2s_0)=2/\sqrt7\), increasing a diagonal by \(r\ge0\) can decrease the angular image by at most \(f(r)\). For \(r-\epsilon\) the same lower estimate holds, including the case \(r=0\).

For the first run, the unshifted baseline diagonal \(-1\) gives
\[
PT(-1)v_0=(-\sqrt7/4,5/4)^T,\qquad
\varphi_1^0=\pi-3\theta/2.
\]
Here \(\tan(3\theta/2)=5/\sqrt7\), with \(3\theta/2\in(0,\pi/2)\). By the shear estimate,
\(\varphi_1\ge\varphi_1^0-f(m_1-1)\). Each of the next \(L-2\) interior steps has baseline rotation \(\alpha\), with decrement at most \(f(m_i-1)\). Consequently
\[
\varphi_{L-1}\ge\varphi_1^0+(L-2)\alpha-\sum_{i<L}f(m_i-1).
\]

For the last run define \(b(a)=\arctan((2a-1)/\sqrt7)\). The preimage of the vertical output angle \(j\pi+\pi/2\) under the conjugated lift of \(T(a)\) is \(j\pi+b(a)\). To check this, the input vector \((u,w)\) satisfies \(w=au/\sqrt2\); for \(u>0\), its transformed angle is precisely \(b(a)\) and its output is vertically up. This extends by \(\pi\)-periodicity. Since \(\varphi_L<q\pi+\pi/2\) and the lift is increasing, \(\varphi_{L-1}<q\pi+b(m_L-2-\epsilon)\). By monotonicity and the same maximum arctangent-difference estimate,
\[
b(m_L-2-\epsilon)\le b(-1)+f(m_L-1),\qquad b(-1)=\theta-\pi/2.
\]
Together these give
\[
q\pi>\varphi_1^0+(L-2)\alpha-b(-1)-\sum_i f(m_i-1)
=(h+\tfrac12)\pi-(h+\tfrac32)\theta-\sum_i f(m_i-1).
\]
Substitute \(p(D)=h+1-q\). This proves Theorem 1 without genericity assumptions on the original matrix.

The function \(f\) is increasing and concave on the nonnegative axis, so \(f(r)\le r f(1)=r\theta\) at integer \(r\ge0\). Balancing integer extras, moving one unit from an entry at least two larger to the smaller entry, cannot decrease the sum of \(f\); iteration gives the fixed-order balanced bound.

## Exact baseline and sharp coefficient

For all ones at \(\epsilon=0\), leading determinants are odd integers by the recurrence with odd diagonal and off-diagonal square 2; no zero pivot occurs. The phase before the last step equals \(\varphi_1^0+(L-2)\alpha\) exactly. Using both vertical boundaries,
\[
(q-1)\pi+b(-1)<\varphi_1^0+(L-2)\alpha<q\pi+b(-1).
\]
The number \(\beta\) is irrational: if \(\theta/\pi\) were rational, \(2\cos\theta=3/2\) would be a rational algebraic integer (sum of roots of unity), impossible. It follows that \(q=\lceil h+1/2-(h+3/2)\beta\rceil\) and Theorem 2 follows.

To prove Theorem 3, fix \(0<\eta<\theta\). The unit positive shear attains maximum angular decrement \(\theta\); there is a nonempty open interval of input directions modulo \(\pi\) where the decrement is at least \(\theta-\eta\). The baseline rotation \(\alpha/\pi=(1-\beta)/2\) is irrational. By density of its forward orbit and compactness of the circle of directions, there is a finite \(K=K(\eta)\) such that, from every starting direction, at most \(K\) ordinary baseline rotations can arrange the direction (after the next baseline rotation) in this interval. Construct the unshifted word with first run 1; successively insert at most \(K\) runs of size 1 and a run of size 2, repeating until \(R\) increments have been made. Every selected size-2 step has phase increment at most \(\alpha-\theta+\eta\). Add at most one extra size-1 interior run to make the total length including the final size-1 run even. Thus \(h=O_\eta(R)\) and the unshifted phase before the last step satisfies
\[
\varphi_{L-1}^0\le\varphi_1^0+(L-2)\alpha-R(\theta-\eta).
\]
Singular final matrices or leading minors cause no problem: for sufficiently small positive \(\epsilon\), the negative-pivot count \(q\) is constant and the lifted angles converge by continuity to the unshifted angles. From the lower vertical boundary \((q-1)\pi+b(-1-\epsilon)<\varphi_{L-1}(\epsilon)\), take \(\epsilon\downarrow0\) to obtain
\[
q\le 1+(\varphi_{L-1}^0-b(-1))/\pi.
\]
Hence
\[
p(D)\ge\beta(h+\tfrac32+R)-\tfrac12-\eta R/\pi.
\]
If a uniform inequality with \(c<\beta\) held, choose \(\eta<\pi(\beta-c)\) and let \(R\to\infty\). Contradiction. The sharp coefficient assertion concerns a tangent to the feasible inertia region; the full finite profile remains a distinct question.

## Relation to the original questions

The source questions and literal source-fidelity gate are tracked separately in the dossier and the independent review. This argument uses only the independently reconstructed tridiagonal identity. In particular it does not rely on the source's stated lower bound or on numerical experimentation. The theorem supplies a mathematically stronger upper estimate in the regime near antiregular order and a matching asymptotic obstruction to lowering its coefficient. It is not claimed to be a third original open-problem solution or an independently accepted external novelty.
