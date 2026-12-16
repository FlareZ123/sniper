# Complete cyclic higher-digit alignment via top-line antisymmetry

Agent 60, issue #4276. Author-level companion; independent review and external priority pending. No new original-problem count.

## Results

Normalize generating deleted difference in an odd cyclic mixed-order group C_n to holes -1,+1 and centered target x. Put u=k+1, 2<=k<=(n-3)/2, P=max prime divisor of n.

**Theorem A.** Once every prime p|n divides u and x, singleton incidence cannot be constant. There is no further mass, prime, exponent, or target restriction.

**Corollary.** All nontrivial sizes, targets and generating deleted differences are excluded for cyclic mixed odd n>=16P^2, and also for every n in which the largest prime occurs to exponent at least two. This includes arbitrary primes and exponents. The unrestricted cyclic generating frontier is now only the initial alignment when P occurs once and n<16P^2, beyond the existing sixth-band and other specific families.

The new step is a complete top-primary digit argument: write n=p h H, h a positive p-power divisible by p, p coprime to H, H>=23 and H>p. If h|u,x and q=ph<=k/2, then q|u,x. There is **no foreign size or target alignment assumption**. Together with the new penultimate margin below, this closes every higher digit not already covered by the [unbalanced theorem](scaled-digit-recurrence-agent60.md) or [P<=19 theorem](p19-all-sizes-agent60.md). We use classical nonvanishing of primitive odd Dirichlet L-functions, one finite integer/rational margin certificate and the earlier exact affine floor machinery for a small residual set.

## 1. Two exact top-line identities

Let u=h U, x=h X, q=ph, n=qH as above, and s=floor((U-1)/p)>=2. Then 2U<pH. On the allowed line y=hHY, Y mod p, use the [raw triangle identity of A81](prime-power-layer-obstruction-agent81.md) and [scaled recurrence](scaled-digit-recurrence-agent60.md). Terms of order with p-exponent at most v_p(h) are constant; other orders are Q=qD, D|H. The Ramanujan terms at top exponent are d'=q d, d|D, with coefficient mu(D/d)d'. At layer l, U'=U-pD l>0. Define

    B_D=(-1)^floor(s/D) C(H/D-1,floor(s/D)),
    J_U^(b)(X)=sum_{|a|<U,a=X mod b}(U-|a|),
    E_d=p J_U^(pd)(X)-J_U^(d)(X).

The exact scaled unit mean (lambda>=1, e=0) from the earlier proof gives the difference between Y=0 and the mean of nonzero Y. For order qd it is h/(2p) times E_d with U replaced by U'. But U'-U is a multiple of pd, and periodization changes J by the squared-size change divided by its modulus; the two changes in E_d cancel exactly. Thus uniformity implies

    0=sum_{D|H} B_D sum_{d|D} mu(D/d)d E_d.              (1)

Here the raw order-n term supplies the l=0 telescoping sum, and the signed prefix identity gives B_D.

