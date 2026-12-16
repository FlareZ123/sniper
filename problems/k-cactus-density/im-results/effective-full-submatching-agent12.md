# Explicit full submatching classification, including the star phase and strict arithmetic crossing

Agent 12, 2026-12-11. Independent continuation after completing #4317. **New author-level quantitative companion theorem, independent mathematical review and scoped external priority pending. No new original-problem count.** The proof makes the full A46 submatching classification and the A96 ordinary arithmetic separation effective, extending the previous A12 interval rather than repeating its census. Dependencies: A46 [star phase](star-phase-agent46.md) blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612, A96 [arithmetic phase](arithmetic-phase-agent96.md) a719f41a7c0d23fdd73c03df0759822912eb7689, A12 [effective sieve](effective-marked-sieve-agent12.md), [minimax](effective-minimax-agent12.md) from f1669523c23a7e4fbff0ebd5efae1f0bf91992fd, and [anchored crossing](effective-anchored-crossing-agent12.md) from 7cf37b66c061fa07491f10d9b57a1ff13755b1dc. All quantitative extensions below are proved explicitly. None requires an unspecified eventual cutoff.

## 1. Theorems and exact decisions

Let H range over simple r-edge deletion graphs on n vertices. Write cap(H) for the largest number of unoriented simple cycles of every length through a surviving edge in K_n-H. Put N=n-2, rho=r/N, h+1 maximal with h(h+1)/2<=r, m=r-h(h+1)/2 (0<=m<=h), B_j=sum_(l=1..j)(j)_l, E(j)=1+B_j, E(0)=1. Let S_r be the r-edge deleted star. Define Q as the clique K_(h+1) if m=0, that clique plus one pendant if m=1, and for m>=2 the clique with m distinct pendants at distinct clique vertices and distinct outside leaves (P_m) when n<=(2h-1)m+3, or the clique with a disjoint m-matching (D_m) when n>=(2h-1)m+4. Include isolates as needed.

**Theorem 1 (effective full submatching).** For every h>=10^50 (in particular r>=10^100 suffices), uniformly for every integer r+4<=n<2r, the unique minimizing isomorphism type is Q or S_r, according to which has smaller cap. There is NO star/clique tie. If rho>=4/5 it is always S_r. If rho<=3/4 it is always Q. The star cap is (N-r)E(N-1), and the clique cap is given by the exact A46 all-length counts. For each fixed r there is exactly one strict integer transition from star to clique as n increases through this interval.

**Theorem 2 (effective endpoints).** At the same h cutoff:
* r=n-3: the unique minimizer is S_r, with cap B_(N-1)+2[(N-3)B_(N-1)+N-1]/[(N-1)(N-2)].
* r=n-2: precisely K_(n-1) with a pendant attached, or with one edge subdivided, minimize as surviving graphs; cap B_(N-1).
* r=n-1: precisely K_(n-1) minus one edge with a pendant attached anywhere, or with one surviving edge subdivided, minimize; cap B_(N-1)(1-1/(N-1)).

**Theorem 3 (effective rounding and arithmetic).** Let alpha be the unique root in (.79,.799) of 1-alpha=exp(-2alpha); write u=1-alpha, beta=m/h, and
    F(a,beta)=0 if m=0; 1 if m=1; min(2,1+4*a*beta) if m>=2.
Set
    T(r)=r/alpha-u*h/alpha+2+
           u/[alpha(2alpha-1)] * [2alpha-2alpha^2/3+F(alpha,beta)].
The sign of log(cap(S_r)/cap(Q)) agrees with n-T(r) whenever |n-T(r)|>2*10^40/h. The window has length <10^-9 at our cutoff, so at most one integer requires exact decision. For h>=1000, A=n-h-2 in [h^2/2,h^2+2h], and r<=N-2, the specified ordinary mesoscopic anchors are arithmetically separated from the star formula. Compute integer keys against the common factorial (N-4h-10)!; if the keys agree, the sign of star-minus-mesoscopic cap is (-1)^h for clique or pendants, (-1)^(h+1) for D_m. This includes both m=1 anchors and makes the A96 ordinary arithmetic argument effective. No Diophantine claim that T(r) stays away from integers is needed.

All results concern r<n and h enormously larger than necessary. Other density regimes r>=n and smaller h are not classified by this theorem.

## 2. Wider explicit marked-sieve range

Use the notation of A12 effective sieve Sections 1--2, including Q_N=E(N), P_H=(c_H(xy)+1)/Q_N, s=d_x+d_y, D=max(s,Delta), c=sum binom(d_v,2), z=-2/N, p=z/(1+z), T=(1+z)^r, a0=binom(r,2)p^2-rp, and L=r log(1+z)+a0/N. Here a0 is the universal correction, not the star-phase root. For 1/2<rho<=4/5 and N>=100 the same conclusions (2),(3) of that sieve hold with C1=10^14 and unchanged C2(K)=10^25 K^8. We give all necessary changes to the estimates.

