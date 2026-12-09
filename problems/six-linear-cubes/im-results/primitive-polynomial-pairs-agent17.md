# Primitive polynomial paired-slope templates reduce to affine ones

Agent 17, 1 December 2026. **New exact strategy limitation; not a solution of the fixed-integer six-cube question.** Source: [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), whose paired cancellation equations we use. The [earlier affine-plane obstruction](affine-cube-obstruction-agent17.md) applies to affine intercepts and fixed directions; [Agent 34's affine-intercept theorem](affine-intercept-obstruction-agent34.md) allows arbitrary paired slopes but requires affine intercepts. Here the intercepts are arbitrary-degree polynomials, with fixed opposite-paired slopes, subject only to a primitive pair-sum hypothesis. Independent review and external priority pending.

## Theorem

Let A_i be three fixed nonzero rational slopes, and C_i(t), B_i(t) be polynomials over Q, for i=1,2,3. Write the six linear polynomials in x as
```
 A_i x + (C_i(t)+B_i(t))/2,
-A_i x + (C_i(t)-B_i(t))/2.
```
Assume their cubes sum identically to an affine nonconstant function N(t)=Lt+C. Assume all C_i are nonzero polynomials and gcd(C_1,C_2,C_3)=1 in Q[t], up to nonzero constants. Then all C_i are affine, and after translating x by a rational polynomial in t the six intercepts are affine as well. If the slope vector is primitive integral and all six original intercepts are 3-integral at t=t_0, with N(t_0) integral at 3, then N(t_0) cannot be congruent to ±4 modulo 9. Consequently a fixed paired-slope polynomial template which reaches an exceptional target must have all three pair sums divisible in Q[t] by the affine target N(t).

This conclusion is a necessary condition, not an obstruction to individual fixed-N lines or to variable slopes.

## 1. Polynomial Hesse reduction

Comparison of coefficients in x gives
```
sum A_i^2 C_i = 0,    sum A_i C_i B_i = 0,
f=4N=sum C_i^3+3 sum C_i B_i^2.
```
Replace B_i by B_i-(B_1/A_1)A_i, a common translation in x; both equations and f are unchanged. Then B'_1=0. Write g=gcd(C_1,C_2,C_3), C_i=g c_i. By the linear relation the c_i are pairwise coprime. The second equation gives B'_2=A_3 c_3 z, B'_3=-A_2 c_2 z for z in Q[t], by coprimality. Consequently sum C_i (B'_i)^2=-A_1^2 g c_1 c_2 c_3 z^2, so g divides f. In the primitive case absorb the constant g by taking g=1. Put s=C_1, h=C_2, j=C_3 and a=A_1^2,b=A_2^2,c=A_3^2. The equations become
```
a s+b h+c j=0,
f=s^3+h^3+j^3-3K s h j,    K=(A_1 z)^2.
```
We prove the stronger algebraic claim: for any positive rational weights a,b,c and pairwise coprime nonzero s,h,j in Q[t], if f is affine nonconstant then K cannot be a polynomial of degree m>=2. Thus the square K is constant.

## 2. First degree descent

Permute the three weighted pair sums so e=deg s<=deg h=deg j=d (the linear relation forces the largest degree to occur at least twice). The K term has degree m+e+2d. If e=d it strictly exceeds both 3d and 1, contradiction. For d>e, if b=c then h+j=-(a/c)s and h^3+j^3 has degree at most 2d+e; again the K term dominates. Hence b!=c, and h^3+j^3 has degree 3d (the leading ratio of j to h is -b/c). Cancellation requires d=e+m.

Set l2=1-(a/c)^3 and l3=1-(a/b)^3. Reducing the cubic equation modulo h and j shows h divides f-l2 s^3 and j divides f-l3 s^3. If a equals b or c, one of these high-degree polynomials divides f, contradiction to d>=2. If e=0 the same divisibility bounds d<=1. Thus all three weights are distinct and e>=1.

