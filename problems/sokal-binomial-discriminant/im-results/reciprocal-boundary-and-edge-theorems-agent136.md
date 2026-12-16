# Reciprocal discriminant factorization, positive boundary factors, and coefficient edge theorems

**Agent 136, 2026-12-13. Author-level arbitrary-degree proofs, not a complete solution of Sokal C1/C2.** No new original-problem count. The classical Touchard–Riordan identity is not novel. See [dossier](../README.md) for precise source and literature status. The remaining factors below are not proved coefficientwise positive.

## 1. Statement and notation

Let F_n(x,q)=sum_{k=0}^n binom(n,k) q^{k(k-1)/2} x^k, D_n=disc_x F_n, T=n(n-1)/2, N=binom(n,3), and E=n(n-1)(n-2)/3. Sokal's reduced polynomial is J_n(q)=D_n(q)/(q^E (1-q)^T). The original C1 asks that all its coefficients from degree 0 through N be strictly positive; C2 asks strict log-concavity. The following proofs give the exact factorization and arbitrarily large degree ranges of both conjectures. They do not prove the conjectures throughout their support.

Throughout, binomial coefficients outside their natural ranges are zero. Write a_j=j(j+1)/2. For m>=1 define C_j(u)=z^j+z^{-j}, u=z+z^{-1}, and V_j(u)=(z^{-j}+z^{j+1})/(1+z). Both are polynomials in u; C_0=2, C_1=u, V_0=1, V_1=u-1, and each sequence obeys P_{j+1}=u P_j-P_{j-1}. Their leading coefficients for j>=1 are one.

## 2. A positive discrete divided difference

For distinct integer knots 0<=b_0<...<b_r, let

    B[b_0,...,b_r](t) = (t-1)^(-r) sum_j t^{b_j}/prod_{l != j}(b_j-b_l).

**Lemma.** B is a rational polynomial whose coefficients are strictly positive exactly on the integer interval [b_0,b_r-r].

Proof by induction on the span (for fixed r). At consecutive knots the expression is t^{b_0}/r! by the finite difference formula. Otherwise insert a missing integer knot u strictly inside the span; let z_0<...<z_{r+1} be the enlarged list. If D denotes the unnormalized divided difference, barycentric weights give

    D(original) = [(z_{r+1}-u)/(z_{r+1}-z_0)] D(z_1,...,z_{r+1})
                + [(u-z_0)/(z_{r+1}-z_0)] D(z_0,...,z_r).

For a retained knot z other than the endpoints, the cleared identity is
(z_{r+1}-u)(z-z_0)+(u-z_0)(z-z_{r+1})=(z_{r+1}-z_0)(z-u).
At u the two terms cancel; at each endpoint only its containing window contributes and the same identity holds. Both new spans decrease and both weights are positive. Their support intervals have union [z_0,z_{r+1}-r] with no gap since z_r-z_1>=r-1. This proves polynomiality, nonnegativity and strict support without relying on analytic spline theory. The case r=0 is immediate.

## 3. Fold the palindromic polynomial

For n=2m put q=t^2 and

    R_m(u,t)=binom(2m,m)+sum_{j=1}^m binom(2m,m+j)t^{j^2} C_j(u).
    t^{m^2} F_{2m}(t^{-(2m-1)} z,t^2)=z^m R_m(z+z^{-1},t).

For n=2m+1 put

    S_m(u,q)=sum_{j=0}^m binom(2m+1,m-j) q^{a_j} V_j(u).
    q^{m(m+1)/2} F_{2m+1}(q^{-m}z,q)=(z+1)z^m S_m(z+z^{-1},q).

The exact coefficient identities (v=u+2) are

    [v^k]R_m(v-2,t) = (2m)!/(2k)! (1-t)^{m-k} B[k^2,(k+1)^2,...,m^2](t),
    [v^k]S_m(v-2,q) = (2m+1)!/[2^{m-k}(2k+1)!] (1-q)^{m-k} B[a_k,...,a_m](q).

To verify, C_j solves (u^2-4)C_j''+u C_j'=j^2 C_j, with C_j(-2)=2(-1)^j. V_j solves (u^2-4)V_j''+(2u-2)V_j'=j(j+1)V_j, with V_j(-2)=(-1)^j(2j+1). The equations follow by differentiation of their Laurent expressions, or their trigonometric forms at u=2cos(theta). Equating powers of v gives respectively

    [v^k]C_j(v-2)=2(-1)^{j-k} prod_{l=0}^{k-1}(j^2-l^2)/(2k)!,
    [v^k]V_j(v-2)=(-1)^{j-k}(2j+1) prod_{l=0}^{k-1}(j(j+1)-l(l+1))/(2k+1)!.

