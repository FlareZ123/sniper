# A quadratic-variation proof of the generating upper with a finite-size rate

Use [the connected backward plans](fixed-deficit-variational-agent114.md), the [binary refinement](entropy-charged-transfer-agent36.md), [remaining-stock packets](remaining-stock-entropy-agent67.md), [open amplification and batching](effective-open-capacity-agent67.md) and the notation of [the conservative identity](exact-gamma-conservative-agent67.md). The argument below replaces the stock-poor and generation-heavy exclusions and the reference path/exponential moment argument there. All logs are natural. Write $C(P)=\exp(1+A(P))$, $K$ for the closed pure capacity-to-entropy supremum and $H=H(\pi)$ for the terminal entropy after assigning each fine overlap to a fixed adjacent fine private. For every $R\ge H$, uniformly as $R\to\infty$,

$$
 C(P)/R^2 \le 27K^2+O\!\left(\frac{\log R}{R^{1/11}}\right).
$$

In particular take $R=\log m$. This one-sided *generating* estimate is distinct from a lower approximation to the KL-weighted optima $T_m$. All parameters in the estimate are explicit below.

## Locality and clocks

At a source with positive frequency let $d$ be its private stock and $Y,O$ the stocks **still in** the younger and older overlaps destined for the opposite private sides, excluding stock retained forever in those overlaps. For missing edges use zero. Divide the channel rates $g_y,g_o$ by $1+Y/d,1+O/(d+Y)$, respectively, obtaining $g'_y,g'_o$. Thus
$$
  d g_y g_o = (d+Y+O)g'_y g'_o .
$$
The packet sum is at most $3s$ at reverse time $s$, since each directed target stock is counted by only its opposite endpoint. This does not hold for arbitrary **birth-child** stocks substituted for those directed stocks. The denominator $d$ or $d+Y$ is tagged within the source birth child of the edge in question. On a directed edge with bounds $x,y$ on this denominator and target tail, layer-cake bounds the integrated adjusted charge by $x\log(1+y/x)$. Indeed the portion with adjusting multiplier $g'/g\ge z$ transfers at most $\min(y,x(1-z)/z)$ by monotonicity of remaining target stock. Zero masses use limits. This also applies on restricted time sets and allows singular transfers. Summing both directions and telescoping along the forest gives total adjusted charge $E'\le 3H$.

Use the [span lemma](span-agent108.md) with the reassigned private masses $U$. For bin width $W\ge 1$ fix the offset there, keeping positive-product sources whose needed nodes lie within a bin. Selecting the smaller adjusted channel at each discarded event costs in total at most $3\varepsilon H$, where $\varepsilon=6/W$. No other events are discarded.

Let $Q$ run through connected components of a bin. All good sources, both of their current neighbors and both incident birth splits including children lie within one $Q$. Suppress unary chains inside $Q$, obtaining at most $M=\lceil e^W\rceil$ leaves by disjointness and the mass ratio. Let $U_Q$ denote its root mass. At time $s$ the private nodes active in $Q$ have terminal mass $V_Q$ in total. Their assigned generated-to-date stock $A_Q$ includes tags physically in overlaps. Across components these quantities sum to 3 and $3s$ respectively. Use one smoothing parameter $0<\lambda\le1$. Put
$$
 D_Q=A_Q+\lambda V_Q,\quad
 B_Q=\left[\sum_{h\ {\rm good\ in}\ Q}(d_hg_{h,L}g_{h,R})^{1/3}\right]^{3/2},
 \quad q_Q=B_Q/D_Q^{3/2},\quad L=\int\sum_Q(V_Q/3)q_Q\,ds.
$$
Here good sources have positive frequency. Zero numerators give zero rates. The packet sum over these sources is at most $A_Q$, so Hölder gives $q_Q\le \sum_{\rm good}(g'_L+g'_R)/(2\lambda V_Q)$.

**Remaining charge.** After any time in an active component with $V_Q\le a$, all its subsequent good adjusted channels together cost at most $a\log M$. In fact $V_Q$ decreases after activation. Its current terminal set includes all later active terminal tags, even those not yet generated. Push each such terminal tag to any compressed leaf below its last in-component node. For each binary branch used later, the source denominator and remaining target tags at those usages lie in the two active sides of this split. Hence their tags retain membership in the respective birth children under this push, even though tags exiting along other unary chains may be added to either side. Use the pushed child masses as $x,y$ in the restricted layer-cake bound. Binary entropy telescoping on this compressed tree proves the claim. In particular with $L_0=(\log M)/(2\lambda)$, after such a time
$$
  \int_{\rm remaining}(V_Q/U_Q)q_Q\,ds\ \le (a/U_Q)L_0.
