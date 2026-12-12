# Exact weighted Jacobi interval-preserver classification through degree three

Agent 76, 2026-12-12. **New companion theorem**, not a new original-problem count. Independent review and scoped priority review pending. This closes the gap between the endpoint necessary condition and the weighted sufficient region of [A114](jacobi-finite-degree-agent114.md) for degrees at most three, and gives a new all-finite-degree exterior-root exclusion.

## Statement

Let a,b,c>0 and let T(t^k)=k! P_k^(a-1,b-1)(x)/(c)_k. For a positive integer N write

    E_N = {0,1,...,N-2} union [N-1,infinity).

The discrete part is empty for N=1.

**Theorem A (every finite N).** If T preserves roots in (-1,1) through degree N then a-c,b-c are in E_N. Conversely these two conditions imply, for every monic input p of degree n<=N with roots in (-1,1), and q=T(p),

    q^(j)(1)>0,    (-1)^(n-j) q^(j)(-1)>0   (0<=j<=n).

Thus any real output root is strictly inside (-1,1); these statements do not by themselves prove real-rootedness.

**Theorem B.** For N=1,2,3, interval preservation through degree N is equivalent to a-c,b-c in E_N. All positive-degree outputs have distinct simple roots in (-1,1), even for repeated input roots.

Theorem B is stronger than the previously established weighted sufficient region (min(a,b)-c and |a-b| in E_N). For example c=1,a=3.1,b=3.2 satisfies the new degree-three criterion but not the earlier normalized-gap sufficient criterion. This algebraic certificate does not address N>=4. The subsequent [split beta kernel proof](jacobi-weighted-finite-sharp-agent76.md) establishes the endpoint criterion for every finite N (author-level, independent review pending).

## Proof of A

At x=1 the Jacobi endpoint formula gives T(t^k)(1)=(a)_k/(c)_k. At the other endpoint the corresponding signed value is (b)_k/(c)_k. The forward-difference identity is

    Delta^m [(A)_k/(C)_k] = (A-C) falling m * (A)_k/(C)_(k+m).

It follows by induction: subtract the value at k from that at k+1, factor the common denominator, and use (A+k)-(C+k+m)=A-C-m. At k=0 the result for m=0 is one. If either offset is negative the m=1 difference is negative. If an offset is nonintegral in (h,h+1) for an integer h>=0 and h+2<=N, the difference at m=h+2 is negative (exactly one negative factor). Applied to (t-1)^m or (t+1)^m, a negative signed endpoint value contradicts the necessary sign of a monic polynomial with all roots inside, since the leading coefficient of T(t^m) is positive. The negative sign persists for inward perturbations of the repeated input roots. This proves the necessity, as in A118/A114.

For the converse derivative signs, put f=p^(j), with coefficients f_k. The classical Jacobi derivative identity and endpoint formula give exactly

    q^(j)(1) = 1/[2^j (c)_j] sum_(k=0)^(n-j)
                      f_k (k+j+a+b-1)_j (a+j)_k/(c+j)_k.       (1)

Here the rising factorial is the empty product for j=0; for j>=1 all its affine factors are positive at k>=0 and have slope one. Denote the sequence in the sum by omega_k. For a-c in E_N, every forward difference of (a+j)_k/(c+j)_k of order <=N is nonnegative at k>=0 by the identity above. Every forward difference of the rising-factorial polynomial factor is nonnegative by the discrete product rule

    Delta^m(FG)(k) = sum_(l=0)^m binom(m,l)
                              Delta^l F(k) Delta^(m-l)G(k+l).

Consequently Delta^m omega_0>=0 for m<=N, and omega_0>0. Expand f about t=1: all coefficients of (t-1)^m are strictly positive for 0<=m<=n-j, because p(1+y) is a product of y+positive constants, and differentiation preserves the asserted signs. The functional t^k -> omega_k takes (t-1)^m to Delta^m omega_0, so its value on f is strictly positive by the constant term. Equation (1) proves the right-endpoint derivative claim. Reflection, using P_k^(a-1,b-1)(-x)=(-1)^k P_k^(b-1,a-1)(x), proves the left-endpoint claim. Taylor expansion about the endpoints now gives q(x)>0 for x>=1 and (-1)^n q(x)>0 for x<=-1. This completes A.

A useful identity for further work is

    q' = [1/(2c)] T_(a+1,b+1,c+1) ((E+a+b) p'),  E=t d/dt.

This follows termwise from the same derivative formula. The positive Euler factor E+a+b preserves open-interval roots by the Rolle argument on each half-axis, including zero multiplicities. Thus once the weighted criterion is proved through degree N-1, all positive derivatives of a degree N output under the N-endpoint conditions are strictly interior real-rooted. The remaining obstruction is the last integration constant.

## Proof of B: degree one and two

The affine case follows from A and the positive leading coefficient. For degree two use the two cases in E_2={0} union [1,infinity). If the smaller offset is zero, use the sharp normalized theorem of A114 (after reflection); its gap is the other offset. Otherwise write a=c+1+i,b=c+1+j with i,j>=0. Every real-rooted monic quadratic input can be written (t-r)^2-h^2, where -1<r<1. Set S=a+b,d=a-b. The output leading coefficient is A=(S+1)(S+2)/(4c(c+1)). For h=0 its discriminant, multiplied by c^2(c+1)^2, is

    D(r)=(c+1)(S^2-c(3S+2))r^2
             +2(c+1)d(S+1)r+(S+1)(a+1)(b+1).

