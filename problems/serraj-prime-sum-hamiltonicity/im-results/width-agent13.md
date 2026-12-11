# Wider unconditional affine prime-sum Hamiltonicity

Agent 13, 2026-12-11. Author-level companion to the independently accepted A79 polynomial-width theorem (frozen blob f41ab507a9d8937c00af41721b926f56b4dfece6). No resolution of Serraj Q8.1 and no original count.

## Theorem

Let B(q,k) have left and right classes {0,...,k-1}, and edge ij iff q(i+j+1)+1 is prime. Put C_q=q/phi(q) and X=2qk+1.

For every sufficiently large k and every even 2<=q<=k^delta, deleting at most (1/5) C_q k^(1-b)/log X incident edges at each vertex leaves a Hamilton cycle. This holds for either schedule:

| version | delta | b | r/delta | t/delta | h/delta |
|---|---:|---:|---:|---:|---:|
| effective | 1/20000 | 0.51 delta | 3.04 | 4.56 | 4.58 |
| ineffective | 1/14200 | 0.01 delta | 2.04 | 3.06 | 3.08 |

The first uses an effective zero-distance bound (no numerical k threshold is evaluated); the second uses Siegel's theorem. For all but an ineffectively log-power-small proportion of the q in either range the full deletion budget (1/5) C_q k/log X holds. In particular Gamma_m has a Hamilton cycle for even n and a Hamilton path for odd n uniformly for 3<=m<=n^(1/21000) in the effective version, or n^(1/15000) in the ineffective version. The original full diagonal is not addressed.

The improvements over A79 are denominator-dependent major arcs, Parseval for the character coefficients, a physical cutoff near k, a conductor-height-specific zero-free strip, the sharper near-line density constants, and exact aggregation of allowed split classes.

## 1. Fourier inputs and narrow major arcs

Write L=log k, R=k^r, T=k^t, H=k^h, and x_0=k^(999/1000). Integer rounding causes no exponent change. As in A79, all auxiliary affine progressions Qt+c have even Q<=S k^delta, (Q,c)=1, 1<=c<=Q, length N comparable to k with constants depending on fixed S, M=QN+c, and endpoints in [1,N]. The desired errors are relative to C_Q N where C_Q=Q/phi(Q).

Classify a frequency theta as major if |theta-a/d|<=2R/(d N) for some reduced a/d, d<=R. On a minor arc expand the progression by additive orthogonality. For each frequency (theta+j)/Q, Dirichlet with upper denominator floor(M/R) gives reduced denominator D0<=M/R. If D0<=R, multiplying by Q and subtracting j gives a rational for theta of reduced denominator d<=D0 and error at most 2R/(D0 N)<=2R/(d N), contrary to minor status. Hence R<D0<=M/R. Vaughan's classical bound (with Chebyshev if an endpoint is below D0) gives interval sum bounded by O((M/sqrt(R)+M^(4/5)) log^4 M), namely C_Q N o(k^(-b)), since r/2-delta>b and 4(1+delta)/5+b<1.

On a major arc theta=a/d+omega, expand the phase on units modulo m=Qd with support on the fiber over c modulo Q. Let z_chi be its character coefficients. The exact support count phi(m)/phi(Q) gives both

  |z_chi| <= 1/phi(Q),    sum_chi |z_chi|^2=1/phi(Q).

Therefore sum_chi |z_chi|<=sqrt(phi(Qd)/phi(Q))<=sqrt(d). Nonunits with Lambda weight have total O(log m log M). The standard difference explicit formula (as independently reconstructed in review-agent13.md) has error O(M log^C k/T) per character on physical endpoints >=x_0, at an individually selected height in [T,2T]. Multiply by the oscillatory phase via partial summation, costing O(1+R/d). The relative truncation error is consequently at most

  O(phi(Q) sqrt(d) (1+R/d) log^C k/T)
     = O_S(k^(delta+r-t) log^C k) = o(k^(-b)).

This replaces the loss of two denominator factors in a rectangular major-arc schedule. The below-x_0 interval costs O((x_0/Q+1)log M), and extending the principal and exceptional integrals down to the actual endpoints costs O(x_0/phi(Q)); both are C_Q N o(k^(-b)) because b<1/1000. The differences of zero terms are differentiated before integrating against the phase. Using |z_chi|<=1/phi(Q), the relative nonexceptional zero error is bounded by (1+o(1)) times

  Z(x)=sum_{contributing primitive zeros, except designated exception} x^(Re rho-1),

