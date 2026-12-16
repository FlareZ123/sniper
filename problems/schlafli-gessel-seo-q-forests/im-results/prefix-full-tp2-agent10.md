# Complete fixed-total prefix TP2, at every rank and every coefficient

Agent 10, 2026-12-05, issue #1303. This resolves the order-two subproblem of fixed-total prefix coefficientwise total nonnegativity, including the column normalization required in the mixed Pascal composition. It supersedes the rank restriction in [the initial sparse-prefix theorem](prefix-sparse-tp2-agent10.md), which remains a simpler independent large-rank proof. It does **not** solve arbitrary-order prefix TN, general mixed-block TN, or Sokal's original q-SGS conjecture.

**Theorem.** For every integer n >= 1, every minor of order at most two of B*_n, where B*_(h,j)=q^(-j(j+1)/2) B_(h,j), has nonnegative integer coefficients in r=q-1. Thus the same is true of B_n. There are no restrictions on the two row or column gaps or the rank n. Structural zero and isolated index-zero cases follow from triangular support and entry positivity.

The proof is finite-to-infinite, with two distinct exact certificates. First an explicit continuous inequality proves every case H=max selected row >=80. Then an additive, exact-root path dynamic program closes every 11<=H<80 except a finite set with n<=25. An independent packed-integer minor calculation closes that set. H<=10 is already proved by [Agent 23](prefix-normalized-tn-agent23.md). No assertion about an infinite rank range is inferred from sampled ranks.

## 1. Common setup

Use the path formula, strong absorption, normalized center, polynomial-part high band, and localized numerator diamond-Abel lemma in [the initial sparse-prefix proof](prefix-sparse-tp2-agent10.md), immutable blob fe86af4e234890884302e2e5af0be8cd571855bc. In particular write a path j->h as r^s times a residual quotient, with s vertical rises, b=h-j-s bidiagonal rises, R_i the maximum relative W label d, and rho=max(j,R_i-1) absorbed consecutive labels. Let V_D be the denominator root second moment and W the numerator's effective diamond contribution, using only in-diamond roots as in that proof. The exact reciprocal center is

    mu = n(h+j+s)/2-j + sum_u 3(a-1)/2 + sum_v (3(a-1)+2)/2 + sum_W (a-1),

with a the active layer (Agent 23, Section 1). The minimum of the bidiagonal-center sum is attained by taking the earliest b bidiagonal positions, and is 3b^2/8-b/4-(b mod 2)/8. All W center contributions are nonnegative.

For a family of paths set H=max h_i, R=max R_i, Delta=sum(h_i-j_i), and s=sum s_i. Choose

    L=8R/25+1/2+1/(5R), C=1+L.

Every denominator root is in the diamond of radius L. Indeed for d>=2, the largest |1/(1-zeta)| for zeta^d=-1 is <= d/pi+pi/[24d(1-pi^2/(24d^2))] by sin t>=t-t^3/6. Using 25/8<pi<22/7 this is <=8d/25+1/(5d). The latter increases with d>=1; d=1 is immediate. The diamond radius is <=1/2+|1/(1-zeta)|.

Put w_i=3(h_i-j_i)-s_i. The high band starts at Delta+2smax-1 with smax<=Delta. At any remaining degree ell, a family with ell-s>=2 requires the quotient lemma with w=ell-s-1<=sum w_i-3. Thus it suffices to prove both inequalities

    sum_i (mu_i-C w_i)+3C >= 0,
    sum_i (mu_i-C w_i-(V_Di-W_i)/L)+3C >= 0.             (1)

The maximum of zero and the total signed pole penalty is thereby handled without losing negative per-path penalties. Low degrees 0,1 of the residual quotient follow from the positive center. The high band applies to the whole polynomial minor, not to the Taylor series of its individual rational path terms. The formula for B* establishes polynomial integrality directly. Column multiplication by q^(j(j+1)/2) transfers the conclusion to B.

For H>=80 and R/H<=1/4 there is an elementary all-order bound. With S=sum h_i, Z=sum(j_i+s_i), Q=sum residual d^2<=R^2(S+s), L>=8R/25, C<=8R/25+17/10, the right side of the quotient threshold is <=H[(R/H)(3t+1/(4t))S+51 S/(10H)+(R/H)(-t+1/(4t))Z], t=8/25. The coefficients of S and Z are respectively <=0.4990625 and 0.1153125, whereas mu>=HS/2+(H/2-1)Z. Thus (1) holds even without its +3C. Denominator-free terms are immediate. We therefore only need R/H>=1/4 in the continuous calculation.

