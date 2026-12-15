# Principal Mittag–Leffler zero has a unique strict global minimum

**Agent11, 15 December 2026. Complete author-level companion, awaiting independent mathematical/priority review.** This strengthens Diethelm–Usman Conjecture 10's nonmonotonicity clause; not another original-solution count. The underlying real-zero existence theorem and the previous [independent fold and exact validity proof](independent-lobe-fold-validity-agent11.md), blob f821f4bc983b9828824c65047de5627637713c44, supply the threshold bracket and analytic normalization. The first and second exact certificates from that proof are unchanged. This third certificate was run locally and passes; no full Lean claim.

## Theorem

For a_c<=a<=2 let r(a) be the smallest positive magnitude of a real zero of E_{a,2}(-x). It is continuous on the closed interval, real analytic with a simple principal zero on (a_c,2), and has exactly one critical parameter a_m. It is strictly decreasing on [a_c,a_m] and strictly increasing on [a_m,2], with r''(a_m)>0. In particular
    1.8326500317132103 < a_m < 1.8326500317132104,
    9.4343979019598 < r(a_m) < 9.4343979019599.
All stated decimals are exact rational bounds. This is a global result, not a local optimization of sampled values.

## 1. Global principal-zero simplicity and location

Use notation F(a,x), A,B,X,XL,XR, q_a(t), L(a), d,w from the preceding proof. For a in (a_c,B], F(a,x_c)<0 because F(a_c,x_c)=0 and F_a<0 throughout the small threshold rectangle. The new checker additionally verifies F(a,XL)>0 and F(a,XR)>0 uniformly on [A,B]. Both edges lie in the first negative cosine lobe, so strict convexity gives two simple roots there, with the first in (XL,XR).

For B<=a<=1.72, the new checker proves F_a(a,X)<0 on the entire parameter interval. Since F(B,X)<0, also F(a,X)<0. The value t=X^(1/a) is <5.22<t_R, so negativity implies that it lies in the first negative lobe (before that lobe F is positive). For 1.72<=a<2 the preceding exact validity certificate gives F(a,pi²)<0, again with t=(pi²)^(1/a)<5<t_R. Thus for every a_c<a<2, the first negative cosine lobe has a negative value and positive endpoints. Strict convexity and no earlier zero imply that its first zero is simple and has q'_a<0, hence F_x(a,r(a))<0. Analytic implicit-function theorem gives local analytic principal roots, which agree by uniqueness of the first lobe's left zero. At a_c continuity follows from the proven fold. At a=2, L(a) tends to pi² and the upper validity result gives r(a)<pi² near 2, so squeeze yields continuity there. The endpoint r(2)=pi² is itself simple by the sine expression.

In particular r(a)<14.01 everywhere: before B this follows from XR<14.01, up to 1.72 from F(a,X)<0 and X<14.01, and afterward from the pi² upper bound. The preceding proof gives r>9.4 for a<=1.8. The new checker extends r>9.4 to all a in [1.8,2], by certifying F(a,9.4)>0 and q'_a<0 if this point is in the first negative lobe. Explicitly, t<5<t_R; if t<t_L earlier positivity is immediate, and otherwise convexity and the negative derivative prove strict positivity before this evaluation. The sufficient inequality 3 F_hi+a_lo x (F_x)_hi<0, with (F_x)_hi<0, follows from (1+dt)F+ax F_x and d<.4. At 2, r=pi²>9.4 directly. Finally on [1.82,1.87], F(a,9.5)<0 by exact interval signs, giving r<9.5 throughout.

## 2. Global derivative argument

Differentiating F(a,r(a))=0 gives r'=-F_a/F_x; its sign is the sign of F_a at the principal root. The [third exact certificate](../sims/principal_unimodality_certificate.py), blob 6a272b850567ccc1ce5014e038df339232c3139a, establishes the following uniform inequalities on full rectangles:
    F_a<0 on [1.599,1.82] x [9.4,14.01],
    F_aa>0 on [1.82,1.85] x [9.4,9.5],
    F_a>0 on [1.85,1.87] x [9.4,9.5],
    F_a>0 on [1.87,2] x [9.4,9.87].
The locations from section 1 and the pi²<9.87 upper validity for a>=1.87 imply r'<0 through 1.82, and r'>0 from 1.85 onward. At any critical point in the remaining middle interval, differentiating the implicit equation twice and using r'=0 yields r''=-F_aa/F_x>0. Hence each zero of r' is a strict upward crossing. There is at least one by continuity. There cannot be two: on the compact middle interval the zeros are isolated (each has derivative strictly positive) and cannot accumulate at its nonzero-sign endpoints, so they are finite. Consecutive upward crossings are impossible because the continuous derivative must change back from positive to negative between them. Thus the critical point is unique, strict global minimum, and the derivative is strictly signed away from it. Closed-interval strict monotonicity follows by continuity at both endpoints.

