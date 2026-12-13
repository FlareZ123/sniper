# Complete third-band zero largest-primary direction, including 3-primary complements

Agent 131, 2026-12-13, issue [#4276](https://github.com/FlareZ123/sniper/issues/4276). Author-level companion; independent mathematical review and scoped novelty assessment pending. No new original-problem count.

## Theorem

Let G be any odd-order mixed-prime finite abelian group, p its largest prime divisor, A its p-primary component and H its complementary component. Delete 0 and b=(0,b_H) with b_H nonzero. For every target t=(t_A,t_H) and every reduced size

    3p < k <= 4p,   2k <= |G|-3,

the singleton incidences of fixed-sum k-subsets of G minus {0,b} are nonconstant, even without requiring a nonempty family.

For 3 not dividing |H| this is [A42's theorem](third-band-zero-direction-agent42.md), pinned blob `faf467d01131e0f867191e349cfafafbd011b4fe`. Here we prove all complementary groups with 3 dividing |H|, closing the zero-active-direction third band. We use the [first A131 reduction](third-band-three-agent131.md), pinned blob `2be1f5ba666762f384152cc30cfd071024ba1539`, for the preliminary rank, active target, direction-order, and target-location conclusions; its character expansion and corrected raw identity are restated below. The new ingredient is an exact integer vector on a quotient for the primitive Fourier contribution of a higher supporting character order. It sharply improves the previous absolute-character-sum bound, and handles cofactor three even at quotient three.

## 1. Starting reduction and conventions

Suppose 3|h=|H| and that incidences are constant. Then p>=5. By the first A131 theorem, A=F_p^R, R=1 or 2, t_A=0, D=ord(b_H)<k. Write B=<b_H>, N=p^R, g=N/p, m=gh, n=Nh, q=|H/3H|, and k=3p+r with 1<=r<=p. We have odd 3|m, m>=9. Either t_H is in B or t_H is outside B+3H; the latter implies R=1.

For every allowed y, the signed forced-point incidence F(y)=(-1)^(k-1) R(y) satisfies

    F(y)= (1/n) sum_chi sum_(s>=0) (-1)^s C(n/Q,s)
                        sum_(i>=1,j>=0,i+j<=k-sQ) chi(iy+jb-t), Q=ord(chi).

This follows from character orthogonality and the forced-point generating expression, since all character orders are odd. Its s=0 part is a literal raw triangle. On fixing any nonzero v in A, the raw count as a function of w in H is

    Q(w)=sum_(s=1)^floor(k/p) # {j in [0,k-sp]: spw+jb_H=t_H}.

Here Q(w) denotes the raw singular-row vector, not a character order. Uniformity makes F(v,w) constant on the *whole* H, including w=0,b_H. The only possible positive mixed-character layer has order 3p and layer index 1. Thus it has complementary Fourier support of order at most 3. Pure A contributions are constant in w.

For complete w in H (w != 0,b_H), define S(w) as the raw count restricted to p-unit i at size k, and C(w) as the p-unit short triangle of size r counted modulo 3H (i w+j b_H-t_H in 3H). Put U(z)=sum_(1<=i<=z,p not dividing i)(z-i+1), T=U(k), A0=U(k-p), B0=U(k-2p), C0=U(r). The first A131 proof gives exactly

    S(w)=M0+(gq/3)C(w),
    M0/g=A0-(m-1)B0/2+m(m-3)C0/6.                         (1)

Also M0<=T and (m-3) C0<=3 B0+6T/(gm), and t_H outside B+3H implies M0=0.

We use an unnormalized Fourier transform of vectors on a cyclic group, hat V(eta)=sum_w V(w) conjugate(eta(w)). For F on H we use the *normalized* transform, so multiplying its nontrivial coefficient equation by n turns the raw contribution into N times the unnormalized transform of Q.

## 2. A weighted short-triangle identity and prime-power gaps

The following elementary identities will be used twice. Let e be odd, let k=eL+t0, 0<=t0<e, and suppose the deleted coordinate in C_e is 1 and target J. Let P,V be the vectors of short unit-i triangles on C_e, of sizes t0 and e-2-t0 and targets J and e-1-J respectively; V=0 at t0=e-1. Thus e.g. P(w)=sum_(1<=i<=t0,gcd(i,e)=1) 1_[(J-iw mod e)<=t0-i]. All residues in this formula are least nonnegative residues.

The raw unit-i triangle of size k is, modulo a constant vector,

    R_e=(L+1)P-L V.                                         (2)

For each residue i0 in [1,e-1] unit modulo e, set j0=J-i0 w mod e. Lifts of the pair (i0,j0) have respective counts C(L+2,2), C(L+1,2), C(L,2) according as i0+j0<=t0, t0<i0+j0<=t0+e, or i0+j0>t0+e. Reflect the last class by (i0,j0)->(e-i0,e-1-j0). This gives (2) with constant phi(e)L(L+1)/2. For all layers of order-e supporting characters at a primitive character of order e, the exact vector representing their Fourier coefficients is, modulo constants,

    W_e=(-1)^L(B_e P+C_e V),
    B_e=C(M-2,L), C_e=C(M-2,L-1), M=n/e.                     (3)

Indeed for a primitive character eta of order e only unit i can support it via a character of order e, uniquely psi=eta^(1/i). The s-th layer is (2) with L replaced by L-s, multiplied by (-1)^s C(M,s). The binomial convolution is the coefficient of (1-z)^(M-2) after multiplying by 1/(1-z)^2 or z/(1-z)^2. In the reduced range 2L<=M-1, so B_e>=C_e>0 for L>=1. Call a pair aligned at e if e|k+1 and J=(e-1)/2 modulo e. At alignment P is constant: pair i and e-i, whose two j-residues sum to e-1, and exactly one satisfies its interval bound. V=0.

If e is prime and the pair is not aligned, Z=B_e P+C_e V has oscillation at least C_e. To see this when t0<e-1, exactly one of P,V can have nonzero endpoint values at w=0,1. For a short triangle of size t and target X<=t the values are t-X,X; if X>t both are zero. The active triangle has target within its size. Unequal endpoints give the gap. If equal, its size is even and its target is its half. At w=1/2 its value is at least that half, while the other triangle has odd size and its doubled target is that size modulo e; the equation i+2j=size has a positive solution. Hence the midpoint gives a gap of at least C_e. At t0=e-1 the endpoints already differ unless J is centered. This proof includes e=3.

For a prime power e=l^j, j>=2, let d=e/l and suppose alignment at d is known. Write t0+1=d u, J=d v+(d-1)/2 with 1<=u<=l, 0<=v<l. Set a1=phi(d). The sums of P and V on every fiber modulo d are a1 u^2/2 and a1(l-u)^2/2. Indeed the unit residue i0 modulo d and its j0 lift to u(u+1)/2 or u(u-1)/2 pairs depending on their sum; pair i0 with d-i0 to get one of each. Each such lifted pair specifies a unique w in the fiber. The same applies to the reflected V. At the two endpoints, P(0)+P(1)=a1 u and V endpoints vanish when v<u; otherwise V(0)+V(1)=a1(l-u) and P endpoints vanish. In the first case P(0)=a1(u-v-1/2), P(1)=a1(v+1/2), by counting unit i in the indicated initial intervals; the other case follows by reflection. For any weights A,C and Z=A P+C V, writing bar Z_w for its mean on the fiber of w, this gives

    l [(Z(0)-bar Z_0)+(Z(1)-bar Z_1)]
      = a1(l-u)(A u-C(l-u))   if v<u,
      = -a1 u(A u-C(l-u))     if v>=u.                       (4)

When u=l and v is not centered, P(0) differs from its fiber mean by at least a1. These identities are the endpoint/fiber identities also used by A42, now valid with d=3 as well.

## 3. The order-three signal forces the complementary 3-primary to be generated

For the unbounded tail take p>=37. Fix any nontrivial order-three character eta on H. Set L=floor(k/3)>=p, t0=k mod3, M=n/3>=3p>=111, H1=C(floor(M/3),floor(L/3)) and B*=C(M-3,L). Every other supporting character order is a multiple of 3 at least 9. Its positive layer index is at most floor(L/3) and its binomial weight at most H1: both binomial arguments increase to floor(M/3),floor(L/3), with the latter at most half the former because 2L<=M-1 and M odd. There are at most n L pairs (character,layer). Each triangle has at most k(k+1)/2<=3M^2/2 terms since 2k<=3M-3. Thus the sum of these other positive terms in n times the normalized Fourier equation is bounded by (9/4) M^4 H1. This includes mixed order 3p. The raw singular vector contributes at most n(6p+4) since its row lengths sum to at most 6p+4 and each pair allows at most h values of w; and the zero layer of order three has modulus at most k(k+1)/2 (one supporting character per unit i). Consequently the modulus of the **all-layer** order-three signal must be less than 10 M^4 H1.

If eta(b_H) is nontrivial, scale the quotient C3 so that b_H maps to 1. Equations (2),(3) and the prime gap show that unless k=2 mod3 and the target maps to 1, the all-layer signal has modulus at least C_e/2>=B*/(2M^2). Here for any real vector on C3, the modulus of its primitive Fourier coefficient is at least half its oscillation: subtract its minimum, leaving entries 0,a,b, and use |a z+b z^2|^2=a^2+b^2-ab. Also C(M-2,L-1)>=C(M-3,L-1)=B* L/(M-L-2)>=B*/M.

If eta(b_H)=1 (trivial phase), let J be the target coordinate in C3. For each of the two forced residues i0=1,2, the all-layer coefficient before the target phase is

    [z^(k-i0)] (1-z^3)^(M-1)/(1-z)^2
      = [z^(k-i0)] (1-z^3)^(M-3)(1+z+z^2)^2.

Put X=M-L-2, Y=X+1. Divide the two coefficients by (-1)^L B*. Their values, by the five coefficients 1,2,3,2,1 of the last square, are

    t0       i0=1                  i0=2
     0       -3L/X                 L(3L-2M+1)/(XY)
     1       (M-3L-2)/X            -3L/X
     2       (2M-3L-4)/X            (M-3L-2)/X.

If J=0 the phases agree. The respective sums are L(6L-5M+4)/(XY), (M-6L-2)/X, 3(M-2L-2)/X. The first is strictly negative as M>=2L+1; the latter two cannot vanish since M is odd. Their nonzero integer numerators and positive denominators at most M^2 give modulus at least B*/M^2. If J is nonzero, the two real coefficients have conjugate cube-root phases. At least one coefficient has modulus at least B*/M^2 (for t0=0,1 use -3L/X; for t0=2 use 2M-3L-4>=L-2>0). The same quadratic identity gives signal modulus at least B*/(2M^2).

This lower bound is incompatible with the error bound. By Vandermonde,

    B*/H1 >= C(M-3-floor(M/3), L-floor(L/3)).

Both retained index and complementary index are at least 20 for L>=37, M>=111, 2L<=M-1. The top minus 19 is at least 2M/3-22>=2M/5. Hence the ratio is at least (2M/5)^20/20! > 20 M^6, the last strict inequality following from 2^20 111^14 > 20*5^20*20!. This proves the claimed contradiction.

We conclude for every nonzero linear functional on H/3H that b_H has nonzero image and t_H has the same image as b_H, and k=2 mod3. Thus H/3H has dimension one over F3, the 3-primary of H is cyclic and generated by the component of b_H, and t_H=b_H mod3H. In particular B+3H=H. The starting reduction now forces t_H in B; write t_H=J b_H. We have q=3, J=1 mod3, r=2 mod3.

## 4. Remove r=p and force cyclic H

A complete raw triangle in C3 of size 3u+2 and target 1 is constant at every w, with value (3u+2)(3u+3)/6. Indeed the i divisible by 3 have interval lengths divisible by 3. Pair i=3a+1,3a+2: their lengths have remainders 2,1 modulo 3 and their two j-residues sum to 2, so the pair has exactly one extra count beyond complete residue blocks. This also proves the value by summing over w (every pair with unit i contributes once, and the nonunit rows have equal total mass to their lengths).

If r=p, necessarily p=2 mod3. Here C(w)=p(p+1)/6 minus the one omitted p-row indicator, so C(w)>=p(p+1)/6-1. Formula (1) gives

    T=4(p-1)(2p+1),
    M0/g=(p-1)[(p+2)m^2-(15p+18)m+66p+48]/12.

If m=9 then g=1,h=9,D=9, M0=(p-1)(p+4). For any complete w in B, S(w)<=T/D+k, whereas M0+C(w) exceeds this bound by at least (5p^2-7p-82)/18>0. If m>=15, M0/g is at least its value (p-1)(11p+38)/2 at m=15, since the quadratic's difference factors as (m-15)[(p+2)m+12]. This already exceeds T/3+4p by (17p^2+65p-106)/6>0. As g>=1 and D>=3, this contradicts the same upper bound. Thus r<p.

Now C(w)=C0/3 is constant, giving the **uncorrected** scalar identity

    S(w)=M=g[A0-(m-1)B0/2+(m-1)(m-2)C0/6]               (5)

at every complete complementary point. We have M>=0. We prove H=B. If H/B is nontrivial, its order is prime to 3 because b_H generates the 3-primary. Choose a coset of order e>=5. Only rows with e|i can contribute in that coset. Their total lengths T_e' (omitting p-multiples) are at most T_e=(k+1)^2/(2e). At most four p-rows were omitted in T, so

    T-T_e >= (k+1)(4k-41)/10.                              (6)

Inside B each row of length L_i contributes between L_i/D-1 and L_i/D+1; outside the chosen coset only e-multiples contribute. Equation (5) at a complete inside point and an outside point gives T-T_e<=D(k+k/e). If D<=k/8 this is at most 3k^2/20, inconsistent with (6) for k>=100.

For D>k/8, the two omitted endpoint masses are each S(0),S(b_H)<=T/D+k<=5k+4. Summing a contributing row over one B-coset gives gcd(i,D) times the number of j in a residue modulo gcd(i,D), so its difference from its length is less than gcd(i,D). The sum of these errors is at most k tau(D), using gcd(i,D)=sum_(d|gcd(i,D)) phi(d). Thus the mass over B and the chosen coset, equal except for the two omitted endpoints, gives

    T-T_e <=2k tau(D)+10k+8 < 2k sqrt(k)+12k+8 <= k^2/5+12k+8

because D is odd, tau(D)<=sqrt(D)+1, D<k and k>=100. The divisor bound follows by pairing divisors and counting odd integers up to sqrt(D). The last upper bound is strictly less than (6) at k>=100 (difference (2k^2-157k-121)/10>0). Here k>=112 automatically. This proves H=B=C_D, with 3|D, b_H=1, J=1 mod3, k=2 mod3, r<p, N>=37.

## 5. New exact higher-order quotient vector and oscillation bound

For any divisor e>3 of D and any primitive character eta of order e, there is no mixed positive layer in its coefficient equation. Consider a higher pure H order f=e a with a>1 dividing D/e and a positive layer index s. Let K=k-sf. Define the following integer vector on C_e:

    V_(f,s,e)(w) = sum_(i=a u, 1<=i<=K, gcd(u,e)=1)
                   sum_(d|a, gcd(d,e)=1) mu(d) (a/d)
                   # {j in [0,K-i]: i w+j-J=0 mod (f/d)}.    (7)

This is well-defined modulo e because i=a u. Its unnormalized primitive Fourier coefficient is exactly

    sum_(i>=1,j>=0,i+j<=K) sum_(ord psi=f, psi^i=eta) psi(j-J).

Proof: write eta(w)=exp(2 pi i c w/e), gcd(c,e)=1. A supporting character psi has exponent v modulo f, gcd(v,f)=1, and v i=a c mod f. Thus i=a u, gcd(u,e)=1, and v=v0+e t with v0=c/u mod e. Coprimality with f is enforced by Mobius inversion over d|a coprime to e. For the summands with d|v, sum the arithmetic progression of v modulo f. It vanishes unless a/d divides z=j-J; if z=(a/d)l0 it is (a/d) exp(2 pi i (v0/d)l0/e), where division by d in the exponent is modular. There is exactly one w modulo e satisfying i w+z=0 modulo f/d, namely w=-l0/(du) mod e. Its conjugate eta phase is exactly the displayed exponential. This proves (7), not merely a bound.

Crucially, a j-interval's residue count varies by at most one with w. Therefore, writing osc for max minus min,

    osc(V_(f,s,e)) <= floor(K/a) sum_(d|a,gcd(d,e)=1) a/d
                    <= K tau(a).                           (8)

For a=3 the sharper bound is 4 floor(K/3)<=4K/3, whether or not 3 divides e.

Let Q_e be Q projected by summing over w-fibers onto C_e. Since there are precisely three singular rows and p is coprime to D, a direct solution of the fiber congruence gives

    Q_e(w)=sum_(s=1)^3 c_s # {j in [0,k-sp]: j=J-spw mod (c_s e)},
    c_s=gcd(s,D/e).

Indeed y=w+e z reduces to a congruence in z modulo D/e, with exactly c_s solutions when the divisibility holds. Thus osc(Q_e)<=5, and <=3 at e=D. The raw unit-i vector R_e in (2) has osc<=k, simply by the same interval-count bound for each unit row.

The equation n times the normalized F(v,w) Fourier coefficient at every primitive character of order e>3 is now the vanishing of the corresponding Fourier coefficient of

    W_e + E_e,
    E_e=N Q_e-R_e+sum_(a|D/e,a>1) sum_(s>=1,s e a<k)
                         (-1)^s C(n/(e a),s) V_(e a,s,e).    (9)

This is exact; only the zero layer R_e of order e is subtracted because the raw part Q already includes all characters' zero layers. For a prime power e=l^j, vanishing of all primitive Fourier coefficients is equivalent to periodicity modulo e/l (j=1 means constant). In particular all point differences in a fiber and all deviations from a fiber mean of W_e are bounded by osc(E_e).

## 6. Align every proper prime power, including the cofactor-three corner

Induct over prime powers e=l^j dividing D, proper e<D. The base e=3 is already aligned. Let e>3, h0=D/e>=3 odd, L=floor(k/e)>=h0 since D<k, M=N h0>=111, 2L<=M-1. If e prime and not aligned, Section 2 gives a discrepancy >=C_e in the vector B_e P+C_e V. For j>=2 the smaller d=e/l is aligned by induction. In the notation of (4), if u<l then

    B_e u-C_e(l-u)=(C_e/L)(M u-(k+1)/d).

Since k+1<=4p<=4N, (k+1)/(M d)<=4/(h0 d). If l>=5, d>=5, this ratio is at most 4/15, and M/L>=2; hence the weight gap is >=22 C_e/15. From (4) some endpoint deviates from its fiber mean by at least (a1/(2l))*22 C_e/15>=44 C_e/75>C_e/2. If l=3,d>=9, a1/(2l)>=1 and the ratio is at most 4/27, again giving >C_e/2. If l=3,d=3 then e=9 and L<=4N/9, M>=3N, so M/L>=27/4. The ratio is at most 4/9, and the weight gap is >=15 C_e/4; multiplying by a1/(2l)=1/3 still gives >C_e/2. If u=l but v is not centered, the endpoint P deviation is >=a1, multiplied by B_e>=C_e. Thus every nonalignment forces a discrepancy or deviation of at least C_e/2. The sign (-1)^L in W_e is immaterial.

We bound osc(E_e) strictly below C_e/2. For L=3 or 4, necessarily h0=3. The only higher-order layer has a=3,s=1, coefficient N, with K=k-3e. By (8),(9), osc(E_e)<=5N+k+4NK/3. At L=3, K<e<=k/3<4N/3, so osc(E_e)<9N+16N^2/9, strictly below C(3N-2,2)/2: their difference is (17N^2-459N+54)/36>0 for N>=37. At L=4, K<2e<=k/2<2N, so osc(E_e)<9N+8N^2/3, below C(3N-2,3)/2 >=2N^3/3 for N>=37. This is the cofactor-three corner that the crude character-wise bound could not close.

For L>=5 put H1=C(floor(M/3),floor(L/3)). The binomial weights of all higher layers are at most H1 as in Section 3. For each a, there are at most L/a positive layers, each with K<=4N, and tau(a)<=a. There are at most h0 choices of a. Thus (8),(9) give

    osc(E_e) <= 9N+4N L h0 H1 <= (4L+3) M H1.

By Vandermonde,

    C_e/H1 >= C(M-2-floor(M/3), L-1-floor(L/3)).

The retained and complementary indices are both at least 3 when L>=5. The top minus 2 is at least M/2. If 5<=L<=10, C_e/2>=H1 M^3/96>43 M H1 since M>=111. If L>=11, both indices are at least 5 and the top minus 4 is at least M/2; C_e/2>=H1 M^5/7680>3 M^2 H1>=(4L+3)M H1. These contradict the necessary primitive periodicity of (9) at every nonalignment. Induction therefore aligns every proper prime power.

## 7. Finish at the top order

If D has at least two prime factors, every maximal prime power dividing D is proper; CRT gives alignment at D. If D=3^j, j>=2, let d=D/3, aligned by Section 6 (or the base 3). Here L=floor(k/D)>=1, M=N; there are no higher-order layers in (9). With P,V and B_e,C_e at e=D, the vector

    A P+C V+sigma Q_D,  A=(B_e-sigma(L+1))/N,
    C=(C_e+sigma L)/N, sigma=(-1)^L

is periodic modulo d. This follows by substituting (2),(3) into (9) and multiplying by sigma/N.

If L=1, the equation is Q_D-P periodic modulo d (since B_e=N-2, C_e=1 and sigma=-1). The P fiber sums are constant. Hence all Q_D fiber sums are congruent modulo 3. In the projected Q_d, the s=3 row has counts divisible by 3, while each of the first two rows has oscillation at most one. Thus all differences of the sum of the first two rows are integers in [-2,2] divisible by 3, so are zero. Their total mass is 2(k+1)-3p (both s=1,2 are automorphisms on C_D). Constancy of their projection requires d|2(k+1)-3p. Since d|k+1, this gives d|3p. As p is prime to d, d=3, D=9, incompatible with L=1 and k>=112.

Suppose L>=2. For u<3 in (4), periodicity and osc(Q_D)<=3 imply

    |A u-C(3-u)| <= 18/phi(d) <=9.

The exact weight identity is

    A u-C(3-u)=(C_e/L)(u-y)-sigma y, y=(k+1)/(N d).

We have C_e/L=C(N-1,L)/(N-1)>=(N-2)/2. If d>=9 then y<=4/9 and the modulus is >=(N-2)5/18-4/9>9. If d=3 and u=2, y<=4/3 gives modulus >=(N-2)/3-4/3>9. If d=3,u=1, rank two has y<=4/(3p)<=4/111 and again modulus >9. For rank one N=p, d=3,u=1, y=1+(r+1)/(3p), y-1>=1/p (r=2 mod3), y<=4/3. Since D=9, L>=12 and 2L<=N-1; the stronger C_e/L>=(N-2)(N-3)(N-4)/24 gives modulus >=(N-2)(N-3)(N-4)/(24N)-4/3>9 at N>=37. For example each of the three factors is >=4N/5, which proves this strict inequality directly. All u<3 are excluded. For u=3 and noncentered v, the P endpoint deviation is at least phi(d), while V=0. But A>3: B_e>=C(N-2,2), L+1<=(N+1)/2 and N>=37. This contradicts periodicity with osc(Q_D)<=3. So the top D is aligned in the prime-power case too.

At alignment with D>3, (2),(3) have zero primitive Fourier coefficients. Equation (9) at e=D therefore forces hat Q_D(eta)=0 for every primitive eta of order D. The s=3 row has zero primitive coefficient because it is invariant under translation by D/3. For s=1,2, set zeta=eta(1); the Fourier coefficient is the sum of the two geometric progressions

    (1-zeta^(-1)) sum_(s=1,2) 1/(zeta^(-1/(2sp))-zeta^(1/(2sp))).

Here all inverses are modular, and the formula uses D|k+1 and J=-1/2 mod D. The two summands cannot cancel: their denominators have moduli |1-x^2| and |1-x| for the primitive Dth root x=zeta^(1/(2p)). Equality would imply |1+x|=1, hence x a primitive cube root, contradicting D>3. The common factor is nonzero. This is the final contradiction, including all D divisible by 3 with D>3.

If D=3, reduced size forces g=p (rank two). Alignment and r<p give full raw triangle constant on C3 as in Section 4. The omitted p and 2p rows are paired: their interval length remainders modulo 3 are 2p and p, one 1 and one 2, their j-residues sum to 2, and the pair has exactly one extra count. The omitted 3p row has length r+1 divisible by 3. Thus S is constant on the entire C3 with value T/3 (its sum is T by the same row-mass argument). Equation (5) forces p|M, since its bracket has denominator dividing 6 and p>=5. Reducing T= k(k+1)/2-(3p+3r+3) modulo p gives p|(r+1)(r-6). But r=2 mod3, 1<=r<p: r=6 is impossible, and r=p-1 would require p=0 mod3. Hence D=3 is impossible as well.

## 8. Exact finite remainder p<=31, no order or rank cutoff

For p=5,7,11,13,17,19,23,29,31 the starting rank bound R<=2 applies. From (1), m>=9 and M0<=T give

    m<=3+floor((3B0+2T/3)/C0).

Enumerate all r=1,...,p, g=1 or p, positive odd multiples h of 3 with gh<=that bound, all prime factors of h less than p, and 2k<=pgh-3. Retain M0<=T. This is an analytic finite bound, not a chosen cutoff on |H|. For inside target enumerate each odd D>=3 dividing h with D<k, each power q=3^a dividing h, and the two possibilities for the image of b_H in H/3H. For trivial image, qD divides h and C(w)=C0 for every w in B. For nontrivial image, 3|D and qD/3 divides h; on B C(w) is exactly the raw p-unit short triangle in C3 with target J mod3 and slope w mod3. These conditions follow by intersecting B with 3H; they may overinclude types but omit none. Test the necessary (1) for every complete slope w=2,...,D-1, using the exact interval count 1+floor((k-i-j0)/D) when j0=(J-iw mod D)<=k-i, zero otherwise. Use floor/ceiling bounds per row for preliminary screening. The exact enumeration has 5,142 direction-order profiles, 9,511 image/quotient profiles, 33 interval-admissible profiles, 337 target tests, and six survivors of every complete B-slope:

    (p,r,h,g,D,q,image,J) = (13,5,33,1,3,3,nontrivial,J), J=0,1,2;
                           (17,1,507,1,3,3,nontrivial,J), J=0,1,2.

Each is impossible: H/B has respectively a coset of order 11 or 13. Since b_H has nontrivial image and q=3, translate a representative of that coset by b_H to get the same image as 2b_H modulo 3H. Its C(w) equals C(2b_H). But only i divisible by 11 or 13 can contribute, so its S(w) is at most the sum of ceilings (k-i+1)/3 over those p-unit rows, respectively 25 or 29. At 2b_H the required S is respectively 311 or 440/441, always strictly larger. Contradiction.

For outside target the first A131 reduction forces g=1,M0=0. The very same bounded enumeration of (p,r,h) leaves just (7,4,9), (11,5,21), (13,8,9), (19,12,9), (31,20,9). Groups of order 9 are C9 or C3^2 and of order 21 are C21. For all nonzero b and all t outside <b>+3H, test (1) directly on these finite tuple groups at every complete w; 324 such profiles have no survivor. Together with the preliminary nonzero-active-target and rank exclusions, this exhausts every small-prime case. The [exact Python certificate](../sims/thirdband3_complete131.py) implements the stated bounds, checks all survivors by the outside-coset argument, and includes independent integer/cyclotomic diagnostics of (7), the projected Q formula, the weighted short-triangle identity and the order-three coefficients. [Lean scalar checks](../sims/ThirdBandThreeComplete131.lean) check 17 declarations under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true (four axiom-free; the others use only propext and Quot.sound). Python reports 1,152 exact cyclotomic higher-order-vector checks, 496 singular-row projection checks, 720 weighted-triangle checks, 7,050 order-three rational-coefficient checks, and all finite cases above PASS. The group/Fourier arguments and Python enumeration remain analytic/computational, not an end-to-end formalization.

## Scope and next work

The zero largest-primary deletion direction is now closed for the entire third band (3p,4p], for every odd mixed-prime abelian group, every target and arbitrary rank. This is a companion result, not a resolution of the full mixed-prime singleton classification. In this band the remaining direction branch is b_A nonzero; the fourth band and larger sizes are separate. The quotient vector (7) applies at arbitrary sizes in cyclic complementary groups and should also sharpen high-order signals elsewhere. No independent review or external priority claim is made.