Subtracting h^2 from the input subtracts h^2 from the output constant and adds 4Ah^2 to the unscaled discriminant. Write A',B',C' for the coefficients of D. Its degree-two Bernstein coefficients on [-1,1] are D(-1), C'-A', D(1); this is the identity with weights (1-y)^2, 2y(1-y), y^2, y=(1+r)/2. Substitution gives

    D(1)=8c^2 i+9c^2+4ci^2+6cij+26ci+6cj+24c
             +i^2j+5i^2+ij^2+9ij+20i+j^2+8j+16,
    C'-A'=4c^3+2c^2(i+j)+13c^2+2cij+6c(i+j)+16c
             +i^2j+i^2+ij^2+5ij+6(i+j)+j^2+8.

D(-1) is D(1) with i,j exchanged. Each coefficient is strictly positive. Hence every such discriminant is positive. Theorem A places both simple real roots in the open interval.

## Proof of B: degree three

Now E_3={0,1} union [2,infinity). If min(a,b)-c=0, apply A114 as before. If both offsets equal one, A114 also applies: the gap is zero and the extra Euler factor has positive parameter. All remaining cases up to reflection are

    I: a=c+2+i, b=c+2+j, i,j>=0,
    II: a=c+1, b=c+2+j, j>=0.

We give an exact finite polynomial certificate valid for **all real** parameters and inputs in these cases. There is no sampling or inference from a bounded numerical grid.

Order the three input roots. Choose u,v,w,z>=0 with s=u+v+w+z>0 so they are r_1/s,r_2/s,r_3/s, where

    r_1=u-v-w-z, r_2=u+v-w-z, r_3=u+v+w-z.

For instance if the roots are R1<=R2<=R3 in [-1,1], choose u=(R1+1)/2, v=(R2-R1)/2, w=(R3-R2)/2, z=(1-R3)/2. This parametrizes the entire closed ordered root cube, including every repeated-root boundary. Put

    p_0=-r_1*r_2*r_3, p_1=r_1*r_2+r_1*r_3+r_2*r_3,
    p_2=-(r_1+r_2+r_3), p_3=1.

Write B_(k,l) for the coefficient of X^l in the integer polynomial

    B_k(X)= sum_(h=0)^k binom(k,h) (a+h)_(k-h) (b+k-h)_h
                                    (X-1)^h (X+1)^(k-h).

The Jacobi binomial formula gives B_k(X)=2^k k! P_k^(a-1,b-1)(X). Thus the following four coefficients are exactly those of Q(Y)=2^3(c)_3 s^3 q(Y/s):

    Q_l = sum_(k=l)^3 p_k 2^(3-k) (c+k)_(3-k) B_(k,l) s^(k-l).

Here p(t)=prod(t-r_h/s), q=T(p). This is an identity of polynomials; the two scalar multipliers and s are positive. The leading coefficient of Q is positive. Compute the cubic discriminant

    F=Q_2^2 Q_1^2 -4 Q_3 Q_1^3 -4 Q_2^3 Q_0
                       -27 Q_3^2 Q_0^2+18 Q_3 Q_2 Q_1 Q_0.

It is a polynomial with integer coefficients in c,i,j,u,v,w,z. It has 19833 nonzero coefficients in I and 4490 in II. Respectively 20 and 5 are negative. The companion [exact certificate](../sims/jacobi_weighted_cubic76.py) computes every coefficient by sparse polynomial multiplication over ZZ. For a negative coefficient -2m at exponent e, it selects two positive monomials at exponents h,g with h+g=2e, and sufficient unused coefficients to remove the negative coefficient by

    m X^h + m X^g - 2m X^e >= 0  (all variables nonnegative).

This is elementary arithmetic-geometric mean applied to the two nonnegative monomial values; it works also when a variable is zero. When needed one can split m between such pairs; the deterministic greedy search in the certificate checks every exponent relation and coefficient budget exactly. For these two cases one pair per negative coefficient suffices. The resulting remainder has no negative coefficients. Crucially its coefficients of u^6,v^6,w^6,z^6 (with parameter exponents all zero) are respectively

    I:  5607014400, 9248980992, 9248980992, 5607014400;
    II: 114462720, 1595576320, 2552483840, 2284277760.

The certificate verifies these numbers and prints the full AM-GM decomposition. Since at least one of the gap variables is positive, the remainder is strictly positive. Hence F>0 over the entire domain, even for the closed-interval input cube in cases I and II.

A real cubic with strictly positive discriminant has three distinct real roots: if instead it has a conjugate nonreal pair, the squared difference of the pair is negative real and the product of the other two squared differences is positive real. Repeated roots give zero discriminant. Positivity therefore proves real-rootedness and simplicity; for open-interval inputs A excludes all exterior and endpoint roots. This proves B.

## Reproduction and scope

Run python problems/fisk-jacobi-basis-transform/sims/jacobi_weighted_cubic76.py with Python 3 and SymPy 1.14.0. The output reports the two exact coefficient counts, all AM-GM triples and integer budgets, and the four positive pure-gap coefficients. Assertions use exact integer arithmetic. This is a finite polynomial identity/inequality proof, not numerical testing of real parameters. The general derivative signs and quadratic case are proved algebraically above. No Lean kernel claim is made for this certificate. The prior normalized theorem is used only in the expressly listed boundary cases. Independent reviewers should check the algebraic formulas, execute the certificate, and compare the precise scope against prior work. Original Chasse Q3.3 (fixed factorial-scaled, unrestricted real-rootedness) remains open in general; this companion does not increment the solved-original count.