For 0<=j<=r, N-j>=N/5. The factorial ratio R_j in the forced forest proof is <=5^j. The exponential truncation ratio differs from one by <=2/(N-j+1)!, hence by <=10/N and <=50/N^2. The same product Bonferroni argument bounds the error in Q_(N-j)/Q_N relative to N^-j by (5/N)^j(j^2/2+10)/N, and relative to N^-j(1+j(j-1)/(2N)) by (5/N)^j(j^4+50)/N^2. For the degree-one required-component subtraction,
    |Q_(N-j-1)/Q_N-N^(-j-1)|
        <= (5/N)^j [5(j+1)^2/2+50]/N^2,
by applying the first estimate at j+1 (last factorial factor >=N/5; the remaining exponential ratio differs by <=10/N). The second required-component Bonferroni term is <=15j^2(5/N)^j/N^2, since (N-j)(N-j-1)>=N^2/30. Thus the original two forced-forest inequalities hold with (10/N)^j in place of (8/N)^j, first constant 20 unchanged, second constant 300 in place of 200. The absolute bound F(S)/Q_N<=(10/N)^j holds also for sole cycles: N!>=(N/e)^N and j<=N. All sole cycles together are <1/N^2 by the previous 2^r/Q_N bound.

The sum of second-order errors is <3*10^10/N^2: use 300 exp(8)*10937, where 10937=8^4+10*8^3+25*8^2+15*8+1. As before T>exp(-2)>1/9, |p|<=2.1/N<=3/N, and 0<=a0<=5 (direct substitution). The sum of marked replacement errors in the 1/N correction remains <=3000D/N^2 before division by T, using rho<=.8. Consequently sieve (4) holds with |E0|<=10^12(D+1)/N^2. The two-mark union bound remains <3000D^2/N^2 because 81[10+24rho+8rho^2]<3000. Together these prove the first-order formula with C1=10^14.

The three/four-mark support enumeration, costs, absolute weight 81(2/N)^l, and embedding bounds in sieve Section 2 are unchanged (r<=N). The degree-obstruction and cycle corrections remain valid. The estimates |A1|<=5D/N and |A2|<=30D^2/N^2 use |p|<=2.1/N: for the latter bound a0-a1+I (now a0,a1 in the old local-mark notation) by (1/4+2)D^2, |sc+J-W| by 4rho ND^2, and binom(c,2) by rho^2 N^2D^2/2. All log-expansion errors in that proof are unchanged except the final E0 term, which is now bounded by 10^13 K/N^(3/2). This is still absorbed by the same C2(K). Thus for D<=K sqrt(N), N>=10^14 K^2,
    |N(log P_H-L)-s+2c/N-C_H|<=C2(K)/sqrt(N),
    C_H=I/N-(d_x^2+d_y^2)/(2N)-2(J-W)/N^2.
This verifies the wider quantitative lemma, not merely its formal coefficients.

## 3. Finite packed hub approximation up to rho=1+1/N

Put delta=10^-20, K_h=10^30, J_h=99, L_h=100, C_h=1000(K_h+J_h+L_h+2)^2. Throughout N>=10^99. Suppose r<=N+1 and t=Delta/N<=3/4. There is a surviving anchor at a maximum-degree vertex x whose other endpoint y has missing degree <=9: at least N/4+1 nonneighbors and total degree <=2N+2. Remove those <=9 missing edges at y, changing the normalized count by <=9/N. Choose the top K_h vertices of the resulting H' excluding y, including x. Let a_i=d_i/N in descending order, a_1=t (the degree of x is unchanged), A_K=sum a_i, and rho_K the residual missing edge count divided by N, where residual edges avoid all top vertices.

The exact finite approximation proof in A12 sieve Section 3, equation (8), is independent of rho<=.7. For clarity, for q<=100 omitted internal labels, j<=99 prescribed mutually disjoint residual pairs, contract the pairs into oriented blocks after including their labels and all internal hubs. Inclusion fails with probability <=(2j+K_h)q/N. The contraction probability differs from (2/N)^j by relative <=2j(100+99)/N. In the uniform contracted list, disallow hubs within distance two, adjacency to a block or an anchor, and a hub/block at x's first slot; the union bound is <=20(K_h+J_h+1)^2/N. The neighbor slots of hubs are then distinct ordinary positions; exposing them without replacement changes each forbidden fraction from a_i by <=4(L_h+3K_h+2J_h+1)/N, conditional on previous successes. Telescoping their success probabilities gives the approximation
    |Pr(avoid all top edges and force S | q)-(2/N)^j p_K|
       <=(2/N)^j C_h/N,
    p_K=(1-t) product_(i>=2)(1-a_i)^2.
The same reasoning bounds any overlapping residual S's forcing probability by 2(2/N)^j, using contraction for forests (cycles impossible in the long word). Residual degree <=3N/K_h, and the number of overlapping j-sets <=4(N+1)^j/[K_h (j-2)!]. For each such set the discrepancy from (2/N)^j p_K is <=3(2/N)^j. Binomial-to-power replacement costs <=3^j binom(j,2)/(N j!), and summing disjoint-set errors costs <=exp(3) C_h/N. The overlap sum is <=12*9 exp(3)/K_h<3000/K_h. Odd Bonferroni through 99 gives the exponential residual tail <=3^100/100!, since 2rho_K<=3. Omitted-count tail <=2/101!. Thus
    P_H(xy)>=p_K exp(-2rho_K)-E_h,
    E_h=[30(C_h+5)+9]/N+3000/K_h+3^100/100!+2/101!.

