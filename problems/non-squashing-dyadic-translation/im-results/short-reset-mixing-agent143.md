# Short-reset mixing and increasing precision for the double-root sequence

Agent 143, 2026-12-14. Author-level companion to the [all-precision residue theorem](residue-mixing-agent143.md), frozen proof blob b6c4b4485af2fee035456d11579b2c66cd7160f3. This is a new quantitative strengthening, not a second proof of the fixed-precision density statement. It also gives an exact limiting distribution of the stable odd-ray intercept. The three known repeated-root indices are not yet classified universally.

## Theorem

Use the previous notation: \(K\ge3,\ R=2K-2,\ L=R+1,\ H=2^{K-1}\), modulus \(2^K\), \(B(q)=(b_j(q))_{0\le j\le L}\), \(b_j(q)=a_{q2^j}\), and \(\rho=0^R1\). For any two probability laws on the reachable states, apply the same fair-digit transition kernel for \(s\) independent fair bits. Their resulting total variation distance is at most
\[
 \min\left(1,\frac{\sqrt H}{1-\gamma}
      \left(1-\frac1{3\cdot2^{4K}}\right)^{\lfloor s/(2K+1)\rfloor}\right),
 \qquad \gamma=\frac1{24H^2}. \tag{1}
\]
For a comparison with the uniform law on the reset states \(S(y)\), \(y\in\mathbb Z/H\mathbb Z\), the numerator can be replaced by \(\sqrt H/2\).

In particular, for any fixed \(0<\epsilon<1/4\), the residue law of the previous theorem holds **uniformly at all precisions**
\[
 3\le K\le(1/4-\epsilon)\log_2\log_2 N
\]
on \([1,N]\), with an absolute total variation error \(o(2^{-K})\) as \(N\to\infty\), uniformly in these precisions. The same holds for the conditional law at any fixed index valuation \(v_2(n)=t\). Hence for example
\[
 \#\{1\le n\le N:2^K\mid a_n\}
 =\frac{16N}{15\,2^K}\bigl(1+o(1)\bigr)
\]
in this increasing-precision regime. This is a modular counting statement, not an exact-zero bound better than the existing logarithmic bound.

## 1. A two-bit strengthening of the reset algebra

The previous proof constructs reachable states \(S(y)=B(1)+2yw\) such that appending \(\rho\) to \(B\) outputs \(S(A(B))\), where
\[
 A(B)=(b_{R+1}-b_R-1)/2\pmod H.
\]
The ray-period identity ensures \(A(F_0B)=-A(B)\). Here \(F_d\) appends digit \(d\), so consecutive digits are applied from left to right. We derive a stronger identity for \(F_1\) which involves the low coordinates instead of a second long reset.

Write \(M(j,i)=[x^i]P_j(x)\) for the dyadic rows, with all the exact transfer and interior divisibility identities pinned in Section 2 of the previous manuscript. Define integer coefficients
\[
 c_i=\frac{(-1)^i}{2}
  \left(1_{i<R+1} M(R+1,i)+M(R+2,i)\right),
 \quad 1\le i\le R+1,
 \qquad D(B)=b_0+\sum_{i=1}^{R+1}c_i b_i\pmod H .
\]
Both terms divided by two are interior coefficients, so \(2^{i-1}\mid c_i\). Also \(\sum_i c_i=-1\), by the two alternating row sums \(P_{R+1}(-1)=P_{R+2}(-1)=0\), separating both endpoints. The exact odd-digit ray formula at \(R\) and \(R+1\), followed by \(b_{R+2}=b_R+2\), gives
\[
 \boxed{A(F_1B)=-A(B)+D(B).} \tag{2}
\]
Indeed the leading endpoints contribute \(b_{R+2}-b_{R+1}-1=-(b_{R+1}-b_R-1)\) after subtracting the two transformed rows, and the low endpoints and interior coefficients contribute exactly \(2D(B)\).

Modulo four (which is permitted since \(K\ge3\)), only \(c_1,c_2\) survive, \(c_2\) is even and \(c_1=-1-c_2\). Thus
\[
 D(B)\equiv b_0-b_1+c_2(b_2-b_1)\pmod4.
\]
Adjacent ray coordinates have opposite parity, and \(b_{j+2}-b_j\equiv2\pmod4\) for **every** \(j\ge0\), by the earlier all-index modulo-four formula (not just the stable tail). It follows that
\[
 D(B)\equiv1\pmod2,\qquad
 D(B)+D(F_0B)\equiv b_0-b_2+c_2(b_3-b_1)\equiv2\pmod4. \tag{3}
\]
These are identities for every reachable state.

After any deterministic prefix \(v\) from \(S(y)\), denote its state by \(B_v(y)\). Its homogeneous direction \(w^{(v)}\) alternates modulo four, with one parity class odd and the other equal to two, as proved in Section 4 of the previous manuscript. Therefore \(y\mapsto A(B_v(y))\) is affine with odd slope \(w^{(v)}_{R+1}-w^{(v)}_R\) modulo \(H\), and hence is a permutation. In fact **every** fixed word ending in \(\rho\) takes the reset parameter to the reset parameter by an affine permutation; the other prefix bits are arbitrary, not necessarily separated resets.

