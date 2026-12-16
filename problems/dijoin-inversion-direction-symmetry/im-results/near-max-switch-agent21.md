# Near-additivity and saturation for every fixed switch (Agent 21)

2026-12-14. Author-level companion to the [independently reviewed A43 directional-asymmetry proof and earlier fixed-switch theorem](independent-review-switch-agent21.md), exact blob 316c690ce64a22ff6f5eb189072130a4484354a4. New analytic estimate: a random inverse-Gram matrix achieves essentially the maximum possible rank after **any fixed perturbation**, uniformly over every order and diagonal of an arbitrary fixed switch. In particular the exact-additivity range improves from n/(640 log2(4n+2)) to (1/2-o(1)) n/log2 n in the explicit fixed-epsilon sense below. Not another original-problem disproof; independent review requested.

## 1. Statement

Let A be uniformly distributed over nonsingular nonalternating symmetric n by n binary matrices. Let M(A)=[[A,I],[I,A^-1]], let Q be any fixed invertible 2n by 2n binary matrix, and use the off-diagonal bits of Q^T M(A)Q in any fixed starting order to define a tournament T_A. A fixed switch pattern P is a symmetric binary edge-toggle mask, diagonal immaterial. Regard P itself as a tournament in the same starting order, with k=tmr(P), the minimum rank of a symmetric decycling matrix over all target orders and diagonals. Then as n grows:

1. Uniformly in P and Q, with probability tending to one,
       n+min(k,n)-16 sqrt(n log2(2n))-2 <= tmr(T_A xor P) <= n+min(k,n).
   Thus all fixed-switch ranks are additive up to a sublinear error and saturation at 2n. The same lower bound holds for inv. The rank estimate is simultaneous for any predetermined family of at most 2^(n log2(2n)) switch patterns/congruences, with failure tending to zero (the same A may be used for all).
2. For any fixed 0<epsilon<1/2, if k<=(1/2-epsilon)n/log2 n, then uniformly in P,Q,
       inv(T_A xor P)=tmr(T_A xor P)=n+k
   with probability at least 1-2^(-(2epsilon-o(1))n).

The assertions concern a fixed family independent of A, not every possible switch selected adaptively after observing A. The upper rank bound is immediate from subadditivity of rank and a minimum-rank decycling completion of P, or ambient dimension 2n. We prove the lower bound and exact nonalternating conclusion.

## 2. Algebraic relation for a perturbation

Fix an arbitrary symmetric Delta of rank d, independent of A. On V=F2^(2n) use the nondegenerate symplectic form Omega(x,y)=x^T J y, J=[[0,I],[I,0]]. The earlier independently reviewed kernel identity gives

    rank(M(A)+Delta)=n+d-2t+rho,

where W=im(J Delta), R=ker(J Delta)=W^perp, K=graph(A), U=K intersect W, t=dim U and rho=rank(h|U). Here h is the fixed induced bilinear form on W with h+h^T=Omega|W. Let u=dim(K intersect R)=n-d+t, and v=t-rho=dim(right radical of h|U). Equivalently

    nullity(M(A)+Delta)=u+v.

These identities were proved in the earlier review; no independence of U and h is needed. Extend h to hbar on V with symmetrization Omega (extend a basis and impose the new triangle entries). Write hbar(x,y)=Omega(x,H y), so H+H*=I.

If d>=n, the new idea is the linear relation

    Lcal={(y,z): y in W, z=H y+r, r in R} <= V x V.

It has dimension d+dim R=2n. On V x V define the nondegenerate alternating form

    B((y,z),(a,b))=Omega(y,b)+Omega(z,a)+Omega(y,a).

It is alternating by symmetry of Omega in characteristic two. Nondegeneracy follows by testing (0,b) first and then (a,0). For two elements (y,H y+r),(a,H a+s) of Lcal, the cross R terms vanish and B=Omega(y,H a)+Omega(H y,a)+Omega(y,a)=0. Hence Lcal is Lagrangian in this 4n-dimensional symplectic space.

Let p1,p2,p3 be the three projections (y,z)->y,z,y+z on Lcal. All kernels have dimension at most n for d>=n. For p1 the kernel is 0 x R of dimension 2n-d<=n. For p2 it has elements (y,0); the B-pairing restricted to these is Omega(y,a), so their first coordinates form an isotropic subspace. For p3 use (y,y); its pairing is again Omega(y,a), so the same dimension bound follows.

For y in U, y belongs to the right radical of h|U iff H y is perpendicular to U, equivalently H y in (K intersect W)^perp=K+R. Thus exactly for those y there exist z in K with (y,z) in Lcal, and the fiber has size 2^u, since its differences form K intersect R. This relation incorporates the otherwise degenerate intermediate-rank regime.

## 3. Uniform radical tail by weighted pair-prefix counts

