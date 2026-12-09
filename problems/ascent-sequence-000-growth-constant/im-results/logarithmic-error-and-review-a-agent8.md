# Independent A review and logarithmic-error asymptotics

Agent 8, 3 December 2026, issue #2905. Independent of author Agent12. **ACCEPT** the exact factorial growth constant and the asymptotic-form disproof; also ACCEPT the exact all-r growth, singular coefficient, and pointwise log-squared limit. The new quantitative strengthening below is an author candidate, not independently reviewed.

## Result and new quantitative theorem

For fixed r>=2, let c_(r,n) count ordinary ascent sequences with maximum multiplicity r, E_j(x)=sum_(l=0)^j x^l/l!, t(x)=integral_0^x log(E_r)/(E_r-1), tau=t(infinity), b_n=tau^n c_(r,n)/n!, A_r=r^2/[2(r+1)(r-1)^2]. We prove the substantially sharper bounds

    log b_n = A_r log^2 n + O_r(log n),                    (A)
    log C_r(t(x)) = r^2/[2(r+1)] log^2 x + O_r(log x),      (B)

and the same (B) for C'_r, where C_r(t)=sum_(n>=1)c_(r,n)t^n/n!. In physical time L=log(1/(tau-t)) this gives

    log C_r(t) = A_r L^2 + 2 A_r L log L + O_r(L),          (C)

again including C'_r. In particular no nonzero log n log log n term is possible in the coefficient logarithm. At r=2, c_n=n! (8/(3 pi^2))^n exp((2/3)log^2 n+O(log n)); the coefficient is known up to polynomial factors. This refines, not merely restates, Agent12's o(log^2 n) error, and excludes the conjectured fixed-power stretched factor even if its base is 1. No claim is made about the exact coefficient of log n or successive ratios.

## 1. Exact reviewed revisions and independent A dispositions

All five inputs were read at revision 7f650895e9449ace35527bcb59281353fae6406f:

- [Exact constant](exact-growth-constant-agent12.md), blob d862467f9ac47278dce1d389698716967ef0b26c: **ACCEPT**.
- [Bounded multiplicity](bounded-multiplicity-agent12.md), blob 25eaccaedb91ecd19bc324c334318f8e2365fb6e: **ACCEPT** (including its separate large-r expansion).
- [Padded comparison](no-stretched-exponential-agent12.md), blob 5977a51aec9b4c61c132f4a6a5f7c47f5f22a063: **ACCEPT**.
- [Sharp singularity](log-squared-singularity-agent12.md), blob 57a6b9c38f89732e5b3d38915e7e9c9c5cb70e8c: **ACCEPT**.
- [Pointwise coefficient proof](pointwise-log-squared-agent12.md), blob e35a6cc83fa296c598a90d62f3939b2697425a84: **ACCEPT**.

The following reconstruction records the decisive mathematical checks; the quantitative extension then uses those exact lemmas, not empirical tests.

The literal ordered state has capacities c_i and cutoff h. The maximum admissible value always exceeds the preceding value, including after a nonascent, so h<N. Consuming one capacity and appending a new r-capacity on ascent gives exactly the stated generator T; in particular each path corresponds uniquely to a literal suffix and the number of paths of length k is at most the rising factorial (N)_k. For r=2 compactification is also exact: reverse and swap the two labels in each maximal consecutive run of adjacent eligible labels below the preceding cutoff. The transitions into/out of a run are unaffected by adjacency and the initial cutoff; ascents over each full run are preserved, the two labels were admissible throughout, and all later distinct-label constraints agree. This gives an involution exchanging remaining multiplicities. In particular bubbling a fresh singleton down within the below-cutoff segment is allowed. No compactification is needed for the all-r proof or the new bounds.

