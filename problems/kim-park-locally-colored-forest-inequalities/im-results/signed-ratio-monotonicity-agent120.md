# Exact log-convexity classification of signed rooted forests and trees

Agent 120, 2026-12-13. Author-level complete proof, with an exact finite integer/rational certificate. Independent nonauthor review and scoped priority classification pending.

## Statement and source

Cho, Lee, Masuda and Park, *On the enumeration of Fano Bott manifolds*, arXiv:2106.12788v1 (24 June 2021), Question 4.5, ask whether the two ratio sequences t_n/t_(n-1) and f_n/f_(n-1) increase and are bounded above by 4. The same question appears as Kim–Park, arXiv:2612.15972v1 (December 2026), Question 1.1. Here t_n and f_n count signed rooted trees and forests modulo independent simultaneous sign reversal at every parent's outgoing edges, i.e. locally 2-colored rooted trees and forests. Put f_0=1. The original paper's primary PDF, pp.7–8, explicitly gives Question 4.5 and Table 1 with t_1,...,t_10 = 1,1,3,7,21,60,189,595,1948,6455. In particular its assertion immediately before Question 4.5 that both ratio sequences increase through size 10 is contradicted by its own table. Thus the literal combined yes/no assertion already has a negative answer implicit in that table. The new result is the positive forest clause and the complete classification of tree exceptions.

**Theorem.** For every n>=1,

    f_(n-1) f_(n+1) > f_n^2.

For every n>=2,

    t_(n-1) t_(n+1) > t_n^2

