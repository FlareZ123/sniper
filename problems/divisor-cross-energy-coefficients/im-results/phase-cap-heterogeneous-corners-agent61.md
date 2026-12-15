# Exact phase cap, arbitrary-exponent corner bounds, and the (2,2k) classification

Agent 61, 15 December 2026. **Author-level proof; independent mathematical review and external novelty assessment pending.** This extends [the common-valuation corner theorem and A87 review](corner-support-signcube-agent61.md). Throughout f has real coefficients, constant 1, degree vector e with positive integer entries, and corner support means that each exponent is either 0 or e_i. P=f+z^(2(e+1))f(1/z). Stable means nonvanishing in the open unit polydisc. Nonnegative coefficients are specifically required for the strictness theorem and for the final classification. No unrestricted-support or original-problem-count claim is made.

## 1. Exact phase-dependent scalar cap

Let n>=2, b>=0, delta real, and F(x)=cos(nx+delta)+b cos x. Define d as distance from delta to pi+2pi Z if n is odd, or to pi Z if n is even. Thus 0<=d<=pi or pi/2 respectively. Put

    Phi_n(u)=n u-arctan(tan(u)/n), 0<=u<=pi/2,
    Phi_n(pi/2)=(n-1)pi/2,
    C_n(d)=sqrt((1+tan(u)^2)/(1+tan(u)^2/n^2)),
    u=Phi_n^(-1)(d), C_n at the endpoint = n.

Phi is strictly increasing in the interior: its derivative is n-n/(n^2 cos^2 u+sin^2 u)>0. Its image contains the needed d interval. The cap C is strictly increasing, C_n(0)=1.

**Lemma.** F has 2n real zeros per period counted with multiplicity iff 0<=b<=C_n(d).

First assume cos(n pi/2+delta)!=0, so that both endpoints of I=(-pi/2,pi/2) are nonzeros of the leading cosine. On I consider R=-cos(nx+delta)/cos x. The numerator has exactly n simple zeros. The positive lobes of R have total root capacity n: each of the n zeros belongs to exactly one positive lobe boundary, an interior lobe contributes two boundaries and a truncated end lobe one. The same is true for negative lobes. On a complete lobe, the unique critical point solves n tan(nx+delta)=tan x, or Phi_n(x)+delta=j pi (extend Phi oddly), where j is the center phase of the lobe. Uniqueness follows from strict increase; existence follows from the sign of the derivative at the two simple endpoints. The extremum is nondegenerate: near its center phase the derivative equation has simple root, because Phi'_n>0. Its absolute height is sqrt((1+tan^2 x)/(1+tan^2 x/n^2)), increasing in |x|. A truncated lobe has no such critical point: e.g. at the right boundary the center phase of the truncated lobe is strictly larger than n pi/2+delta-pi/2=Phi_n(pi/2)+delta, and the left boundary is analogous. Thus the truncated lobe is strictly monotone from zero to unbounded absolute value and always contributes one root to its own nonzero-sign level. A complete lobe contributes two (counting a double root at saturation) until its height is exceeded, then zero. For odd n the second half-period repeats the first with F negated, so only positive lobes matter. For even n the second half-period tests R=-b, so both signs matter. The nearest eligible center j pi to delta is at distance d: j odd in the former case, arbitrary in the latter. It lies in the interior Phi-image (the generic endpoint assumption excludes limiting equality). It corresponds to a complete lobe by the truncated-lobe observation. This gives the minimum relevant height C_n(d) and proves the lemma including b=0.

For odd n, the excluded endpoint cases are delta=0 or pi mod 2pi. For delta=0 the Chebyshev root-count proof in the earlier note gives C_n(pi)=M(n-1), including n=3 where the height is the limiting n. In detail the complete negative cosine lobe nearest x=0 has center pi/n and least height; if n=3 it ends exactly at x=pi/2 and the cap is 3. Equivalently T_n(y)/y+b has all (n-1)/2 roots in y^2 in [0,1] up to that first minimum (or the endpoint). For delta=pi the corresponding reciprocal two-term polynomial has coefficient -b; b>1 gives a real radial zero by its signs at 0 and 1, and |b|<=1 follows from the two-term disk factor inequality. Thus the cap is 1. For even n, delta=pi/2 mod pi gives F=cos x times b plus or minus U_(n-1)(sin x) (the sign follows from the sine multiple-angle identity). The odd polynomial U_(n-1) has n-1 simple roots in (-1,1), and endpoint values +/-n. All its shifted roots must lie in [-1,1], counting multiplicities: each interior root gives two x roots, an endpoint root gives twice its multiplicity at the corresponding zero of cos x, and cos x adds the two obligatory roots. The Rolle lobe-capacity proof is identical, with truncated lobes now having finite height n; the first complete extremum corresponds to d=pi/2 and has height C_n(pi/2)<n for n>=4. When n=2 the linear U_1 yields exactly b<=2. This completes the endpoint proof.

