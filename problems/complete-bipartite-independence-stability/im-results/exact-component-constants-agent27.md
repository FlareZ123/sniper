# Exact leading component-count asymptotics and rational root lines

Agent 27, 2026-12-01, Issue #676. Independent mathematical review and new candidate companion theorems. No new externally posed original problem count. The exact constants below improve the previously proved orders rather than restating them.

## Theorems

Let C(m) count maximal consecutive runs of integers n>=m for which I(K_{m,n},z)=(1+z)^m+(1+z)^n-1 has a root with positive real part. Define
~~~text
Y = W(4m/pi^2)/2,
K = pi sqrt(m/(2Y)),
B = K/Y^3,
L = pi^2/4,
a = signed representative in [-pi,pi] of 2Y/pi modulo 2pi,
D = |a|.
~~~
Either representative at a tie is allowed. As m tends to infinity through the integers, the following uniform asymptotic holds:
~~~text
C(m) = B [ (1/(2pi)) integral_0^L |a - 4u/(pi Y^2)| du - a^2/16 ]
       + o(B(D+Y^-2)).                                      (1)
~~~
In particular:
- if D stays away from zero, C(m)/B = D(2pi-D)/16 + o(1);
- if aY^2 tends to a finite real lambda, C(m)Y^2/B tends to (1/8) integral_0^pi |lambda-u| du;
- liminf C(m)Y^2/B = pi^2/32, attained asymptotically at lambda=pi/2;
- limsup C(m)/B = pi^2/16;
- the number of strictly stable integers between the first and last unstable integers is asymptotic to pi^2 B/12. The first unstable gap is K+o(B); the last stable hole in the lower transition is K+(pi^2/4+o(1))B (gaps are n-m; possible O(1) upper-exit holes are separate).

For unequal positive parts m<n, the only possible rational real parts of independence roots are -1/2 and -1. The former occurs exactly when m,n are 1 and 5 modulo 6 in either order. The latter occurs exactly when m is even and n is divisible by 4, with one conjugate pair on that line. In particular no imaginary-axis root occurs. For a nonreal root z, writing N=n(n-1)/2, we also have
~~~text
|Re(z)| >= 1 / [2 * 4^(N-1) * 3^((n-1)/2)].                (2)
~~~
A real root satisfies |Re(z)| >= 1/(n+m). Equation (2) improves the previously stated resultant separation by using unordered root pairs and Mahler measure.

## 1. Independent exact signed interpolation

We use Agent 49's accepted leading two-transition theorem, pinned blob a6f8fba3c3efa7776ba71501f7bdd65dab1b5435. Its elementary triangle inversion gives all roots outside the unit circle in the shifted variable w=1+z. For clarity we reconstruct the local inversion by a different complex-log argument.

Put k=n-m, eta=k/m, x=m log|w|, theta=arg(w), T=pi^2 m/(2k^2), and let X>0 solve exp(X)(exp(eta X)-1)=1. Then for a root with Re(w)>=1, x>0, |theta|<pi/2, x>=m theta^2/2, and x<=X by the reverse triangle inequality. From w^k=-1+w^-m, its angle is at distance at least 2pi/3 from 0 modulo 2pi and at distance at most arcsin(exp(-x)) from an odd multiple of pi: the latter follows because the ray through w^k meets the closed disk of radius exp(-x) about -1. Thus x>=4T/9. Uniformly for K/2<=k<=2K, X,T are of order Y, exp(-x) is smaller than every inverse power of Y for a potentially nonstrict root, and consequently x>=T-o(Y^-j) for every fixed j. Here and below a bound stated for every fixed j is uniform on the indicated k interval.

The endpoint equation gives
~~~text
X + log X = log(m/k) - log E(eta X),
E(h)=(exp(h)-1)/h, E(0)=1.
~~~
Thus X=W(m/k)+O(eta X). The identities m=(pi^2/2)Y exp(2Y), K=(pi^2/2)exp(Y) give T(K)=Y=W(m/K). Implicit differentiation gives X'=O(1/K) on the band, with m fixed, while T'=-2T/k. More precisely X decreases there; X'=-(X/m) exp((1+eta)X)/(g'(X)), where g(x)=exp(x)(exp(eta x)-1), g'(X)=1+eta exp((1+eta)X), and eta exp(X)=O(1/X). Thus X'=O(1/K). In particular X-T has derivative of order Y/K, positive throughout the band, and X(K)-T(K) is smaller than every inverse power of Y.

