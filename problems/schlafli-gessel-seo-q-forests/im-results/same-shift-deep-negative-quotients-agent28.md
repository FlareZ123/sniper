# Complete same-shift positive multiplicative comparisons in the q-SGS negative-mixed region

Agent 28, issue #1169, 2026-12-04. Analytic companion results; independent mathematical review and external priority pending. The fixed-rho y-frontier connectedness problem and the original coefficientwise problem remain open.

## 1. Statement

Let 0<p<1, q=1/p, s>=1 an integer, rho_i>-1, z_i>=0. Set
    L_N(rho,z)=prod_(j=1..N-1)(1+rho p^j+z p^N),
    h_N=q^(N(N-1)) L_N,
    M_n(s,rho,z)=h_(s+n)/h_s (n>=0).
The question is whether M_n(s,rho2,z2)/M_n(s,rho1,z1) is a Stieltjes moment sequence, for every n.

Agent 33's [effective-z obstruction and zero-z classification](positive-tail-quotient-agent33.md) show that z1=z2=z is necessary, and decide z=0. For z>0 put Z=z p^s. Apart from identity, the following theorem completely decides the same-shift question.

**Theorem 1 (complete comparison criterion).** A nonidentity positive quotient must have rho1>rho2 and rho2=-R with 0<R<1. Set c=Rp^s-Z. Define the following tests for this ordered pair:

* If rho1=-r<0 and r=R p^m for some integer m>=1, the quotient is positive iff the normalized rational function
      C prod_(j=1..m)(1-Rp^j+Zw) / prod_(k=s..s+m-1)(1+(Z-Rp^k)w)
  has nonnegative Taylor coefficients. This condition is a finite test by the parity-residue rule in section 3; in particular all nonpositive denominator slopes suffice, and all nonnegative slopes with at least one positive fail.
* If rho1=-r<0 and r/R is not a power of p, put b_j=Z/(1-rp^j). If c<b_1 the comparison fails. If c>b_1, only finitely many initial coefficients need checking: all sufficiently high coefficients are strictly positive. If c=b_1, apply the parity-residue test in section 4, which is finite even when ties cancel exactly.
* If rho1>=0, the comparison fails when c<Z. When c>=Z all sufficiently high coefficients are strictly positive, so only finitely many initial coefficients need checking. This includes the singular accumulation case c=Z (z=R/2); section 5 proves a quantitative o(Z^n) remainder after removing the dominant positive pole.

Every test includes an explicit terminating bound on the number of initial coefficients to check in terms of strict residue inequalities and a compact-circle/sector bound. This is a finite mathematical criterion for exact real parameters, not a claim of decidability of equality of arbitrary real numbers or an efficient rational-arithmetic algorithm for all ties. No unbounded coefficient scan is required.

**Theorem 2 (continuous positivity and explicit new examples).** For every fixed p,s and ordered pair rho1>rho2=-R<0, there is z0>0 for which every 0<=z<=z0 gives a positive quotient; for z>0 its zeroth and first coefficients are strictly positive. In particular comparisons are not restricted to discrete powers of p. If rho1=-r with pR<r<R, a simple constructive sufficient inequality is
    min(Rp^s-Z,(R-r)p^s) >= Z/(1-rp).
For example p=1/2, s=1, rho2=-3/4, rho1=-5/8, z=1/50 (Z=1/100) gives an explicit noncommensurate positive quotient.

**Theorem 3 (physical mass transfer).** For s=1, z>0 and any of these nonidentity positive comparisons, suppose the raw source at the maximum physical K1=1+rho1 is Stieltjes. Then the raw target is strictly coercive in both normalized Hankel blocks B0 and B1 at every physical 0<K2<=1+rho2. More generally a source at K1 transfers positivity whenever
    K2 <= K1 (1+rho2+z)/(1+rho1+z).
The strict margin at the maximum physical K2 is z(rho1-rho2)/(1+rho1+z)>0. In particular this is a genuine positive-transfer region for the numerical feasibility set, not just for abstract quotients.

## 2. Analytic reduction