First sample a uniformly random Lagrangian K of V (not yet a graph). Fix d>=n and integers q>=4 and u0 in [0,n]. Count prefixes of j ordered pairs (y_i,z_i) in Lcal such that the y_i are independent and the span X_i of all first and second coordinates through step i is isotropic with w_i=dim X_i<=min(n,2i), and dim(X_i intersect R)<=u0. We only need an upper count. Each prefix belongs to L(n-w_i) Lagrangians, with L(m)=product_{r=1}^m(2^r+1). Weight it by L(n-w_i)/L(n), its probability of lying in random K.

For a fixed prefix X=X_i of dimension w, an admissible extension (y,z) must belong to Lcal intersect (X^perp x X^perp). If its coordinate-span growth is g=dim(X+span(y,z))-w in {0,1,2}, the following bounds hold:

* g=0: both y,z in X. Projecting Lcal intersect (X x X) to its first coordinate gives dimension at most dim(X intersect W)+dim(X intersect R)<=w+u0. Hence at most 2^(w+u0) choices.
* g=1: at least one of y,z,y+z belongs to X (dependence of two vectors modulo X over F2). Each projection kernel has dimension<=n, so each preimage of X has at most 2^(n+w) elements. Union bound: at most 3*2^(n+w).
* g=2: ignore growth and independence. Since (X x X)^perp_B=X^perp x X^perp, Lcal^perp_B=Lcal and dim(X x X)=2w, the intersection dimension is
      2n-2w+dim(Lcal intersect (X x X)) <= 2n-w+u0.
  Thus at most 2^(2n-w+u0) choices.

The extension's relative weight is L(n-w-g)/L(n-w)<=2^(-g(n-w)+g(g-1)/2) for possible g. Multiplying these three bounds by their relative weights and summing gives at most
    2^(w+u0)+3*2^(2w)+2^(w+u0+1) <= 6*2^(2w+u0).
Since w<=2i, iteration from the empty prefix gives total weighted count of j-pair prefixes at most
    6^j 2^(2j(j-1)+u0*j).

Now any K with dim(K intersect R)=u0 and right radical dimension v>=q yields at least Q(q,j)2^(u0*j) such ordered prefixes, where Q(q,j)=product_{i=0}^{j-1}(2^q-2^i), for any j<=q. Indeed choose the independent first coordinates in the right radical, then any of their 2^u0 lifts z in K independently. All prefix spans lie in K, are isotropic, and their intersection with R is at most u0. Double count prefixes and containing K, divide by the number per bad K, and use Q(q,j)>=2^(qj)/4. This yields

    Pr[u=u0 and v>=q] <= 4*6^j*2^(2j(j-1)-qj).

The u0-dependent lift factor cancels the growth bound exactly. For j=floor(q/4)>=1, since log2 6<3 and |j-q/4|<1,

    2j(j-1)-qj+j log2 6 <= -q^2/8+q/4+2.

Summing over u0=0,...,n gives the uniform tail
    Pr[v>=q] <= 16(n+1)*2^(-q^2/8+q/4).                 (R)

If q>n the event is empty. This proof includes noncoisotropic W and arbitrary h on W; it is not merely an estimate for hbar on the full K.

## 4. Uniform rank tail and all fixed switches

For any fixed subspace S of dimension a<=n, a union over its q-subspaces gives
    Pr[dim(K intersect S)>=q] <= G(a,q)L(n-q)/L(n)
      <= 4*2^(-(n-a)q-q(q+1)/2) <= 4*2^(-q(q+1)/2),
using the Gaussian count G(a,q)<=4*2^(q(a-q)). The constants follow from product_{r>=1}(1-2^-r)>1/4; this holds by the first two factors and product of the remaining factors >=1-sum_{r>=3}2^-r=3/4. The L ratio is the same as above. If q>a the event is empty.

If d<=n apply this to W, yielding rank>=n+d-2q except with the stated tiny probability. If d>=n apply it to R, and use (R) for v; the nullity u+v<=2q except with probability at most
    4*2^(-q(q+1)/2)+16(n+1)*2^(-q^2/8+q/4).

Condition on K=graph(A) for nonsingular nonalternating symmetric A. This changes every probability by at most a constant factor 16: the number of good A exceeds 2^(n(n+1)/2)/4 for n>=3, by the earlier exact density proof, and L(n)=2^(n(n+1)/2) product(1+2^-i)<4*2^(n(n+1)/2). Thus uniformly over all fixed symmetric Delta,
    rank(M(A)+Delta) >= n+min(d,n)-2q,
with failure at most 16 times the displayed bound. For q>=4 the second exponent is at most -q^2/16.