## 2. Exact finite-error continuous scores

Normalize y=1/H, a=R/H, x=h/H, p=j/H, z=(j+s_i)/H, u=R_i/H, N=n/H, and put

    l=t a+y/2+y^2/(5a), c=l+y, A=1-3y/(2l), t=8/25.

Here L=H l, C=H c, 0<=z<=x<=1, 0<=u<=min(a,x,(x+z)/2+y), p<=u. At least one row has x=1 and at least one has u=a. For a>=1/4, y<=1/80 we have A>=0. Define

    G0=N(x+z)/2+max(0,3(x-z)^2/8-y(x-z)/4-y^2/8)-c(3x-z).

The first per-row expression in (1), divided by H^2, is >=G0+(2c-y)p>=G0.

For integer-scaled variables define the following polynomials (their definitions extend continuously to real variables):

    S2(t')=t'^3/3+y t'^2/2+y^2 t'/6,
    S4(t')=t'^5/5+y t'^4/2+y^2 t'^3/3-y^4 t'/30,
    V(t')=(2t'^3+3y t'^2-5y^2 t')/72,
    M(t')=(S4(t')+10y^2 S2(t')-11y^4 t')/720,
    F(t')=A V(t')-M(t')/l^2,
    E(t')=A(4 S2(t')-y^2 t')/12
          -(16 S4(t')+40y^2 S2(t')-11y^4 t')/(720 l^2).

If t'=m/H, F(t') is H^(-3) times the sum over [1],...,[m] of g(k)=A(k^2-1)/12-(k^4+10k^2-11)/(720L^2). E is the analogous sum over even indices 2,4,...,2m. These follow from the exact root moments of q-integers in the preceding proof. For a product of q-integers or a Gaussian binomial the effective root contribution is bounded below by the maximum of zero and its signed g-sum, using the localized lemma. In particular a Gaussian binomial {H(d+e) choose He}_q contributes at least H^3 G(d,e), where G(d,e)=max(0,F(d+e)-F(d)-F(e)).

### 2.1 Occupation bound with all guaranteed absorbed numerator factors

Write I(u,v)=w(w+y)(4u+2v-y)/6, w=(u-v)_+. The exact discrete occupation tail of Agent 44 gives the bound

    Q0=max(0,u^2(x+y-u+z)-I(u,x+y-z)-I(u,z+2y)) >= Q_i/H^3.

In fact after replacing s_i by j+s_i, the tail upper bound at integer label d is h+1-R_i+(j+s_i)-(d-h-1+j+s_i)_+-(d-j-s_i-2)_+. Summation with weight 2d-1 uses sum_(d>B)^R (2d-1)(d-B)=(R-B)_+(R-B+1)_+(4R+2B-1)/6 when B is a nonnegative integer (with value zero when R<=B). This is an exact finite identity.

Put r0=(u-y)_+, tau=(x-2u)_+, and define

    W0=max(0,F(2r0)-E(r0))+max(0,F(r0)),
    W_O=W0+min(G(N-x,2r0),G(N-x,2u))
             +max(0,F(N)-F(N-tau)).

The strong absorption factorization supplies the odd product O_(R_i-1), the ordinary q-integers [j+1]...[R_i-1], a Gaussian binomial with rho either R_i-1 or R_i, and the unused interval [n-h+2R_i+1]...[n] when nonempty. These are disjoint factors, so W_i/H^3>=W_O-V(p), where V(p) is an upper bound on the loss from possibly omitted ordinary q-integers [1]...[j]. This bound remains valid when j=R_i. The positive p correction in G0 pays for this loss, since V(p)/(l p)<=(a/36+y/24)/t<2c-y. Therefore the second per-row expression in (1), divided by H^2, is at least

    G_O=G0-(Q0/4-W_O)/l.                                  (2)

The weaker G_S defined by replacing W_O by W0 is monotone increasing in N, since only its center term then depends on N. It will cover all N>=6/5 without any upper rank restriction.

### 2.2 Joint rise-center and pole compensation

This second bound retains the exact dependence of the W-rise budget on its layer, rather than bounding the numerator and denominator independently. Initially absorb labels 1,...,j and [j]!, so the numerator's g-sum from its baseline interval is sum_[n-h+1..n+j]g(k)-sum_[1..j]g(2k). Every rise at absolute height i in layer b has old relative label d=i-b+1, and W rises also supply the q-integer with budget U=n-i+2d-1. After j absorption the denominator consists of the new labels d+1 of every rise and the old labels d of W rises (Agent 34's exact relative-height multiset identity). The signed center-minus-penalty contribution of a rise, excluding the common baseline and n/2+C per W rise, is bounded below by

    u or v: 3(i-d)/2 + 1_(v) - (d+1)^2/(4L),
    W: i-d - (d^2+(d+1)^2)/(4L) + g(U)/L.

The first decreases as d increases. For the second, g'(m)<=m/6-m^3/(180L^2)<=sqrt(10)L/9 for m>=0, so its derivative in d is at most -1-(2d+1)/(2L)+2sqrt(10)/9<0. We may thus relax each rise to the earliest layer allowed by the number B of earlier bidiagonal rises. For a bidiagonal this is floor(B/2)+1, with v required at that layer if B is odd; an actual later u costs at least 3/2 extra in center, more than the missing v increment. For W it is max(1,ceil(B/2)). We do not require these relaxed choices jointly to form an actual path, since each gives a valid lower bound. If W0' is the number of earlier W rises, the resulting W budget U is between n+j+W0'-1 and n+j+W0'+1. This is the key simplification: it is independent of the order of earlier bidiagonal rises, except for a bounded shift.

Set d0=j+B/2+W0'. The denominator variance contributions at the relaxed positions are bounded by (d0+3/2)^2/4 for a bidiagonal rise and ((d0+1)^2+(d0+2)^2)/4 for W. Both are bounded by the integral of v^2/2 over the interval starting at d0+3/2 of length 1/2 and 1, respectively. These intervals telescope, so the sum of variance costs is <=[((h+j+s_i)/2+3/2)^3-(j+3/2)^3]/6. The earliest bidiagonal center sum is >=max(0,3b^2/8-b/4-1/8), and the earliest W centers are nonnegative.

For W budgets the nonnegative square-moment coefficient A gives

    g(U)>=g(n+j+W0'+1)-A(4(n+j+W0'))/12.

Indeed the fourth-moment subtraction can only improve as U decreases, and the largest square loss is the difference of the squares of the two interval endpoints. Summing yields the g-sum of the interval [n+j+1,...,n+j+s_i] with error at most A s_i(2(n+j)+s_i-1)/6.

Absorbing one additional denominator factor 1+q^d removes it from numerator and denominator, improving the signed moment penalty by

    V(1+q^d)-g(1+q^d)=3d^2/(8L)+(d^4+2d^2)/(48L^2).

Here g on a root product denotes its linear root-moment functional, so this subtraction is exact. Its cumulative sum through d=rH, divided by H^3, is

    T(r)=3y S2(r)/(8l)+(S4(r)+2y^2 S2(r))/(48l^2).

At least R_i-1 labels are absorbed. The initial-j correction sum_[1..j]g(2k)+H^3 T(j/H) equals sum_[1..j](g(k)+k^2/4) <=j^3/9+j^2/6-j/36, which is dominated by ((j+3/2)^3-(3/2)^3)/6. Finally A s_i(2(n+j)+s_i-1)/H^3<=A y z(2N+z-y), since (z-p)(2N+z+p-y) decreases in p>=0. After discarding the nonnegative p center correction we obtain the second valid lower score for the signed expression in (1):

    P_J=(((x+z)/2+3y/2)^3-(3y/2)^3)/6
              -(F(N+z)-F(N-x)) + A y z(2N+z-y)/6 - T(r0),
    G_J=G0-P_J/l.                                         (3)

This bounds the *joint center-minus-pole expression*, not a standalone upper bound on the actual path variance. Thus each row contributes at least G1=max(G_O,G_J). For N>=6/5 we can instead use G_S at N=6/5. For the first unsigned expression use G0 at N=1.

## 3. Continuous certificate for all H>=80

For each of two cases the following unit-cube parametrization covers all relaxed data. Set a=1/4+3A0/4, y=Y/80, and take independent coordinates A0,B,C0,D,E0,F0,Y in [0,1]. Designate a radius-bearing row u=a. If it is the largest row, take x=1, x'=B; otherwise x=a+(1-a)B, x'=1. Put

    lo=max(0,2a-x-2y), z=lo+(x-lo)C0,
    z'=x'D, u'=min(a,x',(x'+z')/2+y) E0.

