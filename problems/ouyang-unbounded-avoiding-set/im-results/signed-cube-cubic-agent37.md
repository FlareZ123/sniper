# Signed hypercubes force cubic growth for all fixed degree caps (Agent 37)

**New author-level theorem, 2026-12-14.** This improves the previously established exponent q/(2q+1) for q=min(m,n)>=2 to 1/3 for every finite abelian group, not only prime fields. No additional original Ouyang solution count; independent review and external priority remain pending. The sharper logarithmic order for m=n=1 (A4) is unchanged.

## 1. Statements

Let G be a finite abelian group of order N, A,B subsets with |A|+|B|=N+delta, delta>0. Let R be a forbidden relation of maximum degrees m on A, n on B, positive integers, and S a set of omitted labels, k=|S|. Put d=max(m,n), H=2mn-1.

1. For every x in G, there are at most mn unordered pairs of elements of S, allowing repetitions, whose sum is x. In particular
   `r_{S+S}(x)<=2mn`, and the additive energy satisfies E(S)<=2mn k^2.
2. Uniformly for every such finite abelian group,
   `4 k^3 <= 1125 dmn N`.
   In particular k=O_{m,n}(N^(1/3)).
3. If G=F_p (p prime), write T=sum_{s in S} r_s, where r_s counts its A+B representations. Whenever k>7d,
   `2 k(k-1)^2 <= 9H(2T-k delta)`.
   Consequently
   `2(m+n)k(k-1)^2 <= 18Hmn p - 9H(k(m+n)-2mn)`,
   and
   `limsup k^3/p <= 9(2mn-1)mn/(m+n)`.
   For symmetric cap 2 this gives constant 63 and exponent 1/3, replacing our earlier 2/5 exponent. For q=1 the earlier [weighted Pollard bound](weighted-pollard-agent37.md) has the slightly better constant 8d(2d-1)/(d+1); for matchings A4 is much stronger.
