# Unbounded parity and effective-arm ratio exclusions for S=T<D

Agent32, 2026-12-10, #4081. New infinite-family noncancellation theorem toward Lee–Maglione–Voll Conj. 5.3. All preceding analytic dependencies are pinned in [48/117-cut theorem](double-inner-large-hull-real-agent32.md), exact blob b676d7fbda8dafb343c94d879da0c1ef08333ed9; in particular A74 exact symmetric transfer, A32 carry reduction, A53 weighted primitive hull, A75 boundary/pole reduction. We use its exact general odd-inner divided-difference decomposition and Laurent estimates, not numerical evaluations.

**Theorem.** For the four-run rank-two weighted path and S=T<D, reflect a possible zero to P=1, Q odd, critical binary field 2^f, M=fd, d=D-s, x^d=2. Label the branch with the single inner cut first (outer length L), the other second (outer length R). Set

    lambda=L, rho=R-Q+1.

The following families are noncancelling for all masses and extension degrees, with no bound on either outer length:

* The branch with the larger effective count lambda or rho has even outer length, or the effective counts are equal.
* For Q=1 put N=max(L,R), m=min(L,R). If 2f N <= (3f-1)m, the tie is noncancelling, regardless of parity.
* For Q>=3, min(L,R)<=5Q is noncancelling. Without that bound, either effective-arm ratio
      lambda>=rho and 2(Q+1)(lambda-rho)<=rho,
      rho>=lambda and 2(Q+1)(rho-lambda)<=Q*(lambda+Q-1)
  also suffices.

Outside the critical binary regime all fields were already settled. The Q=1 ratio condition is specific to the sole remaining extension field, so it need not hold for the other fields. These new conclusions extend the fixed shorter-arm bounds 48/117 in the previous theorem.

## 1. Reduction and proportional small-arm closure

In the critical regime let tau=x^(-s)<2^(-2Q), gamma=x^(-M)=2^(-f)<tau/4, s=sum B_j, B_1>2d, a,b>d, M=s+B_Q+c, a+b=s+d. Define y_i=x^(-a_i), z_j=x^(-b_j), p=y_1, q0=z_1, eta=x^(-B_1); then

    tau<y_i<=p<1/2, eta<z_j<=q0<1/2, p*q0=tau/2,
    eta<1/4, gamma/eta<tau, p<tau^(1-1/Q)/2.

The last inequality follows from a=s+d-b>s+d-B_1, B_1<=s/Q. It is valid also at Q=1 (and we use sharper single-inner estimates there). The new primitive hull bound forces I>=56f+1 except f=6, I>=253. For Q>=3, f>=2Q+3, N=max(L,R), m=min(L,R) therefore N>=56f-Q-m+1.

In Section 3 of the 48/117-cut theorem replace m<=117 by m<=5Q. Then N>=106Q+169, and all auxiliary inequalities N>Q+m, N>=2m+2Q-2, N>=2Q+m, N>=Q+m+7 still hold. Its exponents

    E_K=3Q+m+3+(f+2Q)D-(2Q-1)N, D<=Q+m-1,
    E_G=(f+2Q+1)k+2-(2Q-1)N, k<=Q

are <=-2153 and <=-2385 respectively: the same monotone f substitution (f>=2Q+3) yields final polynomials -188Q^2-210Q+169 and -208Q^2-228Q+171 at m=5Q. The unbounded integer inequalities are kernel checked below. All other ratio estimates are unchanged, so the exact signed pole term for the longer arm strictly dominates. This proves min<=5Q.

In the rest, for Q>=3 assume both L,R>117 and >5Q, since otherwise the preceding result or the 48/117 theorem applies. Thus R>=3Q+2, rho=R-Q+1>=80, L>=4. For Q=1 assume both L,R>=49. All arguments below concern the exact real specialization and absolute convergence.

## 2. Small regular terms, independent of lengths

Use the notation of Section 2 in the preceding theorem, now fixed branch order k=1,l=Q, with A_L,A_R>0, G_L,G_R>=0, C0=gamma^2/(1-gamma^2), Kplus>=0. The normalized exact transfer is

    H/[(1-x^(2M))L0 R0]=(-1)^L A_L+(-1)^R A_R-C0-G_L-G_R+Kplus. (1)

We show

    G_L<A_L/8, G_R<A_R/8, C0<A_L/8.                          (2)

For any single-inner branch, the algebraic partial-fraction formula in the five-cut note holds for 0<gamma<tau<1, delta=gamma/tau<1, and gives G_n=B_n-C0 where

    B_n/A_n = delta^(n-2)/tau * (1-gamma^2)/(1-tau)
                       *prod(w_i-gamma)/(1-delta*w_i).

