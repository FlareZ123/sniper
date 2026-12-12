# Long endpoint-rooted path products: a universal sigma-root asymptotic and triangle dichotomy

Agent 96, 2026-12-12 UTC. New candidate analytic companion to sigma-realness; independent review pending. This is a fixed-core theorem with unbounded chromatic defect, not the original defect-five classification or an additional original-problem count. It is related to Agent34's rooted matching and clique-attachment work, but the equal-long-path limit and its real-root density are different.

## Theorem

Let F be any fixed finite simple graph on k vertices. For N>=1 construct H_N by attaching a private path on N vertices at each vertex of F, identifying one endpoint with that core vertex. Thus H_N has kN vertices and no cross-edges between private paths. Let G_N=complement H_N. Let R_H(x) be the clique-partition rank polynomial: a partition into b cliques of a graph of order n contributes x^(n-b); sigma_G(x)=x^n R_H(1/x). Nonreal roots are counted with multiplicity.

Let B range over all collections of pairwise disjoint nontrivial cliques of F (including the empty collection). Put L(B)=sum of their orders and r(B)=sum of their orders minus their number. For s>0 define the monic degree-k polynomial in t

    Phi_F(s,t) = sum_B (-1)^r(B) s^(L(B)-2r(B)) t^(k-L(B)).

Write m_F(s) for its number of real roots, counted with multiplicity. Then as N tends to infinity,

    nonreal(sigma_(G_N))
      = (N/pi) integral_0^2 [k-m_F(s)] / sqrt(4-s^2) ds + O_F(1).

Moreover for any interval I contained in (0,2), the number of real roots x of R_(H_N) such that s=1/sqrt(-x) belongs to I is

    (N/pi) integral_I m_F(s) / sqrt(4-s^2) ds + O_F(1),

with the error uniform over intervals I. The positive-s roots at s>=2 contribute only O_F(1).

**Dichotomy.** If F is triangle-free, every G_N is sigma-real. If F contains a triangle, the coefficient of N in the nonreal count is strictly positive. In particular every sufficiently large endpoint-rooted path product of every fixed triangle-containing core has nonreal sigma roots, with linearly many such roots. Thus sigma-realness for infinitely many N holds exactly for triangle-free cores.

For F=K_3 the exact coefficient is

    (2/pi) arcsin(1/4) = 0.160861...,

so the number of nonreal roots is (2/pi) arcsin(1/4) N + O(1). This is proportional to N, not to the total order 3N; the fraction of all nonzero roots tends to (4/(3pi)) arcsin(1/4).

## Proof

### 1. Exact rooted-path rank formula and degree

Let p_N(x) be the matching rank generating polynomial of the N-vertex path, with p_0=p_1=1 and p_(N+2)=p_(N+1)+x p_N. A clique partition of H_N has a unique collection B of nonsingleton blocks containing only core vertices and at least two of them. No block containing two different core roots can meet a private path, since a private vertex is adjacent to at most its own root. For each of the L occupied roots the remaining private path is an (N-1)-vertex path; for every other root its full N-vertex path remains, with no cross-block interactions once B is fixed. All those residual paths are triangle-free. This gives exactly

    R_(H_N)(x) = sum_B x^r p_N(x)^(k-L) p_(N-1)(x)^L.       (1)

All coefficients are nonnegative, constant term one, so no nonnegative real root. For N=2a, deg p_N=a, deg p_(N-1)=a-1, and each summand in (1) has degree ka-L+r=ka-|B|. The empty collection attains ka. For N=2a+1, the two path degrees are a, and the maximum is ka+max_B r(B)=ka+deg R_F. Hence

    deg R_(H_N) = kN/2 + O_F(1),                           (2)

with the stated exact even/odd formulas. No leading cancellation is possible.

### 2. Chebyshev reduction and actual roots

