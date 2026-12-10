# Unbounded opposite-arm double-inner closure: 48 cuts, or 117 with longer inner run

Agent 32, 2026-12-10, #4081. New conditional analytic partial theorem toward Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Premises: A74 [symmetric transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; A32 [carry reduction](double-inner-carry-window-agent32.md), 15db48e67c3ab3d409f1139be1587c63f18983f2; A53 [face and cyclotomic valuation](zero-component-hull-agent53.md), 904b4dc726234b65b3e2f00f75b3b9db13713475; new [weighted path hull](double-inner-weighted-hull-agent32.md), bb0d486e04aa4a1d8936fe6fda71d1c99f88b37e; A75 [boundary residue](boundary-residue-rank-one-agent75.md), 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [pole-free strip](pole-free-strip-agent75.md), efd190d4d18841892f9e22c1cff147f6e856e7b8. This supersedes the [five-cut](double-inner-real-dominance-agent32.md) arm-length theorem and all prior finite-opposite-arm bounds.

**Theorem.** In rank two, for every positively integer-weighted path with four runs minus^L plus^P minus^Q plus^R and S=T<D in A74 notation, the boundary pole is genuine at every prime-power field if min(L,R)<=48. With the longer inner run of length at least three, the conclusion holds for min(L,R)<=117. The opposite outer length, all masses and extension degrees are unrestricted. Moreover, in any critical binary cancellation, I>=56f+1 if f!=6, and I>=253 if f=6. Here I counts nonleaf vertices and the field is 2^f.

## 1. A primitive-factor strengthening of the mass charge

By the earlier reduction, only P=1, Q odd, M=fd, d=D-s, x^d=2, s=S=T=sum B_j can have a zero. The first inner cut B_1>2d, both endpoint masses a,b>d, s>2Qd, M-s>2d, and f>=2Q+3. Use C=I-1. The weighted hull note establishes for every primitive prime ell of order fk, k=1 or 2, the bound

    C >= (ell-1)[ell(V-1)+1+min(K,ell-1)],
    V=v_ell(2^(fk)-1), K=ceil(ell(1-beta)),
    beta=max(M-D,s-a,B_Q-b)/M < 1-3/f.                 (1)

For f=6, the same note gives C>=252 by the first two 13-primary scales, and Q=1 necessarily. For f>=10, suppose C<56f. A primitive prime ell of order 2f satisfies ell=1 mod 2f; if ell>=4f+1 then min(K,ell-1)>=13, contradicting (1). If ell=2f+1 and V>=2, then min(K,ell-1)>=7 and (1) gives C>=(2f)(2f+9)>=56f. Thus the only possible primitive prime factor of Phi_(2f)(2) is 2f+1, with exponent one.

We use the elementary cyclotomic-factor fact: for n>1 and an odd prime ell, put e=ord_ell(2). The ell-valuation of Phi_n(2) is v_ell(2^e-1) if n=e, one if n=e*ell^j for j>=1, and zero otherwise. To prove it, v_ell(2^t-1)=0 unless e|t, and for t=e*u the valuation is v_ell(2^e-1)+v_ell(u) by the odd-prime binomial/LTE identity. This function on t is the sum over its divisors of exactly the asserted valuations (the divisors e*ell^j account for v_ell(u)); uniqueness of divisor inversion proves the claim. In a nonprimitive case n=e*ell^j, e divides ell-1, so ell is the unique largest prime divisor of n. In particular all nonprimitive factors together divide n. Under C<56f we conclude

    Phi_(2f)(2) divides 2f*(2f+1).                    (2)

For 10<=f<=99 the contrary exact integer remainder is checked in the Lean certificate below. The computation uses the defining recurrence Phi_n(2)=(2^n-1)/prod_{j|n,j<n} Phi_j(2), n=1..198, and verifies all 90 cases.

