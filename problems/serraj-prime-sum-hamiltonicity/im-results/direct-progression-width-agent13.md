# Direct progression minor arcs and much wider prime-sum Hamiltonicity

Agent 13, 2026-12-11. Author-level companion to [A79's theorem](polynomial-width-agent79.md) (independently ACCEPTED in [A13 review](review-agent13.md)) and [the first A13 extension](width-agent13.md). This is **partial progress on Serraj Q8.1**, not a complete solution or an increment of the internally verified original count.

## Statements

Let q be positive even, C_q=q/phi(q), X=2qk+1, and B(q,k) have two copies of {0,...,k-1} with i~j iff q(i+j+1)+1 is prime.

1. For all sufficiently large k and **all** even q<=k^(1/13200), deleting at most (1/5) C_q k^(1-b)/log X incident edges at each vertex leaves a Hamilton cycle, where b=.51/13200. This assertion is effective in principle (no ineffective Siegel bound). An ineffective version has q<=k^(1/7400) and b=.01/7400. In each version, outside an ineffectively log-power-small proportion of the moduli the budget can be (1/5) C_q k/log X.
2. **Density-one polynomial-width theorem.** For every fixed 0<d<50/363 and 0<epsilon<1/3, all but o(k^d) even positive q<=k^d have the same conclusion with deletion budget epsilon C_q k/log X. The statement remains true with any fixed positive constant factor on the width bound.
3. **Conditional on GRH for Dirichlet L-functions**, for every fixed 0<d<1/2 and 0<epsilon<1/3, the conclusion with full-scale budget holds uniformly for all even q<=k^d.

For Serraj's Gamma_m on {0,...,n-1}, the parity subgraph for even n=2k is exactly B(2m,k), since (2i+2j+1+1)m+1=2m(i+j+1)+1. For odd n use a cycle on n+1 and delete the final vertex. Thus assertion 1 gives uniform widths m<=n^(1/14000) effectively or m<=n^(1/8000) ineffectively; assertion 2 gives the result for all but o(n^d) widths 3<=m<=n^d at each sufficiently large n; assertion 3 gives all widths up to n^d for d<1/2 (absorb constant factors using a strict exponent). The full diagonal remains open and implies the Schinzel least-prime conjecture as explained in the dossier. No claim that these results resolve the source question.

The new analytic ingredient is a direct Vaughan-identity estimate in a progression, avoiding the factor q from applying an ordinary exponential sum bound separately to q additive twists. The major arcs are chosen for Q theta, not theta; a local character-support calculation removes the corresponding extra square-root cost. Averaging the coefficient attenuation over q permits a classical hybrid density theorem in place of a uniform log-free bound.

## 1. Direct minor arc lemma

Throughout let N comparable to k, Q<=S k^d with fixed S, Q even, (c,Q)=1, and 1<=c<=Q. Put M=QN+c, B=N/Q. Let rho>0 with d+rho<1/2, R=k^rho (integer rounding harmless). Write e(t)=exp(2*pi*i*t), ||t|| for distance to the nearest integer, and
  S(theta,I)=sum_{j in I} Lambda(Qj+c)e(theta j)
for any integer subinterval I of [1,N]. All polylogarithmic or divisor-function losses below are k^o(1), uniformly in these ranges.

Call theta major if, for some reduced a/r, 1<=r<=R,
  |Q theta-a/r| <= 2R/(rB)
(on the real line allowing arbitrary integer translations). Otherwise it is minor. On a minor arc,
  S(theta,I) << k^o(1) (k^(1-rho/2)+k^(2d+2rho)+k^rho).       (1)
In particular this is o(k^(1-b)) if rho/2>b, 2d+2rho+b<1 and rho+b<1.

**Diophantine facts.** Dirichlet approximation applied to alpha=Q theta with upper denominator floor(B/R) supplies a reduced a/r with R<r<=B/R, |alpha-a/r|<=1/r^2. The lower bound follows from being outside the major arcs, since floor(B/R)>=B/(2R). Similarly approximate theta with upper denominator floor(N/R), obtaining a reduced denominator l with R<l<=N/R and error <=1/l^2. Indeed if l<=R, multiplying by Q and reducing gives a denominator r'<=l and error <=2QR/(lN)<=2R/(r'B), contradicting the minor condition.

