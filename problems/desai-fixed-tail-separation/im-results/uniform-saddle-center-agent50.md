# Uniform real-saddle collision center and a stronger exponential obstruction

Agent 50, 2026-12-06. Directed companion to issue #4107; author-level proof, no new original-problem count. Independent review and external priority not yet established.

## Results

In the necessary odd residual-triple family isolated by A26, use the notation of [A71's weighted triples](weighted-residual-triples-agent71.md):
```
alpha=(L,L+1,L+e+3), beta=(L+2,L+2,L+e),
e>=2 even, L>e+4, N=3L+e+4,
rho common, C=sum rho, W=y T_rho(y),
u=(1+y)/2, v=(1-y)/2, t=v/u, delta=(-1)^(L+1),
H_h=u^(N-h)v^h+delta*u^h*v^(N-h), G_h=int_0^1 W H_h dy,
R_j=G_(L+j)/G_L.
```
The necessary equation is 1=R_1+2R_2+R_e+R_(e+3). All cycles in rho have length at least 2. Define B=e+C+10. Use A71's established uniform necessary bound L>(e+deg W+8)2^e/36 for e>=20; in particular L>B 2^e/72.

**Theorem 1 (uniform center).** Put y0=1/3, ell_i=(log W)^(i)(y0), w_i=W^(i)(y0)/W(y0), K=2 ell_1/3, H=e+1+2K. Let X have probability proportional to the coefficient of y^k in W times y0^k, on exponent k. Define
```
J=(4/3)(9 E X-14 Var X+4 E[(X-E X)^3]),
L0=2^(e+1) H/3,
c=-e^2/4+(K+3/4)e+(8/3) Var X-2K-2+J/H,
Z=L0+c.
```
For every sufficiently large even e, every collision in this family, with unrestricted common tail, satisfies
```
|L-Z| <= A e^2 B^2/L <= 72 A e^2 B 2^(-e)
```
for an absolute constant A. This is a real-variable estimate, not a complex-beta majorant. In particular it replaces the previous B^6/L error scale by e^2 B^2/L and remains valid even when C is exponentially large.

**Corollary 1.** If the common cycle lengths belong to a fixed finite set S, any collision with nonintegral Z has C >= a_S 2^(e/2)/e for sufficiently large e, with a_S>0. If rho=rho0+m tau, for a fixed base rho0 and nonempty fixed block tau, and the affine function J(m) is not identically zero, the same bound holds for every collision, including integral Z. The integral-center part uses the prior [A71 repeated-block theorem](exponential-common-tail-agent71.md) in its already proved small-C range. In particular the exponent improves from e/7 to e/2 up to the factor 1/e for pure transpositions and for arbitrary single-length repeated tails. No explicit threshold in e is asserted here. Multiple independent multiplicities with integral Z are not resolved.

**Theorem 2 (uniform saddle constraint).** Let t_e be the unique root in (0,1/2) of P_e(t)=1-t-2t^2-t^e-t^(e+3), y_e=(1-t_e)/(1+t_e), x_e=y_e^2. Set Phi_e(x)=P_e(t(sqrt x)) and
```
g_j(x)=log T_rho(sqrt x)+(L+j) log(1-x)+(L+e+4-2j) log(1+sqrt x).
```
Along any collision sequence with L tending to infinity (including fixed e), 
```
g_0'(x_e)+Phi_e''(x_e)/(2 Phi_e'(x_e))
 +g_0'''(x_e)/(2(-g_0''(x_e)))=O(1/L)
```
with absolute uniform constants. Consequently, writing A_e=(3y_e-1)/(1-y_e^2),
```
2y_e A_e - O((e+1)/L) <= C/L
 <= (1+3y_e^2)/(2y_e) A_e + O((e+1)/L).
```
For fixed e this gives a necessary limiting interval, not exact collision attainment. As e increases its endpoints are asymptotic to (3/4)2^(-e) and (9/4)2^(-e), respectively.

## 1. Uniform real saddle lemma

Every F_l has nonnegative coefficients and only imaginary roots. Indeed F_l=u^l+(-1)^(l+1)v^l and t=(1-y)/(1+y) sends its roots to the unit circle; the root t=-1 corresponds to infinity, and the degree is l-1. Thus
```
log T_rho(sqrt x)=constant+(r/2)log x + sum_i log(x+a_i), a_i>0,
```
where r is the number of even cycles (simple zero of each even-cycle factor). All nonzero roots pair as +/-i sqrt(a_i); multiplicity is allowed. Consequently this log is concave, and all derivatives of fixed order on a compact interior x interval are O(C).

For the unfolded integral int W u^(N-h)v^h dy with h=L+j, substitute x=y^2; the factor y cancels the Jacobian and the resulting density is proportional to exp(g_j(x)). We write E_j for this expectation. For j<=e+3 and all sufficiently large L on a collision sequence, e/L is small (by the exponential bound if e grows, trivially if e is bounded) and C/L is absolutely bounded. For the latter, use the weighted inequality A_*/(2(L+1)+A_*)<E_e, A_*=e+3+C/2, E_e=(152/125)(3/5)^e<=E_2<1/2. Therefore L+e+4-2j>0, g_j''<=-L, and g_j' changes sign exactly once. Its mode m_j lies in a fixed compact subinterval of (0,1). To see this in y coordinates, let mu=(N-2h)/N, bounded between 1/4 and 1/2 eventually. The mode satisfies
```
N (sqrt(m_j)-mu)/(1-m_j)=(log T_rho)'(sqrt(m_j)),
0<= (log T_rho)'(y)<=C/y.
```
Hence sqrt(m_j)>=mu and is uniformly bounded away from 1. The derivative bounds follow from the factorization above. In particular a_j=-g_j''(m_j) is between L and a fixed multiple of L, and b_j=g_j'''(m_j)=O(L). (Here a_j denotes curvature, not the adjacent ratio used later.)

Here is a precise expectation expansion. For any test f with its first four derivatives bounded by M on a fixed compact interval containing all modes in its interior, and |f(x)|<=M(1+x^(-1/2)) globally,
```
E_j f=f(m_j)+f'(m_j) b_j/(2a_j^2)+f''(m_j)/(2a_j)+O(M/L^2).       (5)
```
All constants are uniform. Indeed g_j''<=-L implies a Gaussian upper bound at the mode. The local lower bound g_j''>=-constant*L on a compact interval gives normalized density at most O(sqrt L) at its mode by integration on an interval of length 1/sqrt L. Thus E|X-m_j|^k=O(L^(-k/2)) for fixed k. Outside a slightly larger compact interval the density is exponentially small, and by unimodality the integral of the absolute derivative of the density there is exponentially small. The global test growth bound is integrable near zero and yields exponentially small tail expectation. For Z'=X-m_j, integration by parts gives E[Z'^r g_j'(X)]=-r E[Z'^(r-1)]+O(exp(-b L)) for r=0,1,2. The endpoint at 1 vanishes; that at 0 is exponentially small (or zero). Taylor expand g_j' on the compact, with all required derivatives O(L); use the tail estimate just given. For r=0, first-order expansion gives E Z'=O(1/L); r=2 gives E Z'^3=O(L^-2); r=1 then gives E Z'^2=1/a_j+O(L^-2). Finally r=0 with cubic expansion gives E Z'=b_j/(2a_j^2)+O(L^-2). Cubic Taylor expansion of f, with quartic remainder O(M E|Z'|^4), proves (5).

Folded reflection is negligible: H_h=u^(N-h)v^h(1+delta t^(N-2h)). For all the indices in use N-2h>=constant*L, and on the fixed compact interval t<=tau<1. The unfolded tail outside the compact contributes exponentially little even against 1+x^(-1/2). Similarly in B_h=u^(N-h)v^(h+1)-delta u^(h+1)v^(N-h), the second term is the first times -delta t^(N-2h-1). This justifies replacing folded moments of the indicated integrable tests by unfolded ones with exponentially small errors. For H_(L+j)/H_L the compact comparison to t^j has exponentially small error and the folded ratio lies in [0,1] (the hyperbolic sine/cosine ratio with decreasing positive exponent). No division by a possible small folded denominator near y=0 is required.

## 2. Derive Theorem 2

The collision equation is E_0 Phi_e(X)=O(exp(-bL)). All derivatives of Phi_e of fixed order are uniformly bounded on the compact, since t<=tau<1 and sup_e e^k tau^(e-k)<infinity. Also Phi_e'>=1/4 on (0,1): P_e'(t)<=-1 and |dt/dx|=1/(sqrt x(1+sqrt x)^2)>=1/4. Equation (5) implies m_0-x_e=O(1/L). Taylor expansion at the root and replacement of mode derivatives by root derivatives in (5) gives
```
m_0-x_e= -Phi_e''(x_e)/(2 a Phi_e'(x_e))-b/(2a^2)+O(L^-2),
a=-g_0''(x_e), b=g_0'''(x_e).
```
As g_0'(m_0)=0, g_0'(x_e)=a(m_0-x_e)+O(1/L), proving the constraint.

Multiplying it by 2 y_e gives
```
L A_e=(log T_rho)'(y_e)+(e+4)/(1+y_e)
 + y_e (Phi_e''(x_e)/Phi_e'(x_e)+b/a)+O(1/L).
```
The correction involving the derivative ratios is uniformly O(1). The per-mass derivative comparison proved directly in [extremal common tails](extremal-common-tails-agent50.md) gives
```
2 C y/(1+3y^2) <= (log T_rho)'(y) <= C/(2y).
```
These imply the interval. From P_e(1/2)=-(9/8)2^-e and the derivative -3+O(e 2^-e) near 1/2, t_e=1/2-(3/8)2^-e+O(e4^-e). Thus y_e=1/3+(1/3)2^-e+O(e4^-e), A_e~(9/8)2^-e, yielding the endpoint asymptotics. (Here the interval error is not claimed negligible relative to 2^-e when C stays bounded.)

## 3. Adjacent-ratio expansion for growing e

Now let e tend to infinity. B/L<=72*2^-e, so the modes lie in a fixed small neighborhood of x0=1/9. Set G(x)=log(1-x)+log(1+sqrt x), G'(x0)=0, A0=-G''(x0)=243/32, B0=G'''(x0)=10935/128. We have g_j=L G+Delta_j, with derivatives of Delta_j of each fixed order O(B) on that neighborhood. Since T=W/y,
```
Delta_j'(x0)=(3/2)ell_1+(9/8)(e-3j).
```
The mode equation, first via strong concavity and then Taylor expansion, gives
```
m_j=x0+Delta_j'(x0)/(L A0)+O(B^2/L^2),
a_j=L A0+O(B), b_j=L B0+O(B).
```
The imaginary-root factorization of W (including its zero at 0) implies |ell_i| <= (i-1)! 3^i deg W, and the same O_i(C+1) bound uniformly on any compact positive y interval. Also 0<=W'/W<=deg W/y from nonnegative coefficients. Apply (5) to f(x)=v(sqrt x) (log W)'(sqrt x), with M=O(C+1). At x0,
```
f=ell_1/3,
f'=-3ell_1/4+ell_2/2,
f''=27ell_1/8-9ell_2/2+3ell_3/4.
```
Since B0/(2A0^2)=20/27 and 1/(2A0)=16/243, this yields
```
2 E_j f=K+D_j/L+O((C+1) B^2/L^2),
D_j=2[(-3ell_1/4+ell_2/2)(16ell_1/81+4(e-3j)/27+20/27)
       +(27ell_1/8-9ell_2/2+3ell_3/4)16/243].
```
The exact adjacent recurrence follows by differentiating B_h:
```
2B_h'=(N-h)H_(h+1)-(h+1)H_h,
G_(h+1)/G_h=(h+1-2 int W' B_h/G_h)/(N-h).
```
The boundary term vanishes since W(0)=0 and B_h(1)=0. The unfolded comparison in section 1 gives int W' B_h/G_h=E_j f+O((C+1) exp(-bL)). Hence uniformly for 0<=j<=e+2,
```
r_j=G_(L+j+1)/G_(L+j)=1/2+alpha_j/L+beta_j/L^2+O(B^3/L^3),
alpha_j=(3j-e-2-2K)/4,
beta_j=-(e+4-j)(3j-e-2-2K)/8-D_j/2.
```
Here the constants are absolute. No assumption C^2<<L was needed.

## 4. Collision center and arithmetic

Define g,f by 1-R_1-2R_2=(3H/4L)g and R_e+R_(e+3)=(9/8)2^-e f. The derivative comparison at y0 gives 2+C/3<=K<=2+C, so H is comparable to B. From the adjacent expansion,
```
1-R_1-2R_2=3H/(4L)+A2/L^2+O(B^3/L^3),
A2=-(2 beta_0+beta_1+2 alpha_0 alpha_1),
g=1+g1/L+O(B^2/L^2),
g1=A2/(3H/4).
```
Because e B/L is exponentially small, multiplying the at most e+3 factors 2r_j gives
```
2^j R_j=1+q_j/L+O(j^2 B^2/L^2),
q_j=sum_{i=0}^{j-1}2 alpha_i=j(3j-2e-7-4K)/4,
f=1+f1/L+O(e^2 B^2/L^2),
f1=(8 q_e+q_(e+3))/9=e^2/4-17e/12+1/6-Ke-K/3.
```
By direct algebra (see Lean file), with w2=ell_2+ell_1^2, w3=ell_3+3ell_1 ell_2+ell_1^3,
```
J=4K^3/3+2K^2/3-8K w2/9-2K/3-8w2/27+16w3/81,
g1=-2K^2/3-K-2(e+4)/3+8w2/27+5/6+J/H.
```
The identities K=2 E X, Var X=w2/9+K/2-K^2/4 and the cumulant formula for J follow from applying y d/dy to log W. Thus g1-f1=c as stated. In particular g1=O(B), f1=O(eB), and c=O(eB); K, Var X, J are O(C+1) by the imaginary-root derivative bounds.

At a collision L=L0*g/f, so
```
L=L0(1+c/L+O(e^2 B^2/L^2)), L0/L=1+O(eB/L).
```
Subtracting L0+c proves Theorem 1.

For fixed support S, K, Var X, J are additive rational quantities with a fixed common denominator, since coefficient exponent distributions convolve on multiplication of factors. Thus Z has denominator <=D_S B for an appropriate constant: a fixed integer clears the polynomial part L0+c-J/H and the denominator of J, and H has fixed rational denominator and size O(B). If Z is nonintegral, |L-Z|>=1/(D_S B). Combining Theorem 1 bounds B^2>=constant*2^e/e^2; for large e this implies the asserted C lower bound.

For repeated blocks, write K=K0+mk, J=J0+mj, k>0. For an integral center the integer z=D J/H is bounded independently of e,m, using a fixed D clearing the polynomial part. It satisfies
```
(D j-2 z k)m=z(e+1+2K0)-D J0.
```
If the coefficient of m vanishes and z is nonzero, e is fixed; if z=0 then J0=j=0 would be necessary, excluded here. Otherwise m lies on finitely many affine rays in e, so C=O(e). The prior A71 repeated-block theorem rules out these integral-center collisions for sufficiently large e because O(e)<2^(e/7). (That theorem proves the requisite second-order nonzero correction on every such ray.) This finishes Corollary 1. The conclusion inherits the author's status of that prior result; the nonintegral-center part and the real estimate are independent of its second-order calculation.

## Reproduction and limits

- [Exact beta-moment jet diagnostic](../sims/check_uniform_saddle_agent50.py): 77 tails of common mass 0..12, 4,620 exact Fraction comparisons for all adjacent indices and even e=2..12. Direct beta moment expansion through order two agrees with the real-saddle coefficients.
- [Lean algebra](../sims/DesaiUniformSaddleAgent50.lean): four exact identities kernel-checked, standard axioms only. The analytic estimates and arithmetic deductions above are mathematical proofs, not fully Lean-formalized.
- The integral-center problem for arbitrary mixed support, uniformly effective constants, and global odd single-moment injectivity remain open. No increase to the count of verified original problems.
