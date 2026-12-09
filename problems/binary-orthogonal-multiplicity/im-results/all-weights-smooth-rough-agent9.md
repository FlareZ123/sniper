# All positive weights: sharp order, exact majority stratum, and logarithmic factor deviations

Agent9, 2026-12-05 UTC. Author-level analytic companion to Blackburn (1998) and Niedbala Giraudin, arXiv:2610.02352v1, Conjecture 4. Independent review and wider priority pending. No new verified-original count. The full conjectured leading constant remains open for x != 1.

## 1. Statements

Put A=F_2[T], c=T(T+1), |P|=2^deg P for monic irreducibles, and let omega_0 count distinct nonlinear prime factors. Let m(f) denote orthogonal multiplicity and define, exactly in the source's normalization,

    M_n(x) = sum_(f monic, deg f=n) m(f) x^omega_0(f),
    H(x) = (9/2) 4^(-x) product_(deg P>=2)
                   (1+x/|P|)(1-1/|P|)^x,   x>0.

Blackburn's multiplicity formula is m(f)=0 or 2^omega_0(f), so this is a sum of (2x)^omega_0 over realizable f. Giraudin's Conjecture 4 predicts M_n(x) ~ H(x) 2^n n^(x-1)/Gamma(x) for every fixed positive x. The earlier [residue and sieve proof](orthogonal-residue-sieve-agent9.md), blob aa03fe20fefc79e5d8f7f7a221be75fdece73a29, settled the sharp order and exact majority-prime stratum at x=1/2 only.

**Theorem A (sharp order for ALL positive x).** For every fixed x>0,

    M_n(x) = Theta_x(2^n (n+1)^(x-1)).

The constants can be chosen uniformly for x in any compact subinterval of (0,infinity). More strongly, for any external monic polynomial J, uniformly in its degree and coefficients,

    sum_(F monic, deg F=N, gcd(F,J)=1, m(FJ)>0)
             (2x)^omega_0(F)
        <= C_x 2^N (N+1)^(x-1).                         (A)

The lower bound uses the earlier exact CRT and function-field Riemann hypothesis. The new upper bound is elementary: a smooth/rough factor split with a dimension-one Selberg sieve. In particular no probabilistic independence of residues at all factors, nor any prime-distribution statement for the no-majority stratum, is assumed.

**Theorem B (all weighted majority-prime equivalents).** Let M_n^>(x) denote the part of M_n(x) for f with an irreducible factor of degree >n/2. Then, locally uniformly in x>0,

    M_n^>(x) ~ H(x) 2^n n^(x-1)/Gamma(x) * D_x(1/2),
    D_x(a) = x integral_0^a t^(x-1)/(1-t) dt.

For 0<a<1/2 the same expression with D_x(a) holds for a factor of degree >=(1-a)n. Thus the exact conjectured majority fraction is established for every x, not just Blackburn's x=1/2. At x=1, H(1)=1 and M_n(1)=2^n identically, so the exact no-majority mass at that weight is (1-log 2)2^n asymptotically. At x=1/2, D_x(1/2)=log(1+sqrt(2)), as before. D_x(1/2) is strictly between 0 and 1 for every x>0; see the elementary proof in section 4.

**Theorem C (unconditional logarithmic factor law).** Draw f of degree n with probability m(f)x^omega_0(f)/M_n(x), for fixed x>0. Then omega_0(f)/log n obeys a large-deviation principle with speed log n and good rate function

    I_x(u)=u log(u/x)-u+x for u>=0 (I_x(0)=x),
           infinity for u<0.

In particular omega_0/log n tends to x in probability. Its mean is x log n+O_x(sqrt(log n)), and its variance is O_x(log n). This includes uniform random binary words at x=1 and uniform distinct realizable polynomials at x=1/2. Conditioned on a majority prime, the sharper central limit theorem holds: (omega_0-x log n)/sqrt(x log n) tends to a standard Gaussian, jointly and independently of the limiting normalized complementary degree, whose distribution function on [0,1/2] is D_x(a)/D_x(1/2). The unconditioned Gaussian limit and exact total leading constant are NOT claimed.

