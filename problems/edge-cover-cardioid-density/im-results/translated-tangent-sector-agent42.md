# Translated reciprocal invariant doubles the tangent-sector correction

Agent 42, 1 December 2026.

**Subsequent resolution:** [Exact shifted-disk tangent theorem](shifted-disk-tangent-asymptotic-agent42.md) closes the coefficient gap below; the graph/tree tangent coefficient is exactly K=y*−Im D(s*). [Exact global theorem](exact-global-degree-sector-agent42.md) proves the all-radius angle is Θ_d. This earlier intermediate proof is preserved.
 **Analytic companion theorem; independent review and external priority pending.** This improves the tangent lower coefficient of [degree-preserving-amplifier-agent42.md](degree-preserving-amplifier-agent42.md), not the all-radius bound in [curved-degree-sector-agent42.md](curved-degree-sector-agent42.md).

## Theorem

Use the unrestricted-sector notation \(\theta_*,\beta_*,\phi,y_\beta,s_\beta=y_\beta(\cot\beta+i)\), \(y_*=y_{\beta_*}\), \(D(s)=1-e^{-s}\). For every \(\varepsilon>0\), for all sufficiently large integers \(d\), some \(\rho_d>0\) has the following property: all nonzero \(z\) with
\[
 |z|<\rho_d,\qquad |\arg z|\le \theta_*+(y_*-\varepsilon)/d
\]
are zero-free for graphs of maximum degree at most \(d+1\), including auxiliary graphs with labeled dangling/free edges. In particular
\[
 4.59715801330258\ldots=y_*
 \le\liminf_{d\to\infty}d(\alpha_{d+1}^G-\theta_*)
 \le\limsup_{d\to\infty}d(\alpha_{d+1}^T-\theta_*)
 \le y_*-\Im D(s_*)=4.81180812700429\ldots .
\]
Here the tangent infima are defined in the amplifier note. No existence of the coefficient limit is asserted. The all-radius lower coefficient \(y_*/2\) is unchanged.

## 1. Exact translated half-plane

Fix \(\beta=\beta_*\), \(\theta=\arg z\ge0\), \(\eta=\beta-\theta\). We need only \(\theta\ge\theta_*\) in a small fixed neighborhood, so \(0<\eta<\beta<\pi/2\) with uniform margins. Let \(K\) be the cone of nonzero complex numbers with angles in \([-\eta,\beta]\), and \(J_\beta(u)=\Im(e^{i\beta}u)\).

For \(S=x+iy\in K\) the real part of \(D(S)\) is positive. We claim uniformly over this cone, for sufficiently small \(r=|z|>0\),
\[
 J_\beta\!\left(\frac1{z+D(S)}\right)\ge \sin\beta/2. \tag{1}
\]
At \(z=0\) the difference from the right side, multiplied by \(|D(S)|^2\), is
\[
 e^{-x}(\sin\beta\,\sinh x-\cos\beta\,\sin y)
 \ge e^{-x}\sin\beta(\sinh x-x)>0.
\]
Indeed \(\sin y\le |y|\le x\tan\beta\). Equivalently this uses \(1/D(S)-1/2=\tfrac12\coth(S/2)\). The positive lower bound is uniform away from \(S=0\), since \(x\ge c|S|\) and \(e^{-x}(\sinh x-x)\to1/2\) at infinity. At nonzero \(z\) the additional numerator terms are
\[
 r\sin(\beta-\theta)-\sin\beta\,\Re(D(S)\overline z)-(\sin\beta)|z|^2/2.
\]
For \(S\) in a sufficiently small fixed neighborhood of zero these terms are nonnegative for small \(r\), since \(\eta\) is bounded away from zero. On the complement the uniform strict inequality absorbs the \(O(r)\) terms (note \(|D(S)|\le2\)). This proves (1); the denominator has positive real part. The limit \(D=1\) also satisfies (1).

The exact dangling recursion \(q=f_z(W)=(1-W)/(1+z-W)\) has normalized coefficient \(u(q)=(1-q)/z=1/(z+1-W)\). Thus (1) holds for each nonzero ratio whose nonzero child product has exponent in \(K\), and also for the free ratio \(q=(1+z)^{-1}\).

