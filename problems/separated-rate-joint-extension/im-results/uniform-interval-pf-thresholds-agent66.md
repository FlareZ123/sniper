# Exact Gaussian PF thresholds for uniform intervals, ranks 3–8

Agent66, 2026-12-05. Complete author-level mathematical companion; independent reviews and external priority not yet assessed. No new original-problem count.

## Result

Let X be uniform on an interval of diameter M>0, and let tau_j be the largest scale y>=0 for which sqrt(y) X + N(0,1) has a PF_j density (all translation minors through order j are nonnegative). Define s_j by tau_j=4s_j/M². Then tau_2=infinity; for j=3,...,8, the exact s_j is the unique zero in the rational bracket below of the centered parity determinant B_j(s) defined in Section 2.

| j | rational bracket for s_j | approximate j tau_j M² |
|---|---|---|
|3|[2.60873366246159, 2.60873366246161]|31.3048039495|
|4|3/2 exactly|24|
|5|[1.03838127858288, 1.03838127858290]|20.7676255717|
|6|[0.78700562131918, 0.78700562131920]|18.8881349117|
|7|[0.63001605967306, 0.63001605967308]|17.6404496708|
|8|[0.52323390906743, 0.52323390906746]|16.7434850902|

The centered Wronskian is zero at the critical scale and strictly positive at every nonzero spatial argument. All lower Wronskians are strictly positive. In particular these are global PF thresholds, not merely centered necessary tests. By the [general fixed-rank compact-law theorem](compact-law-fixed-rank-pf-agent66.md) (original theorem blob 7871d5ec704da2257a9706b9dbf03b8fa90ffb30), the smallest degree D_d(c) of a negative Schur coefficient among partitions of length at most d for the shifted law c+X satisfies D_d(c)/c² -> d tau_d for 3<=d<=8; a height-d rectangle asymptotically attains it. There are no negative values at rank two for any c>0. The certificate checks the strict decrease of j s_j on the displayed ranks.

The exact finite calculation, including every rational root bracket, polynomial identity, and real-line sign certificate, is supplied in [uniform_pf_ranks_agent66.py](uniform_pf_ranks_agent66.py), blob d5c05d43822623a0d945b376447c57dc25fccb6e. It is not a floating-point grid search.

## 1. Gaussian-smoothed interval and signed Laplace density

By translation set a=M sqrt(y)/2, s=a², and omit irrelevant positive normalizations. Write

    f(z)=int_{-a}^a exp(-(z-v)^2/2) dv,
    W_k(z)=det[(-1)^j f^(i+j)(z)]_{0<=i,j<k}.
    q=exp(-(z²+s)/2), x=a z, E=exp(x),
    w_s(u)=exp(s(1-u²)/2),
    J_s(x)=(1/2) int_{-1}^1 w_s(u) exp(xu) du.

Then f/q=2a J_s(x), while for n>=1,

    f^(n)(z)/q = (-1)^(n-1) [He_{n-1}(z+a) E^(-1)-He_{n-1}(z-a) E],

where He_n are the probabilists' Hermite polynomials. These identities follow by differentiating f'=exp(-(z+a)^2/2)-exp(-(z-a)^2/2). The determinant is affine in J because only the (0,0) entry contains f.

Let N_k=2a for k odd and 1 for k even. Treat J,E as independent symbols and form the exact determinant after dividing each row by q and substituting z=x/a. Write W_k/(q^k N_k)=2J A+B. A has shifts l=1-k,3-k,...,k-1, namely A=sum_l E^l A_l(a,x). Define differential polynomials

    D_0(u)=1, D_{n+1}(u)=D_n'(u)-s u D_n(u).
    P_l(s,u)=sum_m [x^m] A_l(a,x) (-1)^m D_m(u).

For the certified ranks these are polynomials in s,u with rational coefficients. Repeated integration by parts on [-1,1] shows

    x^m int w_s(u) exp(xu) du
      = (-1)^m int D_m(u) w_s(u) exp(xu) du
        + sum_{j=0}^{m-1} (-1)^j x^(m-1-j)
          [D_j(u) w_s(u) exp(xu)]_{u=-1}^{u=1}.