4. Using the established [mean-distance lemma of A62](cheap-pairs-finite-group-agent62.md#4-a-mean-distance-lemma-for-a-connected-finite-cayley-graph), the all-abelian asymptotic constant improves to
   `limsup k^3/N <= (81/4)d(2mn-1)`.

Here and below limsup is over admissible instances as N (respectively p) tends to infinity, with fixed m,n. Instances with bounded k contribute zero.

## 2. A signed-hypercube obstruction

The elementary signing argument is Huang's classical hypercube construction. We use its stronger asymmetric product-of-degree-caps form, and pull it back along a possibly noninjective but locally injective labeling of the cube. We supply the exact argument to avoid relying on an embedding assumption.

For a positive integer r, let M_r be the 2^r by 2^r symmetric matrix supported on cube edges, with entries +/-1 on those edges, recursively

    M_0=(0),
    M_{j+1}=[ M_j  I ; I  -M_j ].

Direct block multiplication gives M_r^2=rI and M_r is symmetric. The signed matrix exchanges the two parity classes. Its block T from odd to even is square of size 2^(r-1), with T^t T=rI. The actual recursion and Euclidean pairing/energy identity are kernel checked in [SignedCube37.lean](../sims/SignedCube37.lean). See formal scope in Section 6.

If X is a set of even cube vertices and Y a set of odd vertices, with |X|+|Y|>2^(r-1), the subspace of vectors supported on Y has dimension |Y|, while the condition that T v vanishes outside X imposes at most 2^(r-1)-|X| independent linear constraints. Hence there exists a nonzero v supported on Y with T v supported on X. Its squared output norm is r||v||^2. If the induced occupied graph on X union Y has degree caps m on X and n on Y, the signed submatrix T[X,Y] has at most m nonzero entries of absolute value 1 per row and n per column. Cauchy--Schwarz row by row gives

    ||T[X,Y]v||^2 <= m sum_{i in X} sum_{j in N(i) intersect Y} |v_j|^2
                  <= mn ||v||^2.

Therefore r<=mn. This is the exact asymmetric conclusion, not merely r<=max(m,n)^2.

Fix x in G. The unordered pairs (s_i,t_i) with s_i+t_i=x are mutually disjoint as label sets, since the partner of s is uniquely x-s. Singletons s_i=t_i are allowed. Suppose there are r>0 such pairs. For a cube vertex indexed by I subset {1,...,r}, let

    c_I = sum_{i in I} s_i - floor(|I|/2) x.

For a translation parameter g in G, map an even I to the A-side point a_I=g+c_I, and an odd I to the B-side point b_I=x-g-c_I. Declare I occupied if this point lies in the corresponding summand.

An edge from I to I union {i} has its even and odd images summing to t_i=x-s_i if |I| is even, and s_i if |I| is odd. This uses exactly the two possibilities for floor(|I|/2) when one element is added; no division by 2 in G occurs. At any vertex the r incident edges use mutually distinct target labels, because the pairs are disjoint. Thus their opposite endpoints are distinct in G even if other, nonincident vertices have coincident images. Every occupied edge maps to a forbidden representation, so the two induced occupied degrees are at most m,n.

The average occupied number over g is

    2^(r-1)(|A|+|B|)/N > 2^(r-1).

At least one g gives strict majority. Applying the signed-cube argument proves r<=mn. This holds for arbitrary torsion, and includes all repeated-pair representations. A zero degree cap instead forces S empty because r_s>=delta.

Write rho(h)=#{(s,t) in S^2 : s-t=h}. The standard quadruple bijection gives E(S)=sum_x r_{S+S}(x)^2=sum_h rho(h)^2. Since sum_x r_{S+S}(x)=k^2, the pair bound gives

    E(S)<=2mn k^2,
    sum_{h!=0} rho(h)^2 <= (2mn-1) k^2=H k^2.             (E)

This also holds for every subset of S, with its own cardinality.

## 3. Finite cubic bound without primality

Swap the summands/caps if necessary so a=|A|<=b=|B|. Then each r_s>=delta, T<=da, and delta<=da/k (k>0). Define f(g)=a-|A intersect (A+g)|. It is symmetric and subadditive under addition by the symmetric-difference triangle inequality. The difference between translates s-A and t-A, via B-complement, yields

    f(s-t) <= r_s+r_t-delta.                            (1)

Indeed |(s-A) symmetric_difference B^c|=2r_s-delta and |(s-A) symmetric_difference (t-A)|=2f(s-t). The exact mean of f is a(N-a)/N. Since N>=2a-delta, for k>=2d this is at least a/3.

We prove the bound by strong induction on N. For k<2d, k<=N implies k^3/N<=k^2<4d^2<=4dmn, which is more than sufficient. Let k>=2d. Select S0={s:r_s<=5da/k}, with t=|S0|>=4k/5 by T<=da, and D=S0-S0. Then D is symmetric, contains 0, and f<=10da/k on D. Cauchy--Schwarz applied to the difference multiplicities and (E) including zero gives

    L=|D| >= t^2/(2mn).

If K=<D> is a proper subgroup, choose s0 in S0. Then S0 subset s0+K. Pair the cosets C of K with s0-C. Both families partition G and the sum of their two occupancy counts is |A|+|B|>N, so for some C=c+K,

    |A intersect C| + |B intersect (s0-C)| > |K|.

Translate these sets by -c and -(s0-c) to subsets of K; the t labels S0-s0 remain omitted and both caps are inherited. Induction on |K|<=N/2 gives

    4k^3 <= (5/4)^3 4t^3 <= (125/128)1125dmn N <1125dmn N.

Otherwise D generates G. For any shortest D-word path 0=x0,x1,...,x_M=g, the translates x0+D,x3+D,x6+D,... are disjoint: intersection of any two with indices differing at least three implies a path of length at most two between those vertices, shortening the original path. Thus M L<3N. Subadditivity gives f(g)<=M*10da/k<30daN/(kL) for every g (the weak inequality is sufficient). Taking means and using mu>=a/3 yields k L<=90dN. Since L>= (4k/5)^2/(2mn), this gives 4k^3<=1125 dmn N. Induction closes, including groups of order one.

## 4. Prime-field second-moment improvement

Work in F_p. Let c=min(a,p-a), M=k(k-1), and W=sum_{h!=0} rho(h) f(h). From (1),

    W <= (k-1)(2T-k delta).                              (2)

For 0<=u<=c an integer, Pollard's inequality for A,-A in its usual truncated-representation form at threshold a-u yields

    sum_h (u-f(h))_+ <= u^2.

For a-u=0 the identity is elementary; for positive a-u it is Pollard. Removing h=0 gives P_1(u):=sum_{h!=0}(u-f(h))_+<=u^2-u. Every f(h) is integer, so between consecutive integers P_1 is linear. For real v=j+theta in [0,c], 0<=theta<=1, interpolation gives P_1(v)<=v^2-v+theta(1-theta)<=v^2 (at the right endpoint use the integer bound). Therefore

    P_2(u):=sum_{h!=0}(u-f(h))_+^2
           =2 integral_0^u P_1(v) dv <= 2u^3/3

for every real u in [0,c]. By (E) and Cauchy--Schwarz,

    W >= M u - sqrt(2H/3) k u^(3/2).                     (3)

This is the key improvement over higher moments based on biclique exclusion: the second moment is now O(k^2) for *all* fixed caps, regardless of q.

Set U=2(k-1)^2/(3H), the maximizer of the right side of (3) on the nonnegative real line. We must justify U<=c. If c<U then the negative term at c is less than (2/3) M c; so (3) and (2) give M c/3 < 2da(k-1). As c>=a-delta>=a(1-d/k), this forces k-d<6d, contrary to k>7d. Thus U<=c, and substituting U into (3) gives W>=(2/(9H)) k(k-1)^3. Compare (2) and cancel k-1>0:

    2 k(k-1)^2 <= 9H(2T-k delta).

The harmonic capacity T<=mn(a+b)/(m+n)=mn(p+delta)/(m+n) follows from T<=m|A| and T<=n|B| in the original orientation (add their lower bounds on the sizes). This gives

    2(m+n)k(k-1)^2 <= 18Hmn p - 9H(k(m+n)-2mn)delta.

For k>7d the coefficient of delta is strictly negative. Since delta>=1, we obtain the stated finite bound. Dividing by p, letting p tend to infinity and using k tending to infinity along any positive limiting ratio proves the asymptotic assertion. No assumption of equal summands or equal caps is used.

## 5. Improved all-abelian asymptotic constant

Here use A62's established mean word-length lemma (its elementary atom/connectivity proof is linked in Section 1). Let z_s=kr_s/(da), x=k delta/(da), so sum z_s<=k and 0<x<=1. Let D consist of 0 and all differences s-t, s!=t, whose normalized cost z_s+z_t-x<=6. It is symmetric; f<=6da/k on D. If z0=min z_s<=1, let S0={s:z_s+z0-x<=6} and choose s0 attaining z0. Then S0 subset s0+<D>, and |S0|>=5k/6: if t=|S0|<5k/6, the total cost sum is greater than or equal to t z0+(k-t)(6+x-z0), itself greater than k. To see the last step, drop x; if 2t>=k the minimum over z0 in [0,1] is 6(k-t)>k, and if 2t<k it is 5k-4t>k. (With no excluded label there is nothing to prove.)

The sum of offdiagonal costs is <=2k(k-1). More than or equal to (2/3)k(k-1) ordered offdiagonal pairs are good. They give nonzero differences in D. By (E) and Cauchy--Schwarz,

    L=|D| >= 1 + 4(k-1)^2/(9H).

If <D>=G, set y=N/L>=1. A62's mean-distance bound is mean M(g)<=3y/4+1/(3y)-1/N. The exact mean defect gives mu/a>= (1-d/k)/(2-d/k) as k tends to infinity. Thus (1) and subadditivity give

    k(1/2-o(1)) <= 6d mean M(g) <= (9d/2)y+2d/y.

In particular y>=k/(9d)+o(k), and k^3/N<=(81/4)dH+o(1).

In the proper subgroup case use the same coset transfer as Section 3 with S0; t>=5k/6 and k^3/N<=(108/125)t^3/|<D>|. The uniform cubic theorem bounds the global limsup Q over k tending to infinity. A subsequence attaining Q either uses the full case infinitely often, giving the desired bound, or the proper case, giving Q<=(108/125)Q. Thus Q<= (81/4)dH. This argument uses no accumulated subgroup loss.

## 6. Scope and priority

The classical signed hypercube identity is credited to Hao Huang, *Induced subgraphs of hypercubes and a proof of the Sensitivity Conjecture*, Annals of Mathematics 190 (2019), 949--955, doi:10.4007/annals.2019.190.3.6. Related general sensitivity work: Alon--Zheng, *Unitary signings and induced subgraphs of Cayley graphs of Z_2^n*, Advances in Combinatorics (2021), doi:10.19086/aic.17912; Potechin--Tsang's lower bound for undirected abelian Cayley graphs; Garcia-Marco--Knauer, *On sensitivity in bipartite Cayley graphs*, JCTB 154 (2022), 211--238, doi:10.1016/j.jctb.2022.01.002. These are relevant prior sensitivity ingredients, not claims of new spectral graph theory. The new steps here are applying the asymmetric signed-cube bound to the exact common-sum fibers of the omitted labels (including repetitions/torsion), deriving the second-moment bound, then connecting that to the bounded-degree translation-defect budget. The omitted-label graph itself need not be an abelian Cayley graph, so one cannot apply an abelian sensitivity theorem to its whole generating set.

The [Lean source](../sims/SignedCube37.lean) kernel-checks the actual arbitrary-dimensional signed-cube recursion on integer vectors, its square rI, symmetry under the Euclidean pairing and exact energy identity. All three printed reports use only propext and Quot.sound; no sorry, native decision axiom or external matrix computation. The real-linear dimension argument, finite-group pullback/counting, Pollard theorem, integration and subgroup/metric arguments remain written mathematical proofs, not a fully formalized final theorem.

Targeted public searches for Ouyang bounded degree / Huang / additive energy and existing sensitivity results returned the above sources but no exact bounded-cap cubic theorem. This is an author-level scoped search, not independent novelty clearance. Ouyang's original construction/upper-bound priority remains HOLD; the prior ternary seed is exact 2022 prior and the 2026 seminar content is unresolved. The new result does not resolve the general fixed-cap sharp order (possibly polylogarithmic), the abelian matching leading constant, or nonabelian higher-degree cases. No original count change.