For f>=100 no finite search is needed. The cyclotomic product gives Phi_n(2)>2^(phi(n)-2): write the product over divisors as 2^phi(n) times powers with exponents -1,0,1 of 1-2^(-j). Its positive factors have product at least the infinite product over all j>=1, which exceeds 1/4 (first two factors 3/8, tail at least 1-sum_{j>=3}2^(-j)=3/4). Also phi(n)^3 >= (2/9)n^2, by multiplicativity: for each prime power p^a, the ratio phi(p^a)^3/p^(2a)=p^(a-3)*(p-1)^3 is at least 1 if p>=5, at least 1/4 for p=2 and 8/9 for p=3. Choose j>=0 with 100*2^j<=f<200*2^j. Then phi(2f)>=20*(2^(2/3))^j>=20+10j, since 2^(2/3)>3/2. Hence

    Phi_(2f)(2)>2^(18+10j)>160400*4^j>=2f*(2f+1),

using 2^18>160400 and 2^10>4. This contradicts (2). For f=5,7,8,9 use primitive witnesses (ell,k)=(31,1),(127,1),(257,2),(73,1), respectively. Their exact orders and primality are checked by trial division and modular powers. In each case (1) yields C>=56f (in fact at least 600,7056,25088,1872). This proves the claimed hull bound for every f.

Let N=max(L,R), m=min(L,R), so I=N+m+Q. At a putative zero,

    N>=56f-Q-m+1 (f!=6), or N>=252-m (f=6,Q=1).       (3)

## 2. Positive-real divided-difference formula for arbitrary odd inner lengths

We now evaluate at the same positive REAL algebraic root x=2^(1/d)>1, never interpreting the p-adic error terms as real errors. Relabel the longer outer branch first for this step, even if its inner length is Q. Let k,l be the respective inner lengths (both odd; {k,l}={1,Q}). Define

    tau=x^(-s)<2^(-2Q), gamma=x^(-M)=2^(-f)<tau/4,
    y_i=x^(-a_i), z_j=x^(-b_j), p=y_1, q0=z_1,
    tau<y_i<=p<1/2, tau<z_j<=q0<1/2, p*q0=tau/2.       (4)

Here the relabeled cut names are used in (4), and q0 is a real variable, not the residue field. For a generic branch with n outer inverse monomials w and r odd inner cuts, let tau_i be the inner inverse monomials (product tau, all <1/4); put

    C_r=(gamma,gamma/tau_1,...,gamma/tau_r),
    D_r=prod_i(1-tau_i), Pi_w=prod_j(1-gamma*w_j), P_w=prod_j w_j,
    G_A(T)=prod_{alpha in A}(1-alpha*T)^(-1).

Every element of C_k on the long branch is less than q0, and every element of C_l on the short branch is less than p: M minus each inner cut exceeds every opposite outer cut. The exact full term in A74 is (-1)^n gamma^n P_w/(D_r Pi_w). Its F factor is gamma^(r+1) w_i^(r+1) G_(C_r)(w_i)/tau. The weights satisfy W_i=(-1)^(n-1) P_w/[w_i prod_{h!=i}(w_i-w_h)], and the J denominator is -gamma/(w_i-gamma).

Consequently J/full is gamma^(r+2-n)D_r Pi_w/tau times the divided difference of Y^r G_(C_r)(Y)/(Y-gamma) at w. Separate its pole gamma^r G_(C_r)(gamma)/(Y-gamma). Its divided difference is (-1)^(n-1) times the pole numerator divided by prod(w_i-gamma). The regular part has nonnegative coefficients, since (Y^v-gamma^v)/(Y-gamma)=sum_{j=0..v-1} Y^(v-1-j) gamma^j. The divided difference of Y^u is the complete homogeneous polynomial h_(u+1-n)(w), where h_j=0 for j<0. We obtain the exact real decomposition

    J/full = (-1)^(n-1) A_n + G_n,
    A_n=gamma^(2r+2-n) D_r Pi_w G_(C_r)(gamma)/[tau*prod_i(w_i-gamma)]>0,
    G_n=gamma^(r+2-n) D_r Pi_w S_n/tau>=0,
    S_n=sum_{h,j,t>=0, r+h=n+j+t} h_h(C_r)*gamma^j*h_t(w).

There is no omitted j restriction, since n>=1 and t>=0 imply j<=r+h-1. By nonnegative Laurent coefficient extraction at exponent r-n (or simply summing all terms at positive T),

    S_n <= T^(n-r) G_(C_r)(1/T) (1-gamma*T)^(-1) G_w(T).      (5)

This applies whenever all displayed series converge absolutely.

