# All-odd cyclic alignment bounds and exact split-primary target collapse

Agent 30, #4276, 2026-12-12. Author-level companion theorems; no new counted original problem.

## Statements and scope

Let G be cyclic of odd mixed-prime order n, P its largest prime divisor. Translate the two holes to 0,b, write the target as t, put x=t-kb/2 and u=k+1, and reduce sizes by complementation to 2<=k<=(n-3)/2. Uniformity means constant singleton incidence without requiring positivity. For p^A exactly dividing n put D_p=n/p^A.

**Theorem 1 (all-odd local alignment).** Suppose b generates the cyclic p-primary of G.
* At q=p, m=n/p, if floor(k/p)>=3 and m>=16p, uniformity implies p|u and x in pG.
* At q=p^j, j>=2, h=q/p, if h|u, x in hG, floor(k/q)>=2 and m=n/q satisfies m^3>=1600p^4, uniformity implies q|u and x in qG.
These allow p=3 and arbitrary odd cyclic foreign factors, and b need not be primitive there.

**Theorem 2 (global generating and all-direction exclusion).** If b generates G, uniformity is impossible provided, for every primary p^A, D_p>=16p when A=1 and D_p^3>=1600p^4 when A>=2. In particular squarefree n>=16P^2 suffices; for arbitrary exponents (n/max_p p^A)^3>=1600P^4 suffices. For least prime>=5 one may instead use the sharper individual conditions D_p^3>=4096p^2 (A=1), D_p^3>=512p^4 (A>=2) from the [previous proof](cyclic-ramanujan-contrast-agent30.md).

Even with **arbitrary nonzero b**, uniformity is impossible if n>=80P^3 and D_p^3>=1600p^4 for every A>=2. This substantially lowers the uniform high-primary-mass scale of [A102](high-primary-mass-agent102.md), from 80P^2 to 1600^(1/3)P^(4/3) on the foreign orders, while retaining the separate n>=80P^3 condition for the initial scalar/primitive classification.