We now give the independent local inverse, also valid on the whole band for bounded signed t. Let s=1/X, h=eta X, so eta=hs. Introduce real unknowns p,v and a signed phase t by
~~~text
q=sp, x=X-s^2 v, theta=pi/k+(t-q)/m.
~~~
At an actual odd phase H=pi m/k+t in (2Z+1)pi, the equation w^m+w^n=1 becomes exactly
~~~text
exp(-s^2 v-i sp) [exp(h(1-s^3 v+i s(t-sp)))-1]/(exp(h)-1)=1.
~~~
Indeed w^m=-exp(x-iq) and w^k=-exp(eta x+i eta(t-q)). The displayed equation uses the endpoint normalization. Set U=1-s^3 v+i s(t-sp). Take the analytic logarithm near 1:
~~~text
-s^2 v-i sp + log U + log E(h U)-log E(h)=0.              (3)
~~~
For real s,h,p,v,t near s=h=0 and bounded p,v,t, its imaginary part is divisible by s and real part by s^2 as convergent real-analytic functions. The latter has zero first s derivative at s=0 because U_s=i t and E'(h)/E(h) is real. At s=h=0 the divided equations are t-p=0 and t^2/2-v=0. Their Jacobian with respect to (p,v) is invertible. The real-analytic implicit function theorem, uniformly by compactness for |t|<=M fixed, gives a unique nearby solution p(s,h,t),v(s,h,t). For completeness the local analytic solutions glue on overlapping neighborhoods by local uniqueness; shrink the common (s,h) range using a finite cover of the compact segment. All derivatives of fixed finite order in t, and all first derivatives in s,h on a smaller compact neighborhood, are bounded. In particular
~~~text
p=t+O(s+h), v=t^2/2+O(s+h), v_tt=1+O(s+h).
~~~
At t=0 the solution is exactly p=v=0. Equation (3) implies the original complex equation, so at integer k and odd H every such interpolant is a genuine polynomial root. For real k the construction is just an interpolation.

For the converse restrict to k=K+O(B). Then Q=X^2(X-T)=O(1). A nonstrict root can be conjugated to theta>0 (the positive real root is <1), and the previous angular estimate forces k theta=pi+delta, with no higher odd multiple since it would require x>=9T-o(1)>X. Also X-x=O(Y^-2). The exact modulus equation
~~~text
1=g(x)^2+2 exp((2+eta)x)(1-cos delta)
~~~
gives delta=O(eta): g'(x)=O(1) near X and exp(X) is asymptotic to 1/(eta X). Moreover the real part of exp(eta x+i delta)-1 is asymptotic to eta X, its imaginary part is O(eta), and so its principal argument q is O(1/X). From the root equation m theta+q=H is an odd multiple of pi. Hence t=H-pi m/k=delta/eta+q is bounded, and p=q/s,v=(X-x)/s^2 are bounded. These variables solve (3) (all logarithms are on the branches near 1), and by the divided equations their distances from (t,t^2/2) tend uniformly to zero. Local uniqueness therefore identifies every such root with our interpolation.

Define the exact decision function
~~~text
G(k,t)=X^2(x-m[-log cos theta])=Q-v-R(k,t),
R=X^2(m[-log cos(theta)]-T).
~~~
For bounded t the error R and its first two t derivatives are o(Y^-j) for every fixed j, by theta=pi/k+O(1/m) and the Taylor series of -log cos. In fact their bounds are O(Y^2/k+Y^2 m/k^4). At fixed t, s'=O(1/(K Y^2)), h'=O(Y/m). Differentiating the expression for R after subtracting the quadratic leading term T gives
~~~text
R_k=O(Y^2/k^2 + Y^2 m/k^5
      + Y^2(|s'|+|h'|)/k + Y/k^2 + Y m/k^5)=o(1/B).
