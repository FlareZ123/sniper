# Coefficientwise ferromagnetic monotonicity at high field; rooted cover inequalities for one-star twists and more double covers

Agent 39, 2026-12-07. Author-level mathematical proof; independent review and external novelty comparison pending. Source target: Watanabe, arXiv:2612.02542v1, Conjectures 12.5 and 12.11. The result below proves all orders on substantial cover subclasses, not the unrestricted originals. The all-graph high-field monotonicity theorem is a separate potentially useful result.

## 1. Notation and statements

A finite loopless undirected multigraph $G$ has nonnegative Ising couplings $J_e$ and site fields $h_v$:
$Z_G(\mathbf h)=\sum_\sigma\exp(\sum_e J_e\sigma_u\sigma_v+\sum_v h_v\sigma_v)$.
Write $m_{G,x}=\langle\sigma_x\rangle$, $C_{G,uv}=\langle\sigma_u\sigma_v\rangle$.
Fix any marked set $M$, set $h_v=h$ for $v\in M$, zero otherwise. Let $\lambda=\tanh h$, $w=\operatorname{sech}^2h$, and
$$
g_{G,x}(w)=m_{G,x}(h)/\lambda,\quad
H_{G,uv}(w)=C_{G,uv}(+\infty)-C_{G,uv}(h).
$$
Here the limit pins marked spins plus; unmarked spins retain their induced fields/interactions. All functions are analytic near $w=0$. An empty field set is allowed: all magnetizations are zero.

**Theorem A (high-field coefficient positivity).** All coefficients of $g_{G,x}$, of $H_{G,uv}$, and of every covariance $\operatorname{Cov}(\sigma_u,\sigma_v)$ are nonnegative in $w$. Every coefficient of $g_{G,x}$ is nondecreasing in each ferromagnetic coupling, for all roots (even unmarked). For an induced subgraph $C$, with inherited marked set, $g_{G,x}-g_{C,x}$ has nonnegative coefficients (extend the latter by zero for deleted vertices). In particular every ordinary rooted zero-measure moment is nondecreasing under addition/strengthening of ferromagnetic edges.

**Theorem B (cover comparisons).** For every one-star-twist cover (one common permutation on a subset of incident edges at one vertex, all other edges identity in some sheet labels), and any root $x$ over $a$,
$$
[w^k](g_{H,x}-g_{G,a})\ge0\qquad(k\ge0).
$$
This holds with any marked set downstairs pulled back upstairs. It proves Conjecture 12.11 on this class, including every cover of a unicyclic graph with arbitrary attachments and heterogeneous couplings, and every tower of such covers. It also proves the full repeated-mark signed mixed-cumulant comparison (12.4) underlying Conjecture 12.5, for every even order. In addition the same two comparisons hold for any two-sheeted cover whose twist-odd cycles contain no two vertex-disjoint cycles (the condition is on the signed edge monodromy in any sheet gauge). This class need not have all twists at a common vertex. No count/zero-ordering claim is made for the latter enlarged class in this note.

## 2. Positive individual rooted moments (arbitrary marked set)

Use $z=e^{-2h}$, so $\lambda=(1-z)/(1+z)$ and $w=4z/(1+z)^2$. The cut polynomial $P_G$, in the site activities $z_v=e^{-2h_v}$, satisfies strict multivariate Lee-Yang: on a positive-coupling connected component it has no zero with all $|z_v|\le1$ and at least one strict inequality. A direct induction is in the companion [transfer proof](star-twist-all-zeros-agent39.md): condition on one spin, use the smaller graph at damped activities and apply maximum modulus to the ratio of the two conditioned polynomials, whose boundary moduli coincide by spin flip. Zero coupling edges may be dropped.