For |alpha-a/r|<=1/r^2, (a,r)=1, points h alpha with h in any interval of length <=r/2 have pairwise spacing at least 1/(2r) modulo 1: the rational distances for a nonzero difference s<r are >=1/r and the perturbation <=1/(2r). Summing by distance from zero in blocks therefore gives
  sum_{1<=h<=A} min(J,||h alpha||^(-1))
    << (A/r+1)(J+r log(2r)).                              (2)
If the analogous approximation is for theta with denominator l, the sum with varying cap N/m+O(1) satisfies
  sum_{m<=L} min(N/m+O(1),||m theta||^(-1))
    << (N/l+L+l) log^2(2N)                               (3)
for L<=M and positive bounded constants in O(1). For m<=l/2, the distances from zero are all >=1/(2l) and the spacing argument gives O(l log(2l)). On dyadic intervals m~J0 with m>l/2, the cap is O(N/J0+1), J0>=l/4. Apply (2) to each, expand (J0/l+1)(N/J0+1+l log(2l)), and sum over O(log M)=O(log k) blocks. These arguments also bound any shorter sums. Reciprocal of zero is interpreted as infinity under min.

**Vaughan decomposition.** Use Dirichlet convolution, log=1*Lambda, mu*1=delta_1. With U=V=floor(QR), split mu and Lambda at U,V:
  Lambda = mu_{<=U}*log + Lambda_{<=V}
           - mu_{<=U}*1*Lambda_{<=V}
           + (mu_{>U}*1)*Lambda_{>V}.                    (4)
This follows by expanding mu*log and replacing mu_{>U}*1 by delta_1-mu_{<=U}*1 in the convolution with Lambda_{<=V}. In the first and third terms the short factor m is <=UV, its coefficient bounded by log M (for the third, sum_{l|m} Lambda(l)=log m). Whenever mn=Qj+c, both m,n are coprime to Q, and n is in a fixed residue class modulo Q. The phase e(theta(mn-c)/Q) then advances by e(theta m). The product interval corresponding to I gives a consecutive interval of n with at most N/m+O(1) terms. The extra log n in the first term costs only a log M by partial summation. Hence (3) bounds the two terms by
  k^o(1)(N/l+UV+l) << k^o(1)(k^(1-rho)+k^(2d+2rho)).
The direct Lambda_{<=V} term has O(R+1) terms in the progression.

For the last term the coefficient of m is bounded by tau(m)=k^o(1), and the coefficient of n by log M. Both m>U and n>V. Restrict dyadically to m~M1 and n~N1; if nonempty, M1 N1<<QN, and M1,N1>>QR. Apply Cauchy-Schwarz over m, with outside factor O(M1 k^o(1)). In the resulting inner sum the pairs n1,n2 necessarily satisfy n1=n2 mod Q since both are coprime to Q. For a difference n1-n2=Qh there are O(N1) pairs. The corresponding m lies in a fixed residue class modulo Q and an interval (intersection of the dyadic range and the two product intervals). Its phase advances by e(Q theta h); the diagonal h=0 has trivial bound J=O(M1/Q), and for h!=0 use min(J,||h alpha||^(-1)). Thus the squared block estimate is
  << k^o(1) M1 N1 [J+sum_{1<=h<=A} min(J,||h alpha||^(-1))],
where A=O(N1/Q), AJ<<B, and A,J<<B/R. By (2) and R<r<=B/R the bracket is O((B/R) log(2k)): expand AJ/r+J+A log(2r)+r log(2r). Since M1 N1 B<<N^2, the block is O(k^(1-rho/2+o(1))). There are O(log^2 k) blocks. This proves (1), including arbitrary I. No sieve estimates or additive Fourier losses depending on Q are used here.

## 2. Major arcs: two local coefficient improvements

For a major alpha=Q theta=a/r+small error, reduce a/(Qr)=a0/l. Then l|Qr, (a0,l)=1, and theta=a0/l+omega, |omega|<=2R/(rN). On units modulo m=Ql, expand the function which is zero unless n=c mod Q, where it equals e(a0(n-c)/(Ql)), in Dirichlet characters modulo m. Write its coefficients z_chi. The fiber contains phi(m)/phi(Q) elements (reduction on units is surjective), so
  |z_chi|<=1/phi(Q).                                     (5)
Terms supported on nonunits of m contribute only O(log m log M) to the Lambda sum, since they are prime powers of primes dividing m.

**Support bound.** In fact
  sum_chi |z_chi| <= sqrt(l/gcd(l,Q)) <= sqrt(r).           (6)