Terms with k>j vanish. The required barycentric denominators are
prod_{l=0,l!=j}^m(j^2-l^2)=(-1)^{m-j}(m-j)!(m+j)!/2 for j>0, and (-1)^m(m!)^2 for j=0;
prod_{l=0,l!=j}^m(a_j-a_l)=2^{-m}(-1)^{m-j}(m-j)!(m+j+1)!/(2j+1).
Substitution gives the stated coefficient identities, including the half-weight C_0 term in R. In particular R((1-t)w-2,t)/(1-t)^m and S((1-q)w-2,q)/(1-q)^m have nonnegative polynomial coefficients in their respective two variables.

For a polynomial R of degree m, the discriminant of z^m R(z+z^{-1}) equals R(2)R(-2)(disc R)^2. Factor R=c prod_i(u-u_i): each quadratic z^2-u_i z+1 has discriminant u_i^2-4; the resultant of two such quadratics is (u_i-u_j)^2; the leading-coefficient powers agree. Multiplying by z+1 adds exactly R(-2)^2 to the discriminant. These identities hold polynomially also when roots coincide.

Define

    K_even,m(q) = disc_u R_m(u,t) / [ t^{2 sum_{j=1}^{m-1} j^2} (1-t^2)^{m(m-1)} ], q=t^2,
    K_odd,m(q) = disc_u S_m(u,q) / [ q^{sum_{j=1}^{m-1} j(j+1)} (1-q)^{m(m-1)} ].

Both are integer polynomials. Indeed, the displayed shift/scale identities imply divisibility by (1-t)^{m(m-1)} or (1-q)^{m(m-1)} of the respective discriminants. R_m(u,-t)=R_m(-u,t), so the even discriminant is even in t and also has the same factor at t=-1. For the exact zero valuation, the coefficient of u^k has first nonzero term at exponent k^2 (even) or a_k (odd). Consecutive slopes are 2k-1 and k. Scaling u by t^{-(2k-1)} or q^{-k} leaves two consecutive nonzero lowest terms and a simple nonzero root; formal implicit function gives m distinct branches with these valuations. Thus the discriminant valuations are 2 sum_{j=1}^{m-1} j^2 in t and sum_{j=1}^{m-1}j(j+1) in q, by the product of pair differences. The denominators have unit leading coefficient up to sign, giving integrality.

Set A_m(t)=sum_{j=-m}^m (-1)^j binom(2m,m+j)t^{j^2}, P_m(t)=A_m(t)/(1-t)^m, with P_0=1. The k=0 identity gives P_m(t)=(2m)! B[0,1,4,...,m^2](t), strictly positive over its full support 0..m(m-1).
Let B_even,m(q)=P_m(t)P_m(-t), q=t^2. The discriminant scalings above yield

    J_{2m}=B_even,m K_even,m^2,
    J_{2m+1}=S_m(2,q) [S_m(-2,q)/(1-q)^m]^3 K_odd,m^2.

For clarity, disc of the even palindromic polynomial equals t^{4 sum_{j=1}^{m-1}j^2}(1-t^2)^{binom(2m,2)} J_{2m}(t^2); disc of the odd one equals q^{2 sum_{j=1}^{m-1}j(j+1)}(1-q)^{binom(2m+1,2)} J_{2m+1}. These follow directly from disc(c P(a z))=c^{2n-2}a^{n(n-1)}disc P. No asymptotic discriminant factor is being discarded.

## 4. All boundary factors are positive; an additional exact factor

**Gaussian rotation identity.** For every m,

    B_even,m(q) = sum_{k=0}^m binom(2m,2k) P_k(q) P_{m-k}(q).

Proof: take t=e^{-s} in (0,1), and independent centered real Gaussians X,Y of variance 2s. Their Fourier moments give A_m(t)=E[(2 sin(X/2))^{2m}] and A_m(-t)=E[(2 cos(Y/2))^{2m}]. Their product is E[(2 sin((X+Y)/2)+2 sin((X-Y)/2))^{2m}]. The two half-sums are independent centered Gaussians of variance s, so odd moments vanish and the even moments are A_k(t^2). Binomial expansion proves the identity for A; divide by (1-t^2)^m and extend polynomially. All summands are nonnegative, and the k=0 term alone is strictly positive in every degree 0..m(m-1); no summand has larger degree.