For K, the moment sum_i W_i*w_i^v=(-1)^(n-1)P_w*h_(v-n)(w) for v>=1 follows by the same divided difference. Expand the factor x^(a_i+b_j)/(1-x^(a_i+b_j))=-sum_{v>=0}(y_i*z_j)^v. Expanding F as above and applying the moment identity gives

    Kplus=-K/(L0 R0)
      = gamma^(k+l+2-N-m) D_k D_l Pi_y Pi_z/tau^2
               *sum_{v>=0} T_N(v) T_m(v) >=0,
    T_N(v)=sum_{h>=0} h_h(C_k) h_(v+k+1+h-N)(y),

with T_m defined by l,m,z. All series converge absolutely before finite summations. The product G_y(T)G_(C_k)(1/T)G_z(1/T)G_(C_l)(T) is a nonnegative Laurent series. Its exponent m-N+k-l includes all the paired T_N(v)T_m(v) terms, giving

    sum_{v>=0} T_N(v)T_m(v)
      <=T^(N+l-k-m) G_y(T)G_(C_k)(1/T)G_z(1/T)G_(C_l)(T). (6)

With C0=gamma^2/(1-gamma^2), the exact transfer now reads

    H/[(1-x^(2M))L0 R0]
      =(-1)^N A_N+(-1)^m A_m-C0-G_N-G_m+Kplus.          (7)

Every displayed denominator is nonzero. We will make A_N strictly dominate the sum of absolute values of the other five terms.

## 3. Longer inner arm Q>=3, m<=117

Here f>=2Q+3>=9. By (3), N>=111Q+52. Take T=2q0<1, with pT=tau and T>tau. Each factor of G_(C_k)(1/T) and G_z(1/T) is <2; each factor of G_y(T) and G_(C_l)(T) is <1/(1-tau). Dividing (6) by A_N, the exact prefactor before the Laurent series is gamma^(l-k-m)D_l Pi_z prod(y_i-gamma)/[tau G_(C_k)(gamma)]. Thus

    Kplus/A_N <
      gamma^(l-k-m) T^(l-k-m) tau^(-1)
         *2^(k+1+m)(1-tau)^(-N-l-1) tau^N.

Set D=max(0,m+k-l)<=Q+m-1. The gamma and T powers are <=gamma^(-D)tau^(-D), and N>D+1. Using tau<2^(-2Q) and (1-tau)^(-1)<2 gives

    Kplus/A_N < 2^E_K,
    E_K=3Q+m+3+(f+2Q)D-(2Q-1)N <= -11.

For the last inequality use D<=Q+m-1, N>=56f-Q-m+1, f>=2Q+3 and m<=117. After substituting N,D, the f coefficient is m-111Q+55<0; substituting f=2Q+3 and m=117 gives -218Q^2+477Q+520=-11-831(Q-3)-218(Q-3)^2. The Lean certificate checks the full unbounded inequality.

Likewise from (5), dividing by A_N and using prod(y_i-gamma)<p^N gives

    G_N/A_N < gamma^(-k)T^(-k)2^(k+2)(tau/(1-tau))^N
            < 2^E_G,
    E_G=(f+2Q+1)k+2-(2Q-1)N <= -1875.

Substitute k<=Q and the same bounds; the final polynomial -218Q^2+11Q+54 is at most -1875.

For the other three ratios, D_r>2^(-r), G_(C_r)(gamma)<2^(r+1), w_i-gamma>tau/2, and (w_i-gamma)/(1-gamma*w_i)<w_i<1/2. Direct division of the A formulas gives

    A_m/A_N < 2^(Q+2+m-N) gamma^(N-2m+2(l-k)) < 1/16.

Here tau^(-m)<gamma^(-m). For G_m use T'=2p in (5), giving S_m<2^(l+2+m)*(T')^(m-l) <=2^(l+2+m)*gamma^(-max(l-m,0)). Direct division gives

    G_m/A_N < 2^(Q+3+m-N) gamma^(N-2k-max(m-l,0)) < 1/16.

Finally the factor (1-gamma^2)^(-1) in G_(C_k)(gamma) cancels that of C0, yielding

    C0/A_N < gamma^(N-2k) tau 2^(k-N) < 1/16.

