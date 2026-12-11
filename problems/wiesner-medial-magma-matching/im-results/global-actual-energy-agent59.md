# Actual global overlap energy from shared-high-fibre groups

Agent 59, issue #4313, 2026-12-11. Author-level analytic result; independent review requested. Structural improvement, not yet a new numerical coefficient.

Use the inherited sequence, D=lim R^3/n^2, K=n/R, ordinary row law nu, h=sup supp(nu), canonical charge labels H_a with l_a=|H_a|/R. Take ordinary capture T of size/R -> beta, capturing 1-o(1) ordinary cell mass, and near-maximal union V of size/R -> v capturing all but o(R) charge labels per row in mean. A70 ordinary capture gives beta=v without positivity, and A19 minimal light capture gives beta<=v in the positive branch. Successive zero-error limits suffice. Delete one occurrence per H_a label, restrict to T, cap residual counts c'_a at R/2. Define f_a(p,t)=1_{c'_a(p)>tR}, F_t(nu)=integral_{s>t}dnu(s)/s,

    U_n(t)=sum_(p in T) (sum_a f_a(p,t)/n)^2,
    Z_n=(1/R)sum_(p in V)(sum_a 1_(p in H_a)/n)^2.

Then for the limiting joint row law Lambda,

    1 >= E h + limsup_n (Z_n+integral_0^(1/2) U_n(t) dt). (GEB)

More strongly, y^2=beta D,

    1 >= E h + limsup_n (Z_n+integral U_n)
           + Var(l)/v + (1/y^2) integral Var_Lambda(F_t) dt. (VGEB)

All integrals are nonnegative improper integrals. In particular Z>= (E l)^2/v and U(t)>=(E F_t)^2/y^2 at continuity thresholds. This retains the excess of actual global degree energy above palette Cauchy. It uses beta,v rather than min(beta,gamma),gamma, so neither result simply subsumes the other when these differ.

## Finite proof

In L^2(T x [0,1/2]) direct sum R^V, let g_a=(f_a,1_(H_a intersect V)/sqrt(R)). These nonnegative vectors have norm squared <=K+1 and distinct-pair Gram <=1, by the overlap budget and A19 charge deletion. In a positive-density population A of size b, fix t>0 and let high-mark counts k_a lie in [k_-,k_+] with k_->=cK and k_+/k_-<=1+eps. For each high colour p let G_p be its group of d_p rows in A and w_p=d_p/(sum_a k_a), omitting empty groups. Let m_p be its mean g-vector. Remove its ordinary p-layer coordinate only (not its charge coordinate) to get m_p^(-p). The common high colour spends >t in each distinct pair, so

    ||m_p^(-p)||^2<=1-t+(K+1)/d_p.

Average with w_p. The total diagonal error is <=(K+1)|T|/(sum_a k_a)=O(R/n)=o(1), even for small groups. By Jensen ||sum_p w_p m_p^(-p)||^2<=1-t+o(1). The omitted vector e=sum w_p(m_p-m_p^(-p)) has mutually disjoint ordinary p coordinates, bounded pointwise by w_p on a layer interval of length 1/2. Hence ||e||^2<=sum w_p^2/2<=1/(2k_-)=o(1). Finally sum w_p m_p=(sum_a k_a g_a)/(sum_a k_a) dominates (k_-/k_+)*mean_A g pointwise. Nonnegativity gives

    ||mean_A g||^2<=1-t+O(eps)+o(1). (H)

The full population mean vector is retained rather than replaced by palette Cauchy on one high group.

## Row laws and variance

Choose a finite threshold grid in (0,1/2), avoiding barycentre atoms, of mesh <=eps. For each row-law select the largest grid t with F_t>delta, or zero. As delta decreases, mean selected t approaches E h up to O(eps). For each t>0 partition by multiplicative bins in F_t of ratio <=1+eps with boundaries avoiding atoms. Empirical normalized retained high counts k_a(t)/K converge jointly in law to F_t at fixed continuity thresholds: charge removal, restriction to T and high-cap exceptions lose o(n^2) cell mass, and 1/s is bounded on s>t. Each positive-mass part satisfies (H). For t=0 use the direct pair bound ||mean_A g||^2<=1+(K+1)/b. For zero-limiting-density parts their weighted squared norm <=alpha_A+(K+1)/n, so they vanish. Jensen, n->infinity, delta->0, eps->0 prove GEB.