$$

## Pure comparison and a bounded sum of conditional variances

Let $m_Q$ be the assigned stock at activation and $G_Q$ the mass generated while assigned to $Q$. Then $\sum G_Q=3$. The exits $i$ are the children leaving the bin and the final private leaves within it. Their terminal masses $U_i$ sum to $U_Q$, and their generated-to-date masses $m_i$ at exit sum to $m_Q+G_Q$. Put
$$
 v_i=U_i/U_Q,\quad r_i=m_i/U_i,\quad r_Q=m_Q/U_Q,\quad
 R_Q=\mathbb E_v r_i=r_Q+G_Q/U_Q.
$$
Omit zero terminal masses in probability calculations. For terminal-path law $\pi$, $\pi(Q)=U_Q/3$. A child's activation ratio equals its parent's exit ratio, top ratios are 0 and terminal ratios are 1. Therefore
$$
 \sum_Q\pi(Q)\operatorname{Var}_v(r_i)
 \le\sum_Q\pi(Q)(\mathbb E_v r_i^2-r_Q^2)=1,
 \qquad \sum_Q\pi(Q)\le d_*:=H/W+2.
$$
The second bound holds since successive component bins strictly increase, so each path uses at most $2+\log(1/\pi_{\rm leaf})/W$ components.

Seed a local pure open template with $m_Q+G_Q+\lambda U_Q$. The first two terms pre-position all actual tags of this component, including future local generation. Follow [the open construction, §§4–5](effective-open-capacity-agent67.md). A tag not yet physically present follows its assigned private ancestry as auxiliary stock until its original arrival. Keep actual internal edges and transfers while both endpoints stay inside. Just before the first boundary failure drain the edge by assigned side. An edge born with an exiting side is drained immediately. Carried allocations into a surviving neighbor are implemented by transfer atoms before the split. Each departing private then has dead boundaries. Add $\lambda$ times every terminal tag as private-only auxiliary stock, following its private ancestry all the way to its exit. These extra nonnegative allocations cannot diminish a private marker or use stock reserved for an original transfer.

Batch unary exits with total pending threshold $\delta U_Q$, $0<\delta\le1$. Preserve each chain's first release on each side so further same-side releases have a dead boundary. Flush pending queues at the threshold, before branches and at chain ends. There are at most $\lceil(1+\lambda)/\delta\rceil$ threshold flushes, each with at most $2M$ queues, and the same remaining split count as in the open theorem. Thus there are at most
$$
 N=1+2M\lceil(1+\lambda)/\delta\rceil+10M
$$
groups $b$. Their release times are at least the original exit times of their members. Let $\widetilde A$ be the active pure mass. During the original clock
$$
 D_Q\le\widetilde A\le D_Q+G_Q+\delta U_Q,
$$
since the only excesses are future generation and pending releases. Good rates survive and pure markers dominate the actual ones. Write $T_b$ for the integral of $B_Q/\widetilde A^{3/2}$ until delayed release. For $v_b=\sum_{i\in b}v_i$ and $r_b=\mathbb E_v[r_i\mid b]$ the pure output law is
$$
 w_b=v_b(r_b+\lambda)/(R_Q+\lambda).
$$
The open amplification theorem yields $\mathbb E_w T_b\le K H(w)$, since multiplying the left side by seed mass gives $\int B_Q/\sqrt{\widetilde A}$, bounded by the local open reward. The case of zero output entropy has zero reward.

There is also a second-moment bound **under the pure output law**
$$
  \mathbb E_w T_b^2\le(\log N)^2/2.