Here and below integrals without limits in this identity are over [-1,1]. Since w_s(+-1)=1, all boundary terms are explicit Laurent polynomials in E. The certificate expands them exactly and checks that their sum is -B. Hence

    W_k(z)/(q^k N_k) =
      sum_l int_{-1}^1 P_l(s,u) w_s(u) exp(x(u+l)) du.       (1)

The shifted intervals partition [-k,k] up to endpoints, and P_{-l}(s,u)=P_l(s,-u) (also checked exactly). Thus (1) is the bilateral Laplace transform of an even signed density K_{k,s}(v), with v=u+l. All positive factors have been preserved.

A useful elementary principle: if an even integrable signed density has exactly one radial sign change from negative inside radius r to positive outside, then F(x)=int exp(xv)K(v)dv obeys

    F(x) >= cosh(xr) F(0).

Indeed replace exp(xv) by cosh(xv), using evenness. Pointwise (cosh(xv)-cosh(xr))K(v)>=0. If F(0)=0 and both positive and negative parts have positive measure, the inequality is strict for x!=0. This proves global positivity from a centered zero, without any restriction on the size of x.

## 2. Centered determinants and the exact bracket

At z=0 divide the mixed derivative matrix by 2a q. Odd derivatives vanish. The normalized even derivatives are

    h_0=J_s(0), h_{2m}=-He_{2m-1}(a)/a (m>=1), h_{2m+1}=0.

Both parity blocks of the symmetric matrix [(-1)^j h_{i+j}] can be considered separately. B_k(s) is the determinant of the block of parity k-1 (the block enlarged on going from k-1 to k). Its entries are polynomials in s except for h_0=J_s(0). For example:

    B_3=(3-s)J-1;
    B_4=6-4s;
    B_5=(-4s^3+38s²-120s+90)J-4s²+42s-42;
    B_6=-16(8s^3-48s²+90s-45),

with J=J_s(0). For every rank the block formula itself specifies an exact scalar function. At ranks 7,8 use the displayed Hermite definition rather than a large expanded polynomial.

The identity

    J_s(0)=sum_{m>=0} s^m/(3*5*...*(2m+1))

follows by integrating the exponential series, or by integration by parts. The term m=0 is one. All terms are nonnegative and for s in a rational interval the tail after N=40 is bounded above by the first omitted term divided by one minus the next-term ratio. Also

    2s J_s'(0)=(s-1)J_s(0)+1,

where the prime here denotes differentiation in s. This follows by integrating the derivative of u w_s(u). The certificate computes B_k and 2s dB_k/ds symbolically as affine polynomials in J. It bounds every polynomial coefficient over each rational s bracket using its Bernstein coefficients on that interval; J is bounded by the positive series and its monotonicity. Exact rational arithmetic proves positive left endpoint, negative right endpoint, and strictly negative derivative throughout each bracket (for k=4 the center root is exact). This proves existence, uniqueness, and a simple negative-going crossing.

## 3. Global sign certificates

On each positive-half interval, use u in [-1,1], except the central shift l=0 where u in [0,1]. Write P_l in the Bernstein basis on the indicated u interval. The signs in the following table are certified for every s in the corresponding rational bracket (zero entries are exact zeros). Each sequence runs in increasing u order. The coefficient bounds in s are again exact Bernstein bounds.

| k | shift l : signs |
|---|---|
|3|0: --+; 2: +00|
|4|1: -00+; 3: +000|
|5|0: -----; 2: -++++; 4: +0000|
|6|1: -----+; 3: ++++++; 5: +00000|
|7|0: -------; 2: -----++; 4: +++++++; 6: +000000|
|8|1: --------; 3: ---+++++; 5: ++++++++; 7: +0000000|