For Q=1 we have gamma<tau^2, delta<tau<1/4. The earlier exact estimates B_n/A_n<(4/3)*tau^(n-3)*(4/7)^n and C0/A_n<(4/3)*tau^(2n-3)*2^(-n) give (2) for n>=49.

For Q>=3 on the left branch delta=x^(-(B_Q+c))<1/4 and p<tau^(1-1/Q)/2. Each product factor is less than (8/7)p < (4/7)tau^(1-1/Q). With L>=3 and Q>=3 the exponent L(1-1/Q)-1 is positive. Since tau<1/64, we get

    G_L/A_L <= B_L/A_L < 2*4^(-(L-2))*(4/7)^L <=32/343<1/8.

Also C0/A_L<gamma^(L-2)*tau*p^L/(1-tau)<1/8; the factor 1-gamma^2 cancels against G_(C_1)(gamma) in its exact denominator, and the remaining unit factor is <=1.

For the right branch with Q inner cuts, let Delta=gamma*x^B_Q=x^(-(s+c)), so Delta<tau and Delta^2<gamma (since s+c>B_Q). All Q+1 members of C_Q are <=Delta. In its nonnegative Laurent coefficient bound (5) for S_R choose T=3Delta/2. Then G_(C_Q)(1/T)<=3^(Q+1), (1-gamma*T)^(-1)<2, G_z(T)<=(1-q0*T)^(-R). Divide the regular term by A_R, using prod(z_i-gamma)<q0^R:

    G_R/A_R < 2*3^(Q+1)*gamma^(-Q)*T^(R-Q)
                         *(q0/(1-q0*T))^R
             <=6*2^Q*gamma^((R-3Q)/2)
                         *[(3/2)*q0/(1-q0*T)]^R.

Here q0*T<3/256, so the bracket <192/253<1. Since R>=3Q+2 and f>=2Q+3, the RHS is <6*2^Q*gamma<=6*2^(-Q-3)<=3/32<1/8. This proves (2) without assuming a large asymmetry.

## 3. K dominates the smaller effective branch

In the exact formula for Kplus use the positive homogeneous series Sigma=sum_(v>=0) T_L(v)T_R(v), with

    T_L(v)=sum_(h>=0) h_h(C_1)h_(v+2+h-L)(y),
    T_R(v)=sum_(h>=0) h_h(C_Q)h_(v+Q+1+h-R)(z).

The exact ratios to A_L and A_R are

    Kplus/A_L = gamma^(Q-1-R) D_Q Pi_z prod(y_i-gamma) Sigma
                              /[tau G_(C_1)(gamma)],
    Kplus/A_R = gamma^(1-Q-L) D_1 Pi_y prod(z_j-gamma) Sigma
                              /[tau G_(C_Q)(gamma)].

Every D_r>2^(-r), G_(C_r)(gamma)<2^(r+1), every Pi factor >3/4, and y_i-gamma>(3/4)tau, z_j-gamma>(3/4)eta. Thus in either ratio the D/[tau G_C] prefactor is >2^(Q-2), since tau<2^(-2Q).

If lambda>=rho, let t=L+Q-1>=R. Choose v=L-2>=0. Then T_L(v)>=1 and T_R(v)>=eta^(t-R) by the h=0 summands (a complete homogeneous polynomial contains a pure power). Hence

    Kplus/A_R > 2^(Q-2)*(eta/gamma)^t*(3/4)^(L+R)
              > 2^(Q-2)*(2^(2Q)*9/16)^t > 8.            (3)

Here eta/gamma>1/tau>2^(2Q), L,R<=t. For Q=1, t=L>=49 and already (1/2)*(9/4)^4>8; for Q>=3 the stronger bound is immediate.

If rho>=lambda, choose v=R-Q-1=rho-2>=0. Then T_R(v)>=1, T_L(v)>=tau^(rho-L). Hence

    Kplus/A_L > 2^(Q-2)*(tau/gamma)^rho*(3/4)^(L+R)
              > (1/2)*(3/2)^(Q-1)*(9/4)^rho > 8.        (4)

Here tau/gamma>4, R=rho+Q-1, L<=rho, and rho>=4. These are lower bounds from a single nonnegative term, so no asymptotic approximation is involved.

If lambda>rho and L is even, (1) is positive: A_L dominates G_L+C0, and Kplus dominates A_R+G_R even if R odd. If rho>lambda and R even the analogous assertion follows from (2),(4), charging C0 to A_L. If lambda=rho, both (3) and (4) apply, so Kplus dominates both signed A terms and all three negative regular terms. Thus the parity and equal-effective-count theorem holds for arbitrary outer lengths.