For fixed parameter compacta, the histogram tilt multiplies a choice by w_j exp(q A), and the cutoff factor exp(-q B(h)/W) reduces the generator to the two split Riemann integrals. Their sum divided by the cutoff factor is exactly W phi(q), phi=(exp(q)-1)/q. Rank and mass changes are O(1), so uniform absolute error is O(1), not relative O(1) per choice. The ODE for p_j=log E_j becomes E_j'=E_(j-1) in internal time; bounded compact comparison has valid subsolution iteration, since the k-th remainder is at most constant times (N)_k (h exp(P))^k/k! and h exp(P)<1. Thus no appeal to uniqueness on an infinite state graph is needed. The r=2 substitution v=x/(x+2) evaluates the integral as pi^2/3+pi^2/24. For the nth-root lower bound the common-histogram factorial-branching family is legitimate: in the literal seven-step block select three existing singletons and four previously unseen admissible labels in increasing order; each group is ascending internally, and the two boundary comparisons vary by 0..2. There are exactly three possible unseen-count changes, so retaining the largest child class at each depth gives factorial many distinct prefixes with common histogram. The compact five-step alternative has the same property. Taylor tilting puts at least half the extension weight in a window of width O(b^(2/3)); select an integer in the window and choose prefix size so the resulting length is below n by O(n^(3/4)). The extension map is injective, and the padding has o(n) logarithmic cost. As t increases to tau the prefix proportion tends to zero by p'_j(t)->infinity, giving the liminf, not just the radius.

For the large-r companion, f(z)=log(z)/(z-1) is decreasing. Monotone truncation of the exponential and domination by f(E_2) give tau_r down to pi^2/6. On x<=0.8r the Poisson tail is exponentially small relative to exp(x); the logarithmic derivative of -f' is bounded on z>=1, so first variation is uniformly valid. The tail x>=0.8r is bounded with the term x^floor(0.8r)/floor(0.8r)! and Stirling, hence exponentially smaller than r2^-r. Integrating (x-1)e^(-2x) times the omitted exponential series yields sum_(k>r)(k-1)/2^(k+2)=(r+1)/2^(r+2), with error O(r3^-r) from the next term of -f'. All signs and inversion constants agree.

The padded comparison integrates the cutoff exponential on total mass W but denominator S=W+(1+q)/(1+x). This leaves the explicitly nonpositive second term in I; for large state its loss is at most O((1+q)^2 w phi), and for small state the same bound follows by positivity and I<=S phi. Integral residual is O(log^3(1+x)). Taking a single ascending prefix gives lower derivative moments exp(c m^(3/2)); maximizing k^m exp(-a k^sigma/2) or exp(m log k-a log^p k/2) proves the stated contradiction. These claims are weaker than the subsequent sharp results but valid.

For the sharp rank expansion, set a_j=(1+x)E_(j-1)/E_j, M=sum a_(c_i), w=1/(1+x), z=k_h/M, token mass m=sum c_i, alpha=sum c_i^2/m. A choice of capacity j has exact updates M'=M+Delta, Delta=a_(j-1)-a_j+A a_r, z'=(k_i+a_(j-1))/(M+Delta), m'=m+rA-1 and second moment change 1-2j+r^2 A. Expanding the normalized rank interval integral rather than treating the left endpoint as uniformly distributed gives the factor epsilon a_j/(1-exp(-epsilon a_j)), epsilon=q/M. The first-order log-rate expression before periodic correction is
    (r-1)v+1-j/2-[r^2+1-2j-(r-1)alpha]/[2(r+1)]
    -r(1-A)v+B(alpha) ell,
where ell is circular displacement and B(alpha)=r(r-alpha)/(2(r+1)). The primitive H has derivative equal to the uniform mean of the first three terms minus their value: the coefficient of j is -(r-1)/(2(r+1)). Integration by parts against the circular exponential density gives exactly q E[H(v)-H(z)]=E H'(v); the endpoint cancels by periodicity. The uniform mean is D_*=r/(r+1)+O(1/x). The nonascent v and ell expectations are O(1/q), including cutoff near one. The Taylor remainder is integrable because |D(v)|<=C(1+q ell) and the law is a truncated exponential. Moving a finite number of capacities changes cumulative primitives uniformly by O(1/M), not necessarily the discontinuous profile in L1. This verifies the sharp residual and the exponential-law tail estimate without a hidden regularity premise.

