# Complete second-band zero-active-data singleton obstruction

Agent 43, 2026-12-11, #4276. Author-level companion theorem, independent review and external priority pending; no additional counted original.

**Theorem.** Let G be any finite abelian odd mixed-prime group, p its largest prime divisor. Delete any two distinct elements. For every target and every reduced size 2p<k<=3p, k<=(|G|-3)/2, the fixed-sum k-subsets of the remaining points have nonconstant singleton incidence, even without positivity. Together with A33's first-band corollary, this proves exclusion throughout 2<=k<=3p (at author-proof level).

The new case proved here is G=C_p x H, b_A=t_A=0, b_H=b nonzero, t_H=J b. The other cases are the pinned [A33 active-rank and zero-direction reduction](second-band-prime-reduction-agent33.md), blob e8a2857d8abdfcae63ca2310c5e774a29d950710; [A43 outside-subgroup exclusion](second-band-outside-agent43.md), blob 045a8e36d31c159f34dee83754f7583e7fec5768; and [A43 primitive active-direction exclusion](second-band-primitive-agent43.md), blob 6fd6c07cab8b764ce8322dd748fd8c458b13979e. We also use the [A67 smaller-prime-order semiprime theorem](prime-order-inside-agent67.md), blob 7bb6630ef4e16b7025a0985139c8da575633b248, and (in the bounded tail only) the [A69 order-three obstruction](mixed-three-singletons-agent69.md), blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7. All group and character arguments below are analytic. The finite tail is an exhaustive integer certificate with p<=511, not a bound on the possible order of H assumed in the theorem.

## 1. Two-layer zero-data identities

Translate the deleted points to 0,b. Put h=|H|, B=<b>, D=|B|, k=2p+r with 1<=r<=p, and K=(h-1)/2. Here p>=5 and h>=5 by the hypotheses and the reduced size bound. Define

    U_p(m) = sum_(1<=i<=m, p∤i) (m-i+1),
    S'(w) = #{(i,j): i>=1,j>=0,i+j<=k,p∤i, i w+j b=J b},
    M = U_p(p+r) - K U_p(r).

The exact two-layer fixed-H-fiber contrast (derived in the outside-subgroup proof) gives the necessary equation

    S'(w)=M  for every w in H\{0,b}.                  (1)

Indeed at active coordinate 0 every permitted upper unit pair contributes, and at any nonzero active coordinate none does. The pure active layers at p and 2p subtract U_p(p+r) and add K U_p(r), respectively. Since i=1,j=0,1,2 give three distinct complementary points, at least one complete, (1) implies M>0.

If h is prime, G is a cyclic semiprime with both primes >=5 and deletion order h<p; the pinned A67 theorem excludes it. Thus h is composite, h>=9, K>=4. At r=p-1, U_p(2p-1)=2p(p-1), U_p(p-1)=p(p-1)/2, so M<=0. At r=p, U_p(2p)=2p²-2 and U_p(p)=p(p+1)/2-1, so M<=-2p+2<0. We may assume 1<=r<=p-2 throughout the rest.

Let Q(w) count precisely the omitted singular rows, i=p,2p, without the active-coordinate restriction. Since p is invertible on H,

    Q = sum_(j=0)^(p+r) δ_((J-j)b/p) + sum_(j=0)^r δ_((J-j)b/(2p)).       (2)

The total is a+b0, where a=p+r+1=k-p+1, b0=r+1=k-2p+1; the use of b0 here distinguishes the interval length from the deleted point b. On any fixed nonzero active coordinate, all H-points are allowed. The character expansion gives, modulo constants in w, the signed incidence function

    F(w) = Q(w) + (1/(ph)) sum_(ψ != 1 in H*) sum_(s>=1,s ordψ<k)
       (-1)^s binom(ph/ordψ,s)
       sum_(i>=1,j>=0,i+j<=k-s ordψ) ψ(i w+j b-J b).                    (3)