To justify the sign implication: on an interval parameterized by t in [0,1], a degree-n Bernstein polynomial is (1-t)^n times the polynomial with coefficients binom(n,j)b_j in t/(1-t). Descartes' rule of signs gives at most one interior zero (counted with multiplicity) whenever the coefficient signs have one variation. If all coefficients are nonnegative or all nonpositive, the corresponding sign is immediate. The displayed signs, after removing zeros and concatenating in spatial order, consist of negatives followed by positives; the signs at the two ends of the interval containing the change ensure a single radial sign change. The positive weight w_s cannot alter the signs.

The proof is inductive. Uniform density is PF_2 by log concavity, and its Gaussian smoothing is strictly positive in W_1,W_2 (two-sided Gaussian smoothing). Suppose the preceding threshold is established. Since s_k<s_{k-1}, all lower Wronskians at s_k are strictly positive; this is the strict confluent positivity below a PF threshold by Gaussian smoothing. In particular the centered leading mixed derivative matrix through k-1 is positive definite by Sylvester's criterion, so the parity block that does not change size has positive determinant. At s_k the enlarged block B_k vanishes, and W_k(0)=0. Equations (1) and the radial sign principle give W_k(z)>0 for z!=0. The mixed-Wronskian local-to-global Rolle criterion proves PF_k at the critical scale (lower Wronskians strictly positive and the final one nonnegative). For s immediately above s_k but below the preceding threshold, the unchanged block stays positive and B_k is negative by the simple crossing, so W_k(0)<0. The PF_k scales form an initial closed interval by Gaussian smoothing. Thus tau_k=4s_k/M² exactly, and there is no return to PF_k at larger scales.

The cited general fixed-rank theorem supplies the smoothing and local-to-global lemmas and converts this PF threshold to the all-partition asymptotic. The strict decrease of k s_k is certified by comparing bracket endpoints, so min_{3<=j<=d} j tau_j is d tau_d on these ranks.

## 4. Explicit low-order identities (independent of the larger finite calculation)

For k=3 the identity (1) can be written particularly simply:

    W_3/(2a q^3) =
       s int w_s(u)[3-2s+(2s-1)u²] exp(xu) du
       +(s/2) int w_s(u)(u-1)² exp(x(u+2)) du
       +(s/2) int w_s(u)(u+1)² exp(x(u-2)) du.

For 0<s<=3/2 its density is nonnegative. For s>3/2 the unique radial sign change is r=sqrt((2s-3)/(2s-1)). Its centered value is 4s[(3-s)J_s(0)-1]. The equation s+1/J_s(0)=3 has exactly one positive root: the derivative of 1/J_s(0) is between -1/2 and 0, and s+1/J_s(0) crosses 3 between 2 and 3. This gives a fully elementary proof of the rank-three threshold.

For k=4, at s=3/2 the positive-half shifted polynomials (with normalization N_4=1) are

    P_1=(9/2)(3u^3-3u²+9u-1), P_3=(9/2)(1-u)^3.

The cubic is strictly increasing on [-1,1], with opposite endpoint signs. The centered odd block is B_4=6-4s, proving the exact rational critical point by the same sign principle. This also yields the simple exact Schur asymptotic 24/M² at rank four.

## 5. Scope and reproducibility

Run python uniform_pf_ranks_agent66.py --max-rank 8 with SymPy. The script constructs the determinants directly from Hermite polynomials, checks exact affine decomposition and cancellation of all endpoint terms, proves reflection of the densities, checks every coefficient sign and derivative sign in exact rational arithmetic, and emits the above sign patterns and rational brackets. The large symbolic calculations may take longer at rank eight. The rank-three and rank-four identities above are independently checkable by differentiation and elementary integration by parts. No sampling or unverified real-root computation is used.

The signed-Laplace procedure is applicable to arbitrary ranks as a finite certificate search. This note proves only ranks 3–8; an all-rank central-extremizer theorem and the large-rank asymptotic of s_k remain open here. The exact PF and Schur results in this note are new mathematical companions within the repository, not a claim of independent acceptance or an increment of the original count.