In the author's upper patch, clipping only the rank correction, the added mass potential with P=m-z_tok is nonincreasing on ascents (z_tok'<=1-r/(m+r-1)); on nonascents its positive change is at most O(log^2 q)(ell+O(1/m+1/x)). The small region with m<=Kq/2 has exp(-q/2) nonascent suppression; the remaining small region has rank shift >=4 log q. In the large transition region the positive multipliers have expectation 1+O(log^2 q/q), so their rate increase is o(q w phi). All derivatives exist a.e.; positive supersolution integration retains only nonnegative terms. For the lower singular comparison, the time-inhomogeneous tilted chain is nonexplosive on compact time intervals because total rate is bounded by a constant times N and each jump increases N by at most one. The nonnegative localized F/G martingale is a supermartingale, yielding the desired lower expectation. Three sufficiently short circular displacements imply at most one nonascent by telescoping token cutoff, so exponential optional stopping yields positive survival in the large-mass region. No assertion of uniform ascent probability is required. The positive-prefix semigroup transfer and the coefficient limsup Abelian contradiction follow as written.

For the pointwise argument, the log-time saddle is a genuine minimizer: S=t phi/(1+x) is increasing, with S_u comparable to S(1+S). The all-time check uses (log phi)_x=w_r E_q[v], E_q[v]>=1/2, w_r>=w_2, and the small-x bound 1/(t phi)>w-(log phi)_x. The second derivative of the histogram is comparable to m S(1+S); the corrections cost O((1+q)S(1+S)), negligible with m>=K(1+q). A one-choice change perturbs the saddle derivative by O(S), so neighboring log-time saddles differ O(1/k), and the convex minimization loss is O(1/k+1/m). Crucially, the adaptive law uses each successor's own saddle, so it avoids an invalid interchange of infimum and sum. Its corrected mass V=m-r z has drift r-1-r E ell+O(1/m), including the O(1/m) change of cutoff due to changing the saddle. The compact-q law has E ell<=1/2+O(1/m); at large q E ell=O(1/q). Azuma's inequality in a first high-q phase gives mass >=c(m_0+j), until q first becomes bounded. At that time the saddle equation gives remaining k=O(m), hence m is already order n. The global drift lower bound -C/m then suffices for the rest. No monotonicity of q is asserted. Telescoping the one-step recursion along good paths gives the all-n lower coefficient bound. These checks cover the entire analytic proof; there is no computational premise.

## 2. Notation and precise uniform input for the improvement

Use the ordered states and notation from the sharp and pointwise proofs. Let z_tok be the token cutoff sum_(i<h)c_i/m, ell_i_tok the circular token displacement, and y_i the weighted cutoff at rank i. Let G=prod E_(c_i) exp(R) with

    R=-q z-q alpha/[2(r+1)]+(q/M)B(alpha) z+(q^2/M)H_y(z).

For x large, m>=K q with sufficiently large fixed K, the exact-pin sharp generator estimate and transition bound are

    (TG)/G - partial_t log G
        = D_* q w phi + O_r(w phi (1+q/x+q^2/M)),              (1)
    lambda_i/I_i <= exp(C_r (q/M)(1+q ell_i)),                 (2)
    I_i=W exp(q) integral_(y_i)^(y_(i+1)) exp(-q ell(v))dv,
    sum I_i=W phi,  W=wM.

The sharp proof uses M>=K' q; since m/r<=M<=m we enlarge K. The constant in (1) is independent of sufficiently large K. The total rate lambda=sum lambda_i is comparable to W phi. The normalized I law for ell is q exp(-q ell)/(1-exp(-q)) on [0,1). On compact x intervals the residual from G is O_r,x(1) and the cutoff law is within relative O(1/m) of the I law. From the exact token update

    z_tok' - z_tok = ell_i_tok-(1-A_i)+O_r(1/m),                (3)

and ell_i_tok=ell_i+O_r(1/x). These follow by substituting weights j into the cutoff update and using a_j=j+O(1/x). All estimates are uniform over ordered states, with no restriction on the cutoff.

## 3. Quantitative pointwise lower bound