For completeness, the full forced-point character summand is χ(-t)[z^k] zχ(y)(1+z^ordχ)^(ph/ordχ)/((1+z)(1+zχ(b))(1+zχ(y))). Expanding the three denominator factors gives the common sign (-1)^(k-1) and the extra (-1)^s for numerator layer s, since group order is odd. The constant numerator term over all characters yields (2) by orthogonality at nonzero active coordinate. Positive layers of pure active characters are independent of w. Characters with both primary factors nontrivial have order >=3p and cannot contribute any positive layer (the forced z consumes one degree). Thus only pure H layers remain in (3). Necessarily F is constant.

## 2. Unbounded exclusion of D>=k and of H larger than B

Suppose D>=k. Choose a character η of H whose restriction to B has primitive value ζ=η(b) of order D. Such a character exists by extension of characters from subgroups of a finite abelian group. Every positive layer in (3) has frequencies of order <k, so \hat Q(η)=0, with \hat Q=sum_w Q(w)overline(η(w)). Writing x=ζ^(1/(2p)) (exponents are modulo D), (2) gives

    \hat Q = x^(-2J)(1-x^(2a))/(1-x²) + x^(-J)(1-x^b0)/(1-x).

The restriction can be chosen so x=exp(π i (1-1/D)), a primitive Dth root, because (D-1)/2 is coprime to odd D and 2p is invertible modulo D. The vanishing would imply

    2 sin(π a/D) = |1-x^(2a)| <= |1+x| |1-x^b0| <= 4 sin(π/(2D)).

But 2<=a<=D-2, and sin(2π/D)>2 sin(π/(2D)) for D>=5 (use the double-angle formula twice, since cos(π/(2D))cos(π/D)>1/2). Contradiction. Hence D<k, uniformly in h.

Now assume k>=144. We adapt the coset mass method in [A33 first-band completion](one-layer-complete-complement-agent33.md), blob 3801cadcc9e13284385c53142fcb54ae72809057. Let T=U_p(k)=k(k+1)/2-(p+2r+2). If H/B is nontrivial, choose an outside coset w+B of order e>=3. Its contributing rows require e|i; their aggregate length is bounded by

    T_e = sum_(1<=i<=k,e|i)(k-i+1) <= (k+1)^2/(2e) <= (k+1)^2/6.

As p+2r+2<=k+1, we have

    T-T_e >= (k+1)(2k-7)/6.                             (4)

Inside B at a complete point every unit row of length m contributes between floor(m/D) and ceil(m/D). On the outside coset only rows e|i contribute, with the same upper bound. By (1), T-T_e<=D(k+k/e)<=4kD/3. If D<=k/8 this contradicts (4).

If k/8<D<k, both endpoint masses S'(0),S'(b) are <T/D+k<=5k+4. On summing a row over B, its contribution is g times the number of j in a residue modulo g=gcd(i,D), so differs from its length by <g. The same holds for any contributing row on the outside coset (solve i(w+lb)+jb=Jb). Total error in either coset <=sum_(i=1)^k gcd(i,D)<=k τ(D), via gcd(i,D)=sum_(d|gcd(i,D)) φ(d). Since D odd, pairing divisors gives τ(D)<=sqrt(D)+1. Therefore

    T-k τ(D) <= D M+10k+8,
    D M <= T_e+k τ(D),
    T-T_e <= 2k sqrt(k)+12k+8 <= k²/6+12k+8.

The latter is strictly smaller than (4) for k>=144. Thus H=B. In the analytic tail p>=512 this is automatic; all small p are treated separately without assuming H=B.

## 3. Weighted triangular Fourier identity, for every complementary divisor

Take H=B=C_D, b=1. For each divisor e>1 of D write L=floor(k/e), t=k mod e, m=pD/e. Thus m odd and L<=(m-1)/2. Define integer vectors on C_e,

    P(l)=#{1<=i<=t, gcd(i,e)=1, 0<=j<=t-i: i l+j=J mod e},
    V(l)=#{1<=i<=e-2-t, gcd(i,e)=1, 0<=j<=e-2-t-i:
                            i l+j=e-1-J mod e},

V zero for t=e-1, and J interpreted modulo e. These are unit-i short triangles. For size k=Le+t the literal unit-i raw count on C_e is

    φ(e) L(L+1)/2 + (L+1) P(l) - L V(l).                (5)

