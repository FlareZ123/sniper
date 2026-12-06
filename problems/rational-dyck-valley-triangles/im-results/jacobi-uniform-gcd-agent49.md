# Uniform in the gcd: all sufficiently large primitive pairs have real-rooted top rows

Agent49, 2026-12-06. Author-level companion to [doubling](jacobi-doubling-agent49.md), [tripling](jacobi-triple-agent49.md) and [four-frequency](jacobi-quadruple-agent49.md). This removes the gcd cutoff for an infinite cofinite-in-primitive-pairs regime; independent review and scoped priority pending. No new original count.

**Theorem.** Write A=na, B=n(a+c), with a,c positive coprime integers, and swap a,c in the symmetric zero-defect formula so a>=c. For every n>=1, the top h-row has simple negative zeros (or is constant), and the f-row has zeros in [-1,0], if a=c=1 or if a>c and either
```
ac >= 48400, or ac*(a-c)^(2/3) >= 583200.
```
More generally it suffices that min(11/sqrt(ac),108 C beta^(-1/3)) <= 1/20, where beta=a-c and C=1/(2 sqrt(2ac)). Thus only finitely many primitive pairs remain for the all-gcd top-row question; their multiplicities are still unbounded. This is not a finite endpoint result or a claim that those remaining primitive pairs are solved.

## Common action and improved amplitude bounds

As in the earlier proofs, P_r(z)=sum_j binom(ra-1,j)binom(rc-1,j)z^j/(j+1), Y_r(t)=JacobiP_(rc-1)^(1,r beta)(1-2t)/(rc). The all-multiple exponential formula gives
```
K_n(t)=(1-t)^(nc-1) H(-t/(1-t))
      = sum_{ell=1}^n (-t)^(ell-1)/ell! *
          sum_{r_1+...+r_ell=n, all r_i>=1} prod_i Y_(r_i)(t).
```
All Y_r start at 1. Put x=-log(1-t), q=ac/(exp(x)-1)-beta^2/4, s=integral_0^x sqrt(q), and L=c pi. On the positive-q interval, write v_r=t(1-t)^(r beta/2)Y_r. Then v_r''+r^2 q v_r=0. In own action sigma=rs, the regular normalized solution y_r satisfies
```
v_r=C r^(-3/2) q^(-1/4)y_r(rs), y_r(sigma)~sigma^(3/2),
y_r''+(1+R_r)y_r=0,
-3/(4sigma^2)<=R_r<=-3/(4sigma^2)+1/[3(rL-sigma)^2].
```
The last estimate is the uniform Liouville lemma in the doubling proof, and its elementary polynomial certificate applies for all eta=4ac/(a+c)^2 in (0,1], irrespective of c. We need the phase and amplitude estimates also when c=1. The earlier phase comparison applies unchanged when rL>=pi: on 0<sigma<=pi/2, rL-sigma>=sigma, so R_r<=0; the same scalar comparison with sqrt(sigma)J1(sigma) then gives
```
sigma-pi/4 < theta_r(sigma) < sigma+5/[9(rL-sigma)].
```
The Bessel deficit proof is unchanged. For the initial amplitude put y_r=sigma^(3/2)h. On sigma<=1, 1<=p=1+R_r+3/(4sigma^2)<13/12 because rL>=pi>3. Integration of (sigma^3 h')'=-sigma^3 p h gives 1-13 sigma^2/96<=h<=1 and h'>=-13 sigma/48 on the initial positive interval, hence throughout [0,1]. In particular y(1)>=83/96, y'(1)>=197/192, y(1)<=1, y'(1)<=3/2. For rho=sqrt(y^2+y'^2), this proves 4/3<rho(1)<11/6. Also |y(sigma)|<=1 on [0,1]. For sigma>=1,
```
|log(rho(sigma)/rho(1))|
 <= (1/2) integral_1^sigma |R_r|
 <= 3/8+1/[6(rL-sigma)].
```
The earlier root-location theorem applies to each r with rc>=2 (the remaining polynomial is constant).

## A summable turning-point estimate

Assume a>c, beta>=1. Let b=beta^2/4 and G(q)=-q'=(q+b)(1+(q+b)/(ac)). For q>=0, G is increasing and G>=b. The remaining action is tau=L-s=integral_0^q sqrt(v)/G(v) dv. In particular tau<=(2/3) q^(3/2)/b.

We claim that for every r>=1 and every point with positive q,
```
|v_r| < 27 C beta^(-1/3) r^(-4/3).                 (1)
```
If tau>=1/(6r), then |y_r|<22/3 by the amplitude estimate (exp(11/8)<4), also valid for own action below 1. Moreover q^(-1/4)<=(16r/beta^2)^(1/6)<(8/5)r^(1/6)beta^(-1/3). This proves (1) away from the turn.

For the remaining short tail, let x0 be the unique point with tau=1/(6r), q0=q(x0). We have q0<b. Indeed the action tail at q=b is at least
```
sqrt(b)/(1+2b/(ac)) * integral_0^1 sqrt(u)/(1+u) du
 = beta ac/(a^2+c^2) * (2-pi/2)
 >= (2/5)*(2-pi/2) > 1/6.
```
The factor beta ac/(a^2+c^2)>=2/5 follows by a<=2c (ac/(a^2+c^2)>=2/5, beta>=1) or a>=2c (beta>=a/2, a^2+c^2<=5a^2/4, c>=1). The final strict inequality uses pi<22/7.

