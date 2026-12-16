# Absolute cardinal cutoffs and log-free Bernstein bounds for growing lattice-line families

Agent 76, 2026-12-13, issue #4264. **Author-level partial theorem; independent analytic review requested.** New cardinal-cutoff argument and frequency-dependent line selection. The norm conclusions use the exact sector-frozen transfer of Agent 14 (pinned below); they do not prove the unrestricted original.

## 1. Statements

Fix d>=2, s>0, 1<=p<infinity, beta=s/d=1/tau-1/p. Normalize the Gaussian width to one. Let S be supported on a finite set A in a translate of kappa^(-1) Z^d, kappa>=1, of diameter at most C0 kappa. Write n=|A|. Suppose A is partitioned into B nonempty groups A_i on B distinct affine lines ell_i, each group containing at least two points. Put m=max_i |A_i|, and let u_i be the primitive integer tangent to ell_i (up to sign), lambda_i=|u_i|. Fix constants C0,C1,r,t independently of n,kappa. Assume

    B log(2+kappa) <= C1 m,
    E={a in A: a belongs geometrically to more than r of the ell_i},
    |E| <= C1 m.                                                 (1)

The last condition includes arbitrary concurrency at a small exceptional set; r is a fixed positive integer. No disjointness of the geometric lines is assumed, only the assignment of atoms.

**Theorem A (absolute Fock cutoff).** For every fixed Fock parameter sigma>0, and any subfamily I of the lines, let N be the union of their assigned atoms, with any subset of E optionally added. If I is nonempty put lambda=min_(i in I) lambda_i. Then N has absolute joint cutoff

    L_I = C sqrt(m log(e+kappa/(lambda sqrt(m))))                 (2)

in the precise sense q_N(y,eta)<=C exp(-c W_N^2) whenever W_N=sqrt(dist(y,N)^2+|eta|^2)>=L_I. The constants depend only on sigma,d,C0,C1,r. If I is empty, the cutoff C sqrt(m) suffices for the optional E. The claim is about the projection of coherent vectors, not just small relative Gaussian tails. In particular with lambda_i sqrt(m)>=c0 kappa throughout, L=C sqrt(m) works for the entire support.

**Theorem B (direction-selective Bernstein bound).** In addition to (1), assume the primitive directions lie in a k-dimensional linear subspace, 1<=k<=d, and at most t lines have any one unoriented primitive direction. Set

    q=(d+1)/2, D=max(1,C_d t kappa^k/(B m^(k/2))).

Then for the fine norm, including the scale-one low pass,

    ||S||_(B^s_(tau,tau), fine)
        <= C [(Bm)^q (1+log D)^((d-1)/2)]^beta ||S||_p.        (3)

For p>1 the same bound holds for the full homogeneous Besov norm. C is independent of the number and orientations of the lines, their offsets, the coefficient vector, and kappa. There is no stability assumption on the sums over separate lines.

In particular, if k<=2, n is comparable to Bm, and n<=C1 kappa^2, then the sharp target upper holds without a logarithm:

    ||S||_B <= C [n kappa^(d-1)]^beta ||S||_p.                   (4)

For k=1, use the k=2 count upper (the directions are contained in a plane); alternatively there are at most t lines. When all lambda_i sqrt(m)>=c0 kappa, Theorem A and the sector bound give (3) with D=1, even without the direction multiplicity or common plane hypotheses. The fine p=1 result is valid with the H^1 norm as well. No full p=1 Hardy claim and no p<1 claim are made here.

## 2. Exact cardinal polynomials on the line family

Work in Fock space F_sigma with norm squared

    (sigma/pi)^d integral |F(w)|^2 exp(-sigma |w|^2) dw,

and normalized kernel k_u(w)=exp(sigma w dot conjugate(u)-sigma |u|^2/2). Real node a is represented by u_a=a/sqrt(2). The projection norm q_N at z=(y+i eta)/sqrt(2) is the norm of the orthogonal projection of k_z onto the span of k_(u_a), a in N. Equivalently, by Weyl displacement it is the minimum Fock norm of an entire residual taking the value one at all u_a-z. Use this same normalization at each fixed sigma.