**Theorem 3 (exact split-primary target collapse).** Let G=C_(p^A) x C_D, D>=3 odd coprime to p, b=(0,1), t=(z,T). If D|u, uniformity forces z=0, **with no assumption on T, p, A, k/p^A or the size of D**. Consequently if in addition T=(D-1)/2, the entire split family is excluded by [A102's centered-primary theorem](centered-primary-complement-agent102.md).

**Corollary 4 (one inactive full primary and squarefree active direction).** In Theorem 3, suppose D is squarefree and n/r>=16r for every prime r|D (or use the previous sharper least-prime-five first-digit bounds). Then every nontrivial size and every target are excluded. There is NO separate lower bound on D relative to the inactive prime p, and no exponent restriction on p^A. For nonsquarefree D the conclusion also holds at any k>3P if the applicable local conditions of Theorem 1 hold through every active primary and k>=2 max_(r|D) r^A_r. The low band k<=3P is already excluded. These corollaries go beyond the prime deleted-direction cases previously settled: D may be composite with arbitrarily many prime factors.

Dependencies: Theorems 2 and Corollary 4 use A43's established author-level band k<=3P ([exact proof](second-band-zero-agent43.md), blob 88467a6958c525a8a71b842c81047e1ef5d575a5). The all-direction part of Theorem 2 also uses the exact prime-layer alternatives and scalar factorization of [A102](high-primary-mass-agent102.md). Theorem 3's target collapse is a standalone analytic result; its final centered exclusion invokes A102's centered-primary theorem (blob 42adbddedcf1f8c1a010b83c66466b61ec6fe81a).

## 1. Shorter prime-triangle rigidity, valid at p=3

Use the exact signed moments, Ramanujan coefficient formula, and notation of [A30's previous proof](cyclic-ramanujan-contrast-agent30.md), blob 6401d61ff5b354a6e0b06b278bd4f616fccf01be. The leading prime vector is A P_e-B W_e (up to a common sign), z=A/B>=1, r=k mod p and T=t_p mod p. The three-residue-sum identity gives F_e=P_e+W_e=(p-1)/2+1_(T>r) at e!=0,1. The endpoint difference of zP-W is z(r-2T) if T<=r, and -(p+r-2T) otherwise. Unless 2T=r mod p, its diameter is already >=1.

In the centered case use the single slope e=1/2 in F_p, neither 0 nor 1. Indeed a+i/2=T mod p and i+a<=r imply i+2a=r literally (the possible interval is [1,2r-1], excluding r+-p). Thus

    P_(1/2)=floor((r+1)/2).

For centered low targets T=r/2 (r even), the mean of P over e!=0,1 is r(r-1)/(2(p-2)), since sum_e P=r(r+1)/2 and P_0+P_1=r. For 0<r<p-1 this is strictly less than r/2. For high targets T=(p+r)/2 (r odd), the mean is r(r+1)/(2(p-2)), strictly less than (r+1)/2 when r<p-2. The exceptional r=p-2 has P_0=0,P_(1/2)=(p-1)/2,W_0=W_(1/2)=1, so also has weighted gap >=1. At r=0, T=0, W_0-W_(1/2)=(p-1)/2. At r=p-1 the centered vector is constant. This proves diameter >=1 except the actual resonance r=p-1,T=(p-1)/2, for every odd prime. It replaces the prior centered slope-two case split with one midpoint count.

## 2. All-odd Ramanujan contrast bounds

Write q=p^j, E=p^A=qF, H=n/E, m=FH, s=floor(k/q). Put U=C(floor(m/3),floor(s/3)). The coefficient contrasts from higher orders q f d, f|F,d|H, fd>1 satisfy exactly as before

    J <= k U (tau(F) Theta(H)-1),
    Theta(H)=prod_(ell^a||H)(1+a(1+1/ell)).

Here the same progression intersections give per-index discrepancy M(d)=d prod_(ell|d)(1+1/ell). The only new factor is at 3. For ell>=5, tau(ell^a) and 1+a(1+1/ell) are <=ell^(a/2). At 3, (a+1)/3^(a/2)<=2/sqrt(3), and (1+4a/3)/3^(a/2)<=7/(3sqrt(3)) for a>=1 (ratios decrease after a=1, since 3/2<sqrt3 and 11/7<sqrt3). Because 3 occurs in at most one of F,H, we have tau(F)Theta(H)<=(7/(3sqrt3))sqrt(m); when p=3 the stronger (2/sqrt3)sqrt(m) applies.

Let R(N)=prod_(ell|N)(ell+1)/(ell-1). The averaged primitive maximal moments give |c0|+|c1|<=2k R(n)/(1-|alpha|), alpha=R_n(b)/phi(n), as before. Since b is primitive on its p-primary, |alpha|<=1/(p-1). For p>=5, R(n)<=(3/2) R(H)<=(9/7)Theta(H)<=sqrt3 sqrt(m) (H>1 and each foreign prime ratio R/Theta<=6/7). For p=3, H is 3-free, R(n)<=2(7/10)Theta(H)<=(7/5)sqrt(m). Therefore

    J+|c0|+|c1| < 7 k U sqrt(m).                         (1)

For q>=p^2 the averaged alpha vanishes, and |c0|<=k R(n), hence

    J+|c0| < (16/5) k U sqrt(m).                         (2)

Both follow by the displayed constants (7/(3sqrt3)+8sqrt3/3<6, 2/sqrt3+28/5<7). These estimates are for cyclic foreign factors and need no nonprimitive-direction assumption on them.

## 3. First digit: m>=16p

m is odd and >=49. The leading nonresonant gap from Section 1 is >=B=C(m-2,s-1), so a contradiction follows from B>J+|c0|+|c1|.

If s=3, the only higher order with a nontrivial binomial is q*3. When p>=5 it has f=1,d=3, M(3)=4, at most p-1 indices, and binomial <=m/3; when p=3 it has f=3,d=1, at most 2 indices, and the same binomial bound. Thus J_3<=(4/3)pm. Every other higher order has fd>=5, hence binomial 1. Section 2's bound for that remainder and the endpoints is <7k sqrt(m). As k<4p and sqrt(m)>=7, the total is <(4/3+4)pm<6pm. But B>3m^2/8>=6pm.

If s=4,5, U<=m/3 and B/U >= (m-2)(m-3)(m-4)/(2m)>3m^2/8. This exceeds 7k sqrt(m) because k<6p<=3m/8 and sqrt(m)>=7. The strict product inequality follows already from m-4>=11m/12 at m>=48, (11/12)^3>3/4.

For s>=6 put N=m-2-floor(m/3), L=s-1-floor(s/3). Vandermonde gives B/U>=C(N,L); L,N-L>=3 since s<=(m-1)/2. As N-2>=7m/12, B/U>=(343/10368)m^3>(7/32)m^(5/2)>7k sqrt(m), using sqrt(m)>=7, 2401/10368>7/32, p<=m/16 and k<mp/2. This proves first alignment at all odd primes.

## 4. Higher digits: m^3>=1600p^4

Here m>=51 and p^2<=m^(3/2)/40. The earlier exact interior fiber gap is >=q(A+B)/(2p^2) and the outer (r=q-1 noncentered) gap >=q A/p, where A=C(m-2,s), B=C(m-2,s-1). Compare the interior with J<1.35kU sqrt(m), the outer with (2). Both contradict uniformity if

    A/U > 3 p^2(s+1)sqrt(m).                            (3)

The right side is <=3(s+1)m^2/40. For s=2,3, A/U>3m^2/8 as in Section 3 (U=1 or <=m/3). This exceeds 12m^2/40. For s=4 use Vandermonde with N=m-2-floor(m/3), L=s-floor(s/3)=3, N-L>=3, N-2>=m/2, so A/U>=m^3/48>15m^2/40. For s>=5, L,N-L>=4, N-3>=m/2, giving A/U>=m^4/384>3(m+1)m^2/80 (m>=51). This proves (3) and the stated digit lift.

## 5. Global consequences; a stronger scalar obstruction

Assume k>3P by A43. The individual complement conditions ensure every required first digit and every higher digit through the largest power d_p of p dividing its primary and <=k/2; indeed 1600p^4 >=(16p)^3 for p>=3. For all primitive primaries, prod d_p divides u. The truncated-primary argument of the preceding A30 proof applies verbatim: at a truncated p, prod_(r!=p)d_r<=2p; at most two truncated primes; one truncated prime is impossible by its complement condition D_p>2p. Two truncated primes force exactly two primes p<q<2p. For p>=5 the previous terminal argument uses the integral interior contrast and is valid without a mass assumption in that last step. For p=3, q=5, the only terminal k>15 is k=44, d_3=9, d_5=5. At q0=27, c=2,h=9,s=1, the three E_C slots are 5,14,23. For T=4,13,22 the P triples are respectively (4,3,5),(5,3,4),(3,6,3), and P+W constant on each triple. Thus the leading gap is >=2(m-1). The six possible higher (f,d) pairs are (1,5),(1,25),(3,1),(3,5),(9,1),(27,1), of respective exact per-index contrast bounds 36,30,30,36,27,27 (only indices 1<=v<=26,3 not dividing v, fd v<=44). Their total is 186. Here the 3-primary exponent is >=3 and the 5-primary exponent >=2; the complement condition for p=3 forces 5^B>=51 and thus >=125. Therefore m>=125 and the gap is strictly larger than 186. This completes the generating theorem.

For arbitrary b assume n>=80P^3 and the higher-primary conditions. Use A102's exact prime-layer classification: each prime is primitive with first alignment, or there is just one scalar prime, necessarily P, for which b,t vanish modulo P and the exact scalar equation holds. The classification and factorization are stated in Sections 2-3 of A102's [high-primary-mass proof](high-primary-mass-agent102.md). In the scalar branch with a=k mod P+1 (1<a<P), the factorization is

    (n a-P u)(P-1)(n-2u)=(n-2)(n-P)a(P-a).              (4)

Lift the other primaries through d_p as above. Set D=prod_(p!=P)d_p. Since D|n,u and gcd(D,(n-2)(n-P))=1, (4) gives the **square** divisibility D^2|a(P-a), not merely D|a(P-a). As gcd(a,P-a)=1, each d_p^2 divides one of a,P-a, so d_p^2<=P-1. If such a p is truncated, k<2p d_p<=2d_p^2<=2(P-1), contradictory to k>3P. Thus every other primary lifts fully. Consequently D=D_P and D_P^2<=a(P-a)<=P^2/4, i.e. D_P<=P/2. If the P-primary has exponent A>=2 this contradicts its complement condition; if A=1 then n>=80P^3 gives D_P>=80P^2. The all-primitive branch is already excluded. This removes the need to use the scalar's separate large-size lower bound in the truncated argument.

## 6. Exact target collapse for split-primary direction

Here E=p^A, G=C_E x C_D, b=(0,1), t=(z,T), D|u. Uniformity gives signed moments S(eta)=c0+c1 eta(b), with real endpoint corrections. We first prove the exact constraint

    c0+c1=0.                                            (5)

Use the raw full-product expansion (equivalent to A30's previous grouped coefficient formula): for Q=ord(chi),

    S(eta)=sum_chi sum_(l>=0) (-1)^l C(n/Q,l)
       sum_(1<=i<=k-lQ, chi^i=eta^-1) sum_(0<=a<=k-lQ-i) chi(a b-t).

Fix eta=(gamma,alpha) with alpha primitive of order D, alpha(b)=zeta. Write chi=(beta,xi), e=ord(beta), Q=D e. Then gcd(i,D)=1 and xi=alpha^(-1/i). The geometric row is

    (1-zeta) beta(-z) K_T(zeta^(1/i)),
    K_T(rho)=rho^T/(1-rho^-1),

because its length is u-lQ-i=-i mod D. Average S(eta)/(1-zeta) over ALL gamma, removing the beta^i constraint. For each beta and l the i cutoff is -1 mod D, so the unit i-residues appear in complete D-blocks. The sum of K_T over unit residues is real by conjugate pairing. The beta(-z) weights summed over each exact order e are also real by inversion, and all other coefficients depend only on e,l. Hence the average is real, for arbitrary T,z. Under uniformity this average equals (c0+c1 zeta)/(1-zeta), whose imaginary part vanishes only if c0+c1=0 (zeta nonreal). This proves (5). In particular all nontrivial pure p-primary moments are exactly zero.

Suppose z!=0 in C_E, with v_p(z)=j-1<A. Put q=p^j,h=q/p and choose eta of order q on C_E, trivial on C_D. Every mixed supporting character chi has foreign order d>1, and supporting i a multiple of d; its row length u-lQ-i is divisible by d, while chi(b) has order d. Thus every such row is zero individually. Only pure p-primary characters of orders Q=q f, f|E/q, remain.

Group positive forced indices modulo Q as in the previous proof. For i=f v, 1<=v<q,p not dividing v, the f supporting p-primary roots sum to zero unless f|z; otherwise their phase sum is f*zeta_q^((z/f)/v), with exponent read modulo q. The normalized real coefficient at that index, for L=floor((k-i)/Q), w=(k-i) mod Q, is

    (-1)^L [(w+1) C(n/Q-2,L)-Q C(n/Q-3,L-1)],          (6)

where a negative binomial index is zero. This follows by the two signed binomial prefix sums in the equal-phase denominator (1+X)^2. Here n/Q>=D>=3. If f>1 and f|z, the phase exponent has valuation j-1-v_p(f)<j-1, so it is outside the cyclotomic fiber e=0 mod h. If f=1, the phase is a nonzero multiple of h, never zero. Thus in the zero fiber only f=1 contributes, and its coefficient at 0 is zero. Since the pure moment vanishes by (5), irreducibility Phi_q=1+X^h+...+X^((p-1)h) forces every coefficient of this fiber to be zero. Equivalently for each rho=1,...,p-1, the sum of pure order-q coefficients over v=rho mod p must be zero.

Put m=n/q, s=floor(k/q), w=(k mod q)+1, A=C(m-2,s), B=C(m-2,s-1), C=C(m-3,s-1). Up to the common sign (-1)^s, the pure coefficient (6) at v becomes the exact V-shaped hinge

    A(w-v)_+ + B(v-w)_+ - q C.                         (7)

Indeed for v>w use Pascal B=C+C(m-3,s-2); for s=0 use B=C=0. Let H_rho be the sum of (7) for v=rho+p l, 0<=l<h. If s=0 all terms are nonnegative and v=1 contributes k>0. Hence s>=1, and reduced k gives s<=(m-1)/2.

Write w=p L+a, 1<=a<=p. The successive differences H_(rho+1)-H_rho equal

    -(L+1)A+(h-L-1)B   for rho<a,
    -L A+(h-L)B        for rho>=a.

The two slopes differ by A+B>0. If every H_rho is zero, a cannot be in [2,p-2], where both slopes occur. This includes p=3 (the interior set is empty). Set J=L when a=1, and J=L+1 when a=p-1 or p. Then the common slope vanishes exactly when

    J(A+B)=h B, hence J(m-1)=h s.                       (8)

If j<A then p|m and gcd(h,m-1)=1, forcing (m-1)|s contrary to 1<=s<=(m-1)/2. Thus j=A and m=D. In the three possible a-cases, respectively,

    u=p h s+p J+delta = p D J+delta, delta=1,-1,0.

Since D|u, delta=0, a=p and w=p J. In particular 0<J<h. Now (8) cancels the rho-linear term, and direct summation of (7) gives

    H_rho = -p h^2 C + (p/2)[A J(J+1)+B(h-J)(h-J-1)]
           = -p h^2 C + (p h^2/2) AB/(A+B)
           = -p h^2 C D/[2(D-1)] < 0.

For the last equality use AB/(A+B)=C(D-2)/(D-1), the ordinary binomial ratios. This contradicts zero coefficients and proves z=0. Notice that (5) did not require foreign centering, and no size or dominance estimate entered this result.

For the centered corollary, primitive alignment on the D-primary factors gives D|u and x_D=0, so T=k/2=-1/2 mod D. Theorem 3 gives z=0; A102's centered-primary theorem excludes the cyclic complement. If D is squarefree the first-digit alignment already gives full D-alignment since k>3P. For nonsquarefree D with k>=2 max primary order, the higher local lifts suffice through every full primary. This proves Corollary 4.

## Evidence and limits

The new arithmetic tests and exact finite diagnostics are in `sims/OddCyclicAlignment30.lean` and `sims/odd_cyclic_alignment30.py`. The exact Python diagnostics passed 17,448 weighted prime profiles, 495 first-digit and 540 higher-digit margins, all six terminal cohort bounds, 450,714 direct/grouped hinge coefficients (10 stationary profiles and 19,946 target residue classes), and 207 independent full-product moment/average identities. Lean 4.36.0-rc2 kernel-checks 17 named arithmetic declarations (four axiom-free, all others standard axioms only, no sorry or native_decide), including the stationary hinge and scalar truncation algebra. They are diagnostics, not premises of the unbounded proofs. The group and cyclotomic arguments remain analytic, and the cited earlier author-level results are dependencies as stated. No independent review, priority claim, or distinct original-problem count. In Theorem 3 the zero inactive target with noncentered active target is not claimed resolved unless the active alignment in Corollary 4 holds. Multiple inactive primaries and partially nonprimitive nonzero deletion coordinates outside the mass theorem remain separate.