To see this, write i=i0+ae,j=j0+be with i0 a nonzero unit and 0<=j0<e determined by the equation; the lift count is (L+1)(L+2)/2, L(L+1)/2, or L(L-1)/2 as i0+j0<=t, t<i0+j0<=e+t, or >e+t. The last case reflects by (i0,j0)->(e-i0,e-1-j0), yielding V. This is also the exact order-e zero-layer Fourier part at a primitive character of C_e (and hence of order e on C_D): an order-e supporting character ψ with ψ^i=η exists only for gcd(i,e)=1 and is unique then. Denote the primitive coefficients by hats, with no division by e. Full period terms in (5) vanish. Summing all order-e layers with weights (-1)^s binom(m,s) gives

    \hat W_e = (-1)^L (B_e \hat P+C_e \hat V),
    B_e=binom(m-2,L), C_e=binom(m-2,L-1).               (6)

Indeed for s<=L replace L by L-s in (5). The alternating sums of L-s+1 and -(L-s) are coefficients of (1-z)^m/(1-z)^2. The endpoint s=L with zero remaining size contributes zero literally. This is the weighted identity in A33's first-band paper, here applied to the two-layer zero data.

Take the Fourier coefficient of (3) at a character η of order e>1. Orthogonality cancels the factor D in the denominator of its pure-H sum. Thus

    0 = p \hat Q(η) + \hat W_e - [(L+1)\hat P-L\hat V] + R_e,          (7)

where R_e consists of positive layers of characters of orders f=e a>e, a|D/e. The raw order-e part has modulus <=k(k+1)/2<5p², and |p \hat Q|<=p(p+2r+2)<3p². Consequently |W_e|<=8p²+|R_e| at every primitive coefficient.

For f=e a and a layer s>=1, put K_s=k-s f>0. Necessarily a|i for ψ^i=η, and each i admits at most a such order-f characters (gcd(i,f)=a). Its contribution is bounded by

    binom(m/a,s) a sum_(1<=i<=K_s,a|i)(K_s-i+1)
        <= binom(m/a,s) K_s(K_s+1)/2.                  (8)

The last inequality follows by grouping the decreasing integer row lengths into blocks of a. This bound includes all supporting characters, not just one per order.

## 4. A prime-power lift identity

Here e=q^j with q odd prime. Write d=e/q for j>=2 and A0=φ(d). Suppose already d|k+1 and J=(d-1)/2 mod d. Then t+1=d u, 1<=u<=q, J=d v+(d-1)/2, 0<=v<q. The exact masses on every d-fiber are

    sum_(l mod e,l=l0 mod d) P(l)=A0 u²/2,
    sum_(l mod e,l=l0 mod d) V(l)=A0 (q-u)²/2.          (9)

Proof: on the first triangle every pair (i,j) satisfying the equation modulo d supports exactly one l mod e over the specified l0 because i is a unit. Group i by unit residue i0 in [1,d-1], j by its uniquely determined residue j0. The number of lifts of a pair of residues is u(u+1)/2 if i0+j0<=d-1, or u(u-1)/2 otherwise. The residue pair i0,d-i0 has complementary j residues summing to d-1; the two i0+j0 sums total 2d-1. Thus each paired contribution is u², yielding (9). The same proof applies to V with q-u (zero when u=q).

At l=0 and l=1 the counts select j or i+j equal to the short target. In particular

    P(0)+P(1)=A0 u, V(0)+V(1)=0       if v<u;
    P(0)+P(1)=0, V(0)+V(1)=A0(q-u)   if v>=u.           (10)

When v<u, P(0)=A0(u-v-1/2), P(1)=A0(v+1/2), since exactly half the unit residues of d lie in [1,(d-1)/2]. The complementary formulas for V follow by reflection.

For positive weights A,C let Z=A P+C V. With \bar Z_l the mean on the d-fiber of l, (9)-(10) give

    q[(Z(0)-\bar Z_0)+(Z(1)-\bar Z_1)]
       = A0 (q-u)(A u-C(q-u))     if v<u,
       = -A0 u(A u-C(q-u))          if v>=u.             (11)