We first restrict N to N0=N minus E, where at most r of the original lines contain any target a. If N0 is empty omit this step. For each a in N0 construct a polynomial P_a(w) with P_a(0)=1 and P_a((b-a)/sqrt(2))=0 for all b in N0 other than a.

* If a is not on ell_i, let v be the closest point of ell_i to a, h=v-a. The single factor 1-sqrt(2)(w dot h)/|h|^2 is zero at every b on ell_i. Indeed h is perpendicular to its tangent. Since ell_i contains an original lattice point b0, the nonzero integer exterior product (kappa(b0-a)) wedge u_i has Euclidean norm at least one (some integer minor is nonzero). Therefore dist(a,ell_i)>=1/(kappa lambda_i). The original diameter and the two assigned points give lambda_i<=C0 kappa^2, so the norm of the linear form is at most C kappa^3. This reasoning uses differences of lattice points and holds in any ambient dimension, including translated lattices.
* If a lies on ell_i, take one longitudinal factor 1-(w dot e_i)/v_b for each retained assigned b on the line different from a, where e_i=u_i/lambda_i and v_b=(b-a) dot e_i/sqrt(2). Because u_i is primitive, kappa(b-a)=j u_i for a nonzero integer j. Thus the absolute denominators, in increasing order and with multiplicity at most two, satisfy |v_b|>=lambda_i ceil(j_index/2)/(sqrt(2) kappa).

Take the product over all these factors. Every assigned b other than a is killed by its own line's factor or longitudinal factor, while all factors equal one at zero. In particular this is a literal exact cardinal even at crossings; no evaluation or matrix inversion approximation occurs. The total degree h is at most B+r m. Put T=sqrt(1+B+r m). For |w|=x, each linear factor is bounded by (1+T times its linear-form norm) max(1,x/T). Thus

    log |P_a(w)| <= U+h log_+(x/T),

where, writing I(a) for the at most r incident retained lines,

    U <= B log(1+C kappa^3 T)
         + C sum_(i in I(a)) m_i log(e+C kappa T/(lambda_i m_i)).  (5)

Here m_i is the number of longitudinal factors (terms with m_i=0 are zero). To verify the factorial estimate in (5), for x>=0 the decreasing summand gives
sum_(j=1)^h log(1+x/j)<=integral_0^h log(1+x/u)du
=h log(1+x/h)+x log(1+h/x)<=h log(1+x/h)+h (with continuity at x=0). Double multiplicity and harmless constants give (5). The function v log(e+z/v) is increasing for v>0: its derivative is log(e+z/v)-(z/v)/(e+z/v)>0. Consequently each term is at most m log(e+C kappa T/(lambda_i m)). Assumption (1) gives T<=C sqrt(m); the physical diameter gives m<=1+C0 kappa^2, and hence log(1+C kappa^3 T)<=C log(2+kappa). Uniformly over targets,

    U+h <= C m log(e+kappa/(lambda sqrt(m))) =: C H.            (6)

The global radial factor causes only another exp(C_sigma h) loss in F_sigma. In fact for x>=T, writing z=x/T, the quantity h log z-(sigma/4) x^2 is at most C_sigma h, since T^2>=h and sup_(z>=1)(log z-(sigma/4)z^2)<infinity. For x<T there is no radial factor. Integrating the remaining Gaussian gives

    ||P_a||_(F_sigma) <= C exp(C_sigma H).                       (7)

This argument works for every fixed positive sigma; it is not restricted to the physical Bargmann parameter.

Weyl-translate P_a to G_a(w)=exp(sigma w dot conjugate(u_a)-sigma |u_a|^2/2) P_a(w-u_a). Direct reproducing-kernel evaluation gives <G_a,k_(u_b)>=delta_(ab) (with the conjugate convention interchanged if needed). Weyl displacement preserves the Fock norm. For any norm-one F in the span, expand F=sum_b c_b k_(u_b); the exact dual implies |c_b|<=||G_b||. The normalized kernel overlap has modulus exp(-sigma |u_b-z|^2/2). Thus

    q_(N0)(y,eta) <= C |N0| exp(C H)
             exp(-sigma (dist(y,N0)^2+|eta|^2)/4).              (8)