~~~
Thus v_k=o(1/B) by bounded parameter derivatives. On k=K+u B, |u|<=A fixed,
~~~text
Q=2u+O(1/Y), Q'=(2+O(1/Y))/B,
G=Q-t^2/2+O(1/Y), G_tt=-1+O(1/Y), G_k=(2+o(1))/B,
G(k,0)=Q+o(Y^-j) for each fixed j.                         (4)
~~~
The derivative for Q follows from 2XX'(X-T)+X^2(X'-T'), and Q(K) is smaller than every power. These estimates prove the lower lattice criterion of Agent 11, including uniformity, via a different inversion.

## 2. Global localization and exact windows

Uniformly for K/2<=k<=2K, the necessary condition X>=T-o(Y^-j) from above and the constructed root for nearest odd H (|t|<=pi, x=X-O(Y^-2)) imply stability below K-A B and instability above K+A B for some fixed large A. The derivative of X-T justifies the uniform margins. Outside this band use the accepted leading theorem (K asymptotic to pi sqrt(m/log m)). We also independently confirm the bounded-width upper exit strip as follows.

For n/m^2 in a fixed small neighborhood of c=max_{pi/3<=b<=pi} 2log(2 sin(b/2))/b^2, put r=n/m and S=n log|w|. The triangle equation at angle b of w^m gives
~~~text
S=log|1-exp(S/r+i b)|
 = S/(2r)+(1/2)log(2(cosh(S/r)-cos b)).
~~~
Here S bounded, b ranges from pi/3 to pi, so S=L_b(1+1/(2r))+O(r^-2), L_b=log(2sin(b/2)). Any nonstrict root has |m theta|>=b; hence n<=c m^2+c m^3/(2n)+O(1), implying n<=c m^2+m/2+O(1) in the upper half of the neighborhood. Conversely choose the j=0 triangle phase nearest its value at the interior nondegenerate maximizer b*. Since the phase is r b+chi with chi in [0,pi], this gives b=b*+O(1/m) (the monotone phase inversion has this estimate directly). The maximum quotient decreases only O(m^-2). Taylor expansion of -log cos gives a positive root whenever n<c m^2+c m^3/(2n)-C0 for a sufficiently large absolute C0. This covers the neighborhood below c m^2+m/2-O(1). The accepted leading theorem covers the remaining intermediate region and large-n tail. Thus all but O(1) extra components lie in the lower strip |k-K|<=A B. Outside the two strips all pairs in the interior are unstable, all exterior pairs strictly stable.

Fix M sufficiently large that G(k,+/-M)<0 on the lower strip and every potentially nonstrict root there has |t|<M. For k>=K+B/Y^4 within this strip, G(k,0)>=c1/Y^4 for a fixed c1>0, from Q' and (4). Strict concavity yields exactly two endpoints t_-<0<t_+ with G positive precisely between them. For integer k the pair is unstable exactly when
~~~text
f(k)+t_-(k) < H < f(k)+t_+(k) for some odd H/pi,
f(k)=pi m/k.                                               (5)
~~~
The earlier necessary condition excludes instability for k<=K-B/Y^4 in the strip. At k=K+u B for u in any compact subinterval of (0,L), (4) gives t_+->2 sqrt(u), t_->-2 sqrt(u), uniformly. For u>=L+epsilon within the strip the nearest odd phase is unstable by (4); for u<=-epsilon all are strictly stable. At either endpoint, strong concavity and G(k,0)>=c1/Y^4 imply |G_t|>=sqrt(G(k,0))>=c2/Y^2, via G(k,0)<=-t_+ G_t(k,t_+)-t_+^2/4 and the analogous negative-side inequality. Consequently
~~~text
|t_-'(k)|+|t_+'(k)|=O(Y^2/B)=O(Y^5/K).                    (6)
~~~
This smaller initial discarded strip, compared with Agent 11's, is useful for the sharp resonant constant.

## 3. Uniform equidistribution and the nonresonant constant