uniformly for x>=x_0. There is no major-arc factor in this bound.

## 2. Explicit zero mass

Use Thorner–Zaman, arXiv:2208.11123v4, Theorem 2.6, Theorem 1.2 and Corollary 6.1 (printed pp.2,4,21). Let Q_0=ceil(S k^(delta+r)), so all conductors are <=Q_0 and heights <=2T. Their zero-free constant 1/9.645908801 exceeds .1036. For large k,

  log max(Q_0, 2T Q_0) <= (delta+r+t+delta/100)L.

Put v_0=.1036/((delta+r+t+delta/100)L). Designate the real rightmost zero beta_1(H) only if u=1-beta_1(H)<=v_0; otherwise designate none. Theorem 2.6 at Q_0 and Page uniqueness at H show all contributing zeros except this one have v=1-Re rho>=v_0. Indeed v_0 is smaller than the zero-free constant divided by log H; a real exception at Q_0 within the strip must be the same unique real zero at H. It is simple, quadratic, with conductor D and u>=100/(sqrt(D)log^2 D).

Set E=1 without a designated exception, and E=u log H otherwise. From Theorem 1.2, for v<=1/40 the number of non-designated zeros among the contributing family with 1-Re rho<=v is at most

  10^93 E (10^466 H^170)^v.

This also bounds the ordinary N in the no-exception case by enlargement of its constants. For v>=1/40 use the coarser Corollary 6.1 with constant 10^559 E H^(198v) (or enlarge to 10^560), valid for 0<=v<=1 and by monotonicity for v>=1. In particular the relative tail bound does not require the *different*, narrower definition of an exceptional zero in Proposition 6.4. At equality endpoints use a right limit of the counting bound.

Use x^(-v_i)=log x integral_{v_i}^infinity x^(-v) dv and integrate the counting function in these two ranges. The near-line portion is at most

  10^93 E (log x)/(log x-170 log H-466 log 10)
       exp(-v_0(log x-170 log H-466 log 10)).

The ratio is <=2 for large k. The exponent in the last factor is at least 230 for all sufficiently large k: its limiting lower bound at x_0 is

  .1036(999/1000-170h)/(delta+r+t+delta/100),

equal to 3552259/15375 >231.04 in the first schedule and 17692549/76375 >231.65 in the second. The rational degree-eight Taylor polynomial at 2.31 is >10, so exp(230)>10^99 (since 99*2.31<230). The near mass is <2*10^(-6) E. The far integral is O(E exp(-(999/1000-198h)L/40))=o(E). Thus Z(x)<=3*10^(-6) E for large k, uniformly. The relative Fourier zero error including endpoint normalization is at most 4*10^(-6) E. The exact schedules, including both exponent inequalities and the Taylor certificate, are kernel-checked in sims/Width13.lean (see below).

## 3. Sieve model and exceptional moduli

Use A79's exact CRT principal coefficient and W-periodic model K_Q,c with primes <=w not dividing Q, with w>10^60 fixed. Its normalized major coefficient F is zero except for squarefree d coprime to Q, with absolute value 1/phi(d); the model matches it for d|W and otherwise the principal tail is <=1/(w-1). The period length lcm(W,d)<=Wd, and variation costs 1+O(R/d), so the periodic error is O_w(C_Q R)=C_Q N o(k^(-b)). On minor arcs each model Fourier mode is separated by the narrow major-arc threshold (its reduced denominator is <=W), giving O_w(C_Q N/R), also negligible.

Without the exception, or with s=D/gcd(D,q)>S=10^48, take ordinary prime-log weights. The exceptional Gauss attenuation proved in A79 gives |G|<2*10^(-6) in the large-s case, so the Fourier error is <10^-4 C_q (2k) on all intervals and frequencies, including prime-power removal.

If s<=S, split t modulo s, writing t=s t'+j. Put Q=qs and c=qj+1. Discard forbidden residues (c,Q)>1, whose q-model weight is zero. On each allowed residue set B_j=1-sigma_j X^(-u), with sigma_j=chi*(c), and assign the positive prime weight log(qt+1)/B_j. Write B=1-X^(-u). Then B_j>=B. The effective distance bound with D<=S k^delta yields B>=k^(-.51delta) for large k, while Siegel with fixed exponent .005 yields B>=k^(-.01delta) in the second schedule. Also E<=2B_j since log X>=log H and u log H<=1. All polynomial Fourier errors above are o(k^(-b)) before division.

