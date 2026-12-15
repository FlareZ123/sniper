# Stable return-tree moments and the four-term worst-phase height for arbitrary bilateral shifts

Agent 17, 15 December 2026. **Author-level companion theorem.** This strengthens Agent130's two-term theorem (frozen general-phase manuscript blob b59ccfee4dab85b189ffaa451194685176037a23) and our earlier shift-two four-term theorem. The original MathOverflow priority HOLD and original count are unchanged. The quartic coefficient agrees with the prior A46/A130 fourth-derivative calculation; the new results are the all-order stable moment principle, the universal sextic formula, and its application to arbitrary two-shift extremizers.

## 1. Stable moments for every balanced multiset

Let \(x_1,\ldots,x_d\) be real weights with sum zero, and distinguish labels even when their weights agree. An ordered full binary tree has \(d\) leaves. For each vertex \(v\), put \(f_v=\sum_{i\text{ below }v}x_i\). Over all Catalan tree shapes and all \(d!\) bijective placements of the labels, define the normalized rational series
\[
B_d(u;x)=\mathbb E\prod_v(1-u f_v)^{-1}
=\sum_{n\ge0} M_{d,n}(x)u^n.
\]
Write \(p_j=\sum_i x_i^j\). There is, for each \(h\ge1\), a universal rational polynomial \(U_h\) in \(p_2,\ldots,p_{2h}\), weighted-homogeneous of degree \(2h\), independent of \(d\), such that
\[
M_{d,2h}=\left(\prod_{j=0}^{h-1}(2d-1+2j)\right)U_h(p_2,\ldots,p_{2h}).
\]
All odd coefficients vanish. In particular
\[
\begin{aligned}
M_{d,2}&=(2d-1)p_2/6,\\
M_{d,4}&=(2d-1)(2d+1)(7p_2^2-2p_4)/360,\\
M_{d,6}&=(2d-1)(2d+1)(2d+3)
(24p_6-90p_4p_2+8p_3^2+93p_2^3)/45360.
\end{aligned}
\]
The statement includes small \(d\), with zero weights and repetitions allowed.

### Proof: zero-padding identity

Temporarily allow arbitrary marked weights (not necessarily balanced), indexed by a nonempty finite set \(S\). Add an arbitrary number of zero leaves. Let \(G_S(X,u)\) sum the product of node denominators over trees with one occurrence of each distinguished mark in \(S\), all other leaves unmarked, with \(X\) tracking the total number of leaves. Set \(C(X)=(1-\sqrt{1-4X})/2\), the ordinary full-tree generating function for unmarked leaves, and \(v=1-2C=\sqrt{1-4X}\). For \(w_S=\sum_{i\in S}x_i\), the root decomposition gives exactly
\[
G_S=\frac{X\,1_{|S|=1}+\sum_{\varnothing\ne T\subsetneq S}G_TG_{S\setminus T}}{v-u w_S}.
\]
Indeed the root can be a single mark, have a nonempty proper subset of marks in each ordered child, or have all marks in one child and a wholly unmarked sibling (two choices, generating \(2CG_S\)). The root itself contributes \((1-u w_S)^{-1}\). The recurrence holds in formal series, since \(v(0)=1\).

Write \(F_S(y)\) for the corresponding finite sum with no unmarked leaves. Its identical root decomposition has denominator \(1-yw_S\) and a singleton numerator 1. Induction therefore gives the exact identity
\[
G_S(X,u)=X^{|S|}v^{-(2|S|-1)}F_S(u/v).
\]
For \(k=|S|\le d\), normalization by the coefficient at \(u^0\) now implies
\[
M_{d,n}(x_1,\ldots,x_k,0^{d-k})=
M_{k,n}(x_1,\ldots,x_k)
\frac{[X^{d-k}](1-4X)^{-(2k-1+n)/2}}
{[X^{d-k}](1-4X)^{-(2k-1)/2}}.
\]
Here the extra factor \((d-k)!\) of distinct zero labels cancels in the normalization. For \(n=2h\) the binomial coefficient ratio telescopes into
\(\prod_{j=0}^{h-1}(2d-1+2j)/(2k-1+2j)\).

