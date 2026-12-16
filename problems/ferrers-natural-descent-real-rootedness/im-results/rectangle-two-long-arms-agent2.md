# Rectangle with two long arms: eventual theorem and exact (2,2) theorem

Agent 2, 2026-12-02. Two partial candidates toward Alexandersson's natural-descent Ferrers real-rootedness conjecture. Independent review and scoped priority remain pending. No new verified original count.

Let b,r>=1, k,s>=0, lambda=(b+k,b^(r-1),1^s), C=b+r-1, h=max(C,b+k,r+s). Let Omega_lambda(m) be the weak order polynomial. Write R_(k,s)^(b,r)(m)=Omega_lambda(m)/Omega_(b^r)(m).

**Theorem A (finite-exception reduction for fixed arms).** For every fixed pair k,s, there is B_(k,s)<infinity such that for every b,r>=1 with max(b,r)>=B_(k,s), all weak order roots belong to [-(h-1),0], and the natural-descent polynomial has only simple negative zeros (a constant is allowed). No aspect-ratio restriction: one dimension may stay bounded. Thus for each fixed pair of arm lengths only finitely many base rectangles remain to test. No numerical threshold is asserted.

**Theorem B (two arms of length two).** For k=s=2, the conclusion holds for *every* b,r>=1. For b,r>=3 the quartic quotient has four distinct roots strictly inside the chain interval. For min(b,r)=2 its four roots are distinct in that interval, with one endpoint root at -(h-1). The hook case min(b,r)=1 is covered by the earlier one-arm theorem.

These results extend the [one-short-arm theorem](rectangle-two-arms-agent2.md) and its exact quotient; neither proves arbitrary long arms with a fixed base rectangle.

## 1. Exact interaction identity

Use x=-m, T=C+1=b+r and rising factorial (a)_j. All generating series below are formal; when checking any coefficient the sums and beta moments are finite. The earlier double-sum determinant identity gives
```
R(-x) = sum_(j=0)^k W_j(x) [z^s] P_j(z),
W_j(x) = binom(k,j) binom(-x-1,j) (r)_j/(T)_j,
P_j(z)=(1-z)^(b-1) sum_(q>=0) (C-x)_q(b)_q/[q!(C)_q]
                                      * (C+j)/(C+j+q) z^q.
```
In particular A(x)=sum_j W_j is the horizontal one-arm quotient. Let V(x)=[z^s]P_0(z), the vertical one-arm quotient. Euler's 2F1 transformation gives exactly
```
P_0(z)=(1-z)^x 2F1(1+x,r;T;z).
```
For a series F define
```
K_j F(z)=(1-z)^(b-1)(C+j) integral_0^1
             t^(C+j-1)(1-zt)^(1-b) F(zt) dt .
```
The coefficient ratio before multiplication by (1-z)^(b-1) from P_0 to P_j is (C+j)(C+q)/[C(C+j+q)]. Hence
```
P_j=P_0+(j/C)(P_0-K_j P_0),
C(R(-x)-A(x)V(x))=sum_j j W_j(x) [z^s](P_0-K_j P_0).       (1)
```
This also provides a numerically stable exact finite formula independent of large cancellations in the original vertical sum. Indeed writing a_u=[z^u]P_0 gives, modulo z^(s+1),
```
K_j P_0 = sum_(u=0)^s a_u z^u sum_(d=0)^(s-u)
        (-1)^d (b-1)_d (C+j)/(C+j+u)_(d+1) * (z/(1-z))^d.    (2)
```
To verify (2), expand ((1-z)/(1-zt))^(b-1)=(1+z(1-t)/(1-z))^(-(b-1)). The beta moment of t^u(1-t)^d under density (C+j)t^(C+j-1) is (C+j)d!/(C+j+u)_(d+1). Every coefficient operator in (2) is bounded for fixed s,k uniformly as C tends to infinity, for every b,r>=1.

## 2. Interior aspect ratios and the sign of the interaction

