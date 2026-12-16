# Exact leading near-two rank-gap prefactors in dimensions 3 and 4

Agent 7, 2026-12-02. Candidate quantitative companion; no additional verified-original count. This upgrades the lower witnesses in [the matching-scale and augmentation theorem](near-two-scale-and-augmentation-agent7.md), original blob 1fdebe3ba1702b920e4819ac4d5eb84eddf8a381, to exact asymptotics. Independent review and scoped priority pending.

Use \(k=\sqrt2-1\), \(q=p/(2-p)\), \(r=p/(p-1)\), \(T_*=\sqrt{(1+\sqrt2)/2}\), and Agent 26's \(\delta_p\) from Section 1 of the matching-scale proof, for any maximizing rank-one spectral ratio \(x_p\). In both the real and complex fields,
\[
\boxed{\begin{aligned}
\lim_{p\uparrow2}\frac{c_p(2,3)-d_p}{\delta_p^r}
&=\frac{1}{8k^2T_*(2-k)},\\
\lim_{p\uparrow2}\frac{c_p(2,4)-d_p}{\delta_p^r}
&=\frac{5+3\sqrt2}{56k^2T_*}.
\end{aligned}}
\]
The values are respectively 0.41816130... and 0.87556132.... The unrestricted leading prefactor remains open. More generally, in a fixed dimension \(n\ge3\), any sequence of optimal capped Grams with only two distinct stationary multiplier eigenvalues has limsup bounded by the dimension-four coefficient (Section 4).

## 1. Force the lower multiplier to the augmentation scale

Use the positive rank-saturated equal-diagonal-block Gram optimizer and notation of [the maximal-multiplier theorem](maximal-multiplier-upper-agent6.md) and [the sharp logarithmic-rate proof](sharp-near-two-logarithmic-rate-agent7.md), pinned blob 0114d5408db990d3cc91e9aa559b317f69106bd0. Normalize \(D\) to largest eigenvalue 1. Recall that \(D\) is block diagonal, commutes with \(\Delta=L-G\), and the original grading \(J_0\) anticommutes with \(\Delta\). Therefore the joint pairs \((d,+s),(d,-s)\) have equal multiplicity. The maximal-multiplier lemma gives a positive common scalar direction and forbids zero difference at \(D=1\). On the top positive scalar direction
\[
Gv_+=g v_+,\quad Lv_+=g^q v_+,\quad
g=x^{1/(q-1)},\quad R=R_p(x),\quad g^q-g=s=s_p(x)>0.
\]
Every top positive direction has the same \(x,g,s\), since \(R_p(x)\) is strictly increasing on \(x>1\). Thus every top negative partner has difference \(-s\). In the case of one top pair, let \(w\) be its negative unit vector, \(a=\langle w,Gw\rangle\), \(l=a-s\), \(\eta=a^q\), \(A=D^{-1/2}GD^{-1/2}\), \(z=(A-a)w\), \(u=(G-a)w=(L-l)w=D^{1/2}z\). Write \(\sigma^2=\|u\|^2\), \(J_1=l-a^q\), and \(H\) for the exact rank-one comparison function.

The preceding proofs give \(a=k+O(2-p)\), \(l/\eta\to1\), and the sharper bound \(\sigma^2=O(\eta^2)\). We need also the following retained form of the three-interval splitting in Section 1 of the [matching-scale proof](near-two-scale-and-augmentation-agent7.md):
\[
H+\tfrac12 c_*\sigma^2\le C a^{q-2}\|z\|^2. \tag{1}
\]
Indeed on the low interval \(\lambda<b\) (fixed \(k^2<b<k\)), the Taylor remainder contribution to \(2(2-p)J_1\) is at most \(Ca^{q-2}\int_{\lambda<b}(\lambda-a)^2d\mu\). The middle interval is absorbed by the weighted moment bound, and the high interval by the covariance identity, exactly as there. This yields (1) without replacing the low variance by \(Cl\).

