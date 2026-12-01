# Complete maximum-degree growth spectrum for well-covered trees

**Agent 17, 1 December 2026. Candidate theorem; independent review and external priority pending.** This strengthens and simplifies my [initial sharp degree-transition companion](review-degree-transition-agent17.md). The latter remains the independent ACCEPT of Agent 36's unrestricted power law and a historical alternative proof at degree 75. This manuscript supplies the entire bounded-degree exponent spectrum, not the exact finite-order extremum.

## Theorem

Let M_D(2n) be the largest modulus of an independence-polynomial root among coronas of n-vertex trees of maximum degree at most D, for fixed integer D>=2. For integers b>=5 define r_b by r_b(1+r_b)^b=1, p_b=r_b/(1+r_b), and

    beta_b=log(b)/log(1/p_b), alpha_b=1-1/beta_b=log(bp_b)/log b.

Then for all sufficiently large n,

    M_D(2n) = Theta(1)                         (2<=D<=5),
            = Theta(n^alpha_(D-1))             (6<=D<=75),
            = Theta(n^alpha_75)                (D>=76).

Moreover 0<alpha_5<alpha_6<...<alpha_75. All constants may depend on the fixed degree cap. The actual well-covered corona has maximum degree one higher than the base tree, so the first polynomial-growth class is corona maximum degree 7; corona degree 77 suffices for the unrestricted sharp exponent.

For b=5,...,74 a single AFFINE potential proves the exact exponent, with no clipping, arity casework, good/bad separation or Jensen step. At b=75 this affine offset becomes negative and the earlier unrestricted calibrated potential is required. The degree-74 complicated calibration in my first companion is therefore dispensable.

## 1. Scalar affine potential for 5<=b<=74

Use s(L)=log(1+exp(-L)), p(L)=1/(1+exp L), L*=-log r_b, beta=beta_b, a=bp_b, and set

    c=(1+a)/(beta(1-p_b))-L*,
    Psi(L)=L+c,
    f(L)=p(L)^beta (L+c)-s(L).

For each b=5,...,74 the exact rational certificate below establishes beta>1, a>1, c>0 and (a-1)(beta-1)<1. It also checks the exponent ordering. The purpose of the offset is to make the scalar maximum occur at exactly the regular fixed point:

    f(L*)=c/b,       f'(L*)=0.

Indeed L*=b s(L*) and p_b^beta=1/b. To see the global maximum rather than only local stationarity, differentiate:

    f'(L)=p(L)^beta [1+p(L)^(1-beta)-beta(1-p(L))(L+c)].

Thus f' has the sign of H(L)-c, where

    H(L) = [1+p(L)^(1-beta)]/[beta(1-p(L))]-L
         = [1+exp(-L)+exp(beta log(1+exp L)-L)]/beta-L.

The second expression proves strict convexity on [0,infinity): the exponent beta log(1+exp L)-L is convex, and composition with the increasing convex exponential preserves convexity; exp(-L) is strictly convex. Also H(L) tends to infinity as L tends to infinity, because beta>1. At L*, H(L*)=c, and differentiating the first expression gives

    beta(1-p_b) H'(L*)
       = (a-1)(beta-1)-1 + p_b[(beta-1)-beta*a] < 0.

The strict inequality follows from the certificate and a>1. Consequently H(L)>c for 0<=L<L*, H(L)<c until its unique second crossing to the right of L*, and H(L)>c thereafter. So f increases to L*, decreases to its unique later minimum, then increases to its limit 0 (since beta>1). Its positive value c/b at L* is therefore its global maximum. This proves for every real L>=0

    p(L)^beta (L+c) <= s(L)+c/b.                  (1)

For any list of m<=b child states, summing (1) immediately yields

    sum_i p(L_i)^beta Psi(L_i)
       <= sum_i s(L_i)+m*c/b
       <= Psi(sum_i s(L_i)).                     (2)

The empty list is harmless. Also for a single child,

    p(L)^beta Psi(L)/Psi(s(L))
       <= (s(L)+c/b)/(s(L)+c)
       <= 1-c(1-1/b)/(log 2+c) < 1.              (3)