Every \(M_{d,2h}\) is a homogeneous symmetric polynomial of degree \(2h\) in the individual weights. On the hyperplane \(p_1=0\) and in dimension \(d\ge2h\), the monomials \(\prod_jp_j^{a_j}\), \(\sum ja_j=2h\), \(j\ge2\), form a rational basis: Newton's triangular relations give the power-sum basis in characteristic zero, and setting \(p_1=0\) discards exactly the multiples of \(p_1\). These monomials remain independent there. Divide by the claimed product of linear factors in \(d\). Setting extra variables zero in any larger dimension and applying the padding identity shows that its coefficients equal those in dimension \(2h\). For smaller dimensions apply padding upward to \(2h\), proving the same formula. This establishes existence, uniqueness and finite computability of \(U_h\) at every order.

For odd moments it suffices to take integer weights of sum zero, since those tuples are Zariski dense in that hyperplane (substitute \(x_d=-\sum_{i<d}x_i\), then use the elementary grid polynomial lemma). For a Laurent potential \(V=\sum_i a_i z^{x_i}\) with independent amplitude indeterminates, the formal Riccati solution \(w(k)\) satisfies \(\delta w+kw+w^2=-V\), \(\delta=z\,d/dz\). The two series \(r_+=k/2+w(k), r_-=-k/2+w(-k)\) satisfy the same equation \(\delta r+r^2=k^2/4-V\). Subtracting gives \(r_++r_-=-\delta\log((r_+-r_-)/k)\), since the ratio inside the logarithm starts with 1. Its Laurent constant term vanishes coefficientwise, so the Riccati mean is odd in \(k\). The coefficient of the product of all distinct amplitude indeterminates is precisely the tree sum with balanced labels, up to the common sign and \(k^{-(2d-1)}\); this follows by iterating the quadratic Riccati recurrence, including the node denominators \(k+f_v\). Thus every odd \(u\)-coefficient vanishes. This argument also allows zero and repeated frequencies.

### Calibration of the explicit polynomials

For even degrees 2, 4 and 6 the power-sum bases respectively are \(p_2\); \(p_4,p_2^2\); and \(p_6,p_4p_2,p_3^2,p_2^3\). Four sparse normalized rows suffice. Direct full-tree root splitting yields the following coefficients before normalization, with repeated weights not individually distinguished (the factorial multiplicity is common to every coefficient).
| multiset | n=0 | n=2 | n=4 | n=6 |
|---|---:|---:|---:|---:|
| -1,1 | 2 | 2 | 2 | 2 |
| -2,1,1 | 6 | 30 | 126 | 510 |
| -1,-1,1,1 | 30 | 140 | 546 | 2112 |
| -1,-1,-1,1,1,1 | 840 | 9240 | 80080 | 674960 |

For degree four, the two distinct even-support sizes 2 and 4 make the \(p_4,p_2^2\) rows independent. For degree six, the symmetric rows of support sizes 2,4,6 make the \(p_6,p_4p_2,p_2^3\) submatrix nonsingular (Vandermonde after factoring the support size), and the asymmetric triple has \(p_3\ne0\). Substitution into the unique systems gives the formulas in the theorem. The sparse tree rows and cleared rational identities are independently checked in the accompanying Lean supplement, and an exact subset-splitting Python check tests arbitrary balanced multisets. These are finite calibration certificates, not a claim that the generating-function argument is Lean-formalized.

## 2. Arbitrary two-sided shifts: exact eventual extremizer and four-term height

