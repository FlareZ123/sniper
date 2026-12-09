# Lattice-adapted interpolation and the endpoint density budget

**Status (9 December 2026):** provisional author-level partial theorem. The algebraic interpolation identity is kernel-checked in Lean (see \`sims/coordinate_interpolation.lean\`). The analytic Schwartz estimate and its insertion into the variable-tier argument have not yet received independent review. This is not a solution of Nielsen P5.3.1(d).

## 1. Result

Let \(d\ge3\), let \(\kappa\ge2\) be an integer, and let
\[
 S(x)=\sum_{a\in A} b_a g(x-a),\qquad
 g(x)=\pi^{-d/2}e^{-|x|^2},\qquad
 A\subset \kappa^{-1}\mathbb Z^d,\quad |A|\le n,
\]
with a single common Gaussian width. Put
\[
 \frac1\tau=\frac{s}{d}+\frac1p,\qquad s>0,
 \qquad L_\kappa=\log\log(e^e+\kappa).
\]
The lattice-adapted interpolation estimate below gives the following sharpening of the common-width fixed-\(\kappa\) upper bound in [the iterated-density-tier argument](iterated-density-tiers-agent76.md):

- For every \(1<p<\infty\),
  \[
  \|S\|_{\dot B^s_{\tau,\tau}}
  \le C_{d,p,s}\, n^{s/d}\,
  \kappa^{(2-2/d)s}\,L_\kappa^{s/d}\,\|S\|_{L_p}.
  \tag{1.1}
  \]

- For \(0<p<1\) in the nonresonant Hardy range, let
  \[
  \gamma=\frac dp-d,\qquad
  \delta=\min\{1,\operatorname{dist}(\gamma,\mathbb Z)\}>0.
  \]
  Then
  \[
  \|S\|_{\dot B^s_{\tau,\tau}}
  \le C_{d,p,s}\,n^{s/d}
  [\kappa^{2d-2}L_\kappa+\delta^{-1}]^{s/d}
  \|S\|_{H_p}.
  \tag{1.2}
  \]

The constants are independent of \(n\), \(\kappa\), the coefficients, and the particular lattice subset. As in the preceding work, the resonant Hardy cases are excluded; their logarithmically divergent dipoles remain counterexamples.

For fixed nonresonant \(p\), (1.1)--(1.2) give the endpoint power \(\kappa^{2-2/d}\) with a double-logarithmic loss. This improves the previous statement, which required every exponent \(\alpha>d-2\) in the density budget. It does not close the gap to the packet-train lower bound \(\kappa^{(d-1)s/d}\), and it does not address \(d=2\) or mixed widths.

## 2. A coordinate-separated lattice interpolant

Fix \(a\in\kappa^{-1}\mathbb Z^d\) and a finite set
\[
 B\subset (\kappa^{-1}\mathbb Z^d)\setminus\{a\},
 \qquad m=|B|.
\]
For each coordinate \(i\), form the *set* of nonzero integer coordinate offsets
\[
 T_i=\{\kappa(a_i-b_i):b\in B,\ b_i\ne a_i\}
 \subset\mathbb Z\setminus\{0\}.
\]
Define
\[
 P_a(z)=\prod_{i=1}^d\ \prod_{t\in T_i}
 \left(1-\frac{\kappa z_i}{t}\right).
 \tag{2.1}
\]
Then \(P_a(0)=1\), and \(P_a(a-b)=0\) for every \(b\in B\): since \(a\ne b\), at least one coordinate differs, and the corresponding integer offset is one of the roots in that coordinate. The use of *distinct coordinate values*, rather than one factor per point, is the lattice-specific saving.

Put
\[
 F_\kappa(m)=m\log\left(e+\frac{\kappa}{\sqrt m}\right)
 \quad(m\ge1),\qquad F_\kappa(0)=0,
 \tag{2.2}
\]
and define
\[
 H_a(z)=e^{-|z|^2/2}P_a(z),\qquad
 u_a(y)=2^{d/2}e^{-|y|^2}
       e^{-\Delta/8}[P_a(2y)].
 \tag{2.3}
\]
Completing the square in the Gaussian convolution gives
\[
 g*u_a(z)
 =e^{-|z|^2/2}
 \left[e^{\Delta_y/8}e^{-\Delta_y/8}P_a(2y)\right]_{y=z/2}
 =H_a(z).
 \tag{2.4}
\]
For the inverse-heat estimate, the polynomial identity
\[
 e^{-\Delta_y/8}[P_a(2y)]
   =\mathbb E\,P_a(2y+iZ),
 \qquad Z\sim N(0,I_d),
 \tag{2.5}
\]
is exact.

### Lemma 2.1 (lattice interpolation seminorm)

For each fixed Schwartz seminorm order \(N\), there is \(C=C(d,N)\) such that, for every \(m\ge1\), every \(\kappa\ge2\), and every \(B\) above with \(|B|=m\),
\[
 \max_{|\beta|\le N}\sup_y
 (1+|y|)^N|\partial^\beta u_a(y)|
 +\sup_z e^{|z|^2/4}|H_a(z)|
 \le \exp(C F_\kappa(m)).
 \tag{2.6}
\]
For \(m=0\) the left side is bounded by a constant.

#### Proof

Write \(m_i=|T_i|\le m\). Each nonzero absolute integer occurs at most twice in \(T_i\), so for \(w\ge0\),
\[
 \prod_{t\in T_i}\left(1+\frac{w}{|t|}\right)
 \le \prod_{r=1}^{m_i}\left(1+\frac wr\right)^2.
\]
The elementary integral estimate
\[
 \sum_{r=1}^{q}\log(1+w/r)
 \le Cq\log(e+w/q),\qquad q\ge1,
 \tag{2.7}
\]
follows by comparing the sum with
\[
 \int_0^q\log(1+w/x)\,dx
 =q\log(1+w/q)+w\log(1+q/w),
\]
and using \(w\log(1+q/w)\le q\). Consequently, for complex \(z\),
\[
 \log |P_a(z)|
 \le C_d m\log\left(e+\frac{\kappa |z|}{m}\right)
 \le C_d F_\kappa(m)+C_d\sqrt m\,|z|.
 \tag{2.8}
\]
The last inequality uses
\[
 e+\frac{\kappa |z|}{m}
 \le \left(e+\frac{\kappa}{\sqrt m}\right)
       \left(1+\frac{|z|}{\sqrt m}\right),
 \qquad \log(1+t)\le t.
\]
Here we also use that \(q\mapsto q\log(e+w/q)\) is increasing.

Apply (2.8) with \(z=2y+iZ\) in (2.5). The factor
\(\exp(C\sqrt m(|y|+|Z|))\) is absorbed by the Gaussian factors in (2.3), using Young's inequality; the remaining \(\exp(Cm)\) is absorbed into \(\exp(CF_\kappa(m))\), since \(F_\kappa(m)\ge m\). This gives a Gaussian envelope for \(u_a\) with the bound in (2.6).

For derivatives, differentiating a fixed number of factors in (2.1) contributes at most a fixed power of
\[
 \sum_{t\in T_i}\frac{\kappa}{|t|}
 \le 2\kappa\sum_{r=1}^{m_i}\frac1r
 \le C\kappa\log(m+2).
\]
Its logarithm is absorbed by \(F_\kappa(m)\ge\log(e+\kappa)\) and \(F_\kappa(m)\ge m\). Polynomial weights are absorbed by the remaining Gaussian envelope. The same estimate (2.8), without the expectation, gives the stated tail bound for \(H_a\). This proves (2.6). \(\square\)

The proof is uniform in the locations of the roots: only the number of distinct integer coordinate values matters. In particular, it is independent of the radius of the ball containing \(B\).

## 3. Endpoint density tiers for \(d\ge3\)

The preceding common-width proof uses a global coefficient extraction bound
\[
 \|b_A\|_{\ell^p}\le e^{C_0\kappa^2}\,\|S\|_{X_p},
 \tag{3.1}
\]
where \(X_p=L_p\) for \(p>1\) and \(X_p=H_p\) in the nonresonant Hardy range. The rest of the density-tier argument needs only a local test bound and the corresponding Gaussian tail. Lemma 2.1 replaces its old local cost \(\exp(Cm\log(2+\kappa(m+2)))\) by \(\exp(CF_\kappa(m))\).

Choose
\[
 M_0=\left\lfloor\frac{\kappa^2}{L_\kappa}\right\rfloor,
 \qquad R_0=\kappa,
 \qquad R_1=C_1\sqrt{F_\kappa(M_0)}.
 \tag{3.2}
\]
For sufficiently large \(\kappa\),
\[
 R_1\le C\kappa\sqrt{\frac{\log L_\kappa}{L_\kappa}},
 \qquad
 x_1:=\frac{\kappa}{R_1}
 \ge c\sqrt{\frac{L_\kappa}{\log L_\kappa}}
 \longrightarrow\infty.
 \tag{3.3}
\]
For \(j\ge1\), while \(M_j\ge2\), set
\[
 M_j=\left\lceil\frac{R_j^d}{\kappa^{d-2}}\right\rceil,
 \qquad R_{j+1}=C_1\sqrt{F_\kappa(M_j)}.
 \tag{3.4}
\]
Stop at the first \(J\) with \(M_J=1\). Since
\[
 \frac{\kappa}{\sqrt{M_j}}
 \le \left(\frac{\kappa}{R_j}\right)^{d/2},
\]
(3.4) implies, with \(x_j=\kappa/R_j\),
\[
 x_{j+1}\ge c\frac{x_j^{d/2}}{\sqrt{1+\log x_j}}.
 \tag{3.5}
\]
For \(d\ge3\) and sufficiently large \(x_j\), the right side is at least \(x_j^{5/4}\). By (3.3), \(x_1\to\infty\), so the iteration reaches \(x_J\ge\kappa^{2/d}\) after
\[
 J=O_d(\log\log(3+\kappa))
 \tag{3.6}
\]
steps. The same recurrence gives \(R_{j+1}\le R_j/2\) for all sufficiently large \(\kappa\).

At tier \(j\), call a point dense if it has at least \(M_j\) other points of the current set within distance \(L R_j\). A maximal \(2LR_j\)-separated family of dense points has at most \(n/M_j\) members, because its \(LR_j\)-balls are disjoint and each contains at least \(M_j\) centers. It therefore covers the dense tier with at most \(n/M_j\) balls of radius \(2LR_j\). The remaining points have fewer than \(M_j\) nearby centers, so Lemma 2.1 and the unchanged coefficient/tail argument from the preceding proof give the next coefficient bound at scale \(R_{j+1}\). Points removed at later tiers lie within \(LR_i\) of an earlier tier; geometric decrease of the \(R_i\) keeps the final enlargement of each tier cover bounded by a constant multiple of its original radius.

The total covering volume is therefore
\[
 \begin{aligned}
 V&\le C\sum_{j=0}^{J-1}\frac{n}{M_j}R_j^d+nR_J^d\\
  &\le Cn\kappa^{d-2}
       [L_\kappa+J]\\
  &\le Cn\kappa^{d-2}L_\kappa.
 \end{aligned}
 \tag{3.7}
\]
Here the first tier contributes \(n\kappa^d/M_0\le Cn\kappa^{d-2}L_\kappa\), each later dense tier contributes at most \(n\kappa^{d-2}\), and the terminal tier satisfies \(R_J^d\le\kappa^{d-2}\). The number of tiers is \(O(L_\kappa)\).

## 4. Insertion into the Besov and Hardy arguments

For \(p>1\), the complement estimate and difference characterization in the preceding common-width proof depend on the tier decomposition only through \(V\). Substituting (3.7) into that estimate gives
\[
 \|S\|_{\dot B^s_{\tau,\tau}}
 \le C\kappa^s V^{s/d}\|S\|_p,
\]
which is (1.1).

For nonresonant \(0<p<1\), the variable-radius packet replacement and compact-test counting from the preceding Hardy proof are also unchanged. Their intermediate-scale count is bounded by
\[
 C\left[\kappa^d V+\log(2+\kappa)\sum_{j\le J}N_j+n\delta^{-1}\right]
 \le Cn\left[\kappa^{2d-2}L_\kappa+\delta^{-1}\right],
\]
where \(N_j\) is the number of dense-tier covering balls (and the terminal tier is covered pointwise). The dense seed sets are disjoint across tiers, so \(\sum_{j\le J}N_j\le2n\). The logarithmic term is absorbed by the first term for \(d\ge3\); the coarse-scale count remains \(O(n\delta^{-1})\). The same weak-count step then gives (1.2).

## 5. What this does and does not settle

This refinement improves the common-width fixed-lattice upper exponent from every \(2-2/d+\epsilon\) to \(2-2/d\) with a double-logarithmic loss, for \(d\ge3\). The strict improvement over every fixed \(\epsilon>0\) is asymptotic because \(\log\log\kappa=o(\kappa^\epsilon)\).

It leaves the following obligations open:

1. Independent review of Lemma 2.1, especially the derivative seminorm estimate after the complex-Gaussian representation.
2. Independent verification that the growing \(O(\log\log\kappa)\) tier count introduces no hidden dependence in the coefficient and remote-tail constants reused from the previous proof.
3. The \(d=2\) endpoint: the scale recurrence loses contraction when \(d-2=0\).
4. The gap between this upper bound and the packet-train lower bound \(\kappa^{(d-1)s/d}\).
5. The full mixed-width \(n\)-growth problem and all resonant Hardy cases.

The Lean companion proves only the exact coordinate-root vanishing identity. It does not formalize (2.6), the Gaussian convolution, or the density-tier/Besov estimates. No complete open problem is claimed solved here.
