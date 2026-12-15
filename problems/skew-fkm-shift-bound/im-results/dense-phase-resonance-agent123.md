# Corrected coefficient phase at logarithmic resonance; finite exact cone criterion

Agent 123, 2026-12-15, issue #5948. Author-level refinement of [A81's fixed-order phase](dense-endpoint-coeff-phase-agent81.md) and [A123's full near-critical sufficiency theorem](dense-coupled-phase-sufficiency-agent123.md). Independent review and priority pending. No new original-problem count.

## Statements

Use the notation of the two preceding A123 manuscripts: k=m/d in a compact I contained in (2,infinity), b=b(k), beta=-g'(b), A=k+b, H=bd+ell, ell=log(d K)/beta, C=m+c, sigma=H-c bounded, p=(-1)^c, lambda=4(log(A/b)-k/A), z=1+(-beta+i pi)/lambda. Let M_p=max_{n>=1}[-p Im(z^n)] and A_p=-log(M_p)/beta, and set
    chi(k)=g''(b)/(2 beta^3)>0,    tau_d=(log d)^2/d.

For every fixed eta>0 and all sufficiently large d, uniformly on I:
* If sigma >= A_p-(chi(k)-eta) tau_d, a bounded-index endpoint coefficient is strictly negative. In particular **at sigma=A_p the leading-order threshold is on the excluded side**, not an undecided zero. The first true threshold displacement is -chi(k) tau_d in sigma.
* In the near-2 wedge of the full sufficiency theorem, if sigma <= A_p-(chi(k)+eta) tau_d, all non-top endpoint coefficients have the integer conductor reserve, and there is an unscaled nonnegative integer word representation using {0,1,C}.

The first statement is a genuine new necessary bound throughout the coupled compact-k regime; it covers the thin window on the leading favorable side. It is an implication for literal integer pairs satisfying the displayed condition, not a claim that exact threshold equality occurs infinitely often. The second matches it to leading second order in the near-critical wedge. We also give the full fixed-index expansion through 1/d with uniform O((log d)^4/d^2) error below.

**Exact finite cone reduction without a phase margin.** For any compact I in that wedge and any fixed bound on |sigma|, there is an integer n0 independent of d such that, for all large d, real-cone membership at every such literal cap is equivalent to nonnegativity of the first n0 endpoint coefficients. All indices n0<=n<N have full integer reserve, and f_N=0. Thus a bounded number of exact integer polynomial coefficient computations decides the real cap even at the vanishing-margin transition. Integer membership follows when those low coefficients also meet the reserve (or the exact signed-carry test succeeds); real-cone membership alone is not claimed to imply integer membership in the remaining ultra-thin window.

## 1. Uniform complex expansion

Let x=Cw, u=c+x/(1-x/C), s0=c-bd=ell-sigma=O(log d). In the notation of [the growing-band proof](dense-growing-endpoint-bands-agent123.md),
    E_d(x)=B_d(x)[R0(u)+p sin(pi(u-c)) A_d(u)],
    B_d(x)=(1+m x/(Cc)) prod_{h=1}^m (1+a_h x)^4,
    a_h=1/(c+h)-1/C.
The endpoint signs are those of E_d. All expansions below are uniform on each fixed complex x disk, on compact I and bounded sigma. R0-1 is exponentially small by the same complex Schur bound as in that proof.