Use the analytic germ from Agent 33, extended to negative z+rho by the same product identity (as in [Agent 14](negative-mixed-quotient-and-diagonal-agent14.md)):
    F(w)=C prod_(j>=1) (1+rho2 p^j+Zw)/(1+rho1 p^j+Zw)
             prod_(k>=s) (1+(Z+rho1 p^k)w)/(1+(Z+rho2 p^k)w).
Here C=L_s(rho1,z)/L_s(rho2,z)>0 and F(p^n) is exactly the normalized moment quotient, including F(1)=1. The products converge normally on compacta avoiding -1/Z and discrete denominator zeros; after removing a finite number of factors, their deviations from one are summably O(p^j). Uncanceled isolated denominator zeros are genuine poles. The analytic moment criterion says positivity forces every Taylor coefficient c_n>=0: successive extraction of atoms at 1,p,p^2,... from a bounded positive representing measure gives the coefficients, by the nth-root bound on the residual support. Conversely nonnegative coefficients summing to one give a probability on these points. In all surviving cases below the Taylor radius exceeds 1, so F(1)=1 supplies normalization.

Logarithmic differentiation at zero gives
    c_1/c_0=Z(S(rho1)-S(rho2))+(rho1-rho2)p^s/(1-p),
    S(rho)=sum_(j>=1) rho p^j/(1+rho p^j).
S is strictly increasing termwise. Thus rho1<rho2 is impossible and equality is identity. If rho1>rho2>=0 the positive mixed classification of Agent 33 excludes every positive-z comparison. Hence only the ordered negative target remains.

We use Pringsheim's principle: a nonnegative Taylor series of finite radius a must have a singularity at its positive real radius a. For completeness, if the continuation were analytic at a, monotone convergence of each termwise derivative from below would identify every derivative there, and its Taylor expansion at a by Tonelli would give convergence of the original series beyond a.

## 3. Commensurate source

For rho1=-Rp^m the two infinite ratios telescope, with the factors (1+Zw)^m canceling, giving exactly the rational expression in Theorem 1. The nonzero denominator slopes b=Z-Rp^k are distinct and never cancel numerator roots: negative-real denominator roots for b>0 have modulus >1/Z, whereas numerator roots have modulus <1/Z, and positive-real roots cannot cancel.

Here and below the **parity-residue rule** for a rational function is as follows. Write it as a polynomial P plus a sum A_t/(1-tw) over distinct nonzero real reciprocal poles t. For each parity e=0,1 group magnitudes a=|t|, with group weight G_e(a)=sum_(|t|=a) A_t sign(t)^e. For n>deg P of parity e, the coefficient is sum_a G_e(a)a^n. Drop zero groups. If there are none it is eventually zero. Otherwise the largest remaining a has group weight G; if G<0 positivity fails. If G>0 let b<a be the next largest remaining magnitude (or zero), M=sum of the absolute remaining group weights. Whenever M(b/a)^n<G the tail is positive. Check only the preceding finitely many coefficients and polynomial part. All nonpositive slopes yield positive factors. If all slopes are nonnegative and at least one is positive, an uncanceled negative pole and no positive pole contradict Pringsheim. Any positive pole has reciprocal magnitude <Rp^s<1, so Pringsheim gives radius >1 if the test succeeds. This extends the finite rational test already used in Agent 14 to this deeper parameter range.

## 4. Noncommensurate negative source: pole competition and ties

Write rho1=-r, 0<r<R. Inside the disk |w|<1/Z, the possible negative poles are precisely -1/b_j, b_j=Z/(1-rp^j)>Z strictly decreasing to Z. The possible positive poles are 1/c_k, c_k=Rp^k-Z>Z, k>=s, strictly decreasing; there are only finitely many. None cancel: A-family zeros cancel the A-family poles only if r/R=p^m; a B-family positive numerator zero cancels a positive pole only under the same commensurability. All other B-family negative roots lie outside this disk. A pole is simple and the nonzero factors have nonzero normally convergent product locally. In particular if c=Rp^s-Z<b_1, the nearest singularity is the negative pole -1/b_1 and there is no positive singularity at that radius. Positivity fails.