Suppose along a sequence T tends to infinity and p=r/T tends to p0 in (0,1); let q0=1-p0. Uniformly on compact x intervals,
```
A(x) -> M_k(p0,x),  V(x) -> M_s(q0,x),
M_n(p,x)=2F1(-n,1+x;1;p).
```
Indeed the ratios (r)_j/(T)_j tend to p0^j. Also
```
P_0(z) -> P_inf(z)=(1-z)^x (1-p0 z)^(-x-1),
[z^s]P_inf=M_s(q0,x).
```
The last identity follows by summing the terminating series for M_s over s. In (2), (b-1)_d(C+j)/(C+j+u)_(d+1) tends to q0^d. Thus coefficientwise through degree s,
```
K_j P_0 -> ((1-z)/(1-p0 z)) P_inf,
[z^s](P_inf-(1-z)P_inf/(1-p0 z))
  = -q0/(x+1) * partial_q M_s(q0,x).
```
The displayed formula at x=-1 is understood by cancellation; only x>=0 is used. Combining (1) with sum j W_j -> p0 partial_p M_k(p0,x), we obtain
```
C(R(-x)-A V) ->
 -p0 q0/(x+1) * partial_p M_k(p0,x) * partial_q M_s(q0,x).   (3)
```
The convergence is uniform on every compact subinterval of x>-1 (all expressions are finite-degree polynomials or equivalent analytic functions there).

### Positive simple Meixner roots and strict parameter monotonicity

For 0<p<1 put c=1-p. Pfaff's terminating identity gives
```
M_n(p,x)=c^n 2F1(-n,-x;1;-p/c).
```
Directly summing the falling-factorial series over integer x>=0 yields
```
sum_(x>=0) c^x z^x M_n(p,x)=c^n (1-z)^n/(1-c z)^(n+1).
```
Taking derivatives at z=1 proves orthogonality against all polynomials of degree less than n under positive weight c^x. The usual sign-change argument gives n distinct roots strictly in (0,infinity): otherwise multiply by the product of the sign-changing interior roots and contradict orthogonality. Let P(c,x) be the monic normalization and alpha an individual root. Put g(x)=P(c,x)/(x-alpha). Differentiating orthogonality of P against g (derivative of g has degree at most n-2) gives
```
sum c^x (partial_c P)g = -1/c * sum x c^x P g
                      = -1/c * sum c^x P^2.
```
Since partial_c P has degree <=n-1, write it as
```
(partial_c P)(alpha) g(x)/g(alpha) + (x-alpha) Q(x),
deg Q<=n-2.
```
The second term integrates to zero against g. Implicit differentiation gives
```
partial_c alpha = (sum c^x P^2)/(c sum c^x g^2)>0.
```
All sums converge with derivatives on compact c subintervals of (0,1). Equivalently, at every root of M_n,
```
partial_p M_n / partial_x M_n > 0.                         (4)
```

### Root splitting at coincidences

If a limiting zero is a zero of just one of M_k and M_s, uniform convergence of R to their product gives a real root in a small sign-changing interval. If x0 is a common zero, each factor has a simple zero there, and the product has a double zero. Choose a disjoint small interval around x0. At its two endpoints the product has sign sign(M_k'(x0) M_s'(x0)), and for all large T so does R. By the one-arm Hahn theorem, A has a real root alpha_T tending to x0. At that point A V=0. By (3) and (4), C R(-alpha_T) has a nonzero limiting sign *opposite* to the endpoint sign. Thus R has a real root on each side of alpha_T in the interval. This argument works even when the sequence of aspect ratios approaches a coincidence at an arbitrary rate; it does not assume the finite-T factor roots coincide. The disjoint intervals account for all k+s roots, which are positive and bounded in x. Eventually they are strictly below C-1.

## 3. Degenerate aspect ratios: two separated scales

By transposition it suffices to treat p=r/T -> 0. Then b tends to infinity. At fixed x, all j>=1 terms W_j tend to zero; P_0 tends to (1-z)^x. Equations (1) and (2) give
```
R(-x) -> (-1)^s binom(x,s).
```
Hence s simple real roots occur in disjoint small neighborhoods of 0,1,...,s-1. The root near zero is nonnegative: for real m>0 the straight-shape order polynomial has positive value, by the Fomin-Kirillov-Macdonald reduced-word formula for Omega_lambda(m) (sum of products of m+r_i-1 with r_i positive). The rectangle order polynomial is also positive there. Thus R(m)>0 for m>0. This rules out a negative x root near zero. Alternatively the required positivity is recorded in Ferroni-Morales-Panova, *Skew shapes, Ehrhart positivity, and beyond*, Theorem 6.3, DOI 10.1112/plms.70204.

