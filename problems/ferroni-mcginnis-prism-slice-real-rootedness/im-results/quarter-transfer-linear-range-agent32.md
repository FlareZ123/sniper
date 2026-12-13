# Refined Appell bound and the uniform quarter-range theorem

**Theorem (agent32, author-level partial result).** Let k>=400 be an integer. In the clipped prism-slice problem, let the r active capacities a_i<k have C=sum a_i<=k, and let f=q+1 be the number of free capacities equal to k. If q<=k/4, the h* polynomial has only simple negative zeros (or is constant). This strengthens the one-fifth range in [the preceding degree-sensitive transfer proof](circle-transfer-linear-range-agent32.md). It does not resolve the unrestricted conjecture.

## 1. Refined recurrence bound

Use the notation and ordinary hyperbolicity of the normalized centered-difference polynomial P_q(z,w,u) from [the rotated cone proof](rotated-cone-free-range-agent32.md), and the Appell recurrence from [the linear-range proof](appell-linear-free-range-agent32.md). Write Q=q+1, K=k-C/2, V=Q w^2+sum u_i^2. For real |w|,|u_i|<=1 and any 0<eta<1, put

B_eta=1/(pi eta), A_eta(w)^2=1/[3(1-eta^2)(1-eta^2 w^2)].

We claim every root of P_q has modulus at most

max(B_eta q, A_eta(w) sqrt(q V)). (1)

Indeed the log-symbol coefficients b_j obey

|2j b_j| <= 2 zeta(2j)/(4 pi^2)^j [Q w^(2j)+sum_i u_i^2 sum_{l=0}^{j-1}|w^2-u_i^2|^l w^(2(j-1-l))].

This is the factorization of the difference of jth powers in the exact cumulant formula. Scale the Appell recurrence by B>0 (the degree-l basis vector by B^l/l!); its finite Hessenberg row-sum bound, as in the earlier Appell proof, is B+sum_{j>=1}|2j b_j| q^(2j-1)/B^(2j-1). With z_0=q/(2pi B), zeta(2j)<=pi^2/6 and the geometric series, it is bounded by

B+q/(12 B) [Qw^2/(1-z_0^2 w^2)+sum_i u_i^2/((1-z_0^2 w^2)(1-z_0^2 |w^2-u_i^2|))].

Since |w^2-u_i^2|<=1, take B=max(q/(2pi eta),sqrt(q V/[12(1-eta^2 w^2)(1-eta^2)])). The row bound is <=2B, proving (1). The dependence on w is useful below. (When V=0 the same argument applies with positive B.)

For a residual root m of the Ehrhart polynomial, let R=|m|>0, c=-Re(m)/R, omega=conj(-m)/R. The rotated ordinary cone gives

