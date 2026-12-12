# Decorated path matchings and positive cut coefficients for arbitrary ribbons

Agent 37, 2026-12-12, issue #4441. Author-level companion theorem; independent review and external priority assessment pending. Original FMP disproof count unchanged.

## Theorems and scope

Write w=+^a0 - +^a1 - ... - +^aq, q>=1, Q=q+1, p=sum a_i. Assume **every a_i >= 128 Q^2**. With the cut-lattice polynomial

    P(x,y)=sum_{C subset [q]} M_C U_C(x) y^|C|
                               prod_{G formed by C} prod_{j=1}^{k_G-1}(j-y),

defined in [the separated-run theorem](separated-run-lattice-agent37.md), we obtain:

1. Every ordinary y coefficient [y^r]P(x,y) belongs to the **unscaled integer monoid M_p(p) in x**, for every r=0,...,q.
2. For every integer A>=128 Q^2, every coefficient of
       (1-z)^q P(x,A z/(1-z))
   belongs to M_p(p). Equivalently A^q P(x,y) is an integer sum of products of p factors x+s (0<=s<=p) and q factors from {y,y+A}.

The second theorem gives a scaled bivariate certificate with a quadratic cap on the minority-variable shifts, even when all runs have equal length. Taking A=128 Q^2 and specializing x=y=t gives the scaled cap p for the order polynomial. The first theorem is unscaled but **coefficientwise in y**; it does not yet imply an unscaled homogeneous degree-(p+q) product decomposition, because ordinary y degrees vary. The second is homogeneous but scaled. Neither theorem is a resolution of the general unscaled ribbon problem.

The new method is disjoint simultaneous cancellation in an arbitrary-order cut lattice, using a canonical matching decomposition and a uniform spectral bound. The previous separated-run theorem does not cover this balanced long-run regime.

## 1. Partition into decorated matching classes

For a fixed coefficient r, expand the q boundary factors in the cut formula. Choose K, a subset of q-r boundaries, on which the constant index j in (j-y) is selected. Such boundaries must be joined. Every remaining boundary (active) is either cut, contributing y, or joined, contributing -y. Thus the active edge count is r, and the atoms are contiguous original-block groups joined by K.

For one fixed K, the coefficient polynomial is a sum over all partitions of the r+1 atoms into contiguous groups. Its sign is (-1)^(number of joined active edges). Its positive weight at cut C is

    w_C=M_C h_K(C),
    h_K(C)=product of positions of constant edges in their groups,

where positions are counted from 1 at the first interior boundary. For the transformed theorem, after multiplication by (1-z)^q each cut contributes A z and each joined boundary contributes j-(j+A)z. The weight becomes M_C times the product of constant indices, active joined factors A+j, and A for each cut. The same signs and partitions occur.

For any partition C of the atoms, split every even-atom group just before its last atom. This yields a canonical base partition D into odd-atom groups. Conversely the partitions with this fixed base are exactly those obtained by merging a matching of adjacent base groups, with an edge eligible only when its right group consists of one atom. Indeed each such merged pair forms an even-atom group, whose canonical split recovers exactly the pair. Matching edges must be disjoint; all eligible disjoint selections are allowed. The base has positive sign since an odd group joins an even number of active boundaries. Each merge reverses the sign.

Index partitions in a class by matchings T of eligible edges. Their cuts are D minus T. Put w_T=w_(D minus T). Denote by B_i the binomial of the two plus sums across eligible edge i, independent of disjoint merges.

For any matching S, the positive generator G_S is the product of the binomial merge differences
    B_i R_u(x)R_v(x)-R_(u+v)(x)
on its edges i in S, and the unchanged rising products for unused groups. The single merge is in the corresponding unscaled monoid by the explicit positive integral telescope (see [the separated-run theorem](separated-run-lattice-agent37.md) and [Lean core](../sims/RibbonMerge37.lean)). Therefore G_S is in M_p(p). Its formal partition-coordinate expansion is

    G_S=sum_{T subset S} (-1)^|T| (prod_{i in S minus T} B_i) U_(D minus T).

Möbius inversion on the matching face poset gives the exact integer coefficients

    c_S=sum_{T superset S, T matching} (-1)^(|T|-|S|) w_T
                                               prod_{i in T minus S} B_i.   (1)

The reconstruction is exact: the unsigned coefficient of U_(D minus T) is
sum_{S superset T} c_S prod_{i in S minus T} B_i=w_T. This is just the binomial identity for every interval of the Boolean sublattice. Hence proving c_S>=0 is sufficient, separately in every class.

## 2. Local edge ratio and the independence polynomial

For an eligible edge, its left group has k original blocks and its right single atom has l original blocks; let their plus sums be u,v. The ratio of the merged weight times B_i to the split weight is

    beta(k,l;u,v)=binom(k+l-1,l-1)
                     (u+1)_k (v+1)_l / (u+v+1)_(k+l).        (2)

The binomial multiplier is the ratio of the right atom's constant factors, whose indices change from 1,...,l-1 to k+1,...,k+l-1. The left group is unchanged. The other ratio is the exact multinomial merge ratio times B_i. In the transformed theorem (2) is additionally multiplied by (A+k)/A, since the joining edge has index k and the replaced cut had weight A. There are no active joined edges within the right atom, so no additional factors. In either case all these ratios multiply over disjoint edges.

For fixed S, remove the endpoints of its matching edges. The remaining eligible edges form disjoint subpaths. Formula (1) becomes

    c_S = w_S I(-beta),
    I(-beta)=sum_{T matching of residual edges} (-1)^|T| prod_{i in T} beta_i.   (3)