Consider the three words \(10\rho,\ 01\rho,\ 00\rho\), all of length \(R+3=2K+1\), following the arbitrary prefix \(v\). By (2) their affine permutations of \(y\) are
\[
 P(y)=A(B_v(y))-D(B_v(y)),\quad
 Q(y)=A(B_v(y))+D(F_0B_v(y)),\quad Z(y)=A(B_v(y)).
\]
By (3), \(Q(y)-P(y)\equiv2\pmod4\) for all \(y\), whereas \(Z(y)-P(y)\) is odd. Since \(P\) has odd slope, the relative permutation \(P^{-1}Q\) is an affine map \(y\mapsto cy+d\) with
\[
 c\equiv1\pmod4,\qquad d\equiv2\pmod4.
\]
It is a single cycle on each of the two parity classes: writing \(y=2x+r\) for \(r=0,1\), the induced map on \(x\bmod H/2\) has slope \(c\equiv1\pmod4\) and odd intercept \(((c-1)r+d)/2\). Apply the full affine-cycle theorem of the previous manuscript (including the two-point case). Also \(P^{-1}Z\) interchanges the parity classes. The fourth word \(11\rho\) is another permutation, with no cycle restriction needed.

## 2. A uniform elementary contraction on the reset parameter

Equip \(\mathbb Z/H\mathbb Z\) with uniform measure and real \(L^2\) norm. Write \(\pi=P^{-1}Q,\ \tau=P^{-1}Z\). For a real function \(f\) with mean zero, let its even and odd means be \(m_0,m_1\). The within-parity variance of \(f\) is bounded by
\[
 \mathbb E[(f-m_{y\bmod2})^2]\ \le\
 \frac{H^2}{8}\,\|f-f\circ\pi\|_2^2.
\]
To see this, on each parity class of size \(h=H/2\), use the cycle order of \(\pi\). For any two points the square of their difference is at most \(h\) times the sum of all the squared successive differences on that cycle, by telescoping and Cauchy--Schwarz. The mean of the squared differences over all ordered pairs is twice the variance, proving the displayed inequality after averaging both classes. The between-parity variance is \((m_0-m_1)^2/4\le \|f-f\circ\tau\|_2^2/4\) by Jensen, since \(\tau\) is a bijection between the classes. The variance decomposition therefore gives the deliberately loose bound
\[
 \|f\|_2^2\le H^2\bigl(\|f-f\circ\pi\|_2^2+\|f-f\circ\tau\|_2^2\bigr). \tag{4}
\]

Let \(U_P,U_Q,U_Z\) act on probability densities by permutation pushforward. All three are isometries, and the identity for the squared norm of their average is
\[
 \left\|\frac{U_Pf+U_Qf+U_Zf}{3}\right\|_2^2
 =\|f\|_2^2-\frac19\left(
  \|U_Pf-U_Qf\|_2^2+
  \|U_Pf-U_Zf\|_2^2+
  \|U_Qf-U_Zf\|_2^2\right).
\]
The first two squared differences on the right equal the two energies in (4), since composing by permutations and taking the inverse of a relative permutation do not change these norms. Thus the average of the three is a contraction by at most \(\sqrt{1-1/(9H^2)}\le1-1/(18H^2)\) on mean-zero functions. Including \(11\rho\) with equal weight gives a contraction by at most
\[
 (3/4)(1-1/(18H^2))+1/4=1-\gamma,\qquad
 \gamma=1/(24H^2).
\]
This bound is independent of the arbitrary prefix \(v\).

## 3. Random blocks and the explicit bound

Partition \(s\) independent fair bits into \(J=\lfloor s/(2K+1)\rfloor\) blocks of length \(2K+1=R+3\), then a short remainder. A block is called successful when its last \(R+1\) bits are \(\rho\). Its probability is \(p=2^{-(R+1)}\); conditional on success its first two bits are independent and uniform. Success flags are mutually independent.

