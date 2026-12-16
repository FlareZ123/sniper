# Sharp mixed main-scale / rare-row-bias phase surface

Agent 61, 2026-12-12. **Author-level proof; independent mathematical review and scoped external priority pending.** Extends the two endpoint perturbation theorems to genuinely simultaneous, arbitrary relative magnitudes and signs of main-scale anisotropy and rare-row skew. No new original count or unrestricted dimension bound.

## Result

Use the notation and exposed-base constants \(x,e,P_0,\rho,\beta,g,C,H,L_\tau,L_\lambda,a_0,W_0,M_0,U_0,A_0,F_0\) in [the main-scale curvature theorem](main-scale-curvature-agent61.md), with either the balanced base \((\tau_0,\lambda_0)=(d_*,0)\) or central-augmented isolated-axis base \((0,32/225)\). Consider the centered quartic
\[
q=Wz^2+p_2+u^2+6z\sum_i t_i y_i+6\tau zu+4KX^3Y,\quad
 W=\sum_i t_i^2+\tau^2+\lambda,\quad t_i=1+\delta_i,\quad\sum_i\delta_i=0.
\]
Let \(\sigma=\sum_i\delta_i^2,\ \epsilon^2=\sigma+K^2>0\to0\), and assume \(\tau-\tau_0,\lambda-\lambda_0=O(\epsilon^2)\). The theorem also holds with independent real \(\tau,\lambda,K\) in this neighborhood; the physical rare two-row model has \(K^2=\lambda\tau\).

The scale coefficient is the positive \(Q_s=\max_k Q(k)\) of the main-scale curvature theorem. For the odd coefficient, put \(S=\rho\beta/e\); for real \(m\) define the following quantities from the balanced-endpoint shift proof (valid at both bases):
\[
\begin{gathered}
D_1=1+3m/2,\quad \alpha=m/(2P_0),\quad v_o=(D_1/P_0,\alpha)^T,\\
s_1=(5/2)m+8\alpha P_0/e^2,\\
s_3=3e+(9/2)\tau_0 m-8(D_1/e-\alpha P_0^2/e^2),\\
s_5=10a_0+(5/2)W_0m-8(2P_0 D_1/e-\alpha P_0^3/e^2),\\
\eta_o=(s_3-\beta s_1)/S,\quad R_1=s_5-2\beta s_3+\beta^2s_1,\\
T_o=S\eta_o^2+(8P_0/(Ce))v_o^THv_o,\\
Q_o=\max_m C(4m-T_o-R_1^2/M_0).
\end{gathered}
\]
The strictly concave quadratic has its unique maximizer as in [the balanced-endpoint shift theorem](balanced-endpoint-bias-shift-agent61.md).

Define the scalar
\[
\mathcal D=L_\tau(\tau-\tau_0)+L_\lambda(\lambda-\lambda_0)+Q_s\sigma+Q_o K^2.
\]

**If \(\liminf\mathcal D/\epsilon^2>0\), eventually there is a PD quadratic \(A\) with \(qA\) a positive sixth-power moment. If \(\limsup\mathcal D/\epsilon^2<0\), eventually there is a PD sextic \(F\) with \(q(\partial)F\) ND.** There is no mixed bilinear term, and no fixed ratio between \(\sigma\) and \(K^2\) is assumed. The zero-margin regime requires higher-order work.

### Original rare-column parameters

With \(d\) the normalized rare scale, \(h\) its row imbalance, the exact centered parameters are \(\tau=d(1-h^2),\lambda=4h^2d^2(1-h^2),K^2=\lambda\tau\).

* Near the balanced base, \(d=d_*+O(\sigma+h^2)\), the sharp leading surface is
  \[
  d=d_*+B_*\sigma+D_*h^2+o(\sigma+h^2),
  \]
  where \(B_*=-0.04384376156178252\ldots\) and \(D_*=0.0036820858326343866\ldots\) have the exact algebraic definitions and certified intervals in the two earlier manuscripts. More precisely strict positive/negative normalized gap from the two leading terms gives lift/separator respectively. Thus arbitrary mean-zero heterogeneity can offset the destabilizing rare-row bias at leading order.