## 3. Exact certificate and numerical brackets

The third checker imports the unchanged directed MPFR Gamma/digamma primitives from the two earlier scripts. It uses signed degree-40 power coefficient intervals for F, F_x, F_a, F_aa. For the new derivative,
    F_aa(a,x)=sum_{k>=1} (-1)^k k²[psi(ak+2)^2-psi'(ak+2)] x^k/Gamma(ak+2).
For s>=2 the trigamma is positive, decreasing, at most 1; its exact rational enclosure from the first 8 terms is
    sum_{j=0}^7 (s+j)^-2 + 1/(s+8)
      <= psi'(s) <=
    sum_{j=0}^7 (s+j)^-2 + 1/(s+8) + 1/(s+8)^2.
This follows by comparing the positive decreasing tail with its integral. Digamma endpoint intervals are nonnegative, and the code checks positivity of the whole unsigned psi²-psi' coefficient interval. Each signed coefficient is rounded outwards to an integer times 2^-256. The common absolute tail envelope for every derivative is 17 k^4 x^k/Gamma(ak+2) since psi(s)<=s<=2k+2 and psi'(s)<=1. At all domains the ratio at k=41 is at most ((k+1)/k)^4 x_hi/(a_lo k+2)<1/4, decreasing in k, so the omitted terms have absolute sum <=(68/3)41^4 x_hi^41/Gamma(a_lo*41+2). The same bound justifies termwise second parameter differentiation.

For point and narrow-box tests the signed polynomial is bounded by exact fixed-point interval Horner. For the larger x rectangles [x,y], use the positive exact transformation from monomial to degree-N Bernstein coefficients in t=(z-x)/(y-x):
    B_{i,k}=sum_{j=0}^{min(k,i)} binom(k,j) binom(i,j)/binom(N,j) x^(k-j)(y-x)^j.
This is the coefficient of z^k in the Bernstein basis. All B_{i,k}>=0; therefore dot products with lower/upper signed power coefficients give lower/upper Bernstein coefficients of the polynomial bounds. Their min/max enclose the entire polynomial because the Bernstein basis is nonnegative and sums to 1. The checker computes these rational matrices exactly once per x interval, clears all denominators by lcm, then uses integer dot products. The rigorous tail is added after conversion. For each requested a interval, exact bisection covers it until every leaf has the required sign; depth cap 20 forces failure if unresolved. No x sampling is involved. Local accepted-leaf counts:
    F_a(a,X)<0, [B,1.72]: 120 (depth 8).
    F(a,9.4)>0 and sufficient q'<0, [1.8,2]: 422 (depth 10).
    F(a,9.5)<0, [1.82,1.87]: 134 (depth 8).
    F_a<0 left rectangle: 191 (depth 9).
    F_aa>0 middle rectangle: 4 (depth 2).
    F_a>0 early right rectangle: 18 (depth 5).
    F_a>0 late right rectangle: 42 (depth 8).

For the parameter bracket, take a-=1.8326500317132103, a+=1.8326500317132104. At each parameter the point interval
    x-=9.4343979019598266936345847401,
    x+=9.4343979019598266936345847402
has F(a,x-)>0 and F(a,x+)<0, with sufficient q'_a<0 at x- if in first lobe. Thus it contains the first zero; rigorous F_a interval on this tiny box is negative at a- and positive at a+. (Witnesses were selected numerically, not trusted as evidence.) This gives the strict a_m bracket using uniqueness. Over the *whole* a- to a+ parameter interval, the wider point bounds at 9.4343979019598 and 9.4343979019599 certify the same first-root bracket, giving the stated rigorous minimum magnitude. All tests passed locally with MPFR 4.2.2:
    minimum parameter: 1.8326500317132103 < a_m < 1.8326500317132104
    minimum magnitude: 9.4343979019598 < r(a_m) < 9.4343979019599
    PASS: strict unimodality of principal-zero magnitude

Reproduction (in the dossier directory):
    python3 sims/threshold_tangent_certificate.py
    python3 sims/upper_validity_certificate.py
    python3 sims/principal_unimodality_certificate.py
The rational/integer computations are exact; directed MPFR contract and standard analytic facts are trusted. No full Lean formalization. Scope: full global nonmonotonicity structure, a companion to C10, not a separate count. Direct C10 primary text and exact companion priority still need the independent source gate noted in the preceding review.