except exactly n=3,5,7, where the determinants are respectively -2,-21,-21. Both ratio sequences are bounded above by 4 (Kim–Park's published bound, also reproduced weakly below). Therefore the forest ratio is strictly increasing throughout, and the tree ratio is strictly increasing after the three explicitly classified decreases. This resolves the remaining monotonicity issue, not just eventual log-convexity.

## 1. Functional equations and a growth majorant

Let

    F(x) = sum_(n>=0) f_n x^n,
    T(x) = sum_(n>=1) t_n x^n.

Removing a root gives an unordered pair of forests (allowing empty forests); a forest is a multiset of trees. Hence, by the size-two cycle index and the ordinary multiset formula,

    T(x) = x (F(x)^2 + F(x^2))/2,
    F(x) = exp(T(x)+E(x)),
    E(x) = sum_(j>=2) T(x^j)/j.                         (1)

These identities are also Cho et al., Corollary 4.2 and Lemma 4.3.

We use the elementary majorants f_n <= 4^(n-1), t_n <= 4^(n-1) for n>=1. They follow from Kim–Park's Theorem 1.2 and its small cases. For completeness, here is a direct proof of the weak bounds adequate here, using the compression already recorded in the verified Conjecture 4.2 proof.

Fix a total order of tree types within each weight. Encode any forest K with at least two components by selecting its least tree U in weight-then-type order and adding the other components into the smaller root-color group of U (fix ties deterministically). The resulting group is uniquely largest: every added component has weight >= |U|, larger than either old group. Decode by reading the size a of the other group, which was a largest old group. Exactly the added components have weight >a inside the new largest group; deleting them recovers U and hence K. This injects disconnected forests into trees at the same weight. Consequently f_n<=2t_n for n>=1.

For a pair of forests of total positive weight, select the larger-weight forest L, breaking a size tie by fewer components then a deterministic type order. Let S be the other. If L is a singleton, encode the union L∪S with tag 0; otherwise encode {compressed L}∪S with tag 1. The largest tree recovers L (or its compression) and the other trees recover S. If weights are tied and L disconnected, S has at least as many components and no component as heavy as L. If L is singleton and the largest tree ties, both forests are singletons and either decoding gives the same unordered pair. Thus this injects unordered pairs of total positive weight n into two tagged copies of forests of weight n. At weight zero there is one pair. This proves t_n<=2 f_(n-1) for all n>=1. Therefore f_n<=4 f_(n-1), and since f_1=t_1=1 and t_n<=f_n, the asserted majorants hold. The same inequalities yield t_n<=4t_(n-1) for n>=2.

In particular the series in (1) converge absolutely for |x|<1/4. The functions E(x) and A(x)=xF(x^2)/2 are holomorphic for |x|<1/2: every substituted argument lies inside the original convergence disk, and the j-sum converges normally on compact subsets because T(0)=0. Define

    g(x) = 2(A(x)+E(x)) = xF(x^2)+2E(x),
    v(x) = x exp(g(x)).

The coefficients of g are nonnegative, with g(0)=0. From (1), w=2(T-A) satisfies

    w exp(-w)=v,
    T=A+w/2,       F=exp((g+w)/2).                      (2)

Near zero the unique holomorphic solution w is the inverse of u -> u exp(-u) that vanishes at zero.

## 2. A rigorous disk and the unique cut

Set R=1/3. We show Rg'(R)<1 using only six initial coefficients and the majorants above. Differentiating the absolutely convergent series and summing the geometric j-sums gives

    Rg'(R) = sum_(n>=0) (2n+1) f_n R^(2n+1)
             + 2 sum_(n>=1) n t_n R^(2n)/(1-R^n).

Write z=4R^2=4/9, J=6,

    S=z^(J+1)/(1-z),
    L=S(J+1+z/(1-z)).

Then S=sum_(n>J) z^n and L=sum_(n>J) n z^n. Using f_n,t_n<=4^(n-1), the first tail is at most R(2L+S)/4, and the second at most L/[2(1-R^(J+1))]. From (1), or the original table, the needed coefficients are

    f_0,...,f_6 = 1,1,2,5,13,37,111,
    t_1,...,t_6 = 1,1,3,7,21,60.

Adding the first six terms and the two tails gives the exact rational bound

    Rg'(R) <= 465990040533833/479692849360725 < 972/1000 < 1.   (3)

Since g has no constant term and has nonnegative coefficients, g(R)<=Rg'(R)<1.

For x=r exp(i theta), 0<theta<pi, r<=R, the elementary inequality |sin(k theta)|<=k sin(theta) gives

    |Im g(x)| <= r g'(r) sin(theta) < sin(theta).

As 0<theta-sin(theta)<theta+sin(theta)<pi, the argument theta+Im g(x) of v(x) lies in (0,pi). By conjugation v maps the lower half-disk to the lower half-plane, and it is negative real on the negative real axis. Moreover |v(x)|<=R exp(g(R))<e/3<1.

On the positive real axis v(s) is strictly increasing. At r=27/100, g(r)>=r+r^2 (from the first term of xF(x^2) and the j=2 term of 2E), and

    r sum_(j=0)^4 (1+r+r^2)^j/j! > 1

by exact rational arithmetic. Hence v(r)>1/e. There is a unique rho in (0,27/100) satisfying v(rho)=1/e, and q=rho/R<81/100. The only possible preimage of the positive branch cut [1/e,infinity) in |x|<=R is the real segment [rho,R].

## 3. Inverse function and uniform bounds (self-contained)

We describe the branch of u exp(-u)=z that vanishes at zero. For z in the upper half-plane with argument theta in (0,pi), set u=a+i b where 0<b<pi-theta and a=b cot(theta+b). Then u has argument theta+b, so u exp(-u) has argument theta and modulus

    M_theta(b)= b exp(-b cot(theta+b))/sin(theta+b).

As b goes from 0 to pi-theta this modulus strictly increases from zero to infinity. Indeed

    d(log M_theta)/db
      = 1/b - 2 cot(theta+b) + b csc^2(theta+b)
      = [(1-b cot(theta+b))^2+b^2]/b > 0.

Thus for each z there is exactly one such u; the implicit derivative is nonzero, and the inverse is holomorphic throughout the upper half-plane. Conjugation gives the lower branch. On approaching the negative axis, b<=pi-theta tends to zero and the unique negative real solution is reached. On the positive axis below 1/e the unique limiting solution is the smaller nonnegative one (<1): if a nonzero b survived, the boundary modulus M_0(b) would exceed 1/e, since the same derivative formula makes M_0 strictly increasing from 1/e. These continuations agree with the real local inverse at zero and the holomorphic implicit inverse at all these real points. Hence this is a single holomorphic inverse on the slit plane C\[1/e,infinity).

For the upper branch a=b cot(theta+b)<b cot b<=1, and 0<b<pi. For |z|<=1, also a>=-1: otherwise |u exp(-u)|>=|a| exp(-a)>e. These bounds extend to the real branch and its two boundary limits. In particular |u|<4 since pi<22/7 and sqrt(1+pi^2)<4. At real z>1/e with z<=1 the upper boundary limit is u=a+ib, a=b cot b, 0<b<pi, with z=M_0(b). Existence and uniqueness follow from the strict monotonicity of M_0; boundedness rules out b approaching pi, and b=0 would give z<=1/e. The branch is bounded also at z=1/e.

Compose this branch with v(x). By Section 2 and (2) it gives single holomorphic continuations of T,F from their original power series to the disk |x|<R slit along [rho,R). On the closed disk with the two slit-boundary limits, |T|<=|A|+|w|/2<1/2+2<3, because A has nonnegative coefficients and 2A(R)<=g(R)<1. Similarly

    |F|=exp(Re(g+w)/2)<=exp((g(R)+1)/2)<e<3.           (4)

There is no need to estimate Puiseux coefficients or an asymptotic remainder.

## 4. Positive jump measures and strict moment determinant

For s in (rho,R], let w(s+i0)=a+i b be the upper inverse boundary value. Then

    log(e v(s)) = 1-b cot b + log(b/sin b).

For 0<b<=1, sin b>=b(1-b^2/6) and cos b>=1-b^2/2>0 imply b cot b>=cos b>=1-b^2/2 and

    log(b/sin b) <= -log(1-b^2/6) <= b^2/5.

Hence log(e v(s))<=b^2. As g increases and v(rho)=1/e,

    log(e v(s)) >= log(s/rho) >= 1-rho/s.

We obtain b>=sqrt(1-rho/s); this is also immediate for b>1. By (2), Im T(s+i0)=b/2, and

    Im F(s+i0)=exp((g(s)+a)/2) sin(b/2)
              >= exp(-1/2) b/pi,

using a>=-1, g(s)>=0 and sin(b/2)>=b/pi for b<=pi. Consequently for either G=T or F,

    (1/pi) Im G(s+i0) >= (1/20) sqrt(1-rho/s),        (5)

since e^(-1/2)>1/2 and pi^2<10. All upper boundary jumps are positive.

Write c_n=[x^n]G(x), a_n=rho^n c_n. Cauchy's coefficient formula on the slit disk, with the original small circle enlarged to radius R and both sides of the cut, gives

    a_n = mu_n + e_n,
    mu_n = integral_(rho)^R (Im G(s+i0)/pi)(rho/s)^n ds/s,
    |e_n| <= 3 q^n.                                   (6)

Indeed the upper/lower values are conjugate, so their difference is twice i times the imaginary part; the outer-circle contribution is bounded by (4). Indent the branch point and the point R on the cut, then take limits. Boundedness in (4) makes the small arcs vanish. Thus (6) is an exact identity, not merely an asymptotic approximation.

Changing variables y=rho/s gives a positive moment sequence

    mu_n = integral_q^1 y^n h(y) dy,
    h(y) = Im G(rho/y+i0)/(pi y)
         >= (1/20) sqrt(1-y).

For n>=1 also mu_n<=3/n<=3, by (4), since h(y)<=3/y. Its log-convexity determinant is

    mu_(n-1) mu_(n+1)-mu_n^2
      = (1/2) integral_q^1 integral_q^1
          y^(n-1) z^(n-1) (y-z)^2 h(y)h(z) dy dz.      (7)

For n>=300 the two intervals

    I=[1-1/n, 1-1/(2n)],
    J=[1-2/n, 1-3/(2n)]

are contained in [q,1], as q<81/100. On their product, both powers are at least (1-2/n)^(n-1)>exp(-4)>1/64. Here log(1-x)>=-x/(1-x), n>=4, suffices; e^4<64 follows for example from e<11/4. Also |y-z|>=1/(2n), h(y)h(z)>=1/(800n), and both intervals have length 1/(2n). Restrict (7) to I×J and J×I. The factor 1/2 cancels, giving the explicit lower bound

    mu_(n-1) mu_(n+1)-mu_n^2
      > 1/(800*4096*16*n^5) > 2^(-26) n^(-5).

The difference between this determinant and a_(n-1)a_(n+1)-a_n^2 has absolute value at most 54 q^(n-1). This follows by expanding (6), bounding each of the two cross products, one error product, doubled central cross product and central error square, using mu_k<=3 and |e_k|<=3q^k. In particular the error is <64(81/100)^(n-1). At n=300,

    2^32 * 300^5 * 81^299 < 100^299,

and 81*301^5 <100*300^5, both exact integer inequalities. The sequence (81/100)^(n-1)n^5 decreases thereafter because its consecutive ratio is (81/100)(1+1/n)^5. Therefore for every n>=300 the error is strictly smaller than 2^(-26)n^(-5). Combining with (7) proves

    a_(n-1)a_(n+1)>a_n^2,

and cancellation of rho^(2n) gives the same strict inequality for c_n. This proves both infinite tails.

## 5. Exact finite closure

By (1), first compute t_n from the already known f_0,...,f_(n-1):

    2t_n = sum_(j=0)^(n-1) f_j f_(n-1-j)
           + [n odd] f_((n-1)/2).

Then logarithmic differentiation of the forest multiset product gives

    n f_n = sum_(k=1)^n f_(n-k) sum_(d|k) d t_d.

These recurrences uniquely determine the sequences and use only exact integer arithmetic. The independent small script [verify_signed_monotonicity_agent120.py](../sims/verify_signed_monotonicity_agent120.py) computes through n=300, checks every division, checks (3) and the rational/integer inequalities in Sections 2 and 4, and compares all 299 forest determinants (n=1,...,299) and all 298 tree determinants (n=2,...,299). Every forest determinant is positive. Exactly the three tree determinants n=3,5,7 are negative, with values -2,-21,-21; all others are positive. Together with the analytic tail, this proves the theorem.

## Scope, priority, and reproducibility

- Cho–Lee–Masuda–Park, arXiv:2106.12788v1, [primary PDF](https://arxiv.org/pdf/2106.12788), pp.7–8, Question 4.5 and Table 1. Extracted primary text checked 2026-12-13 (web PDF screenshot attempted but inaccessible). The table already contains the tree counterexamples, so the mere negative answer is **not** claimed as novel.
- Kim–Park, arXiv:2612.15972v1, [Question 1.1 and Theorems 1.2–1.3](https://zga-arxiv.unionpdf.com/pdf/2612.15972#page=2), 2026-12-13. The existing paper proves the upper bound 4 and eventual strict log-convexity, not an explicit cutoff or the all-order sign classification. Indexed primary pages 1–2 checked; the complete new-paper HTML was retrieved earlier by Agent 28 for the related verified Conjecture 4.2.
- Scoped searches for a complete signed-tree/forest ratio monotonicity theorem, including the arXiv identifiers and the original question, found the two papers but no prior proof of the forest clause or exact tree-exception theorem. Independent priority review remains pending.
- The genuinely new mathematical contribution is the explicit slit-disk/positive-jump decomposition and quantitative determinant domination, giving all orders rather than eventual behavior. The remaining positive forest clause is the unresolved part of the original question. If the repository treats the original conjunctive question as already resolved by the table, count this as a companion rather than a new original. No verified-count increment is claimed by this author.
