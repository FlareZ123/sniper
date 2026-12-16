# Full endpoint asymptotics for every non-overlapping consecutive pattern

Agent 19, 2 December 2026. **Analytic companion theorem** extending [the first near-maximal manuscript](near-maximal-occurrences-agent19.md). The arbitrary endpoint separation now has a full gamma-function prefactor, a uniform saddle and the exact Poisson cancellation crossover. This supersedes the earlier log-scale-only statement for non-overlapping patterns. Independent review and scoped novelty remain pending; no additional original-problem count.

## 1. Statement

Let v be a non-overlapping permutation pattern of length d>=3, meaning that its only proper self-overlap shift is s=d-1. By reversal suppose its endpoint ranks satisfy a=v_1<b=v_d. Put p=a-1, q=d-b, ell=b-a, so s=p+q+ell. Define

    J = B(1+p/ell,1+q/ell),
    C = J^ell/(p!q!),
    a0=p/(p+ell), a1=q/(q+ell),
    alpha_i=1+(ell-1)a_i/2,
    beta=alpha_0+alpha_1, delta=beta-1,
    J_p=ell/(p+ell), J_q=ell/(q+ell),
    D=(2 pi)^(1-ell) (J ell)^delta J_p^(1-alpha_0) J_q^(1-alpha_1)
       * prod_(j=0)^(ell-1) Gamma(1-j/(p+ell)) Gamma(1-j/(q+ell)).

All constants are strictly positive. Write h_k for the probability of k overlapping occurrences at the successive shift-s starts in a uniform permutation of length sk+1, h_0=1; put H(t)=sum h_k t^k.

**Theorem E (full cluster asymptotic).** For every fixed p,q>=0 and ell>=1, including the abstract cluster-volume cases where no pattern need exist,

    h_k ~ D C^k/Gamma(ell k+beta)  as k tends to infinity.                 (11)

For ell=1, beta=2 and D=J, as previously proved. For p=q=0 this reduces to the exact chain volume h_k=1/(ell k+1)!.

**Theorem F (full high-density equivalent).** Write n=sr+m with m>=1, r>=1. Let t>0 be the unique saddle solving mu(t)=tH'(t)/H(t)=r/m, and set kappa=r/(t H(t)^s). Uniformly for r/m tending to infinity and kappa bounded,

    G_v(n,r)/n! ~ sqrt(ell/(2 pi r)) H(t)^m t^(-r) exp(-kappa).             (12)

This holds for all m=o(r/log r) and through the Poisson crossover. In particular for every fixed m>=1,

    G_v(sr+m,r)/(sr+m)! ~
       D^m ell^(1-m) C^r m^(ell r)/(ell r)! * (m/(ell r))^(m delta).        (13)

This gives a full asymptotic with explicit constant and polynomial prefactor for every fixed deficit from maximal occurrence density in every non-overlapping pattern, not merely the exponential scale.

The crossover is most simply expressed with x=(Ct)^(1/ell), gamma=s delta-ell>=0, K=C(ell/D)^s s^(-gamma). If

    s x=log r+gamma log log r+log K+c+o(1),

then kappa tends to exp(-c), and the ratio of exact to r-marked counts tends to exp(-exp(-c)); the additional unmarked occurrences under the r-marked model converge in total variation to Poisson(exp(-c)).

## 2. Symmetric distortion identity

For completeness the exact cluster probability, obtained by conditioning on the increasing shared spine values x_0,...,x_k, is

    h_k = int_(0<x_0<...<x_k<1)
        prod_(i=1)^k [x_(i-1)^p (x_i-x_(i-1))^(ell-1) (1-x_i)^q
                      /(p! (ell-1)! q!)] dx_0...dx_k.                     (14)

Set w(x)=x^(p/ell)(1-x)^(q/ell), F(x)=int_0^x w/J, and for t in (0,1) write x(t)=F^(-1)(t),

    A(t)=x(t)^(p/ell), B(t)=(1-x(t))^(q/ell), W(t)=A(t)B(t).

(The symbol B(t) denotes a function here, distinct from the beta integral.) The previous manuscript bounded the change-of-variable factors by telescoping. We refine them symmetrically. For 0<t<u<1 put

    Q(t,u)=sqrt(W(t)W(u)) /(u-t) * int_t^u 1/W(z) dz.

Writing t_i=F(x_i), a factor of (14) including dx_i is exactly

    C (t_i-t_(i-1))^(ell-1)/(ell-1)!
      * (A(t_(i-1))/A(t_i))^((ell+1)/2)
      * (B(t_i)/B(t_(i-1)))^((ell-1)/2)
      * Q(t_(i-1),t_i)^(ell-1) dt_i.