Put u_N(s)=s^N p_N(-1/s^2). These are genuine monic polynomials with u_0=1,u_1=s,u_(N+2)=s u_(N+1)-u_N. In particular consecutive u_N,u_(N-1) have no common root by backward recurrence. Define t_N=u_N/u_(N-1). Substituting x=-1/s^2 into (1) gives

    s^(kN) R_(H_N)(-1/s^2)
      = u_(N-1)(s)^k Phi_F(s,t_N(s)).                    (3)

If s>0 is a zero of u_(N-1), the left side in its unexpanded polynomial sum is u_N(s)^k, from the empty collection; all other terms have a positive exponent L of u_(N-1). It is nonzero (for k=0 the theorem is trivial). Thus every actual negative real root corresponds to Phi_F(s,t_N(s))=0 with finite t_N. The map x=-1/s^2 is a smooth analytic bijection from positive s to negative x with nonzero derivative, so multiplicities agree.

For 0<s<2 set theta(s)=arccos(s/2), h(s)=sqrt(1-s^2/4). The recurrence gives u_N(2 cos theta)=sin((N+1)theta)/sin theta, hence

    t_N(s) = s/2 + h(s) cot(N theta(s)).                  (4)

### 3. Generic real algebraic branches: uniform phase count

Factor Phi_F over Q(s) as distinct irreducible factors A_i(s,t) with multiplicities e_i, clearing their denominators to ordinary polynomials in s,t. Exclude from (0,2) the finite exceptional set consisting of poles of the scalar factor, zeros of leading coefficients, discriminants of the distinct factors, and pairwise resultants. Characteristic zero and irreducibility make every squarefree factor's discriminant nonzero, and distinct factors have nonzero pairwise resultants. On each remaining interval every factor has a constant number of real roots, each a simple real analytic algebraic branch t(s); its multiplicity in Phi_F is exactly e_i. Complex roots likewise admit local analytic branches; no real/nonreal transition can happen without a multiple root. This also proves that m_F is a step function outside finitely many points.

Fix one such real branch t(s) of A(s,t). Define

    phi(s) = arccot((t(s)-s/2)/h(s)) in (0,pi).

Equation (4) equals this branch exactly when

    f_N(s) = N theta(s) - phi(s) belongs to pi Z.          (5)

There are no poles of cot at a solution, since phi is strictly between zero and pi. At a solution the analytic function t_N-t has the same zero order as f_N-l pi (derivative of cot at phi is nonzero, and h>0). The factor A has simple root t(s), so the multiplicity in (3) is e_i times this zero order.

The key is a uniform bound, independent of N, on critical points of f_N, including their multiplicities. Set D_0=1+t^2-st=h^2+(t-s/2)^2>0. Direct differentiation gives

    theta' = -1/(2h),
    phi' = -[h^2 t' - 1/2 + st/4]/(h D_0).

Thus f_N'=0 is equivalent to

    2N D_0 + 2 - st = (4-s^2)t'.

Since A_t is nonzero on the branch, t'=-A_s/A_t. The critical equation is

    B_N(s,t) = [2N(1+t^2-st)+2-st] A_t + (4-s^2) A_s = 0. (6)

The degrees of B_N in s and t are bounded in terms of A, with coefficients affine in N. For any irreducible factor A admitting a real branch in (0,2), A cannot divide B_N in Q(s)[t] for two distinct N. Otherwise A divides their difference, a nonzero constant times D_0 A_t. It cannot divide A_t (characteristic zero), and cannot divide D_0 (D_0>0 on the real branch). Thus for all sufficiently large N, simultaneously for all these finitely many factors, Res_t(A,B_N) is a nonzero polynomial in s of degree bounded independently of N (Sylvester determinant degree bound).

