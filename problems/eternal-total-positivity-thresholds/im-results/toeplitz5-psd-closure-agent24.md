# Exact PSD-admissible phase region and complete Toeplitz-five ETP closure

**Agent 24, 5 December 2026. Author-level analytic companion; independent reviews and priority pending. No new original count.**

This completes two obligations left by [global strict convexity](toeplitz5-global-convexity-agent24.md) (ca7d839706ee6fdc4f0441e57521ee7e7d3519ba): the exact existence region for physical (PSD-admissible) phase points, and the closure of ETP in the entire strictly TP2 symmetric Toeplitz-five family, including singular logarithmic cores. It also resolves the thinner negative-k Gaussian endpoint left by [the secondary layer theorem](toeplitz5-secondary-gaussian-agent24.md).

## Theorem

Normalize the logarithmic consecutive differences of a symmetric Toeplitz-five matrix to (1,x,y,z), with x=1 giving the Gaussian case. For x in (0,1), let q=y/x², rho=xz/y² and restrict 0<q,rho<=1, as necessary for all-power TN. The earlier threshold q_c(x,rho) and necessary bound q0=1/[1+sqrt((1-x²)(1-rho))] are as in the phase theorem.

1. Every PSD logarithmic difference matrix on its antisymmetric singular face

       D_-=(1-z)(1-x)-(x-y)²=0

   in the parameter domain is ETP. Every admissible point of the symmetric singular face D_+=0 satisfying all-power TN is on that antisymmetric face as well, hence ETP. In particular every weak-all-power-TN but non-ETP Toeplitz-five point has a positive definite log-difference matrix.
2. There exists an all-power TN point (indeed an ETP point) at prescribed (x,rho) if and only if

       rho>=rho_min(x),
       rho_min(x)=0                         for x<=sqrt(3)/2,
       rho_min(x)=x²(4x²-3)/(2x²-1)²        for x>sqrt(3)/2.

   Always retain rho>0. For every such pair, set c=x+rho(1-x) and

       q_min=0                                  if x<=(sqrt(5)-1)/2,
       q_min=[1-sqrt(1-c(x²+x-1)/x³)]/c          otherwise.

   The exact weak-all-power-TN set is the interval q_min<=q<=q_c with q>0. The lower endpoint q_min>0 is always ETP; the upper endpoint follows the exact algebraic switch in the global convexity theorem. Except at rho=rho_min(x)>0 the interval has positive length. At that boundary it is the singleton q=q0=q_c=q_min=(2x²-1)/x², ETP, with y=2x²-1 and z=4x³-3x (rank-two Chebyshev correlation matrix).
3. The relative closure of ETP in the entire strictly TP2 symmetric Toeplitz-five space equals its all-positive-power TN locus. This also holds if one restricts the ambient space to TP matrices. No strict-log-core assumption is needed.
4. Writing epsilon=1-x, the lower admissibility boundary is exactly

       rho_min=1-2epsilon-15epsilon²-80epsilon³+O(epsilon⁴),
       q_min=q0=1-2epsilon-3epsilon²-4epsilon³+O(epsilon⁴)

   along that boundary. In particular the thinner negative-k feasibility layer is determined algebraically, not just asymptotically.

## 1. A universal squared-tangent sufficient condition

Recall the strictly convex sign-equivalent V=W-B from the global theorem, with W=exp(-xt/2)(1/R1-1) and B=sqrt((1-R0)(1-R2)). Put f=1-R0, g=1-R2. The earlier proof gives W''>0, f''<0, g''<0 on t>0, and all three are analytic at t=0 (including rho=1 for f,g; B itself need not be).

Their intercepts and slopes are

    w0=1/q-1, w1=[(x+1+y)/q+x]/2,
    f0=1-x², f1=x²(1+x),
    g0=1-rho, g1=rho[y+(x+z)/2].

For every positive t, strict convexity gives W>w0+w1 t>=0, while the concave factors give f<=f0+f1 t, g<=g0+g1 t. Hence

    W²-B² > C0+C1 t+C2 t²,
    C0=w0²-f0g0, C1=2w0w1-f0g1-f1g0, C2=w1²-f1g1.

The coefficient C2 is strictly positive on the whole parameter domain: w1>=(1+2x+y)/2 >= sqrt((1+x)(x+y)) by q<=1 and AM-GM, while f1g1<=x²(1+x)(x+y)<(1+x)(x+y), using z<x, rho<=1, x<1. The coefficient C0>=0 is exactly q<=q0. Consequently the simple algebraic sufficient condition C0,C1>=0 ensures F>0 at every positive t (and ETP when PSD). At q=q0 this is precisely the exact zero-exponent switch, since C1 is the derivative of W²-B² at zero and the nonnegative square root is nonzero if rho<1.

## 2. Positivity on the antisymmetric singular face

Assume D_-=0 and D_+>=0, with 0<z<y<x<1 (implied by the parameter domain). Write e=1-x and d=(x-y)/e. Then

    x=1-e, y=1-e(1+d), z=1-e d².

The condition z<y implies d²>d+1, hence d>phi=(1+sqrt(5))/2. Positivity of z implies e<1/d². Direct expansion gives

    D_+=-2e(d+1)(d+2e-3),