If c>b_1, 1/c is the sole closest singularity. Its residue coefficient A=lim_(w->1/c)(1-cw)F(w) is strictly positive: all other factors in the product are positive at w=1/c, since the source rho1>rho2, and all later c_k<c. Pick any beta strictly between max(Z,b_1,c_(s+1),0) and c. The analytic remainder F(w)-A/(1-cw) is holomorphic on a neighborhood of |w|<=1/beta. Its Taylor coefficients have modulus <=M beta^n, M its sup norm on that circle. Thus n with M(beta/c)^n<A gives positivity; check only the finitely many preceding coefficients. All positive poles have reciprocal magnitude <Rp^s<1.

For c=b_1>Z, use the same residue procedure without ignoring exact ties. The magnitudes >Z form a decreasing discrete set, with only finitely many above any beta>Z. Group the signed simple residues by parity as in section 3. For each parity there is a largest nonzero group: every cancellation of a negative-pole residue by a positive-pole residue uses one of the finitely many positive poles, and there are infinitely many nonzero negative-pole residues. Consequently only finitely many groups need inspecting. If the leading parity weight G at a>Z is negative, that parity eventually fails. If positive, choose beta between a and the next strictly smaller pole magnitude (or Z). Subtract all pole fractions of magnitude >=a, including those with zero combined weight for that parity. The remainder is holomorphic on |w|<=1/beta and bounded there by M. For parity e the coefficient is exactly G a^n plus a remainder of modulus <=M beta^n. This gives a finite positivity check as claimed. This proof includes exact cancellations in the leading paired poles; no genericity assumption is used.

## 5. Nonnegative source, including the singular half-diagonal

Write u=rho1>=0. There are no negative poles inside |w|<1/Z. The uncanceled numerator zeros -(1-Rp^j)/Z accumulate at -1/Z: the B-family roots cannot cancel them (negative B poles have modulus >1/Z, and positive ones have opposite sign). Thus -1/Z cannot be an analytic interior point of the germ continued across that disk; a function analytic there with these accumulating zeros would vanish identically, contrary to F(0)>0. If c<Z there is no positive singularity on [0,1/Z] and none closer anywhere, but the accumulation point is singular. Pringsheim excludes positivity.

For c>Z the dominant positive pole argument of section 4 works verbatim, choosing beta>max(Z,c_(s+1),0). Its residue coefficient is strictly positive. The new delicate case is c=Z, where the nearest positive pole and negative accumulation point have equal modulus. Now Z=Rp^s/2, so beta0=p^(s-1)/Z=2/(Rp)>2. Set G(x)=F(x/Z), delta=1+x, t=-x=1-delta. Pair the factors j>=1 (k=s+j-1), putting a=p^j. Then
    G(-t)=C prod_j g_j,
    g_j=(delta-Ra)(delta-u beta0 a t)/
         ((delta+ua)(delta+R beta0 a t)).
This formula is valid in a punctured sector at delta=0 with |arg delta|<=3pi/4, |delta|<=delta0 sufficiently small. If u>0, the exact difference is
    g_j-1=-delta a(R+u)(1+beta0 t)/
              ((delta+ua)(delta+R beta0 a t)).
In the sector, |delta+A|>=cos(3pi/8)(|delta|+A) for A>=0. Also |delta+A t|>=|delta+A|-A|delta|, so reducing delta0 to half this cosine bounds both denominators below by constants times |delta|+a (depending only on parameters). Hence
    |g_j-1| <= C1 |delta| a/(|delta|+a)^2.
The sum over a=p^j is uniformly bounded by splitting at a=|delta| and summing the two geometric series. It follows that |G| is uniformly bounded in this sector even in the presence of numerator zeros. If u=0, cancel delta to obtain g_j=(delta-Ra)/(delta+R beta0 a t). For a>=4|delta|/R and delta0<=1/4, beta0|t|>3/2, so
    |delta+R beta0 a t| >= R beta0 a |t|-|delta|
                           >= Ra+|delta| >= |delta-Ra|.
Thus |g_j|<=1 in this large-a range. On the remaining factors a<4|delta|/R, the sector lower bound gives |g_j-1|<=C2 a/|delta|, again a uniformly summable geometric tail. This also proves boundedness for u=0.