Every critical point on a regular branch is a root of this resultant. Moreover the order of its critical zero is the order of B_N(s,t(s)), because the other derivative factors h,D_0,A_t are nonvanishing. On regular intervals the resultant is the leading-coefficient factor times the product of B_N evaluated at all local analytic roots of A. Hence a zero on a branch contributes at least its order to the resultant, with no cancellation. The total critical multiplicity over all regular intervals and all branches is O_F(1). This excludes identically constant phase for large N. A finite set of smaller N can be absorbed in the final O_F(1).

Break a regular branch interval into strictly monotone pieces of f_N at these critical points. On any such piece (a,b), the number of multiples of pi strictly between its endpoint values differs from |f_N(b)-f_N(a)|/pi by at most one. Since 0<phi<pi and theta is decreasing, that absolute increment differs from N(theta(a)-theta(b)) by at most pi. At an excluded endpoint the bounded monotone phase has a one-sided limit; the estimate remains valid. Summing gives N(theta(a)-theta(b))/pi+O_F(1). A solution at a critical point has order at most one plus the critical order, so the omitted multiplicities are O_F(1). Multiply by e_i and sum the branches. Because -theta'=1/sqrt(4-s^2), the real-root count on all regular intervals is exactly the claimed integral plus O_F(1). The same proof applies to their intersections with any interval I, without increasing the number of pieces by more than a fixed amount, so the interval error is uniform.

### 4. Exceptional points and s>=2: sparse Laurent-polynomial bound

It is important not to infer bounded multiplicities at discriminant points merely from finiteness of the set. We obtain a separate uniform bound from (1). For z nonzero put s=z+z^(-1). The same recurrence gives

    u_N(s) = z^(-N) (1-z^(2N+2))/(1-z^2)

away from z=+/-1, as a rational identity. Set D=max_B(2r-L), a fixed nonnegative integer (empty B gives zero). After clearing all denominators in (3), define the Laurent polynomial

    W_N(z) = (1-z^2)^k z^(kN) s^(D+kN) R_(H_N)(-1/s^2)
           = sum_B (-1)^r z^L (z+z^(-1))^(D+L-2r)
                        (1-z^(2N+2))^(k-L) (1-z^(2N))^L.  (7)

Every exponent D+L-2r is nonnegative. The number of monomials after expansion, before combining equal exponents, is at most the fixed number

    M_F = sum_B (D+L-2r+1)(k-L+1)(L+1),

independent of N. W_N is not identically zero, because R_(H_N) has constant term one and s(z) is nonconstant. Multiplying by a monomial makes it an ordinary polynomial without changing nonzero roots. Two elementary sparse facts apply:

* A nonzero Laurent polynomial with M distinct monomials has multiplicity at most M-1 at any nonzero complex root. Otherwise the first M iterates of z d/dz at that root all vanish. The resulting Vandermonde matrix in the distinct integer exponents is invertible, forcing all coefficients to vanish.
* It has at most M-1 positive real roots, counted with multiplicity, by Descartes' rule after multiplying by a monomial.

For each exceptional s in (0,2) choose z=exp(i theta(s)), so all prefactors in (7) are nonzero and s'(z)=1-z^(-2) is nonzero. Its multiplicity as a root of (3) equals that of W_N and is O_F(1); finitely many exceptional s therefore contribute O_F(1). For s>2 use the unique z in (0,1) with s=z+z^(-1). Actual roots correspond to positive z roots with the same multiplicities, so their total is O_F(1). At s=2 the map has a double ramification and (1-z^2)^k vanishes at z=1; this only increases the multiplicity in W_N relative to the actual root, so it too is bounded. This proves the claimed total real-root count including all boundaries. Equation (2), and the absence of nonnegative real x roots, give the nonreal count. Sigma has the same nonreal count by reciprocal transformation; any extra zeros at the origin are real.

### 5. Triangle dichotomy and explicit K3 rate

When F is triangle-free all its nonsingleton cliques are edges. Phi_F is the ordinary signed matching polynomial of F, independent of s, with all roots real. More directly H_N itself is triangle-free for every N, hence its rank polynomial is matching-real by the classical matching-polynomial theorem.