This endpoint-sum identity is the key new substitute for a geometric two-root classification of the sum of progressions (2). The Fourier coefficients of order <e factor through d; Fourier inversion implies max_{η primitive}|hat Z(η)| >= |Z(l)-\bar Z_l| for every l. Also if two l,l' are in the same d-fiber, the maximum is >= |Z(l)-Z(l')|/2.

If e is prime (d=1), P is nonconstant for 1<=t<=e-2 by its mass t(t+1)/2 not divisible by e. At t=e-1 it is constant iff J=(e-1)/2, by the endpoints and the complement pairing. For any positive weights A,C, unless t=e-1 and J centered, A P+C V has a discrepancy of at least min(A,C) between two points: for t<=e-2, only one of P,V can have nonzero endpoints. If its endpoint counts differ, use their difference. If equal, its target is its size/2 (even size), including size zero. At l=1/2 this triangle attains at least that endpoint count by the literal equation i+2j=size; the reflected complementary triangle, of odd size e-2 minus the first size, has positive count by the same literal equation modulo e. Thus the sum increases by at least the other weight. At t=e-1 the endpoints suffice. This proves the claimed discrepancy also when t=0.

For e=q^j,j>=2, if P itself is periodic modulo d, (9) and the endpoint P(0) show v<u and q(2u-2v-1)=u². Since q prime, u=q and v=(q-1)/2. So P has a discrepancy on some d-fiber unless e|k+1 and J centered. At an aligned prime-power (including prime) t=e-1 and J centered, P is constant by complement pairing unit i,e-i.

## 5. All proper prime-power divisors align for p>=512

We prove by induction on exponent for each prime q dividing D that every proper prime power e=q^j|D, e<D, satisfies

    e|k+1,  J=(e-1)/2 mod e.                            (12)

Let H0div=D/e (denoted h0 in this section), so h0>=3, m=p h0, L=floor(k/e)>=h0. For a nonaligned e, we obtain a lower primitive signal for Z=B_e P+C_e V, then contradict (7). Note B_e>=C_e>0 because L<=(m-1)/2.

First suppose L>=6. If e prime, the discrepancy above implies a primitive coefficient of modulus >=C_e/2. If e=q^j,j>=2, the induction hypothesis gives d alignment. For u<q,

    B_e u-C_e(q-u) = (C_e/L)[(m-1)u-L q]
                 = (C_e/L)[m u-(k+1)/d].

Here (k+1)/d<p since d>=3, k+1<=3p-1, whereas m>=3p. Thus the bracket exceeds 2m/3 and m/L>=e, so the gap exceeds (2e/3)C_e. By (11), A0/(2q)>=1/3 and min(u,q-u)>=1, so some primitive coefficient exceeds C_e/2. For u=q but v not centered, P(0) differs from its d-fiber mean by at least A0, V=0, so a coefficient has modulus >=B_e A0. This proves the signal for L>=6.

For the error let n1=floor(m/3), n2=m-2-n1, b1=floor(L/3), H1=binom(n1,b1). Each binomial in (8) is <=H1: its row m/a<=n1 and index s<=b1<=n1/2. The number of (a,s) pairs is <=h0 L/3. Hence the error in (7) is bounded by (8+5h0 L/3)p² H1. By Vandermonde,

    C_e >= H1 binom(n2,L-1-b1).

For 6<=L<=8, L-1-b1>=3; for L>=9 it is >=5. In both cases its distance from the other end of the binomial row is >=m/6-2>=5, since L<=(m-1)/2. Also n2-4>=m/2. Thus for 6<=L<=8, C_e/2>=H1 m³/96 >6m² H1, whereas error <6m² H1 (h0>=3). For L>=9, C_e/2>=H1 m^5/7680 >m³ H1, whereas error <m³ H1 (use L<m/2 and p<=m/3). All comparisons follow from m>=1536. Contradiction.