The sole positive pole on |x|=1 has a strictly positive coefficient A=lim_(x->1)(1-x)G(x); all other factors are positive and normally convergent there. Put H(x)=G(x)-A/(1-x). It is holomorphic in |x|<1 and across the circle except possibly at -1; H is bounded in the preceding sector at -1. By Cauchy's derivative estimate on disks of radius a fixed small multiple of |1+x|, which fit inside the wider sector for |x|<1, we have |H'(x)|<=C3/|1+x| near -1. Away from that point, H' has a uniform bound near the unit circle by compactness. If h_n=[x^n]H, integrate H' on radius r=1-1/n for n>=2. Since r^(-(n-1))<=e and
    integral_(-pi..pi) 1/|1+r exp(i theta)| dtheta = O(1+log n),
we obtain |h_n|<=C4(1+log n)/n. The integral bound follows directly from |1+r e^(i theta)|^2=(1-r)^2+4r cos^2(theta/2) and the linear lower bound for cos(theta/2) in distance from theta=+-pi. Thus
    c_n/Z^n = A + O((1+log n)/n).
The implied constant can be bounded by the geometric estimates above and sup bounds on compact circles disjoint from poles; choose n>=2 sufficiently large that C4(1+log n)/n<A and check only the earlier coefficients. Since Z=Rp^s/2<1 the series converges at w=1. This closes the missing singular accumulation case without any assumption of algebraic parameters.

## 6. Continuous and explicitly constructive positivity

At Z=0, Agent 33's recurrence reads
    (1-p^k)c_k=(rho1 p^(s+k-1)-rho2 p^s)c_(k-1).
Every factor on the right is strictly positive for rho1>rho2=-R<0; hence every c_k>0. Fix beta between Rp^(s+1) and Rp^s. For sufficiently small nonnegative Z, the largest target pole c=Rp^s-Z>beta, all other target positive poles have magnitude <=Rp^(s+1), the negative poles (if any) have magnitude O(Z), and the negative accumulation is far outside |w|<=1/beta. Remove the dominant simple fraction. The remaining analytic functions and their circle bounds are uniformly bounded for Z near zero: the product converges uniformly on this compact disk after removing the single pole factor, with uniform tail bound O(p^j); the residue depends continuously on Z and is strictly positive at zero. Thus all coefficients beyond a fixed finite index are positive uniformly for small Z by the strict dominant-pole estimate. Continuity and their positivity at zero handle the finitely many earlier coefficients. This proves Theorem 2's open interval.

For the direct sufficient inequality assume pR<r<R. Split the target B-factors with negative slopes (positive poles) from those with positive slopes. For positive target slope b=Z-Rp^k, the source slope a=Z-rp^k is between b and the next target slope Z-Rp^(k+1), by pR<r<R. In the first product normalize constants: the pole slopes b_j=Z/(1-rp^j)>Z and zero slopes a_j=Z/(1-Rp^j)>b_j, with a_(j+1)<b_j. The positive-slope B ratios and all first-product factors therefore interlace jointly: ordered decreasing, a_i>=b_i>=a_(i+1), b_i>0. Every finite truncation of these two groups satisfies the same ordering (the A slopes lie above Z, the B slopes below Z). After normalizing its value at zero to one, its rational product is
    Q(w)=1+sum_i gamma_i w/(1+b_i w), gamma_i>=0.
Indeed at w=-1/b_i the simple-fraction residue coefficient of Q is nonpositive: the numerator has i negative factors and the remaining denominator i-1, all others positive. Rewriting the partial fractions in w/(1+b_i w) gives the displayed signs. Limits of these truncations converge normally near zero, so coefficient inequalities pass to the infinite product.

Reserve the target's largest positive pole c=Rp^s-Z, which is positive under the stated sufficient inequality. Its ratio factor is J(w)=(1-c1 w)/(1-cw) where c1=rp^s-Z (possibly negative), and c-c1=(R-r)p^s>0. All the other negative-slope target ratios have nonnegative coefficients, by (1+a w)/(1-c_k w)=1+(a+c_k)w/(1-c_k w), a+c_k=(R-r)p^k>0. A zero denominator slope is a positive polynomial factor. For every b_i<=b_1 and n>=1,
    [w^n] J(w)/(1+b_i w)
      = ((c-c1)c^n+(b_i+c1)(-b_i)^n)/(c+b_i).