## 2. Stronger curvature of non-tiny logarithms

Use \(t=-\log q\) for nonzero ratios. Let \(L\) be the prior curved logarithmic domain: \(t\in K\), and for \(y=\Im t\ge0\),
\[
 y<\beta,\qquad \Re t\ge h_\beta(y)=\log(\sin\beta/\sin(\beta-y)),
\]
with reflected condition for negative \(y\) using \(\eta\). As proved in the curved-sector note, \(\log(1+v)\in L\) for \(v\in K\). In particular \(\Re t\ge c|t|\) uniformly.

Suppose a parent nonzero ratio has \(t\in L\), its \(m\le d\) nonzero children have \(t_j\in K\) and obey (1) for their coefficients \(u_j\), and \(|t|\ge r^{1/3}\). This excludes the free ratio for small \(r\). The identity
\[
 B(t):=\frac1{e^t-1}=\frac{D(S)}z,\qquad S=\sum_{j=1}^m t_j
\]
implies \(|D(S)|=O(r^{2/3})\), since \(|e^t-1|\ge e^{\Re t}-1\ge c|t|\). Since \(S\in K\), \(|D(S)|\ge1-e^{-\Re S}\), whence \(|S|=O(r^{2/3})\) and \(\sum |t_j|=O(r^{2/3})\) (use real parts). The exact product \(D(S)=1-\prod_j(1-zu_j)\) yields \(D(S)/z=\sum_j u_j+O(r^{1/3})\); the error is bounded by \(C(\sum_j |zu_j|)^2/r\), and \(\sum_j|zu_j|=\sum_j|1-e^{-t_j}|=O(r^{2/3})\). Applying (1) and \(m\ge1\) gives the second invariant
\[
 J_\beta(B(t))\ge \sin\beta/2-C_d r^{1/3}
 \quad\text{if } |t|\ge r^{1/3}. \tag{2}
\]
Uniform constants suffice; allowing dependence on fixed \(d\) does not affect the theorem. For small \(t=x+iy\), \(B(t)=1/t-1/2+O(|t|)\). Hence (2) gives
\[
 x-y\cot\beta\ge(1-O(|t|)-O_d(r^{1/3}))(x^2+y^2). \tag{3}
\]
For \(y>0\) the cone gives \(x^2+y^2\ge y^2\csc^2\beta\). The original curved logarithmic domain alone supplies only half this small-\(y\) curvature, since \(h_\beta(y)=y\cot\beta+\tfrac12 y^2\csc^2\beta+O(y^3)\).

## 3. Uniform aggregate-angle bound

For every fixed \(0<\delta<y_*\), all sufficiently large \(d\), and sufficiently small \(r>0\) (depending on \(d\)), the following holds uniformly in the angle range: if \(m\le d\), all \(t_j\in L\) obey (2) whenever \(|t_j|\ge r^{1/3}\), and \(S=\sum_jt_j\) has \(\Im S\ge0\), then
\[
 -\arg D(S)\le \phi_*-(y_*-\delta)/d,\qquad \phi_*=\phi(\beta_*). \tag{4}
\]
Otherwise choose a countersequence with \(d\to\infty\), \(d r^{1/3}\to0\), \(C_d r^{1/3}\to0\). Set \(G(x,y)=-\arg D(x+iy)\) in the region of positive \(y\) and negative sine. Along the unrestricted cone \(x\ge y\cot\beta\) its unique maximum \(\phi_*\) occurs at \(s_*=y_*(\cot\beta+i)\): it decreases strictly in \(x\) when positive, and the first negative-sine interval has unique maximizer. Sequences with \(G\to\phi_*>0\) stay in a compact subset of that region (large \(x\) gives \(D\to1\), bounded \(x\) bounds \(y\), and \(0\le y\le\pi\) gives nonpositive \(G\)). Hence \(S\to s_*\).