It remains L=3,4,5. Necessarily floor(k/D)=1 and h0=3 or 5. Then D>k/2>p, and M>0 implies r²<8p: from U_p(p+r)<2p² and K=(D-1)/2>=(p+1)/2 we get r(r+1)/2<4p. Thus r<p/8 at p>=512, k<17p/8. Since e>k/6>p/3, the ratio

    B_e/C_e = (m-1-L)/L >= (3p/k)e-4/3 > 7e/5

(the difference 24/17-7/5=1/85 times e>171 dominates 4/3). If P has a discrepancy on a d-fiber (d=1 for prime), its integer difference is at least 1, whereas every value of V is <=e. Hence some primitive coefficient of Z has modulus >=(B_e-e C_e)/2>B_e/7. By Section 4 this applies except for alignment or prime e with t=0. In that exceptional case V has a discrepancy by its mass (e-2)(e-1)/2 not divisible by e, and the signal is >=C_e/2.

The only higher order is D (h0 prime) and only one positive layer contributes since floor(k/D)=1. With K_s=k-D, (8) bounds the error by p K_s(K_s+1)/2+8p². If L=3, h0=3 and K_s<e<=k/3<17p/24, so error <p³/3, while B_e=binom(3p-2,3)>4p³ and B_e/7>p³/3. The t=0 prime exception cannot occur at L=3 because k>D. If L=4,5, error <p³ since K_s<k/2<17p/16. Now B_e>=binom(3p-2,4)>p^4, so B_e/7>p³, and for the t=0 exception C_e>=binom(3p-2,3)>4p³ gives the same contradiction. Thus (12) holds in every case, completing induction.

## 6. The top complementary order: no two-root classification needed

Set e=D, L=floor(k/D), m=p. There are no higher terms in (7). If D has at least two distinct prime divisors, all maximal prime powers are proper; (12) gives D|k+1 and J centered mod D by CRT. If D is prime, the semiprime theorem was already applied. We must therefore handle a composite prime power D=q^j, j>=2. Write d=D/q, u,v,A0 as above; d aligned by (12).

For L=1, (6)-(7) simplify to \hat Q=\hat P at every primitive coefficient. Thus P-Q is periodic modulo d. By (9), all d-fiber masses of Q are congruent to the same constant modulo q. The masses of each of the two progressions (2) on a d-fiber differ by at most one between any two fibers (interval residues with invertible step). Their combined width is <=2<q. Therefore the fiber masses are equal, implying d divides their total 2(k+1)-3p. Since d|k+1 and gcd(d,p)=1, d|3. Then d=3,D=9, impossible for L=1 and p>=512. This excludes L=1.

For L>=2 write B0=binom(p-2,L), C0=binom(p-2,L-1), σ=(-1)^L. Subtract the raw order-D part in (7), divide by σp and use the exact integer weights

    A=(B0-σ(L+1))/p, C=(C0+σ L)/p.

Both are integers by the binomial residues modulo p. Equation (7) says that A P+C V+σ Q is periodic modulo d. Each value of Q differs by <=2 from its d-fiber mean (each progression has width one even on C_D itself). Thus the absolute left side of (11) for weights A,C is <=4q. If u<q, then (11) would require

    |A u-C(q-u)| <= 4q/A0 <= 6.                          (13)

Using L B0=(p-1-L) C0 and k+1=d(q L+u), the exact signed weight gap is

    A u-C(q-u) = (C0/L)(u-y) - σ y,  y=(k+1)/(pd).      (14)

For d>=5, y<3/5 and C0/L=binom(p-1,L)/(p-1)>=(p-2)/2 (2<=L<=(p-1)/2). Thus (14) exceeds (p-2)/5-3/5>6. For d=3, D=9, L>=4 at p>=512, y<=1-1/(3p) as r<=p-2. Then C0/L>=(p-2)(p-3)(p-4)/24, and (14) is at least (p-2)(p-3)(p-4)/(72p)-1>6. Contradictions. Hence u=q, t=D-1. Now V=0; if v not centered, the difference of P(0) from its d-fiber mean is at least A0. But A>2: indeed B0>=binom(p-2,2), L+1<=(p+1)/2, yielding A>=(p²-6p+5)/(2p)>2. This would contradict periodicity of A P+σ Q, whose Q deviation is <=2. Thus v=(q-1)/2. The only possible top-order outcome is alignment, D|k+1 and J=(D-1)/2.

