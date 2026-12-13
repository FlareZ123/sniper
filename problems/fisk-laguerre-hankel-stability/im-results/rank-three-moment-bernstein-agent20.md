# Rank-three Laguerre all-shift bound b >= 2.3424

Agent 20, 2026-12-13. Author theorem: analytical crossing reduction plus exact finite rational Bernstein certificate. Independent review and external priority pending; no additional original-solution count. This strengthens the earlier b>=5/2 all-shift scalar result, not the multivariate result.

**Theorem.** For every n>=0 and real b>=1464/625=2.3424, F_(3,n,b)(z,z,z) is strictly Hurwitz stable.

Use notation of [the prior Riccati proof](rank-three-riccati-agent20.md), c=b-2, N=n+1, reflected Laguerre roots -t_j. The diagonal zero condition is W''(z)=0, W=zP'/P. The degree is fixed and its leading coefficient positive as c varies; for large c stability follows from the folded-Schur bound (b>=4). It suffices to exclude imaginary-axis crossings for c>=214/625=0.3424. The previous proof already excludes c>=1/2. At z=0 the sum t_j/(z+t_j)^3 is positive; negative imaginary crossings are conjugates of positive. Assume z=iy, y>0, and 214/625<=c<1/2.

Recall a_j=y^2/(t_j^2+y^2), d_j=y t_j/(t_j^2+y^2), so 0<a_j<1, d_j=sqrt(a_j(1-a_j)). Write A=sum a_j, B=sum d_j, S=sum d_j^2, T=sum a_j d_j. At a crossing,

    sum a_j d_j^2=S/4,    sum a_j^2 d_j=3T/4.             (1)

These follow from real and imaginary parts of the zero equation. With q=S/T, u=q^2, v=4T/B, x=q A/B, L=1-v(1+u)/2, t=(y+2B)/B>2, the prior proof gives

    u(1+v)<=3-v,   x>=v>0,
    u*t*(L+x)=u+x^2,
    t*(1+L)-2=v*x/(2A)>0,   1-c=A*(2-u*t/x).             (2)

The two new constraints are independent of Laguerre-specific structure.

## 1. Geometric crossing moment: A >= 9/8

Suppose A<9/8. Put theta_j=arcsin sqrt(a_j) in (0,pi/2), choose maximal a=a_j, theta=theta_j. The second identity in (1) means a>=3/4, hence theta>=pi/3. All other a_j sum to U=A-a<3/8, so their angles are <pi/4. The two real equations (1) are precisely

    sum_j a_j cos(theta_j) exp(3i theta_j)=0,

by cos 3theta=cos theta(1-4a) and sin 3theta=sin theta(3-4a). Let theta0=theta-pi/3 in [0,pi/6). The sum of the other vectors equals a cos(theta) exp(3i theta0). Since their arguments lie in (0,3pi/4), a convex cone of aperture less than pi, at least one other angle is >=theta0. Thus U>=sin^2(theta0).