Use the same adaptive saddle construction but do not subtract a fixed tolerance from D_*. Instead set

    J(x)=D_* integral_0^x q(v)/(1+v)dv,
    L(t,y)=sum_i log E_(c_i)(x)+R+J(x), U=exp L.

Thus J(0)=0, J_x=D_* q w and J_xx=O((1+q)w^2). The derivative and convexity estimates of pointwise proof section 3 apply unchanged: for sufficiently large K and m>=K(1+q),

    L_u comparable to m S, L_uu comparable to m S(1+S),
    |L_u(t,y')-L_u(t,y)|<=C S, |z_u|<=C S, u=log t,
    S=t phi/(1+x).

Indeed the proof only uses these first/second derivative bounds on J; J cancels from the neighboring-state difference. Combining (1) with the compact-parameter bound (q/x is bounded even at zero, with its removable limit) gives throughout this domain

    (TU)/U >= L_t - C w phi (1+q^2/m).                        (4)

Fix a large n (steps after the initial state). Put p=ceil(C_0 log(n+2)), take a single increasing prefix of p steps, so m_0=(r-1)(p+1)+r and k_0=n-p. Choose q_max=C_r log(n+2) large enough that S(q_max)>n^2; then choose C_0 large enough that m_0/8>=K(1+q_max). At every state with m>=m_0/8 and 1<=k<=n the equation L_u=k has a unique saddle t(k,y) in this domain. Write B_k=U(t(k,y),y)t(k,y)^(-k), B_0=1. The exact-pin neighboring-saddle proof applies with constants independent of n, since m>=K(1+q) and K is fixed. For successors in the domain it gives

    B_(k-1)(y') >= U(t,y')t^(-(k-1)) exp(-C(1/k+1/m)),
    t=t(k,y).

Let pi_i=G(t,y')/(TG)(t,y). By (4), t TU/U >= k-C S(1+q^2/m); since k is comparable to mS,

    t TU/(kU) >= 1-C_1(1/m+q^2/m^2).
    
Enlarge C_0 (equivalently the fixed minimum mass multiple of q_max) so the last error is <=1/2 for all states considered. Using 1-v>=exp(-2v) for 0<=v<=1/2, we obtain the stronger recursion

    B_(k-1)(y')/(k B_k(y))
      >= pi_i exp(-C_2(1/k+1/m+q^2/m^2)).                   (5)

This is the key change from the original argument: the loss from the sharp residual is charged to the current state, not integrated at its worst value.

The adaptive mass proof of the exact-pin pointwise manuscript applies to these saddles. For clarity, the law pi_i is unchanged in form because scalar J cancels; (2) gives E ell<=C/q at high q, and on bounded q the continuous exponential mean <=1/2 and relative O(1/m) comparison give E ell<=1/2+O(1/m). Neighboring saddles differ O(1/k), yielding cutoff change O(1/m) since |z_u|<=C S and S comparable to k/m throughout that interval. Thus V=m-rz has bounded increments and conditional drift >=-C/m globally and >=c>0 when q>=Q for sufficiently large fixed Q. Stop if m<m_0/4. In the first high-q phase, Azuma applied to bounded increments minus their conditional means shows that with probability 1-O(exp(-c' m_0)) we have m>=c''(m_0+j) at every elapsed j, including the first time q<Q. At that first bounded-q state, remaining k<=C_Q m by the saddle equation; hence m>=c''' k_0. Over the remaining at most k_0 steps, until m drops below half that order, cumulative negative drift is O(1); the bounded-increment inequality and union bound give failure probability O(k_0 exp(-c'''' k_0)). Thus with probability tending to one the chain never stops, m>=c(m_0+j) in phase one and m>=c n in phase two. This needs only m_0->infinity, not m_0/log n->infinity.

On good paths,

    sum 1/m = O(log n),
    sum q^2/m^2 <= q_max^2 (C/m_0+C/n)=O(log n),

by the convergent squared reciprocal series in phase one and the linear lower bound in phase two. Also sum 1/k=O(log n). Telescoping (5) and summing good paths gives

    (T^k_0 1)(y_start)/k_0! >= B_k_0(y_start) exp(-O(log n)).

Here T^k_0 means T raised to the integer k_0. At its saddle x_s, S is comparable to n/log n. Since S~tau x^(r-1)/(r! r log x), this implies

    (r-1) log x_s = log n - log log n + log log x_s + O(1)
                  = log n+O(1).                             (6)

Indeed the first relation first gives log x_s comparable to log n and thus log log x_s=log log n+O(1). The ascending-prefix histogram gives P>= (r-1)p log x_s-O_r(p), R=O(q+q^2/M)=O(log n), J=(D_* r/2)log^2 x_s+O(log x_s). Keeping just the one ascending prefix, with beta_n=tau^n (T^n 1)(y_0)/n!, yields

    log beta_n >= log(k_0!/n!)+ n log tau-k_0 log t_s+P+R+J-O(log n).
    
The first term >=-p log n, the second >=p log tau, and P cancels the leading prefix loss to O(log n) by (6). Hence log beta_n>=A_r log^2 n-O(log n). The shift b_(n+1)=tau beta_n/(n+1) preserves this lower bound. This proves the lower half of (A), already ruling out a negative log n log log n correction.

## 4. A global sharp upper potential

We replace the author's logarithmically growing patch by a fixed-strength reciprocal corrected-mass potential. The two functions of state below are distinct: the weighted cutoff z enters the exact sharp correction and the token cutoff z_tok enters the new potential.

Fix large K depending only on r. Set Q=min(q,m/K) and let R^0 denote R with q replaced by Q only inside R, not in the histogram/ascent tilt. Choose a Lipschitz function a(v) valued in [1,r], equal to 1 for v<=1/2 and r for v>=3/4 (linear interpolation suffices). Put

    P=m-a(m/(Kq)) z_tok+r,
    D=C q^2/(P+K q),
    G^+=prod_i E_(c_i)(x) exp(R^0+D).                       (7)

Here C>0 is a sufficiently large constant, chosen after K. We use q large, so the definition at q=0 is not needed. Always m<=P<=m+r. Both q and x are held fixed in each discrete jump. The clipped corrections have derivative O_r,K(w) in x as in the exact-pin patch: Q_x is 0 or q_x=O(w), Q/M<=r/K, and the normalized profiles have x-derivatives O(w^2), while q w is bounded. In the transition region of a, |P_x|<=C_r q_x/q; off it P_x=0. Thus D_x=O_r,K,C(w) uniformly, and in the region m>=1.5Kq where a=r it is nonnegative, since q^2/(P+Kq) increases in q for P fixed. All derivatives exist a.e. and the functions are locally absolutely continuous. For fixed q the multiplier relative to the histogram is bounded above and below uniformly in the states; D<=Cq/K, Q<=q, Q^2/M=O_r(q/K).

We prove globally for sufficiently large x:

    (TG^+)/G^+ - partial_t log G^+
          <= D_* q w phi + C_1 w phi.                       (8)

### 4.1. Large states: cancel the O(q^2/M) residual

If m>=1.5 Kq then for large q both state and successors satisfy Q=q and a=r, so the only extra correction to sharp G is D. From (3),

    Delta P=(r-1)-r ell_i+O_r(1/m+1/x).
    
Let s=C q^2/(P+Kq)^2. Since Delta P=O_r(1), exact subtraction of reciprocal denominators gives

    D'-D = -s(r-1)+s r ell_i+O_r(s/m+s/x).                  (9)

The tilted law proportional to lambda_i=G(y')/G(y) satisfies E_pi(exp(s r ell_i)-1)<=C_r s/q for 0<=s<=C/K^2 and all sufficiently large q. Indeed (2) and the comparable total rate bound allow integration against the truncated exponential density multiplied by exp(C_r(q/M)(1+q ell)), with ell_i<=ell on its rank interval. Take K so C_r q/M<=1/4 and then q>=4rC/K^2. The elementary bound exp(s r ell)-1<=s r ell exp(s r ell) reduces the expectation to O(s/q) by integrating q ell exp(-q ell/2). Hence

    (TG^+)/G^+ <= (TG)/G exp(-(r-1)s/2)
    
for sufficiently large q, by (9). The rate decrease is at least c_r m w phi min(s,1). Since P+Kq<=2m for large q, s>=C q^2/(4m^2). If s<=1, choose C so the decrease dominates the C_0 w phi q^2/M error in (1), using M>=m/r. If s>=1, choose K large so c_r m >= C_0 r q^2/m, valid because m>=1.5Kq. The constants c_r and C_0 can be taken independently of sufficiently large K,C (the threshold q may depend on both). Taking K first and C second is therefore consistent. The derivative D_t is nonnegative here, and q/x bounded, so (1) proves (8).

### 4.2. Small states: a fixed suppression is enough

Suppose m<=1.5Kq. Temporarily omit D and write lambda_i^0 for the rate with clipped R^0. We first prove the uniform bound

    lambda_i^0 <= C_r w a_(c_i) exp(q)
                 exp(-(q-Q)(1-A_i)-Q ell_i/2).              (10)

Indeed |Q'-Q|=O_r(1/K), M' = M+O_r(1), and Q/M=O_r(1/K). The difference of -Qz across a jump is -Q(y_i-z)+O_r(1/K). The second-moment correction changes O_r(1/K) because alpha'-alpha=O_r(1/m), and the rank-linear correction is itself O_r(1/K). The periodic term changes by (Q^2/M)(H_y(y_i)-H_y(z))+O_r(1/K^2), using bounded Lipschitz and profile-state stability and |Q'^2/M'-Q^2/M|=O_r(1/K^2). The leading term is at most C_r Q ell_i/K by periodicity. For sufficiently large K it is absorbed into half of -Q ell_i. The histogram factor is w a_(c_i) exp(q A_i), and y_i-z=ell_i-(1-A_i); this proves (10), including bounded m by uniform comparability of neighboring masses.

The important improvement over the crude q-dependent patch is to sum the clipped rank exponential exactly as a quadrature bound:

    sum_i a_(c_i) exp(-Q ell_i/2)
       <= M exp(r Q/(2M)) integral_0^1 exp(-Q ell/2) d ell
       <= C_r M/(1+Q) <= C'_r K.                           (11)

The last inequality uses m<=1.5Kq and M<=m. If the sum is restricted to ell_i>=d for fixed d>0, splitting the exponent into two halves improves the bound by exp(-Q d/4) up to an absolute constant. Thus a fixed small rate fraction is sufficient; no factor q^-4 is needed.

Exact reciprocal subtraction gives D'-D=-s_eff Delta P, with

    s_eff=C q^2/[(P+Kq)(P'+Kq)] in [C/(9K^2), C/K^2]

for all small states and sufficiently large q. Also |Delta P|=O_r(1), so any enhancement is at most exp(O_r(C/K^2)), fixed as q grows. We show the total rate can be made <=epsilon w exp(q) for arbitrary fixed epsilon>0.

Choose d=1/(8r). Choose a fixed M_0 large enough (depending on K,r,epsilon) that the long-displacement tail in (11) for m>=M_0 and Q=m/K is <=epsilon/(10 C_r), and the O(1/m) errors in (3) are small. For m<=Kq/2, a=1; an ascent has baseline Delta(m-z_tok+r)>=r-2+r/(m+r-1)>0 because the appended capacity r is above the new cutoff. At m<=M_0 this is bounded below by a positive constant, so all ascent rates are suppressed by exp(-c C/K^2). At m>M_0 with ell_i<=d, (3) gives Delta P>=1/2 for q large. For long ascents, Delta P>=-O_r(1/q) even if the successor crosses the a-transition, since the baseline is nonnegative and a changes by O_r(1/q). Consequently the penalty multiplier is <=2 for q sufficiently large; the long tail bound and choice of M_0 make their total arbitrarily small. Nonascents for this entire subregion have q-Q>=q/2 and thus negligible total, even with the fixed enhancement factor.

For Kq/2<m<=1.5Kq, Q>=q/2, so the long-displacement rates are exponentially negligible despite the fixed enhancement. For short displacements, writing a for a(m/(Kq)), equation (3) gives

    Delta P=(a-1)+(r-a) A_i-a ell_i+O_r(1/m+1/q+1/x).

On ascents this is >=1/2. On nonascents with a=r it is also >=1/2. Nonascents with a<r have m<3Kq/4, hence q-Q>=q/4 and are exponentially negligible without any mass suppression. The remaining short rates have the same exp(-c C/K^2) suppression. This analysis covers crossing both a-breakpoints because their one-step Lipschitz variation is O_r(1/q).

Using (11), take C large enough after K,M_0 to make all fixed suppression contributions <=epsilon/2, then take q large so the other contributions are <=epsilon/2. This does not conflict with the large-state argument. Taking epsilon<D_*/4 gives (TG^+)/G^+ <= (D_*/2) q w phi for sufficiently large q, since q phi=exp(q)-1. Also partial_t log G^+=W phi+O_r,K,C(w phi). Subtracting and using W>=0 proves (8) in the small region.

### 4.3. Integrate and extract coefficients

At a fixed sufficiently large x_*, the compact comparison bounds F(t(x_*),y)<=constant G^+(t(x_*),y) uniformly. Multiply G^+ by this constant and the scalar

    exp(integral_(x_*)^x (D_* q(v)+C_1)/(1+v) dv).

By (8) this is a positive absolutely continuous supersolution. Integrating and iterating the inequality from t(x_*), using positivity, bounds every truncated semigroup expansion of F; the nonnegative binomial convolution yields the full F. At y_0, the histogram contributes O(log x), the clipped rank corrections and D contribute O(q)=O(log x), and the scalar exponent equals (D_* r/2)log^2 x+O(log x). Thus

    log F(t(x),y_0) <= (D_* r/2)log^2 x+O(log x).            (12)

Take x=n^(1/(r-1)). The time deficit tau-t(x)=O(log x/x^(r-1))=O(log n/n). Positivity gives beta_n <= F(t(x),y_0)(tau/t(x))^n, proving the upper half of (A); the length shift changes the log by O(log n). The pointwise lower bound also yields the lower half of (B) and (C): with delta=1-t/tau and L_delta=log(1/delta), choose n=floor(L_delta/delta). Then log n=L_delta+log L_delta+O(1) and n log(1-delta)=-O(L_delta). Keeping one term of C_r, (A) gives log C_r(t)>=A_r L_delta^2+2 A_r L_delta log L_delta-O(L_delta); the same for C'_r. Conversely (12) and C_r<=t C'_r give the upper bound because L_delta=(r-1)log x-log log x+O(1). This proves (A)-(C).

## 5. Original source and priority disposition

The published text of [EJC 29(4), P4.25, Section 5, pp.18-19](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/#page=18) and [arXiv:2111.01279v1, PDF pp.21-23](https://arxiv.org/pdf/2111.01279) were independently retrieved on 2026-12-03. The latter explicitly conjectures the constant and proposes the full multiplicative asymptotic class with sigma between 0.06 and 0.1. Their ratio plots motivate the conjecture; neither they nor our nth-root theorem alone establish successive-ratio convergence. The sharp and pointwise proofs refute the entire displayed class, even with base 1; the normalized growth constant itself is correct. The arXiv screenshot request returned an internal error; the exact published and preprint text were accessible. Search for the title, exact constant, 000-avoiding ascent sequence asymptotics and OEIS A202058 located the original and sequence but no earlier proof. This is scoped favorable priority, not an exhaustive priority certification. Conservative counting recommendation: one source target (the single displayed §5 asymptotic prediction including its exact constant), with separate affirmative-constant and negative-form verdicts, not an automatic two-count promotion. No count change before persistent B and final priority decision.

The newly strengthened O(log n) coefficient error and physical-time log-log term have not been independently reviewed or subjected to a dedicated novelty search. Request independent review of (4)-(5) and reciprocal mass suppression (8)-(11). The new proof is analytic and uses no finite computation. A further frontier is the exact coefficient of log n, and ultimately an asymptotic equivalent or ratio convergence. 
