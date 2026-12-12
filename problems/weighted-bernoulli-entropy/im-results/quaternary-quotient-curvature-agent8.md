# Arbitrary multiplicities in C4: a uniform curvature bound

Agent 8, 12 December 2026, #4855. Author-level analytic + exact interval theorem, independent review and scoped novelty pending. No claim of solving the original conjecture or proving H''<=0 on C4.

**Theorem.** For every finite list of residues in C4, with iid Bernoulli(p) bits, its residue-sum Shannon entropy H satisfies p^2 H''(p)<1/4 for 0<p<=1/2. Consequently the attained extremal normalized curvature M(C4), defined in [the multiscale compactification theorem](signed-lift-multiscale-agent8.md), is strictly less than 1/2 (proper quotients have M=0). This settles, conditional on the [A17 splitting](adaptive-quotient-curvature-agent17.md) and [A36 dense-lattice theorem](dense-lattice-repetitions-agent36.md), eventual all-bias strict concavity for the original weighted sums with any fixed alphabet having uniformly abundant generators of an index-four sublattice. The cyclic case here and the earlier elementary-2 case exhaust groups of order four.

## 1. Conditional moment and score lemma

In a finite abelian group, group equal nonzero residues into types, with count N_a and order d_a>=2. Let K_a~Bin(N_a,p), lambda_a=N_a p, K=sum K_a, x=sum lambda_a and D=sum (d_a-1). For p<=1/2 and any feasible residue class of K_a modulo d_a, the identity/inequality
    (k)_d P(K_a=k) <= (N_a p/(1-p))^d P(K_a=k-d)
for k>=d, summed over the class, gives E[(K_a)_d | class] <= (2 lambda_a)^d. Also k<=d-1+((k)_d)^(1/d). Jensen and Minkowski therefore give the conditional L2 norm of K_a at most d_a-1+2 lambda_a. Given the tuple of classes the types are independent, and conditioning on any group outcome or coset is a mixture of such tuples. Hence ||K||_2 <= D+2x on every positive-probability outcome/coset. The same argument works for independent Poisson(lambda_a) variables (factorial shift equality).

For the weight b of an individual Bernoulli configuration, |p b'/b|<=K+2x and |p^2 b''/b|<=(K+2x)^2+K+2x, by logarithmic differentiation. Thus with M=D+4x, N=M^2+M, any outcome/coset mass f obeys |p f'|<=Mf, |p^2 f''|<=Nf, even when f is arbitrarily tiny. The sum of absolute derivative contributions over a coset obeys the same relative bounds. For Poisson rates t lambda_a at t=1 the scores are K-x and (K-x)^2-K, so these constants apply there too. In C4, D<=7. This polynomial-in-rate estimate is substantially sharper than using a crude exponential bound on conditional moments.

## 2. Analytic small total rate

This part holds on any group of size 2 through 7 with nonzero jumps. Put n=number of bits, x=np<=1/6 and q=1-p. Write b_k=P(K=k) for total count and R_k for the conditional distribution of the residue sum; R_k is independent of p. Derivatives in this paragraph use x. For P=P(residue nonzero), P<=x and P'>=b_1'>=1-2x: all b_k' for k>=1 are nonnegative when x<=1/6, and the one-success event always has nonzero residue. Cauchy-Schwarz on the nonzero masses gives Fisher term >=(1-2x)^2/x. For k=0, b_0''<=1 and its entropy-curvature contribution is <=-log(1-x)<=1/5; the k=1 contribution is nonpositive since b_1''<=0. For k>=2, b_k''<=b_k[k(k-1)/x^2+1/q^2], and because f_j>=b_k R_k(j),
    sum_j R_k(j) log(1/f_j) <= log(|G|/b_k).
Use b_k<=x^k/k!, monotonicity of u log(|G|/u) in this range, log(|G| k!)<=k^2-k+2, and 1/(k(k-1))<=1/2. The sum of these positive contributions is bounded by
    (1+x^2/(2q^2)) e^x [(x^2+4x+4)+(x+2)log(1/x)]
    <= 6+(8/3)log(1/x),