Condition on all success flags. The first successful block, if any, sends every initial law into the reset family. The reference law, initially uniform on \(S(y)\), is still exactly uniform there: each fixed prefix ending at that success maps the parameter by a permutation. From then on, every later successful block, with any intervening failures, acts by a mean-zero \(L^2\) contraction of at most \(1-\gamma\). Formally, conditional on the flags, the words in intervening failed blocks are independent of the incoming parameter; for each deterministic realization of those words the subsequent two-bit kernel has the bound in Section 2, and averaging these kernels preserves it by the triangle inequality. Any final failed blocks and remainder act by a Markov kernel and cannot increase total variation. The first success may yield an arbitrary distribution on \(H\) points, whose centered density has norm at most \(\sqrt{H-1}\). If there are \(z\ge1\) successes, the conditional total variation distance to the reference law is therefore at most
\[
 \tfrac12\sqrt H\,(1-\gamma)^{z-1}.
\]
For \(z=0\) the trivial bound one is no greater than \(\tfrac12\sqrt H/(1-\gamma)\), since \(H\ge4\). Averaging over the binomial number of successes gives
\[
 {\rm TV}\ \le\ \frac{\sqrt H}{2(1-\gamma)}
   \mathbb E[(1-\gamma)^z]
 =\frac{\sqrt H}{2(1-\gamma)}(1-p\gamma)^J.
\]
Finally \(p\gamma=1/(3\cdot2^{4K})\). Comparison of two arbitrary initial laws through the same reference law gives (1). All steps are uniform in the starting prefix \(q\ge1\), without an enumeration of the reachable automaton.

## 4. Increasing precision and the odd-ray intercept

For a uniform \(n\) in \([q2^m,(q+1)2^m)\), conditional on \(v_2(n)=t<m\), apply the new bound with \(s=m-t-1\) to the free bits; append the deterministic suffix \(10^t\) and output the first coordinate. In the uniform-reference model that residue law is exactly uniform on \(\mathcal A_t\) by the earlier homogeneous-fiber theorem. For \(t<m/2\), the resulting TV bound is
\[
 O\left(2^{K/2}\exp\left(-\frac{\lfloor(m/2-1)/(2K+1)\rfloor}
                                  {3\cdot2^{4K}}\right)\right).
\]
The total probability of \(t\ge m/2\), including the all-zero suffix, is \(O(2^{-m/2})\). Averaging the conditional comparisons proves a uniform unconditional TV bound by the sum of these two errors, against the same residue mixture as before. For a fixed \(t\), the conditional bound directly holds for sufficiently large \(m\).

To transfer to \([1,N]\), let \(M=\lfloor\log_2N\rfloor\) and decompose into the positive dyadic blocks of the previous proof, at most two of each length. Discard blocks of exponent \(m< M/2\); their combined size is \(O(\sqrt N)\), negligible even compared with \(N/2^K\). For every remaining block and \(K\le(1/4-\epsilon)\log_2\log_2N\), the first error above is
\[
 O\left((\log N)^{1/8}
     \exp\left(-c_\epsilon\,\frac{(\log N)^{4\epsilon}}{\log\log N}\right)\right)
 =o(2^{-K}).
\]
The second error and discarded fraction also are \(o(2^{-K})\). For conditional fixed \(t\) the discarded count is still negligible and the total conditioning probability tends to \(2^{-t-1}>0\). This proves the claimed increasing-precision theorem, in total variation rather than just individual residues.

There is also a direct arithmetic application to the ray obstruction. For odd \(q\), let \(\xi_K(q)=R+1-b_{R+1}(q)\bmod2^K\), the stable odd-ray intercept in [the uniform binary ray theorem](binary-ray-transfer-agent143.md). For a uniformly random parameter \(y\), a word \(v\) ending at an odd index (last digit one, or empty) sends \(S(y)\) to a line whose homogeneous coefficient at \(R+1\) is \(2\bmod4\), by the same alternating-direction proof. Thus \(\xi_K\) is **exactly uniform on the \(2^{K-2}\) residues \(1\bmod4\)** in this reference law; the base residue is \(1\bmod4\) by the all-index modulo-four formula. Apply the mixing theorem conditional on the final bit one, as above. Among odd \(q\le N\), the intercepts \(\xi_K(q)\) therefore have the uniform limiting distribution on \(1\bmod4\), also with TV error \(o(2^{-K})\) in the growing-precision regime. Equivalently, the compatible two-adic integers \(\xi(q)\) converge in distribution to normalized Haar measure on \(1+4\mathbb Z_2\) when odd \(q\) is sampled uniformly through \(N\).

The remaining zero-classification challenge is genuinely growing precision along a rare deterministic sequence of crossing indices. Even the stronger mixing theorem only addresses moduli of order a small power of \(\log N\), while exact values can have \(O((\log N)^2)\) bits. No independence of crossing positions and modular values, and no new original-solution count, is claimed.

## Reproduction and review

[Exact Python diagnostic](../sims/short-reset-mixing-agent143.py) uses the prior finite-state implementation. At K=3..7 it tests (2)--(3) on all 13,400 reachable states in total; for each precision it checks all 127 prefixes of length at most six, all parameters and all four two-bit maps (62,992 exact reset-word evaluations), and verifies the two parity cycles and the parity-switch permutation. These finite checks are not substituted for the proof. [Lean scalar checks](../sims/ShortResetMixing143.lean) prove six universal identities including the two-bit difference, modulo-four arithmetic and parity-rescaled affine map; Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. The Hilbert-space argument and probability/counting implications are proved in prose. Independent review of both this and the prior residue-distribution theorem is requested; the original MO509248 priority disposition remains unchanged.