For real b and |lambda|=1, apply the lemma to

    Q(z)=1+b z^e+lambda b z^(e+2)+lambda z^(2e+2),
    lambda=exp(2i phi), n=e+1.

On the unit circle divide Q by 2 exp(i phi) z^n: the real function is cos(nx-e phi)+b cos x with x=arg z+phi. Q is conjugate-reciprocal up to a unit constant and has no zero at 0, so stability is equivalent to all 2n roots on the circle. Negative b can be made positive by x->x+pi, adjusting delta by n pi and, if necessary, an overall sign. In particular every sign-specific upper bound for b>=0 also holds trivially if the coefficient being bounded is nonpositive.

## 2. Arbitrary-exponent sign/phase grid bound

Set L=lcm(e_1,...,e_r), L_i=L/e_i, a_ij=L/e_j. For a distinguished i write f=A(w)+z_i^e_i B(w), w_j=z_j^e_j (j!=i); A,B are real multiaffine. The proper face A is stable and has constant 1, so A(s)>=0 for every real sign vector s, by continuity along t s. Choose z_j=exp(pi i k_j/e_j), k_j=epsilon_j+2m_j, s_j=(-1)^epsilon_j, sigma=prod s_j. Hurwitz on the boundary slice gives either stability or identically zero; A(s)=0 implies B(s)=0. Otherwise normalize by A(s). With phi=sum_(j!=i)(e_j+1)pi k_j/e_j, the preceding scalar polynomial applies. Replacing x by x+pi sum k_j converts the coefficient to sigma B(s)/A(s) and phase delta to

    delta = pi sum_(j!=i) (1-e_i/e_j) k_j mod 2pi.

For fixed epsilon the reachable delta form exactly the grid (pi/L_i)(D+2m) mod 2pi, D=sum_(j!=i)(L_i-a_ij)epsilon_j mod 2. Indeed the subgroup of integers modulo L_i generated by the a_ij is the full group, since gcd(L/e_j over all j)=1 (including L_i). Thus the minimum d is:

- e_i even: zero when D=L_i mod 2, otherwise pi/L_i.
- e_i odd: zero when L_i is odd or D=0, otherwise pi/L_i.

Consequently sigma B(s)<=A(s) times C_(e_i+1)(that minimum distance), even if B(s) has the wrong sign.

If all e_i odd this gives c_full<=1. Otherwise let H be indices of maximal 2-adic valuation V>0, J its complement, and C_i=C_(e_i+1)(pi/L_i). For i in H, L_i odd, D=parity of the minus signs in J. The cap is C_i when char_J=+1 and 1 when char_J=-1. For i in J, L_i even and D=parity of the minus signs in H; cap is C_i when char_H=-1 and 1 otherwise. Averaging over signs, by exact Walsh orthogonality, proves

    c_full <= (1+C_i)/2 + (C_i-1)c_J/2   (i in H),
    c_full <= (1+C_i)/2 - (C_i-1)c_H/2   (i in J).

Here c_empty=1. These hold for all real corner-supported arrays with stable P, and specialize to the previous all-odd theorem and the improved common-positive-valuation bound c_full<=min_i C_i. No assumption of averaging stability is used.

For fixed L, C_(e+1)(pi e/L) increases strictly with e, in its applicable positive-distance range. Indeed Phi_n(u)/(n-1)=u+(u-arctan(tan u/n))/(n-1), the last quotient being the mean of tan u/(s^2+tan^2 u) over 1<=s<=n. This mean strictly decreases with n for interior u>0. Thus the inverse u for fixed pi/L increases with n, and C_n increases with u and with n. Endpoints follow by continuity (or the explicit cap n). The smallest exponent therefore gives the strongest common-positive-valuation bound.