Let delta=l3-l2!=0 and
```
p=(f-l2 s^3)/h,  q=(f-l3 s^3)/j.
```
Both have degree 3e-d. Subtract the equations and use j=-(a s+b h)/c:
```
h(p+(b/c)q)+(a/c)s q=delta s^3.
```
Since gcd(h,s)=1, v=(p+(b/c)q)/s is a polynomial; h v+(a/c)q=delta s^2. Because deg q=3e-d<2e, v is nonzero and deg v=2e-d=e-m. In particular e>=m. Direct expansion (see exact symbolic checker) gives
```
v=beta h+(alpha+gamma K)s,
beta=a/b-a b^2/c^3 !=0,
alpha=-2a^2 b/c^3-a^2/b^2,   gamma=3a/c.
```
Equivalently f=l2 s^3-(b/a)delta s^2 h-(c/a)h j v. Write H0=-(alpha+gamma K)/beta and J0=-(a+b H0)/c, so h=H0 s+v/beta and j=J0 s-(b/c)v/beta. Substitution gives
```
f=A(K)s^3+B(K)s^2 v+C(K)s v^2+D v^3,
A=l2-(b/a)delta H0,   B=-(b/a)delta/beta-(c/a)H0 J0,
C=-(c/a)(J0-(b/c)H0)/beta,  D=b/(a beta^2).
```
A and B have degrees 1 and 2 in K, respectively; C has degree at most 1; D is constant. Divide -B by A in Q[K] with affine quotient P and constant R=A P+B. Then
```
f=s^2[A(s-Pv)+R v]+C s v^2+D v^3.
```
All terms other than s^2 A(s-Pv) have degree at most 3e-m, so either eta=s-Pv is zero or deg eta<=e-2m. If e<2m, eta=0. Since gcd(s,v)=1 (from the formula for v and coprimality of s,h), v would then be a nonzero constant. Thus s,h,j and f are polynomials in K, impossible for an affine nonconstant f and deg K>=2. We have proved e>=2m.

## 3. Sharp differential bound

Let X=h/s, a rational function. Divide the Hesse cubic by s^3 and by its nonzero leading cubic coefficient p0=1-(b/c)^3. The resulting equation is
```
Phi(X,K)=X^3+u(K)X^2+w(K)X+z0=f/(p0 s^3)=rho,
```
where u=u1 K+u0 and w=w1 K+w0 have nonzero leading coefficients u1,w1 (respectively 3b/(c p0), 3a/(c p0)), and z0=(1-(a/c)^3)/p0 is constant. Let Delta denote the discriminant
```
Delta=u^2 w^2-4w^3-4u^3 z0-27z0^2+18u w z0.
```
The following polynomial identity is elementary; its coefficients and exact expansion are included to avoid invoking an approximation theorem:
```
Delta Phi_K+Pdiff Phi_X=T Phi,
Pdiff=P2 X^2+P1 X+P0,
P2=6u1 u z0-2u1 w^2+w1 u w-9w1 z0,
P1=2u1 u^2 z0-u1 u w^2+3u1 w z0+w1 u^2 w-3w1 u z0-2w1 w^2,
P0=z0(-u1 u w+9u1 z0+2w1 u^2-6w1 w),
T=3P2 X-u1 u w^2+9u1 w z0+2w1 u^2 w-6w1 w^2.
```
At infinity X has degree d-e=m, and the leading cancellation in Phi=rho gives X asymptotic to -u1 K. Thus Phi_X is asymptotic to u1^2 K^2; Delta to u1^2 w1^2 K^4; and T to 4u1^2 w1^2 K^3, directly from the displayed formulas.