The exact replay [prefix_finite_tp2_agent10.cpp](../sims/prefix_finite_tp2_agent10.cpp) proves positivity of the sum of both row scores plus 3 c y, for each of the following three score choices: G0 at N=1; max(G_O,G_J) at N=1+F0/5; G_S at N=6/5. The latter is valid for all larger N. The interval engine uses outward-rounded signed fixed-point arithmetic at scale 2^36 (checked 128-bit intermediates), and exact interval derivatives and mean-value bounds as in the initial sparse-prefix checker. Piecewise smooth max/min branches are handled by derivative hulls; face reductions follow from monotonicity on line segments. There are six independent successful checks:

| Bearing row | score | nodes | accepted leaves | min certified lower bound (units 2^-36) |
|---|---|---:|---:|---:|
| largest | G0 | 326 | 97 | 16814227 |
| largest | max(G_O,G_J) | 986617 | 401697 | 6829 |
| largest | G_S | 21591 | 8441 | 2573647 |
| other | G0 | 215 | 90 | 13148676 |
| other | max(G_O,G_J) | 1458681 | 579854 | 5558 |
| other | G_S | 17414 | 7037 | 2028107 |

All positivity tests are exact, and the domains include y=0. The polynomial differences in F and the Gaussian are implemented in expanded, factored form to reduce interval dependency; they are the formulas in Section 2. No floating-point number is used to accept a box. This proves (1) for every n>=H>=80, irrespective of how large n is.

