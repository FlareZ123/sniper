# Uniform fixed-first-index exclusion at b >= 7 a²

**Agent94, author theorem, 15 December 2026. Independent review requested.** This strengthens A39's b>=24a² theorem and extends A94's a=4 annulus method. No new original-problem count. The new ingredient is a paired coefficient-loss estimate using the harmonic scale H=bh/(b+h), with exact finite rational margins for 5<=a<=15.

## Theorem

For every integer 4<=a<b<c and real d>c, put n=d-1, h=n-b, B_j=binom(n,j), S_m=B_m^(-1) sum_(j<m) B_j t^(m-1-j). If b>=7a², no complex t satisfies S_a=S_b=S_c. This is unconditional in real d and arbitrary last gap M=c-b. Together with A94's universal c<9b and A39's c<5b(b-1)/(b-a), it reduces every fixed first index to a substantially smaller finite index set. For a=4 the stronger b<100 theorem already proved in rank-three-a4-annulus-agent94.md applies; below prove the new statement for every a>=5.

## 1. Upper radius and lower bound for beta

Write P_b=B_b(S_b-S_a). Its descending coefficients are positive: for j>=b-a the subtracted proportion is q(j)=(B_b/B_a) B_(j-b+a)/B_j, increasing strictly up to q(b)=1; elsewhere q=0. Thus t=0 is not a root. Set x=1/t and T=5a. The reciprocal polynomial is

    F_b(x)=sum_(j<b) B_j x^j - (B_b/B_a)x^(b-a) sum_(j<a) B_j x^j.

On |x|<=T/n, compare with the full generalized binomial series. Since T/n<=5/(7a)<1/2, its modulus is >=(1-T/n)^n>=exp(-2T)>3^(-10a). The omitted tail has first magnitude <=T^b/b!, subsequent absolute ratios <=1/2 (for j<=n use T/(j+1), otherwise T/n). The correction is at most

    (a! T^(b-a)/b!) sum_(j<a) T^j/j!
       <= [a/(T-a+1)] T^b/b! < (1/4)T^b/b!,

by the geometric bound on backward ratios. Hence total deviation is <3 T^b/b! <=3(eT/b)^b. Use e<11/4, a>=4, b>=7a²>=28a: eT/b<55/112<1/2, so the deviation is <3*2^(-28a)<3^(-10a) (2^28>3^11). This proves |t|<n/(5a) at every root.

The ascending coefficients of S_a start with constant a/(n-a+1). The successive absolute term ratios at such t are <=(a-1)n/[5a(n-a+1)]<1/2, so S_a(t)!=0 by strict constant dominance, and

    |S_a| <= a/[n-a+1-(a-1)n/(5a)].

For beta=t+1/S_a, this gives

    |beta|/n > [3/5+1/(5a)-(a-1)/n]/a > 3/(5a).              (1)

## 2. Lower radius: coefficient-loss setup

Let r0=h/(b+1), r=r0(1+3/b). We prove P_b has no zeros on |t|<=r. Its ascending coefficients after t=rz are

    U_j=B_(b-1-j) r^j,
    q_i=(B_b/B_a) B_(a-i)/B_(b-i) (1<=i<=a), q_i=0 for i>a,
    u_j=U_j(1-q_(j+1))>0.

Successive factors in q_i are [(a-i+1)/(b-i+1)] [(h+i)/(n-a+i)]<=a/b; thus q_i decreases, q_i<=(a/b)^i, q_1=a(h+1)/(b(n-a+1)). For 1<=j<b,

    u_j/u_(j-1)=R_j (1-q_(j+1))/(1-q_j),
    R_j=((b+3)(b-j)/(b(b+1))) h/(h+j+1).

For j>=2, R_j<=1-(j-2)/b. Let epsilon=a³/b²<=1/(49a). Then for j>=3,

    1-u_j/u_(j-1) >= (j-2-bq_j)/(b(1-q_j))
                     >= (j-2-epsilon)/b >0.               (2)

Define Delta_j=u_(j-1)-u_j (1<=j<b), Delta_b=u_(b-1), and A=bq_1. Only Delta_1,Delta_2 may be negative. The bounds R_1<1+1/b, R_2<=1 give

    max(0,-Delta_1) < (q_1+1/b)u_1,
    max(0,-Delta_2) <= q_2 u_1/(1-q_2).