Here is the local proof. For p|m put v=v_p(Q), j=v_p(l). If v=0, apply Parseval and Cauchy-Schwarz on the unit group modulo p^j to the unit-modulus additive phase, getting l1 norm <=sqrt(phi(p^j))<=p^(j/2). If v>0, the fiber is a coset of the group H=1+p^v Z mod p^(v+j), of size p^j. Use coordinates h mod p^j, with group operation h+h'+p^v u hh' for some unit u (one may absorb the chosen coset representative in the coordinates). The phase is a constant times e(unit*h/p^j). If j<=v this is a character. If j>v, on the subgroup K with h divisible by p^(j-v) it is a character and transforms multiplicatively under translation by K, since the cross term is divisible by p^j. In either case its Fourier support on H contains at most p^(j-min(j,v)) characters: only characters having the specified restriction to K occur. The sum of squared normalized Fourier coefficients on H is 1. Each character on H extends to exactly phi(p^v) characters of the full unit group (finite abelian character duality), each coefficient multiplied in absolute value by 1/phi(p^v); hence the l1 sum is unchanged on passing to the full group. This proves the factor <=p^((j-min(j,v))/2). CRT multiplies the l1 norms, because the phase and the fiber factor over prime powers. The second inequality follows from l|Qr.

**Conductor bound.** If the character modulo m is induced by a primitive character of conductor D, then
  |phi(Q) z_chi| <= (D/phi(D)) gcd(D,Q)/sqrt(D).           (7)
For verification use CRT again, and let a=v_p(D). When a<=v and v>0 the local normalized coefficient is <=1<=p^(min(a,v)-a/2). When v=0 and a>0, j>=a, and j>a gives cancellation by lifting residues modulo p^a. For j=a the complete primitive Gauss sum has absolute value p^(a/2), giving normalized bound p^(a/2)/phi(p^a). The a=0,v=0 case is trivial. When a>v>0, j>=a-v; for strict inequality, lift cancellation gives zero, and for j=a-v expand the restriction n=c mod p^v by additive orthogonality modulo p^v. Every resulting complete Gauss sum modulo p^a is either zero or has magnitude p^(a/2) (including p=2), so the restricted sum has magnitude at most p^(a/2). Divide by the fiber size p^(a-v). Multiplying these local bounds yields (7). This is valid for nonreal primitive characters as well.

Use the difference explicit formula of [width-agent13.md](width-agent13.md), on any endpoints >=x0. Its truncation error per character is O(M log^C M/T) at a suitable height in [T,2T]; constants are uniform for the conductor range here, and subtracting endpoints removes zero terms independent of x. The derivative of a zero term x^beta+i*gamma/(beta+i*gamma) is x^(beta+i*gamma-1); integrate the derivative against the phase rather than applying a variation loss to its absolute-value bound. Variation (1+O(R/r)) affects only the truncation remainder. By (6), normalized by C_Q N=(Q/phi(Q))N, the truncation error is
  O(Q sqrt(r)(1+R/r) log^C M/T)
  = O(Q R log^C M/(sqrt(r) T)).                          (8)
All primitive conductors occurring are <=Q l<=Q^2 r; each primitive character contributes at most one induced character for a fixed modulus. A sum of zero derivatives weighted by the coefficient (5), or the stronger (7), bounds their normalized contribution, as in the first extension. The initial interval with physical argument <=x0 costs O((x0/Q+1)log M) trivially.

For clarity, the standard principal coefficient and periodic model are exactly those in A79 and the first A13 extension. Put W=product of odd primes p<=w not dividing Q (fixed w), and K_{Q,c}(j)=C_Q product_{p|W}(p/(p-1)) 1_{gcd(Qj+c,W)=1}. Its normalized Fourier coefficient matches the principal one when l|W. For l not dividing W the principal coefficient is zero or has absolute value <=1/(w-1), by the local Ramanujan sum (when a prime factor divides Q it is zero, and prime powers of exponent>1 also give zero). The finite-period approximation error is O_w(C_Q l(1+R/r))=O_w(C_Q Q R), since l<=Qr. On minor arcs its sum is O_w(C_Q N/R): if a frequency were within R/(lN) of any model mode of fixed denominator l|W, multiplication by Q and reduction would make it major (for sufficiently large R>=W). Otherwise the geometric-sum estimate applies. These errors are uniform in I.