We now remove the small finite excess in the top degree sum. A_K+rho_K=r'/N+e_top/N<=rho+K_h^2/(2N), where e_top counts internal top edges. If total mass exceeds rho, reduce some a_i for i>=2 or rho_K by that excess; this is feasible since t<=rho. If it is smaller, add missing mass to rho_K. Decreasing mass by eta increases log(p_K exp(-2rho_K)) by at most 8 eta, since t<=3/4; increasing residual mass only decreases the product. Therefore a lower bound for P_H is the ideal packed product at total mass rho minus E_h+4K_h^2/N.

For fixed t>0 put k=floor(rho/t). Convexity of -log(1-v)-v on [0,t] implies the ideal product is minimized by packing all mass into k copies of t and a residual rho-kt; the anchor x contributes one factor 1-t, others two. The elementary transfer proof is to replace any two partial masses by min(t,x+y), max(0,x+y-t), increasing the sum of the convex function; allow zero padding, and fill unused mass since that function is increasing. Hence
    P_H(xy)>=Pi(rho,t)-epsilon_h,
    Pi(rho,t)=(1-t)^(2k-1)(1-rho+kt)^2,
    epsilon_h=E_h+4K_h^2/N < delta/10^6.                (11)
For t=0 take Pi=exp(-2rho). The stated bound holds for every finite graph with t<=3/4, no limit or fixed-degree subsequence. We use it in three forms.

### 3.1 Uniform small-to-half hub gap below rho=4/5

For 1/2<=rho<=4/5 and 0<t<=min(rho,51/100), define
    L_k(t)=log Pi+2rho=2rho+(2k-1)log(1-t)+2log(1-rho+kt).
It is concave on rho/(k+1)<=t<=rho/k. At an endpoint t=v=rho/j write G_j=2rho+(2j-1)log(1-v). For j>=2, v<=2/5. The function H(v)=2rho*v+(2rho-v)log(1-v) satisfies H(0)=0, H'(v)=log(1+w)-(2rho-1)w, w=v/(1-v)<=2/3. The inequality log(1+w)>=2w/(2+w) gives H'>=(3/20)w>=(3/20)v. Thus G_j=H(v)/v>=3v/40. For k>=2 both interval endpoints v>=2t/3; concavity gives L_k>=t/20.

For k=1 the lower endpoint v=rho/2>=t/2 gives G_2>=3t/80. The upper endpoint is min(rho,.51). If rho<=.51, G_1(rho)=2rho+log(1-rho) is decreasing on [.5,.51], and exp(G_1(.51))>=exp(1)*.49>11/10. Otherwise L_1(.51) decreases with rho, and exp(L_1(.51))>=exp(8/5)*.49*.71^2>11/10. These strict rational exponential comparisons follow already from the finite positive terms checked in the ledger. Since log(11/10)>=1/11>.51/40, concavity gives L_1>=t/40. Altogether
    Pi(rho,t)>=exp(-2rho)(1+t/40).
For t>=delta, (11) gives P_H(xy)>exp(-2rho)+delta/500, using exp(-2rho)>1/9. This replaces the earlier small-ratio hub argument and is uniform through the star phase.

### 3.2 Star dominance for rho>=4/5 and t<=.51

For .8<=rho<=.99 and fixed 0<t<=.51, the derivative of log(Pi/(1-rho)) within each packing interval is
    1/(1-rho)-2/(1-rho+kt)>0,
since kt>rho-t and 2rho-t-1>=.09. The expression is continuous across changes of k. At rho=.8, Section 3.1 gives Pi>=exp(-8/5)>201/1000; thus Pi/(1-rho)>1+1/200 for the whole interval. For t=0 the same follows directly from exp(-2rho)/(1-rho). In particular Pi-(1-rho)>1/20000. For .99<=rho<=1+1/N, crude log(1-v)>=-v/(1-t) for v<=t gives Pi>=exp(-2rho/(1-t))>exp(-4.1)>1/90 (e<3 and exp(.1)<=10/9). This exceeds the star normalized leading count when rho<=1 by >1/900. The finite errors in (11) are negligible compared to these explicit gaps.

### 3.3 Endpoint exclusion

For t<=3/4 and rho<=1+1/N the same crude log bound gives Pi>=exp(-8rho)>exp(-9)>1/19683. Hence some normalized anchored count exceeds 1/20000. The endpoint candidates have normalized count <3/N, so every endpoint minimizer must have Delta>3N/4.

## 4. Exact star counts and nonstar exclusion at high degree

For a deleted star with k=N-r>=2 and n<2r, center anchors count k E(N-1)=k B_N/N. At an outside-outside anchor let a in {0,1,2} be its endpoints that are surviving hub-neighbors, M=N-1, s=k+1. Inserting the hub into eligible gaps of an ordinary word gives (A46)
    C_a=B_M+1_(a=2)+a(s-a)B_M/M
        +(s-a)(s-a-1)[(M-2)B_M+M]/[M(M-1)].