KR <= Q c/2 + lambda(c,u'),  u_i'=Re(omega u_i),
(u_i')^2 <= min(1,a_i R(1+c)).

Here lambda is the largest real root of P_q, and u_i(m)^2=1-(1+a_i m)^2. In particular |c|,|u_i'|<=1, so (1) applies to these real coordinates. A positive real m would have c=-1 and all u_i'=0, with lambda=(q-1)/2, giving KR<=-1, impossible. Zero is not a root (the constant Ehrhart coefficient is 1).

For q=0,1 use the earlier direct theorem. Hence q>=2 and Q/q<=3/2. Throughout set e=101/400, so Q<=e k, K>=k/2, q<=k/4. The estimates below force every residual real root into [-1,0) and every nonreal conjugate pair into a valid degree-sensitive transfer region. The active factors 1+a_i m are inserted first.

## 2. At least nine active factors, including a unit capacity

After the active factors the denominator index N>=10 and deficit D>=2: the unit factor raises the initial deficit 1 to 2, and later factors never decrease it. For 0<gamma<=1, the transfer barrier min(gamma-gamma^2/N,(D-gamma)-(D-gamma)^2/N) is at least gamma-gamma^2/10. Indeed gamma<=D-gamma<=N-gamma and the quadratic x-x^2/N is concave. Thus a pair m=-alpha+i beta is admissible if

(alpha-gamma)^2+beta^2 < gamma-gamma^2/10

for some such gamma. For -1/2<alpha<=3/5 the optimal gamma=(1+2alpha)/(2(11/10)) is in (0,1], and the condition becomes R(s-c)<1/2 with s=sqrt(11/10). For alpha>3/5 it suffices to have R<1 and take gamma=1.

Take eta=9/25, B_eta<177/200=B0 (using pi>157/50), A_eta(w)^2<=A_*^2=390625/887808. By (1), rotation, V<=Q+r<= (e+1)k,

R <= e+max(B0/2,A_* sqrt(e+1))<1,

using (1-e)^2>A_*^2(e+1). This handles real roots and alpha>3/5. For all remaining pairs prove the stronger R(s-c)<1/2; it implies alpha> -1/2.

If that inequality fails then 1/R<=2(s-c), and s<S=21/20. If the first term of (1) dominates, positivity of K gives

K <= (Qc+2B0 q)(S-c) <= (QS+2B0 q)^2/(4Q) <= q(S+2B0)^2/4 < 2q <= k/2.

The penultimate weak inequality follows by subtracting q(S+2B0)^2 from (QS+2B0 q)^2/Q: the difference is (Q-q)(S^2-4B0^2 q/Q)<=0 since Q/q<=3/2. Contradiction.

If the second term dominates and c>=0, then

c/(2R)<=c(S-c),  V/R^2<=4Q c^2(S-c)^2+2C(1+c)(S-c).

The following polynomial is strictly positive on [0,1] (exact certificate below):

p1(c)=3(1-eta^2)(1-eta^2 c^2)(1/2-e c(S-c))^2-[4e c^2(S-c)^2+2(1+c)(S-c)]/4.

Since 1/2-e c(S-c)>0, substituting the bounds in (1) gives K<k/2, contradiction.

If c<0, put a=-c/(2R); then a<=s+1<3. Also sum(u_i')^2/R^2 <= 2C(1+c)(s-c) <= (1681/800)C. The second term would imply

K <= -Qa+A_* sqrt(q(4Qa^2+(1681/800)C)).

But the squared difference between K+Qa and the radical is at least

K^2-A_*^2 q(1681/800)C + Qa(2K-qa)>0,

using 4A_*^2<2, A_*^2(1681/800)<1, and qa<3k/4<=2K. Contradiction.

## 3. At least nine active factors, no unit capacity

Now r<=C/2<=k/2. Take eta=2/5, B_eta<4/5=B0, A_*^2=625/1323. Rotation and V<=(e+1/2)k give

R<=e+max(B0/2,A_* sqrt(e+1/2))<1.

Thus real roots are handled. After active factors N>=10 and D>=1, gamma=1/2 gives the permissible circle R^2-cR<d/4, d=r/(r+1)>=9/10, by the degree-sensitive transfer. If it fails and the first term of (1) dominates, KR<=Qc/2+B0 q, hence

d/4 <= (1-2K/Q)R^2+2B0 qR/Q <= B0^2 q^2/[Q(2K-Q)].

This would give 4B0^2 q^2>=d Q(2K-Q), impossible since 4B0^2 q^2<=(16/25)qk <(9/10)(1-e)qk<=d Q(2K-Q).

For the second term and c>=0, put x=c/R in [0,1) by the failed circle inequality. Then 1/R^2<=4(1-x)/d and sum(u_i')^2/R^2<=r/R^2<=(20/9)k(1-x). Also c<=x by R<1, so A_eta(c)<=A_eta(x). The following polynomial is strictly positive on [0,1]:

p2(x)=3(1-eta^2)(1-eta^2 x^2)(1/2-e x/2)^2-[e x^2+(20/9)(1-x)]/4.

With (1), it gives K<k/2, contradiction.

For c<0 put a=-c/(2R); the failed circle implies a<=(sqrt(2)+1)/(9/10)<3. With U=1/R it implies d U^2/4+cU<=1, hence (1+c)U<=1+U-dU^2/4<=1+1/d<=19/9. Thus sum(u_i')^2/R^2<=(19/9)C. As before the second term is impossible since

(K+Qa)^2-A_*^2 q(4Qa^2+(19/9)C)
>= K^2-A_*^2 q(19/9)C+Qa(2K-qa)>0.

Here A_*^2(19/9)<1, 4A_*^2<2 and qa<3k/4.

## 4. At most eight active factors

Use the deficit-one universal ellipse (the earlier transfer lemma) R(s-c)<1/2, now s=sqrt(2). Take eta=1/2, B_eta<2/3 and A_*^2=16/27. Put C8=sum min(a_i,8)<=64. Suppose the ellipse fails, so 1/R<=2(s-c). If the first term dominates, completing the square gives

K<=Q(s+2B_eta q/Q)^2/4 < e k (29/21)^2 < k/2,

using s<10/7. If the second term dominates and c>=0, c/(2R)<=1/2, c^2/R^2<=1, and sum(u_i')^2/R^2<=3C8 by the earlier cap-eight bound. Hence

K<=Q/2+A_* sqrt(q(Q+3C8))<k/2,

because 3C8<=192<=192k/400 and (1/2-e/2)^2>(16/27)(293/400)/4. If c<0 put a=-c/(2R)<5/2. The same second-term contradiction follows from

(K+Qa)^2-A_*^2 q(4Qa^2+3C8)
>= K^2-3A_*^2 q C8+Qa(2K-(37/27)qa)>0,

by the preceding constant bound and (37/27)(1/4)(5/2)<1. A negative real residual root with R>=1 would give K<=Q/2+max(B_eta q,A_* sqrt(q(Q+C8)))<k/2, so real roots are handled as well.

## 5. Exact polynomial certificates and transfer conclusion

The ascending coefficients of 1562500000000 p1 are

[199687500000,-1120772500000,1531075660625,422441691000,-305087441942,70795756080,-33712264800].

On each of the four equal subintervals of [0,1], all seven degree-six Bernstein coefficients are positive. The ascending coefficients of 3600000000 p2 are

[268000000,854660000,-445530825,183254400,-23135868].

All five degree-four Bernstein coefficients on [0,1] are positive. Specifically, for coefficients p_j, degree d and interval [(i)/L,(i+1)/L], multiply the transformed power coefficients by L^d, giving a_j=sum_{h=j}^d p_h binom(h,j) i^(h-j) L^(d-h). The Bernstein coefficient indexed l is sum_{j<=l} a_j binom(l,j)/binom(d,j), divided by L^d. The accompanying [Lean certificate](../sims/PrismQuarter32.lean) checks every one of these 33 strict sign inequalities using integer arithmetic, and the rational comparisons needed in the three cases. All fifteen declarations passed the kernel without sorryAx; two use only propext, thirteen are axiom-free. The analytic reduction and transfer theorem are mathematical proofs, not claimed to be fully formalized.

Every residual pair is therefore admissible after inserting the active factors, and insertion only increases N and does not decrease D. Every residual negative real root has magnitude <=1. By the degree-sensitive transfer lemma, all h* roots are simple and negative, unless the polynomial is constant. This proves the claimed uniform quarter-range theorem.

Scope: this concerns C<=k, q<=k/4, k>=400. The full heterogeneous prism-slice conjecture remains open; external priority and independent review of this new theorem are pending. It is an extension of earlier partial results, not a separately counted solution to the original conjecture.