Refine the finite partition by any finite continuity bins of bounded l and F_s at fixed s>0; (H) is unchanged. For group weights alpha_A and means m_A, the exact identity sum alpha_A||m_A||^2=||m||^2+sum alpha_A||m_A-m||^2 retains between-group variance. At layer t Cauchy on T bounds the latter ordinary variance below by (K^2/|T|)Var(E[F_{t,n}|A]), with F_{t,n}=sum_p f_a(p,t)/K; similarly charge contributes >=(R/|V|)Var(E[l^V_n|A]), where l^V_n=|H_a intersect V|/R. For almost every t>0 bounded normalized counts converge jointly with the fixed partition and charge truncation has vanishing mean error. Fatou on t>=delta gives integrated variance lower bounds. Refine using countably many dense continuity thresholds and charge bins. These coordinates determine (nu,l): tail integrals determine nu away from zero, total mass fixes zero. Conditional expectations converge in L^2 for bounded F_t and l by simple-function approximation. Monotone convergence for variances, then delta down to zero, prove VGEB.

## Actual coverage moment constraints

For t fixed let q=Pr(h<=t), alpha=1-q, m=E nu((t,1/2]), k=ceil(1/t)-1. A70 activated degree-adapted incidence gives second factorial moment >=U^2/alpha^2. The profile N<=k has 1_{N>0}<=N-N(N-1)/k. Averaging, retaining U instead of optimizing away, and using actual-cell min/max yields

    2m+q^2 <= 1+U-U^2/(k alpha^2). (M1)

For alpha=0 use U=0. More generally the A70 rank-one tests yield

    2 sum a_i m_i + sum a_i q_i^2 <= 1+sum c_i alpha_i^2
       +sum_s lambda_s (2r_s V_s-V_s^2/alpha_gate(s)^2), (M2)

where V_s=sum_i v_i^s U_i. Charge-activated tests add w_s Z_gate to V_s. Use tangent V_s^2/alpha^2>=2r'V_s-r'^2 alpha^2 for rational r', followed by scalar cap tangents.

**Truncation caution:** use common nested degree-retained and activity-retained marks at all finitely many thresholds. Do not equate retained U with raw U: high-degree deleted colours can carry nonvanishing squared-degree mass. GEB bounds the right-endpoint layer sum of retained U_i by monotonicity and domination. Palette Cauchy still applies to retained U_i, with E F_t recovered in successive limits: sum d_p^2=O(n^2) at the first positive threshold, so deleting degrees >K_deg R loses O(nK/K_deg) marks, and inactivity loses O(eps nK/t). Restore actual common-cell scores as in A70, shift thresholds from above at atoms. This establishes finite-grid GEB/M1/M2 without assuming convergence of all raw degree moments.

## Quantitative route

Positive branch y=sqrt(beta D): A19 gives ell>=beta[1-(1-v)y], beta<=v, hence Z>=ell^2/v>=beta[1-(1-beta)y]^2, by monotonicity of (1-y+vy)/sqrt(v). For D<=d<8 and y>=2 this is >=(y^2/d)(1-y+y^3/d)^2. Nonpositive branch beta=v: use symmetric reverse theorem and ell^2/v directly. Numerical diagnostic at former near-extremal joint row-law optimizer y=2.175,d=7: mean h~.425 and minimum palette energy~.505, but single-threshold coverage-required U has integral~.527, violating the global budget by ~.01. This is diagnostic only. Next solve joint actual-moment relaxation and check exact rational dual witnesses. The 6.97 coefficient remains the certified author-level numeric checkpoint. No original count increment.