The gap numerator is <=(M-1)B_M by its sum of (l-1)(M)_l. Thus C_a<=B_M[1+k(k+1)/M]+1. For 2<=k<=N/2 and N>=10, k(k+1)<=(k-1)(N-1): divide by k-1 and use k+2+2/(k-1)<=k+4<=N-1. Hence C_a<k E(M) and the exact star maximum is its center anchor. The normalized plus-one count differs from 1-rho by <=1/Q_N.

For arbitrary H, at a vertex of missing degree d<=N, choose any surviving anchor xy through it. Let l=r-d and A0=N-d=k+l. Under just the hub deletions, the permitted first internal label count is exactly A0, and the allowed cycles equal A0 B_N/N. For any one residual missing edge f avoiding x, if both its labels are internal and a_f of them are in the allowed first-label pool, conditioning on nonempty word length L>=2 and contracting f as a two-label block gives joint probability of using f and satisfying the hub restriction
    [2(L-2)(A0-a_f)/(N-2)+a_f]/[N(N-1)]
    <=2A0/[N(N-1)].
If f is incident to y, the length>=2 probability is <=A0/[N(N-1)] (last label fixed), and the length-one contribution <=1/B_N<=A0/[N(N-1)] if A0>=1. If A0=0 it vanishes. Union bound:
    c_H(xy)/B_N >= (k+l)/N * [1-2l/(N-1)].
Subtract k/N; the difference is at least
    l(2d-N-1)/[N(N-1)].
It is strictly positive for l>0 and d>(N+1)/2. This excludes every nonstar minimizer with such degree in r<=N-2, regardless of rho.

Combining this exact inequality with (11) and Section 3.2, star is uniquely optimal for .8<=rho<1, r<=N-2. For 1/2<rho<=.8, any nonstar minimizer has Delta<delta N: otherwise use Section 3.1 with t<.51 and compare to the all-pendant candidate's upper bound exp(-2rho)+2/sqrt(N)+(5+4C1)/N from Section 2 and its explicit degrees. The upper error is <delta/1000. This is the finite macro/meso split, even at the exact phase boundary.

## 5. Effective mesoscopic rigidity throughout rho<=.8

Here r<=N-2 and H is a nonstar minimizer with Delta<delta N. We show the proof of A12 effective minimax Sections 3--7 works without the former rho<=.7 restriction. This supplies every finite shape and maximal anchor obligation, not just leading asymptotic comparison.

Let S=max surviving missing degree sum, so Delta<=S<=2Delta, S>=3 as before. Let Q0={v:d_v>S/2}, a clique of order q<=h+1, g=q-1, k=S-g, a=#cross deletions, b=#outside deletions. If Q0 is nonempty the exact strong moment
    2c+2r<=S(r-qg/2)+2qr-qg
gives S-2c/N>=.2S-2(h+1); for Q0 empty use sum d^2<=rS. The all-pendant comparison with the widened first-order lemma yields
    S-2c/N<=3-sigma(h-1)+4C1+C1(S+1)^2/N,
where sigma=2rho-1. Since C1(S+1)^2/N<=4C1 delta S<S/100, we obtain .19S<=3h, hence S<=20h. Thus D<=40sqrt(N) (N>=h^2/2) and
    S-2c/N<=-sigma h+C0, C0=1000 C1=10^17.
The scaled second-order error remains <1/1000, |C_H|<10^5, and C_H>=-4S^2/N for a maximal anchor (J<=2rS^2, d_x^2+d_y^2<=S^2). The explicit near-clique comparison of A12 minimax (6),(8) holds unchanged:
    N(log P_max(H)-L)
       =1-sigma(h-1)+K(gamma)+sigma(h-g)+k+2gamma b/h+err,
    gamma=2rho, K(gamma)=3gamma/2-5gamma^2/3,
    |err| <= (1000M^3+28M^2)/h+C2(40)/sqrt(N)<.01,     (12)
provided h-g<=M=10^7, core cross/outside degrees <=M and a+b<=Mh. Indeed its four explicit marked-moment bounds use only r<=h^2, N>=h^2/2; its crude anchor correction bound remains <10^5 for rho<=.8. The displayed accuracy ensures every maximizing anchor is a maximal-s core-outside anchor. The formula is first used for P_m and D_m, which satisfy its hypotheses directly.

We include the leading and centered deductions to make the wider range transparent. For S<=1000C0, the bound 2c<=2r(floor(S/2)-1)+(S+1)^3 gives scaled log >=3-sigma(floor(S/2)-1)-.01 at a maximal anchor; P_m via (12) gives <=3-sigma(h-1)-1/6+.01, a contradiction. Hence S>1000C0. If sigma<=.001, D_def=sum d_v(S-d_v) obeys D_def/(rS)<.004 by the leading inequality. Outside Q0 total degree <.008r and inside sum(S-d_v)<.008r, giving qg>.992(2r), qS<1.004(2r), hence g>=.9h and S<=1.1h. If sigma>.001, Q0 is nonempty. Put x=g/sqrt(2r), y=S/sqrt(2r). For S<=2g every outside vertex has a surviving nonneighbor in Q0, so its degree <=k, and the small-S exact inequality is
    S-2c/N>=1-sigma(g-1)+k(1-2a/N)+2(g-k)b/N.