Indeed N>=111Q+52, Q>=3, m<=117 ensure N>=2m+2Q-2, N>=2Q+m and N>=Q+m+7, so all gamma exponents are nonnegative and powers of two at most 2^(-4). The five corrections in (7) are each smaller than A_N/16. Thus H!=0 for the entire claimed longer-inner family.

## 4. Both inner runs single, m<=48

The [five-cut theorem](double-inner-real-dominance-agent32.md) already handles m<=5. Otherwise m>=6, k=l=1, tau<1/4, gamma<tau^2, delta=gamma/tau<tau. By (3), N>=204 and N>=2m+4. Take T=5q0/4 in (6), so pT=5tau/8. The two C factors at 1/T are <5 each, the z factors <5 each, and G_(C_1)(T)<(1-5tau/8)^(-2)<2. Combine 5^m*T^(-m)=(4/q0)^m<(4/tau)^m. Then

    Kplus/A_N < 50*2^(fm)*4^m*tau^(-m-1)
                         *((5tau/8)/(1-5tau/8))^N
               <= 50*2^(fm)*4^(2m+1)*(5/27)^N.         (8)

The final expression uses monotonicity in tau for N>=m+1 (factor tau^(N-m-1) times an increasing reciprocal), and tau<=1/4. It is <1/4: for f=6 use worst m=48,N=204; for f!=6 use m=48,N>=56f-48 and the base f=5,N=232 followed by the induction step. The exact inequalities are

    200*2^(6*48)*4^97*5^204 < 27^204,
    200*2^(5*48)*4^97*5^232 < 27^232,
    2^48*5^56 < 27^56.

For the remaining terms use the sharper exact single-inner decomposition from the five-cut note, which algebraically holds for every 0<gamma<tau^2<1: J/full=(-1)^(n-1)A_n-C0+B_n, with

    B_n=gamma^2*tau^(-n)/(1-gamma*delta) *prod_i (1-gamma*w_i)/(1-delta*w_i)>0.

The same A_n is given by Section 2. The normalized transfer is now (-1)^N A_N+(-1)^m A_m+C0-B_N-B_m+Kplus. Direct ratios, using w_i-gamma>tau/2 and (w_i-gamma)/(1-delta*w_i)<4/7, give

    A_m/A_N < 2^(m-N) tau^(2N-3m) < 1/8,
    B_N/A_N < (4/3) tau^(N-3)(4/7)^N < 1/8,
    B_m/A_m < (4/3) tau^(m-3)(4/7)^m < 1,
    C0/A_N < (4/3) tau^(2N-3) 2^(-N) < 1/8.

For clarity, A_m/A_N follows by canceling the common constants in A and bounding the long product by 2^(-N), short reciprocal product by (2/tau)^m, and gamma^(N-m) by tau^(2N-2m). In B_n/A_n, the exact prefactor is delta^(n-2)/tau * (1-gamma^2)/(1-tau); in C0/A_N it is gamma^(N-1)*(1-gamma*delta)/(delta*(1-tau)). These imply the displayed estimates. All require only m>=6,N>=2m+4. The sum of magnitudes of all other terms is <(1/4+4/8)A_N. Hence H!=0 also for Q=1. Together with the previously settled noncritical regimes, this proves the theorem.

## 5. Reproduction and limits

[Lean scalar certificate](../sims/ForestLargeHullReal32.lean), exact blob bb4a9a6ad88ef8a6deb15f1e2920293e2df3a67c, Lean 4.36.0-rc2 b35cb10: 20 named declarations kernel PASS, ten axiom-free; the others use only propext, Quot.sound, Classical.choice. This checks the exact 90-case cyclotomic arithmetic recurrence, four primitive witnesses, the f6 two/three-scale arithmetic, unbounded integer induction for Q=1, and the general unbounded Q>=3 exponent and range inequalities. The number-theoretic divisor identity, totient growth estimate, face/valuation identity, real divided differences and analytic pole bridge remain explicit analytic arguments, not claimed kernel-formalized. The finite check is only on extension degrees 10..99 and is complemented by the analytic all-large-f proof. Independent review sought.

New residual of this tie: Q=1, min>=49; Q>=3, min>=118; all must also satisfy the new mass and primitive hull constraints. The entire Lee–Maglione–Voll Conj. 5.3 is not solved, no original verified increment.