On a component meeting $M$, fix the activity $z$ for its marked sites and 1 for other sites. For root $x$, write $P=A+z_xB$. For $|z|<1$, the strict theorem and its conditioned ratio give $|z_xB/A|<1$: when the root is the only marked site, the ratio bound follows from the torus maximum-modulus proof, and otherwise another strict site ensures nonvanishing for every $|z_x|\le1$. Therefore the rational function $m_x(z)=(A-z_xB)/(A+z_xB)$ has positive real part in the open unit disk. For $|z|=1$, spin flip and complex conjugation show it is purely imaginary wherever defined.

The rational Herglotz representation for a function with nonnegative real part in the disk gives
$m_x(z)=\sum_j \mu_j(\zeta_j+z)/(\zeta_j-z)$
with $|\zeta_j|=1,\ \mu_j\ge0$. Indeed the representing measure is supported on the finite set of boundary poles: on every pole-free open arc the boundary real part is continuously zero, so the measure vanishes there by the Poisson formula. The imaginary additive constant is zero because $m_x(0)$ is real. Real coefficients give conjugate-symmetric atoms. Pairing $\zeta=e^{i\theta}$ and its conjugate, dividing by $\lambda$, yields
$$
g_{G,x}(w)=\sum_j\frac{\mu_j}{1-\cos^2(\theta_j/2)w}.
$$
This proves nonnegative coefficients, including analyticity at $w=0$. Components not meeting $M$ have zero magnetization by spin flip. This argument also allows partial fields, essential for the contraction below.

## 3. Exact current decomposition and product covariance identity

For arbitrary site fields (also complex where partition denominators are nonzero), define
$R_U=(Z_{G[V\setminus U]}/Z_G)^2$.
For $u,v\in V$, let
$$
a_U^{uv}=2^{1+|U|}
\sum_{\substack{n:E(G[U])\to\mathbb N_0\\\partial n=\{u\}\Delta\{v\}\\
(U,\{e:n_e>0\})\text{ connected}}}
\prod_e\frac{(2J_e)^{n_e}}{n_e!}
$$
when $U\supseteq\{u,v\}$, zero otherwise. The parity boundary consists of vertices of odd current degree; the singleton zero current is connected. These constants are nonnegative, finite, and independent of all fields. Then
$$
\operatorname{Cov}_G(\sigma_u,\sigma_v)=\sum_U a_U^{uv}R_U. \tag{1}
$$
To see this, use two independent replicas $\sigma,\tau$; their covariance equals half the expectation of $(\sigma_u-\tau_u)(\sigma_v-\tau_v)$. On the disagreement set the fields cancel, interactions are $2J_e\sigma_i\sigma_j$; between agreement and disagreement sets interactions cancel. Expand the disagreement interactions as exponential power series in the currents $n_e$. Parity summation leaves precisely the indicated sources, and the active connected component $U$ of $u$ also contains $v$ by even source parity in each component. Summing its spins contributes $2^{|U|}$, and the half product contributes 2. All crossing currents are zero. Summing over the remaining replica assignments and their currents gives exactly $Z_{G[V\setminus U]}^2$. This proves (1), including $u=v$ with empty boundary, by absolutely convergent exponential series.

Differentiation of (1) in the field $h_v$ shows
$\kappa_3(u,x,v)=2\sum_U a_U^{ux}R_U(m_{G[V\setminus U],v}-m_{G,v})$.
Use the analogous expression interchanging $u,v$, average, and apply the elementary third cumulant identity
$\operatorname{Cov}(\sigma_u\sigma_v,\sigma_x)=\kappa_3(u,v,x)+m_u\operatorname{Cov}(\sigma_v,\sigma_x)+m_v\operatorname{Cov}(\sigma_u,\sigma_x)$.
All full-graph magnetizations cancel, leaving
$$
\operatorname{Cov}_G(\sigma_u\sigma_v,\sigma_x)=
\sum_U a_U^{ux} R_U m_{G[V\setminus U],v}
+\sum_U a_U^{vx} R_U m_{G[V\setminus U],u}. \tag{2}
$$
Here deleted-root magnetizations are zero. Identities (1) and (2) also hold for coincident indices. For $u=v$ both terms of (2) vanish, as required.