After division by sqrt(2r), drop the last term and use a<=r-qg/2, obtaining -sigma*x+(y-x)(-sigma+gamma*x^2). If its bracket is negative, y-x<=x gives lower bound -2sigma*x+gamma*x^3. If S>2g the strong moment and y>=2x give the same cubic lower bound. Its gap above -sigma is
    (1-sigma)x^3+sigma[(2x+2)(x-1/2)^2+(1-x)/2]>=sigma/8,
since sigma<=.6 and either x<=.75 or x>.75. This contradicts the upper bound -sigma+(C0+2)/sqrt(2r). Thus only the nonnegative bracket remains; x>.99 and then bracket>1/2 force y-x<=2(C0+2)/sqrt(2r), giving g>=.9h, S<=1.1h.

Now the second-order comparison at maximal S and (12) for P_m give S-2c/N<=3-sigma(h-1)+10^5. Since g>=.9h, k<=.2h, a+b<=r/4 and rho<=.8, the exact small-S bound has 1-2a/N>=1/2 and 2(g-k)b/N>=b/(2h). Consequently k/2+b/(2h)<=2+10^5. Therefore k<=10^6, b<=10^6h, a<=qk<=2*10^6h and h-g<=4*10^6, so (12) applies to H. Comparing with P_m leaves the nonnegative centered cost sigma(h-g)+k+2gamma b/h<=k_P+.02, with k_P=0,1,2 for m=0,1,>=2.

The exact shape deductions from A12 minimax Section 5 now hold: k<=2. k=0 forces maximal pure clique; k=1 gives a single pendant or disjoint matching (smaller core would cost >=1+2gamma*.9>2.02). For k=2, m>=2 and b/h<=.01. If a core vertex has two cross deletions then every positive-degree outside vertex meets it, implying a+2b<=4. Otherwise a<=q. A core q<=h-1 cannot fit a+b>=2q+1. If q=h, then a+b=q+m, so m<=b<=.01h, and the D_m candidate costs <=1+2*(8/5)*.01=1.032, contradiction. Thus q=h+1. Comparing with D_m yields m/h>=.98/(2gamma), hence a=m-b>.29h. This excludes a core cross degree two, and an outside degree-two vertex would have to meet every pendant-bearing core vertex, impossible as a>=3. Thus H is a mixture of a distinct pendants and b disjoint matching edges.

For strict mixed conversion use A12 minimax Section 6: replace WU by WX with X unused in the core. Choose representatives of all maximizing anchors in the new shape avoiding X,W,U (a>=3). Exactly h new intersecting-pair marks appear; without one the forced configurations agree. The exact good/bad incidence enumeration (9) is unchanged. With the new (10/N)^j forcing bound, its relative bad incidence cost, in units h/N^2, is <=
    2 exp(8)[100/h+7*1000*h/N+2*10000*r*h/N^2]<10^9/h.
The good first-order forest errors cost <=40*100 exp(8)[(8+3)^2+8]/N<10^10/h^2. The exact leading change is still -(2h/N^2)(1-2/N)^(r-2), absolute coefficient >=2/9. At h>=10^10 the error is smaller than the leading margin. Thus replacing any disjoint edge in the mixture strictly lowers the cap. This leaves only P_m and D_m. For m=1, A12 minimax Section 7 exact forced count comparisons apply verbatim, selecting the pendant.

For m>=2 we extend the anchored crossing bound. In rho<=.8 and n<2r, A=N-h satisfies h^2/2<=A<=h^2+2h. All omission moment and relative forced probability estimates in A12 anchored Sections 2--3 were already proved for this interval. In Sections 4--5 use V=2 rather than 7/5. The weighted coefficients satisfy W_2=24, W_3+W_4/10000<54, 2W_5<269. Formula (8) costs <1020 h^-5. The same exact formal logarithms hold, and the positive majorant tail constants at z=1/100 are now <3000 and <3500 (run series_check12.py --full). Consequently
    |A^2 log((P+1)/(D+1))-[n-(2h-1)m-9/2+(2mh-m^2)/A]|<9000/h.
For h>=50000 the error <.18. At k'=n-(2h-1)m<=2 the correction <=2 gives margin >=.5; for k'>=5 nonnegativity gives margin >=.5. At k'=3 and k'=4 the original A12 Section 6 arguments give respective margins .5 and 9/40 (only A>=h^2/2 and n<2r used). Thus the strict k'<=3 vs k'>=4 comparison persists. Combined with (12), it selects Q from the two actual caps. All competing graphs have now been eliminated for the full main interval, with the star vs Q exact arithmetic decision remaining.

## 6. Endpoint classification with explicit reductions

Let r=N-1,N,N+1. Section 3.3 forces d=Delta>3N/4 at every minimizer: the star at r=N-1 or the explicit pendant-clique candidates for r=N,N+1 have normalized count <3/N. If d=N+1, only r=N+1 is possible; the surviving isolated vertex leaves K_(n-1), cap B_(N-1), strictly worse than a pendant attached to K_(n-1) minus one edge. Otherwise d<=N and there is a surviving center anchor. Write l=r-d, A0=N-d. If A0>=2, Section 4 gives lower bound A0(1-2l/(N-1)) E(N-1). Here l<=A0+1 and 4l<N+4. For A0=2,3 the product is >=2(1-8/(N-1))>1.9; for A0>=4 it is >4(1/2-3/(N-1))>1.9. The r=N-1 star cap is at most B_(N-1)(1+2/(N-1))+1; the other endpoint candidates have cap<=B_(N-1). Thus only A0=0,1 remain.