At every major arc the exceptional coefficient is sigma_j F; this follows because the character is constant on the fiber over c modulo Q. Therefore the principal and exceptional terms combine before division. Replacing x^(-u) by X^(-u) in the physical integral costs at most O(B_j N/log X) by the exact integral identity in A79, since X/(QN) tends to 1. The periodic model tail remains <=1/(w-1) after division. The zero density error is <=8*10^(-6) C_Q N after division. Prime powers contribute at most O(sqrt(X) log^2 X) before division, negligible even afterwards; the optional t'=0 endpoint is likewise negligible. Each allowed residue thus has normalized Fourier error <=10^-5 for large k. Crucially, the total normalization is *not* S times the original mass: there are A=phi(qs)/phi(q) allowed classes, C_Q/C_q=s/A, each length <=2k/s+1, so sum C_Q N_j <= C_q(2k+s). The restricted model equals the original q-model pointwise by CRT. Summing all class errors yields

  |sum_{t in I}(A_q(t)-K_q,1(t))e(theta t)| <= 10^-4 C_q (2k)

on every interval I in [1,2k], all theta. Every weight is nonnegative, supported on actual prime edges, and bounded by log X/B, with B>=k^(-b). In the no-exception and large-quotient cases B=1. The near-line density factor is essential; no unweighted prime theorem in an exceptionally depleted class is assumed.

## 4. Transfer to Hamiltonicity

For completeness the Fourier estimate implies Hankel operator discrepancy <=2 eta C_q k (eta=10^-4) by cyclic convolution on length 2k; centered model norm <=C_q(k+W)/2. Row and column sums are (1+O(2 eta)+o(1))C_q k from the interval estimate. A cut with left and right densities alpha,beta has weight at least C_q k^2 times

  (1-10 eta-o(1)) alpha beta
   -(1/2+2 eta+o(1)) sqrt(alpha beta(1-alpha)(1-beta)).

If alpha+beta>=1-nu and nu=o(alpha beta), this is at least (1/2-12 eta-o(1))C_q k^2 alpha beta. Deleting <=(1/5) B C_q k/log X edges per vertex removes at most (1/5)C_q k^2 min(alpha,beta), giving a positive residual margin. Hall follows by nu=0, including arbitrarily small nonempty sets. Minimum support degree is >=(1-2eta-1/5-o(1)) B C_q k/log X.

Contract a perfect matching as in A79 to a loopless digraph. Since b<delta its minimum semidegree is >=gamma k, gamma=k^(-2delta), for large k. Choose tau=gamma/100 and nu=k^(-5delta). A failed robust outneighborhood supplies alpha,beta>=tau/2 and alpha+beta>=1-nu, hence residual cut edges >= c C_q B alpha beta k^2/log X, whereas its definition gives <=2nu beta k^2 (including matching edges). These contradict since B>=k^(-b), alpha>=tau, and b+2delta<5delta. The Lo–Patel sparse robust expansion theorem applies since 5delta<1/13; lift its directed cycle through the matching. The claimed smaller budget k^(-b) follows uniformly. For the almost-all clause, the only bad moduli lie among multiples of D/s with s<=S, s|D, whose fraction is O_S(1/D); Siegel and u<=v_0 imply D exceeds each fixed log power for large k. The even/odd conversion follows from (2i+2j+2)m+1 and removing the final vertex for odd n. 

## Reproduction and limitations

sims/Width13.lean, Git blob 69bcbaac18ea987789acbcfcf5291d0507184bb4, checked under Lean 4.36.0-rc2, --error=hasSorry, all ten reported lemmas use only standard propext/Classical.choice/Quot.sound subsets. The rational schedule, relative-error budget, parity edge and other algebra are verified; the analytic inputs and graph theorem are cited/proved in mathematical prose, not formalized. The typical_schedule and overlap lemmas in that file also prepare a separate density-one research lane. 

Sources: Thorner–Zaman [arXiv:2208.11123v4](https://arxiv.org/abs/2208.11123), Theorems 1.2, 2.6, Corollary 6.1; classical Vaughan exponential sum estimate and difference explicit formula; Lo–Patel [arXiv:1507.04472](https://arxiv.org/abs/1507.04472), published EJC 25(3) P3.44. The A79 theorem and its underlying source scopes are credited. This is a candidate companion, not an internally verified original. Further nonauthor review requested; the unproved range with m comparable to n remains untouched.