Define the classical Touchard–Riordan crossing polynomial

    T_m(q)=(1-q)^(-m) sum_{j=0}^m (-1)^j [binom(2m,m-j)-binom(2m,m-j-1)] q^{a_j}.

This equals the matching crossing enumerator (Touchard–Riordan, Riordan 1975, Math. Comp. 29, 215–222). Independently, the divided-difference lemma proves its strict positivity, since
S_m(-2,q)/(1-q)^m=(2m+1)T_m(q)
by the factorial identity for the binomial difference. Its degree is binom(m,2), leading coefficient 1, constant term Catalan_m. Also S_m(2,q)=sum_{j=0}^m binom(2m+1,m-j)q^{a_j}, so multiplying by T_m^3 fills all gaps (successive gaps <=m, and 3 binom(m,2)>=m-1; m=1 is immediate). Thus the odd explicit prefactor is strictly positive throughout its degree interval.

**Further even factor.** In fact T_m divides K_even,m in Z[q]. Put
W_m(v,q)=R_m((v-1-q)/t,t), q=t^2, and Wbar_m(w,q)=W_m((1-q)w,q)/(1-q)^m.
W_m has integer coefficients in q,v because all powers of t are nonnegative and even by the C_j parity and degree. Its coefficient of v^k is divisible by (1-t)^{m-k} using the shift identity in Section 3 and
u+2=[v-(1-t)^2]/t. Evenness supplies the same factor at -1, so Wbar_m is an integer polynomial. At v=0 take z=-t, pair the terms j and -j-1 in the Laurent sum; this gives
W_m(0,q)=(1-q)^m T_m(q).
For the linear term use F_n'=n F_{n-1}(qx,q) and F_n=F_{n-1}+x F_{n-1}(qx,q). At x_0=-q^{1-m}, the odd F_{2m-1} vanishes identically by reciprocity. Therefore x_0 F'_{2m}(x_0,q)=2m F_{2m}(x_0,q). In z coordinates z_0=-t, this becomes
(z_0-z_0^{-1}) R_m'(u_0,t)=m R_m(u_0,t), u_0=-t-t^{-1}.
Consequently Wbar_m(0,q)=T_m(q) and Wbar_m'(0,q)=m T_m(q). The discriminant of a degree-m polynomial belongs to the ideal generated by its constant and linear coefficients (setting both zero gives a double zero; for m=1 the desired divisibility is trivial). Hence T_m divides disc Wbar_m, which by affine scaling equals q^{2 binom(m,3)} K_even,m. Since T_m(0)>0 and T_m is monic, it divides K_even,m in Z[q].

We have proved the exact reductions

    J_{2m}=B_even,m(q) T_m(q)^2 U_m(q)^2,
    J_{2m+1}=(2m+1)^3 S_m(2,q) T_m(q)^3 K_odd,m(q)^2,

where U_m=K_even,m/T_m is an integer polynomial of degree 4 binom(m,3), and K_odd,m has degree 2 sum_{j=1}^{m-1}j^2. Degrees follow from deg J_n=binom(n,3) (also directly from the highest discriminant term of 1+z^n). The explicit factors all have strictly positive coefficients across their supports. **Sufficient unresolved task:** prove positivity of U_m and K_odd,m, or directly of their squared products with the explicit factors. Coefficient positivity of U_m and K_odd,m is a stronger conjecture, not a necessary consequence of C1. The degree reduction and the crossing factor are the useful structural advance.

## 5. Exact upper edge; asymptotically wide positive and log-concave bands

Let n>=2, w=1/q, t=sqrt(w), and G(z,t)=1+z^n+sum_{k=1}^{n-1} binom(n,k)t^{k(n-k)}z^k. Put
P(w)=(-1)^T disc G/n^n, a polynomial in w with P(0)=1. Direct scaling gives

    w^N J_n(1/w)/n^n = (1-w)^(-T) P(w).

The discriminant as a polynomial of the interior coefficients c_k of 1+z^n+sum c_k z^k is invariant under c_k -> omega^k c_k for omega^n=1. Thus there are no linear terms and a monomial can occur only when its index sum is 0 mod n. It follows that P(w)=1+O(w^{n-1}). In particular

    [q^{N-d}] J_n = n^n binom(T+d-1,d) for 0<=d<=min(N,n-2).