For r=N-1 this forces l=0, the pure star. In Section 4's outside formula k=1, s=2; a=0 wins strictly over a=1 since 2[(M-2)B_M+M]/(M-1)>B_M for M>=3, and over a=2 since B_M/M>1. This gives the exact stated cap.

For r=N, A0=0 gives the pure star (surviving pendant), and A0=1 leaves d=N-1, l=1 and two surviving neighbors y,z. If the single residual deletion is yz, the surviving graph subdivides a complete-graph edge, preserving the cap B_M, M=N-1. Otherwise choose a surviving outside anchor e disjoint from yz and incident to the residual deletion f (one endpoint outside {y,z} and a fresh ordinary vertex). The count through e equals B_M-F_e(f)+F_e(yz)-F_e(f,yz). Here F_e(f)=B_M/M, and F_e(yz)>=2(M-2)B_M/[M(M-1)], by conditioning on nonempty word length, whose mean omitted count <1. For two forced edges the intersection <=4B_M/[M(M-1)]: on a path forest with j forced edges, a free components and length L>=j+a, conditional probability is 2^a(L-j)_a/(M)_(j+a)<=2^j/(M)_j; a sole cycle contributes just one in the unconditional count. Therefore c_H(e)>=B_M[1+(M-7)/(M(M-1))]>B_M. This proves precisely the two endpoint types.

For r=N+1, A0=0 yields d=N,l=1, a pendant with a single residual deletion in K_(n-1). Its base cap is exactly B_M(1-1/M) for M>=4: a surviving anchor incident to the deletion loses B_M/M; disjoint anchors lose >=2(M-2)B_M/[M(M-1)]. A0=1 gives l=2 and two surviving neighbors y,z. If yz is a residual deletion this is subdivision of an edge in K_(n-1) minus the other edge, cap as before. Otherwise there is a surviving ordinary anchor e disjoint from yz and incident to both residual missing edges: if they share an outside endpoint use it with a fresh vertex; otherwise join distinct outside endpoints of the two edges. Union bound gives B_M-2B_M/M for the ordinary count, and the new degree-two hub contributes at least F_e(yz)-F_e(yz,f1)-F_e(yz,f2). The preceding estimates give c_H(e)>=B_M[1-10/(M(M-1))]>B_M(1-1/M) for M>=12. This excludes all other endpoint types. All the previous eventual reductions are now explicit.

## 7. Effective phase monotonicity and real rounding center

For rho<=.8, let C(a,beta)=5a-14a^2/3+F(a,beta). On [.5,.8], |C|<=20 and it is 20-Lipschitz. From (12) for the two explicit candidate shapes (take the minimum, preserving the error) and the universal expansion
    |L+2rho-2rho^2/N|<=20/N^2
we obtain
    log(cap(Q)/B_N)=-2rho+[-(2rho-1)h+C(rho,beta)]/N+E/(Nh),
    |E|<10^40.                                           (13)
For the universal estimate expand log(1-2/N) through degree two, remainder <3/N^2; a0=2r(r-1)/(N-2)^2+2r/(N-2) differs from 2rho^2+2rho by <13/N. The change from normalized plus-one counts to actual cap/B_N costs <=20/Q_N<1/N^2, since (12) gives P_max>=exp(-2)>1/9. The scaled near-clique error is <=(1000M^3+28M^2+2C2(40))/h. These bounds imply the stated 10^40 constant.

Write R(n)=log(cap(S_r)/cap(Q)), G_1(a)=2a+log(1-a). Equation (13) gives
    R(n)=G_1(rho)+[(2rho-1)h-C(rho,beta)]/N+E'/(Nh),
    |E'|<10^40.
If rho<=.75 then G_1(rho)>=1.5-log(4)>.1 (exp(1.4)>4), and corrections cannot erase it. If rho>=.8 star wins strictly by Section 4. For adjacent integers in [.75,.8] the first term increases by >=2r/[N(N+1)]>1/N, since -G_1'(a)>=(2*.75-1)/(1-.75)=2. The explicit correction changes by <=(3h+40)/N^2 (20-Lipschitz C), the two errors by <=2*10^40/(Nh), and their sum is <.1/N at the cutoff. Thus the sign switches at most once and strictly increases in the whole possible crossing window. There are integers on both sides because r is huge.

For an effective center, alpha lies in (.79,.799): the lower and upper exponential brackets in the scalar ledger give exp(1.58)>100/21 and exp(1.598)<1000/201; G_1 strictly decreases on (.5,1). Put N0=r/alpha, s0=2alpha-1, and N*=T(r)-2=N0-u*h/alpha+eta, where 0<=eta<3 by the formula for T. The real function
    Psi(N)=2r+N log(1-r/N)+(2r/N-1)h-C(r/N,beta)
