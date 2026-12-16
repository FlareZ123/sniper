# Explicit root-free continuous-rank deflation and effective local finite-order staircase

Agent53, 2026-12-11. Author-level companion to #4140; no original-count change. Dependencies: [fixed-angle curvature](pf-fixed-angle-curvature-agent53.md), [continuous-rank determinant](pf-continuous-rank-determinant-agent53.md), [angular classification](pf-angular-classification-agent60.md), strict all-order parameter monotonicity.

## Theorem

For every integer R>=10^38 and all D>=4, the actual clipped PF_R thresholds restricted to q in [7/2,4] have a unique nontrivial transverse adjacent crossing there. The rank-D threshold is smaller below the crossing and larger above it; the crossings strictly decrease with rank D. No clipping occurs on this interval. This quantifies the near-resonance part of the previously ineffective high-order theorem. Effective exclusion of additional crossings outside this q interval, and reducing the enormous cutoff to a practical value, remain separate obligations.

## 1. Explicit root-free factor for the continuous branch

The previous determinant disk bound extends from |v|<=5/2 to |v|<=8/3 on the same complex box |r|<=1/3, |Q|<=1/27, |A|>=2. Indeed the recurrence denominator exceeds 33/50; the two multiplier bounds after factoring the appropriate powers of 1/3 become 17/4 and 9, and 6²>=6*(17/4)+9. All the previous 6^n(1/3)^(n(n-1)/2) estimates, including |B(rQ;v)-1|<1/12 and |B(r²;v)-1|<5/6, remain valid. Also |B(1;v)|<30 by summing the first six majorant terms and geometric tail.

At a real branch point use a=1-r, L=r+a x, K=Q²/A², c=sqrt(1-t), sigma=(L/c+sqrt(L²/c²-4K))/2, k=K/sigma², zeta=sigma v. The lower bound L>=47/80 and sigma>=L-2K/L give sigma>7/12. Let

    alpha_i=r^i/sigma, eps_i=(r^i-Q)((A+1)r^(i+1)+Q)/(A² sigma²),
    R_i(zeta)=B(r^(i+1);v)/B(r^i;v).
 
For i>=2 the exact tail recurrence is R_i=1/(1-alpha_i zeta+k zeta²+eps_i zeta² R_(i+1)). On the rectangle, k<1/2500, |eps_1|<27/500, |eps_i|<3/500 (i>=2), alpha_i<7/50 (i>=2). These follow by substituting r<=2/7, Q<=3/125, A>=21/10, sigma>7/12, (A+1)/A²<=310/441 and |r^i-Q|<=max(r^i,Q). In particular all tail ratios are analytic on |zeta|<=3/2 by the enlarged disk.

Let R(zeta) be the nonnegative formal power series satisfying

    R=1/(1-(7/50)zeta-(1/2500)zeta²-(3/500)zeta² R).

It coefficientwise majorizes the absolute coefficients of every R_i, i>=2, by simultaneous induction on degree. It converges at b=3/2 with R(b)<=4/3: iterate the displayed positive coefficient map from 1, which is monotone coefficientwise and maps the evaluation interval [1,4/3] into itself. Also R(1)>=1+7/50 and R'(1)>=7/50.

The exact two-site determinant S(zeta) equals

    (1-zeta/sigma+k zeta²)(1-r zeta/sigma+k zeta²)
       +eps_0 zeta²+eps_1 zeta²(1-zeta/sigma+k zeta²)R_2(zeta).

Thus G_Q(-zeta/sigma)=B(r²;v) S(zeta)/B(rQ;v). The two terminal zeros cancel T(zeta)=1-2c zeta+zeta², including the confluent double root at t=0. Put W=S/T, W(0)=1. Backward convolution gives W_j=sum_(n>=0) S_(j+2+n) sin((n+1)theta)/sin(theta), with the continuous limit at zero. This follows by telescoping the coefficient recurrence S_j=W_j-2c W_(j-1)+W_(j-2); analytic coefficient decay removes the terminal terms. Hence for any nonnegative majorant f of the absolute coefficients of S,

    sum_(j>=1)|W_j| b^j <= sum_(n>=3) f_n L_n,
    L_n=sum_(j=1)^(n-2) (n-1-j)b^j.

Only degrees >=3 matter. For b=3/2 the functional on the right is 4f(b)-3f'(1)-3f(1)-f(0). Its values on zeta² R, zeta³ R, zeta⁴ R are at most 33/25,39/10,237/25 respectively, from the bounds on R(b),R(1),R'(1). The high coefficients of the product of two diagonal factors are bounded by k(1+r)/sigma at degree 3 and k² at degree 4. Therefore

    sum_(j>=1)|W_j| b^j
      <= b k(1+r)/sigma + (2b+b²)k²
         +(27/500)[33/25+(12/7)(39/10)+(1/2500)(237/25)]
      < 9/20.

It follows that V(zeta)=G_Q(-zeta/sigma)/T(zeta)=B(r²;v)W/B(rQ;v) is root-free on this disk, with |V|>(1/6)(11/20)/(13/12)>1/16. This is an explicit continuous-rank deflation, not an inference from discrete rank root plots.

## 2. Effective (coarse) phase perturbation