## 3. Strictness for unequal even exponents of equal valuation

Assume nonnegative coefficients, all e_i have equal positive valuation, and they are not all equal. Choose i with smallest e_i and put K=C_i>1; L_i>1. Suppose equality c_full=K. Since the signwise inequalities in section 2 have nonnegative slack and average to zero, B_i(s)=K sigma A_i(s) on the sign cube. Multiaffinity gives the polynomial identity B_i(w)=K (prod w_j) A_i(1/w).

For every sign with A(s)>0 select the boundary phases giving the closest eligible center at distance pi/L_i. The saturated scalar slice has an interior nondegenerate double root x, with sin x!=0. At this root consider the full real torus function

    H(theta)=Re[exp(-i sum N_j theta_j) f(exp(i theta))], N_j=e_j+1.

All neighboring real boundary slices in theta_i must have their zeros on the circle (Hurwitz and nonvanishing constant nearby). Hence each partial derivative H_theta_j for j!=i must vanish at the double root: if nonzero, the local expansion in theta_i has a nonzero quadratic term and in a chosen sign of theta_j perturbation a same-sign linear term, eliminating both real roots in a sufficiently small neighborhood. More formally the nearby critical point is smooth by the implicit function theorem, its critical value crosses zero, and the two nearby complex polynomial roots (by continuity/Rouche) must then leave the circle. This contradicts stability.

At the selected sign, put D_j=w_j partial_(w_j). With alpha=n_i x+delta and the second phase beta=x+pi sum k_j, we have sin beta=sigma sin x, n_i sin alpha=-K sin x. Direct differentiation before specializing phases gives

    0=(e_j D_j A-N_j A)sin alpha
       +sigma(e_j D_j B-N_j B)sin x.

The complementary identity gives D_j B=K sigma(A-D_j A); simplification yields

    (e_j-e_i) A(s)=e_j(e_i+2) D_j A(s).

Select j with e_j>e_i. At all-plus s, A>=1 and this forces D_j A/A=(e_j-e_i)/(e_j(e_i+2)) strictly between 0 and 1/2. Flip just sign j. Then D_j A changes to a negative number, while A(s)>=0. If A(s)>0 the identity is impossible; if A(s)=0 multiaffinity would force the previous ratio to equal 1/2. Contradiction. Thus c_full<K. Compactness gives a positive fixed-vector gap: every proper coefficient is at most 1 (set the other z variables to zero, then diagonalize the resulting stable multiaffine face in the w variables, and use the product of reciprocal roots for its top coefficient). The full coefficient has the finite bound above. The feasible set is closed by Hurwitz along rays, with P(0)=1 excluding the identically-zero limit. This proves strictness, not a sharp value for unequal exponents.

## 4. Complete above-one classification for e=(2,2k), k>=1

**Theorem.** For nonnegative a,b,c and

    f(z,w)=1+a z^2+b w^(2k)+c z^2 w^(2k),

a stable reflection with c>1 exists exactly for k=1,2 or odd k from 3 through 17. For even k>=4 and odd k>=19 the sharp maximum is 1. At k=1 the sharp maximum is 3 by the common-even theorem. At k=2 and odd 3..17 we prove existence, not an exact maximum.

### Cubic torus criterion

Put Z=z^2, T=w^2, W=T^k. On |T|=1 the boundary polynomial in Z is

    A+B Z+lambda conjugate(B) Z^2+lambda conjugate(A) Z^3,
    A=1+bW, B=a+cW, lambda=T^(2k+1).

The proper faces give a,b<=1. For c>1 both are strict: if a=1, the boundary Z=-1 has constant zero as a polynomial in T, so Hurwitz makes it identically zero, forcing c=b. If b=1 choose T^k=-1, and similarly c=a. Thus A is nonzero throughout the closed T disk. Normalize the cubic by A and rotate Z by a unit eta with eta^3 lambda conjugate(A)/A=1. The resulting 1+alpha Z+conjugate(alpha) Z^2+Z^3 is unit-rooted iff its real discriminant

    Delta=|alpha|^4+18|alpha|^2-8 Re(alpha^3)-27