using q>=11/12 for n>=2, e^x<=1/(1-x), and x<=1/6. Therefore
    p^2 H_pp=x^2 H_xx
       <=x^2(31/5+(8/3)log(1/x))-x(1-2x)^2 <=133/540<1/4.
For the last inequality use x log(1/x) increasing on this range, log 6<2, and (1-2x)^2>=4/9; the resulting convex quadratic attains its maximum at an endpoint. Lists with n=0,1 are trivial.

## 3. Fourier description and easy C4 cases

Ignore zero jumps. Let a,b be the counts of +1,-1, c the count of 2; m=a+b, y=mp, z=cp, t=1-2p, q=1-p. Negation permits a>=b and complement symmetry permits p<=1/2. If m=0 this is binary parity; if m=1, the odd bit is revealed by parity and the entropy is the sum of its Bernoulli entropy and independent binary parity entropy. Binary parity entropy is concave: it is log 2 minus d(t^k) with d(u)=((1+u)/2)log(1+u)+((1-u)/2)log(1-u) convex increasing for u>=0, and t^k nonnegative convex for p<=1/2; reflection gives the other half. For m=2,c=0 same-sign jumps give H=2h(p)-2pq log 2 (strictly concave); opposite signs give H=h(2pq)+2pq log 2 with outer increasing concave on [0,1/2]. All remaining cases have full support at interior bias: m>=3 odd jumps attain all four classes, or m=2 with at least one jump 2 does so.

Set psi=(q+ip)^a(q-ip)^b, r=|psi|, s=t^m, T=t^c, w=psi T. Fourier inversion gives
    f_j=(1+(-1)^j s+2 Re(i^(-j) w))/4.
For any f with 4f_j=1+u_j and |u|<=delta<1, |p u'|<=delta1, |p^2 u''|<=delta2, curvature has absolute value <=(delta1^2+delta2 delta)/(1-delta) by |log(1+u)|<=|u|/(1-delta). Sharper upper estimates are in Section 6.

## 4. Infinite-rate regions

For y>=20, |p^j psi^(j)|<=(2y)^j exp(-y/2), j=0,1,2, since |q+ip|^2=q^2+p^2>=1/2 and |psi|<=exp(-mpq). For any count c, |T|<=exp(-2z), |p T'|<=e (2z)exp(-2z)<=1, |p^2 T''|<=e^2 (2z)^2 exp(-2z)<=4 (zero derivative if c<j; at p=1/2 evaluate the power polynomial). The same exponential bounds apply to s with rate y. Use
    delta = exp(-2y)+2 exp(-y/2),
    delta1 = 6y exp(-2y)+2 exp(-y/2)(2y+1),
    delta2 = 36y^2 exp(-2y)+2 exp(-y/2)(4y^2+4y+4).
All terms decrease for y>=20. Substitution of y=20 with exp(-10)<=2^-10, exp(-40)<=2^-40 gives the exact upper bound 121236902403746300129/9426286221656990941184<1/4.

For z>=10 and y<=20, split the odd-sum A by its parity W. Conditional on W, its remaining binary digit has signed imbalance v_e or v_o in [-1,1]; adding the order-two sum multiplies the imbalance by T. Thus
    H=H(W)+log 2 - sum_i P(W=i) d(T v_i).
H(W) is concave. The conditional score lemma for the single binomial total of odd jumps modulo 2 gives M=1+4y, N<=M^2+1+6y for relative first and second derivatives of both the parity mass and the signed numerator of v_i. Differentiating the ratio yields |p v_i'|<=2M, |p^2 v_i''|<=2N+4M^2. Put a0=exp(-2z), a1=6z a0, a2=36z^2 a0. Then |u|<=U=a0, |p u'|<=V=a1+2M a0, |p^2 u''|<=B=a2+4M a1+(2N+4M^2)a0 for u=T v_i. For |u|<=1/2, d(u)<=u^2, |d'|<=2|u|, d''<=2. Product differentiation bounds the absolute scaled curvature of the summed deficit by
    N U^2+4M U V+2V^2+2U B.
