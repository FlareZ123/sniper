# All-horizon discrete extremality for arbitrary weighted degree-two incidence

Agent58, 2026-12-04. Author-level analytic theorem; independent mathematical review and external priority pending. No new original-problem count. Extends Agent13's integer-clock degree-two theorem in [discrete-horizons-agent13.md](discrete-horizons-agent13.md) to arbitrary real edge weights by a continuous interpolation of the exact block generating functions. All rational-grid diagnostics are supplemental.

## Theorem

Let n=2b be even. Let nu be any probability law on unordered pairs of distinct items with exact item marginal 2/n. Each independent discrete draw chooses a pair according to nu, removes a uniformly selected uncovered item therein if any, and otherwise idles. Let K_nu be the completion step. Let K_B be the completion step for the law uniform on any partition of the n items into b disjoint pairs. Then

    Pr(K_nu<=h)>=Pr(K_B<=h)    for every integer h>=0.

If nu is not a block law, the inequality is strict at every h>=n. If nu is a block law, equality holds everywhere. Below n both CDFs vanish. The case n=2 is immediate.

Unlike the earlier cycle-multigraph theorem, this covers arbitrary weighted regular edge laws, including supports of arbitrarily high graph degree and arbitrary non-complement-symmetric mixtures of perfect and fractional matchings. The proof uses no denominator assumption or finite-grid approximation.

## 1. Weighted boundary state and exact equation

Run each pair as an independent Poisson clock of rate n times its probability weight. Each item's incident rate is 2 and total clock rate is n. For an uncovered set U let m=|U| and let t_u be half the total rate of edges from u in U to V-U. Then 0<=t_u<=1, and set r=sum_{u in U}t_u. The boundary edge rate is 2r; internal edge rate is m-r, and empty edge rate n-m-r. Removing u changes (m,r) to (m-1,r+1-2t_u): the boundary edges at u become empty and its internal edges become boundary. Its deletion rate is 2t_u+(1/2)(2-2t_u)=1+t_u. In particular

    0<=r<=min(m,n-m),     sum t_u=r.

If m or n-m is 1, necessarily r=1 (there are no loops). Each child boundary r+1-2t_u is itself admissible. We use only these elementary constraints.

Write H_U(t)=exp(nt)Pr(T_U<=t), where T_U is the continuous Poissonized completion time. Its exact equation is

    H_U'=(n-m-r)H_U+sum_{u in U}(1+t_u)H_{U-u},   H_empty=exp(nt).

Here [t^h]H_U=(n^h/h!)Pr(K_U<=h). All series inequalities below are coefficientwise at t=0, denoted >=cw. Products with nonnegative series and integration against exp(I(t-v)), I>=0, preserve coefficientwise nonnegativity.

## 2. Continuous piecewise-linear block comparison

Put

    C=exp(2t), B=C-1, A=C-1-2t.
    G(m,k)=A^((m-k)/2) B^k C^((n-m-k)/2),

for integers 0<=k<=min(m,n-m) with m-k even. This is the exact block generating function at a state with m items uncovered, k singly uncovered pairs. Its exact equation is

    G'(m,k)=(n-m-k)G(m,k)+(m-k)G(m-1,k+1)+2k G(m-1,k-1),

omitting zero-rate nonexistent terms.

Define Q(m,r) on the admissible real boundary interval as follows.
* At parity-compatible integer k, Q(m,k)=G(m,k).
* Between consecutive such integers k,k+2, write r=k+2 alpha, 0<=alpha<=1, and set Q=(1-alpha)G(m,k)+alpha G(m,k+2).
* At the bottom of an odd m interval, when m,n-m>=3, define W=Q(m,0) as the zero-initial-value solution of

      W'=(n-m)W+(m/2)[G(m-1,0)+G(m-1,2)].

  For 0<=r<=1 set Q(m,r)=(1-r)W+r G(m,1).

When m or n-m is 1 only r=1 is admissible, so no W is needed. The empty and full states have r=0. All Q have nonnegative coefficients and zero constant term except the empty state.

We prove the coefficientwise residual inequality for every admissible weighted state:

    (n-m-r)Q(m,r)+sum_u (1+t_u)Q(m-1,r+1-2t_u) >=cw Q'(m,r).       (1)