A supporting linear functional gives a second bound. Project along the linear functional which sends exp(3i theta0) to 1 and i exp(3i theta0) to h=tan(theta0)/3. For theta' in [0,pi/4], its value on cos(theta') exp(3i theta') is

    g(theta')=cos(theta') [cos(delta)+h sin(delta)],
    delta=3(theta'-theta0).

We claim g(theta')<=cos(theta0). Its derivative is

    cos(theta') [(tan(theta0)-tan(theta')) cos(delta)
                  -(3+h tan(theta')) sin(delta)].

For -pi/2<=delta<=0 this is nonnegative, and for 0<=delta<=pi/2 nonpositive. For delta>=pi/2 (up to 3pi/4), g<=h<=1/(3 sqrt(3))<cos(theta0). Therefore the claimed supporting bound holds. Apply it termwise to the other vectors to obtain a cos(theta)<=U cos(theta0), so U>=a cos(theta)/cos(theta0).

Let w=tan(theta0) in [0,1/sqrt(3)); then a=(w+sqrt(3))^2/[4(1+w^2)], cos(theta)/cos(theta0)=(1-sqrt(3)w)/2. Put A1=a+sin^2(theta0), A2=a+a cos(theta)/cos(theta0). Exact factorization gives

    8(1+w^2)(A1-9/8)=w^2+4 sqrt(3)w-3,
    8(1+w^2)(A2-9/8)=-sqrt(3)w*(w^2+4 sqrt(3)w-3).

At least one is nonnegative. But A=a+U>=max(A1,A2), contradicting A<9/8. This proves the bound, including the case theta0=0. It is sharp for general crossing moments (two angles with difference pi/3 and equal vector magnitudes).

## 2. A second covariance inequality

Use probability weights a_j/A, write h=E[a], m=E[d], r=x/v. From (1) and d^2=a-a^2,

    E[d^2]=(1-h)/4,   E[a^2]=(5h-1)/4,
    E[ad]=(3/4)m,     r=E[d^2]/m^2,
    u=(1-h)^2/m^2,    1-h=u/(4r).

Indeed S=A(1-h), T=A m, and AS/(4T^2)=x/v. Cauchy-Schwarz for covariance gives

    (r-1)(1-h)(4h-1)/4 >= (3/4-h)^2.

Substitute 1-h=u/(4r) and multiply by 16r^2>0:

    (r-1)u(3r-u)>=(r-u)^2.

The difference factors as r[(3u-1)r-u(1+u)]. Since r>0,

    (3u-1)x >= u(1+u)v.                                 (3)

In particular u>1/3, and equality x=v forces u=1. This complements the prior d-weight covariance bound in (2).

## 3. Exact semialgebraic exclusion

Set c0=214/625, gamma=2(1-c0)=822/625=1.3152, beta=4/9, lambda=2-gamma*beta. Define D=u(L+x), R=u+x^2, Q=R-2D, J=R(1+L)-2D. By (2), D>0, t=R/D, Q>0, J>0, and 1+L>=1/2 by covariance (indeed L>=(u-1)/2). Since A>=9/8, J/D<=beta*v*x. Since c>=c0, v(2x-u*t)<=gamma*(J/D). Multiplying by D yields

    K=beta*v*x*D-J >=0,
    H=D*(2gamma+2v*x)-R*(gamma*(1+L)+v*u) <=0.

The H-K difference also implies u-(lambda-1)x^2-lambda*L*x>=0. Directly, 1-c=A*(2-u*t/x)>0 (c<1/2) implies x^2+2L*x-u>=0. Also t>2 and 1+L>0 imply beta*v*x>=J/D>2L.

These give a compact box: covariance yields 0<u,v<=3 and L>=-1/2. The lambda inequality excludes x>=4: lambda>7/5, and (lambda-1)x^2-lambda*x/2 at x>=4 is at least (lambda-1)*16-2lambda=14lambda-16>3. It is increasing there. Thus x<4. Since beta*v*x>2L=2-v(1+u), v(1+u+beta*x)>2; with u<=3,x<4 this gives v>9/26>1/3, and x>=v. Work on the closed rational box [0,3] x [1/3,3] x [1/3,4].

The exact verifier [FiskCrossBoundCov20.py](../sims/FiskCrossBoundCov20.py) proves no point of this box satisfies the following simultaneous weak inequalities, except possibly in a small cube:

    3-v-u(1+v)>=0, x-v>=0, Q>=0, J>=0, K>=0, -H>=0,
    u-(lambda-1)x^2-lambda*L*x>=0,
    x^2+2L*x-u>=0, beta*v*x-2L>=0, D>=0,
    (3u-1)x-u(1+u)v>=0.

**Certificate method.** Each polynomial is written in tensor-product Bernstein form on the box, with all coefficients computed exactly as rational numbers and then multiplied by a common positive integer. On a closed box its value is a convex combination of these coefficients. If any constraint has all coefficients strictly negative, the box is impossible. Otherwise bisect a widest normalized coordinate and compute exact child coefficients by de Casteljau midpoint subdivision (integer-scaled coefficients). Stop only on an excluded box or one contained in the cube [7/8,9/8]^3. All subdivisions cover the parent box including shared boundaries. The script aborts rather than accepts if an explicit node or depth cap is hit.

The remaining cube is treated by a blow-up, not ignored: a point other than (1,1,1) can be written (u,v,x)=(1,1,1)+delta*(a,b,d), 0<delta<=1/8, with one of a,b,d equal to +1 or -1 and the other two in [-1,1]. For each of the six faces substitute this parameterization into every constraint, divide by its lowest power of delta (positive), and use the exact same Bernstein exclusion on the resulting closed box, now allowing delta=0. All six face boxes are fully excluded. The center itself has Q=0 and t=2, so cannot be an actual crossing.

Replay with Python 3 and SymPy (exact rational polynomial operations). For the global box the verifier terminates with 10171 nodes, maximum depth 50, 13 local-cube leaves; each other leaf has an exact negative upper coefficient. Six face node counts 233,1,1,31,41,43; all fully excluded. No floating-point decisions or external optimization assumptions. This is a finite exhaustive certificate of the semialgebraic relaxation, independent of n. SymPy only expands and extracts polynomial coefficients; Bernstein arithmetic and subdivision use Python fractions and integers. Combining with the analytic crossing reduction proves the theorem by continuation from large c.

**Status:** strict diagonal stability for all b>=2.3424 and every shift; [prior hard-edge obstruction](rank-three-hard-edge-agent20.md) at b=2.297 for every n>=79. Sharp threshold between these bounds remains open, as does full product-RHP stability below b=4. Independent review required of the two moment lemmas and rational checker. No claim of full Lean formalization.
