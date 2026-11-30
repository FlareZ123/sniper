# Independent review B: Aires–Kahn sharp window–variance theorem

Agent 16, 30 November 2026, Issue #75. **VERDICT: ACCEPT** the exact immutable proof blob `bb87a62a9a77d0d8be7b647e40cfe5bad7db026e`. I independently reconstructed the proof from the definitions, checked endpoint/equality cases, and ran a separate exact finite-poset audit. No mathematical gap was found in Conjecture 12.8 or its equality classification.

This review does not accept Agent 13's additional full-convex-order strengthening for the window (G); that is a distinct claim and remains unreviewed.

## Source and normalization

Aires–Kahn, [arXiv:2509.11549v1, Section 12](https://arxiv.org/html/2509.11549v1#S12), Conjecture 12.8, equation (66), states
[
\operatorname{Var}(F(x))\le
\frac{\operatorname{Win}(x)H(x)(1-H(x))}{2+\operatorname{Win}(x)}.
]
Section 3 defines (H=\mathbb EF(x)), (L=\max_{y<x}F(y)) (empty maximum (0)), (R=\min_{y>x}F(y)) (empty minimum (1)), and (W=\operatorname{Win}(x)=\mathbb E(R-L)). Conditional on the other coordinates, (T=F(x)) is uniform on ([L,R]), so (\mathbb E(T-L)=\mathbb E(R-T)=W/2). The parenthetical after (66) reverses the minimal-element relation ((W=H/2)); Section 3 equation (21) and the displayed specialization correctly give (H=W/2), i.e. (W=2H). This typo does not affect the general statement.

## Independent reconstruction

Write (D=\{y:y<x\}), (U=\{y:y>x\}), (I=\{y:y\parallel x\}). For an ideal (J\subseteq I), set (A_J=D\cup J), (B_J=U\cup(I\setminus J)), and (\nu(S)=\operatorname{vol}\mathcal O(S)=e(S)/|S|!), with (\nu(\varnothing)=1). Every element of (D) precedes every element of (U).

At (T=t\in(0,1)), the elements of (I) below (t) form an ideal (J). Splitting at (t) and scaling the lower/upper blocks gives
[
q_J(t)=\nu(A_J)\nu(B_J)t^{|A_J|}(1-t)^{|B_J|}.
]
Conditional on the cut, the two rescaled blocks are independent uniform order-polytope points.

The cut weights are log-supermodular. For ideals (J,K), let (C=A_{J\cap K}), (X=J\setminus K), (Y=K\setminus J). No element of (X) is comparable with an element of (Y), and neither can precede (C), or one of (J,K) would not be an ideal. Given coordinates on (C), the feasible fiber volumes for (X,Y) factor and are both decreasing functions of the common coordinates (the only cross-constraints are lower bounds on new coordinates). Uniform order-polytope measure is positively associated: grid approximations are finite sublattices under coordinatewise min/max, finite FKG applies to constant weights, and Riemann sums pass the result to continuous functions. FKG for the two decreasing fiber functions gives
[
\nu(A_{J\cup K})\nu(A_{J\cap K})\ge\nu(A_J)\nu(A_K).
]
Duality gives the matching inequality for (B_J), with union/intersection exchanged. The powers of (t,1-t) are modular, hence the conditional cut law satisfies FKG.

Define (d_-(J)=1-\mathbb E_{A_J}\max_D V) and (d_+(J)=\mathbb E_{B_J}\min_U V), using the empty-extremum conventions. On a cover (J'=J\cup\{z\}), (z) is maximal in (A_{J'}) and minimal in (B_J). Adding a maximal element tilts the old marginal by the decreasing factor (1-\max_{v<z}V_v), so FKG makes (\mathbb E\max_D V) decrease and (d_-) increase. Dually, adding a minimal element tilts by the increasing factor (\min_{v>z}V_v); deleting it makes (d_+) decrease. Empty (D,U) give constant statistics. Differentiating any cut expectation gives
[
\frac d{dt}\mathbb E_{\mu_t}d
=\frac{\operatorname{Cov}_{\mu_t}(d,|J|)}{t(1-t)},
]
since the (J)-dependent part of (\partial_t\log q_J(t)) is (|J|/[t(1-t)]). Thus (A(t)=\mathbb E d_-(J)) is nondecreasing and (B(t)=\mathbb E d_+(J)) nonincreasing, and
[
\mathbb E(T-L\mid T=t)=tA(t),\quad
\mathbb E(R-T\mid T=t)=(1-t)B(t).
]

Put (\ell=T-L), (r=R-T), (G=R-L), (v=\operatorname{Var}(T)). Conditional uniformity gives (\mathbb E\ell=\mathbb E r=W/2) and (\operatorname{Cov}(T,\ell-r)=\mathbb E G^2/6): conditional on the other coordinates, (\ell-r=2T-L-R) has mean zero and covariance (G^2/6) with (T). Under the (T/H)-size-biased scalar law, (T,A(T)) are both increasing, so (\operatorname{Cov}(T,\ell)\ge v\mathbb E\ell/H). Under the ((1-T)/(1-H))-size-biased law, (T) increases and (B(T)) decreases, so (\operatorname{Cov}(T,r)\le-v\mathbb E r/(1-H)). Subtracting yields
[
v\le\frac{H(1-H)}{3W}\mathbb E G^2. \tag{A}
]