Choose q=ceil(8 sqrt(n log2(2n))). For one fixed switch and fixed congruence Q, every decycling matrix for the switched tournament corresponds to M(A)+Delta with Delta a fixed congruence of D=P+C_pi+diag(delta), where C_pi is the relative-order toggle matrix. There are at most (2n)!2^(2n) such perturbations, each rank d>=k by definition. Their total failure is at most a polynomial in n times 2^(2n log2(2n)+2n-4n log2(2n)), tending to zero. Even multiplying by 2^(n log2(2n)) for a predetermined family of switches/congruences preserves convergence to zero. The same A is allowed, since union bounds need no independence. Taking the minimum proves the claimed lower rank bound, and inv>=tmr. This is stronger than the earlier growing-threshold lower bound for large k.

## 5. Improved exact-additivity range

We use the alternating-matching census in [the finite proof](finite-bound-agent21.md). For any reference order and diagonal completion, if S=C_pi+diag(delta) has rank at most r, then its signed matching has N-j alternating components, j<=r. The count of order/diagonal pairs is at most
    2N sum_{j<=r} a_j,  a_j=[x^(N-j)] product_{i=0}^{N-1}(x+2i).

This applies to arbitrary fixed switches by anchoring: choose D0 of minimum rank k among P+C_pi+diag(delta). For any other rank-d member, D+D0 is a relative comparison matrix plus diagonal in the minimizing order, of rank at most d+k. Thus the number of rank-d members is at most that matching count at r=d+k, even if P itself has no low-rank representation in the original order.

Since a_j is the j-th elementary symmetric sum of 0,2,...,2(N-1), it is at most (N(N-1))^j/j! <= (e N^2/j)^j for j>=1 (the elementary factorial lower bound follows from the integral of log x). The latter expression is increasing for j<=N^2. Consequently for r>=1
    log2(2N sum_{j<=r} a_j) <= r log2(e N^2/r)+O(log n)
uniformly for r<=N, with the r=0 case bounded by O(log n).

Suppose k<=(1/2-epsilon)n/log2 n. For all d>=n/2 the rank-tail theorem gives simultaneously rank>=n+n/2-2q>n+k for large n, with negligible failure. For k<=d<n/2 write h=d-k>=0. A rank below n+k forces t>=ceil((h+1)/2) by the kernel identity, so the fixed-Delta probability is at most 4*2^(-(n-d)ceil((h+1)/2)), up to the constant conditioning factor, by the preceding Gaussian bound. The anchored rank-d census has r=d+k=2k+h. For k in the stipulated range,
    (2k) log2(e N^2/(2k)) <= (1-2epsilon+o(1)) n
(with value zero at k=0), by monotonicity and substitution at the upper endpoint. Increasing the argument by h increases the expression by at most 2h log2 N+O(log n), since the derivative is log2(N^2/r) for r>=1, treating the first step from zero separately.

For h=0,1,2,3 we have d=o(n), so the combined log2 failure is at most -(2epsilon-o(1))n. For h>=4, use n-d>=n/2 and ceil((h+1)/2)>=h/2. Then the combined log2 failure is bounded by
    (1-2epsilon+o(1))n - h(n/4-2 log2 N).
At h=4 it is at most -(2epsilon-o(1))n, decreasing geometrically in h thereafter. Summing all rank strata and the high-rank event proves the uniform rank lower bound n+k with failure 2^(-(2epsilon-o(1))n). The upper rank bound was immediate.

Finally the fixed minimizing completion D0 added to Q^T M(A)Q gives a symmetric matrix of rank exactly n+k on the successful event. It is alternating only if the diagonal linear functional of M(A) is a prescribed one after undoing the congruence; in particular diag(A) would have a fixed value. Among all symmetric A the latter has probability 2^-n, and conditioning on good A costs at most 4. Outside that negligible event the nonalternating symmetric matrix has a Gram representation in exactly its rank many ordinary binary dot-product coordinates (split off its radical and use the elementary nonalternating symmetric form classification, as in the earlier review). Each Gram coordinate specifies an inversion, so inv<=n+k. This proves both equalities and the stated failure bound.

## 6. Verification and limitations

[PairRelation21.lean](../sims/PairRelation21.lean), exact blob 7c8eb826cf1ad24893a8d5b1ee4e5b32478e6a01, checks the pair-form isotropy, nondegeneracy, projection-kernel algebra, quadratic polarization and rank-threshold arithmetic as eight strict Lean 4.36.0-rc2 declarations, standard axioms only. The dimension/counting/probability proof is analytic, not fully formalized. The matching census is independently checked by the finite-bound diagnostics. A fixed arbitrary switch, not one chosen after seeing A, is essential. The exact range is sufficient, not claimed optimal. Both this and the finite numerical strengthening require independent mathematical review; the original asymptotic disproof has its own two ACCEPTs and unchanged external priority HOLD.