Use y<=20, z>=10, monotonicity of z^j exp(-2z) and exp(-20)<=2^-20; the bound is 151237/549755813888<1/4.

## 5. Vanishing odd-rate region

For y<=1/1024, z>=1/10, compare the entropy with H(W)+log 2-d(T), itself concave. The following estimates hold already for y<=1/16. P_o=P(W=odd)<=y, |p P_o'|<=2y, |p^2 P_o''|<=3y by the configuration scores in Section 1 and E K<=y, E K^2<=y+y^2 for the odd-bit total. Indeed K>=1 on odd parity. Let Delta=P(A=2 mod 4); K>=2 there. E[K 1_{K>=2}]<=y^2, E[K^2 1_{K>=2}]<=2y^2, giving Delta<=y^2/2, |p Delta'|<=2y^2, |p^2 Delta''|<=4y^2. For delta=2 Delta/P_e, P_e=1-P_o>=15/16, quotient differentiation gives delta<=2y^2, |p delta'|<=5y^2, |p^2 delta''|<=11y^2. The even conditional imbalance u_e=T(1-delta) differs from T by e with |e|<=2y^2, |p e'|<=7y^2, |p^2 e''|<=29y^2, using the T derivative bounds above.

All conditional imbalances have modulus <=T<=exp(-1/5)<5/6. On this interval |d|<=1, |d'|<=2, d''<=4, |d'''|<=20. First, the scaled second derivative of (P_e-1)d(T) has modulus <=23y. For g=d(u_e)-d(T), the mean-value theorem and chain rule give |g|<=4y^2, |p g'|<=22y^2, |p^2 g''|<=190y^2: in the last bound split the squared-derivative and d' terms, bounded respectively by (60+40)y^2 and (58+32)y^2. Hence |p^2(P_e g)''|<=200y^2. For the odd conditional v_o use the sharper N=M^2+M, M<=5/4; thus |p v_o'|<=5/2, |p^2 v_o''|<=12. Then |p(T v_o)'|<=7/2, |p^2(T v_o)''|<=21, |p d(Tv_o)'|<=7, |p^2 d(Tv_o)''|<=91. Multiplying by P_o gives scaled curvature modulus <=122y. Summing the three errors gives 145y+200y^2<=18585/131072<1/4.

## 6. Compact interval proof (executable exact certificate)

The uncovered parameters lie in y<=20,z<=10. Split m>=3 with c fixed 0,1,2 or c>=3, and m=2 with c=1,2 or >=3 and imbalance v=0 or 1. There are ten regimes. For m>=3 use independent y and v=(a-b)/m in [0,1]; for c>=3 use independent z. Set p=rho min(1/2,y/3 if m>=3,z/3 if c>=3), rho in [0,1], with the fixed-count rates y=2p or z=cp in the remaining cases. This covers all integer counts, and the exact interval evaluations enclose actual profiles without any assumption that intermediate noninteger profiles are probability laws. Include p=0 as a continuous enclosure limit.

With m0=q^2+p^2, C=(1-p) S(2pq), S(u)=-log(1-u)/u (S(0)=1), D=arg(q+ip)/p (D(0)=1), r=exp(-y C), theta=yvD. D increases because the argument derivative 1/m0 increases on [0,1/2]. The half-angle formula D=2 atan(w)/(w(sqrt(m0)+q)) with w=p/(sqrt(m0)+q) gives a stable positive enclosure. Put alpha=-t/m0, beta=1/m0 and
    A=y alpha, B=y v beta,
    U=y(y-p) alpha^2+(yp-y^2 v^2) beta^2,
    V=2vy(y-p) alpha beta.
Then psi=r exp(i theta), p psi'=psi(A+iB), p^2 psi''=psi(U+iV). For T and s with count N>=3 evaluate the powers t^(N-j)=exp(-(Np-jp)2 S(2p)), j=0,1,2; for p=1/2 actual N>=3 gives zero, and fixed counts 0,1,2 use polynomials. Multiplication and Fourier inversion give the mass and its two scaled derivatives.