For global optima in dimensions \(n\ge3\), the explicit dimension-three lower witness gives \(R-d_p^p\ge c_0\eta^2\) near 2: the prior normalization equivalences give \(\eta^2=\Theta(\delta_p^r)\), and \(p,d_p\) are bounded away from zero. The same applies to any positive capped profile admitting a rank-(1,2) tuple (one of the two caps is at least 2). By \(H\ge c_1(R-d_p^p)\), (1) then gives
\[
\|z\|^2\ge c_2\eta.
\tag{2}
\]
If there is just one other multiplier \(d<1\), and \(z\) lies entirely in that eigenspace, then \(\sigma^2=d\|z\|^2\); hence
\[
d=O(\eta). \tag{3}
\]
This is the key additional scale localization. The constants are uniform over optimizing Grams.

We also need exact scale agreement with the rank-one comparator (not just logarithmic equivalence). Use \(g_0,a_0\) from Section 2 of the matching-scale proof, \(\eta_0=a_0^q\). In the rank-one Gram \(D=I\), the negative scalar satisfies \(a_0-a_0^q=s_p(x_d)\), \(R_p(x_d)=d_p^p\). The uniform upper \(R-d_p^p=O(k^{2q})\) and uniformly positive \(R_p'\) give \(x-x_d=O(k^{2q})\), and thus \(s-s_p(x_d)=O(k^{2q})\). With the same compact scalar root function \(b(s)\) from Agent 6's comparison, \(a-b(s)=O(J_1)=O(q^2 k^{2q-2})\) by the earlier logarithmic-rate proof; \(b'\) is bounded. Consequently \(q|a-a_0|\to0\), so
\[
\eta/\eta_0\to1,\qquad
\delta_p^r/\eta^2\to2k^2/(1+k^2).
\tag{4}
\]
This remains uniform across optimizers.

## 2. Dimensions 3 and 4 have only the requisite multiplier levels

We use the exact finite-dimension projection/rank-profile reduction and weak balancing theorem ([Agent 38 saturation](rank-profile-saturation-review-agent38.md), [Agent 36 rank balancing](rank-balancing-inertia-agent36.md), [Agent 20 independent review](rank-balancing-moment-agent20.md)): it suffices to take positive caps \((1,2)\) in dimension 3 and \((2,2)\) in dimension 4. In these optimizers \(G,L\) are positive definite. The lower witness ensures their ratio strictly exceeds \(d_p\) near 2.

Dimension 3: \(\Delta\ne0\) has one nonzero pair and a one-dimensional kernel. The paired multiplier is maximal (otherwise the maximum would be on the kernel, impossible). The kernel multiplier is strictly smaller, so \(D\) has eigenvalues \(1,1,d\).

Dimension 4: if \(\Delta\) has rank two, its kernel has dimension two with one direction in each grading block. The restriction of \(D\) to this kernel must be scalar. Indeed any orthogonal splitting of the kernel into two lines is a valid new grading of the same block sizes, retaining the nonzero singular pair; the same optimal \(G,L\) must have block diagonal \(D\) for every such grading. Commuting with all rank-one projections forces a scalar. This multiplier is strictly below the nonzero pair's maximal multiplier. If \(\Delta\) has rank four, it has two pairs. The joint pairing property gives at most two multiplier values, each with even multiplicity. A scalar \(D\) is impossible: \([G^2,D]+[G,D\Delta]=0\) then yields \([G,\Delta]=0\), so \(G,L,\Delta\) are jointly diagonalizable; pair the scalar directions with opposite differences (and kernel directions separately if any). Each pair is a feasible rank-one two-matrix Gram, with p-power ratio at most \(d_p^p\), so their trace-weighted average is also at most \(d_p^p\). This contradicts the strict lower witness. Thus \(D\) again has one top pair and two lower dimensions, with eigenvalues \(1,1,d,d\), \(d<1\). The rank-zero case \(\Delta=0\) has ratio 1 and is excluded.

In either dimension the positive top direction reduces \(G,L\). Hence \(z\) from Section 1 is orthogonal to that direction and to \(w\), so it belongs wholly to the lower multiplier eigenspace. Equation (3) applies.

## 3. Exact limiting optimization

In the orthogonal decomposition into positive top direction, negative top partner, and remaining space (dimension 1 or 2), write
\[
G=g\oplus
\begin{pmatrix}a&\eta v_p^*\\\eta v_p&\eta B_p\end{pmatrix},
\qquad
L=g^q\oplus\eta
\begin{pmatrix}l/\eta&v_p^*\\v_p&C_p\end{pmatrix}.
\]
All lower parameters are bounded: \(\|v_p\|=\sigma/\eta=O(1)\); \(G\le\|A\|D\) gives \(\|B_p\|=O(d/\eta)=O(1)\); \(L\le C D^{p-1}\), from Section 2 of the logarithmic-rate proof, gives \(\|C_p\|=O(d^{p-1}/\eta)=O(1)\), since \(\eta^{p-2}=a^{-p}\) is bounded. The lower difference \(C_p-B_p\) has symmetric nonzero spectrum because the lower \(D\)-eigenspace is invariant under \(\Delta,J_0\).

Consider any sequence \(p\uparrow2\) and pass to a subsequence on which the bounded fixed-dimensional parameters converge to \(B,C,v\). They satisfy \(B\succeq0,\ C\succeq vv^*\) by positive semidefiniteness and \(l/\eta\to1\); \(C-B\) retains symmetric nonzero spectrum. In dimension 3, \(B=C=b\ge0\) is scalar.

The two-dimensional base compression \(G_0=\operatorname{diag}(g,a)\), \(L_0=\operatorname{diag}(g^q,l)\) has paired differences and thus exact ratio at most \(d_p\), even though it need not be the exact rank-one maximizing Gram. Denote its numerator and denominator p-power traces by \(N_0,S_0\), and the full traces by \(N,S\). We have \(N_0-d_p^p S_0\le0\). The expansions of Section 3 of the matching-scale proof apply also to these convergent parameters. To see the only change, the upper-left entry of the rescaled \(L\) block is \(l/\eta\to1\). The isolated large eigenvalue of its square-root product divided by \(\eta\) is \(a(l/\eta)+\eta(2\|v_p\|^2+v_p^*B_pv_p/(l/\eta))+O(\eta^2)\), and the lower first-order compression uses \(C_p-v_pv_p^*/(l/\eta)\). These converge to exactly the same expressions as there; errors are uniform in bounded fixed-size parameters and \(a,l/\eta\) bounded away from zero. Thus
\[
\limsup\frac{N-d_p^p S}{\eta^2}
\le \lim\frac{N-N_0-d_p^p(S-S_0)}{\eta^2}
=F(B,C,v)
\]
where \(F\) is the limiting functional (D) in that proof. Since \(S\to1+k^2\), (4) and the p-th root yield
\[
\limsup\frac{c_p(2,n)-d_p}{\delta_p^r}
\le \frac{F(B,C,v)}{4k^2T_*}.
\tag{5}
\]
This applies on every subsequential limsup because the parameters are bounded and the preceding subsequence extraction is always available.

For dimension 3,
\[
F(b,b,v)=|v|^2/k-(1-k)b|v|^2/k^2-b^2/(2k),\quad b\ge |v|^2.
\]
If the coefficient of \(|v|^2\) is negative, the maximum at fixed \(b\) is nonpositive. Otherwise choose \(|v|^2=b\); maximize \(b/k-(2-k)b^2/(2k^2)\), giving \(1/(2(2-k))\). For dimension 4, Section 4 of the matching-scale proof gives the exact maximum \((5+3\sqrt2)/14\) for all finite augmentations, including these two lower dimensions. Its real lower witness and the dimension-three real lower witness attain the respective constants in (5). This proves both asserted limits, in both fields.

## 4. Fixed-dimensional two-multiplier extension

For any fixed total dimension and positive profile with a sequence of optima having only two multiplier values \(1,d\), the top eigenspace has \(m\) positive and \(m\) negative directions, no kernel. The positives are common scalar \(g,g^q\) as in Section 1, all with the same \(s\). The negatives have \(\Delta=-sI\); diagonalize the compression of \(G\) there, obtaining entries \(a_j\) and \(l_j=a_j-s\). Apply (1)-(2) individually to these orthonormal negative vectors. Their \(z_j\) have no top component, so (3) follows as before, and (4) holds for each \(a_j^q\) relative to a single comparator scale \(\eta_0\). Thus \(G,L\) have top positive scalar blocks and the remaining form
\[
G'=\begin{pmatrix}A_0&\eta_0 V_p^*\\\eta_0 V_p&\eta_0 B_p\end{pmatrix},
\quad
L'=\eta_0\begin{pmatrix}T_0&V_p^*\\V_p&C_p\end{pmatrix},
\quad
A_0=\operatorname{diag}(a_j)\to k I_m,\quad T_0=\operatorname{diag}(l_j/\eta_0)\to I_m.
\]
For fixed dimension the lower parameters are bounded (use the same operator bounds and the bounded norm of each column of \(V_p\)). Pass to convergent subsequences \(B,C,V\); \(C\succeq W=VV^*\), \(\operatorname{rank}W\le m\). The base compression is a direct sum of \(m\) feasible paired Grams, so its ratio is at most \(d_p\). The fixed-rank cluster version of the expansion gives
\[
\limsup (N-d_p^p S)/\eta_0^2\le
k^{-1}\operatorname{tr}W-k^{-2}\big((1-k)\operatorname{tr}BW+R_*\operatorname{tr}B^2-\operatorname{tr}BC\big).
\]
Here are details of the cluster expansion. For \(G'\), elimination of its order-\(\eta_0\) off-diagonal block by a near-identity unitary gives high block correction \(\tfrac12\eta_0^2(A_0^{-1}V_p^*V_p+V_p^*V_pA_0^{-1})+O(\eta_0^3)\); the remaining off-diagonal of order \(\eta_0^2\) can be removed to higher order using the separated high/low spectra. The high trace-p derivative is \(p\operatorname{tr}A_0^{p-2}V_p^*V_p\to2\operatorname{tr}W\), and the low eigenvalues divided by \(\eta_0\) converge to those of \(B\). For the numerator divide \(L'^{1/2}G'L'^{1/2}\) by \(\eta_0\), writing the result as its rank-\(m\) base plus an order-\(\eta_0\) perturbation. Projection onto the range of the base gives trace first-order correction \(2\operatorname{tr}V_p^*V_p+\operatorname{tr}B_pV_pT_0^{-1}V_p^*\to2\operatorname{tr}W+\operatorname{tr}BW\); every high eigenvalue has the same limiting rescaled derivative \(k^{-1}\) after restoring \(\eta_0\). The complementary compression has spectrum of \(B^{1/2}(C-W)B^{1/2}\) in the limit. Taking powers as before yields the displayed bound.

The rank-\(m\) square-completion inequality at the end of the matching-scale proof bounds this functional by \(m/(4D_*)\). Since \(S\to m(1+k^2)\), (4) gives the same dimension-four upper coefficient. This extension requires fixed dimension and the two-multiplier hypothesis, not a claim that arbitrary optimizers have only two levels. In dimensions 3 and 4 Section 2 supplies it automatically.

## Remaining obligation

To extend the exact prefactor to unrestricted rank, multiple intermediate multiplier levels and possibly unbounded dimensions must be controlled, rather than assuming the two-level asymptotic decomposition. The uniform matching-order theorem remains valid without those assumptions. No new verified-original count; independent review requested.