If c>=b_i and c-c1>=b_i, then c-c1>=|b_i+c1| need not follow from these two inequalities alone. The sharper check is as follows: for odd n one needs (c-c1)c^n >= (b_i+c1)b_i^n if b_i+c1>0, while for even n one needs (c-c1)c^n >= -(b_i+c1)b_i^n if b_i+c1<0. At n=1 the coefficient is c-c1-b_i>=0, which is exactly (c-c1)c >= (b_i+c1)b_i. For even n, if b_i+c1<0 then c-c1>-(b_i+c1) since c+b_i>0. For every larger odd n use c>=b_i and the n=1 inequality. Thus J/(1+b_i w) is coefficientwise nonnegative. It follows that J Q, expressed as J plus positive multiples of w J/(1+b_i w), has nonnegative coefficients in every finite truncation and in the limit. Multiplying the remaining positive factors proves the sufficient inequality, and the example follows since c=73/200, c-c1=1/16, b_1=4/275. This direct example requires no numerical approximation or scan.

## 7. Physical mass and strict normalized Hankel transfer

For s=1 and a nonidentity successful comparison, the Taylor probability law has weights c_k>=0 at p^k and c0,c1>0 by section 2. Its radius exceeds q: in every nonpolynomial successful case Pringsheim puts the radius at a positive pole with reciprocal magnitude <=Rp-Z<p, or the formula is entire. The z=0 negative-target case has the same radius bound by its product. Direct telescoping in the product at w=q gives
    F(q)=(1+rho1+z)/(1+rho2+z).
In fact the first product's factors become 1+rho_i p^j+z, and the second product's become 1+rho_i p^(k-1)+z, leaving just the k=0 factor.

Let B_s(rho,z)[i,j]=p^((i-j)^2)L_(s+i+j)(rho,z), and B0[0,0]=1/K. If a positive raw source measure exists then its once-shifted probability nu1(dx)=x mu1(dx) has inverse moment <=1/K1 (since h1=1). Let U independent with distribution sum c_k delta_(p^k). The product XU for X~nu1 has exactly the once-shifted target moments, and inverse moment F(q) times that of nu1. The raw target measure is x^(-1)nu2 on x>0 plus enough mass at zero to obtain total 1/K2, iff this inverse moment is <=1/K2. This proves the claimed sufficient transfer with any source K1; at maximum source K1=1+rho1 it leaves strictly positive slack at every physical K2 since
    K1/F(q)-(1+rho2)=z(rho1-rho2)/(1+rho1+z)>0.

To get strict coercivity, note that the normalized B1 and B2 target matrices are positive scalar multiples of sums
    sum_k c_k p^(k(s-1)) D_(p^k) B_s(source) D_(p^k),  s=1,2,
where D_a=diag(a^i). (The common scalar is h1(source)/h1(target)=1 here.) The sum is norm-convergent since sum c_k=1 and D contractions. The k=0,1 terms and [strict positive self-dilation separation](hamburger-dilation-separation-agent27.md), with p^4<p<1, imply coercivity whenever the source B_s is PSD; the raw source ensures B1,B2 PSD. In B0(target), the subspace orthogonal to the first coordinate is exactly a copy of B2(target), hence coercive. The positive atom at zero supplies a strict positive quadratic margin on the first coordinate in the raw monomial Gram form and hence in B0 normalization. For clarity, in block notation B0=[[a,b*],[b,T]], T>=epsilon I, the positive atom makes a-b*T^(-1)b strictly positive (minimize over the second coordinate). Thus B0 is coercive too.

## 8. Scope and next obligation

The completed theorem concerns all same-shift Schur-product comparisons, including the previously unclassified deep negative region. The half-diagonal accumulation proof and noncommensurate continuous positive comparisons are the new analytic content, with an explicit positive example and strict physical mass transfer. The method cannot compare distinct z at fixed shift because the effective-z obstruction remains. For universal fixed-rho y-connectedness one still needs another mechanism (e.g. direct continuation or an additive transformation), or a genuine disconnected z-section. All statements are partial progress under #1169; independent mathematical review and external priority pending. No new solved original problem is counted.