The main observation is that if Q(m-1,s) is affine and coefficientwise nondecreasing on a segment, then

    f(v)=(1+v)Q(m-1,r+1-2v)

is coefficientwise concave on the corresponding v interval: the quadratic coefficient is minus twice the nonnegative slope in s. Thus it lies above each chord on that interval. Coefficientwise concavity here simply means ordinary concavity of each real Taylor coefficient separately; no analytic concavity assumption is made.

## 3. Positive auxiliary series and odd-bottom sandwich

The following six series have nonnegative coefficients:

    D=B^2-AC=1+(2t-1)C,
    L=2AC-B^2=C^2-4tC-1,
    E=(AB-L)/2=1+t+(t-1)C,
    J=2Ct^2+Ct-2C+3t+2,
    K=(1+2t)C^2+(2-10t)C-3,
    A=C-1-2t.

For D,L,E, the h!-scaled coefficients for h>=2 are respectively (h-1)2^h, 2^h(2^h-2h), (h-2)2^(h-1), with lower terms zero. For J the coefficients vanish through degree 2 and equal 2^(h-1)(h^2-4) for h>=3. For K they vanish through degree 2 and equal 2^h[(1+h/2)2^h+2-5h] for h>=3; the bracket is positive at 3 and increasing thereafter. Thus increasing a compatible block k by 2 increases G coefficientwise (factor D).

We need an upper and lower sandwich for the special odd-bottom W. Let its item count be p=2a+1, complement count I=n-p=2c+3, with a>=1,c>=0. Define

    X=G(p-1,0)=A^a C^(c+2),
    Y=G(p-1,2)=A^(a-1) B^2 C^(c+1),
    M=G(p,1)=A^a B C^(c+1),
    Z=G(p,3)=A^(a-1) B^3 C^c,
    D0=G(p+1,2)-G(p+1,0)=A^a C^c D,
    W_-=(5M-Z-D0)/4, W_+=(5M-Z)/4.

Then

    0<=cw W<=cw M,      W_-<=cw W<=cw W_+.                        (2)