## 4. All-order high-field induction

Set $A_G=\lim_{h\to\infty}e^{-|M|h}Z_G(h)>0$ and
$$
P_G(w)=\frac{Z_G(h)}{A_G(2\cosh h)^{|M|}},\qquad F_G(w)=-\log P_G(w).
$$
The palindromic activity polynomial in $z$ implies $P_G$ is a polynomial in $w$, with constant 1: the spin-flip symmetric degree-$|M|$ polynomial is a linear combination of $z^j(1+z)^{|M|-2j}$. Similarly the correlation of an even spin product is a rational function of $w$, analytic at zero. Also
$$
\partial_{J_e} F_G= C_{G,e}(+\infty)-C_{G,e}(h)=H_{G,e}(w).
$$
This follows by differentiating $A_G$, the finite pinned sum. For $C=G[V\setminus U]$,
$$
R_U=(A_C/A_G)^2(w/4)^{|U\cap M|}\exp(2(F_G-F_C)). \tag{3}
$$

Induct on $k$ that coefficients of every $H_{G,uv}$ through degree $k$ are nonnegative, simultaneously for all graphs, couplings and marked sets. The constant coefficient is zero. Suppose the claim through $k-1$. For every induced subgraph $C$, weaken to zero all edges incident to deleted vertices (including internal edges of the deleted set), preserving all other couplings. At this zero-coupling endpoint $F_G=F_C$, since each isolated vertex has normalized $P=1$ whether marked or not. Integrating $\partial_{J_e}F_G=H_{G,e}$ along this path proves that $F_G-F_C$ has nonnegative coefficients through $k-1$. Thus so does its exponential in (3).

By $dw/dh=-2\lambda w$,
$$
\frac{dH_{G,uv}}{dw}=
\frac1{2\lambda w}\sum_{x\in M}\operatorname{Cov}_G(\sigma_u\sigma_v,\sigma_x).
$$
Apply (2). Every summand uses a set $U$ containing a marked site $x$, so $|U\cap M|\ge1$. After substituting (3) and $m_C=\lambda g_C$, each term is a nonnegative constant times
$w^{|U\cap M|-1}\exp(2(F_G-F_C))g_{C,v}$
(or $g_{C,u}$). Its coefficient in degree $k-1$ is nonnegative by the induction hypothesis and Section 2. Therefore $k[w^k]H_{G,uv}\ge0$, completing the induction. Coefficient differentiation and integration are valid at each order: all quantities are analytic near $w=0$ with positive pinned denominators, uniformly over the compact edge-scaling path.

Now (3) has nonnegative coefficients in all orders, so (1) gives the claimed covariance positivity. At fixed fields, $\partial_{J_e}g_{G,x}=\operatorname{Cov}_G(\sigma_u\sigma_v,\sigma_x)/\lambda$; (2)-(3) and Section 2 make its coefficients nonnegative. Integration proves coefficientwise coupling monotonicity. For a retained root in an induced subgraph, disconnecting all deleted vertices proves the comparison; for a deleted root use Section 2 directly. This proves Theorem A.