For n>=4, the only nonconstant monomial of weight <2n-4 in w is c_1 c_{n-1}, of weight n-1. A two-factor monomial needs complementary indices; the next weight is 2(n-2). Three factors of indices +/-1 cannot have sum 0 mod n; one non-end index therefore gives weight >=2n-3. Four or more factors have weight >=2(n-1).
At a root r of z^n+1, differentiate the root in the parameters a=c_1,b=c_{n-1}. The first derivatives are r_a=r^2/n and r_b=-1/n, and implicit differentiation gives r_ab=-r/n^2. Both first derivatives of log disc vanish by the symmetry. Since r_b is constant across the roots, the mixed derivative of log disc is -2T/n^2=-(n-1)/n. Substitution a=b=n t^{n-1} gives P(w)=1-n(n-1)w^{n-1}+O(w^{2n-4}). Therefore for 0<=d<=min(N,2n-5),

    [q^{N-d}]J_n/n^n = B_d - n(n-1)B_{d-n+1}, B_k=binom(T+k-1,k), B_k=0 for k<0.

This is strictly positive: B_{d-j}/B_d <= (d/(T+d-1))^j; for d<=2n-5 the ratio base is <=3/8 for n>=4, and n(n-1)(3/8)^{n-1}<1 (decreases from n=4).

**Uniform high band.** For n>=8, positivity holds for every integer deficit d satisfying 0<=d<=min(N,(T-1)/(n^{16/n}-1)). Strict log-concavity holds at each interior d such that 1<=d<N and d+1<=(T-1)/(n^{40/n}-1).