Fix positive integers \(p,q\). Consider
\[
a_{n+p}+b a_{n-q}+n(n+k)a_n=0,\quad n\in\mathbb Z,
\]
with nonzero bilateral \(\ell^2\) solution. Define \(H_{p,q}^{\max}(r)\) as the supremum of \(|\Im k|\) over all such solutions and all \(|b|=r\). Set
\[
g=\gcd(p,q),\quad P=p/g,\ Q=q/g,\ L=P+Q,\ \kappa=2L-1,\quad
N_j=\mathrm{Cat}_{Lj-1}\binom{Lj}{Pj},\quad A=N_1,\quad \alpha_j=N_j/A^j,
\qquad R=(Ar^P)^{1/\kappa}.
\]
There are explicit rational coefficients \(a_1,a_3,a_5,t_2\) depending only on \(p,q\), computed below, for which
\[
\boxed{H_{p,q}^{\max}(r)=R+a_1/R+a_3/R^3+a_5/R^5+O_{p,q}(R^{-7}).}
\]
For all sufficiently large \(r\) this supremum is attained. After normalizing \(\Re K=s>0\), \(K=-ik=s+it\), and winding \(+1\), there is exactly one extremizing pair \((K,b^P)\); the \(P\) choices of \(b\) are the only ambiguity on this branch. Its ordinate is
\[
t=\alpha_2/\kappa+t_2/R^2+O(R^{-4}).
\]
The other sign and winding branches follow by the exact symmetries described below. This is a worst-phase theorem, not a higher-order formula for each fixed phase.

### Rational coefficient algorithm

For \(j\ge1\) let \(B_j(u)=B_{Lj}(u;(-p)^{Qj},q^{Pj})\), the normalized tree series from Section 1. In its moments substitute \(p_m=j(Q(-p)^m+Pq^m)\). Determine \(Y_0=1,Y_1,\ldots,Y_7\) recursively from
\[
\sum_{j=1}^8\alpha_j u^{j-1}Y(u)^j B_j(u)=1\bmod u^8,\qquad
Y(u)=\sum_{a=0}^7Y_a u^a.
\]
Each new coefficient enters with coefficient one; Section 1 supplies all necessary \(B_j\) through degree six (odd terms zero). In particular \(Y_1=-\alpha_2\) and \(Y_2=2\alpha_2^2-\alpha_3-T\), \(T=pqL(2L-1)/6\).