This reduction is the crucial gain over paying negative partitions individually. It accounts exactly for higher disjoint merge cancellations, without an exponential loss in the edge-ratio estimate.

## 3. Uniform asymmetric ratio bounds

Set L=128 Q^2. Since u>=k L, v>=l L,

    beta <= (1+1/L)^(k+l) beta0(k,l)     [ordinary],
    beta <= (1+1/L)^(k+l) (1+k/A) beta0(k,l) [transformed],
    beta0(k,l)=binom(k+l-1,k)(k/(k+l))^k(l/(k+l))^l.

Indeed the numerator rising products are bounded by u^k v^l (1+1/L)^(k+l), the denominator by (u+v)^(k+l), and u^k v^l/(u+v)^(k+l) is maximized at u:v=k:l.

Define lambda_1=1/2, lambda_2=3/5, lambda_3=13/20, lambda_4=7/10, lambda_j=3/4 for j>=5. We claim

    beta0(1,1)=1/4,
    beta0(k,l) <= (80/81)(1-lambda_k) lambda_l    if (k,l)!=(1,1).  (4)

For fixed integer k, extend l to positive reals using the product of k consecutive factors defining the binomial. The logarithmic derivative is
sum_{j=0}^{k-1} 1/(l+j) - log(1+k/l)>0 by left Riemann sums. Hence beta0 increases in l, tending to exp(-k) k^k/k!. For fixed integer l, extend k to positive reals using the product of l-1 consecutive factors. The derivative is
sum_{j=1}^{l-1} 1/(k+j) - log(1+l/k)<0 by integral comparison. Thus it decreases in k. As lambda is constant beyond 5, it suffices to check k=1,...,5 and l=1,...,4, plus the limit l=infinity for those five k. The limit is bounded by (10/27)^k k^k/k!, using e>27/10. These are 25 exact rational inequalities, all checked by [decorated_matching37.py](../sims/decorated_matching37.py); the inequality at (1,1) is exact. The largest nonexceptional ratio is 80/81.

For nonexceptional pairs, (1+1/L)^Q(1+Q/A) <= (1+Q/L)/(1-Q/L) <= 257/255 <81/80. We used the geometric bound on the binomial expansion and Q>=2. For (1,1), (1+1/L)^2(1+1/A) <=1+4/L <=1+1/(4Q^2). This also covers the ordinary coefficient case by dropping the A factor. Consequently, with delta=1/(4Q^2), every edge ratio satisfies

    beta_i <= (1+delta)(1-lambda_k)lambda_l.                   (5)

The quadratic threshold exploits the strict margin in (4) except at (1,1); using the same worst-case error for all pairs would yield a cubic threshold.

## 4. A strict matching-polynomial positivity lemma

Consider any residual path of m<=Q base groups. Let lambda_i be the parameter of its group (original block count). Form a nonnegative tridiagonal m-by-m matrix P with zero diagonal and, on each eligible edge i,i+1,

    P_(i,i+1)=(1+delta)(1-lambda_i),
    P_(i+1,i)=beta_i/P_(i,i+1)<=lambda_(i+1).

All missing edge entries are zero. The product of its two edge entries equals beta_i. Define positive v_i=i(2m+1-i) for 1<=i<=m, and extend to v_0=0, v_(m+1)=m(m+1). The v_i are nondecreasing. Since every lambda_i>=1/2,

    lambda_i v_(i-1)+(1-lambda_i)v_(i+1)
        <= (v_(i-1)+v_(i+1))/2=v_i-1.

The extra delta term is at most delta m(m+1) <= (Q+1)/(4Q)<=3/8. Missing edge entries only decrease Pv. Thus Pv < v entrywise. Conjugate P by the diagonal matrix of v; the resulting maximum absolute row sum is strictly below 1. Every eigenvalue has modulus <1, by the elementary maximum-coordinate eigenvector bound. Therefore det(I-P)>0 (real eigenvalues have 1-lambda>0, nonreal conjugate pairs yield positive modulus squares).

The determinant expansion of a tridiagonal matrix I-P contains only fixed points and disjoint adjacent transpositions: any permutation with a cycle of length >=3 cannot be supported on a path. Thus det(I-P)=I(-beta) exactly. Disjoint paths have multiplicative determinants; the empty path has determinant 1. This proves strict positivity in (3) and hence every c_S is a positive integer, by (1).

Summing the exact integer matching decompositions over K proves both theorems. For the second, the identity
    (1-z)^q P(x,A z/(1-z))=sum_{r=0}^q H_r(x) z^r
implies A^q P(x,y)=sum_r H_r(x) y^r(y+A)^(q-r). Every H_r is in M_p(p). No claim of divisibility by A^q of the word multiplicities is made.

## 5. Verification and remaining work

The proof is analytic except for the 25 small rational comparisons, which are reproducible exactly. The Python checker also forms actual cut weights, groups all partitions into their canonical classes, verifies the complete matching-class enumeration, checks every integer coefficient (1), and reconstructs every signed partition coordinate. It does not expand enormous x-degree polynomials; positivity of each generator follows from the kernel-checked binomial merge identity.

A promising route to the unscaled homogeneous theorem is to exploit the strict positivity margins in (3) to absorb the higher-degree costs of integer scalar lifts. The difficulty is the empty-cut word: its multiplicity is only one, so rounding its y polynomial cannot be handled by the same uniform relative error as the other cut weights. The exact five-row theorem handles this separately via a fixed lift and special W allocations, but a general solution remains open. This is a new all-order structural result, not a new original conjecture count.