is nonpositive. Indeed for three distinct unit roots their product is -1 and the squared difference product is negative (express differences using sine half-differences). For an off-circle pair rho exp(i phi), rho^-1 exp(i phi), rho!=1, the third root is -exp(-2i phi); the discriminant is (rho-rho^-1)^2(rho+rho^-1+2 cos(3phi))^2>0. An off-circle repeated root would force its reciprocal-conjugate to repeat, impossible in degree 3. Hence after multiplication by |A|^4, the exact condition is

    D(T)=|B|^4+18|A|^2|B|^2-8 Re(conjugate(lambda) B^3 conjugate(A))-27|A|^4 <=0.

Necessity is Hurwitz. For b<1, sufficiency follows by fixing |Z|<1: the polynomial in T has no zero on the boundary, and its interior root count is constant as Z varies along a path from 0, where it is 1+bT^k. This count is zero. The power substitutions map open disks onto themselves, proving sufficiency for P.

### Phase obstruction

For c>1 set x=a/c in [0,1), let A_p(v)=arg(1+p exp(iv)) using the continuous principal argument, and on W=exp(iv), 0<=v<=pi, put

    r=c |1+x exp(iv)|/|1+b exp(iv)|,
    G_k(v)=(k-1)v-k(3 A_x(v)+A_b(v)).

Across the k choices of T, the phase of conjugate(lambda) B^3 conjugate(A) varies by multiples of 2pi/k; multiplying its phase by k gives G_k(v) mod 2pi. If G_k(v)=k pi mod 2pi, one choice makes the real part negative with maximal magnitude. Then the discriminant divided by |A|^4 is r^4+18r^2+8r^3-27, positive for r>1. Such a collision therefore requires r<=1. The endpoint values are G(0)=0, G(pi)=(k-1)pi. Moreover the difference of the squared norms in r/c is (x-b)(x+b+2 cos v). Put m=(x+b)/2 and v0=pi/2+arcsin m.

If k is even >=4, collision at v=0 forces x<b. On [v0,pi] we then have r>=c>1, so G avoids all even multiples of pi. Its endpoint (k-1)pi forces G(v0)>(k-2)pi. But A_b(v0)>=A_m(v0)=arcsin m (argument increasing with parameter), A_x>=0, whence

    G(v0)<=(k-1)pi/2-arcsin m <= (k-2)pi,

a contradiction. The same argument for odd k>=3 excludes x<b, using odd collision multiples and the endpoint even multiple (k-1)pi. If x=b, all r=c>1 and the endpoints force a collision. Thus odd k>=3 requires x>b.

For odd k>=19, r>=c>1 throughout [0,v0], so |G_k(v)|<pi. As G_19=(19/k)G_k-(1-19/k)v, also |G_19(v)|<pi there. At W=1 choose T giving the least real phase cosine, namely -cos(pi/k), and let r_1=(a+c)/(1+b)>1. The discriminant requires

    r_1^4+18r_1^2+8 cos(pi/k)r_1^3-27<=0.

Writing s=(22/7)^2/(2*19^2)=242/17689, we have 1-cos(pi/k)<=s. At r=1 the left side is -8(1-cos(pi/k)); its derivative for r>=1 is >=64-24s. Thus r_1-1<=8s/(64-24s)=121/70393<7/4000. Consequently x-b<a-b=(r_1-1)(1+b)-(c-1)<7/2000.

At v=pi/3 in [0,v0], G_19>-pi implies 3A_x+A_b<7pi/19, hence A_b<7pi/76. In fact b<b0=52/125: tan A_b0(pi/3)=sqrt(3)b0/(2+b0)>t0=(433/250)b0/(2+b0). The alternating atan lower bound t0-t0^3/3+t0^5/5-t0^7/7>11/38>7pi/76 is exact (pi<22/7). Therefore x<x0=839/2000. For p in [0,1), A_p(v)<=arcsin p by tangent geometry or direct differentiation. So

    G_19(v0)>=9pi-S(x,b),
    S=57 arcsin x+19 arcsin b-18 arcsin((x+b)/2).

S is increasing in both arguments in the rectangle [0,x0]x[0,b0]: differentiate, and use m<0.42, so 9/sqrt(1-m^2)<19. Define l(t)=t+t^3/6+3t^5/40+5t^7/112+35t^9/1152. The positive arcsin series has coefficients <=1; thus l(t)<=arcsin t<=h(t)=l(t)+t^11/(1-t^2). The exact rational inequality

    57 h(x0)+19 h(b0)-18 l((x0+b0)/2) < 8*(157/50) < 8pi