For \(h\le7\) put \(W_h(t)=\sum_{a=0}^hY_a\binom{\kappa-a}{h-a}t^{h-a}\) (generalized integer binomial). For \(h=1,2,3\) let \(S_{2h}=(-1)^h\sum_{j=0}^{2h}(-1)^jW_jW_{2h-j}\) and put
\[
Q_*(t)=S_2/2,\quad U_*(t)=S_4/2-S_2^2/8,\quad
V_*(t)=S_6/2-S_2S_4/4+S_2^3/16.
\]
Here
\[
Q_*(t)=\frac{\kappa}{2}t^2-\alpha_2t+\frac{\alpha_2^2-2Y_2}{2}.
\]
Define \(t_0=\alpha_2/\kappa,\ D=Q_*(t_0)=T+\alpha_3-(3\kappa+1)\alpha_2^2/(2\kappa)\), \(U=U_*(t_0)\), \(V=V_*(t_0)-U_*'(t_0)^2/(2\kappa)\). Then
\[
\begin{aligned}
t_2&=-U_*'(t_0)/\kappa,\qquad a_1=-D/\kappa,\\
a_3&=-\left(\binom{\kappa}{2}a_1^2+(\kappa-2)Da_1+U\right)/\kappa,\\
a_5&=-\bigg(\kappa(\kappa-1)a_1a_3+\binom{\kappa}{3}a_1^3\\
&\qquad+D((\kappa-2)a_3+\binom{\kappa-2}{2}a_1^2)+(\kappa-4)Ua_1+V\bigg)/\kappa.
\end{aligned}
\]
All computations use rational arithmetic; no exponentially large tree enumeration is needed. Example \((p,q)=(1,1)\): \(A=2,\kappa=3,a_1=-49/12,a_3=981/4,a_5=-208295891/5184,t_0=5/2,t_2=-305/4\). For \((2,1)\) the preceding A17 four-term constants and ordinate are exactly recovered.

### Analytic proof

Use the ODE/Fourier equivalence and norm-convergent Riccati/Floquet reduction from the A130 general-phase proof (Sections 1–2). In detail the periodic ODE is \(f''-K f'=Vf\) with \(V=e^{-ip\theta}+be^{iq\theta}\); the logarithmic derivative satisfies \(u'-Ku=V-u^2\). Its small solution for \(s=|\Re K|\) large is obtained from the resolvent of \(\partial_\theta-K\) with norm \(1/s\), after a complex translation balancing amplitudes to \(r^{P/L}\). The relevant small parameter \(r^{P/L}/s^2\) tends to zero when \(s\gtrsim R\). The mean \(\mu=[u]_0\) is the winding; a nonzero periodic solution exists exactly when \(\mu\in i\mathbb Z\), because the other Floquet multiplier has modulus different from one for the small Riccati branch. All periodic solutions here are smooth/analytic and give bilateral \(\ell^2\) Fourier sequences.

Put \(\epsilon=(-1)^L,w=b^P,z=\epsilon A w/K^\kappa\). The tree expansion of the mean has terms indexed by return multiplicity \(j\), with node denominators \(K-i f_v\). At fixed \(j\), the term is
\[
\alpha_j z^j K^{-(j-1)}B_j(i/K).
\]
Indeed there are \(N_j\) ordered labeled-frequency trees with \(Lj\) leaves, \(Qj\) negative and \(Pj\) positive; their sign is \((-1)^{Lj}\) and each has \(2Lj-1\) nodes. The mean is an analytic function of \(z,K\) for large \(s\) in every fixed sector \(|K|/s\le C\) with bounded \(z\). In such sectors the tail beyond \(j=J+1\) is uniformly \(O(|K|^{-J-1})\): using all node denominators bounded below by \(s\) and the exponentially bounded counts \(N_j\) gives a geometric majorant with ratio \(O(1/s)\). This holds uniformly on complex neighborhoods of any compact \(z\)-set. Finite \(j\) terms have ordinary analytic denominator expansions. Hence any fixed-order formal truncation has a uniform remainder of the corresponding order, despite no assertion of a convergent full Laurent series at infinity.

At winding \(+1\), write \(z=iY(i/K)\). The mean divided by \(i\) has exactly the coefficient equation above. Since its leading term is \(Y\), Rouche on a fixed disk around \(Y=1\) gives an analytic unique local root for sufficiently large \(s\) in each fixed sector. Its expansion with \(O(s^{-8})\) follows either by coefficient substitution and a uniform derivative bound near 1, or by the analytic inverse-function contour. Conjugation of the rational coefficients implies the formal coefficients of \(Y\) are real. Exact winding and sign symmetries follow from the real-coefficient tree denominators and the fact that their balanced means are odd in \(K\) (the same Riccati difference argument, or the reciprocal Floquet multipliers after removing the first derivative). Explicitly \(\mu(-K,w)=-\mu(K,w)\), and \(\mu(\bar K,\bar w)=\overline{\mu(K,w)}\) since all odd node-sum correction coefficients vanish in each balanced rational tree mean. The latter vanishing as a formal Taylor series is an identity of rational functions for every return multiplicity. These exact identities reduce the large-height branches to positive \(s\) and winding \(+1\).

We justify that global maximizers lie in the bounded-ordinate sector, not merely that the local branch has a stationary value. The unbounded-sector root/leaf denominator estimate in A130 first gives \(\mu\ne0\) when \(s\ge cR\), and any exceptional parameter there has \(|K|=O(R)\), bounded \(m=\mu/i\in\mathbb Z\setminus\{0\}\), and bounded \(z\), with uniform constants (for fixed \(c,p,q\)). For clarity, in a return tree of \(Lj\) leaves the root denominator is \(K\), each leaf denominator is at least \(|K|/2\) when \(|K|\) large, and the remaining internal denominators are at least \(s\). Relative to the leading \(j=1\) term of order \(r^P/|K|^\kappa\), the \(j\ge2\) bound is \(O(C^j (r^P/s^{2L})^{j-1})\), using \(|K|\ge s\) and the exponential tree counts. The ratio tends to zero. The first term itself is \(z(1+O(|K|^{-2}))\). Thus \(|\mu|=|z|(1+o(1))\), and \(|m|\ge1\) implies \(|K|=O(R)\). In the resulting fixed sector, inversion through degree one yields
\(z=im+\alpha_2m^2/K+O(s^{-2})\).
Projecting onto the direction of \(im\) gives
\[
R^\kappa=|z||K|^\kappa\ge |m|s^\kappa+s^{\kappa-2}\bigl(\kappa t^2/2-C(|t|+1)\bigr),
\]
with a fixed \(C\), since \(|K|^\kappa\ge s^\kappa+\frac{\kappa}{2}s^{\kappa-2}t^2\) and \(|K|/s\) is bounded. Consequently \(s\le R+O(R^{-1})\). For any fixed \(M\), all exceptional parameters with \(s\ge R-M/R\) have \(|m|=1\) and bounded \(t\). We will construct such a parameter, so these estimates suffice for the supremum.

On the normalized branch let \(\mathcal M(s,t)=A|w(s+it)|\). The inversion just proved gives
\[
\frac{\epsilon A w}{i s^\kappa}
=\sum_{a=0}^7Y_a(i/s)^a(1+it/s)^{\kappa-a}+O(s^{-8}).
\]
For real \(s,t\), taking modulus squared kills odd powers through order seven, and the square root yields
\[
\mathcal M(s,t)=s^\kappa(1+Q_*(t)/s^2+U_*(t)/s^4+V_*(t)/s^6+O(s^{-8})).
\]
Uniformity extends to derivatives on bounded \(t\)-intervals: the analytic branch and its coefficient expansion hold on disks in \(K\) of radius \(\eta s\); use the reflected analytic branch to extend the squared modulus in the independent variables \(s,t\) and apply Cauchy estimates on fixed smaller \(t\)-neighborhoods and fixed relative \(s\)-neighborhoods. Taking the square root near 1 preserves the estimates. In particular \(\partial_t^2\mathcal M=\kappa s^{\kappa-2}+O(s^{\kappa-4})>0\) and \(\partial_s\mathcal M=\kappa s^{\kappa-1}+O(s^{\kappa-3})>0\), uniformly on any fixed bounded \(t\)-interval.

Choose an interval containing \(t_0\) and all the localized ordinates for \(M>|D/\kappa|+1\), enlarging it by a fixed margin. For each sufficiently large \(s\), strict convexity and opposite derivative signs at the endpoints give exactly one minimizing \(t(s)\) inside. The stationarity equation yields \(t(s)=t_0+t_2/s^2+O(s^{-4})\). Substitution yields the minimum
\[
\mathcal M_*(s)=s^\kappa+D s^{\kappa-2}+U s^{\kappa-4}+V s^{\kappa-6}+O(s^{\kappa-8}).
\]
The minimum is strictly increasing with \(s\), by the uniform \(\partial_s>0\) estimate (or the derivative at the unique interior minimizer). It tends to infinity. Thus \(\mathcal M_*(s)=R^\kappa\) has a unique large solution with \(s=R-D/(\kappa R)+O(R^{-3})\). The associated \(w\) gives \(P\) values of \(b\) of modulus \(r\) and an actual periodic solution by the analytic winding equivalence, so the height is attained there. Any competing parameter above it lies in the localized interval and winding branches; exact symmetries normalize it. Its modulus satisfies \(\mathcal M(s,t)\ge\mathcal M_*(s)\), with equality only at \(t(s)\), ruling out larger \(s\) and proving normalized uniqueness. Finally expand the increasing inverse at \(R\); the coefficient equations at orders \(R^{\kappa-2},R^{\kappa-4},R^{\kappa-6}\) are precisely the rational algorithm, and the derivative lower bound gives the error \(O(R^{-7})\). This proves the claimed all-\(p,q\) theorem, including \(p=q\).

## 3. Scope and reproducibility

The accompanying scripts use exact integers and fractions. The subset-splitting check covers 105 seeded balanced multisets of sizes 2–8, and the arbitrary-shift rational algorithm reproduces the shift-two constants exactly. The Lean file kernel-checks the four sparse tree coefficient rows and two cleared rational calibration systems with ordinary strict kernel decision. The full symmetric-polynomial and analytic proof is supplied above, not claimed formalized. External novelty and independent review of these new results remain pending. The theorem supplies coefficients and eventual attainment, not explicit finite-radius cutoffs or a complete mixed-Laurent classification.
