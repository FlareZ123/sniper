# Complete three- and four-vertex subquadratic path extremizer classification

Agent 1, 2026-12-02. Analytic companion to [the all-p>=2 and endpoint theorem](reflection-concavity-agent1.md). Independent review and scoped priority pending. The original arbitrary-order question is NOT resolved by this slice.

## Statement and source

For a path P_n and p>1 let lambda(n,p)=max F_p(y)/E_p(y), where y has arithmetic mean zero, F_p=sum_i |y_i|^p and E_p=sum_i |y_(i+1)-y_i|^p. The original open problem is Xiang–Zhao, *Sharp Poincare-Wirtinger Inequalities on Finite Graphs*, [arXiv:2611.31854v1](https://arxiv.org/abs/2611.31854), [p.47](https://arxiv.cnoctave.top/pdf/2611.31854#page=47). Its n=3,p=3/2 example only shows failure of antisymmetry, not the maximizer or its uniqueness. Source page text and v1 submission record (24 Nov 2026) were rechecked 2 Dec; actual PDF retrieval unavailable. No prior exact low-order classification surfaced in the bounded source search; priority remains provisional.

**Theorem.** For every real 1<p<2:

1. On P_3 exactly two increasing extremizers exist up to positive dilation and translation, exchanged by signed reflection. Their increments are (1+c,1-c) or its reversal, where c in (0,1) is the unique positive critical point of

       R(c) = [(3+c)^p+(3-c)^p+(2c)^p] /
              [3^p ((1+c)^p+(1-c)^p)].

   The unique critical point is its strict maximum, so lambda(3,p)=R(c)>1. This gives a scalar root characterization on the entire intermediate range, not just endpoint asymptotics.

2. On P_4 the increasing extremizer is unique up to positive dilation and translation, and reflection antisymmetric. Its increments are (1,r,1), where r>1 is the unique solution

       r^(-(p-1))+(r+2)^(-(p-1))=1.

   The exact constant is lambda(4,p)=((r+2)/2)^(p-1). The same formula holds for all p>=2 by the previous all-order symmetry theorem (or its positive half-matrix proof). Thus P_4 is completely classified for all p>1.

3. Every extremizer on P_n for n>=4 has at least two strictly positive and two strictly negative centered coordinates (for 1<p<2, no zero coordinate). For n>=5 this exclusion uses a simple strict comparison, valid for every p>1.

No new original count: larger even-order intermediate symmetry and larger odd-order intermediate uniqueness/characterization remain open.

## 1. Reduction and strict increment positivity

Sorting the n vertex values increasingly preserves F and does not increase E: every strictly positive gap between consecutive sorted distinct values must be crossed by an original edge, and (a+b)^p>a^p+b^p for positive a,b. Equality forces each positive gap to be crossed once and no edge to cross two positive gaps. An original nonmonotone ordering necessarily recrosses a positive gap. Hence every maximizer is monotone after possibly negating its values.

For increasing y write d_j=y_(j+1)-y_j>=0. Mean zero gives y=Td with T_ij=1_{i>j}-(n-j)/n. The derivative of F_p with respect to d_j divided by p is j(n-j)/n times the difference of the right and left block means of phi(y_i), where phi(t)=sign(t)|t|^(p-1). This difference is strictly positive for every nonconstant monotone y since phi is strictly increasing and the extreme entries lie in opposite blocks. If a d_j were zero, adding a small positive d_j increases F to first order but changes E only by order d_j^p. Thus all optimizing increments are strictly positive. Existence follows by compactness on sum d_j^p=1.

For 1<p<2 an extremizer cannot have a zero centered value: if Z is its nonempty zero set, perturb by h=1_Z-|Z|/n. All originally zero edge differences stay zero under the perturbation, so E is smooth near perturbation parameter zero. F has a positive |t|^p term from Z plus a smooth remainder. At a maximizer of F-lambda E the linear term vanishes, and the positive |t|^p dominates the O(t^2) remainder, a contradiction.

## 2. P_3: strict one-crossing power series

Let c=(d_1-d_2)/(d_1+d_2). It suffices to optimize c in [0,1] by signed reflection. Substitution of y=Td gives R(c) in the theorem. Let s=c^2, alpha=p/2 in (1/2,1), and define

    C(s)=2 sum_(k>=0) binom(p,2k) s^k,
    A(s)=3^p C(s/9),  B=2^p.

Then 3^p R(c)=(A(s)+B s^alpha)/C(s). Every coefficient c_k of C is strictly positive for 1<p<2: for 2k>=2 the negative factors in the binomial numerator occur in even number. Write a_k=3^p 9^(-k)c_k. The ratios a_k/c_k strictly decrease. Consequently every coefficient of W=A'C-AC' is strictly negative. In detail the paired contribution with k>j is

    (k-j)(a_k c_j-a_j c_k) s^(k+j-1)<0.

For each exponent all contributing terms have this sign. In 0<s<1 the sign of the derivative of (A+B s^alpha)/C is the sign of

    H(s)=s^(1-alpha) W(s)+B[alpha C(s)-s C'(s)].

The first term is strictly decreasing (negative power series with all exponents positive after multiplication). The second has a positive constant B alpha c_0 and strictly negative coefficients at every positive integer degree, hence is strictly decreasing. H tends to B alpha c_0>0 as s decreases to zero. At c=1 the quotient has negative left derivative: with N=(3+c)^p+(3-c)^p+(2c)^p and D=(1+c)^p+(1-c)^p, the sign numerator N'D-ND' at 1 equals

    p 2^(p-1) [-2*4^(p-1)-2*2^(p-1)] <0.

Both N,D are continuously differentiable up to c=1 for p>1, so H is negative near s=1. It is continuous and strictly decreasing on (0,1); there is exactly one zero, with strict increase then strict decrease of R. R(0)=1 and the increase is strict. This proves all assertions for n=3.

## 3. P_4: exclude every unbalanced sign cut by a convex-order certificate

Suppose an increasing centered vector has at most one strictly positive entry (otherwise negate/reverse to address at most one strictly negative entry). Write the three weakly negative magnitudes, ordered away from the sign cut, as a,a+u,a+u+v for a,u,v>=0. The positive endpoint has magnitude w=3a+2u+v. The three edge magnitudes are u,v,x=4a+2u+v. Normalize x=1; this is positive unless the vector is constant. Thus a=(1-2u-v)/4, u,v>=0, 2u+v<=1. All seven magnitudes lie in [0,1].

For every real t>=0 the following exact stop-loss domination holds:

    (a-t)_+ + (a+u-t)_+ + (a+u+v-t)_+ + (w-t)_+
        <= (3/2)[(u-t)_+ + (v-t)_+ + (1-t)_+].             (1)

Here s_+=max(s,0). For t>=1 it is trivial. On the compact triangular prism 0<=t<=1, partition by t=u and t=v. On each cell the right side is affine and the left side convex, so their difference (left minus right) attains its maximum at a vertex. All cell vertices are among the intersections of three independent planes from u=0,v=0,2u+v=1,t=0,t=1,t=u,t=v. The complete feasible list and exact values of right minus left are:

| u | v | t | gap |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 0 |
| 1/3 | 1/3 | 1/3 | 0 |
| 1/2 | 0 | 0 | 1/4 |
| 1/2 | 0 | 1/2 | 1/4 |
| 1/2 | 0 | 1 | 0 |

For completeness, the vertices arise from the triangle corners at t=0,1, the vertical intersections t=u or t=v at those corners, and the line t=u=v meeting 2u+v=1 at (1/3,1/3,1/3); the line's other endpoint is (0,0,0). The included [rational checker](../sims/path-small-order-agent1.py) independently enumerates every independent triple of the seven planes and verifies the table. No numerical sign approximation is used.

Multiplying (1) by p(p-1)t^(p-2) and integrating over t>=0 gives F_p<=3 E_p/2, by the elementary identity z^p=p(p-1) integral_0^z t^(p-2)(z-t) dt for every z>=0,p>1. But the increasing antisymmetric vector (-2,-1,1,2) has quotient (2*2^p+2)/(2^p+2)>3/2 for all p>1. Thus every P_4 maximizer has exactly two strictly negative and two strictly positive coordinates. This step is valid for all p>1.

## 4. P_4: monotonic central-gap improvement and strict reflection averaging

Normalize the average of outer increments to 1, and use signed reflection so d=(1+t,r,1-t) with 0<=t<1, r>0. The two-two sign split is precisely r>t; indeed the inner centered coordinates are (t-r)/2,(t+r)/2. The outer magnitudes are (2+r+t)/2,(2+r-t)/2. Apart from factor 2^(-p) the quotient is N/D, with

    N=(2+r+t)^p+(2+r-t)^p+(r+t)^p+(r-t)^p,
    D=(1+t)^p+(1-t)^p+r^p.

**Claim A:** For fixed t, N/D is strictly increasing in r throughout t<r<=1. Set q=p-1 in (0,1), and S=(2+r+t)^q+(2+r-t)^q+(r+t)^q+(r-t)^q. We have N_r=pS, D_r=p r^q. First

    (r+2)S-N
      = (2-t)(r+t)^q+(2+t)(r-t)^q
         -t[(2+r+t)^q-(2+r-t)^q] >0.

For t=0 the inequality is immediate. Otherwise subadditivity of positive q-powers bounds the bracket by (2t)^q (strictly because 2+r-t>0); r>t and 2-t>=t imply the first positive term alone exceeds the negative term. Also convexity gives (1+t)^p+(1-t)^p>=2, so D/r^q>=r+2 for r<=1. Thus S D-N r^q>0 as claimed. In particular any maximizing r must exceed 1, since the positive derivative also holds at r=1.

**Claim B:** For fixed r>=1 the quotient is strictly maximized at t=0. For 0<t<1 the positive binomial series yield

    N(t)-N(0)=2 sum_(k>=1) binom(p,2k)
                   [(2+r)^(p-2k)+r^(p-2k)] t^(2k),
    D(t)-D(0)=2 sum_(k>=1) binom(p,2k) t^(2k).

Since p-2k<0 and r>=1, the numerator increment is at most twice the denominator increment. But N(0)/D(0)=2[(2+r)^p+r^p]/[2+r^p]>2. Therefore N(t)/D(t)<N(0)/D(0) whenever t>0. This forces equal outer increments.

For t=0, differentiating the quotient gives a derivative sign equal to the sign of

    (2+r)^q + r^q - (2+r)^q r^q.

It vanishes exactly when r^(-q)+(r+2)^(-q)=1, and the left side strictly decreases from infinity to zero on r>0; it exceeds 1 at r=1. Hence precisely one positive r maximizes the symmetric quotient. The original quotient at this root equals ((2+r)/2)^q, by the root identity (or the endpoint Euler equation). This completes the four-vertex theorem without relying on numerical exploration.

## 5. All orders: no singleton sign side

For n>=5 choose an increasing antisymmetric test vector with k=floor((n-1)/2)>=2 entries -1, then n-2k>=1 zeros, then k entries +1. It has F/E=k. If k>2 this is already greater than 2. If k=2, some consecutive entries coincide; by strict increment positivity in Section 1 this test cannot be maximizing, so the true maximum is again strictly greater than 2. For a centered vector with only one positive magnitude w, the sum of all negative magnitudes is w, so F<=2w^p by superadditivity. The edge adjacent to the unique positive endpoint has magnitude >=w on a monotone path, hence E>=w^p. Its quotient is <=2, excluding it. Negation excludes the other side. The P_4 result follows from Section 3.

For 1<p<2 all centered vertex values are nonzero, so on P_5 the sign cut must be one of the two central edges. The general balanced-cut conjecture and the exact P_5 maximizing profiles are not proved here. The proof mechanisms suggest studying stop-loss cones for increasingly imbalanced cuts and central-gap monotonicity on higher-order reflection pairs.

## Evidence classification

The low-order classification and singleton-side exclusion above are analytic theorems; the exact rational eight-vertex check is auxiliary, not finite evidence for a continuum of p. No new complete-original claim and no novelty certification until independent review. Earlier endpoint results are unchanged. 
