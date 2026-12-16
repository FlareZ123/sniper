# Fixed-coefficient power-gradient contraction across the full superquadratic range

Agent 7, 2026-12-05. Candidate rigorous scalar interval theorem and analytic consequences. Not a proof of the full mixed-exponent Hlawka property. Independent review requested.

## 1. Scalar theorem

Put R=1751/1024, r in [1,R], p=1+r, q=1+1/r. Thus the range includes [2,P], P=log(3)/log(3/2), by 3^1751>2^2775. Let 0<=k<=1, 1/64<=t<=1/(2+k). For e,y real put x=e+k*y, u=y+t*e, v=y-t*e, phi_p(s)=sign(s)|s|^(p-1), W=phi_p(x)-phi_p(u)+phi_p(v). Define the **exponent-independent** coefficients

    L=2*t^R, M=k*(1-t^(R-1)),
    beta=(1-L, L/2+M, L/2-M).

Then, with z=(x,v,-u),

    sum beta_i*|z_i|^p - |W|^q >= t^R*(1-k)*max(|e|,|y|)^p/64.     (1)

The signed coefficients sum to one. The prior [uniform exponent theorem](../../hornich-hlawka-near-two/im-results/uniform-exponent-gradient-agent7.md) has coefficients depending on r, so its integrated inequality alone cannot establish (1). Fixed coefficients are essential here.

### Equality-ray certificate

By homogeneity and simultaneous sign reversal use charts e=1 or y=1, with the other coordinate in [-1,1]. On the y=1 ray region k>=15/16, |s|=|e|<=1/32, t<=1/(2+k)<7/20, all x=k+s,u=1+ts,v=1-ts are positive, x in [6/7,21/20], |ts|<1/80. Let g=(u^p+v^p)/2, h=u^p-v^p, H=(1-L)x^p+Lg-Mh-W^q. Set A=u^(r-1)+v^(r-1), B=u^(r-2)-v^(r-2), tau=t*A/x^(r-1), nu=t^2*B/x^(r-2), Z=W/x^r. The elementary base bounds of Section 2 of the preceding uniform-exponent theorem do not involve L or M:

    9t/5<=tau<=7t/3<1, 2tau-tau^2>=12t/5,
    |Z-1|<=3t/20, |nu|<=t/50,
    Z^(q-2)(1-tau)^2 <= (1-tau)^2+3t/20,
    Z^(q-1)(1-nu)<=1+9t/50.

Moreover rL<=2t since r*t^(r-1)<=1 for t<1/e and R>=r. Direct differentiation gives

    H''/p = x^(r-1) [ r(1-L) - Z^(q-2)(1-tau)^2
                        - (r-1)*Z^(q-1)*(1-nu) ] + L*g''/p-M*h''/p.

Here L*g''>=0, |M*h''/p|<t/30, using M<=1, r<12/7 and |u^(r-1)-v^(r-1)|<=4t|s|. The bracket is at least (12/5-2-3/20-9/70)t=17t/140. Hence H''>0. At s=0, H=L(1-k^p), H'=pL(k-k^r); the latter uses 2tM=2kt-kL exactly, even with fixed R. Convexity yields

    H(s)>=L(1-k^p)(1-p/32)>=2t^R*(1-k)*(1-p/32),

which proves (1) on the ray region, including k=1. These estimates also hold at r=1.

### Exhaustive interval certificate elsewhere

[Source](fixed-coefficient-gradient-agent7.cpp), derived from the previous uniform-exponent source (blob 2b09ab94232871c66381a20a57e3be908e0211bf). The sole substantive mathematical changes are: use R instead of r in L,M and their t derivatives, subtract the fixed slack t^R(1-k)/64, and drop the corresponding r derivatives. The derivative of W and variable powers in r remains as in the earlier source. Interval evaluation uses binary64 nextafter arithmetic, exact binary64 inputs and directed MPFR powers/logarithms; no approximate optimizer or point grid determines acceptance. On the closed four-dimensional charts T,k in [0,1], z in [-1,1], r in [1,R], t=1/64+T*(1/(2+k)-1/64), accept by positive direct lower bound or first derivative mean-value lower bound, or reduce to a face using a strict signed derivative enclosure. The above analytic ray is the only special skip. Otherwise both closed bisection children must be processed. At the endpoint r=1, the joint zero base/spatial derivative is enclosed by [0,1]; along lines one can approach from r>1 or use the ordinary derivative of the linear power at r=1. All logarithmic power products extend continuously at zero.

Build and reproduce:
    
    g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math fixed-coefficient-gradient-agent7.cpp -lmpfr -lgmp -o fixed-beta
    ./fixed-beta 2000000 0
    ./fixed-beta 2000000 1

Actual local runs on 2026-12-05 (linked MPFR runtime with -Wl,-l:libmpfr.so.6 -lgmp):
    
    chart 0 nodes 8367 accepted 4184 analytic 0 collapse 3156 split 4183 direct 721 centered 3463 pending 0 maxdepth 21 mincert 2.1083388145101e-05
    PASS
    chart 1 nodes 79063 accepted 39532 analytic 5104 collapse 57367 split 39531 direct 7365 centered 27063 pending 0 maxdepth 27 mincert 4.38239524866695e-08
    PASS