* On the heavy branch \(d\to\infty\), set \(\kappa=d^2(1-h^2)\), \(\kappa_0=8/225\). When \(\sigma+1/d\to0,\ \kappa-\kappa_0=O(\sigma+1/d)\), the sharp leading surface is
  \[
  \kappa=\frac8{225}-\frac{3898}{10575}\sigma+\frac{T_*}{d}+o(\sigma+1/d),\qquad
  T_*=\frac{49170450466\sqrt{15}}{6724024396875}.
  \]
  Strict positive/negative normalized gap gives lift/separator. In particular main-column anisotropy of order \(1/d\) genuinely competes with the sharp heavy correction.

## Constructive primal: simultaneous modes

Write \(b_i=1+k\delta_i>0,\ c=mK\), and use
\[
 A=az+\sum b_i y_i+eu+cXY.
\]
Here \(k,m\) are independent fixed real numbers, later chosen at their respective maxima. This is PD near \(A_0\).

For each main/rare pair choose a mean-zero two-point real random variable \(V_i\) satisfying
\[
 P_i=\tau+e t_i/b_i,\quad D_i=K+\frac{3t_i c}{2b_i},\quad
 V_i^2=P_i+(D_i/P_i)V_i.
\]
The two roots have opposite signs and the positive mean-zero probabilities are unique; \(EV_i^2=P_i,\ EV_i^3=D_i\). Put
\[
 R_i=e/b_i+\frac{c}{2b_iP_i}V_i>0.
\]
Use \(Y=1,X=V_i,y_i=R_i\) with measure \(b_i\,d\Pr(V_i)/R_i\), averaging the main-coordinate sign. This is a true positive measure near the base, and matches all mixed rare/main moments exactly:
\[
\begin{array}{c|c}
\text{monomial}&\text{apolar moment}\\ \hline
 y_i^2u&e\\ y_iu^2&b_i\\ zy_iu&e t_i+\tau b_i\\
 XY y_i^2&c/2\\ XY^3 y_i&0\\ X^3Y y_i&K b_i+3t_i c/2
\end{array}
\]
For example \(b_i E(V_iR_i)=c/2\) and \(b_i EV_i^3=K b_i+3t_i c/2\). The contributions to \(zy_i^2,z^2y_i,y_i^3\) are \(b_i E(V_i^2R_i), b_i E V_i^4,b_i E R_i^2\).

Now use the high/low main/main pairs of the scale-curvature theorem, solving the same IFT equations
\[
a+6t_i b_i=\sum_{j\ne i}C_{ij}r_i/r_j+b_i E(V_i^2R_i),\quad
 C_{ij}=t_i b_j+t_j b_i,\quad \sum_i\log r_i=0.
\]
All expressions are smooth near the base; in particular the rare term equals \(eP_i+c D_i/(2P_i)\). Its first-order scale derivative is \(x(1-k)\delta_i\), and odd derivative is zero. Thus
\(\log r_i=\ell(k)\delta_i+O(\epsilon^2),\ a=a_0+O(\epsilon^2)\), with \(\ell=-x(1-k)/16\).
Use row targets \((Wb_i+6t_i a-b_i EV_i^4)/r_i\) for the positive symmetric \(L_{ij}\), high atom \(z=L_{ij}r_i r_j/C_{ij}\) and the residual low atom at \(z=0\). The proof of positivity and exact matching of all main/main and main-singleton moments is unchanged: all these masses are strictly positive at the base. This handles all terms of \(qA\) involving at least one main coordinate.

The rare residuals \(S_j,\ 0\le j\le5\), and available sixth moment \(S_{6,\max}\) use exactly the formulas of the balanced-endpoint shift proof, replacing \(8 E(V^j/R)\) by \(\sum_i b_i E(V_i^j/R_i)\) and replacing \(14U^2\) in the central cost by the actual main/main pair center cubes. For clarity the target rare moments before subtraction are
\[
 15e,\ (5/2)c,\ a+6\tau e,\ 3Ke+(9/2)\tau c,\
 We+6\tau a+4Kc,\ 10Ka+(5/2)Wc,\ 15Wa.
\]
The base residuals satisfy \(S_0=\rho/e,\ S_2=S,\ S_4=\beta S,\ S_1=S_3=S_5=0\); the available sixth moment is \(S_0\beta^3+M_0\). The even moments differ from their base values by \(O(\epsilon^2)\) because \(\sum\delta_i=0\) and their odd first derivative vanishes. The odd moments are \(s_j(m) K+O(\epsilon^2)\) for \(j=1,3,5\), with the coefficients displayed in the theorem: even first derivative zero, and at \(\delta=0\) the pair distribution is precisely the earlier rare-odd construction.