$$
At every time $s$, the integrated future adjusted charge of the local pure template is at most $\widetilde A(s)\log N$. Indeed, apply the directed bound on the tags still active at $s$ classified by final output, including tags not yet in their final private. Previously released outputs and incident edges participate in no future transfers. At each future use of an edge, denominator and target tags belong to this set and preserve their birth-child memberships. Binary telescoping on the full pure tree gives the bound. The pure capacity divided by $\sqrt{\widetilde A}$ is at most half the total adjusted rate by Hölder. Thus, conditionally on still being active at $s$, the expected remaining integral of $\widetilde q=B_Q/\widetilde A^{3/2}$ until release is at most $(\log N)/2$, using survival from $s$ to $u$ of probability $\widetilde A(u)/\widetilde A(s)$. Integrating the ordered pairs of times in the square gives $\mathbb E_w T_b^2\le(\log N)\mathbb E_w T_b\le(\log N)^2/2$.

Let $T_i^0$ integrate $q_Q$ up to the original exit. Write $h_Q=\min(1,G_Q/U_Q+\delta)$. Every original active exit's group is still active, so $\mathbb E_v T_i^0-\mathbb E_v T_b$ is at most the integral of $(V_Q/U_Q)(q_Q-\widetilde q)$. The portion with $V_Q/U_Q\le h_Q$ costs at most $h_Q L_0$ by remaining charge. Above this threshold there are at most $\lceil\log_2(1/h_Q)\rceil$ slices $a/2<V_Q\le a$ with $a=2^{-j}U_Q$. On each, $\int q_Q\le 2L_0$ by remaining charge. When these slices occur, $h_Q<1$. From $1-(1+x)^{-3/2}\le3x/2$ and $V_Q/D_Q\le1/\lambda$, the loss integrand is at most $3h_Q q_Q/(2\lambda)$. Thus
$$
 \mathbb E_v T_i^0 \le \mathbb E_v T_b+
 h_Q L_0\left[1+\frac3\lambda(1+\log_2(1/h_Q))\right].
$$

The entropy tangent inequality $H(w)-H(v_b)\le\sum_b(w_b-v_b)\log(1/v_b)$ now gives
$$
 \mathbb E_v T_b\le K H(v_b)+
 \frac{\operatorname{Cov}_{v_b}(r_b,K\log(1/v_b)-T_b)}{R_Q+\lambda}.
$$
The variance of $r_b$ is at most that of $r_i$. Also $\mathbb E_{v_b}\log^2(1/v_b)\le Z_N^2=(\log N)^2+2\log N+2$ by integrating the tail $\min(1,Ne^{-x})$. Since $v_b/w_b\le(R_Q+\lambda)/\lambda$, the second-moment bound under $w$ gives
$$
 \frac{\|T_b\|_{L^2(v)}}{R_Q+\lambda}\le
 \frac{\log N}{\sqrt{2\lambda(R_Q+\lambda)}}\le\frac{\log N}{\sqrt2\,\lambda}.
$$
Apply Cauchy first within each component and then over the weights $\pi(Q)$. With $S=1+\delta d_*$, we have $\sum_Q\pi(Q)h_Q\le S$. Also
$\sum_Q\pi(Q)h_Q\log(1/h_Q)\le S(1+\log d_*)$
by the tangent bound $x\log(1/x)\le x\log d_*+1/(e d_*)$. The conditional variance and depth bounds, $H(v_b)\le H(v_i)$, and entropy telescoping now give
$$
 \boxed{L\le KH+ L_0 S\left[1+\frac3\lambda
     \left(1+\frac{1+\log d_*}{\log 2}\right)\right]
     +\frac{\log N/\sqrt2+K Z_N}{\lambda}\sqrt{d_*}.}
$$
Components with no good sources satisfy the local inequality trivially.

## Action comparison

For clarity, the following gives the action step adapted from [the conservative identity, §§6–7](exact-gamma-conservative-agent67.md). Set
$$
 \sigma_Q=D_Q/[3(s+\lambda)],\qquad \tau_Q=V_Q/3,\qquad
 \gamma_Q=A_Q'/3
$$
between exits. These are probability laws. The active component cells of the terminal leaves only refine. Thus $(s+\lambda)D_{\rm KL}(\sigma\Vert\tau)$ jumps nonnegatively by the chain rule, vanishes at both endpoints, and between jumps has derivative $\sum_Q\gamma_Q\log(\sigma_Q/\tau_Q)$ by differentiation. Zero cells may be omitted. For any $0\le\beta_Q\le\gamma_Q$ with $b=\int\sum\beta_Q$,
$$
 \int\sum_Q\beta_Q\log(\sigma_Q/\tau_Q)\le(1-b)c,\qquad
 c=\log((1+\lambda)/\lambda).