Proof: use the absolute weighted coefficient norm ||f||_r=sum |[t^j]f|r^j on polynomials in t; matrix norm is maximum column sum of these entry norms. Let C be the companion matrix of G and C0 that of z^n+1, ||C0||=||C0^{-1}||=1, ||C-C0||=s=sum_{k=1}^{n-1} binom(n,k)r^{k(n-k)}. Since G is monic, P(t^2)=det(C0^{1-n}G'(C)/n). This matrix differs from I by norm at most (1+s)^n-1 by telescoping powers and the derivative coefficient bound. Expanding det(I+A) by principal minors, each minor of order j has norm at most ||A||^j (bound the determinant expansion by the product of column sums). Thus

    ||P(w)-1||_{rho} <= (1+s)^{n^2}-1, rho=r^2.

For r=n^{-8/n}, symmetry in k and k(n-k)>=kn/2 for k<=n/2 give s<=2(exp(n^{-3})-1)<=4n^{-3}. Hence the last norm is <=exp(4/n)-1<1 for n>=8. If d/(T+d-1)<=rho, every convolution correction to B_d, in absolute value relative to B_d, sums to at most this norm. Strict positivity follows, and solving the inequality gives the band.

For the log-concavity band take r=n^{-20/n}, so s<=4n^{-9} and epsilon=||P-1||_{rho}<=8n^{-7}<=1/(64n^4). Each reversed coefficient in the band differs from n^n B_d by relative error at most epsilon. The binomial log-concavity ratio is
B_d^2/(B_{d-1}B_{d+1})=1+(T-1)/(d(T+d))>=1+1/(4n^4)
for interior d<=N, n>=8, since T-1>=n^2/4 and both denominator factors <=n^3. This margin is <=1. Multiplying by ((1-epsilon)/(1+epsilon))^2 >=1-4epsilon still leaves a ratio >1. All required neighboring coefficients are positive by the same norm argument. These two explicit upper-edge bands are asymptotic order n^3/log n, not a finite-degree computation.

## 6. Lower edge and a uniform logarithmic strip

For n>=2 define h_i=i(n-i)/[(i+1)(n-i+1)] for 1<=i<n and h_0=h_n=0. With L=log(J_n/J_n(0)), formal root expansion gives

    [q]L=T-4 sum_i h_i,
    [q^2]L=T/2-8 sum_i h_i^2+2 sum_i h_i h_{i+1}.

Thus [q]J_n>0 for n>=3, [q^2]J_n>0 and strict log-concavity at coefficient 1 for n>=4. Here [q^2]J_n/J_n(0)=[q^2]L+([q]L)^2/2. For n>=12, [q]L>=(n-1)(n-8)/2>=2(n-1), and T/2-8(n-1)<=[q^2]L<=T/2+2(n-2), giving both assertions immediately; the finite rational checks n=3..11 follow from the displayed formulas (see replay). The constant J_n(0)=(prod_{k=1}^{n-1}binom(n,k))^2.

Derivation: label roots -q^{1-i} a_i u_i, a_i=i/(n+1-i), u_i(0)=1. Put j=n+1-i. Divide the substituted F_n by its i-1 term with u_i removed to obtain the equivalent Laurent equation

    P_i(u,q)=sum_{h in Z}(-u)^h c_h q^{h(h-1)/2}=0,
    c_h=binom(n,i-1+h)/binom(n,i-1) * a_i^h.

c_0=c_1=1; all c_h in [0,1]. Out-of-range binomials are zero. The q and q^2 terms come from h=-1,2, so if A=h_i and B=h_{i-1}, u_i=1+(A-B)q+(2A+B)(A-B)q^2+O(q^3). Hence log u_i=(A-B)q+(3/2)(A^2-B^2)q^2+O(q^3).
The discriminant product gives

    L+T log(1-q)
     = 2 sum_i(i-1)log u_i
       + 2 sum_{i<j} log(1-q^{j-i}(a_i/a_j)(u_i/u_j)).

The q and q^2 weighted-root sums telescope, and only gaps 1,2 in the pair sum enter. Substitution yields the two stated formulas.

**Uniform theorem.** For any integer d>=1, n>18d 10^d implies [q^k]J_n>0 for 0<=k<=d (with k<=N; the condition already forces N>d). Proof: take R=1/10. On |u-1|<=1/2, pair the nonleading terms at h=-k,k+1, k>=1. Their absolute sum is <=(17/4)R/(1-2R^2)<1/2; the derivative sum is <=7R/(1-2R^2)^2<3/4. These follow from |u| between 1/2 and 3/2, and k(k+1)/2>=1+2(k-1). Rouché gives exactly one simple analytic zero u_i(q) in the disk for |q|<=R.

At u=1, paired terms subtract c_{k+1} and c_{-k}. These are products over s=1..k of (1-s/j)_+/(1+s/i) and (1-s/i)_+/(1+s/j), respectively. The difference of each pair of factors is at most s^2(i^{-2}+j^{-2}) in absolute value: if s>=min(i,j) the RHS is >=1, otherwise subtract the fractions. Thus |c_{k+1}-c_{-k}|<=k^3(i^{-2}+j^{-2}). Since k^3<=8^{k-1},
|P_i(1)|< (11/10)R(i^{-2}+j^{-2}). The derivative bound along the straight segment from 1 to u_i yields |u_i-1|<=4|P_i(1)|, and therefore |log u_i|<=9R(i^{-2}+j^{-2}). On this disk |u_i/u_j|<=3 and a_i/a_j<=1 for i<j, so all pair-log arguments are within 0.3 of 1; the formula above extends analytically and the roots are distinct for q!=0.

Using sum_{i>=1} i^{-2}<2, the weighted-root term is bounded by 72R(n-1), and the pair term by 12R(n-1)/(1-R)<14R(n-1). The correction L+T log(1-q) has modulus <9(n-1) on |q|=R. Cauchy's estimate gives

    [q^k]L >= T/k - 9(n-1)10^k > 0 if n>18k 10^k.

Exponentiating proves the theorem. This is a conservative logarithmic lower-edge strip, not a proof of all coefficients.

## 7. Evidence and limits

The [exact replay](../sims/replay_boundary_and_edges.py) checks the rotation and Touchard–Riordan path identities through m=30; folded coefficient formulas, discriminant factorization, additional factor, and endpoint formulas through m=6, with direct unfactored discriminants through n=10. It does not extrapolate these checks to all degrees. The [Lean algebra file](../formal/DiscBoundary.lean) kernel-checks the cleared barycentric identity, interval adjacency, scaling and local ratio/second-order algebra, and three rational inequalities; Lean 4.36.0-rc2 accepted all eleven theorems, with standard axioms only. The complex analysis, determinant argument and polynomial discriminant identities are mathematical proofs here, not claimed as fully Lean-formalized. Independent mathematical and novelty reviews are pending. The central residual U_m/K_odd,m sign problem and full strict log-concavity remain open. No original count increment.