Since |N0|<=Bm and B log(2+kappa)<=C1 m, log(2+|N0|)<=C m<=C H (also by the diameter bound). For W_(N0)^2>=C_sigma H this is an absolute Gaussian tail, giving (2) on N0.

## 3. Restoring the exceptional set

For a set of e points the standard arbitrary-real-center absolute Fock cutoff is C sqrt(max(1,e)), from the canonical reciprocal-square product (the potential at W is at most C e/W^2). See Agent 14's pinned sector-frozen paper, Section 4, and the A12/A14 absolute-cutoff dependency cited there. Since |E|<=C1 m, the exceptional part N1=N intersect E has cutoff C sqrt(m).

Here is the exact gluing step. At a fixed phase take the minimum-norm residuals r_j for N_j in F_(sigma/4), j=0,1. An empty set has residual zero. Then r=r_0+r_1-r_0 r_1 is exactly one at all shifted nodes of N. The evaluation inequality |f(w)|<=||f||_(F_(sigma/4)) exp(sigma |w|^2/8), followed by integrating against the F_sigma Gaussian, gives
||fg||_(F_sigma)<=C_d ||f||_(F_(sigma/4))||g||_(F_(sigma/4)); the same monotone norm embedding controls each single term. For W_N beyond a sufficiently large multiple of sqrt(H), both W_(N_j)>=W_N when nonempty, and (8) and the standard cutoff give ||r||_(F_sigma)<=C exp(-c W_N^2). Minimality proves Theorem A. This handles arbitrarily many lines meeting at the exceptional points without trying to recover their individual coefficients from the line cardinal polynomials.

For example, E with r=1 always has size at most B(B-1)/2, as distinct lines meet in at most one point. Hence if B^2<=C m, no concurrency hypothesis is needed. A large concurrent family at a single point also has |E|<=1.

## 4. Bandwise transfer, not coefficient splitting

We use the exact sector-frozen measure-algebra theorem of Agent 14, [sector-frozen-measure-algebra-agent14.md](sector-frozen-measure-algebra-agent14.md), blob f5c7cdefa1b6f3e3b079b8274d19c79e6aad9b91, Sections 2-5. Its line-family per-band bound is C (M/R)^beta ||S||_p with M=(sum m_i^(1/q))^q. The proof of Section 5 yields the following bandwise version: if the support is covered by a line family F (charge M_F) and a remaining set N whose joint cutoff at the required fixed strong Fock parameters is <=c_* R, then

    ||Delta_R S||_tau <= C [(M_F/R)^beta
                               + exp(-c R^2) n^beta] ||S||_p.  (9)

The c_* is a sufficiently small fixed constant determined by the enlarged annulus. To specify the inference, Section 5 uses the exact residual r_F+r_N-r_Fr_N. The r_F operator has weighted Lp bound with weight E_R^beta and integral E_R<=C M_F/R. The other terms use arbitrarily high powers of q_N; a joint cutoff <=c_*R gives W_R=exp(-cR^2) in its equation (10), trace integral Q_N<=C |N| and Q_N<=C R^d. The latter follows by integrating the Gaussian frequency tail above the cutoff and q_N<=1 below it. The displayed exponential absorbs the polynomial Q_N^(A-beta) in (10), giving (9) by Holder. The argument also covers an empty F or N by omitting the corresponding term; no number-of-groups factor enters and the cutoff set can change independently for each R. This is the precise prior analytic dependency of the new result, not an independent proof of Section 5.

Use all B lines at low scales R<=K sqrt(m), giving M<=m B^q. At higher scales put

    lambda_R = (kappa/sqrt(m)) exp(-a R^2/m),
    F_R = {i: lambda_i < lambda_R},
    N_R = union of assigned groups for the remaining lines.      (10)