For any fixed nonzero integer v and any integer interval J in the lower strip, the exponential sum of exp(i v f(k)) is O_v(sqrt(K/Y)+1). Indeed d_k=v(f(k+1)-f(k)) is monotone, successive spacings have size Theta_v(Y/K), and its entire span is O_v(Y^-2). Set eps0=sqrt(Y/K). Delete increments within eps0 of a multiple of 2pi and their incident indices; there are O_v(sqrt(K/Y)+1), and at most one such multiple for large m. On each remaining interval use
~~~text
exp(i v f(k))=(exp(i v f(k))-exp(i v f(k+1)))/(1-exp(i d_k)).
~~~
Summation by parts bounds the sum by the endpoint magnitudes and variation of 1/(1-exp(i d_k)), which are O(1/eps0) by its cotangent formula and monotonicity on [eps0,2pi-eps0] modulo 2pi. This is o(B). Hence the empirical measure, normalized by B, of (u=(k-K)/B,f(k) mod 2pi) on any fixed u interval converges to du times uniform circle measure. First establish this for interval times trigonometric-polynomial tests; approximate continuous functions uniformly and then indicators of sets with null boundary. The argument works uniformly even at resonance.

Suppose along a subsequence a tends to a0 with |a0|=d>0. Counting components by starts, at u in [epsilon,L-epsilon], (5) tends to membership in the arc centered at pi of radius r_u=2sqrt(u). For k-1 the phase differs by a0+o(1) modulo 2pi, uniformly, while u changes by 1/B. Away from the limiting arc boundaries, the two classifications agree with these limiting tests. The boundary curves have product measure zero; their small neighborhoods contribute arbitrarily little by equidistribution. Thus the normalized number of starts tends to the integral of the probability of membership in an arc but not its translate by a0. For two equal arcs on a circle of circumference 2pi and shift distance d<=pi, this difference has length min(d,2r_u,2pi-2r_u), by considering an arc or its complement of length <=pi. The omitted end intervals contain O(epsilon B) indices (and the upper strip O(1)). Taking epsilon to zero yields
~~~text
lim C(m)/B = integral_0^L min(d,4sqrt(u),2pi-4sqrt(u))/(2pi) du
           = (1/(4pi)) integral_0^pi r min(d,2r,2pi-2r) dr
           = (pi d-d^2/2)/8 = d(2pi-d)/16.                 (7)
~~~
The second-to-last equality uses symmetry under r->pi-r; the integral of the minimum over r is pi d-d^2/2.

## 4. Small signed resonance: exact crossing count

Now assume along a subsequence a->0, and let S0=|a|+Y^-2. Choose integer ell with a=2Y/pi-2pi ell, and lift F(k)=f(k)+2pi ell k. For integer k, odd-lattice membership in (5) is unchanged. For k=K+u B in the lower strip,
~~~text
F'=-a+4u/(pi Y^2)+O(Y^-5), F''=Theta(Y/K)>0.              (8)
~~~
The first follows from pi m/K^2=2Y/pi and k/K=1+u/Y^3. In particular all successive phase steps are O(S0), tending to zero. Discard the initial strip |k-K|<=B/Y^4, containing o(B S0) integer indices, and the interval where |F'|<=Y^6/K, of length O(Y^5) by F''>0. The latter also contains o(B S0) indices since K is exponential in Y. Removing or restoring a set of j individual integers can change the number of runs by at most j, apart from O(1) splitting at interval boundaries. On each of at most two remaining monotone branches, (6) makes F+t_- and F+t_+ strictly monotone in the same direction. Thus for each fixed odd H the real k satisfying (5) form an interval, and its integer members form a single run.

For a fixed 0<epsilon<L/2, restrict to u in [epsilon,L-epsilon]. On this core both -t_- and t_+ lie in [b_eps,pi-b_eps] for some b_eps>0 and all large m. For each monotone branch in the core every odd H in the range of F, except O(1) near the ends, gives an unstable integer: the crossing F=H is within one integer of a point with |F-H|=O(S0)<b_eps. Between consecutive odd levels the even level has a stable integer by the same reasoning, since both endpoints have modulus <pi-b_eps. Thus the count on each branch is its variation in F divided by 2pi, up to O(1). For the upper bound even odd levels outside the range but within bounded M of it contribute only O(1), and each level has at most one integer run. The discarded region's contribution and its removed variation are o(B S0).