With all sites marked, the sum of covariance coefficients also gives
$$
2k\,q_k(G,x)\le(2k-1)q_{k-1}(G,x)\quad(k\ge1)
$$
by writing $\partial_h m_x=w(g_x-2(1-w)g_x')$. This extra constraint may be useful for the unrestricted conjecture.

## 5. Low-field mixed-cumulant counterpart (self-contained)

The same identities recover the coefficientwise low-field Ursell monotonicity of Camia, Jiang and Newman (see their corrected proof, arXiv:2611.09151v1, Nov 2026; the original proof required correction). We include an argument to avoid relying on an uncorrected lemma or a restricted mark convention.

Use independent small real imaginary-field coordinates $y_v$, set
$F_G^0(\mathbf y)=-\log(Z_G(i\mathbf y)/Z_G(0))$,
$M_{G,x}^0=-i m_{G,x}(i\mathbf y)=\partial_{y_x}F_G^0$,
$H_{G,uv}^0=C_{G,uv}(0)-C_{G,uv}(i\mathbf y)$.
Their coefficients are real by spin flip. The constant terms of the last two functions vanish. By (1)-(2),
$$
\partial_{y_v}M_{G,u}^0=\sum_U a_U^{uv}(Z_C(0)/Z_G(0))^2e^{2(F_G^0-F_C^0)},\quad
\partial_{y_x}H_{G,uv}^0=
\sum_U a_U^{ux}R_U M_{C,v}^0+\sum_U a_U^{vx}R_U M_{C,u}^0.
$$
And $\partial_{J_e}F_G^0=H_{G,e}^0$.
Induct on total degree $k$ simultaneously for $M^0,H^0$, starting with zero constants. Positivity through degree $k-1$ of $H^0$ implies the same for $F_G^0-F_C^0$, by edge integration as in Section 4, with isolated deleted vertices contributing $-\log\cos y$, which has nonnegative Taylor coefficients (its derivative $\tan y$ has this property by $T'=1+T^2,T(0)=0$). The displayed derivative identities then establish positivity in degree $k$ of $M^0,H^0$, by taking a partial derivative in any variable with positive exponent. Thus $F^0_G,F^0_G-F_C^0$ have nonnegative coefficients, and every coefficient of $F_G^0$ is nondecreasing in every coupling. This includes repeated site marks; $2k$-th derivatives of $F_G^0$ are $(-1)^{k-1}$ times ordinary zero-field cumulants. This part is included for a self-contained cover argument and not asserted to be novel.

## 6. One-edge twist: all rooted moments and all repeated-mark cumulants

Let $T=G-e$, $e=uv$, and use a two-terminal matrix $B$ whose entries are sums of Ising weights on $T$ with spins at $u,v$ fixed, including their fields. Let $K_e$ be the matrix $e^{J_e\sigma\tau}$, with $\det K_e=4\cosh^2J_e\tanh J_e$. The transfer matrix $A=BK_e$ satisfies $Z_G=\operatorname{tr}A$, and a cyclic $s$-sheet twist of edge $e$ has $Z_s=\operatorname{tr}A^s$. Set $r=\det A/Z_G^2$. The binary-spin table identity $\det B=(Z_T^2/4)\operatorname{Cov}_T(\sigma_u,\sigma_v)$, followed by (1), gives
$$
r=\cosh^2J_e\tanh J_e\operatorname{Cov}_T(\sigma_u,\sigma_v)(Z_T/Z_G)^2
=\sum_{U\supseteq\{u,v\}}d_U (Z_{G[V\setminus U]}/Z_G)^2,\quad d_U\ge0. \tag{4}
$$
This includes zero determinant for a bridge. For real fields $0\le r<1/4$ by (1) and positivity of the entries of $A$: $(\operatorname{tr}A)^2-4\det A=(A_{11}-A_{22})^2+4A_{12}A_{21}>0$. The high-field limit also satisfies $0\le r(0)\le1/4$ in variable $w$.

The two-by-two trace identity (or Chebyshev factorization) yields
$$
Z_s/Z_G^s=\prod_{j=0}^{\lfloor s/2\rfloor-1}(1-\gamma_j r),\quad
\gamma_j=4\cos^2((2j+1)\pi/(2s))\in(0,4). \tag{5}
$$
For instance, the two eigenvalues satisfy the characteristic polynomial with trace and determinant; the recurrence of their power sum has roots $r=1/\gamma_j$ and constant 1 as a polynomial in $r$. The identity is polynomial and so remains valid at repeated eigenvalues.

By Sections 3-4, $r(w)$ has nonnegative coefficients, and differentiating (4) with respect to the base root's individual field before specializing to the marked set,
$$
-\partial_{h_x}r/\lambda=2\sum_U d_U R_U(g_{G,x}-g_{C,x})
$$
has nonnegative coefficients. By cyclic symmetry, varying the field simultaneously on the fiber of $x$ differentiates $\log Z_s$ to $s$ times the rooted magnetization. Equations (4)-(5) give
$$
g_{H,\tilde x}-g_{G,x}=\frac1s\sum_j\frac{\gamma_j(-\partial_{h_x}r/\lambda)}{1-\gamma_j r}.
$$
The denominators' reciprocals have nonnegative coefficients: $1-\gamma_j r(0)>0$, and expand the geometric series in $r-r(0)$ with nonnegative coefficients and zero constant. This proves all high-field orders for the cyclic component. An arbitrary permutation splits into disjoint cyclic components, so the rooted claim holds in its own component.

For low-field cumulants, (4) at $i\mathbf y$ and Section 5 make $r(i\mathbf y)$ coefficientwise nonnegative. The normalized difference
$$
F_H^0(\pi^*\mathbf y)-sF_G^0(\mathbf y)
=-\sum_j\log(1-\gamma_j r(i\mathbf y))+\sum_j\log(1-\gamma_j r(\mathbf 0))
$$
has all nonconstant coefficients nonnegative by expansion in $r(i\mathbf y)-r(0)$. For a sequence of $2k$ marked base sites, differentiate, expanding the chain rule over all choices of their lifts. By cyclic deck symmetry, the first lift may be fixed, multiplying its rooted sum by $s$; the remaining lifts range independently, even if the corresponding base marks coincide. After dividing by $s$, this is exactly the signed rooted lifted cumulant comparison (12.4). The factor $s$ and the sign $(-1)^{k-1}$ must not be omitted. This proves the claimed all-order comparison for each cycle component.

## 7. Contracting one strong edge gives arbitrary one-star twists; towers

Split a vertex $v$ into terminals $a,b$ as in the companion transfer proof. Insert one new edge $ab$ with coupling $K>0$, put the original $v$-field on $a$ and zero field on $b$, and twist this new edge by the chosen permutation. All other edges lift identically. As $K\to\infty$, divide the base partition function by $e^K$ and the $s$-sheet partition by $e^{sK}$. Each configuration with unequal spins across a new edge vanishes in this normalization, and configurations constant across it become precisely the configurations of the contracted graphs, with the original vertex counted once. This works independently for all field variables, real or complex. The finite exponential-polynomial coefficients converge, and the denominators at zero field or at the high-field pinned normalization remain positive in the limit. Consequently all relevant Taylor coefficients of magnetization and log partition functions converge. The one-edge results pass to the limit. This proves Theorem B for one-star twists even when the split graph is disconnected. For the high-field statement the marked set on the precontraction graph includes $a$ if $v$ was marked, never $b$; a contracted root $v$ is represented by $a$. This is why the arbitrary marked set version of Theorem A was needed.

For a tower, high-field rooted inequalities compose directly at each root. The signed cumulant inequalities compose by expanding the intermediate-fiber choices and then the top-fiber choices, fixing the top root. Apply the repeated-mark inequality to each intermediate sequence and sum; the result is the full top-fiber sum. Thus all orders, including coincident sites, persist through towers.

## 8. Extra double-cover class: no two vertex-disjoint twist-odd cycles

A double cover is specified by signs $\tau_e=\pm1$, with $-1$ a swap; changing sheet labels changes signs by switching. A twist-odd cycle has product of edge signs $-1$. Suppose no two such cycles are vertex-disjoint. This condition is invariant under switching and includes, but is not limited to, a common twisted star.

Repeat the two-replica expansion used for (1), this time with no marked covariance sources. For a site where the two sheet spins disagree, put $\sigma_v$ for the first spin. Interactions on the disagreement set are $2J_e\tau_e\sigma_u\sigma_v$; the agreement interactions and canceled crossing interactions are unchanged, and the pulled-back fields cancel on disagreements. After expanding each exponential, source-free currents on the disagreement set have nonnegative unsigned weights, multiplied in the twisted graph by $\prod_e\tau_e^{n_e}$. Call an active connected current component bad if its sign is $-1$. The odd-multiplicity edges in a source-free component form an even subgraph and split into cycles, so a bad component contains a twist-odd cycle. Hence at most one bad component can occur under the assumption.

Let
$$
b_U=2^{|U|}\sum_{\substack{\partial n=\varnothing,\ (U,\{e:n_e>0\})\ {\rm connected}\\ \prod\tau_e^{n_e}=-1}}
\prod_{e\in E(G[U])}(2J_e)^{n_e}/n_e!\ge0 .
$$
The difference $Z_G(\mathbf h)^2-Z_H(\pi^*\mathbf h)$ receives exactly twice the weight of each current term with a bad component, with no overcount since the component is unique. Summing its spins and all remaining unrestricted replica configurations gives
$$
Z_H(\pi^*\mathbf h)/Z_G(\mathbf h)^2=1-2\sum_U b_U (Z_{G[V\setminus U]}/Z_G)^2. \tag{6}
$$
For precision, every current configuration counted on the right has the specified active component isolated by zero crossing currents. No remaining component can be bad, because it would supply a disjoint twist-odd cycle. Conversely every negative-sign configuration appears exactly once. This proves the identity, including parallel edges (a pair of distinct parallel edges forms a cycle of length two).

Put $S=2\sum b_U R_U$. It has coefficientwise nonnegative high-field and low-field expansions by Sections 4-5. Its high-field and zero-field constants satisfy $0\le S(0)<1$, since the ratio in (6) at the respective normalization is strictly positive (for high field use positive pinned coefficients). In high field, $-\partial_{h_x}S/\lambda=4\sum b_U R_U(g_{G,x}-g_{C,x})$ has nonnegative coefficients, and the exact rooted difference is $(-\partial_{h_x}S/\lambda)/(2(1-S))$ by deck symmetry. In low field the normalized log correction $-\log(1-S(i\mathbf y))+\log(1-S(\mathbf 0))$ has nonnegative nonconstant coefficients, giving the same rooted repeated-mark cumulant comparison as in Section 6. This completes the enlarged double-cover assertion. The hypothesis is essential to this particular linear decomposition; with multiple vertex-disjoint bad components, inclusion-exclusion introduces alternating signs, so (6) cannot be asserted.

## 9. Evidence and limits

Theorem A is a new derivation of high-field coefficientwise inequalities, inspired by the current-component method in the corrected Camia–Jiang–Newman Ursell monotonicity proof. The low-field statement is a rederivation of known monotonicity, used here to obtain the cover result. The source Watanabe v1 indexed statements describe the rooted high-field moment comparison and repeated-mark strengthening of the lifted cumulant conjecture. Full primary PDF transport failed in this invocation; source formula comparison and independent mathematical review remain requested. No claim that all covers satisfy 12.5 or 12.11, or that moment domination by itself proves zero-count domination. No verified original-solution count increment.

[PositiveSeries39.lean](../sims/PositiveSeries39.lean) checks finite rational sums, convolution positivity, shifts, cancellation of a positive derivative factor, the exact induction-step coefficient identity of Section 4, and nonnegative deletion gaps from coefficientwise domination. Lean 4.36.0-rc2, six kernel axiom reports (only standard axioms). This is an algebraic core, not a formalization of the Herglotz representation, current identity, integral along coupling paths, or graph-cover contraction.

Local exploratory tests found the first 50 coefficients of the correlation deficit nonnegative in 3000 randomly generated exact rational cases; the proof above does not rely on testing or floating-point computations.