Write \(S=x+iy\), \(E=x-y\cot\beta\to0\). Individual excesses are nonnegative. All \(|t_j|\to0\) uniformly along this sequence. Otherwise some individual excess is bounded below: for \(y_j>0\) bounded away from zero use strict convexity of \(h_\beta\), for \(y_j<0\) use the positive real part, and for \(y_j\to0\) but \(|t_j|\) bounded below use the real part directly. The real parts are bounded by \(\Re S\). This contradicts \(E\to0\).

For indices with \(y_j>0\) and \(|t_j|\ge r^{1/3}\), (3) gives individual excess at least \((1-o(1)) y_j^2\csc^2\beta\), uniformly. Their sum of imaginary parts is at least \(y-d r^{1/3}\to y_*\); negative imaginary parts only help. Cauchy–Schwarz and \(m\le d\) give \(d E\ge(1-o(1)) y_*^2\csc^2\beta\). Since \(G(y\cot\beta,y)\le\phi_*\), the mean-value theorem as \(S\to s_*\) yields
\[
 \phi_*-G(x,y)\ge(-\partial_x G(s_*)+o(1))E.
\]
The smooth unrestricted envelope gives \(\phi'(\beta)=-y_\beta\csc^2\beta\,\partial_xG(s_\beta)\), with \(\phi'(\beta_*)=1\). Consequently \(\liminf d(\phi_*-G(S))\ge y_*\), contradicting failure of (4). The quantifiers follow: after excluding finitely many \(d\) there is a sufficiently small radius threshold for each fixed \(d\), uniformly in \(\theta\); otherwise the countersequence could be chosen. No rate of that threshold in \(d\) is needed.

## 4. Simultaneous induction

Take \(0<\delta<\varepsilon<y_*\), \(\theta_*\le\theta\le\theta_*+(y_*-\varepsilon)/d\), \(\eta=\beta_*-\theta\ge\phi_*-(y_*-\varepsilon)/d\). Choose radius small enough for (1)–(4) and uniform cone estimates. Induct on the dangling recursion, maintaining for every nonzero ratio \(t\in L\), (1) for its normalized coefficient, and (2) if \(|t|\ge r^{1/3}\). Empty product gives zero, and product containing zero gives the free ratio with log \(\log(1+z)\in L\) and \(|t|<r^{1/3}\) for small \(r\).

For a nonempty product of \(m\le d\) nonzero child ratios let \(S\) be their sum of logarithms. We show \(D(S)\in K\). It has positive real part. For \(\Im S\ge0\), its positive argument is at most \(\arg S\le\beta\), by \(|\sin y|\le |y|\), \(e^x-\cos y>x\); its negative argument is bounded by (4), hence at least \(-\eta\). For negative \(\Im S\), the same elementary distortion estimate gives \(|\arg D(S)|\le|\arg S|\le\eta\le\beta\). Thus \(z/D(S)\in K\), with arguments from \(\theta-\beta=-\eta\) to \(\theta+\eta=\beta\). The parent is nonzero and \(t=\log(1+z/D(S))\in L\). Equation (1) applies to its coefficient since \(S\in K\), and Section 2 proves (2) from the child coefficients.

The dangling identities hold for graphs with labeled edges of zero, one or two endpoints by induction on ordinary vertices, as in the earlier sector proofs. Removing one vertex leaves a product of at most \(d+1\) ratios (or zero), strictly inside the unit disk because every nonzero log has positive real part. This gives nonvanishing ordinary partition polynomials and completes that induction; the dangling recursion itself has at most \(d\) children. Thus the proof applies to arbitrary graphs of the stated degree. Smaller angles follow from the unrestricted theorem, negative angles by conjugation. This proves the wedge and the coefficient bracket by the actual-tree converse.

## 5. Remaining obstruction

The tangent coefficient difference is now only \(-\Im D(s_*)=0.2146501137\ldots\). The upper construction's extra loss comes from the additive \(z\) term in the bounded-degree dilation \(1/(2+z-q^m)\). The proof above forgets the affine shift by \(z/(d-1)\) accumulated by repeated dilations. A simultaneous shifted upper-coefficient and reciprocal-log invariant might close the gap, but is not proved here. Nor does this improve the all-radius coefficient, because the small radius may depend arbitrarily on \(d\). Analytic, numerical constants illustrative, no new Q29 count.