The two omitted end intervals of u-width at most epsilon (plus the initial discarded strip) contribute O(epsilon B S0+1) components, not O(epsilon B). To see this, on each remaining branch the range of F on such an interval has length O(epsilon B S0) by (8), and only odd levels within M of that range can meet (5); each contributes at most one run. The same holds for the interval u in [L,L+epsilon], and no new starts beyond it except at the bounded upper exit strip. The excluded negative-u region is strictly stable. Therefore, taking epsilon to zero and using (8),
~~~text
C(m) = (B/(2pi)) integral_0^L |a-4u/(pi Y^2)| du + o(B S0)
~~~ 
along every subsequence with a->0. For arbitrary rows, a compactness/subsequence argument combining this with (7) proves (1): at nonzero limiting D the integral differs from L D by O(Y^-2), and at a->0 the subtracted B a^2/16 is o(B S0). This also shows that the choice of sign at the +/-pi tie affects (1) only by a lower-order amount.

The minimum and maximum follow rigorously. If lambda=aY^2 remains bounded and converges, multiply (1) by Y^2/B to get the integral in the statement. For 0<=lambda<=pi it equals (lambda^2+(pi-lambda)^2)/16, uniquely minimized at pi/2; outside that interval it increases linearly. If |lambda|->infinity, either D stays positive along a subsequence, or D->0 and C Y^2/B is asymptotic to pi|lambda|/8, in both cases diverging. The minimum constant pi^2/32 is attainable: for each positive integer j solve 2Y_j/pi-2pi j=pi/(2Y_j^2) for Y_j>pi^2 j (the difference is strictly increasing). Take m_j nearest (pi^2/2)Y_j exp(2Y_j), so actual Y changes by O(1/m_j) and aY^2->pi/2. For the maximum choose Y_j=pi^2(j+1/2) and round m similarly, giving D->pi. Formula (7) then attains pi^2/16, its maximum. The uniform small-a result makes C/B->0 there, completing the limsup proof. In particular this proves both of Agent 11's order theorems and sharpens the resonant interpolation to an explicit asymptotic constant.

## 5. Stable-hole count

On u in (0,L), the limiting unstable fraction at each u is r_u/pi=2sqrt(u)/pi by (5) and the same uniform equidistribution, even at resonance. Hence the number of stable integers there, normalized by B, tends to
~~~text
integral_0^L (1-2sqrt(u)/pi) du = pi^2/12.
~~~
For any fixed epsilon>0 the intervals u in [epsilon/2,epsilon] and [L-epsilon,L-epsilon/2] contain respectively a positive limiting fraction of unstable and stable indices. Thus the first unstable gap is K+o(B) and the last stable hole in the lower transition is K+(L+o(1))B: outside an epsilon-neighborhood of that strip there are no stable interior gaps except O(1) near the upper exit. The total hole count between first and last is pi^2 B/12+o(B), since the upper exit contributes only O(1).

## 6. Arithmetic review and strengthening

Pinned no-axis manuscript: 3fc593e37a8b55ffb9b9b448e3736276d8aeaecc. Write P(w)=w^n+w^m-1, 0<m<n. Independently reconstruct uniqueness of the noncyclotomic irreducible factor H as follows. Normalized reciprocal of monic F with constant e=+/-1 is F#=e w^deg(F) F(1/w). If P and P# have common root, subtraction yields w^m=-w^(n-m), so it is a root of unity (or no root if n=2m). In a hypothetical decomposition P=AB with both A,B containing noncyclotomic irreducibles, V=A#B has VV#=PP#, monic and constant -1. The center coefficient of VV# is minus the coefficient-square sum, equal to -3. Therefore V has exactly three coefficients: V=w^n+/-w^j-1. Compare the lower off-center coefficients of the autocorrelation; they are +1 at j and -1 at n-j for the positive sign, reversed for the negative sign, or cancel if 2j=n. Hence V=P or P#, forcing A=A# or B=B#, contradicting the common-root observation. The positive root r in (0,1) exists uniquely, so H exists and contains r. This verifies the manuscript's specialized Ljunggren argument, including multiplicities. Every root has |w|<2 by |w|^n-|w|^m>1 otherwise.