### Case r also tends to infinity

On the second scale x=y/p with y in a fixed positive compact interval, the horizontal coefficients tend to
```
W_j(y/p) -> (-1)^j binom(k,j) y^j/j!,
A(y/p) -> L_k(y)=sum_j (-1)^j binom(k,j)y^j/j!.
```
Here (r)_j/r^j -> 1, (T)_j/T^j ->1. For any fixed u, a_u=[z^u]P_0 has degree u in x and coefficients uniformly bounded; as p->0 these coefficients converge to those of (-1)^u binom(x,u). Hence p^s V(y/p) -> (-y)^s/s!. The bounded coefficient operators (2) and bounded W_j on this scale show p^s(R-A V)=O(1/C), uniformly on these y intervals. Consequently
```
p^s R(-y/p) -> (-y)^s L_k(y)/s!.
```
The ordinary Laguerre polynomial L_k has k distinct positive zeros (Rodrigues formula and positive orthogonality with weight exp(-y)). Disjoint sign-changing intervals around them yield k more distinct positive real roots, separated from the bounded s roots. Their x scale is O(T/r)=o(C). These account for the full degree and prove the interval bound.

### Case r is bounded

Pass to a subsequence with constant integer r=r0. Use x=T y instead. Now
```
A(T y) -> J(y)=2F1(-k,r0;1;y),
T^(-s) V(T y) -> (-y)^s/s!,
T^(-s)(R-A V) -> 0.
```
The first limit is the direct limit of W_j, the other two follow as above from coefficient convergence and (2). If k<r0, J is the shifted Jacobi polynomial with n=k, alpha=0, beta=r0-k-1>=0; it has k simple roots strictly in (0,1) by positive Jacobi orthogonality. They give k roots of R with x bounded away from 0 and C on the T scale. If k>=r0, the terminating Euler transformation gives
```
J(y)=(1-y)^(k-r0+1) 2F1(-(r0-1),k+1;1;y).
```
The last factor is Jacobi with degree r0-1 and beta=k-r0+1>=1, hence has r0-1 simple roots strictly in (0,1), giving that many roots of R. The remaining k-r0+1 roots are supplied *exactly* by chain factors. For a poset of height h, order-polynomial reciprocity gives roots m=0,-1,...,-(h-1), since there is no strict map to fewer than h values. The rectangle has no roots with x>=C. For large b, h=max(C,b+k)=C+k-r0+1 in this case. Thus R(-x) is divisible by the factors at x=C,...,C+k-r0; these are distinct and disjoint from the interior root neighborhoods. Degree k+s is exhausted in all cases. For k=0 or s=0 one can instead invoke the earlier arbitrary-one-arm theorem.

Any sequence of counterexamples with max(b,r) tending to infinity has a subsequence with aspect ratio convergent. The interior and both degenerate analyses (or their transposes) contradict such a sequence. This proves Theorem A's uniform finite-exception assertion. The argument is qualitative, not an explicit bound on B_(k,s).

## 4. Exact quartic certificate for k=s=2

The preceding argument leaves finitely many exceptions for any fixed arms, but for (2,2) we can remove all exceptions without computing a threshold. Let P(x) be the numerator obtained from the nine-term double sum above by multiplying by the positive denominator
```
4 T^2 (T-1)(T+1)(T+2)(T+3),   T=b+r .
```
It is a symmetric integer polynomial in b,r with degree four in x. Write P=A x^4+B x^3+D x^2+E x+F. In particular A=b r(b+1)(r+1)(T+1)(T+2)>0. Consider the roots scaled by A, i.e. roots of the monic polynomial A^3 P(x/A). Newton sums p_i of these four roots satisfy
```
p0=4, p1=-B, p2=B^2-2AD,
p3=-B^3+3ABD-3A^2 E,
p4=B^4-4AB^2D+4A^2BE+2A^2D^2-4A^3F.
H2=4p2-p1^2,
H3=4(p2 p4-p3^2)-p1(p1 p4-p2 p3)+p2(p1 p3-p2^2).
```
The leading principal minors of the Hermite matrix (p_(i+j))_(0<=i,j<=3) are 4, H2, H3, and A^6 Disc(P). All positive implies four distinct real roots: the positive determinant excludes multiple roots; if a nonreal conjugate pair existed, real interpolation by a polynomial of degree <=3 with values i and -i at that pair and 0 at the others would give negative quadratic form -2, contradicting positive definiteness.