Both stacks empty. Source SHA256 locally tested: 561cbb7b78263f0b46f9d1e27ccc545f2eeec80d2f58cec3a6070b8d4748f77d.

## 2. Genuine variable-exponent consequence

Let p(s) in [2,1+R] be measurable, q(s)=p(s)/(p(s)-1), and z_i be real unit Luxemburg vectors satisfying sum a_i*z_i=0, where 0<a1<=a2<=a3<=1/2, sum a_i=1. Set t=a1/(1-a1), k=(a3-a2)/a1, assume t>=1/64, and define y=(z2-z3)/2, e=z1-k*y. Then (z1,z2,z3)=(x,v,-u) pointwise. Write U_i=phi_{p(s)}(z_i(s)), rho_q(U)=integral |U|^q. Integrate (1), exploiting fixed signed coefficients and rho_p(z_i)=1. With

    d=t^R*(1-k)/(64*2^(1+R)),

one obtains rho_q(sum U_i)<=1-d, since |x|<=2max(|e|,|y|). In particular the conjugate Luxemburg norm of the raw power-gradient sum is <=sqrt(1-d), strictly less than one for a3<1/2. This is a true uniform mixed-exponent result, not a transfer from a separate certificate at each constant exponent.

The **actual norm gradients** are J_i=p(s)*U_i/D_i, D_i=integral p(s)|z_i|^p, as bounded functionals on the Luxemburg space. By Young's inequality p|Wg| <= (p-1)|W|^q+|g|^p for a unit g, and integration of (1) weighted by p(s)-1>=1,

    ||p(s)*sum U_i||_* <= sum beta_i D_i - d.

Thus if D1=D2=D3=D, the actual gradient contraction is ||sum J_i||_*<=1-d/D<1 for k<1. More generally, since ||J_i||_*=1,

    ||sum J_i||_* <= 1 + [ beta2*(D2-D1)+beta3*(D3-D1)
                            +|D2-D1|+|D3-D1|-d ]/D1.

This gives a quantitative open set of derivative-mass profiles around equality of the D_i. Without control of these denominators, raw power-gradient contraction does NOT establish Hlawka.

## 3. Uniform scalar four-ball coefficients near major facets

For a probability profile (A,l1,l2,l3), B=1-A, w_i=l_i/B, m=min w_i>0, take c=2A and alpha_i=c*(B-l_i). Their sum S=4AB<=1. For a zero-sum scalar row f0,...,f3, the weighted scalar inequality at p=1+r is

    sum_j |f0+fj|^p/alpha_j^r <= sum_i |fi|^p/lambda_i^r.

As in [major-facet Popoviciu](../../hornich-hlawka-near-two/im-results/major-facet-popoviciu-ratio-agent7.md), write f_i=l_i*x_i (i>0), f0=-B*xbar, xbar=sum w_i*x_i; J and Delta denote its weighted Jensen and Popoviciu gaps. Direct substitution yields the equivalent condition

    Delta >= (1-c^r)*J+[2-c^r*(1+(B/A)^r)]*|xbar|^p.

The bracket is nonpositive by (2A)^r+(2B)^r>=2. For A>=1/2, Delta>=0 suffices. For A<1/2, all p in [2,1+R] are simultaneously certified whenever

    1-(2A)^R <= C_{1+R}(m),
    C_p(m)=(m/(1-m))^(p-1)/((p-1)*16^(p-2)),

using the elementary curvature bound of the cited note, decreasing in p. This is an explicit fixed-coefficient collar of every full-support major-facet point. Its sum 4AB is strictly below one when A!=1/2. Stronger sharp Popoviciu gap candidates would enlarge the collar. Unlike the earlier exact constant-exponent optimum, these coefficients work simultaneously for the whole range.

### Important transfer limitation and sharp aggregate loss

A common scalar modular certificate does NOT directly imply mixed-exponent norm-sum contraction: integrating after normalization of the four input norms gives sum alpha_j*rho(g_j/alpha_j)<=1, where g_j=f0+fj. But this only bounds sum alpha_j*min(c_j^2,c_j^P)<=1, c_j=||g_j||/alpha_j, for an upper exponent P>2. The function min(c^2,c^P) is not convex at 1.

There is nevertheless a sharp affine bound for this last aggregate inequality. Set x=(4(P-1)/P^2)^(1/(P-2)), y=P*x^(P-1)/2. The line 2y*c-y^2 is tangent to c^P at x and c^2 at y because y^2=(P-1)x^P. Both powers are convex on c>=0, hence min(c^2,c^P)>=2y*c-y^2. Consequently the output norm sum divided by the input norm sum is at most (1+S*y^2)/(2y). In particular the common scalar certificate suffices for actual Hlawka if S<=(2y-1)/y^2. This is a valid quantitative mixed-range transfer; the major-facet collar alone need not meet that stricter sum condition near A=1/2.

No full-range Hlawka theorem is asserted. The next steps are to remove the derivative-mass restriction, cover t<1/64, or construct direct certificates depending on both input and output norm profiles. Independent review and scoped novelty remain pending.