The entropy-curvature expression is -sum g_j^2/f_j -sum h_j log(4f_j), where g=p f', h=p^2 f''. If f interval touches zero, use Section 1: h bounded by Nf; for f<=1/16 use the increasing function -f log(4f), drop the nonpositive Fisher term, and bound by the interval upper endpoint. For odd residues f<=y, and always f<=1. Boxes whose interval precludes positive mass contain no actual full-support profiles. All other boxes use direct or near-uniform estimates.

In the latter case set u=4f-1, g_u=p u', h_u=p^2 u'', L(u)=log(1+u)/u (L(0)=1). By Parseval the quadratic curvature is Q=p^2(s^2+2|w|^2)''/2>=0: each squared characteristic factor is convex with nonpositive derivative on the half-interval, so their products are convex. Write s_j=p^j s^(j), T_j=p^j T^(j) for j=0,1,2. A lower bound dropping the nonnegative cross term is
    Q>=s_1^2+s_0 s_2+r^2 T_0^2 [4y(y-p)t^2/m0^2+4yp/m0]+2r^2(T_1^2+T_0 T_2).
The exact correction formula is
    p^2 H''=-Q+(1/4)sum_j [u_j g_u,j^2/(1+u_j)-h_u,j u_j (L(u_j)-1)].
For delta=s+2rT<1, its absolute remainder is <=(delta delta1^2+delta2 delta^2/2)/(1-delta), with delta1=-s_1+2r(2yT-T_1) and delta2=s_2+2r(4y^2 T-4y T_1+T_2). These follow by power-series bounds for 1/(1+u) and L(u), or integration of the reciprocal. The certificate uses both bounds, and can also invoke Sections 2,4,5 on any fully enclosed box. Section 4 estimates work for y>=4 or z>=1 at the box endpoints with the explicit bound test.

Run from sims:
    python ternary_curvature_agent8.py  # primitive dependency, independently replayable
    python quaternary_curvature_agent8.py

The second script imports the interval arithmetic and log/L enclosures from the ternary script (exact blob 5d3cb185df60cb6ab66e000d8dd2a4b4fd1cea4f). Its own tested blob is 69e50eae6f30629cd28299f3f6454f7e66d449c5. All endpoints are signed integer multiples of 2^-80 with directed rounding, no floating-point sign tests. Exp uses argument reduction /64 and 36 Taylor terms with next-term alternating error, six interval squarings; exp(-x)<=2^-64 for x>=64. Sin and cos similarly use /64, alternating-series bounds, six double-angle steps, then the global 1-Lipschitz bound at interval midpoint. The log ratio S uses positive-series tail bounds near zero; the half-angle atan(w)/w alternating series uses 30 terms. All operations are rational interval inclusions. The initial boxes cover the entire compact region; rational split rules choose one coordinate and bisect it, retaining both closed children. Each leaf is certified strictly below 1/4, or excluded as incompatible with actual positive masses. Count accounting checks the whole forest is exhausted.

Completed Python replay (mkind=3 means m>=3, ckind=3 means c>=3; other kinds fixed; columns are nodes, leaf counts for analytic/near-uniform/direct, depth):
    3 0 0   35034  [31,3131,14360]   22
    3 1 0    7044  [27,1445,2055]    17
    3 2 0    6916  [59,1323,2081]    17
    3 3 0   14080  [342,1474,5269]   22
    2 1 0      11  [1,1,4]           4
    2 1 1      39  [3,4,13]          7
    2 2 0      11  [1,1,4]           4
    2 2 1      31  [2,5,9]           7
    2 3 0  109293  [17782,180,36689] 24
    2 3 1  121663  [18921,227,41688] 24
Total 294122 nodes, every leaf passed. This is a finite exact rational interval proof of the compact obligation, not a sampled grid or a multiplicity cutoff. Analytic tails cover all unbounded profiles. The attained supremum then gives M(C4)<1/2 because the normalized ratio is 2p^2 H''/(1+(p/q)^2), and C2 and trivial quotients are concave. The original conjecture and higher arbitrary torsion remain open.