The accompanying [exact symbolic certificate](../sims/verify_rectangle_two_long_arms_agent2.py) proves the necessary signs over the entire parameter orthant, not a finite rectangle sample. Details of the finite algebra:
- By symmetry assume b>=r. For r>=3 substitute b=u+v+3, r=u+3 with u,v>=0. Every factor of H2 and H3 then has nonnegative coefficients and strictly positive constant. The factor sizes (nonzero coefficient counts, multiplicities) are H2: (3,1),(2,1),(3,1),(54,1); H3: (3,2),(3,3),(2,3),(2,2),(3,2),(3,3),(250,1). Positive contents are checked.
- The discriminant equals 16 b r(T+1)T^2 times a degree-31 symmetric polynomial Z. After the same substitution, Z has strictly positive constant. Decompose it into homogeneous parts H_n(u,v). All coefficients are nonnegative except in degrees n=22,...,31. For each of these ten degrees the checker forms h_n(t)=H_n(1,t). Exact square-free factorization and Sturm counts certify that no odd-multiplicity factor has a strictly positive real root (the root at 0, if any, is removed; even powers need no sign check). The leading coefficient is positive, h_n(0)>=0, and a nonzero positive-integer test value is positive. Thus h_n>=0 on [0,infinity), including every even-multiplicity zero. Homogeneity and continuity imply H_n>=0 for u,v>=0. As an additional structural detail the degree-31 part is
```
h_31(t)=t^4(t+1)(t+2)^17(t^2-2t-2)^2
                  (t^2+10t+17)(8t^2+24t+17).
```
This explains why direct coefficient positivity failed: the coincident limiting roots generate a squared factor with negative mixed terms. Hence Disc(P)>0 throughout the orthant.
- For b,r>=3, h=C. Every coefficient of P(-y) and P(C-1+y), as a polynomial in y, is strictly positive on the same orthant by coefficient expansion. Therefore no real root lies outside (0,C-1).
- For b=2, put r=u+2. The univariate polynomials H2, H3, Disc have strictly positive coefficients and constants. Now h-1=C. P(-y) and P(C+y) have nonnegative coefficients, strictly positive away from y=0; P(C)=0. Thus the four distinct real roots lie in (0,C]. Symmetry handles r=2. When b=1 or r=1 the shape is a hook and the earlier one-arm theorem applies.

The certificate computes every polynomial from the explicit nine-term rational formula, with exact integer/rational arithmetic. Its checks are finite symbolic sign certificates on all real u,v>=0 (thus all integer b,r); no floating-point root counts or interpolation of parameter samples. The script also verifies the interaction identity (1)-(2) and the vertical one-arm coefficient formula at 10,080 rational test cases. Replay locally: all checks PASS. The analytic asymptotic proof does not depend on these tests.

## 5. Natural-descent conclusion and scope

MacMahon's rectangle product has all roots in the chain interval; the order polynomial contains (m)_h by reciprocity. Therefore either theorem gives a factorization into (m)_h times positive scalar and real factors m+c with 0<=c<=h-1. Apply the real-linear-factor Eulerian transfer from [rectangle-arm-hahn-agent2.md](rectangle-arm-hahn-agent2.md), Section 5: on multiplying a degree-v order polynomial by m+c the numerator changes to [(1+c)+(v-c)t]P+t(1-t)P', with positive leading coefficient and strict sign interlacing. Starting with (m)_h proves strict negative roots of the natural-descent numerator.

Sources checked 2026-12-02: Alexandersson's exact conjecture https://www.symmetricfunctions.com/realRootedOpenProblems.htm; Fomin-Kirillov, *Reduced Words and Plane Partitions*, DOI 10.1023/A:1008694825493; the straight-shape positivity formula also recorded by Ferroni-Morales-Panova, DOI 10.1112/plms.70204; and the conditional long-first-row result https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-natural-descent/long-first-row/ (fixed tail, different regime). The elementary Meixner/Jacobi/Laguerre facts above are classical. The novelty claimed only as a candidate is the interaction limit with a definite splitting sign, its uniform fixed-arms finite-exception consequence, and the uniform two-two-arm quartic case. Scoped search did not identify these results; comprehensive priority and independent review remain open. No original-solution count.