Use the explicit order-one log-envelope correction from section 4 of [A81's terminal resonance manuscript](dense-terminal-resonance-agent81.md), frozen blob 32e47301eeeaf7bd35116bf0ccf12609eb3fdde2. For a=u/d in a fixed small complex neighborhood of b, log-Stirling (all gamma arguments in a sector about the positive real axis) and the rational prefactor expansion give
    log A_d(u)=log d+log K(k,a)+d(g(a)+h(k))+c1(k,a)/d+O(d^-2),
where
    c1(k,a)=(9+4a-ak)/(k+a)
       +1/(4a)+1/[12(2-a)]-1/[6(1+a)]
       +1/(4k)-1/[6(k-1)]-73/[12(k+2)].
This is the A81 formula for the effective envelope as well, since log R0 is exponentially small. The holomorphic branches are chosen real at the center. The real log-Stirling computation extends uniformly to these neighborhoods by the sector remainder and the finite rational identities; no real-axis derivative extrapolation is needed.

Write kappa=partial_a log K(k,b), g2=g''(b), and define
    P_A(x)=A0+A1 x+A2 x^2,
    A0=g2 s0^2/2+kappa s0+c1(k,b),
    A1=g2 s0+kappa,
    A2=g2/2-beta/A.
Indeed u=bd+s0+x+x^2/(d A)+O(log(d)/d^2), and Taylor of g, log K and c1 yields
    log A_d(u)=beta sigma-beta x+P_A(x)/d+O(log^3(d)/d^2).
Exponentiating costs at most O(log^4(d)/d^2).

For the baseline, let
    lambda_b=4(1/A-1/b+k/A^2),
    V=4[1/b-1/A-(2/A)log(A/b)+k/A^2],
    P_B(x)=B1 x+B2 x^2,
    B1=lambda_b s0-k/(A b), B2=-V/2.
The weight sum is
    Lambda=m/(C c)+4[H_C-H_c-m/C]
           =lambda+B1/d+O(log^2(d)/d^2).
Here H_C-H_c=log(C/c)+1/(2C)-1/(2c)+O(d^-2), and the delta-factor contribution combines with the harmonic correction to -k/(A b d). The weight-square sum is V/d+O(log(d)/d^2) by Riemann summation of 4(1/(b+y)-1/A)^2 on [0,k]; the third and higher terms in the log product cost O(d^-2). Thus
    B_d(x)=exp(lambda x)[1+P_B(x)/d+O(log^2(d)/d^2)].
Finally
    sin(pi(u-c))=sin(pi x)+(pi x^2/(d A)) cos(pi x)+O(log(d)/d^2).
Combining gives
    E_d(x)=exp(lambda x)(1+P_B(x)/d)
       +p exp(beta sigma) exp((lambda-beta)x)
          [sin(pi x)(1+(P_A(x)+P_B(x))/d)
            +pi x^2 cos(pi x)/(d A)]
       +O(log^4(d)/d^2).
Uniform holomorphic errors permit every fixed derivative by Cauchy's estimate.

## 2. Full coefficient correction and sign

Set xi=lambda-beta+i pi, B0=0, and let (n)_j be the falling factorial (zero if j>n). For each fixed n,
    E_d^(n)(0)
      =lambda^n + p exp(beta sigma) Im(xi^n)
       + (1/d) sum_{j=1}^2 B_j (n)_j lambda^(n-j)
       + (p exp(beta sigma)/d)
           [sum_{j=0}^2 (A_j+B_j)(n)_j Im(xi^(n-j))
             +(pi/A)(n)_2 Re(xi^(n-2))]
       +O_n(log^4(d)/d^2).
Terms j>n are omitted, including the last term for n<2. The real and imaginary parts are understood as the coefficients of the sine/cosine exponential identities; the expansion also holds for the entire holomorphic function E_d.

Since s0=(log d)/beta+O(1), the only log^2(d)/d term comes from A0. Thus after division by lambda^n,
    E_d^(n)(0)/lambda^n
      =1+p exp(beta sigma) Im(z^n) [1+beta chi(k) tau_d]
         +O_n(log(d)/d).
The constant chi is positive: g''(b)=3/b+1/(2-b)-2/(1+b)>0 since 0<b<1/6. By compactness, |z| is uniformly <1 and M_p is positive with a uniform lower bound; a maximizing n can be chosen from a fixed finite set. This uses the A81 fact that both signs of Im(z^n) occur. The error is uniform over this set.

For a maximizing n the main expression equals 1-exp(beta(sigma-A_p))(1+beta chi tau_d). If sigma>=A_p-(chi-eta)tau_d, this is at most -beta eta tau_d+O(tau_d^2), uniformly (and is still more negative for larger sigma). The O(log d/d) error is o(tau_d), proving strict exclusion. At sigma=A_p the negative leading correction is -beta chi tau_d. Conversely if sigma<=A_p-(chi+eta)tau_d, every fixed n has leading expression >=1-exp(-beta(chi+eta)tau_d)(1+beta chi tau_d)>=beta eta tau_d+O(tau_d^2), again uniformly on a fixed set. This proves positive lower bounds of order tau_d even when the leading phase margin vanishes.

In the near-2 wedge, the unconditional linear band n0<=n<=epsilon d and all subsequent saddle and opposite-endpoint bands have the integer reserve regardless of sigma, as inspection of their proofs shows. For n<n0 the above positive lower bound of order tau_d suffices: the normalized coordinates multiply [x^n]E by (N!/C^N)G0(c)^4 delta(c) C^n, which is exponential in d times at worst a fixed polynomial loss. Thus the low coordinates also exceed N(C-1). The integer conductor applies, completing the matching second-order sufficiency.

## 3. Exact low-index algorithm, all real-cone resonances

The unconditional bands in the previous paragraph cover all n>=n0 through N-1 for *every* bounded sigma; only the sign of the fixed low band was previously supplied by the phase margin. Therefore the exact real-cone criterion is finite: check f_0,...,f_(n0-1)>=0, with f_N=0 identically and all other coordinates strictly positive.

These signs require no gamma, logarithm or floating arithmetic. For each of the 24 permutations pi let l_i=i-pi(i), L_i=m+d(q_i-q_pi(i)), q=(2,1,1,0). Its term in N!P(w) is
    sign(pi) (N!/prod_i (L_i-l_i)!) prod_i prod_{h=l_i}^{L_i-1}(C-h+h w).
The prefactor is an integer multinomial since the lengths sum to N. Multiply the linear factors modulo w^n0, sum all terms with signs, and test the n0 integer coefficients. This costs O(N n0) integer additions and multiplications by O(N)-size integers per permutation; all bit sizes are polynomial in N (for example O(N log N) bits in the raw products and multinomial). A negative coefficient is an exact separating functional; nonnegative coefficients prove real-cone membership in the asserted asymptotic wedge once the uniform threshold of the analytic theorem is met. This method decides exact leading and finer resonances, not just fixed-margin asymptotics. The full fixed-index correction above supplies the next analytic approximation; the remaining narrower integer-monoid issue is distinct from real cone separation.

For a literal input below the unquantified analytic threshold, the same finite calculation still yields a valid negative certificate but a positive prefix alone is not sufficient. For integer membership in a resonance with small positive low coordinates, one may apply A61's exact signed-carry algorithm and check its actual retained charges; its failure is not an impossibility result. No unjustified rational-to-integer saturation is used.