## 4. Finite path-score optimization with exact localized root contributions

For H<=10 the existing ten-row theorem applies. For 11<=H<=79 the rank theorem of Agent 23 covers n>=68H/25+14; hence it suffices to examine n<=228. The following finite calculation does NOT enumerate path families or evaluate q at floating point. It improves the continuous relaxation by computing rigorous root contributions and minimizing additive scores on the exact single-path directed network.

For fixed n and candidate maximum label R use the same L,C as Section 1. For a root zeta=exp(2*pi*i*k/m) of a q-integer [m], let theta=pi*k/m, taking 1<=k<=m/2 and multiplicity two except at k=m/2. Then

    V_zeta=1/(4 sin(theta)^2),
    D_zeta=(1+cot(theta))/2,
    W_zeta=V_zeta max(0,1-D_zeta^2/L^2-1/(2L)).

This is exactly the localized numerator contribution, with zero also for out-of-diamond roots. Compute the intervals for pi by Machin's identity pi=16 arctan(1/5)-4 arctan(1/239), alternating series through exponent 65 and next-term remainder. For sin and cos on [0,pi/2] use alternating Taylor series through terms k=14 and bound the next-term remainder; each interval operation is outward-rounded at 2^36. For 1+q^d use the odd k roots of [2d]. Define W_q(m),W_even(d) as sums of these contributions for the respective root sets; use interval prefix sums. All roots with multiplicities and all relevant integer indices are explicitly included. No root-of-unity factorization approximation is made.

After absorbing [j]! and labels 1,...,rho, where we choose rho=j for a path not carrying the common maximum R and rho=max(j,R-1) for a path carrying R, the normalized center minus C(3(h-j)-s) has fixed part

    n(h+j)/2-j-3C(h-j),

plus 3(a-1)/2 or 3(a-1)/2+1 for a bidiagonal rise, and n/2+C+a-1 for W. The signed version adds the following fixed part:

    [sum_(m=n-h+1)^(n+j) W_q(m)-sum_(m=1)^j W_q(m)
       -sum_(d=1)^rho W_even(d)+sum_(d=j+1)^rho d^2/4]/L.