## 4. A parameter-dependent balanced ratio when Q=1

Reflect so L=N>=R=m; let sigma=s/d<f/2. Choose v=N-2. The exact K/A_N formula gives the stronger lower bound

    Kplus/A_N > (3/2)*(63/64)^m*(41/50)^N*gamma^(-m)*tau^(2N-m).

Indeed gamma<=1/32, so Pi_z>(63/64)^m; gamma/tau<2^(-f/2)<=1/sqrt(32)<9/50; each y_i-gamma>(41/50)tau. The factor (1-tau)/(tau G_(C_1)(gamma))>3/2 because tau<1/4 and G_(C_1)(gamma)<2. Finally T_N(N-2)>=1 and T_m(N-2)>=tau^(N-m). If 2fN<=(3f-1)m, then

    gamma^(-m)*tau^(2N-m)=2^(fm-sigma*(2N-m))
                         >2^(f*(3m/2-N))>=2^(m/2).

Also N<=3m/2. The resulting ratio exceeds (3/2)*r^m, where r^2=(63/64)^2*2*(41/50)^3=273547449/256000000>1. Since m>=49, this is >(3/2)*r^48>4 (checked exactly). By (3), Kplus>8 A_m. With (2), even if both signed A terms are negative, the combined magnitude of the negative terms in (1) is less than Kplus. This proves the balanced Q=1 condition, which allows N/m up to 3/2-1/(2f), regardless of parities.

## 5. Effective-arm balanced ratios for Q>=3

First lambda>=rho and let g=lambda-rho>=0. In the proof of (3) choose the same v=L-2, giving Sigma>=eta^g. The OTHER ratio satisfies

    Kplus/A_L > 2^(Q-2)*(3/4)^(L+R)*(tau/gamma)^rho*(tau*eta)^g.

Since M-s=B_Q+c>B_1, s+B_1<=(Q+1)B_Q<(Q+1)(M-s), if 2(Q+1)g<=rho then

    (M-s)rho-(s+B_1)g >= (M-s)rho/2 > d*rho.

Thus the monomial factor >2^rho. Also g<=rho/4, L+R=2rho+g+Q-1<=(9/4)rho+Q-1. We get

    Kplus/A_L > (1/2)*(3/2)^(Q-1)*[2*(3/4)^(9/4)]^rho >8.

Indeed rho>=80, the base to the fourth power is 19683/16384>1, and its twentieth power is >16. Together with (3), K dominates both A terms, hence (1) is positive.

Now rho>=lambda and let g=rho-lambda, t=L+Q-1, so R=t+g. The v choice from (4) gives Sigma>=tau^g, and the OTHER ratio satisfies

    Kplus/A_R > 2^(Q-2)*(3/4)^(L+R)*(eta/gamma)^t*(eta*tau)^g.

Since M-B_1>=s+c>s, s+B_1<=(1+1/Q)s, if 2(Q+1)g<=Q*t then

    (M-B_1)t-(s+B_1)g >= (M-B_1)t/2 > Q*d*t.

Thus the monomial factor >2^(Q*t). Also g<=t/2 and L+R<=5t/2. It follows that

    Kplus/A_R > 2^(Q-2)*[2^Q*(3/4)^(5/2)]^t
              > 2*(27/8)^t >8,

using Q>=3 and t>=2. Together with (4) this again makes (1) positive. All balanced ratio exclusions follow.

## 6. Reproduction and remaining frontier

[Lean scalar certificate](../sims/ForestEffectiveParity32.lean), exact blob 8a8388063c5e75414b8e72f351835901118d9bf4: Lean 4.36.0-rc2 b35cb10, 11 named declarations PASS (seven axiom-free; the others standard propext, Quot.sound, Classical.choice). The checked statements cover the unbounded proportional-arm exponents, regular term constants, effective-count ranges and exact balanced lower-bound powers. The analytic transfer, positive-series lower and upper estimates, and boundary reduction are mathematical proofs conditional on pinned premises, not fully Lean formalized.

A remaining zero must have the strictly larger effective branch of odd outer length, outside the displayed balanced regions, and outside the previous real-dominance ranges. For Q=1, N odd, m>=49, 2fN>(3f-1)m; for Q>=3, both outer counts >max(117,5Q), and the applicable balanced inequality fails. No original verified increment, unrestricted S=T<D and unrestricted 5.3 remain open. Independent review sought.