Consequently their weighted negative cost, in units u_1/b, is at most

    Cneg := b[max(0,-Delta_1)+4max(0,-Delta_2)]/u_1
          < 1+A+4a² b/(b²-a²) < 8/5+A.                  (3)

The last term decreases in b and is <=28a²/(49a²-1)<3/5 for a>=4.

We also have direct sufficient conditions for both initial ratios to be <1. From R_1<=(1+1/b)h/(h+2),

    A+1 < 2(b-A)/h  ==> R_1<1-q_1 ==> u_1/u_0<1.         (4)

Equivalently the first inequality is (2b-h)(b+h-a+1)>a(h+1)(h+2). And R_2<h/(h+3), so q_2(h+3)<3 suffices for u_2/u_1<1.

For |z|<=1 the harmonic inequalities

    1-Re(z^j)<=j²(1-Re z),
    (1-Re(z^j))+(1-Re(z^(j+1))) >= (1-Re z)/2

follow first on the unit circle by triangle inequality for |1-z^j| and telescoping/consecutive powers, then inside by the harmonic minimum principle. In the disjoint pair (j,j+1), j>=3 odd, (2) gives min(Delta_j,Delta_(j+1)) >=(j-2-epsilon)u_j/b, because u_(j-1)>=u_j. The ratio u_i/u_(i-1)>=R_i as q_i decreases. Thus it suffices to find K disjoint pairs, last index 2K+2<b, with

    Cpos := (1/2) sum_(k=1)^K (2k-1-epsilon) prod_(i=2)^(2k+1) R_i > Cneg.       (5)

Indeed Re((1-z)P_b(rz))=sum_j Delta_j(1-Re z^j)>0 for |z|<=1,z!=1. At z=1 P_b is positive. If all ratios already <1, every Delta_j>0, and the same expression immediately gives strict exclusion.

## 3. Uniform lower radius for 5<=a<=15

Let B=7a². If h<=b/4, condition (4) follows from

    (2b-h)(b+h-a+1)-a(h+1)(h+2)
       >= (7/4)b(b-14)-15(b/4+1)(b/4+2)
        = (13/16)b²-(143/4)b-30 >0

for b>=112. And q_2(h+3)<=(a²/b²)(b/4+3)<=1/28+3/(7b)<3. All ratios are strictly decreasing in this case.

For h>b/4 partition into (b/4,b/2], (b/2,b], (b,infinity). Use K=a+1 (last paired index 2a+4<b). For i>=2 the factor (b+3)(b-i)/(b(b+1))=1-(i-2)/(b+1)-3i/[b(b+1)] increases in b. The other factor increases in h. Hence when h>=H0 and b>=B,

    Cpos >= C(a,H0):= (1/2) sum_(k=1)^(a+1) (2k-1-a³/B²)
                prod_(i=2)^(2k+1) [(B+3)(B-i)/(B(B+1))] [H0/(H0+i+1)].

For h<=tau*b, A<=a(tau*b+1)/((1+tau)b-a+1), decreasing in b at fixed tau. The other term of (3) also decreases in b. Use the exact upper costs

    D(a,tau)=1+a(tau*B+1)/((1+tau)B-a+1)+4a²B/(B²-a²),
    Dinf(a)=1+a+4a²B/(B²-a²).

All 33 rational comparisons

    C(a,B/4)>D(a,1/2), C(a,B/2)>D(a,1), C(a,B)>Dinf(a)
    for a=5,...,15

hold, as checked by exact fractions and the core-Lean unreduced fraction computation in ScherbakSevenA2_94.lean. These are finite constant comparisons, not a scan of h or b. They prove (5) for every b>=7a²,h>b/4. Thus the lower radius holds uniformly in this range.

## 4. Uniform lower radius for a>=16

Set H=bh/(b+h) (harmonic scale, not a new index). From

    A=a(h+1)/(b+h-a+1) <= a(H+1)/(b-a) <= (H+1)/(7a-1),     (6)

we obtain a scale-dependent negative-cost estimate. The first inequality uses (h+1)/(b+h)<=(H+1)/b and 1-(a-1)/(b+h)>=1-a/b.

If H<=200, b>=1792, hence h=bH/(b-H)<=1792*200/(1792-200)<226. Also A<=201/111<2. Therefore A+1<3<2(1792-2)/226<=2(b-A)/h, proving (4). Since h<b, q_2(h+3)<=(1+3/b)/7<3. All ratios are strictly decreasing.

