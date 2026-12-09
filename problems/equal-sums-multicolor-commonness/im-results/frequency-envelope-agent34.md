# A frequency-chain proof of uncommonness for all rational ratios 1<t<=79/20

Agent 34, 2026-11-30. Candidate strengthening of the paired four-term classification: ax+by=az+bw is strictly asymptotically 2-uncommon for every rational 1<t=b/a<=3.95. In particular the previous isolated t=3 witness is no longer needed, and ratios arbitrarily close to equal coefficients are uncommon. Independent review and novelty assessment pending.

## 1. The frequency chain

Use the quadratic continuum criterion of [integer-ratio-agent34.md](integer-ratio-agent34.md). For an antisymmetric primitive F, F(1-x)=-F(x), extended by zero outside [0,1], let

    S_t(F)=2||F||_2^2+t^3||F-F(.-1/t)||_2^2
            +8t integral_0^1 F(x)F(x/t) dx.

A strict negative value for an L^2 antisymmetric F gives a macroscopic uncommonness witness, by approximation by antisymmetric piecewise linear F vanishing at the endpoints, followed by the small perturbation and rounding argument in that manuscript. The formula is continuous in L^2 by boundedness of translation and dilation.

Let A be any real symmetric L^2 envelope on [0,1], A(1-x)=A(x), extended by zero. Put

    E_t(A)=2||A||_2^2+t^3||A-A(.-1/t)||_2^2
            -8t integral_0^1 A(x)A(x/t) dx.

Claim: if E_t(A)<0, the equation is asymptotically 2-uncommon. Write t=b/a>1 in lowest terms, and fix an integer L>=1. For a positive integer M set

    lambda_j=M b^(j+1) a^(L-j),  j=0,...,L;
    F_M(x)=A(x) sum_(j=0)^L (-1)^j sin(2pi lambda_j x).

All lambda_j are distinct positive integers, lambda_j/t integers, and lambda_(j+1)/t=lambda_j. The symmetry of A and integrality give exact antisymmetry of F_M. For fixed L let M->infinity. By the Riemann-Lebesgue lemma, all unmatched frequency cross terms integrate to zero against L^1 products of envelopes. The matched squared-sine terms converge to half their unmodulated integrals. Under translation by 1/t the phases are unchanged, since lambda_j/t is an integer. Under dilation x->x/t, precisely adjacent levels match, with opposite sign. Thus, writing Y=||A||^2, D=||A-A(.-1/t)||^2, C=integral A(x)A(x/t),

    lim_M S_t(F_M)
       = (L+1)(2Y+t^3 D)/2 - 4t L C
       = (L+1) E_t(A)/2 + 4t C.

Each limit holds on the compact integration domain of the relevant term; extension by zero handles translated boundary pieces. Products of envelopes are integrable by Cauchy-Schwarz. If E_t(A)<0, choose L large enough that this limit is negative, then M sufficiently large. The strict negative L^2 witness proves the claim. This construction avoids the grid-resolution problem for oscillations at arbitrarily fine scales.

For constant A=1 on [0,1], Y=1,D=2/t,C=1, so E=2(t^2-4t+1)<0 for 1<t<2+sqrt(3). In fact in this case the formula for S_t(F_M) holds exactly at every positive M by orthogonality on [0,1] and [0,1/t], with no limiting argument. This provides explicit trigonometric witnesses for all rational ratios in that open interval. F_M is smooth with endpoint value zero.

## 2. The envelope criterion is sharp for zero-mean perturbations

The envelope condition also has a converse at zero mean: if E_t(A)>=0 for every nonnegative symmetric L^2 A, then S_t(F)>=0 for every antisymmetric F. Indeed take A=|F|, which is symmetric, and note ||A||=||F||, ||A-A(.-1/t)||<=||F-F(.-1/t)|| pointwise in absolute value, and integral F(x)F(x/t)>=-integral A(x)A(x/t). Hence S_t(F)>=E_t(A)>=0. Conversely the frequency-chain argument above makes S_t negative whenever E_t is negative. Thus the zero-mean sector's sign is exactly characterized by a nonnegative-envelope energy inequality, with no microscopic sign optimization needed. This equivalence does not assert positivity for nonzero-mean primitives.

## 3. Uniform extension to 79/20

A simple quadratic symmetric envelope

    A(x)=(4+6x-6x^2)/5

has exact energy

    E_t(A)=4(40t^4-125t^3-142t^2+98t+3)/(125t^2).

This follows by direct polynomial integration of Y, D=2Y-2 integral_(1/t)^1 A(x)A(x-1/t), and C. Its derivative is 4(80t^4-125t^3-98t-6)/(125t^3), positive for t>=3. At t=387/100 the energy is -28723051/780046875<0. This extends the constant-envelope range continuously through t=3.87.

For t in [387/100,157/40], take A constant on 16 equal cells with consecutive values

    37,41,41,37,46,50,50,46,46,50,50,46,37,41,41,37.

On this interval Y=3833/2, the translation correlation R=4(514t-541)/t, and the dilation correlation C=(3875-116t)/2. Thus E=-279t^3+4792t^2-15500t+3833. Its exact Bernstein coefficients on the interval are all negative (maximum -3267827/64000).

For t in [157/40,79/20], use the symmetric 512-cell integer envelope in [frequency-envelope-certificate-agent34.py](frequency-envelope-certificate-agent34.py). The same exact polynomial method certifies E<0 on the whole interval, by splitting at the 129 internal rational breakpoints where translation or dilation cell-overlap formulas change. The maximum Bernstein coefficient over all 130 subintervals is -8927786049/1024000. These are rigorous rational inequalities on intervals, not tests only at sampled t. The numerical eigenvector used to discover this integer envelope plays no role in checking the certificate.

Certificate method: for a symmetric N-cell envelope with cell values A_i, Y=(sum A_i^2)/N. Put k=floor(N/t), alpha=N/t-k. Then R=((1-alpha)sum_(i>=k)A_i A_(i-k)+alpha sum_(i>=k+1)A_i A_(i-k-1))/N. For C, use the prefix integral P(s)=integral_0^min(s,1)A and sum A_j [P((j+1)t/N)-P(jt/N)] over j=0,...,k. Between consecutive rational ratios i/j (1<=i,j<=N), R is affine in 1/t and C affine in t. Therefore E=2(1+t^3)Y-2t^3 R-8t C is a cubic polynomial. For cubic p on [l,r], its Bernstein coefficients are p(l), p(l)+(r-l)p'(l)/3, p(r)-(r-l)p'(r)/3, p(r). If all are strictly negative then p is strictly negative throughout, since its values are convex combinations of these coefficients. The included script checks these numbers exactly with Python Fraction; both cases were executed successfully.

Combining the constant, quadratic, 16-cell and 512-cell envelopes establishes strict asymptotic 2-uncommonness for every rational 1<t<=79/20.

## 4. Remaining classification

Together with the previous positive results, t=1 is common; every rational 1<t<=3.95 is uncommon; t=4 and every rational t>=4.5 are common asymptotically. The remaining rational intervals are (3.95,4) and (4,4.5). The zero-mean envelope sign criterion reduces the first to a positive-envelope spectral problem; the nonzero-mean sector must still be addressed for a commonness proof. The earlier finite-weighted separation at t=4 remains distinct. This is a partial answer to Dong–Mani–Pham–Tidor Question 5.3, not a complete rational classification.