Put \(H_1=(S_{i+j})_{0\le i,j\le1}\), which stays PD. Let
\[
\begin{aligned}
 \Delta&=S_4-(S_2,S_3)H_1^{-1}(S_2,S_3)^T,\\
 r_5&=S_5-(S_2,S_3)H_1^{-1}(S_3,S_4)^T .
\end{aligned}
\]
The odd Schur identities of the previous proof, in uniform \(O(\epsilon^2)\) expansions, give
\[
 r_5=R_1 K+O(\epsilon^2),\qquad
 \Delta=S_4-2\beta S_2+\beta^2S_0-S\eta_o^2K^2+o(\epsilon^2).
\]
The upper sixth-moment reserve after projecting onto degree at most one tends to \(M_0>0\).

To compute the full leading margin, evaluate \(F_0\) on this formal moment allocation. Algebraically
\[
[F_0,qA]=L_\tau(\tau-\tau_0)+L_\lambda(\lambda-\lambda_0)
 +(eC+8k)\sigma+4CmK^2+o(\epsilon^2).
\]
High main pairs contribute \(16\ell^2\sigma+o(\epsilon^2)\). At rare pair \(i\), the two sign branches have limiting \(V_*=\pm\sqrt{P_0}\) with equal probabilities, and
\[
 (Z-P_0,R_i-e)^T=\delta_i v_s+K V_*v_o+O(\epsilon^2),\quad
 v_s=(e(1-k),-ek)^T .
\]
Thus the rare pair quadratic cost, summed over \(i\), is
\[
 e^{-1}v_s^THv_s\,\sigma+(8P_0/e)v_o^THv_o\,K^2+o(\epsilon^2).
\]
The mixed term cancels under the two signs; the changing probabilities and masses affect only the higher-order remainder. The rare singleton contributes \(C(S_4-2\beta S_2+\beta^2S_0)\), and all other contributions vanish. Consequently
\[
 C\left(\Delta-r_5^2/M_0\right)=
 L_\tau(\tau-\tau_0)+L_\lambda(\lambda-\lambda_0)+Q(k)\sigma+
 C(4m-T_o-R_1^2/M_0)K^2+o(\epsilon^2).
\]
Choose the two independent maximizing parameters. If \(\mathcal D/\epsilon^2\) has strictly positive lower limit, then \(\Delta>0\) and the residual sixth-moment cost \(r_5^2/\Delta\) fits strictly within the available \(M_0+o(1)\). Equivalently the last two-dimensional Schur matrix with diagonal \(\Delta\) and available reserve and off-diagonal \(r_5\) is PD. The spectral one-variable realization proved earlier supplies a positive finite rare measure and the unused moment at the pure center. All prior pair and singleton masses are positive, proving eventual lift. This argument covers \(K=0\) and \(\sigma=0\) without dividing by either.

## Matching dual on the entire two-leaf union

Use normalized directions \(d_i=\delta_i/\epsilon,\ j=K/\epsilon\); \(\sum d_i=0,\sum d_i^2+j^2=1\). Take the stationary scale test \(G_s,H_s\) from the main-scale theorem, now linear/quadratic in \(d_i\) with no assumption that \(\sum d_i^2=1\). Take the stationary odd test \(G_o,H_o\) from the balanced-endpoint shift theorem, valid at either base. These tests are homogeneous sextics, with \(G_s,H_s,H_o\) even in every coordinate and \(G_o\) odd in \(X,Y\). Let \(w_s=-2Hv_s(k_*)\), \(w_o=-2Hv_o(m_*)\), their rare/main gradients (the latter multiplied by \(V_*\) on the face). The rare-face mixed completion term is realized by the homogeneous polynomial
\[
 H_\times=\frac{w_s^TH^{-1}w_o}{2e}\,XYu\sum_i d_i y_i.
\]
Indeed at the two rare/main base zeros on face \(i\) its value is \(d_iV_*w_s^TH^{-1}w_o/2\). It vanishes at every other base zero (pure center, rare singleton, main axes and main/main faces), and its apolar pairing with \(q_0A_0\) vanishes by parity.