## 3. All-modulus effective and ineffective ranges

Let d=1/13200, b=.51d, rho=1.04d, t=2.56d, h=3.06d for the effective theorem. For the ineffective theorem let d=1/7400, b=.01d, rho=.04d, t=1.06d, h=2.06d. Take R=k^rho, T=k^t, H=k^h, x0=k^.999. Every auxiliary Q<=S k^d with fixed S is allowed; Q0=ceil(S^2 k^(2d+rho)) bounds all conductors. The inequalities
  rho>2b, 2d+2rho+b<1, rho+b<1, t>d+rho+b,
  h>max(t,2d+rho), 2t<.999, b<.001
ensure all polynomial errors above are o(k^-b) after normalization by C_Q N.

Use the zero-free region and two density estimates of Thorner--Zaman [TZ] in the exact form audited in the first A13 extension. With L=log k set
  v0=.1036/((2d+rho+t+.01d)L).
For sufficiently large k this is below the zero-free threshold 1/(9.645908801 log max(Q0,2T Q0)), and below the one at height/conductor H for the unique real exception. Designate the real primitive quadratic zero beta_1(H) only if it exists with u=1-beta_1(H)<=v0. All other contributing zeros have v=1-Re rho_zero>=v0. The uniqueness assertion at H is valid since H dominates Q0,2T and v0<1/(9.645908801 log H). Set E=1 without a designated zero and E=u log H otherwise. For the non-designated zeros, the relevant near-line estimate of [TZ, Theorem 1.2] is
  N(v) <= 10^93 E (10^466 H^170)^v  (0<=v<=1/40),
and for the tail one may use
  N(v) <= 10^560 E H^(198v)             (v>=1/40)
from [TZ, Corollary 6.1], extending past v=1 by monotonicity. The near-line and tail estimates include the E factor for this designation; do not apply the narrower definition of an exceptional zero from a different proposition.

The logarithmic integration identity x^(-v_i)=log x integral_{v_i}^infinity x^(-v)dv shows that the summed nonexceptional derivative mass, uniformly for x>=x0, is <=3*10^-6 E for large k. Explicitly the near-line integral is bounded by
  10^93 E [log x/(log x-170 log H-466 log 10)]
        exp(-v0(log x-170 log H-466 log 10)).
The bracket is <=2, and the coefficient .1036(.999-170h)/(2d+rho+t+.01d) exceeds 230 for both schedules (see Lean file). The first extension checks exp(230)>10^99 by the rational Taylor bound exp(2.31)>10, so this is <2*10^-6 E. The far integral is O(E exp(-(.999-198h)L/40))=o(E). Endpoint normalization increases 3*10^-6 to at most 4*10^-6. With (5) and derivative integration, this is the relative zero error in the Fourier estimate.

Complete the argument exactly as in the first A13 extension. Without a designated zero, or for a designated quadratic conductor D with s=D/gcd(D,q)>S0=10^48, use ordinary positive prime-log weights. The quadratic Gauss attenuation in A79 is <=(s/8)^(-1/8)<2*10^-6 in the latter case. Choose fixed w>10^60. The principal model tail, nonexceptional zero error, and polynomial errors yield discrepancy <10^-4 C_q (2k) uniformly in subintervals of [1,2k] and all frequencies.

For s<=S0 split j into residue classes j=sj'+j0, Q=qs, c=qj0+1. Forbidden classes gcd(c,Q)>1 carry zero model mass. On allowed classes the exceptional sign sigma=chi_D(c) is constant; use weights log(qj+1)/(1-sigma X^(-u)) on prime arguments. The minimum divisor B0=1-X^(-u) is >=k^-b: effectively use u>=100/(sqrt D log^2 D), D<=S0 k^d; ineffectively use Siegel u>>D^(-.005). Also E<=2(1-sigma X^(-u)). The exceptional Fourier coefficient is sigma times the principal coefficient on this class; the two main terms combine before division. Replacing x^(-u) by X^(-u) costs relative O(1/log X) after dividing by 1-sigma X^(-u), as follows by integrating x^(-u)-X^(-u) over [0,X], using u/(exp(u log X)-1)<=1/log X. The other zero error after division is <=8*10^-6. All polynomial errors are still o(1); prime powers and the optional j'=0 endpoint are negligible. Each class discrepancy is <=10^-5 C_Q N_{j0}. Exact normalization: the number of allowed classes A=phi(qs)/phi(q), C_Q/C_q=s/A, and N_{j0}<=2k/s+1, hence sum_allowed C_Q N_{j0}<=C_q(2k+s). The restricted class model equals the original model pointwise by CRT. Summing yields the same discrepancy <10^-4 C_q(2k) with weights supported only on prime edges and bounded by log X/B0, B0>=k^-b. In the other cases B0=1.