(the last uses pi>3.14) proves S<8pi. Hence G_19(v0)>pi, contradiction. This excludes every odd k>=19. For all excluded k, c=1 is achieved by f=1+z^2 w^(2k), whose reflection is (1+z^2 w^(2k))(1+z^4 w^(2k+2)).

### Analytic existence for the remaining k

Start from a=b=p<1, c=1. Then B=W conjugate(A), R=|A|^2=|B|^2 and D=-8R^2(1+cos psi), psi=arg(conjugate(lambda) B^3 conjugate(A)). The zero set is exactly the negative-real phase collisions above (with x=b=p). Perturb a=p+u epsilon, b=p+v' epsilon, c=1+epsilon. At each zero the derivative is

    D'=32R (d|B|^2-d|A|^2)
      =64R [(u-v')(p+cos v)+1+p cos v].

To verify, at psi=pi the derivative of the phase cosine vanishes; the magnitude term is |B|^3|A|, whose first derivative at equal squared norms is R(3 d|B|^2+d|A|^2)/2. Differentiate the remaining terms directly. If D'<0 at all zeros, compactness and uniform continuity give D<0 on the entire circle for all sufficiently small positive epsilon: first take a neighborhood of the compact zero set where the derivative remains uniformly negative, then use a uniform negative margin on its complement. Ensure a,b<1 and nonnegative. The cubic criterion then proves stability with c>1.

For k=2 take p=0, so G(v)=v and the only projected collision is v=0 mod 2pi; choose u=0,v'=2, giving D'<0. For odd k=3,...,17 take p=5/12. Set v0=pi/2+arcsin p. We show |G_k(v)|<pi on [0,v0]. It suffices for k=17 because G_k=(k/17)G_17-(1-k/17)v, a convex combination. Here G_17=16v-68A_p(v) is strictly convex in the interior, since A'_p=(p cos v+p^2)/(1+2p cos v+p^2) strictly decreases. Its endpoint values are 0 and 8pi-52 arcsin p<pi, using 52(p+p^3/6)>22>7pi. Its minimum is at v* with cos v*=251/540, as solving G'=0 shows (G'(0)=-4, G'(v0)=16). The following rational estimates prove the minimum is >-pi:

    cos(1085/1000) >= 1-t^2/2+t^4/24-t^6/720 > 251/540, t=1085/1000,
    p^2(1-(251/540)^2)/(1+p*(251/540))^2 < (31/100)^2,
    16*(1085/1000)-68*(q-q^3/3+q^5/5) > -157/50 > -pi, q=31/100.

Indeed v*>1085/1000 and tan A_p(v*)<q; the alternating atan upper bound proves the last estimate for G. All projected collisions thus satisfy cos v<-p, using conjugation for the negative half-period. Their compact set has a strictly negative maximum p+cos v. Choose u sufficiently large and v'=0 to make D'<0 everywhere on this set. This proves existence analytically, including k=17; rational positive epsilon can be chosen. Together with the obstruction and k=1 this completes the classification.

## 5. Reproduction and limits

[Exact Python diagnostic](../sims/heterogeneous_corners61.py) contains the phase-grid checks, the rational inequalities used above, and proposed explicit rational witnesses for the existence cases. For the latter it computes D(cos t) in Chebyshev form and attempts a strict certificate on the ENTIRE [-1,1] by exact integer Bernstein subdivision (not a sampling claim). The analytic perturbation proof is independent of these particular witness parameters. Push test commit cb46740710b95ca873f1a968ddc7d937f5992e08 on ci/agent61, [run 49485941429](https://github.com/FlareZ123/sniper/actions/runs/49485941429), initially queued; do not treat as passed until the matching run completes. The earlier exact sign-cube run is 49483907241. No Lean/formal or novelty claim for this note. In particular the existence classification is for four CORNER monomials only, not the general coefficient arrays of the original MO problem.

## Subsequent complete two-type classification

[The two-type theorem](two-exponent-corner-classification-agent61.md) extends section 4 to every pair of positive exponent types and arbitrary multiplicities, with an exact winding contraction and uniform reduced-gap phase window. It subsumes the (2,2k) classification without changing it.