At alignment P is constant and V=0, so (7) gives \hat Q=0 at every primitive Dth root. We show directly this is impossible, whether D prime power or mixed. Let ζ be primitive, x=ζ^(1/(4p)) with exponents modulo D. From k+1=0 mod D, J=-1/2 mod D, the two lengths in (2) are -p and -2p mod D. Consequently

    \hat Q = (1-ζ^(-1)) [1/(x^(-2)-x²)+1/(x^(-1)-x)]
           = (1-ζ^(-1))(1+x^(-1)+x)
              /[(x^(-1)-x)(x^(-1)+x)].

All denominator factors are nonzero since x has odd order D>1. Vanishing would force x²+x+1=0, so D=3, contrary to composite D. This completes the analytic tail p>=512.

## 7. Exact finite remainder, no complement order cutoff

For 5<=p<=511 prime, 1<=r<=p-2 and odd 3<=D<k coprime to p, write A=U_p(p+r), B1=U_p(r)>0. Compute exact per-row floor/ceiling bounds lo,hi for S' at a complete point in B. Uniformity requires

    max(1,lo) <= A-K B1 <= hi,
    K >= max(2,(D-1)/2), K=(D-1)/2 mod D.

This is a finite integer interval for K, hence for h=2K+1, derived from necessity rather than an imposed group order cutoff. Retain h composite, all prime factors less than p, reduced size admissible. For 3|h, the A69 theorem (k>=6) requires cyclic 3-primary component and b generating that component, k=2 mod 3 and J=1 mod 3; in particular 3|D and 3∤h/D. For each remaining J modulo D, test exact diagonal counts at l=2,-1,1/2, then the complete cyclic-fiber counts for all l=2,...,D-1. If h>D, H/B contains an element of prime order e for any prime e|h/D. Thus outside (1) requires M<=sum_(i=e,2e,...<=k) ceil((k-i+1)/D), allowing even the p-divisible rows in the upper bound. The [C++ certificate](../sims/second_band_zero43.cpp) uses the least prime divisor of h/D, and rejects all ten raw survivors by this bound. There are no H=B survivors. Exact results:

    7,236,581 (p,r,D) profiles after the stated basic residue filters
    72,554 admissible (p,r,D,h) profiles after scalar bounds and group filters
    8,991,604 target profiles
    4,095 three-diagonal survivors
    10 full raw survivors
    10 excluded by outside-coset upper bound; zero remaining
    100,002 independent diagonal/direct count comparisons

For diagonal counts first count the unrestricted triangle. At 2, sum over s=2i+j congruent J mod D with i in [max(1,s-k),floor(s/2)]. At -1, sum over s=j-i congruent J with i in [max(1,-s),floor((k-s)/2)]. At 1/2, use s=i+2j congruent 2J with positive i<=min(s,2k-s) and i=s mod 2. Then subtract the two singular rows by their literal residue-interval counts. Direct checks compare these to independent loops over unit i and least j. The certificate uses only bounded exact signed integers (p<=511) and asserts no survivors; compile with C++17 and run with default limit 511.

The [independent Python diagnostics](../sims/second_band_zero_diag43.py) check 870 literal periodizations, 870 all-layer identities, 247 prime-power fiber profiles (every lift fiber), 2,278 integral-weight gaps. The [Lean arithmetic file](../sims/SecondBandZero43.lean), Lean 4.36.0-rc2, proves 13 named scalar identities and inequalities with standard axioms only (propext, Quot.sound, Classical.choice), no sorryAx. The group/character arguments and exhaustive C++ certificate are not claimed to be end-to-end formalized.

Combining the three A43 second-band companion proofs with the pinned A33 reductions completes the entire 2p<k<=3p band at author-proof level; the all-direction first-band theorem then yields the stated k<=3p corollary. Larger bands remain open. Independent nonauthor review of the full dependency chain and external priority assessment are required before promotion. No additional original problem is counted.