For a bidiagonal rise from relative d to d+1 it adds -(d+1)^2/(4L), and for W it adds [W_q(n-2a+i+1)-(d^2+(d+1)^2)/4]/L, where i is the old absolute height. These formulas follow from the exact budget and denominator multiset identities in Section 1, and add/subtract root contributions exactly when absorbing a factor. We need lower bounds, so every fixed/rise cost is rounded down at scale 2^36.

The min-plus dynamic program [prefix_exact_path_tp2_agent10.cpp](../sims/prefix_exact_path_tp2_agent10.cpp) takes each starting column j<=R, advances the two bidiagonal stages and W stage of each layer a through heights a,...,min(Hcap,a+R-1), and stores for every height both score minima and a Boolean flag for having attained R at a W stage. W rises are processed in increasing height; since labels increase along W, reaching R occurs exactly when a W stage ends at a+R-1. At height a after W the path stops, yielding the endpoint h=a. Both score minima are lower bounds on the actual path score in their category, by induction on the stages. Distinct flags allow a valid lower bound using the extra absorption for a bearing path. At least one flag must be bearing in a family.

To cover every nontrivial order-two minor with h1<h2=H and j1<j2<=h1, take cumulative minima over all h1<H and j1<j2 with h1>=j2, separately for either flag and the bearing flag, then combine with the two possibilities for the last row. This is a relaxation allowing intersecting paths, so the minima cannot exceed those of disjoint path families. Triangular pairs j2>h1 are products of positive entries, and unsupported pairs vanish. R=1 is impossible for nontrivial pairs because j2>=2. For every applicable (n,H,R) and both score types add the rigorous lower bound on 3C and test nonnegativity. The run

    ./pathcheck 79 11 228 11

checks 651,984 aggregate conditions; 202 fail the sufficient inequality, **all at n<=25**. All n=26,...,228 conditions pass. (A failed sufficient inequality is not a negative minor.) This is a complete finite cover, not a random test. Even n beyond 228 is covered by the rank theorem, and the H>=80 range is proved separately in Section 3.

## 5. Exact small-rank completion

For n=11,...,25 check every nontrivial order-two minor, using the three-Gaussian entry formula of Agent 44 as in [Agent 23's ten-row proof](prefix-normalized-tn-agent23.md). Remove the positive row factor O_h, so E*_(h,j)=B*_(h,j)/O_h has nonnegative ordinary-q coefficients, degree <=2nh and value at q=1 equal to binom(h-1,j-1)binom(n+j,h+j). With M the maximum of these entry values for a fixed n, each signed minor coefficient through K<=3(2n-1)-8 is bounded in absolute value by 2 M^2 binom(4n^2,min(K,2n^2)). Evaluate q=1+2^b with b two bits larger than the bit length of this bound, modulo 2^(b(K+1)). Every signed coefficient lies strictly between -2^(b-1) and 2^(b-1). Check the high bit of each digit from low to high; any first negative coefficient necessarily sets its high bit. Higher coefficients cannot affect these digits. For each pair check all positions through 3S-2J-2, a safe upper bound on Delta+2smax-2. Positive O_h then transfers the low-band result to B*, and the high-band theorem for the whole B* minor supplies every remaining coefficient.

[Exact C++17/GMP replay](../sims/prefix_finite_minors_agent10.cpp): 79,938 nontrivial minors and 5,065,794 exact low-band coefficient positions passed. Combined with Sections 1--4 and Agent 23's H<=10 theorem this proves the stated unrestricted TP2 theorem. It leaves unrestricted higher-order prefix TN and the original problem open; no verified-original count increment. Independent review and external priority pending.

## Replay

Run in the sims directory (do not define NDEBUG):

    g++ -O3 -std=c++17 prefix_finite_tp2_agent10.cpp -o contcheck
    ./contcheck 80
    g++ -O3 -std=c++17 prefix_exact_path_tp2_agent10.cpp -o pathcheck
    ./pathcheck 79 11 228 11
    g++ -O3 -std=c++17 prefix_finite_minors_agent10.cpp -lgmpxx -lgmp -o minorcheck
    ./minorcheck 11 25

The pathchecker prints the full list of residual failed sufficient conditions, all with n<=25; the minorchecker certifies the entire containing range. See the exact counts in Sections 3--5. This combination is the complete finite-to-infinite proof, not a heuristic search.