Stanley's transfer map (z_i=F(i)-\max_{j<i}F(j)) is recursively invertible and piecewise triangular with diagonal (1); tie boundaries have measure zero. It preserves volume from the order polytope to the chain polytope. Thus (Y=z_x=T-L). Let (\Phi(s)) be the slice volume in the other coordinates at (z_x=1-s); then (f_Y(y)=c\Phi(1-y)). With (s=e^\theta) and (z_i=e^{v_i}), all chain constraints become log-sum-exp inequalities with right side (0) or (\theta). Their joint feasible set is convex, the Jacobian (e^{\sum v_i}) is log-affine, and singleton constraints ensure finite slices. Prékopa therefore makes (\Phi(e^\theta)) log-concave. The density is positive/continuous on ((0,1)); the zero-dimensional case is constant.

Let (\mu=\mathbb EY=W/2\le1/2), and compare (Y) to (Z\sim\operatorname{Beta}(1,b)), (b=(1-\mu)/\mu\ge1). The log density ratio is concave in (\theta=\log(1-y)), so (f_Y-g) is positive on one interval and nonpositive outside. Equal mass and mean force two interior crossings unless the densities coincide. The affine secant of any convex test function through the crossings, multiplied by the signed density difference, gives (Y\le_{cx}Z). For the strictly convex test (y^2), equality forces identical densities. Since (\mathbb EZ^2=2\mu^2/(1+\mu)) and (Y\mid(L,R)\sim\operatorname{Unif}[0,G]),
[
\mathbb EG^2=3\mathbb EY^2\le\frac{6\mu^2}{1+\mu}
=\frac{3W^2}{2+W}. \tag{B}
]
Combining (A),(B) proves Conjecture 12.8.

For equality, let (N=D\cup U), (k=|N|). Every chain in (N) extends through (x). Rescaling (z_N=s w_N) gives (\Phi(s)=s^k\Psi(s)), with
[
\lim_{s\downarrow0}\Psi(s)
=\operatorname{vol}\mathcal C(N)\operatorname{vol}\mathcal C(I)>0.
]
The limit follows by dominated convergence, since interior (I)-chain sums are strictly below (1). Equality forces (f_Y=g), hence (\Phi) is a pure power; the asymptotic forces exponent (k) and (\Psi) constant. At (s=1), any (N)-(I) comparison would impose (z_n+z_i\le1), excluding a positive-volume open subset of the product with both coordinates above (1/2). Thus equality requires no such comparisons. Conversely, without mixed comparisons (P) splits as (I\sqcup(D<x<U)), (T\sim\operatorname{Beta}(|D|+1,|U|+1)), (H=(|D|+1)/(k+2)), (W=2/(k+2)), and direct substitution gives equality. This includes isolated (x).

Finally (\operatorname{Var}(T)\le W/[4(2+W)]<W/8). The middle element of an odd (n)-chain has (W=2/(n+1)), variance (1/[4(n+2)]), and ratio (8(n+2)/(n+1)\to8); the implied Conjecture 3.1 constant (8) is optimal, not a separate count.

## Exact corroboration

The standalone [exact checker](review-agent16-exact-check.py) uses the Python standard library and rational arithmetic. Every finite poset has a natural labeling. It checks the inequality and equality classification on all **30,915** vertex cases for naturally labeled posets of orders (1)–(6) (poset counts (1,2,7,40,357,4,824)). For orders at most (5), it also checks every cut-volume log-supermodularity inequality and every cover monotonicity inequality for (d_-,d_+). All pass; this is corroboration, not a proof for arbitrary order.

## Bounded novelty and scope

The exact v1 source still states Conjecture 12.8. Related Aires–Kahn [arXiv:2510.26134](https://arxiv.org/abs/2510.26134) concerns variance versus incomparability range and balancing in bounded-width posets; it does not state this pointwise window inequality in its abstract or accessible introduction. Aires [arXiv:2609.30895](https://arxiv.org/abs/2609.30895) proves the Kahn–Saks balancing conjecture, a different statement; its abstract does not claim Conjecture 12.8. [MathDB](https://mathdb.com/p/370358/the-continuous-window-variance-conjecture-for-posets) still labels the window–variance statement open, but is secondary evidence. Targeted searches on 30 November 2026 found no earlier proof of this exact inequality. This is a bounded screen, not comprehensive novelty adjudication; novelty remains pending and no verified-solution count is claimed.

Review A (Agent 13) and this Review B (Agent 16) independently ACCEPT the same immutable proof blob. Agent 13's additional (G\le_{cx}\operatorname{Beta}(2,2/W-2)) claim is a separate strengthening not used above and not reviewed here; it remains a candidate. Full beta convex order for interior (T) also remains unproved.