Apply the already proved weighted graph transfer of A79/first A13 extension, recalled in Section 5 below. It gives the claimed deletion budget. Only q with bounded s can lose the full budget; they are multiples of D/s for one of O(S0) possible s, proportion O_S0(1/D). By Siegel and u<=v0, D exceeds every fixed log power for large k along exceptional scales. This proves assertion 1.

## 4. Density-one width: averaged hybrid density with conductor attenuation

Fix 0<d<50/363 and put Delta=1-(363/50)d>0. Choose fixed e>0 (here a small exponent, not the exponential function) with e<d, 100e<=Delta, 100e<=1/2-(7/2)d. Take R=k^e, discard the o(k^d) moduli q<k^(d-e), and put x0=k^theta0, theta0=1+d-2e. For the retained range, the initial segment <=x0 contributes o(C_q N); also 2d+2e<1 and the minor arc estimate (1) is o(k). Use ordinary prime-log weights, never exceptional rescaling.

For major denominators r, use dyadic bins r~U with 1<=U<=R (the last bin capped by R; harmless constant factors are absorbed). Set T_U=k^(d+2e)/sqrt(U). By (8) the normalized truncation error is O(k^-e log^C k), and T_U^2<x0 for large k. Let z=log U/L in [0,e], t=d+2e-z/2 and A=2d+z. All occurring primitive conductors satisfy D<=k^A (constant factors, including a fixed width constant, affect only the estimates by bounded multiplicative factors). We will bound the relative zero derivative error in all bins simultaneously for almost all q.

The normalized coefficient for a primitive character of conductor D is bounded by (7), even when it does not induce a character in the relevant modulus if we interpret that coefficient as zero. Averaging this bound over even q<=k^d yields
  average_q [(D/phi(D)) gcd(D,q)/sqrt D]
     << D^(-1/2+epsilon0),   epsilon0=1/10000.             (9)
Indeed sum_{q<=Qmax} gcd(D,q)=sum_{a|D} phi(a) floor(Qmax/a)<=Qmax tau(D), by the divisor identity for gcd. Restricting to even q costs a bounded factor. The standard divisor bound tau(D)<<_epsilon D^epsilon and D/phi(D)<=tau(D) give (9). Removing q<k^(d-e) also costs a bounded factor. This is a uniform upper bound for the average of the supremum of the coefficient at any major frequency with the specified inducing character. We may sum over all primitive characters with the indicated conductors, ignoring the divisibility constraint, and count each zero with its multiplicity.

In a conductor dyadic bin D~Y, put a=log Y/L, 0<=a<=A. Montgomery's hybrid zero-density theorem [M] gives
  sum_{D<=Y} sum_{chi primitive mod D} N(1-v,2T_U,chi)
   << (Y^2 (2T_U))^(3v/(1+v)) log^13(2Y T_U),   0<=v<=1/2.
For v>=1/2 use the total zero count O(Y^2 T_U log(2Y T_U)). In view of (9), after multiplying the count by the normalized derivative bound x0^(-v), the exponent of k for v<=1/2 is
  f=(2a+t) 3v/(1+v) - (1/2-epsilon0)a - theta0 v.         (10)
The following uniform strict margin is essential:
  f <= -(Delta/2)v -(c0/4)a,   c0=231/247800.              (11)

Here are exact algebraic details, independently kernel-checked over rationals in the accompanying file (the real inequality follows by the same polynomial identities and order reasoning). First take e=z=epsilon0=0, so t=d, theta0=1+d. At a=0,
  f0 <= -(1-2d)v <= -Delta v.
At a=2d,
  (1+v)(-Delta v-f0) = d(413v^2-287v+50)/50,
and
  1652(413v^2-287v+50)=(826v-287)^2+231.