Let D=x_turn-x0=integral_0^q0 dv/G(v). Since G(q0)/G(0)<=4 and tau>= (2/3)q0^(3/2)/G(q0), we get
```
D sqrt(q0) <= 6 tau = 1/r,
D G(q0)/(4q0) <= 1.
```
There are no zeros of Y_r in this final short tail: the last zero has remaining own action >3pi/4 by the action bounds, or Y_r is constant. The sign-adjusted v_r is positive and concave there since v_r''=-r^2 q v_r. Its tangent at x0 bounds its value above by |v_r(x0)|+D|v_r'(x0)|. Differentiating the normalized expression bounds this by
```
C r^(-3/2)q0^(-1/4)*(2|y_r|+|y_r'|)
 <= C r^(-3/2)q0^(-1/4)*sqrt(5)*rho_r
 < 27 C beta^(-1/3) r^(-4/3),
```
using sqrt(5)<9/4 and (22/3)*(8/5)*(9/4)<27. This proves (1), including arbitrarily close to the turning point. No asymptotic estimate of Jacobi polynomials is invoked in (1).

## Independent elementary unitary bound

A sharper bound at small r follows from a matrix coefficient, with a direct proof. Put M=ra, N=rc, u=sqrt(1-t), v=sqrt(t), D=M+N-1. The rotation x->ux+vy, y->-vx+uy is unitary on the Dth symmetric tensor power, whose normalized monomial basis is e_k=sqrt(binom(D,k)) x^k y^(D-k). The coefficient of e_M in the rotation of e_(M-1) has modulus <=1. By binomial expansion it equals
```
-sqrt(M/N) v u^(M-N) *
 sum_{j=0}^{N-1} (-1)^j binom(N,j+1)binom(M-1,j)
                         (1-t)^(N-1-j)t^j.
```
The sum is exactly JacobiP_(N-1)^(1,M-N)(1-2t), by the standard terminating binomial form (or by the terminating Pfaff transformation already used). Therefore
```
|v_r| <= sqrt(t)/(r sqrt(ac)) <= 1/(r sqrt(ac)).     (2)
```
Combining (1) and (2), and using 27/(2sqrt(2))<10, gives the uniform bound
```
S=sum_{r>=1}|v_r| < min(11/sqrt(ac),108 C beta^(-1/3)).
```
For the first bound sum (2) through r=1000, where H_1000<=1+log(1000)<8, and sum (1) afterwards with beta>=1: the tail is <10 integral_1000^infty x^(-4/3) dx /sqrt(ac)=3/sqrt(ac). For the second use sum r^(-4/3)<=1+integral_1^infty x^(-4/3) dx=4. The estimates hold simultaneously at every positive-q point, for all n.

## Coefficient dominance at all large-frequency samples

At the nc sample points defined by own action sigma=ns=(j+1/2)pi, j=0,...,nc-1, the remaining own action is >=pi/2 and sigma>=pi/2. The phase estimates put theta_n-j pi strictly between pi/4 and 3pi/4, and the amplitude estimate gives rho_n>4/5 (integrated absolute R <3/4+2/(3pi)<1). Consequently sign(v_n)=(-1)^j and |y_n|>14/25.

Multiply K_n by the positive factor t(1-t)^(n beta/2). The resulting polynomial expression in the v_r is exactly
```
v_n + sum_{ell=2}^n (-1)^(ell-1)/ell! *
          sum_{r_1+...+r_ell=n} prod_i v_(r_i).
```
For any such composition choose a largest part r>=n/ell. At the sample, its remaining own action is >=pi/(2ell). The preceding amplitude estimates (including the own-action <=1 case) and the lower bound on |y_n| imply
```
|v_r|/|v_n| <= ell^(3/2)*(11/6)*(25/14)*exp(3/8+ell/(3pi))
             < 5 ell^(3/2)*(9/8)^ell.
```
Use exp(3/8)<3/2 and exp(1/(3pi))<exp(1/9)<9/8. There are ell possible choices for a position of a largest part; after fixing the other ell-1 parts the chosen part is determined. Dropping all other restrictions, their absolute product sum is at most S^(ell-1). The relative error of all terms beyond v_n is therefore bounded by
```
5 sum_{ell>=2} ell^(5/2)/ell! * (9/8)^ell S^(ell-1)
 < (25/7) sum_{ell>=2} ell^3/ell! * (9/8)^ell S^(ell-1).
```
For S<=1/20 the first term of the last series including its factor is <=405/448; consecutive term ratios are <=81/1280, since 8(ell+1)^2<=9ell^3 for ell>=2. Its sum is <=(405/448)/(1-81/1280)<1. Thus the sign at every sample equals (-1)^j, giving nc-1 distinct roots in (0,1), exhausting the degree. They map to simple negative roots of H. The f-transform is as before. If a=c=1 the original slope is integer and covered by B17; the argument for a>c covered c=1 as well.

## Evidence and scope

The only imported mathematical dependencies are the exact exponential formula, Jacobi binomial/Pfaff identities, and the doubling proof's Liouville potential lemma and Bessel comparison/root-location theorem. The new uniform turning-point control, unitary bound and composition majorant are proved above. [Lean scalar certificate](../sims/JacobiUniform49.lean) kernel PASS for 16 exact cleared-denominator guards and an all-natural successive-majorant inequality; the analytic argument is not Lean-formalized. The elementary exp inequalities can be verified by the positive Taylor series with geometric tail, e.g. for x>0 and m+2>x, exp(x)<sum_{k=0}^m x^k/k! + x^(m+1)/(m+1)!/(1-x/(m+2)); m=8 suffices for x=11/8,3/8,1/2. Independent review and scoped priority pending. The theorem leaves a finite set of primitive pairs with arbitrary n, not a finite number of original endpoint cases.