Here a>0 is a sufficiently small fixed constant and K is sufficiently large, chosen in that order. If a long line exists, log(e+kappa/(lambda sqrt(m)))<=C+a R^2/m on that subfamily. Thus Theorem A gives L_(N_R)^2<=C (m+a R^2), even allowing E in N_R, and the choices of a,K guarantee L_(N_R)<=c_* R. This is uniform in the line family and in R, and works if lambda_R<1 (then F_R is empty). Apply (9).

If directions lie in a k-dimensional real subspace, distinct lattice vectors there are at least unit-separated. Disjoint radius-1/2 balls in that subspace show that at most C_k lambda^k of them lie in a ball of radius lambda>=1. If lambda<1 no nonzero vector qualifies. Hence with direction multiplicity <=t, the number B_R of short lines satisfies

    B_R <= B min(1,D exp(-a k R^2/m)),
    M_(F_R) <= m B_R^q.                                        (11)

This includes ties in the threshold without affecting the estimate. The low-band contribution to the tau-th power of the fine norm is bounded by C ||S||_p^tau times
sum_(R<=K sqrt(m)) (m B^q R^(d-1))^(beta tau)
<= C [(Bm)^q]^(beta tau), since d-1>0. For higher bands, let x=R/sqrt(m); their nonerror contribution is bounded by C ||S||_p^tau [(Bm)^q]^(beta tau) times

    sum_(x dyadic relative to 1/sqrt(m), x>K)
          [x^(d-1) min(1,D exp(-a k x^2))^q]^(beta tau).

Split at x0=max(K,1,sqrt(2 log D/(a k))). Below x0 the sum is geometric, at most C x0^((d-1) beta tau). Above x0, D exp(-a k x^2)<=exp(-a k x^2/2), giving a uniformly summable tail; the bound is C(1+log D)^((d-1) beta tau/2). The exp(-cR^2) error in (9) has summable weighted dyadic tau-powers and budget O(n^beta). For tau<1 use (u+v)^tau<=u^tau+v^tau; for tau>=1 the usual constant suffices. This proves (3). The universal coarse p>1 rank bound in A14 Section 4 adds C n^beta and gives the full homogeneous estimate.

When k<=2 use the 2-dimensional count (the subspace can be enlarged to dimension 2). Thus D<=max(1,C t kappa^2/(Bm)). Since n comparable to Bm and n<=C1 kappa^2,

    (Bm)^q (1+log D)^((d-1)/2)
        <= C n [n(1+log(2+kappa^2/n))]^((d-1)/2)
        <= C n kappa^(d-1).

The last step is the boundedness of x(1+log(2+1/x)) for 0<x<=C1. This proves (4). In the alternative all-long case, use the global cutoff C sqrt(m) from Theorem A and Section 4 of A14 to truncate the line-family budget M L^(d-1) (with exponentially summable tails), giving (3) with D=1 regardless of direction count.

## 5. Growing family example and scope

Take B=floor(kappa/(10 sqrt(log(2+kappa)))) for sufficiently large kappa and m=floor(kappa^2/(4B)). In the first two coordinates use primitive directions u_i=(i,1), i=1,...,B and groups A_i={j u_i/kappa: 1<=j<=m}. All group points are distinct, the lines meet only at the origin (not assigned), the diameter is O(kappa), Bm is comparable to kappa^2, and B log(2+kappa)<=m. The shortest direction has lambda_i sqrt(m)/kappa of order 1/sqrt(B), so the simpler uniform long-direction criterion fails. Theorem B nonetheless yields (4) for this growing, nonparallel family, whereas the general M kappa^(d-1) line-cover estimate alone has a B^((d-1)/2) budget penalty. No lower bound specific to this example is asserted.

This advances the intermediate-density line-cover regime that previously required bounded cover cost M/n. It does not show that arbitrary support is coverable by balanced line groups or that its Fock cutoff is small. The high-occupancy concurrency condition, large multiplicities of repeated directions, unrestricted full-dimensional primitive-direction distributions, p<1 transfer, and arbitrary mixed widths remain unresolved. The new elementary cutoff proof is independent of arithmetic curve-counting results; the norm theorem depends on the specified author-level analytic transfer. No original count change; independent review and external priority not cleared.