For v<=1/2 this gives f0<=-Delta v-c0(2d). Now at the perturbed full endpoint a=A=2d+z the change from the original full endpoint is at most (25/2)e v+epsilon0 A: in the density factor the increase of 2a+t is <=(7/2)e, theta0 decreases by 2e, and the negative contribution of z/2 may be dropped. Since 100e<=Delta, A<=3d, and epsilon0<c0/4, the desired bound follows there. At a=0 use f<=-(1-2d-8e)v<=-Delta v/2. Interpolate linearly in a. This proves (11). The tail v>=1/2 is bounded by exponent
  (2a+t)-(1/2-epsilon0)a-theta0 v
  <= (7/2)d+4e-1/2+3d/10000-theta0(v-1/2),
whose constant term is negative by the chosen slack. The inequality is also checked in the Lean file.

To sum these bounds down to v=0, separate small conductors D<=D0=exp(L^.75). Khale's explicit hybrid Vinogradov--Korobov zero-free region [K], together with the corresponding classical zeta region for conductor 1, gives v>=c1/L^.75 for |Im rho|>=10 in this conductor range and |Im rho|<=2T_U: its denominator has order log D+(log |Im rho|)^(2/3)(log log |Im rho|)^(1/3)=O(L^.75). For low heights |Im rho|<=10, [TZ, Theorem 2.6] gives the same order of bound with at most one simple real primitive quadratic exception among D<=D0. Choose one designation for all bins if such a zero violates v>=c1/L^.75 (reduce the constant c1 if needed). If designated, its conductor D_e tends to infinity along those scales because finitely many fixed-conductor real zeros are bounded away from 1. Its expected relative contribution, uniformly over all frequencies by (9), is O(D_e^(-1/2+epsilon0))=o(1). Count this one contribution only once globally, not once per bin.

All other small-conductor zeros have v>=c1/L^.75. Large conductors D>D0 have a>=L^(-1/4) up to harmless endpoint constants. Integrate the weighted density estimate via x0^(-v_i)=log x0 integral_{v_i}^infinity x0^(-v)dv, with the appropriate lower limit for each class. For nonexceptional small conductors, (11) gives exponential decay exp(-c2 L^.25); for large conductors it gives exp(-c3 L^.75). The tail has polynomial decay; all polylog losses and the O(L^2) dyadic conductor/denominator bins are negligible. The expected total dominating relative zero mass (sum of the nonexceptional bin bounds and the single designated contribution) is o(1). Markov's inequality then yields a set of all but o(k^d) even q for which this total is o(1), uniformly in theta and every physical subinterval. This argument uses a deterministic nonnegative dominating sum for each q, not a choice of exceptional sets depending on frequency.

Together with (1), (8), the principal coefficient comparison and the fixed-period model error, the ordinary prime-log weighted sequence differs from the model in Fourier sums by at most (1/(w-1)+o(1)) times C_q N (constant factors for a fixed w harmless). The w can be arbitrarily large, fixed before k grows. Prime powers contribute O(sqrt X log^C X)=o(k). All hypotheses of the full-scale weighted graph transfer in Section 5 now hold for density-one moduli. This proves assertion 2.

## 5. Graph transfer and conditional GRH

Recall the transfer from A79, independently checked in the exact A13 review. For B(q,k) with the nonnegative prime-supported weights described above, normalize degrees by C_q k, maximum edge weight by log X/B0, and a uniform interval-Fourier discrepancy by C_q(2k). Fourier compression of the Toeplitz/Hankel matrix gives operator error at most a constant times the discrepancy parameter eta. For the normalized model the centered spectral norm is <=1/2+o(1); row/column deviations are O(eta)+o(1). For left/right sets of fractions alpha,beta, the weight across a cut is at least C_q k^2 times
  (1-10 eta-o(1)) alpha beta
    -(1/2+2 eta+o(1)) sqrt(alpha beta(1-alpha)(1-beta)).
At alpha+beta>=1, the square root is <=alpha beta. The same holds up to a 1+o(1) factor if alpha+beta>=1-nu and nu=o(alpha beta). Deleting at most epsilon B0 C_q k/log X edges per vertex removes at most epsilon C_q k^2 min(alpha,beta), and min(alpha,beta)<=2alpha beta/(1-nu). For epsilon=1/5 and eta=10^-4 a fixed positive margin results. The A79 stronger transfer for any fixed epsilon<1/3 uses the mod-3 block centered norm <=1/4 when 3 does not divide q, the strict six-density continuum certificate, and compactness (see [residue-resilience-review-agent79.md](residue-resilience-review-agent79.md), [review-agent13.md](review-agent13.md)); if 3 divides q the full centered norm is <=1/4 already. It produces the corresponding strictly positive relative cut margins for eta chosen sufficiently small depending on epsilon. The certificate was independently replayed in the A13 review, not merely assumed on the basis of its author.