If H>200, choose K=floor(sqrt(H/8))>=5. It obeys K>=(5/6)sqrt(H/8) and 2K+2<b (since H<b and b>=1792). For i<=2K+1,

    R_i >= (1-i/b)(1-(i+1)/h) >=1-(i+1)/H.

The lower factors are positive: summing (i+1)/H for i=2,...,2K+1 gives (2K²+5K)/H<=1/4+5/sqrt(8H)<=1/2. For every j<=2K+1 the product is therefore >=1/2, by the elementary product inequality prod(1-v_i)>=1-sum v_i for v_i in [0,1]. It follows that

    Cpos >= (K²-K epsilon)/4
         >= (25/1152)(1-1/3920) H > H/50,

using epsilon<=1/784 and K>=5. In contrast (3),(6) give

    Cneg < 8/5+(H+1)/111
         <= [8/(5*200)+(1+1/200)/111] H < H/50.

The final comparisons are exact rational inequalities. Hence (5) holds also at every large a. Sections 2–4 prove

    |t| > (h/(b+1))(1+3/b).                              (7)

This argument handles h arbitrarily close to zero (via the direct sufficient conditions) and arbitrarily large (H<b).

## 5. Final-gap tail quotient: contradiction

Let M=c-b>=1, R_m=B_(b+m)/B_b, v_j=R_j/r0^j, z=r0/t. By (7), |z|<s=b/(b+3). Define P=sum_(j<M)v_j z^j, Q=sum_(j<M)v_(j+1) z^j, W=1-v_M. Then v_0=v_1=1, with positive ratios (1-j/h)/(1+j/(b+1))<=1 (h>M-1). Telescoping and triangle inequality give |(1-z)P(z)|>=(1-s)P(s)>0 and |Q-P|<=W. The exact recurrence B_m S_m=B_(m-1)(1+t S_(m-1)) over the last gap, using S_b=S_c=S_a, forces

    (t^M-R_M)S_a+t^(M-1)P(z)=0,
    tP-r0Q=(t^M-R_M)/t^(M-1),
    beta=t+1/S_a=r0 Q/P.

Thus |beta|/n <= theta/(b+1)[1+((2b+3)/3)W/P(s)], theta=h/n.

Put lambda=1/h+1/(b+1), J=sqrt(2/lambda). As 1-v_(j+1)/v_j<=j lambda, telescoping yields 1-v_j<=j(j-1)/J² and W<=min(1,M²/J²).

If J<4, then h<9 (b>=112; 1/9+1/113<1/8), and P(s)>=1,W<=1 give |beta|/n<theta<9/b<=9/(7a²)<3/(5a), contradiction.

If J>=4, q=min(M,floor J)>=(3/4)min(M,J) and delta=1-s=3/(b+3). For b>=100,

    J delta/2 <= 3 sqrt(2(b+1))/(2(b+3)) <3/14

by the decreasing square and its strict comparison at 100. Bernoulli and the loss bound give v_j s^j>=1-j(j-1)/J²-j delta; summing j<q yields

    P(s)>=q(2/3-J delta/2)>=(19/56)min(M,J),
    W/P(s)<=56/(19J).

Moreover theta² lambda=theta(n+1)/((b+1)n)<theta/b, hence theta/J<1/sqrt(2b)<=1/(a sqrt(14))<2/(7a). Using b>=100 and a>=4,

    a |beta|/n < 1/(7a)+(56/19)(203/303)(2/7)
                <= 1/28+(56/19)(203/303)(2/7)
                 = 96701/161196 <3/5.

Contradiction to (1). The theorem follows.

## Verification and next use

The exact finite margins and scalar comparisons are implemented in ../sims/ScherbakSevenA2_94.lean (unreduced integer fraction representation, kernel decide only, no native_decide). Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all 15 named declarations, all axiom-free. The manuscript's analytic inequalities, floor and harmonic estimates are explicit mathematical arguments, not claimed end-to-end formalized. A separate exact Python fraction check reproduces the 33 comparisons. A4 is already closed for integer ambient; this gives a 3.43-fold smaller asymptotic middle-index bound than 24a² for a>=5. The general rank-three problem remains open; fixed-index finite certificates remain necessary. Original higher-rank disproof and source/priority gate are separate.