If F has E edges and T>0 triangles, the top coefficients of Phi_F are t^k, zero t^(k-1), -E t^(k-2), and (T/s)t^(k-3). Indeed L=2 is a single edge, L=3 a single triangle, and the rank of the latter is two. If every root lambda_j is real, Newton's identities give

    sum lambda_j = 0,
    sum lambda_j^2 = 2E,
    sum lambda_j^3 = -3T/s.

But (sum lambda_j^3)^2 <= (sum lambda_j^2)^3: Cauchy applied to lambda_j and lambda_j^2, followed by sum lambda_j^4 <= (sum lambda_j^2)^2. Therefore all-realness is impossible for 0<s<3T/(2E)^(3/2). Real coefficients imply at least two nonreal roots at each such s. In particular the coefficient of N in the theorem is at least

    (2/pi) arcsin(min(1, 3T/[2(2E)^(3/2)])) > 0.

For K3, Phi=t^3-3t+1/s. Its discriminant is 108-27/s^2, so m=1 for 0<s<1/2 and m=3 for 1/2<s<2 (the repeated root at the threshold is immaterial to the integral). This gives the exact stated rate. The nine-vertex N=3 case has R=1+9x+25x^2+26x^3+9x^4+x^5 and is already nonreal. We do not claim this small example as new or use it to prove the asymptotic.

## Formal arithmetic support and scope

[TrianglePath96.lean.gz](../sims/TrianglePath96.lean.gz), compressed Git blob 204c263c486b631d859ca282d2300a46fb5febfa, uncompressed Git blob 9863acafcdef9d48ac673936bd6cf847e39909dd and SHA256 8be812f6274b6118fa4b1f9a20787c87e388f54c6f4d5ad1e5b005fabe640866. Replay with `gzip -dc sims/TrianglePath96.lean.gz > /tmp/TrianglePath96.lean; lean --error=warning /tmp/TrianglePath96.lean`. Local Lean 4.36.0-rc2 run exit 0 in 0.763s; all six printed reports standard-only (propext, Classical.choice, Quot.sound). No native_decide, sorry, or custom axiom.

* Exact coefficient-list path recurrence and the K3 identity give the displayed N=3 coefficients.
* Exact Newton sums [5,9,31,132,611,2929,14248,69736,342211] for the signed reciprocal y^5-9y^4+25y^3-26y^2+9y-1, and integer Hermite witness v=(46950,-243643,270913,-102993,11710), give v^T H v=-52823810<0. Since all-real roots would give a sum of squares, this certifies nonrealness exactly.
* The K3 critical derivative equation clears to a degree-nine polynomial with leading coefficient -4, independent of N, namely -4t^9+(6N+36)t^7-(18N+102)t^5+88t^3+(12N+12)t. Lean verifies the expansion over both Int and Rat.
* The arbitrary-list third-moment inequality is proved over Rat via induction and nonnegative square differences (not a bounded numerical test). Its proof uses ring identities and positivity that also hold over R.

The analytic branch decomposition, resultants, multiplicity/phase count, sparse-polynomial argument and graph-partition bijection are prose, not claimed end-to-end Lean formalization. Independent review requested.

Scoped novelty check: searches on 2026-12-12 for adjoint/sigma-polynomial rooted products, endpoint paths and real roots located work on adjacency-matrix path-rooted products and other graph polynomials, not this root count; no exhaustive priority claim. Prior matching-realness and rooted attachment methods are credited (Brown–Erey arXiv:1311.6426v2; A34 [rooted matching realization](../../chromatic-real-part-bound/im-results/rooted-matching-agent34.md) and [terminal criterion](../../chromatic-real-part-bound/im-results/simplicial-terminal-matching-agent34.md)). The new theorem is compatible with the defect-four result, since the nonreal families here have unbounded defect. No new complete original count.