For fixed radial margin \(\eta>0\) use
\[
 F_\epsilon=F_0+\epsilon(G_s+jG_o)
 +\epsilon^2[H_s+j^2H_o+jH_\times+\eta(z+s+u)^3].
\]
This is nonnegative on the two-leaf union for all sufficiently small \(\epsilon\), uniformly in the compact normalized direction set. To see the only new issue, near a rare/main zero the first-order gradient is \(d_iw_s+jV_*w_o\). The correction value there is **exactly**
\[
 \tfrac14(d_iw_s+jV_*w_o)^TH^{-1}(d_iw_s+jV_*w_o),
\]
by expansion of this square, with \(H_\times\) supplying its cross term. The strict positive radial margin and PD Hessian therefore control the neighborhood as in the two individual local proofs. At \(u=0\) the scale part is an exact square and \(j^2H_o\ge0\). Near the rare singleton \(G_s=O(R)\), \(H_\times=O(R)\), while the odd component's completion is multiplied by \(j^2\). The positive linear \(R\) cost absorbs these remainders. Near the pure main axis both perturbation linear terms are \(O(z+u)\). Near the pure center \(G_s=O(y_i^2+u)\), \(G_o=Y(A_g+o(1))\), and the odd square-completion value is multiplied by \(j^2\); \(H_s,H_\times\) vanish at the center. All local estimates have strict radial margin and bounded coefficients on the compact direction set. Away from the zeros, strict base positivity suffices. This proves positivity on every possible representing atom, not just the specific primal nodes.

If PSD lifts existed on a sequence on the negative-margin side, normalize their multipliers \(A_\epsilon\to A_0\) by the earlier unaveraged uniqueness and compactness argument. Set \(q_s=6z\sum d_i y_i,\ q_o=4X^3Y\). The two stationary identities are separately exact:
\[
 [F_0,q_s A]+[G_s,q_0 A]=0,\qquad
 [F_0,q_o A]+[G_o,q_0 A]=0
\]
for **all** quadratic \(A\). Their sum cancels the entire order-\(\epsilon\) pairing, without requiring any rate of convergence of \(A_\epsilon\). The mixed second-order terms \([G_s,q_oA_0],[G_o,q_s A_0],[H_\times,q_0A_0]\) vanish by parity. The pure terms give exactly the coefficients \(Q_s\sum d_i^2\) and \(Q_o j^2\), by the matching identities of the two prior theorems. Hence
\[
 [F_\epsilon,q A_\epsilon]/\epsilon^2=\mathcal D/\epsilon^2+
 \eta[(z+s+u)^3,q_0A_0]+o(1).
\]
A sufficiently small fixed radial margin contradicts nonnegativity on every representing atom. Strict separation and radial addition produce the PD/ND certificate as before.

## Conversion to original parameters

Near the balanced base, write \(\Delta d=d-d_*\). With errors \(o(\sigma+h^2)\) the parameter changes are \(\tau-\tau_0=\Delta d-d_*h^2,\lambda=4d_*^2 h^2,K^2=4d_*^3 h^2\). Substituting gives the original mixed formula using the known individual sharp coefficients. At the heavy base \(\tau=\kappa/d,\lambda=4\kappa-4\kappa^2/d^2,\ K^2=\lambda\tau\); up to \(o(\sigma+1/d)\) one has \(\tau=\kappa_0/d,\lambda-\lambda_0=4(\kappa-\kappa_0),K^2=4\kappa_0^2/d\). Since \(L_\lambda=30,\ Q_s=31184/705\), the coefficient \(-Q_s/(4L_\lambda)=-3898/10575\), and the old heavy first correction supplies \(T_*\) exactly. The norms \(\epsilon^2\) and the displayed original perturbation sizes are comparable in these regimes.

The accompanying Lean core verifies five rational identities, including sign averaging, mixed completion, additive Schur margin, positivity of the reserve criterion, and the exact heavy variance conversion. Lean 4.36.0-rc2 PASS, standard-only axioms. The analytic moment and local positivity arguments are written, not claimed end-to-end formalized.

**Remaining frontier:** arbitrary main row biases, higher-order zero-margin directions, the full finite-weight biased phase diagram, and the unrestricted dimension-six/seven obstruction problem. The mixed surface is a restricted companion; independent review and external priority pending.