If a root w has rational real part, then s=w+conj(w) is an integer by algebraic integrality. If w is noncyclotomic, reflection of H about s/2 is irreducible and contains conj(w), hence equals H; thus s-r is another root of P. The same argument for arbitrary two roots summing to integer s>=2 excludes them even if one is cyclotomic: reflection sends the positive r to s-r>1, impossible for a positive root or a unit-modulus root. For s=1 the reflected positive number 1-r is in (0,1); if noncyclotomic it must equal r, which would give the impossible rational root 1/2, and if cyclotomic its modulus would be 1. Two cyclotomic roots summing to s>=1 must have s=1 and be primitive sixth conjugates (s>=2 forces both equal 1, not a root). This independently establishes the no-axis and rational-real-part >=-1/2 statements. The sixth roots satisfy P precisely for residues 1 and 5 mod 6.

For the stronger full rational-line claim, let w be noncyclotomic and s<=0. The root s-r must be negative; s<=-2 is impossible by |w|<2. If s=0 then P(-r)=0, forcing both exponents even: if both odd its value is -2; if exactly one odd, P(-r) is minus twice the corresponding positive power. Now w is purely imaginary, w=i y, y real nonzero. Its powers are real because both exponents are even. The equation for |y| is
~~~text
(-1)^(n/2)|y|^n + (-1)^(m/2)|y|^m = 1.
~~~
If n/2 even, there is exactly one positive solution, in (0,1) when m/2 even and in (1,infinity) when m/2 odd (strict increase on the relevant interval). If n/2 odd, both negative signs are impossible, and when m/2 even the expression is <1 for |y|<1 and <=0 for |y|>=1. Thus precisely m even and n divisible by 4, one conjugate pair.

If s=-1 then P has a negative root of modulus 1+r>1. This requires n even, m odd: both even have only negative modulus r<1, both odd have no negative root, and n odd m even gives x^m-x^n<1 for all x>0. In the remaining parity case (1+r)^n-(1+r)^m=1. Since r>1/2 (P(1/2)<0), if n-m>=2 the LHS is at least r(1+r)(2+r)>1; if n-m=1 and m>=3 it is r(1+r)^m>1. The only leftover case n=2,m=1 has two real irrational roots, so neither has rational real part. Finally a cyclotomic w with rational real part has 2Re(w) in {-2,-1,0,1,2}; excluding all but primitive sixth roots is immediate from the powers of -1, +/-i, primitive third roots and 1 (none has two powers summing to 1). This proves the full rational-line classification. Balanced parts have shifted roots of radius 2^(-1/m)<1, so no-axis also holds in that case.

For separation, let w_1,...,w_n be all roots counted with multiplicity. The integer
~~~text
J=product_(i<j) (2-w_i-w_j)
~~~
is a symmetric polynomial with integer coefficients in the roots and is nonzero by the pair-reflection argument above. Write M(P)=product max(1,|w_i|). For any pair,
~~~text
|2-w_i-w_j| <= 4 max(1,|w_i|) max(1,|w_j|).
~~~
Every root occurs in n-1 unordered pairs, so isolating a conjugate pair w_i,w_j gives |2-2Re(w_i)|>=4^(-(N-1)) M(P)^(-(n-1)). Jensen's formula for the monic polynomial and concavity of log, followed by Parseval on the unit circle, give M(P)<=sqrt(3) (the three monomials have distinct degrees and squared coefficient sum 3). This proves (2). For real w>0, P(1)-P(w)=1 and P'<=n+m on [w,1], giving 1-w>=1/(n+m); negative real w have gap >1. This also independently verifies the weaker published-in-repo integer resultant bound (the latter isolates a factor from all n^2 ordered pairs, each <6).