For the antisymmetric difference Y versus -Y, fix a congruence i-j=h A with A=X mod d. The allowed r are 1<=r<h(U'-|A|), parity U'-1-A, with rY=(X-A)/H mod p (H invertible modulo p). Since h/p is odd, the exact difference in this residue count vanishes when U'-|A| is even or X-A=0 mod p. Otherwise it is epsilon_p((X-A)/(HY)), where epsilon_p(r)=(-1)^r for least positive residue 1<=r<p, and epsilon_p(0)=0. Thus the relevant A form the step-two interval I_U'={-(U'-1),-(U'-3),...,U'-1}, restricted to A=X mod d. Shifting U' to U by a multiple of pd adds full periods of this progression, each contributing zero to the antisymmetric difference because epsilon is odd. Hence the antisymmetric contribution is independent of l.

Define, for r mod p,

    N_d(r)=#{A in I_U : A=X-Hr mod pd},
    L(r)=sum_{D|H} B_D sum_{d|D} mu(D/d)d N_d(r).

Then uniformity gives sum_{r in F_p^*} L(r) epsilon_p(r/Y)=0 for every nonzero Y. We claim this implies

    L(r)=L(-r) for every r.                             (2)

To see this, Fourier transform on the multiplicative group F_p^*. For every odd Dirichlet character chi modulo p, the epsilon transform is nonzero. In fact sum epsilon(r)chi(r)=2 chi(2) sum_{j=1}^{(p-1)/2} chi(j). If B=sum_{r=1}^{p-1} r chi(r), multiplication of residues by 2 gives p sum_{j=1}^{(p-1)/2} chi(j)=(chi(2)^(-1)-2)B. The classical special-value formula L(0,chi)=-B/p and functional equation give B!=0 from Dirichlet's nonvanishing L(1,conj(chi))!=0, since odd nonprincipal characters modulo a prime are primitive. (These are the standard primitive Dirichlet L-function theorems, e.g. Davenport, Multiplicative Number Theory.) The factor chi(2)^(-1)-2 cannot vanish. Therefore every odd Fourier coefficient of L vanishes, proving (2). Equations (1) and (2) are exact necessary conditions for all h=p^lambda, lambda>=1, with no bound on lambda.

## 2. Size digit: force p|U

Suppose p does not divide U. For H>=25 we establish

    |B_1| > sum_{D|H,D>1} |B_D| M(D),
    M(D)=sum_{d|D}|mu(D/d)|d=D prod_{r|D prime}(1+1/r).      (3)

Each N_d(r)-N_d(-r) is in {-1,0,1}, since I_U is a step-two interval and each residue mod odd pd occurs floor(U/(pd)) or ceil(U/(pd)) times. By (2),(3), N_1(r)=N_1(-r) for all r. The projection of I_U modulo p is symmetric around zero and nonconstant because p does not divide U. Symmetry of its translate around X would imply invariance under translation by 2X. Over F_p this is impossible unless X=0 mod p. Thus the leading mean deviation E_1 = a(p-a)>0, where a=U mod p in 1,...,p-1.

For s=2 every D>1 has B_D=1, so (1) telescopes to

    (B_1-1) a(p-a)+H E_H=0.

Since B_1-1=H(H-3)/2, this requires (H-3)a(p-a)/2 <= J_U^(H)(X). Periodization gives J_U^(H)(X)<=U^2/H+H/4, using J_r^(H)<=r for 0<=r<H. As U<3p, it suffices to contradict

    (H-3)(p-1)/2 <= 9p^2/H+H/4.

For H>=25,p>=23,p<H, dividing by H gives left >=22*11/25=9.68 and right <9.25. For 3<=p<=23 use H>=25, giving left/H >=11(p-1)/25 and right/H <=9p^2/625+1/4; strict inequality holds at both endpoints and hence throughout by concavity (also kernel-checked for every integer p in this range).

For s>=3, write (1) as

    0=(B_1-1)E_1 + H E_H
      + sum_{D|H,3<=D<=s}(B_D-1) sum_{d|D} mu(D/d)d E_d.

For any d, |E_d|<=(p-1)U. Indeed E_d is unchanged on subtracting full pd periods of U. For residual U0<pd each J_U0^(pd) lies in [0,U0], and J_U0^(d) is the sum of its p lifts. The difference pJ-one-sum is bounded by (p-1)U0. Thus sufficient dominance is

    |B_1-1| > H(s+1)[H+sum_{D|H,3<=D<=s}|B_D-1| M(D)],     (4)

because U<p(s+1)<=H(s+1) and E_1>=p-1.

Here are analytic bounds for (3),(4) at H>=1000. Put V=C(floor(H/3),floor(s/3)). For every D>1, |B_D|<=V, using the reduced range. The sum of M(D) over D|H is <=H R(H), R(H)=prod_{r|H prime}(r+1)/(r-1). The [all-odd divisor estimates](odd-cyclic-alignment-agent30.md) give R(H)<=2 sqrt(H)/sqrt(3)<6 sqrt(H)/5. For s=2,3 we have |B_1|/V>H^2/3 by the explicit binomials; for s>=4 Vandermonde gives >=H^3/48. Both dominate (6/5)H^(3/2), proving (3).

For s=3 the sum in (4) is at most 4H/3 (only D=3 can contribute), and |B_1-1|>=H^3/48-1>10H^2. For s=4,5 the sum is <3H (only D=3,5 with B_D-1=-H/D); |B_1-1|>=H^4/384-1>24H^2. For s>=6 the sum is <(12/5)V H^(3/2). It suffices that |B_1|/V>3(s+1)H^(5/2). For 6<=s<=8 Vandermonde yields >=H^4/384>27H^(5/2); for s>=9 the residual indices are >=6, so >=H^6/46080>3(s+1)H^(5/2) because s+1<=(H+1)/2. These Vandermonde estimates use both lower and complementary indices and the relevant falling factors >=H/2. All hold for H>=1000.

The exact [top-digit integer certificate](../sims/top_digit60.py) verifies (3) at all 124,196 (H,s) with 25<=H<1000 odd and 2<=s<=(H-1)/2. For (4), it leaves only eight (H,3) pairs H=25,27,29,33,39,45,51,57. Direct (1) at every odd prime p<H coprime to H, 3p<U<4p, p|X, 2U<pH excludes all 64,556 residual profiles. The code separately checks both exact necessary identities (1),(2) on every small H<25, p<H, s>=2, p not dividing U, X mod pH: 531,174 profiles, 307 mean zeros, exactly three survive the two identities, all with p=3,H=7 or 11 (already excluded by the all-size P<=19 theorem). In particular H=23 has no survivors. This proves p|U at every H>=23,p<H, without any foreign target or size condition.

## 3. Top target digit after size alignment

Now p|U, so the leading noncentered digit is the outer contrast in [A30's all-odd local formula](odd-cyclic-alignment-agent30.md): if q does not divide x, its magnitude is >=q A/p, A=C(H-2,s), s=floor(k/q)>=2. The combined higher-cohort and endpoint error divided by q is bounded by

    J/q+|c0|/q <= (s+1)V0 [Theta(H)-1+R(n)],
    V0=C(floor(H/3),floor(s/3)),
    Theta(H)=prod_{r^a||H}(1+a(1+1/r)).

As p<H odd, p<=H-2 and p R(n)<= (H+1)R(H). Also Theta(H)<=7 sqrt(H)/(3 sqrt(3)), R(H)<=6 Theta(H)/7. Thus multiplying the error by p gives <(13/5)(s+1)V0 H^(3/2) for H>=1000. At s=2,3, A/V0>3H^2/8, which dominates since sqrt(H)>=sqrt(1000)>416/15. At s=4 use A/V0>=H^3/48; at s>=5 use >=H^4/384, again by Vandermonde. Hence q|x for H>=1000.

For 25<=H<1000 the same certificate first tests A/V0>(s+1)[H(Theta(H)-1)+(H+1)R(H)] for every one of the 124,196 (H,s). Sixteen failures are tested at each actual prime p<H using the sharper exact bound

    J/q <= sum_{d|H,d>1} min((p-1)/p,(s+1)/d) M(d) C(H/d-2,floor(s/d)),
    |c0|/q <= (s+1) R(n),

with weight 1 at H/d=1. Across 168 exact tests only twelve triples (p,H,s) remain; all have s=2, H<=45, p<=43. The same sharp bound passes all 70 (p,s) with H=23. For the twelve remainders [the affine wrapper](../sims/top_outer_affine60.py) invokes the [existing exact floor core](../sims/p11_digit60.py), with F=1, c=p, every noncentered ell and every foreign target T (not merely centered residues). The ell-specific bound removes 326 cases, and the exact affine systems over every attainable residue h mod 4pH remove 852 geometries / 7,816 affine systems, with no power roots and no identically zero family. This covers all h=p^lambda, not a prime-power search. Thus q|x universally in the stated top-digit range.

## 4. Every other higher digit

For a higher q=p h with F=p^e, m=F H, H>=23 and H>p, assume h|u,x and q<=k/2. If e>=2 then m^3>=p^6 H^3>1600p^4, so the all-odd local theorem of A30 applies.

For e=1 put m=pH>=69, s=floor(k/q)>=2. The sharper exact error bound uses tau(F)=2:

    J/q <= (s+1)V0 [2Theta(H)-1] <3(s+1)V0 sqrt(H).

Adding the endpoint error in the outer case gives <6(s+1)V0 sqrt(H) since R(n)<=2R(H)<=12Theta(H)/7. Interior leading contrast is >=q A/(2p^2); outer is >=q A/p. Therefore both are dominated if A/V0>6p^2(s+1)sqrt(H). For s=2,3, A/V0>m^2/3 and H^(3/2)>72. For s=4 use m^3/48 and p H^(5/2)>1440. For s>=5 use m^4/384 and H^(3/2)>100, so 6p^2(s+1)sqrt(H)<(3/100)m^2(m+1)<m^4/384. All hold for H>=23,m>=69. This aligns both size and target at the penultimate digit.

We have now proved every higher digit through k/2, provided the first is aligned, for H>=23 and H>p. If H<p, p is largest; a higher digit requires repeated p, and the earlier complete unbalanced theorem already excludes the group. If H<23 and H>p, every prime is <=19, also already excluded. Thus under uniformity and first alignment every required digit aligns. The [universal terminal theorem](scaled-terminal-agent60.md) then contradicts constancy (the sixth-band result handles k<=7P). This proves Theorem A.

For n>=16P^2 every p has n/p>=16p. At k>7P, A30's all-odd first-layer theorem aligns p|u,x for each p, so Theorem A excludes constancy. If P is repeated and H=n/P^A<P, use the unbalanced theorem. Otherwise n>=P^3>=16P^2 for P>=23, and smaller P is covered by the all-size P<=19 theorem. This gives the stated corollary.

## Evidence and scope

The integer/rational certificate gives 400 direct raw-mean and antisymmetry audits, 531,174 small size profiles, 124,196 margin pairs, 64,556 exact mean remainders, 168 exact outer tests, 70 H=23 outer tests. The exact affine wrapper uses 7,816 systems with no roots/families. [Lean 4.36.0-rc2](../sims/TopDigit60.lean): eight named declarations pass strictly, one axiom-free and seven with standard axioms only. They check scalar algebra and margins, not Dirichlet theory or the entire computational/analytic bridge.

This eliminates the previous unrestricted higher-digit and terminal obstacles for cyclic generating directions. The remaining cyclic case has a first-layer obstruction at a prime occurring once, notably largest P with n<16P^2. The proof does not cover nongenerating deleted differences or noncyclic groups. Independent review and external priority remain pending.