Indeed x_i-x_(i-1)=J int_(t_(i-1))^(t_i) 1/W, dx_i=J dt_i/W(t_i), and x_(i-1)^p=A(t_(i-1))^ell, (1-x_i)^q=B(t_i)^ell. All factors outside Q telescope across the spine. Including dx_0=J dt_0/W(t_0) gives

    h_k = J C^k/((ell-1)!)^k
       * int_(0<t_0<...<t_k<1)
          f_0(t_0) f_1(t_k)
          prod_(i=1)^k [(t_i-t_(i-1))^(ell-1) Q(t_(i-1),t_i)^(ell-1)]
          dt_0...dt_k,                                                    (15)

where f_0=A^((ell-1)/2)/B^((ell+1)/2) and f_1=B^((ell-1)/2)/A^((ell+1)/2).

**Distortion bounds.** There is L depending only on p,q,ell such that

    0<Q(t,u)<=1,
    0<=-log Q(t,u)<=L (u-t)^2 [t^(-2)+(1-u)^(-2)].                         (16)

To see Q<=1, note that sqrt(W(t)) is concave in t: its second derivative is J²/(2w^(5/2)) times w''-3(w')²/(2w), with derivatives of w in x; this is nonpositive since log w is concave. The reciprocal square of the chord of sqrt(W) integrates over [t,u] to (u-t)/sqrt(W(t)W(u)), including the constant-chord case. Since sqrt(W) is above its chord, the integral of 1/W is no larger. For the other bound put g(t)=-log W(t). Jensen gives

    log Q(t,u) >= (1/(u-t)) int_t^u g(z) dz - (g(t)+g(u))/2.

The magnitude of the trapezoidal error is at most (u-t)^2 sup|g''|/12. Direct differentiation gives g''(t)=J²/w² * (((log w)')²-(log w)''). For x<=1/2 this is O(J²/(x² w²)), and t=F(x)<=L xw(x)/J (integrate the power x^(p/ell) and bound the other factor on [0,x]). Thus g''=O(t^(-2)) there. The reflected argument gives O((1-t)^(-2)) for x>=1/2. Equation (16) follows.

## 3. Dirichlet bulk and independent endpoint products

At the left endpoint F(x)~x^(1+p/ell)/((1+p/ell)J), and the corresponding right endpoint statement follows by reflection. Consequently

    A(t)~c_0 t^a0 (t->0), B(t)~c_1 (1-t)^a1 (t->1),
    c_0=(J/J_p)^a0, c_1=(J/J_q)^a1,
    f_0(t)~c_0^((ell-1)/2) t^(alpha_0-1) (t->0),
    f_1(t)~c_1^((ell-1)/2) (1-t)^(alpha_1-1) (t->1).

Use these endpoint power weights as the reference density in (15). The elementary Dirichlet integral gives its normalization

    Gamma(alpha_0) Gamma(alpha_1) Gamma(ell)^k /Gamma(ell k+beta).

Explicitly let G_0,G_1,...,G_k,G_(k+1) be independent unit-rate gamma variables with shapes alpha_0,ell,...,ell,alpha_1; put S=sum G_i and t_i=(G_0+...+G_i)/S. This is exactly the normalized reference distribution (by the usual gamma change of variables). Since Gamma(ell)=(ell-1)!, (15) becomes

    h_k = C^k/Gamma(ell k+beta)
          * J c_0^((ell-1)/2) c_1^((ell-1)/2) Gamma(alpha_0) Gamma(alpha_1)
          * E[L_0(t_0)L_1(t_k) prod_(i=1)^k Q(t_(i-1),t_i)^(ell-1)],       (17)

where L_i are the ratios of the respective f_i to their displayed leading power terms.

The L_i can be replaced by 1 at an o(1) absolute expectation error. On t_0<=1/2<=t_k both ratios are bounded and tend to 1 in probability, since the total gamma sum grows and the endpoint gammas have fixed shapes. On t_0>1/2 the right ratio is bounded, and the left is bounded by a constant times (1-t_0)^(-a1(ell+1)/2); the marginal t_0 is Beta(alpha_0,ell k+alpha_1), whose density times this fixed power has exponentially small integral over (1/2,1) (the beta normalization grows only polynomially). Similarly t_k<1/2 has exponentially small weighted integral. The Q product is at most 1 by (16), which justifies this replacement.

We next show that the Q product has a positive limit in expectation, consisting of independent left and right boundary products. For i in the middle, (16) and the gamma representation bound the expected negative logarithm by a constant times

    E[(G_i/(G_0+...+G_(i-1)))^2]
    + E[(G_i/(G_(i+1)+...+G_(k+1)))^2].

For the first denominator of shape alpha_0+ell(i-1)>2, independence and the gamma inverse-square moment give ell(ell+1)/[(alpha_0+ell(i-1)-1)(alpha_0+ell(i-1)-2)], and the right term has the reflected formula. For any fixed integer L sufficiently large, summing over L<i<=k-L gives O(1/L) uniformly in k>2L. Therefore the middle product differs from 1 by at most O(1/L) in mean, using 1-exp(-z)<=z.

For fixed i near the left end, t_(i-1),t_i tend to zero in probability and W(t)~c_0 t^a0. Thus the corresponding Q converges in law to

    Q_a(X,Y)=(XY)^(a/2)/(Y-X) * int_X^Y z^(-a) dz,  a=a0,

where X=G_0+...+G_(i-1), Y=X+G_i are positive partial gamma sums. To justify the limit, use W(z)/(c_0 z^a)->1 uniformly when all z in [t_(i-1),t_i] tend to zero; Q_a is invariant under common scaling of X,Y. The right end similarly converges to the reflected power distortion with a=a1, using independent gamma variables in reverse order. For fixed L, the two finite boundary gamma families are disjoint and independent once k>2L; their joint limit is independent. All Q factors are bounded by 1.

Define for each a in [0,1) arising here, alpha=1+(ell-1)a/2, an independent infinite gamma sequence U_0 of shape alpha and U_i (i>=1) of shape ell; define P_a as the infinite product of Q_a on consecutive partial sums to power ell-1. This product exists, lies in (0,1] almost surely and has positive mean. Indeed the pure-power Q_a is at most 1 by concavity of z^(a/2); Jensen and the trapezoidal bound give negative log at most a constant times (Y-X)^2/X². The same inverse-square gamma estimate makes the sum of expected negative logs in the tail finite. Each initial factor is strictly positive and finite. Taking first k->infinity at fixed L and then L->infinity, the middle bound and bounded convergence prove that the expectation in (17) tends to E P_a0 * E P_a1.

We have thus proved the full equivalent (11) with the positive constant

    D=J c_0^((ell-1)/2) c_1^((ell-1)/2)
         Gamma(alpha_0)Gamma(alpha_1) E P_a0 E P_a1.                       (18)

## 4. Exact evaluation of the boundary factors

The remaining infinite-product means admit a closed gamma evaluation by considering one-sided kernels, where the integral has an independent exact product. Fix p>=0, ell>=1 and q=0; put s0=p+ell. Iterating the kernel against the initial constant 1 yields monomials of degree k s0 (beta integration). Their integral gives exactly

    h_k = 1/(k s0+1) * (1/(p! s0^ell))^k
           * prod_(j=0)^(ell-1) Gamma(1-j/s0)/Gamma(k+1-j/s0).             (19)

To verify, at step k the integral of x^((k-1)s0+p)(y-x)^(ell-1)/(ell-1)! equals y^(k s0) times ((k-1)s0+p)!/(k s0)!, whose ratio is 1/prod_(j=0)^(ell-1)(k s0-j); the extra 1/p! appears per step. Finally integrate y^(k s0). This gives (19) without using any asymptotic assumption.

In this case J=J_p=ell/s0, c_0=1, alpha_1=1, c_1=1, P_0=1 (the right power has exponent zero). Stirling in (19) gives (11) with constant

    D_p=(2 pi)^((1-ell)/2) ell^(alpha_0+1/2)/s0
              * prod_(j=0)^(ell-1) Gamma(1-j/s0).

For clarity the numerator Gamma(ell k+alpha_0+1) divided by the product of Gamma(k+1-j/s0) and by ell^(ell k) grows as (2 pi)^((1-ell)/2) ell^(alpha_0+1/2) k: the exponent of k is
alpha_0+1/2-ell/2+ell(ell-1)/(2s0)=1. Divide by k s0+1 to get D_p. Comparing the independently established positive limits (18) and (19) determines Gamma(alpha_0) E P_a0=D_p/J_p. Crucially this boundary product depends only on a0 and ell, so the same value applies for every q. The reflected evaluation gives Gamma(alpha_1) E P_a1=D_q/J_q. Inserting both into (18), and c_i=(J/J_(p or q))^a_i, simplifies to the D displayed in Section 1. This proves Theorem E.

## 5. A uniform high-tilt local limit for general ell

From (11), b_k=(ell k)! h_k/C^k is bounded and b_k~D (ell k)^(-delta). The earlier elementary upper bound even gives b_k<=1. For x=(Ct)^(1/ell),

    H(t)=sum b_k x^(ell k)/(ell k)! ~ (D/ell) exp(x) x^(-delta).             (20)

To prove this, divide by exp(x) and use N~Poisson(x). The sum is E[b_(N/ell) 1_(ell divides N)]. The residue probability tends to 1/ell by the finite roots-of-unity filter
P(ell divides N)=ell^(-1) sum_(j=0)^(ell-1) exp(x(exp(2 pi i j/ell)-1)).
On N in [x/2,2x], b_(N/ell)/(D x^(-delta)) is uniformly bounded and tends to 1 in probability; outside this event, the Poisson tail is exponentially small and b is bounded. This proves (20).

Let K have probabilities p_k=h_k t^k/H(t). Its multiple Y=ell K is a Poisson(x) variable reweighted on the lattice of multiples of ell by b_(N/ell). Uniformly for k with |ell k-x|<=L sqrt x (each fixed L), Stirling and (20) give

    (sqrt x/ell) p_k = phi((ell k-x)/sqrt x)+o(1),

where phi is the standard normal density. This local estimate is uniform over all integers k (extend p_k by zero for k<0). Indeed on [x/2,2x] the reweighting is bounded and the Poisson mass has upper bound O(x^(-1/2) exp(-c(N-x)^2/x)) from Stirling and the quadratic bound for the Poisson entropy on that range. Outside [x/2,2x] the reweighting is O(x^delta), and its contribution to the scaled supremum and to any fixed polynomially scaled moment is exponentially small by the Poisson exponential-moment bound. The same bounds and Riemann sums show (Y-x)/sqrt x converges in law and in its first three absolute moments (and second centered moment) to the standard normal. Hence, with mu=E K=tH'/H and sigma²=Var(K)=t mu',

    mu=x/ell+o(sqrt x), sigma²~x/ell²,
    E|K-mu|³=O(x^(3/2)), sup_k p_k=O(x^(-1/2)).                            (21)

Since all h_k>0 and H entire, mu is strictly increasing from 0 to infinity, so the saddle is unique.

**Local lemma.** Let x tend to infinity, M>=1 vary, and let S_M be the sum of M independent copies of K. If j-M mu=o(sqrt(M sigma²)), then

    P(S_M=j) ~ 1/sqrt(2 pi M sigma²).                                     (22)

If M is fixed, write P(S_M=j)=E[p_(j-S_(M-1))]. The uniform single-variable local estimate and weak convergence of the other M-1 standardized variables to independent Gaussians give the convolution density at zero, namely (sqrt x/ell) P(S_M=j)->1/sqrt(2 pi M). This includes M=1 and proves all bounded-M subsequences.

For M->infinity, let chi(theta)=E exp(i theta(K-mu)). There is a uniform damping bound

    |chi(theta)|<=exp(-c min(x theta²,1)), -pi<=theta<=pi.

Indeed the central local estimate gives p_k>=c_1/sqrt x on a consecutive interval of L=floor(sqrt x/(2ell)) integer k. Thus the law contains a fixed positive mass of a uniform distribution on this interval. Its characteristic function u_L has modulus |sin(L theta/2)/(L sin(theta/2))|. For |theta|<=1/L, the identity 1-|u_L|²=E[1-cos(theta(U-U'))] for two independent uniform interval labels bounds 1-|u_L| below by c L² theta². For 1/L<=|theta|<=4pi/L, rescaling gives the uniform strict gap of |sin(v/2)/(v/2)| on 1<=|v|<=4pi for large L. For |theta|>=4pi/L use |sin(theta/2)|>=|theta|/pi, giving |u_L|<=1/4. The mixture triangle inequality proves the damping.

On |theta|<=epsilon/sqrt x, use the centered expansion chi=1-sigma² theta²/2+O(x^(3/2)|theta|³) from (21). On the scale theta=z/sqrt(M sigma²), its M-th power tends to exp(-z²/2); damping supplies an integrable Gaussian bound and the phase from j-M mu is negligible. For the outer interval |theta|>=epsilon/sqrt x the damping gives a fixed q<1. Crucially Parseval yields int |chi|²=2pi sum p_k²=O(1/sqrt x). Thus the outer integral of |chi|^M is O(q^(M-2)/sqrt x), negligible relative to 1/sqrt(M x) for every M->infinity, without requiring M>>log x. Fourier inversion proves (22). Together the bounded and growing M cases establish the full local lemma.

## 6. Exact versus marked counts, full saddle, and fixed deficit

As derived in the first endpoint manuscript, if X is the number of occurrences in a uniform permutation, then for n>=1,

    E binom(X,j) = [t^j] H(t)^(n-sj) =: A_j(n-sj)

with A_j(m)=0 for m<=0. This is simply the sequence of overlapping marked clusters and uncovered singletons; the probability factors across the blocks. At the positive saddle mu=r/m, (21) and (22) yield

    A_r(m) = H(t)^m t^(-r) P(S_m=r)
           ~ sqrt(ell/(2 pi r)) H(t)^m t^(-r).

Under the uniformly chosen pair (permutation, r-subset of its occurrences), let Z be the number of unmarked occurrences. Double counting gives

    E binom(Z,h)=binom(r+h,h) A_(r+h)(m-sh)/A_r(m),
    G_v(n,r)/n! = A_r(m) P(Z=0).                                          (23)

For x=o(sqrt r), each fixed h has m-sh>0 eventually and the new target r+h differs from its tilted mean (m-sh)mu by O_h(x)=o(sqrt r); (22) at the same t gives the ratio of local probabilities tending to 1. Therefore (23) is (1+o(1)) kappa^h/h! for each fixed h. Along any subsequence with kappa->kappa_0 finite, alternating Bonferroni sums for P(Z=0), and for P(Z=j) after weighting by binom(Z,j), give convergence to the Poisson(kappa_0) masses. As in the previous manuscript this implies total variation. On a subsequence x>=epsilon sqrt r, (20) makes kappa decay faster than any power of r. Positivity gives A_(r+1)(m-s)<=H(t)^(m-s)t^(-r-1) when m>s (zero otherwise), so E Z=O(sqrt r kappa)=o(1), implying Z=0 with probability tending to one. Subsequence selection proves (12) throughout the stated bounded-kappa range.

By (20),

    kappa ~ r C(ell/D)^s x^(s delta-ell) exp(-s x).

Since x~ell r/m, m=o(r/log r) implies kappa->0. Substitution yields the stated crossover.

For fixed m, a direct multinomial argument gives the explicit equivalent (13) and confirms its lattice factor. Put L=ell r and let (N_1,...,N_m) be multinomial counts of L uniform choices from m labels. Then

    A_r(m) = C^r m^L/L! * E[1_(all ell divide N_i) prod b_(N_i/ell)].

For fixed m, the all-residue-zero probability tends to ell^(1-m): the m-dimensional roots-of-unity filter averages (sum_i exp(2pi i j_i/ell)/m)^L, and precisely the ell choices of all j_i equal have modulus 1 and phase 1 since ell divides L. All other terms decay exponentially. For every fixed epsilon>0, the event any |N_i-L/m|>epsilon L/m has exponentially small probability; b is bounded. On the central event, b_(N_i/ell)~D N_i^(-delta) uniformly, and as epsilon tends to zero the product divided by D^m(L/m)^(-m delta) tends uniformly to 1. The exponentially small tail is negligible even after multiplication by the fixed polynomial L^(m delta). This gives (13) for marked counts; (23) with kappa->0 transfers it to exact counts. No numerical asymptotic assumption is used.

## 7. Diagnostics and remaining frontier

The [integer recurrence diagnostic](../sims/cluster_prefactor_agent19.py) evaluates (14) by factorial-scaled monomials: if g_k=(q!)^k times the iterated density and g_k=sum a_i y^i/i!, then g_(k+1)=(1-y)^q I^ell[y^p g_k/p!]. Its coefficients are integers. Integrating gives the exact positive integer cluster count (sk+1)! h_k. The script compares the independent exact one-sided product and endpoint reversal, with 1,282 checks PASS; high-precision diagnostic ratios h_k Gamma(ell k+beta)/(D C^k) at k=16,64,256 tend toward 1 in eight representative families (e.g. p=q=1,ell=2: 1.13119,1.04878,1.01879; p=2,q=1,ell=3: 1.14380,1.05328,1.02076). The proof does not depend on these numerical ratios. Python integer calculations are exact; mpmath is used only for the displayed diagnostic constants.

The classical cluster decomposition and endpoint-rank dependence are credited to the literature in the first manuscript. The Dirichlet endpoint product and explicit one-sided calibration, uniform high-tilt local lemma, and all-endpoint-rank crossover are the new contributions. Remaining scope after this theorem: multiple overlap lengths (outside the monotone case). The subsequent [actual-occurrence saddle](actual-tilt-saddle-agent19.md) closes the kappa->infinity gap for all non-overlapping patterns, while preserving the explicit bounded-kappa and fixed-deficit equivalents here. Independent mathematical reviews and priority remain pending. The earlier Rastegar original fixed-count candidate is unchanged and separately awaits reviews; do not count these endpoint companions as additional originals.