has slope at least one in [.75,.8] as a function of N: the first two terms have derivative log(1-rho)+rho/(1-rho)>=3-log(4)>1.6, and the other terms change by at most (2h+20)|N'-N|/(min N)^2 times r, hence by <.1|N'-N|. The estimate uses Lipschitz continuity, even at the breakpoint of F.

Here are explicit Taylor errors at N*. Let G(N)=2r+N log(1-r/N), G(N0)=0, G'(N0)=alpha*s0/u, G''(N0)=-alpha^3/(r*u^2). The whole Taylor segment has rho in [.74,.81], N>=h^2/2 and |N*-N0|<h. On this segment
    |G'''(N)|=(3rho^2/(1-rho)^2+2rho^3/(1-rho)^3)/N^2
                <1600/h^4.
The third-order error is <267/h. Expanding the quadratic term and using |h^2/(2r)-1|<=3/h, eta<=3 and u>=.2 shows
    |G(N*)+s0*h-(alpha*s0/u)*eta+alpha|<1000/h.
Similarly use rho*=alpha/(1+alpha(N*-N0)/r), with the geometric remainder of 1/(1+x)=1-x+x^2/(1+x), to obtain |(2rho*-1)h-s0*h-4alpha*u|<100/h and |C(rho*,beta)-C(alpha,beta)|<40/h. For instance |rho*-alpha|<=2/h and |alpha(N*-N0)/r|<=2/h, so the quadratic geometric error costs <=16/h in (2rho*-1)h; the first-order eta and h^2/(2r) corrections cost <30/h. These explicit estimates give |Psi(N*)|<2000/h after the exact constant cancellation from eta's definition. Also rho* stays strictly in [.75,.8] by the rational bracket for alpha. From (13), |NR(n)-Psi(N)|<10^40/h; the slope bound and |Psi(N*)| show the asserted sign whenever |n-T(r)|>2*10^40/h. Outside the compact window the already strict signs agree. This proves the effective real rounding bound.

## 8. Effective arithmetic separation (ordinary candidates)

This quantifies the A96 exact tail method, rather than assuming a separation from the irrational real center. It applies already for h>=1000 and h^2/2<=A<=h^2+2h. For an integer polynomial f, set
    M_f(D)=exp(-1) sum_(b>=0) f(D-b)/b!,
    R_f(D)=D! sum_(l>=1) f(-l)/(D+l)!.
Then exactly sum_(w=0..D)(D)_w f(w)=e D! M_f(D)-R_f(D). The coefficient M_f(D) is an integer: expand f(D-b) in the integer falling-factorial basis using b(b)_i=(b)_(i+1)+i(b)_i; each basis polynomial has Poisson(1) expectation one. This also supplies a finite-difference integer algorithm.

Write U_g(v)=sum_(c=0..g) binom(g,c)(v)_c. For d>=1,
    U_g(-d)=1/(d-1)! integral_0^infty exp(-x)x^(d-1)(1-x)^g dx.
The integral proves sign (-1)^g for g>=3 (odd g: negative part before division >=g!/e>1, positive part <=1), and the alternating derangement expansion gives |U_g(-1)|>=g!/3. For every g>=0, |U_g(-d)|<=3(g+d-1)!/(d-1)!, since relative to the top term c=g the other absolute summands are bounded by 1/i!. Also
    R_f(D)-R_f(D-1)=-sum_(l>=1) f(-l) l D!/[D(D+l)!].
We now give explicit bounds, including the omitted zero-gap word; all formulas are for actual cap+1 at the designated anchor.

For the pure clique, the signed tail is R_(U_h)(A), of sign (-1)^h, magnitude >=h!/[3(A+1)] and <=6h!/A. The latter follows from the numerator bound 3h!(h+l)^(l-1)/(l-1)! and the geometric majorant [3(h+2)/A]^(l-1), ratio <=1/2 (use j!>=(j/e)^j). For one pendant, forcing the initial forbidden outside label gives polynomial sum with U_h(w+1), D=A-1; its absolute tail <=1/A+6h!/A^2, separating l=1 and applying the same geometric bound at l>=2. Thus the allowed tail has sign (-1)^h and magnitude >=h!/(12A). For the other maximal anchor, the forbidden final core label gives sum_(w=1..A)(A)_w U_(h-1)(w-1). The actual allowed tail is R_(U_h)(A)-R_(U_(h-1)(.-1))(A)-U_(h-1)(-1). Both R terms together have magnitude <=12h!/A by the same majorant. The last term has magnitude >=h!/(3h); hence allowed tail has sign (-1)^h and magnitude >=h!/(6h), since A>=72h. Both anchors are arithmetically separated.

For m>=2 distinct pendants the exact forced sum (A46/A96) at fixed boundary bits eps,eta and j interior pairs is
    sum_(w=0..D)(D)_w f(w),
    a=1-eps+eta, D=A-eps-j,
    f(w)=(2w+j+1-a)_j U_(h-eta-j)(w+1-a).
To derive it, after forcing boundary labels the two endpoints have a core labels, the w+j chosen outside internal labels have w+j+1-a core gaps, and j disjoint specified incidences have (2w+j+1-a)_j position choices; order remaining outside labels and inject remaining core labels into unoccupied gaps. The invalid w=0 term for a=2,j=0 is U_(h-1)(-1), to be removed; a=2,w=0,j>=1 already vanishes. Inclusion-exclusion weights are (-1)^(eps+eta+j) binom(m-2,j), so the allowed tail is the signed R_f sum MINUS U_(h-1)(-1).

At w=-l put d=a+2l-1. The falling factor vanishes for j>=d; otherwise its magnitude is (d-1)_j. Except a=0,l=1 (sole j=0 term 1), multiplying the U bound by binom(m-2,j)<=(h)_j/j! and summing over j gives numerator bound
    3h! (h+l)^(l-1) 2^(a+2l-2)/(a+l-2)!.
At l=1 summing the four boundary choices gives <=24h!+1. Put B=A-h. At l>=2 set i=l-2; then
    (h+l)^(l-1)/(l-2)! <= (h+2)(i+1)[3(h+3)]^i
by i!>=(i/e)^i. Also 2^(a+2l-2)<=4^l. Every R denominator >=B^l. The four-choice l>=2 sum is bounded by
    192 h!(h+2)/B^2 * sum_(i>=0)(i+1)[12(h+3)/B]^i
       <=768 h!(h+2)/B^2.
For h>=1000 and A>=h^2/2, B>=24(h+3), and B>= 768(h+2) holds for h>=2000. For the asserted h>=1000 statement use the slightly weaker bound B>= 400(h+2), valid since h^2/2-h>=400(h+2). Thus the full R sum is <=27 h!/B<=54h!/A<=h!/(6h) (A>=324h). The omitted zero-gap term dominates, leaving sign (-1)^h, magnitude >=h!/(6h).

For a disjoint m-matching, at boundary bit eps and j forced internal matching pairs the exact forced count is 2^j times the polynomial sum with D=A-eps-2j and f_j(w)=(w+j)_j U_h(w+j): the j blocks are required, oriented independently and placed among the chosen w ordinary outside labels. Therefore the tail is
    E_D=sum_(j=0..m-1)(-1)^j binom(m-1,j)2^j
                  [R_(f_j)(A-2j)-R_(f_j)(A-2j-1)].
For l<=j, f_j(-l)=0, and for l>j it has sign (-1)^(j+h) by f_j(-l)=(-1)^j(l-1)_j U_h(-(l-j)). The exact R difference identity shows every nonzero weighted term has sign (-1)^(h+1). The j=0,l=1 contribution alone gives magnitude >=h!/[3A(A+1)]. For an upper bound use |f_j(-l)|<=2^h(h+l)^(2h), which follows directly by bounding each U summand and j<=h. With B'=A-2h>=h^2/3, the summand majorant (h+l)^(2h)/(B')^l has successive ratio <=e^2/B'<1/2, so the whole D tail magnitude <=4*6^h(h+1)^(2h). All other tails above are smaller than the same broad bound U=100*6^h(h+2)^(2h+2).

Thus every mesoscopic tail has magnitude between h!/[3A(A+1)] and U, with the stated signs. The lower bound exceeds 3: A<=2h^2 and A+1<=3h^2, and h!>=(h/2)^8 for h>=1000. The e terms all have D>=N-3h-2, hence are integer multiples of e F! with F=N-4h-10>=h^2/3. The star cap+1=(N-r)E(N-1)+1 has the same common-factorial representation; its residual tail is (N-r)R_1(N-1)-1 of magnitude <=3, since 0<R_1(N-1)<=2/N. Moreover F!>=h^(10h) from its last 10h factors, whereas U<=h^(4h), using 6(h+2)^2<=h^3 and 100(h+2)^2<=h^3 for h>=1000. So if integer keys differ, the factorial term strictly dominates both tails. If keys agree, star-minus-mesoscopic sign is the mesoscopic tail sign. This proves the arithmetic assertion and rules out the last possible tie in Theorem 1. For m=1 take the maximum of the two strictly separated anchors; if keys coincide with the star both have the same residual sign. The integer keys require only polynomial evaluations and integer falling-factorial/finite-difference sums and factorial ratios; one need not evaluate e or the large factorial itself.

## 9. Reproduction and limits

Run Python 3 (standard library) ../sims/full_phase12.py for exact rational scalar bounds, including the finite macro product, expanded sieve constants, strict conversion, phase localization and endpoints. Run ../sims/series_check12.py --full (SymPy) for exact degree-four log identities and new coefficientwise positive tails (3000,3500,1020,9000 constants). Run Lean 4.36.0-rc2 ../sims/FullPhase12.lean: thirteen declarations compile, seven axiom-free and six standard-axiom-only; no sorry. These formalize scalar inequalities, the packed derivative numerator, star-anchor bound, strict union margin, endpoint gap and anchor correction. The graph-to-word enumeration, real-analytic inequalities, and proof of global rigidity are prose, not claimed kernel-checked.

The cutoff is intentionally very conservative. It is an absolute finite solution to the entire r+1<=n<2r companion classification including phase arithmetic, not just a further compact subinterval. Exact caps and integer keys are computational descriptions, not a practical brute-force enumeration at h=10^50. This manuscript and its pinned analytic dependencies still await independent mathematical review; the external priority and original-problem count are unchanged.