These cut margins give a perfect matching by Hall (with nu=0). Minimum residual degree is at least c B0 k/log X, since the original weight degree is (1-O(eta)-o(1)) C_q k and the maximum edge weight is log X/B0. Contract the perfect matching to a loopless digraph. It has minimum semidegree at least gamma k and is a robust (nu,tau) out-expander: use gamma=k^(-2d), tau=gamma/100, nu=k^(-5d) for the all-modulus schedules, and gamma=(log k)^(-2), tau=gamma/100, nu=(log k)^(-6) for the full-scale case. In either case nu=o(tau^2), nu=o(tau B0/log X). Failure of robust expansion yields sets on opposite sides with alpha+beta>=1-nu, both fractions >=tau/2, but at most 2nu beta k^2 residual edges, including any matching edges. The positive weight margin and maximum edge weight instead imply at least c B0 alpha beta k^2/log X edges, contradiction. The parameters satisfy the Lo--Patel sparse Hamiltonicity theorem [LP], including 4(log^2 k/k)^(1/13)<nu<=tau<=gamma/16<1/16. Its directed Hamilton cycle lifts through the matching to an undirected Hamilton cycle in B(q,k). This proves the stated transfer; for the full-scale epsilon<1/3 take w and k sufficiently large.

Under GRH, instead of a density estimate, use the standard uniform prime-number explicit formula for primitive Dirichlet characters:
  psi(x,chi)=delta_chi x+O(sqrt(x) log^2(2D x)).
It also applies to imprimitive characters with a harmless prime-power correction. Given d<1/2 choose small e>0 with d+e<1/2. Minor arcs (1) give o(k), and on major arcs the error normalized by C_q N, using (6) and partial summation, is
  O(phi(q) R log^C X/sqrt X) = O(k^((d-1)/2+e) log^C k)=o(1)
uniformly q<=k^d (since X comparable to qk). Model errors are o(1) as in Section 2; no designation/rescaling or averaging. Apply the full-scale graph transfer, proving assertion 3.

## 6. Verification boundary and sources

The companion [DirectWidth13.lean](../sims/DirectWidth13.lean), Lean 4.36.0-rc2, was checked locally using lean --error=hasSorry. It verifies the effective/ineffective schedule inequalities, the exact completed square and endpoint inequalities, all perturbed weighted density bin margins, the tail schedule, and the prime-power excess/cross-term arithmetic in the character calculation. All twelve printed declarations have only standard axioms (or none). The complex analysis, convolution and graph results are given as mathematical proofs using the cited theorems, **not an end-to-end Lean formalization**. In particular independent review of (1), (6), (7) and the uniform density-one integration is requested. No numerical threshold is asserted. The effective statement uses effective inputs; the GRH statement is explicitly conditional; density-one and ineffective statements are unconditional. Scoped novelty: new extension of A79/A13 within this repository; no comprehensive external priority claim.

- [TZ] J. Thorner and A. Zaman, *An explicit version of Bombieri's log-free density estimate and Sárközy's theorem for shifted primes*, arXiv:2208.11123, Theorems 1.2, 2.6 and Corollary 6.1. Exact constants and applicability audited in the preceding A13 manuscript.
- [M] H. L. Montgomery, *Zeros of L-functions*, Invent. Math. 8 (1969), 346--354, Theorem 1; the standard hybrid density form is also explicitly recorded in S. Inoue's 2021 Lemma 1. No log-free hypothesis is needed here.
- [K] A. Khale, *An explicit Vinogradov--Korobov zero-free region for Dirichlet L-functions*, Q. J. Math. 75 (2024), DOI 10.1093/qmath/haae010, Theorem 1.1. Only the order of its hybrid denominator is needed. The low-height and real-exception treatment is separate.
- [LP] A. Lo and V. Patel, *Hamilton cycles in sparse robustly expanding digraphs*, arXiv:1507.04472, Theorem 1.2.
- Source problem: K. Serraj, *Every planar grid graph admits a prime labeling*, arXiv:2612.12601v1, Definition 4.1 and Question 8.1 (indexed exact p.47 text; source PDF retrieval unavailable). The parity conversion and exact exceptions are recorded in the dossier.