$$
Indeed the log ratio is bounded below by $-c$. Each good source generates all three units in its component, giving domination by $\gamma_Q$ for subfrequencies of those sources.

Use $\Phi(f,g)\le f[1+\log((f+g)/f)]$. Then $1+A(P)\le3+\int\sum_h f_h\log(X_h/f_h^3)$ with $X_h=d_h(g_L+f_h)(g_R+f_h)$, omitting zero frequencies. Majorize $X_h$ by $p_h(g'_L+f_h)(g'_R+f_h)$ with packet $p_h=d_h+Y+O$. Expand into five categories $x_{hj}$, splitting the raw product into good and bad, followed by two cross terms and the baseline. Allocate $\beta_{hj}=f_h x_{hj}^{1/3}/\sum_j x_{hj}^{1/3}$. Since $(\sum x)^{1/3}\le\sum x^{1/3}$, the log integrand is at most $\sum_j\beta_{hj}\log(x_{hj}/\beta_{hj}^3)$. Throughout subtract the common baseline $3\log(3(s+\lambda))+2\log R$ times each allocated frequency, for $R>0$.

For good sources aggregate within components by log-sum, writing the resulting subfrequencies as $\beta_Q$ and their integrated mass as $b$. Since $B_Q^2=D_Q^3 q_Q^2$, the residual integrand is at most
$$
 \sum_Q \beta_Q\left[\log(\sigma_Q/\beta_Q)+2\log(\tau_Q q_Q/(R\beta_Q))
                           +2\log(\sigma_Q/\tau_Q)\right].
$$
Log-sum with reference masses $1,L/R$ and the preceding entropy bound give an integrated residual at most
$b\log((L/R)^2)-3b\log b+2(1-b)c$.
If $L=0$ then $b=0$.

For another category with integrated frequency $b_j$, write its product as $p_h a_h b'_h$. Pointwise log-sum on the marker of total at most $3s$, then the unit-time entropy inequality, absorb the baseline $3\log(3(s+\lambda))$ at cost at most $b_j c'-b_j\log b_j$ with $c'=2\max(0,\log(1/(3\lambda)))$. Integral log-sum on the other two factors costs $b_j\log((\int\sum a_h)(\int\sum b'_h)/R^2)-2b_j\log b_j$ after subtracting $2\log R$. For bad products take the selected factor first, giving product ratio at most $9\varepsilon$ as $H\le R$. Cross terms have ratio at most $3/R$ and the baseline has at most $1/R^2$. Finally use log-sum over category masses to obtain
$$
 \frac{C(P)}{R^2}\le
 27\exp\!\left(3[(1+\lambda)\log(1+\lambda)-\lambda\log\lambda]\right)
 \left[
 (L/R)^{2/3}
 + e^{(2c+c')/3}\{(9\varepsilon)^{1/3}+2(3/R)^{1/3}+R^{-2/3}\}
 \right]^3.
$$
The usual zero conventions hold. All steps apply to measurable rates. In particular on each fixed finite plan, the marker log is integrable against $f_h$ by its cumulative own generation, and the original transfer-entropy integrals are finite by concavity. In the soft split, individual negative terms are integrable since $x_{hj}/\beta_{hj}^3=(\sum_j x_{hj}^{1/3}/f_h)^3\ge d_h/f_h$ on their positive support. The remaining log-sums are valid by the finite total reference masses.

Take $t=R^{1/11}$, $\lambda=t^{-1}$, $W=t^7$, $\delta=R^{-1}$ for $R\ge1$. Then $\log M,\log N=O(t^7)$, $L_0=O(t^8)$, $d_*=O(t^4)$, $S=O(1)$. The two clock errors are $O(t^9(1+\log t))$ and $O(t^{10})$, so $L/R\le K+O(1/t)$. The nongood terms in the bracket are $O(t^{4/3}t^{-7/3})=O(1/t)$. The prefactor is $27+O((1+\log t)/t)$. Expanding the cube, using the boundedness of $K$, proves the stated estimate. In particular the generating limit of [the template supremum theorem](iterated-cap-constant-agent121.md) satisfies $\Gamma\le27K^2$.