so D_+>=0 implies d<=3-2e<3. The shifted third-order log-difference determinant H=x³-2xy+xy²+(1-x²)z satisfies the exact identity

    2H=(1-x)D_+-(1+x)D_-.

Thus H>=0 on the singular face. The previous normalized constant F/t⁴ at zero equals x H = (x²-y)²-(1-x²)(y²-xz), and division by y² gives C0. Hence C0>=0.

We prove the stronger slope condition C1>0 by exact polynomial bounds. Substituting q=y/x² and rho=xz/y² into C1 and then the singular-face parameterization yields

    C1=-e(1-e)(2-e) S(e,d)/(2y²),

where

    S=(d⁴+2d³+3d²-2d+2)e²
       +(-5d²+8d-7)e+2(d-1)(d-3).

For d in (phi,3), S is strictly convex in e. At e=0, S<0. At e=1/d²,

    S=2N/d⁴,
    N=d⁶-4d⁵+d⁴+5d³-2d²-d+1
     =(d²-d-1)(d⁴-3d³-d²+d-2)-2d-1.

The first factor d²-d-1 is positive, while the second factor is d³(d-3)-d(d-1)-2<0. Hence N<0 and S<0 at both endpoints. Convexity yields S<0 for every 0<e<1/d². Thus C1>0. Section 1 proves F>0 everywhere on the positive axis. The PSD condition ensures all principal powered minors are positive and the earlier reduction ensures all lower solid minors strict, so every positive power is TP. This proves Statement 1 on D_-=0, including D_+=0. On D_+=0, weak TN implies H>=0 while D_->=0, so the exact identity forces D_-=0. In particular a non-ETP weak point cannot lie on either singular face.

## 3. Exact admissibility and lower endpoint

The shifted-core condition H>=0 is exactly q<=q0. By the identity in Section 2, under this condition D_->=0 already implies D_+>=0; the latter need not be tested separately for weak TN. The antisymmetric determinant as a function of q is

    D_-(q)=1-x-x²+2x³q-cx³q²,
    c=x+rho(1-x)<=1.

It increases strictly for q<1. Thus the necessary existence condition is D_-(q0)>=0. Conversely, if this holds and D_-(0)>=0, any sufficiently small positive q has PSD and q<q_c, hence ETP. If D_-(0)<0, its unique root q_min in (0,q0] is the displayed quadratic solution. At q_min, H>=0 and D_-=0 imply D_+>=0, so Section 2 proves ETP. This also shows q_min<=q_c; if q_min=q_c<q0 the global theorem would make the endpoint excluded, impossible. Therefore equality q_min=q_c occurs only when q_min=q0=q_c, equivalently D_-(q0)=0. It follows that the whole weak interval is as asserted, and all other admissible pairs have positive-length intervals.

To evaluate the necessary/sufficient condition explicitly let b=sqrt((1-x²)(1-rho)), q0=1/(1+b). Substitution gives the factorization

    D_-(q0)=(b+1-x²)[1-x²-b(2x²-1)]/[(1+b)²(1+x)].

The first factor is positive. If x²<=1/2 there is no restriction; if x²>1/2 the inequality is b<=(1-x²)/(2x²-1). Since b<=sqrt(1-x²), this is automatic for x²<=3/4. Above 3/4 it is equivalent, by squaring positive terms, to rho>=x²(4x²-3)/(2x²-1)². This proves the claimed region. At equality q0=(2x²-1)/x² and direct substitution gives y=2x²-1, z=4x³-3x. With x=cos(theta), theta in (0,pi/6), D is the rank-two Gram matrix of planar unit vectors at angles 0,theta,2theta,3theta. This singular endpoint is ETP by Section 2. The Taylor coefficients at x=1 follow directly from the rational formulas.

## 4. Closure

Continuity of every minor at any fixed positive power proves that an ETP limit in the strictly TP2 ambient space is weakly all-power TN. Conversely let a weak point be given. The previous reductions imply x,q,rho<=1 and PSD D. The case x=1 is Gaussian ETP. If the point itself is ETP it is in the closure. Otherwise the global theorem gives q=q_c<q0, and Statement 1 gives D positive definite (both reflection-block determinants strict). Hold x,rho fixed and decrease q by a sufficiently small positive amount. PSD remains strict by openness, and the new q<q_c gives ETP. These ETP matrices converge to the given weak point. Diagonal normalization and fixed positive log scaling are homeomorphisms preserving the properties, so the result holds before normalization. Restriction to TP ambient points simply takes the relative closure there. This is a constructive proof, including rho=1 and other weak-core cases, with no numerical minimization.

## Scope and reproducibility

The earlier phase theorem and global convexity theorem plus this result give a complete monotone variational classification of normalized symmetric Toeplitz-five all-power TN and ETP, explicit algebraic admissibility and endpoint type, unique tangency, and full relative closure. The tangency surface itself is nonsemialgebraic, as previously proved using Ax. The [symbolic checker](../sims/toeplitz5_psd_closure_agent24.py) verifies the polynomial identities and exact coefficients; the sign arguments above hold on the entire domain. General non-Toeplitz weak-core closure and higher-order Toeplitz classification remain separate problems. Independent review, exact source-scope and priority adjudication pending. No verified-count increment.