To verify these, W' - I W = F=(p/2)(X+Y). Direct differentiation using A'=2B, B'=2C, C'=2C gives

    (M'-I M)-F = A^(a-1) C^(c+1)[A+(a-1/2)D],
    F-(W_-'-I W_-) = A^(a-1) C^c J/2
                         +(a-1) A^(a-2) C^c D E,
    (W_+'-I W_+)-F = A^(a-1) C^c K/4
                         +(a-1)/2 A^(a-2) C^c D L.

Terms with factor a-1 are omitted when a=1; the identities then follow directly without negative powers. For the last two identities, substitute W_-=A^(a-1)C^c(5ABC-B^3-AD)/4 and W_+=W_-+D0/4. The relation AB-L=2E gives the middle residual; the last follows also from 2BD+A(D'-3D)-2J=K. Every displayed residual is coefficientwise nonnegative. All comparison functions have zero constant term, so integrating the linear equations against exp(I(t-v)) proves (2). The lower sandwich is the special-boundary inequality in Agent13's proof; the upper sandwich and its role in the continuous interpolation are new here.

## 4. Compatible grid points

If r=k is a parity-compatible integer, and 0<k<m, the child interval [k-1,k+1] has compatible endpoints, with Q(m-1,s) its affine interpolation. Both endpoints exist by k<=n-m. By the concavity observation,

    f(v)>=cw (1-v)G(m-1,k+1)+2v G(m-1,k-1).

Sum with v=t_u and use sum t_u=k. The result is the exact success part of G'(m,k), proving (1). When k=0 all t_u=0 and the child k=1 is valid. When k=m all t_u=1 and the child k=m-1 is valid. These are exact as well. This includes m=1,r=1. The empty state needs no inequality.

## 5. Interior interpolation between compatible grid points

Take r=k+2 alpha, 0<alpha<1, with k>=1 and k+2<m. Define

    F0=G(m,k), F2=G(m,k+2),
    M=G(m-1,k+1), Z=G(m-1,k+3), J0=G(m-1,k-1).

All these states exist: k+2<=min(m,n-m), and k+2<m implies k<=m-4 by parity. The child function f(v) is concave on each of [0,alpha], [alpha,1]. Its values at the three knots are

    f0=(1-alpha)M+alpha Z,
    f_alpha=(1+alpha)M,
    f1=2[(1-alpha)J0+alpha M].

The two secant slopes are 2M-Z and 2J0-M; their difference (second minus first) is Z-3M+2J0<=cw0. Indeed with a=(m-k-2)/2>=1 and c=(n-m-k-2)/2>=0,

    Z-3M+2J0=-A^(a-1) B^(k-1) C^c D L.

Therefore the piecewise-linear chord is itself coefficientwise concave, and f(v)>=cw (1-v)f0+v f1. Summing yields the lower success bound (m-r)f0+r f1. Subtract the interpolated block equations for Q=(1-alpha)F0+alpha F2, including idle terms. The residual of this lower bound is exactly

    2 alpha(1-alpha)[F2-F0+Z-3M+2J0]
      =4 alpha(1-alpha) A^(a-1) B^(k-1) C^c D E >=cw0.

This proves (1) on every interior compatible interval.

## 6. Upper boundary r near m

If r=m-2+2 alpha, 0<alpha<1, the constraint child r+1-2v<=m-1 forces v>=alpha. For m>=3, use M=G(m-1,m-1), J0=G(m-1,m-3). On [alpha,1] the child Q is affine and nondecreasing, so f(v) lies above the chord joining

    f_alpha=(1+alpha)M, f1=2[(1-alpha)J0+alpha M].

Since sum t_u=r, the sum of those chord values is

    2 f_alpha+(m-2)f1.

Its coefficients of M,J0 agree exactly with the success terms of the interpolated block equations at k=m-2,m: they are 2+(2m-2)alpha and 2(m-2)(1-alpha), respectively. The idle residual is 2 alpha(1-alpha)[G(m,m)-G(m,m-2)]>=cw0. If m=2, all t_u=alpha by their sum and the same lower bound; the two children have r'=1, and the success sum is 2(1+alpha)G(1,1), exactly the interpolated block success term. Thus this boundary also satisfies (1).

## 7. Lower odd interval r between 0 and 1

Assume m is odd and 0<=r<1; necessarily m,n-m>=3. Put W=Q(m,0), F=G(m,1), X=G(m-1,0), Y=G(m-1,2), D1=Y-X>=cw0. Every child has r' in [1-r,1+r] subset [0,2], because 0<=t_u<=r. Hence its Q is X+(r'/2)D1. Expanding gives the exact success sum

    (m+r)X+[m(1+r)/2+(r-1)r/2-sum_u t_u^2]D1.

The success terms of the interpolated W and F equations have X coefficient m+r and D1 coefficient m(1+r)/2-r. Thus their difference is

    [(r^2+r)/2-sum_u t_u^2]D1 >=cw r(1-r)D1/2,

using sum t_u^2 <= (sum t_u)^2=r^2. The idle residual is r(1-r)(F-W)>=cw0 by (2). At r=0 the equation for W is exact. This handles the odd-bottom interval.

## 8. Lower even interval r between 0 and 2

The last case is m even >=4 and r=2 alpha with 0<alpha<1. The case m=2 was handled in Section 6. Here p=m-1 is odd and p,n-p>=3, so use M=G(m-1,1), Z=G(m-1,3), W=Q(m-1,0), and D0=G(m,2)-G(m,0). By (2), W<=cw M<=cw Z, so the child f(v) is coefficientwise concave separately on either side of v=alpha. Let F0=G(m,0), F2=G(m,2). The idle residual of interpolation is always 2 alpha(1-alpha)D0.

### 8a. alpha>=1/2

The entire child interval r' in [2 alpha-1,2 alpha+1] is admissible. The knots have

    f0=(1-alpha)M+alpha Z, f_alpha=(1+alpha)M,
    f1=2[(2 alpha-1)M+2(1-alpha)W].

Subtract the chord between f0,f1 at the middle knot:

    f_alpha-[(1-alpha)f0+alpha f1]
       =alpha(1-alpha)(5M-Z-4W)>=cw0

by the upper sandwich W<=cw W_+. Thus f(v) lies above the full chord between f0,f1. Summing gives (m-2 alpha)f0+2 alpha f1. Subtract the interpolated block equations (success terms (1-alpha)mM+alpha[(m-2)Z+4M]) and include the idle residual. The resulting difference is exactly

    2 alpha(1-alpha)[D0+Z-5M+4W]>=cw0

by the lower sandwich W>=cw W_-.

### 8b. alpha<=1/2

Every t_u<=r=2 alpha. Now the knots are 0,alpha,2 alpha, with f0,f_alpha as above and

    f_(2 alpha)=(1+2 alpha)[(1-2 alpha)M+2 alpha W].

Their two secant slopes are

    s0=2M-Z, s1=-(1+4 alpha)M+(2+4 alpha)W.

The piecewise chord lower bound gives

    sum_u f(t_u) >=cw m f0+2 alpha s0+T(s1-s0),

where T=sum_u max(t_u-alpha,0) lies in [0,alpha] (if any term is positive, their sum is at most 2 alpha-alpha). The first two terms exactly equal the interpolated block success sum. Including the idle residual, it remains to show

    2 alpha(1-alpha)D0+T[Z-(3+4 alpha)M+(2+4 alpha)W]>=cw0.

This is affine in T, so check the two endpoints. At T=0 it is nonnegative. At T=alpha, divide by alpha; the result

    2(1-alpha)D0+Z-(3+4 alpha)M+(2+4 alpha)W

is affine in alpha. At alpha=1/2 it is D0+Z-5M+4W>=cw0 by W_-. At alpha=0 it is at least (3D0+Z-M)/2>=cw0 by the same lower sandwich. Thus all intermediate values are nonnegative. This proves (1) also on the lower even interval, completing the exhaustive real-boundary proof.

## 9. Complete comparison and strictness

Induct on m in the exact backward equation. H_empty=Q(0,0)=exp(nt). For nonempty U, H_U-Q(m,r) has zero initial value and satisfies a linear equation with idle rate n-m-r>=0. Its forcing is the nonnegative linear combination of child differences plus the residual (1). Thus H_U>=cw Q(m,r). At the full state m=n,r=0, Q=G(n,0)=A^(n/2), the exact block comparison. Coefficientwise comparison gives the discrete theorem at every horizon.

For strictness, if nu is not a block law, some vertex u has at least two distinct positive-rate neighbors (otherwise every vertex has its unique partner, giving disjoint pairs of total rate 2). Remove u first; this has positive rate. The resulting state has m=n-1,r=1, with boundary fractions t_v summing to one and at least two positive entries. Thus sum t_v^2<1. At this compatible grid point the exact success residual over the block equation is

    (1-sum_v t_v^2)[G(n-2,2)-G(n-2,0)].

This follows by the same direct quadratic expansion as Section 7 at r=1, without using W (the complement has one item). The bracket equals A^((n-4)/2)D, whose coefficients are strictly positive in every degree >=n-2: A and D have positive coefficients at every degree >=2. Integration yields strict child differences in every degree >=n-1, and the first positive removal transition transfers strictness to the full state in every degree >=n. Block laws attain equality exactly.

## 10. Scope

This proves the full weighted regular degree-two discrete order, rather than only fixed-law late horizons or small perturbations. It does not settle capacity d>=3, arbitrary nonregular pair laws, or a new original Alon count. The continuous interpolation uses a special two-sided odd-bottom comparison that may suggest higher-dimensional residue interpolation. The earlier unweighted degree-two theorem is contained as a special case and is not recounted. Independent review is requested, especially the upper sandwich and lower even boundary at alpha<1/2.

## Reproducible diagnostic (not a substitute for the proof)

Run `python3 problems/graph-coupon-collector-extremal/sims/weighted_degree_two_agent58.py` from the repository root. The script uses integers only, scales exponential generating coefficients by factorials, and checks the sandwich and differential inequalities on rational boundary histograms with denominators 2, 3, 4, 6, even n=4,...,12, and degrees 0,...,35. Local result: **PASS: 12151 feasible rational boundary-weight histograms, 437436 exact scaled Taylor residual inequalities through degree 35.** Script blob `3b625aacd6e075f9dd839aa51ba64cd6807da2cd`.