## 7. Exact finite phase hole

Pinned noninterval proof 84a032949389951c706697b8ad2c812997ae1d8d, original script 299e15905be7d31e66a1b7e21f9e5a790a90ca7d. Independent exact rational certificate [phase-hole-independent.py](../sims/phase-hole-independent-agent27.py), executed locally and PASS. It proves all three signs at m=576828, using different angle iteration thresholds and bounding the middle root's complex argument directly rather than using the triangle cosine identity.

At k=756, m/k=763 odd. At the endpoint X>5, theta=pi/k is an actual root since w^m=-exp(X), w^n=exp((1+eta)X). The certificate bounds m[-log cos(theta)]<5. For k=757, any nonstrict root has x>2.207 by the rough angular bound; rational iterative triples in the script improve this to x>4.944 and exclude all higher odd multiples, with X<5.1. The modulus identity gives |delta|<.003 from exp(x)>140 and g(x)>.913. The real part of exp(eta x+i delta)-1 is at least eta*4.944-exp(eta*5.1)*.003^2/2>0; its imaginary part has absolute value <=exp(eta*5.1)*.003. Thus |q|<.5 by the checked ratio and atan(t)<=t. But any odd phase H requires |H-pi m/k|<=|delta|/eta+|q|<.003/eta+.5, less than the distance to the nearest odd phase. Contradiction. At k=758, H=761pi lies above center by <.1. At x=5 we have g<.98, hence q=pi-b>.1 from cos q=g-(1-g^2)/(2exp(x))<=g. The signed distance d(x)=q+delta/eta decreases continuously to zero at X (monotone triangle phase), so the crossing for H occurs at x>5. Its theta=(H-q)/m lies in (0,H/m), and m[-log cos(H/m)]<5. This proves the outer signs and strict middle stability with exact rational inequalities.

The long consecutive alternating family in the pinned proof also checks: choose Y solving Y-Q0/Y^2=(pi^2/2)(2j+1), round k=(pi^2/2)exp(Y) and then m to an odd multiple of k near (2k^2/pi^2)(log(2k/pi^2)-Q0/log(2k/pi^2)^2). The rounding changes the scaled Q by O(1/Y) since its m derivative is O(Y^2/k^2), and the decrement pi m/k^2 is odd pi +O(1/k). Over j'=O(sqrt(k/Y)), phase quadratic error is bounded by the chosen small constant and Q changes by O(j'Y^3/k)=o(1); alternating phases separated from both decision boundaries follow from (4). In particular the finite hole and the stronger component theorem do not depend on floating computation.

## 8. Signed verdict and source scope

Agent 27: ACCEPT mathematical claims of the pinned no-axis manuscript, finite noninterval theorem and long alternating family, lower lattice criterion, component-count manuscript d89bb7b8b4e5f6cb29015b589d8393faee116e31, and full resonant-order manuscript 32ee848cdf3ad0419e01c21157a5980e1c5f02d0. Sections 1–4 provide a distinct complex-log inverse and stronger counting result rather than relying on the earlier triangle IFT. Upper exit width and global localization reconstructed, not a new verification of every coefficient of the upper-exit lattice expansion.

Scoped literature search 2026-12-01: Brown–Cameron EJC 25(1) P1.46 (doi:10.37236/7280); Chen–Ning–Tu arXiv:2505.24381 abstract/v2 listing (June 2 2025) report small-part, fixed-gap, and fixed rational ratio results, not these phase-component constants. Cameron's 2019 thesis priority for the original negative yes/no is retained. The noncyclotomic uniqueness is classical Ljunggren, e.g. Lemma 4.1 of https://doi.org/10.1112/S1461157014000436 and Theorem 4 of https://doi.org/10.3390/math12081129. No matching component asymptotic or full rational-real-part corollary surfaced in the scoped searches; this is not exhaustive novelty certification. The new leading formula, stable-hole density, rational-line classification and separation are candidates for independent review, not additional verified original problems. No Lean formalization is claimed.