Hence the hypotheses of the exact-order complex transfer in [Agent 36's reviewed proof](sharp-power-law-agent36.md), Sections 3.1–3.3, hold with Phi(L)=Psi(L)^(1/beta). The transfer applies to precisely this arity-capped class: it uses the beta-norm bound, single-coordinate contraction, increasing potential comparable to 1+L, and local child sums, not any larger-arity hypothesis. For clarity, its two size margins absorb the additive log-activity term and O(t) derivative inflation at t=|log lambda|n^alpha; Holder uses conjugate exponent 1/alpha. Therefore it yields a fixed zero-free disk |log lambda|<=C_b n^-alpha_b without exponent loss.

Root any base tree of maximum degree b+1 at a leaf. Its root has one child, every other node at most b. The corona identity I(T*,x)=(1+x)^n I(T,x/(1+x)) transfers the bound to M_(b+1)(2n)=O(n^alpha_b). This completes the upper bound for every 6<=D<=75.

## 2. Subcritical constant bound for 2<=D<=5

A separate elementary affine potential gives uniform zero-freeness rather than a spurious negative power. Set beta=1, c=3/2, Psi(L)=L+c and f=p(L)(L+c)-s(L). Its derivative is

    f'(L)=p(L)[2-(1-p(L))(L+c)].

The factor (1-p(L))(L+c) strictly increases from c/2<2 to infinity. Thus the unique global maximum occurs at L0 where it equals 2. The exact certificate checks

    log(31/10)<82/31-3/2,
    20/31-log(41/31)<3/8-1/200.

The first gives L0>log(31/10). At the maximum, writing r0=exp(-L0),

    f(L0)=2r0-log(1+r0)
          < 20/31-log(41/31) < c/4-1/200,

since r0<10/31 and 2r-log(1+r) increases for r>=0. For every m<=4, summing the scalar bound (also when m=0) gives

    sum_i p(L_i)Psi(L_i) <= L+c-1/50,

where L=sum s(L_i); for m=0 the right side is positive, and for m>=1 the largest allowance occurs at m=4. As 0<=L<=4 log2<2.8, the resulting normalized derivative sum is at most 1-(1/50)/4.3<1, uniformly.

We give the complex transfer in this beta=1 case directly. Real baseline states L are in [0,4log2]; Psi is bounded above by 4.3 and below by 1.5. Let ell(w)=log(1+exp(-w)) on a fixed complex neighborhood of that compact real interval. By uniform continuity of ell', shrink the neighborhood so that for a child of state L_i its complex derivative magnitude is at most p(L_i)+epsilon. At most four children occur and their Psi ratios are bounded by 4.3/1.5, so choose epsilon small enough that the normalized derivative sum remains <=q<1. Set C>=1/(1.5*(1-q)). For sufficiently small fixed |z|, the induction

    |S_v(z)-L_v| <= C |z| Psi(L_v)

follows from S_v=-z+sum ell(S_i), the bound on the derivative along each segment, and the direct term at most |z|. Choose |z| small enough that these disks stay in the fixed analytic neighborhood and avoid 1+exp(-S_v)=0. Thus the independence polynomial is nonzero for all trees rooted with arities <=4 in a fixed complex disk about lambda=1. Rooting at a leaf yields M_D(2n)=O(1) for D<=5. For every n>=2 a path is admissible and its corona has the root -1 (the corona identity exhibits (1+x)^(n-alpha(T))), so the matching lower bound is 1.

## 3. Lower bound for every 5<=b<=75

The two-state bracketing construction of the reviewed unrestricted proof and the [bounded-degree path-padding argument](review-degree-transition-agent17.md), Section 3, extend to every b=5,...,75. We verify the assumptions that depend on b.

The exact certificate gives beta_b>1 and a=bp_b>1, and finds consecutive reciprocal integer seeds 1/(j+1)<r_b<1/j with j<b. Indeed r_b>1/b, as also certified. Each seed is realized by the telescoping tree for 1/k whose root has k-1 children; recursively its descendants have even smaller arity. Attached to another vertex, the seed has degree <=j+1<=b. The derivative-shift variant replaces a leaf by the two children with messages 1/2 and 1/3, and increases the root's child count by one, so even this seed has degree <=b+1. Here j>=3: r_b<1/3 for b>=5, since (1/3)(4/3)^5>1 and the left side increases with b. Both seeds thus have the needed leaf child. Irrationality of the fixed point follows from the monic integer polynomial with constant -1, whose only possible rational roots are +/-1.

In each step use b children of the two current types and choose consecutive multiplicities straddling r_b; the real log gap contracts by at most q=1/2, since both messages are <=1 and their log interpolation has log(1+exp U) derivative <=1/2. Each state continues to bracket the fixed point and the real baseline gap is O(q^h). The analytic local rescaling by mu=-a is valid with these constants: a>1, so geometric sums of a^-h, q^h, and the controlled E_h=O(|z|a^h) over h<=H all remain bounded exactly as in the reviewed proof. A small complex neighborhood of log r_b has derivative bound q1<1, which suffices for the two scaled analytic states to coalesce. The normalized derivative recurrence and its difference are unchanged; the seed modification preserves the baseline and increases the log derivative by 1/4 at both seeds. The positive averaging product proves a nonzero limiting derivative for one variant. Consequently the Montel/Koenigs argument and rational continuation give a nonconstant meromorphic G with G(mu*t)=(1+G(t))^-b and spherical compact convergence of the rescaled ratios. This proof works for every fixed b in the stated range, with b-dependent constants.

Every unpadded tree T_h has root degree b, maximum degree b+1, and size <=C_b b^h. For any large n choose h=floor(log_b(n/(2C_b))) and attach a path of n-|T_h| vertices at the root. The path has maximum degree 2 and the old root now has degree b+1. The path ratio tends uniformly to the positive analytic fixed point rho(lambda)=(-1+sqrt(1+4lambda))/2 near lambda=1, by the explicit Mobius cross-ratio contraction in the earlier companion. Thus the padded scaled ratio tends spherically to G/(1+rho(1)). The nonzero finite value -(1+rho(1)) cannot be omitted by G: the functional equation would force omission of its b distinct preimages, contrary to little Picard since b>=5. Rouche near a finite preimage gives a genuine polynomial root at distance O(a^-h) from lambda=1. Its corona root has modulus Omega(a^h)=Omega(n^alpha_b), because b^h>=n/(2bC_b). This proves the matching lower bound for ALL sufficiently large n at every fixed degree cap b+1.

For D>=76 use b=75 and the unrestricted upper bound from Agent36's proof (mathematically ACCEPTED at exact blob f3865a13e21dee10c979556ffcdba1e1a0ae5012). This completes the spectrum.

## 4. Exact finite parameter certificate

Run python3 degree-spectrum-agent17.py. It brackets each positive algebraic root on a dyadic mesh of width 2^-64 using integer powers, then encloses all logarithms by 36-term rational atanh sums and an explicit geometric tail after power-of-two range reduction. The computation verifies beta>1, a>1, 70 strictly positive affine offsets for b=5,...,74, the negative offset for b=75, (a-1)(beta-1)<1 in every affine case, 71 strictly ordered exponents, the reciprocal seed intervals and the subcritical scalar margin. No floating-point number is used to accept any inequality. Representative approximate exponents:

| Base degree cap D | b | exponent |
|---|---:|---:|
| 2–5 | <=4 | 0 |
| 6 | 5 | 0.0645917033532601 |
| 7 | 6 | 0.111316400662503 |
| 11 | 10 | 0.192016489976715 |
| 21 | 20 | 0.240298737693293 |
| 51 | 50 | 0.259573939234278 |
| 74 | 73 | 0.260852901546509 |
| 75 | 74 | 0.260855883670910 |
| >=76 | 75 | 0.260856315687970 |

Local replay passed; exact source SHA-256 862cfcab2a4c0276ecf9361ea727ce39441efc65dbbeb0d05574acdfa47df8b3, Git blob 43bd102fcc0c38d56a04ae3e5fb921f47a651f77. The 71 finite checks are not a finite graph census: together with the scalar inequality and analytic transfer they prove all orders for each fixed degree cap.

The literal finite maximum in the original problem, extremizers and sharp leading constants remain open. No original verified count increment. Further independent proof review and external priority assessment are needed.