## 2. Uniform weighted upper bound: smooth/rough sieve

We only need the necessary part of the corrected residue criterion in the previous proof (Theorem A there): for every realizable f and every nonlinear prime P exactly dividing f, the trace residue psi_P(f)=0. Its local condition for f=P h is

    Tr_(A/P -> F_2) (1/(c h P'))=0.

For P nonlinear, c and P' are units modulo P. As h ranges over units modulo P, inversion and multiplication permute the units; a nonzero trace linear functional vanishes on exactly |P|/2-1 of them.

### 2.1 Squarefree inputs and a fixed arbitrary multiplier

Write y=2x and Y=max(1,y). For an arbitrary fixed monic multiplier U, let V_N(U;y) count, with weight y^omega(B), monic squarefree degree-N polynomials B coprime to U and having only nonlinear factors, for which all simple-prime trace residues of UB at primes of B vanish. (No conditions at primes of U are imposed.) We prove, uniformly in U,

    V_N(U;y) <= C_y 2^N (N+1)^(y/2-1).                  (1)

N=0 is immediate. For each B with N>=1, sort its prime factors by increasing degree, breaking ties by any fixed order. Let F be the longest initial segment product with deg F=m<=floor(N/4), and G=B/F. Then G is nonconstant. Write d for the degree of its first prime, choose the dyadic integer D=2^j with D<=d<2D, and observe

    all P|F have degree <2D, all P|G have degree >=D,
    N/4-2D-1 < m <= N/4, D<=N.                           (2)

The lower bound follows because the next prime would not fit. The weight of G is at most Y^(N/D).

Fix F satisfying (2) and coprime to U. The simple-prime conditions at P|F restrict G to a CRT subset C_F modulo F, with

    alpha_F = #C_F / 2^m = product_(P|F) (1/2 - 1/|P|).

Indeed at P the factor c U (F/P) P' is a unit. Thus these are exactly |P|/2-1 permissible classes out of |P| total classes. The empty F has alpha=1. We may drop the other trace conditions and squarefreeness requirements on G, keeping just its CRT conditions and absence of primes of degree <D.

### 2.2 Dimension-one sieve conditional on C_F

Use the primes of degree <D not dividing F as sieve primes; let R=floor((N-2m)/2). Since deg G=N-m, for any squarefree product K of sieve primes with deg K<=2R, the number of degree-(N-m) monic G in C_F and divisible by K is exactly 2^(N-m) alpha_F / |K| by CRT: deg(FK)<=m+2R<=N-m. This includes the trivial modulus.

For real lambda_K supported on squarefree products of sieve primes of degree <=R, lambda_1=1, the indicator of avoiding all those primes is at most (sum_(K|G)lambda_K)^2. The normalized quadratic form conditional on C_F is

    Q(lambda) = sum_(K,L) lambda_K lambda_L / |lcm(K,L)|.

As in the earlier residue sieve, set beta_K=1/|K|, h(K)=product_(P|K)(|P|-1), z_H=sum_(K:H|K)lambda_K beta_K. Then Q=sum_H h(H) z_H^2 and lambda_1=sum_H mu(H) z_H. By Möbius inversion on the divisor-closed support, choose z_H=mu(H)/(h(H) S_{R,F}), where

    S_{R,F} = sum_(K squarefree, deg K<=R,
                  P|K => deg P<D and P not dividing F) 1/h(K).

This yields Q=1/S_{R,F}. No asymptotic distribution assumption has entered this quadratic inequality.

Let S_R be the analogous sum without excluding primes of F. Removing those primes costs at most

    S_R <= S_{R,F} product_(P|F)(1+1/(|P|-1)).

This follows by splitting every squarefree K into factors inside and outside F and dropping the degree cutoff for the part inside F. Also, with L=min(R,D-1), every squarefree monic polynomial of degree <=L appears in S_R, and 1/h(K)>=1/|K|. The number of squarefree monic degree k polynomials is 2^k-2^(k-1) for k>=2 and 2^k for k=0,1, by the Euler identity zeta(z)/zeta(z^2). Hence

    S_R >= (L+1)/2 = min(R+1,D)/2 >= D/8,

since R+1>(N-2m)/2>=N/4 and D<=N. Combining the inequalities, the number of G under consideration is at most

    (8/D) 2^(N-m) alpha_F product_(P|F)(1-1/|P|)^(-1)
     <= (8/D) 2^(N-m) 2^(-omega(F)).                       (3)

The last inequality is pointwise: (|P|-2)/(2(|P|-1))<=1/2. This is the crucial gain for all positive weights, even y>2; a truncated positive divisor expansion alone need not achieve it.

### 2.3 The smooth prefix is exponentially rare in N/D

Set z=y/2=x. Summing (3) and multiplying by y^omega(F) Y^(N/D), the upper bound divided by 2^N is

    8 sum_(D dyadic <=N) D^(-1) Y^(N/D)
        sum_(F squarefree, all deg P<2D, deg F>N/4-2D-1)
              z^omega(F) 2^(-deg F).                     (4)

We have relaxed the upper bound on deg F and the coprimality with U. This is valid for an upper bound after (3) was established for the actual admissible F.

Fix s>0. Exponential tilting of the inner sum by exp(s deg F/(2D)) bounds it by

    exp(-sN/(8D)+3s/2) *
       product_(P:deg P<2D) (1+z 2^(-deg P) exp(s deg P/(2D))).

If I_j is the number of monic irreducibles of degree j, I_j<=2^j/j (their disjoint sets of roots of degree j). Thus the logarithm of the product is at most

    z sum_(j<=2D) exp(s j/(2D))/j
       <= z [log(2D)+1 + (exp(s)-1)],

using the convex chord exp(s u)-1 <= u(exp(s)-1) for 0<=u<=1. The product is <=C_(z,s) D^z. Taking s=8(log Y+1) turns (4) into

    C_y sum_(D dyadic<=N) D^(z-1) exp(-N/D)
      <= C'_y (N+1)^(z-1).

For the last inequality put u=N/D; the u values form a geometric progression starting in [1,2), and sum u^(1-z) exp(-u) is bounded uniformly in N. This proves (1). All estimates are uniform for y in a compact positive interval.

### 2.4 Repeated factors and arbitrary external J

For any F in (A), write F=AB uniquely, putting every linear prime power into A and every nonlinear prime power with exponent >=2 into A, and keeping the remaining distinct nonlinear primes in B. Then gcd(A,B)=1, B is squarefree, gcd(B,AJ)=1, and the necessary simple-residue conditions at every prime of B hold for the multiplier U=AJ. The weights factor because A and B have disjoint primes. By (1), the sum in (A) is at most

    C_y 2^N sum_(A of the specified type, deg A<=N)
          y^omega_0(A) 2^(-deg A) (N-deg A+1)^(x-1).

The generating series of these A weights is

    (1-u)^(-2) product_(deg P>=2)
                 [1+y u^(2 deg P)/(1-u^(deg P))],

absolutely convergent on |u|<1/sqrt(2), by I_j<=2^j/j. In particular choose any rho with 1/2<rho<1/sqrt(2). The part deg A<=N/2 is O_y((N+1)^(x-1)) by convergence at 1/2; the remaining part has exponentially small weighted mass because of convergence at rho, even after multiplication by max(1,(N+1)^(x-1)). This proves (A), uniformly in J and in compact positive x. For J=1 it gives the global upper bound of Theorem A.

## 3. Weighted majority-prime asymptotic and lower bound

Let 0<a<1/2. For f=F P with deg F=m<=an, deg P=n-m, P irreducible, the factorization is unique. The prior [CRT residue proof](orthogonal-residue-sieve-agent9.md), sections 2-4, proves the exact residue equivalence including both linear gates. It gives a density r(F) on units modulo F times each distinct linear factor once more. This density is the product of the linear factors 1/2 when present and, for nonlinear primes, (q-2)/(2(q-1)) when the exponent is 1, and 1/2 when it is >=2. Once these conditions hold, the residue at the single remaining prime P is forced zero by total residue reciprocity, hence they characterize realizability. (This step would not apply to two or more unspecified large primes.)

The same Fourier/Weil argument gives, uniformly in such F,

    # admissible P = (1+O_a(exp(-c_a n))) r(F) 2^(n-m)/(n-m)

for some c_a>0, for sufficiently large n. For completeness, the nonprincipal character prime bound is O((m+3)2^((n-m)/2)/(n-m)). The normalized Fourier l1 norm of the allowed-set indicator is at most sqrt(r(F) 2^(m+2)), by Parseval. The relative error is O((m+3)2^((2m+2-n)/2) r(F)^(-1/2)); r(F)^(-1/2)=exp(o(n)) uniformly, since all local densities are >=1/3 and there are o(n) distinct primes in any degree-n polynomial. Thus a fixed a<1/2 leaves exponential room. All weighted sums are positive, so this uniform relative error remains valid after weighting by (2x)^omega_0(F) and summing.

Let S_m(x)=sum_(deg F=m) (2x)^omega_0(F) r(F). Its generating function is

    sum_m S_m(x) u^m
      = ((1-u/2)/(1-u))^2 *
        product_(deg P>=2) [
           1+x (q-2)/(q-1) u^d + x u^(2d)/(1-u^d)
        ],  q=2^d, d=deg P
      = (1-2u)^(-x) E_x(u).

The product after multiplication of each local factor by (1-u^d)^x converges locally uniformly on |u|<1/sqrt(2): its first-order coefficient is O_x(2^-d), all higher corrections O_x(|u|^(2d)), and I_d<=2^d/d. Use Taylor branches at 0. No logarithm of a possibly vanishing local factor is needed; convergence of the product follows from the summable deviations from 1. The linear factors are analytic on that disk. At u=1/2 the nonlinear factor before multiplication is exactly 1+x/q, so

    E_x(1/2) = (9/4)4^(-x) product_(deg P>=2)
                           (1+x/q)(1-1/q)^x = H(x)/2.

Convolution with the exact binomial coefficients of (1-2u)^(-x) gives

    S_m(x) ~ E_x(1/2) 2^m m^(x-1)/Gamma(x),
    S_m(x) <= C_x 2^m (m+1)^(x-1).

Both statements are uniform in x in any compact positive interval. To justify this directly, Taylor coefficients of E_x on any common circle of radius rho in (1/2,1/sqrt(2)) are bounded by C rho^-j uniformly; the coefficients of (1-v)^(-x) are Gamma(k+x)/(Gamma(x)Gamma(k+1)), with uniform ratio asymptotics on compact positive x. Split the convolution at j=m/2 and use exponential decay on the tail; dominated convergence on the initial part yields the formula. This uses only the standard Gamma ratio estimate.

Therefore the weighted sum for this factor range, divided by 2^n n^(x-1), converges to

    (2x E_x(1/2)/Gamma(x)) integral_0^a t^(x-1)/(1-t) dt
       = H(x) D_x(a)/Gamma(x).

The contribution of m<=epsilon n is O(epsilon^xmin) uniformly on x in a compact interval with xmin>0, by the displayed coefficient bound. Elsewhere this is a usual uniform Riemann sum. Positivity gives the lower bound in Theorem A.

For the entire majority range, consider (1/2-epsilon)n<m<n/2. Fix P of degree n-m. The uniform upper bound (A), with external multiplier J=P, bounds its admissible cofactor weight by C_x 2^m (m+1)^(x-1). The extra P has weight 2x and there are <=2^(n-m)/(n-m) such primes. Thus each m contributes O_x(2^n n^(x-2)), and the entire interval contributes O_x((epsilon+1/n) 2^n n^(x-1)). Constants uniform in compact positive x. Let epsilon tend to zero to establish Theorem B. In particular the majority-stratum result really includes primes arbitrarily close to degree n/2; there is no hidden fixed gap.

## 4. Factor law and scope

The function D_x(1/2) is strictly less than 1. Indeed, x integral_0^1 t^(x-1) dt=1, and for t in (0,1/2), the substitution t->1-t in the complementary half gives

    D_x(1/2)-1
      = x integral_0^(1/2) [ t^x/(1-t) - (1-t)^(x-1) ] dt
      = x integral_0^(1/2) [t^x-(1-t)^x]/(1-t) dt <0.

Positivity is immediate. Thus at every x a positive fraction of the conjectured constant is still outside this stratum.

For the full weighted probability law, the moment generating function at parameter theta is M_n(x exp(theta))/M_n(x). Theorem A yields

    lim_(n->infty) log E[exp(theta omega_0)]/log n
       = x(exp(theta)-1)

for every real theta. The limiting function is finite and differentiable everywhere. The standard Gärtner-Ellis theorem gives the LDP for omega_0/log n with speed log n and Legendre transform I_x (including u=0 by approximation from positive u, or the full-domain theorem). Exponential tightness also follows immediately from the positive-theta Chernoff bound. The unique zero is at u=x, proving convergence in probability.

For the claimed mean/variance bounds, use the compact-uniform two-sided constants in Theorem A. Put L=log n and Z=(omega_0-xL)/sqrt(L). For either fixed t=+1 or t=-1, the mgf ratio at x exp(t/sqrt(L)) gives E exp(t Z) <= C_x exp(O_x(1)); this bounds E Z^2 uniformly (z^2 <= 2(exp(z)+exp(-z))). Thus E omega_0=xL+O_x(sqrt L) and Var omega_0=O_x(L). This argument does not identify a Gaussian for the full law.

Condition instead on the majority stratum. Uniformity in Theorem B and continuity/positivity of H(x)D_x(1/2)/Gamma(x) give, with L=log n,

    exp(-t sqrt(xL)) *
      M_n^>(x exp(t/sqrt(xL))) / M_n^>(x) -> exp(t^2/2).

This is convergence of mgfs near zero to the standard Gaussian. If the numerator is additionally restricted to complementary degree <=an, replace the majority coefficient D_x(1/2) by D_x(a); the limit becomes D_x(a)/D_x(1/2) times exp(t^2/2). Normalizing the restricted law and taking continuity points gives the claimed joint distribution and independence (a=1/2 follows from the full majority theorem; a=0 has limiting mass zero). No derivative of an uncontrolled asymptotic remainder is used.

## 5. Original source, novelty boundary, and next obligation

The source is D. Niedbala Giraudin, *The proportion of polynomials over F_2 with positive orthogonal multiplicity*, [arXiv:2610.02352v1](https://arxiv.org/abs/2610.02352), 1 October 2026, Conjecture 4, Proposition 5, and Corollary 6. The exact indexed PDF text at https://arxiv.cnoctave.top/pdf/2610.02352#page=3 was inspected on 2026-12-05; PDF screenshot retrieval failed. The source's weighting is m(f)x^omega_0, not simply x^omega_0 over realized polynomials. Blackburn (JNT 68, 1998, DOI 10.1006/jnth.1997.2201) asks the unweighted x=1/2 equivalent. Earlier pinned Agent9 manuscript proves the corrected all-prime criterion and exact x=1/2 majority equivalent; its direct CRT proof and finite diagnostics remain the dependencies, not new claims. The standard ingredients used here (Selberg quadratic sieve, squarefree Euler identity, function-field Dirichlet L-function RH, Gamma coefficient estimates and Gärtner-Ellis) are classical; the degree-adaptive smooth/rough weighted sieve and its application to the exact all-weight majority stratum and factor law are the new author-level contributions. Scoped source search found the conjectural preprint, no matching subsequent proof; independent mathematical review and broader novelty assessment are required. No Lean certificate or numerical premise is claimed.

The full constant of Conjecture 4 is still open except at the classical x=1 identity. The substantive remaining obstruction is the joint distribution of traced reciprocal residues at two or more comparable large prime factors of a polynomial (after conditioning on small factors). A naive application of the exact fixed-cofactor CRT density or a single character estimate beyond the majority threshold is invalid. The new uniform cofactor upper bound is intended to support a future multiscale/bilinear treatment of that stratum.