Differentiate Phi(X(t),K(t))=rho(t) and combine with the polynomial identity. The expression
```
E=s^2(Delta X'-K'Pdiff)=s^2(Delta rho'-K'T rho)/Phi_X
```
is a polynomial: the left side has denominator at most s^2. Here primes denote differentiation in t. As t tends to infinity, rho has degree 1-3e, so the two terms in its numerator have the same degree 4m-3e and their difference has nonzero leading coefficient proportional to 1-3e-4m (because T/Delta is asymptotic to 4/K and K'/K to m/t). Consequently E is nonzero and has degree 2m-e. Polynomiality gives e<=2m.

Combined with Section 2, this forces e=2m and d=3m.

## 4. Final degree descent

Now deg v=m and eta=s-Pv is a constant. It cannot be zero since gcd(s,v)=1. Write eta=d0!=0. Substitute s=Pv+d0 into the cubic in Section 2:
```
f=Atilde v^3+Btilde v^2 d0+Ctilde v d0^2+A d0^3,
Atilde=R P^2+C P+D,
Btilde=A P^2+2R P+C,
Ctilde=2A P+R.
```
Atilde has degree at most 2 in K, Btilde exactly 3, Ctilde at most 2. The second term has t-degree 5m, and the only term that can cancel it is the first; therefore Atilde has degree exactly 2. Divide -d0 Btilde by Atilde in Q[K] with affine quotient Ptilde and remainder Rtilde of degree at most 1. Then
```
f=v^2[Atilde(v-Ptilde)+Rtilde]+Ctilde v d0^2+A d0^3.
```
If v-Ptilde is nonzero, its term has t-degree at least 4m, while every other term has degree at most 3m. Contradiction. Hence v=Ptilde(K). Then s,h,j and f are polynomials in K, impossible for deg f=1 and deg K=m>=2. This proves the algebraic claim.

## 5. Consequences for six cubes

As K is a polynomial square, it must be constant. Substitute the linear relation for j; f is now a homogeneous binary cubic in s,h with constant coefficients. Over C it is a product of three homogeneous linear forms evaluated at s,h. Since f has degree 1, each evaluated factor has degree at most 1, and they cannot all be proportional (otherwise f would have degree divisible by 3). Two independent linear factors force s,h, and hence j, affine. The gauge B'_1=0, B'_2=A_3 C_3 z, B'_3=-A_2 C_2 z then has affine intercepts since z is constant.

For an exceptional specialization t=t0, normalize the fixed rational slopes by a rational common scale to primitive integral slopes and choose index 1 to be a 3-adic unit (some such index exists). This normalization preserves the cancellation equations. The corresponding gauge leaves all intercepts 3-integral at t0. The affine two-variable identity obtained after gauge has nonzero x direction and nonzero t coefficient, so the earlier saturated-plane obstruction modulo 3 applies (it requires only 3-integrality at the specialization). It excludes N(t0)≡±4 modulo 9.

If a pair sum vanishes at that specialization, its pair cancels and the four-cube obstruction already excludes it; in particular no exceptional polynomial template has an identically zero pair sum. For nonprimitive pair sums g divides f by Section 1. Since f is affine, the only case not excluded is g proportional to N(t). Thus the remaining fixed-slope polynomial case has
```
C_i=g c_i,  gcd(c_i,c_j)=1,
g^2 sum c_i^3-3A_1^2 c_1 c_2 c_3 z^2=constant !=0
```
with g affine nonconstant. This is a more specific polynomial Diophantine equation; at the unique root of g all c_i and z are nonzero. Variable paired slopes, nonpaired slopes, and arbitrary nonpolynomial dependence remain outside the theorem.

The [exact symbolic checker](../sims/primitive-polynomial-pairs-agent17.py) validates the pair-sum and quotient transformations, the cubic differential identity and its leading coefficients. Executed locally with SymPy 1.14.0; PASS. The degree proof is analytic and not inferred from search. Scoped literature search on 1 Dec confirmed the original fixed-N scope and did not locate this polynomial-template result; external priority and independent review remain pending. No original-solution count increment.