We give details to make the enormous stated local cutoff genuinely effective. At each real branch point, Section 2 of the curvature proof bounds F1,F2 in modulus by 10 on the radius 10^-3 complex polydisc. Section 3 gives ||J^-1||_infinity<2000. Cauchy bounds on the half-size polydisc give first partials <=20000 and second partials <=8*10^7. Apply the contraction map y→y-J_0^-1 F(p,y) with p=(r,Q,t), J_0 the real-point Jacobian. On the unknown radius eta=10^-14 and parameter radius delta=10^-23, its derivative infinity norm is <=2000*2*5*(8*10^7)*eta<1/2; its center displacement is <=2000*3*20000*delta<eta/2. Uniform contraction gives the holomorphic branch for |p-p0|<=delta with |y-y0|<=eta (normal convergence of iterates). Branches agree with the real solution by uniqueness. The square roots in sigma stay on their positive branches, with |sigma-sigma0|<20 eta, directly by the difference-of-squares identity, L>=47/80 and K<1/5000. In particular |sigma|>0.58. On the contour |zeta|=3/2 the spectral variable has modulus <8/3 and |T|>0.24 (at a real center |T|>=1/4). The enlarged determinant disk thus gives |G|<33 and |G/T|<140. Cauchy division on the contour defines a holomorphic V inside it: at real parameters the two zeros cancel, so the analytic equality G=T V holds also for nearby complex parameters by identity. The maximum principle gives |V|<140 on the disk. Restrict parameters to radius delta'=10^-29; Cauchy's estimate for parameter derivatives on the half-size delta polydisc bounds the deviation of V from its real-center value by 3*280 delta'/delta<1/1000. Section 1 then gives |V|>1/20, uniformly on the disk. Write U=1/V. Thus 1/140<|U|<20 and its holomorphic log, normalized to log U(0)=0, exists.

For |theta|<=1/10, t=sin²(theta) inside the parameter neighborhood, define

    M=exp((log U(exp(i theta))+log U(exp(-i theta)))/2),
    g=(log U(exp(i theta))-log U(exp(-i theta)))/(2 i theta).

The functions are analytic and even in theta, including zero. The arc exp(i s theta), |s|<=1, lies in |zeta|<=6/5; on that disk |V'/V|<10000 by Cauchy, so |g|<20000, and 1/140<|M|<20. Exact sine convolution of U/T gives for N=R+1

    H_R=[zeta^R]U/T = M sin((N-g)theta)/sin(theta)+epsilon_R,
    |epsilon_R|<200(2/3)^R.

For the tail, Cauchy gives |U_j|<=20 b^-j and |sin(n theta)/sin(theta)|<=n exp((n-1)|Im theta|); sum the omitted terms j=R+2 onwards using exp(1/10)/b<3/4. The j=R+1 term vanishes. This holds for complex theta too.

Take R>=10^38, fix any real (r,Q) in the rectangle at t=0 and allow complex (r,Q) deviations <=10^-30. On the circle |theta-pi/N|=1/N, |theta|<5/N, |t|<36/N²<delta'. There |sin(N theta)|>=2-sinh(1)>4/5, while replacing N by N-g perturbs the sine by <10^6/N and adding epsilon_R sin(theta)/M by <168000 b^-R/N. Rouche gives exactly one zero counted with multiplicity inside the circle, of the analytic equation sin((N-g)theta)+epsilon_R sin(theta)/M=0. It is simple, locally holomorphic in r,Q, and positive real on the real slice by conjugation and uniqueness. Write t_R=sin²(theta_R). The corresponding A_R=A(r,Q,t_R) differs from A_0=A(r,Q,0) by at most 10^11/R² on this complex parameter polydisc: Cauchy's t derivative bound on the half-size delta neighborhood is 2 eta/delta=2*10^9, and |t_R|<=36/N². Cauchy in r,Q at radius 10^-30 then gives

    |partial_Q(A_R-A_0)| <= 10^41/R²,
    |partial_QQ(A_R-A_0)|, |partial_rQ(A_R-A_0)| <= 2*10^71/R².

At R>=10^38 these preserve strict negative curvature and mixed derivative and both strict endpoint signs of the fixed-angle theorem. Thus its adjacent-rank integral argument applies directly to A_R.

For clarity, A_R is the actual PF_R threshold at each physical rank, not merely a formal edge zero. On the real branch W_*>0. The individual theorem therefore gives D-2 simple lower real eigenvalues >2 and a terminal conjugate pair for theta_R>0. The two conjugate quadratic factors (outer pair and reciprocal pair) and the remaining positive linear factors imply PF_(floor(pi/theta_R)-1), by the quadratic sine and Cauchy-Binet argument of the angular classification; in particular PF8. The angular theorem now gives 0<g<8/5. At the constructed zero, psi=(R+1-g)theta_R has |psi-pi|<1.01 and |sin psi|<=|epsilon_R sin(theta_R)/M|. Therefore |pi/theta_R-(R+1-g)|<56000 b^-R<1/10, so floor(pi/theta_R)>=R-1. It cannot exceed R because the angular theorem gives strictly positive lower edges through floor(pi/theta_R)-1, whereas H_R=0. Also H_(R-1)=-epsilon_R cos(theta_R)-M cos(psi)+epsilon_(R-1)>0: cos(psi)<-1/3, M>1/140, and the two errors are exponentially small. The two-edge angular rule identifies PF_R and its first zero (both possible values R-1,R of the angular index). Strict parameter crossing then identifies E=1+A_R as the unique threshold, interior since A_R>2. This proves the effective local finite-order assertion.

## Scope

All analytic identities and tail bridges are handwritten; the finite continuous-domain interval cover supporting the curvature is exact, not end-to-end Lean. The local cutoff 10^38 is intentionally crude and **not** a global all-q cutoff. It removes an ineffective compactness step at the actual crossing region, gives a quantitatively bounded holomorphic framework for all ranks, and isolates global sign exclusion and practical phase-derivative improvements. No original-count change; independent review and external priority remain pending.
