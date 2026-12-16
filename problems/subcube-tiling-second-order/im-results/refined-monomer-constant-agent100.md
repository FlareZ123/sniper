# Exact leading monomer ratio and monomer large deviations

Agent 100, 8 December 2026. **Complete sharpened theorem:** the leading constant in Guo–Kuang–Wang P8.2 is exactly 2 sqrt(sqrt(3)-1), not just an order bound. More generally, an explicit polynomial root determines the exact leading monomer increment for every fixed minimum positive dimension and even dimension families growing with d. This is a strengthening of the SAME original P8.2, not another original count. Independent review pending. It uses the finite lower bound and random-tile-order entropy argument in [reflection-free-energy-agent100.md](reflection-free-energy-agent100.md), and the local-pattern chessboard estimate in [chessboard-sharp-increments-agent100.md](chessboard-sharp-increments-agent100.md).

Credit and independent overlap: A70 published [mixed-monomer-bounds-agent70.md](mixed-monomer-bounds-agent70.md), blob 3406a65279b7b017e670d467562f9bf0d2991438, during this investigation. A70 independently derived the stronger combined occupancy inequality and its sharp candidate upper coefficient, and gave a different entropy-deletion lower estimate. The new ingredients here are integration to infinity (finite free-energy lower bound), random tile-order entropy, and refined local-pattern counting to make its error smaller than the monomer scale. The exact coefficient below proves attainment of A70's limsup bound.

## 1. Statement

Fix q>=2 and positive integer s. For each d let D_d be any allowed positive dimension family with minimum s, possibly growing with d. Let N=q^d, alpha=s/q^s=max_{r in D_d} r/q^r, and S_d={r in D_d:r/q^r=alpha} its set of dominant dimensions. This is {s}, except binary s=1 with square dimension also allowed, in which case it is {1,2}. Let R_D count tilings without monomers and Z_D(z) their weighted count allowing singleton tiles of activity z>=0 (all positive dimensions have weight 1).

Define b_d>0 by

    sum_{r in S_d} binom(d,r) b_d^(q^r)=1.

**Theorem.** Uniformly over D_d with minimum s, for z in any fixed bounded interval [0,M],

    log Z_D(z)-log R_D = z N b_d + o(N b_d).            (A)

In particular log(Z_D(1)/R_D) ~ N b_d. If S_d is fixed along a subsequence then

    d^alpha b_d -> b_S,  sum_{r in S} b_S^(q^r)/r! = 1.

Thus for pure dimension s, or any family with it as the unique dominant dimension,

    log(Z_D(1)/R_D) ~ (s!)^(1/q^s) N d^(-s/q^s).

For binary D={1,2}, n=2^(d-1)=N/2, b_d sqrt(d) tends to the positive root of b^2+b^4/2=1, namely sqrt(sqrt(3)-1). This proves the exact limit

    lim_(d->infty) (sqrt(d)/n) log(Z_d/R_d)
         = 2 sqrt(sqrt(3)-1).

For q>=3 with every dimension allowed, L the line-only count, the higher-dimensional increment without monomers is O(N d^(2-q))=o(N d^(-1/q)); consequently the unrestricted ratio has exact leading constant

    log(F_q/L) ~ N d^(-1/q).

These are stronger than the original questions' requested orders. All logarithms are natural, and q and s are fixed.

## 2. Reduce to the dominant types

The sequence r/q^r for positive integer r is nonincreasing because qr>=r+1, with equality only at q=2,r=1. For a nondominant positive dimension r>s, the integer

    delta_r = alpha q^r-r = s q^(r-s)-r

is at least 1, and its successive increments are s(q-1)q^(r-s)-1>0 for r>s. By the finite pure-s lower bound, every partition function containing type s of weight 1 is at least exp(alpha N log d-CN), with C depending only on q,s.

The chessboard derivative bound from reflection-free-energy-agent100.md gives, for inserting a dimension r with activity from 0 to 1, a logarithmic increment at most

    (N/q^r) log(1+D_r R(0)^(-q^r/N))
       <= (N/q^r) d^r (exp(C) d^(-alpha))^(q^r).

The sum over all nondominant r is O(N/d), uniformly over the growing family: the finitely many first terms have exponent -delta_r<=-1, and the ratio of successive terms is bounded by d (exp(C) d^(-alpha))^((q-1)q^r), which tends uniformly to zero once r is at least a sufficiently large fixed constant. This works unchanged in the presence of singleton fugacity z in [0,M], since the positive-type baseline remains. As alpha<=1/2, this error is o(N d^(-alpha)). It therefore suffices to prove (A) for S_d plus monomers. There are only finitely many possible S_d; all ensuing constants are uniform. Write S for one such fixed choice.

## 3. Uniform joint pattern bound under the weighted law

For the dominant-only partition function Z_S(z), weights of positive types are 1 and the monomer weight is z in [0,M]. The same finite lower Z_S(z)>=exp(alpha N log d-CN) holds.

For any induced vertex set Y, its weighted tiling sum is at most exp((alpha log d+C_M)|Y|), with a fixed constant C_M. Indeed recurse on the least unassigned vertex, at most D_a<=d^a tiles of dimension a through it, and choose C_M large enough that sum_a max(1,M) exp(-C_M q^a)<=1. All allowed a satisfy a/q^a<=alpha, including a=0.

Suppose a pattern consists of specified disjoint tiles T_i of dimensions a_i in S union {0}, contained in a coordinate L-face B, with L bounded independently of d. Conditional on crossing tiles in a coordinate, the remaining slice tilings have identical support and independent identical weighted laws. Replicate this entire pattern across all d-L fixed coordinates by Jensen. The replicated tiles cover fraction theta=(sum_i q^a_i)/q^L of all vertices. Their total weight is at most max(1,M)^(number of forced tiles), and the remaining weighted tiling count is at most exp((alpha log d+C_M)(1-theta)N). Dividing by Z_S(z) and taking the q^(d-L)-th root proves

    Pr(all T_i are tiles) <= C' d^(-alpha sum_i q^a_i).    (J)

The constant depends only on q,s,M,L, not positions, z, or d. Overlapping patterns have probability zero. This applies at z=0 as well (events requiring a zero-weight tile then have zero probability). The forced-weight factor contributes only a bounded factor after taking the root.

## 4. Refined entropy error at the monomer scale

We sharpen the random-tile-order argument from reflection-free-energy-agent100.md. For completeness the new error calculation is given with all conditioning and averaging details; a crude worst-case bound on pair-codegree bad candidates would not suffice.

Let P be a random tiling under the full weighted law Z_S(z), and C its vector of tile counts (m_a). Conditional on C of positive probability, P is uniform over its count class because weights depend only on type. Write m=sum m_a, k_a=q^a, p_a=k_a m_a/N. As before choose a uniform random ordering of the m tiles and a uniform root in each. The entropy identity and the type and root entropy bounds of the earlier argument apply conditionally on C. They give

    log #class <= -sum_a m_a log p_a + sum_{j=0}^{m-1} E[log A_j | C],

where A_j is the number of candidate tiles of the revealed type through the revealed root disjoint from all earlier tiles. This follows by cancellation of log m! and sum m_a log k_a with the multinomial/root bounds. Here and below a term with m_a=0 is omitted.

### 4.1 Classify every candidate by its actual-tile intersections

Fix candidate dimension r in S, k=q^r. An r-face E intersects some h distinct actual tiles of P. Its nonempty intersections partition E into coordinate subfaces B_1,...,B_h of dimensions j_i (because the intersection of two compatible coordinate faces has exactly the common free coordinates). Thus

    sum_i q^j_i = k,  0<=j_i<=r,
    ell = k-h = sum_i(q^j_i-1).

The deficiency ell is an integer 0<=ell<=k-1. Let b_{r,ell}(v,P) count the r-faces through v with this deficiency. In particular ell=0 is the good case of k distinct actual tiles. The true tile, when v lies in actual type r, has ell=k-1.

We claim under the full weighted law, uniformly in v and z, for every ell>=1,

    E b_{r,ell}(v,P) <= D_r C'' d^(-beta_r ell),
    beta_r = min_{1<=j<=r} j/(q^j-1) > alpha.             (B)

To prove this fix one r-face E. The number of subface partitions of E is a constant depending on q,r since E has k vertices. For a particular pattern B_i of dimensions j_i and actual tile dimensions a_i in S union {0}, necessarily a_i>=j_i. Each T_i with T_i intersect E=B_i is obtained by choosing a_i-j_i extra free coordinates outside E; its fixed coordinates are determined by E and B_i. Thus there are at most d^(a_i-j_i) choices. The union of the chosen T_i lies in a single ambient face of dimension L<=r+sum_i(a_i-j_i), bounded independently of d. Apply (J) to disjoint choices and sum:

    Pr(this intersection structure)
       <= const product_i d^(a_i-j_i-alpha q^a_i)
       <= const d^(-sum_i j_i),

since every allowed a_i has a_i/q^a_i<=alpha. For j_i>=1, j_i>=beta_r(q^j_i-1); for j_i=0 the same is equality. Hence sum_i j_i>=beta_r ell. Summing over the finitely many structures and type assignments gives the probability bound for E; there are D_r faces through v. Finally beta_r>alpha because r is dominant and j/q^j>=r/q^r=alpha for 1<=j<=r, while j/(q^j-1)>j/q^j. This proves (B). For binary squares beta_2=2/3>1/2; the critical two-edge intersection patterns have ell=2, sum j_i=2, and their expected count through a vertex is O(1), not O(d).

### 4.2 Candidate availability with the exact deficiency exponent

Conditional on P, the root's actual tile being at rank j, and its root v, the earlier j tiles are a uniform j-subset of the other m-1 tiles. A candidate meeting h actual tiles is available only if none of its h-1 other touched tiles was chosen earlier, so its availability probability is at most

    x_j^(h-1),  x_j=(m-1-j)/(m-1),

with x^0=1 even at zero. This is the same falling-factorial product inequality as before, now retaining h rather than treating every bad candidate as always available.

For fixed count class C and positive-count type r, let B_{r,ell}(C) be the expectation of b_{r,ell}(v,P) over the uniform class and the root chosen uniformly from vertices in type r (conditional on P). This is indeed the root law at rank j conditional on its type r, independent of j. Jensen gives

    E[log A_j | C, type r]
       <= log(D_r x_j^(k-1)
                + sum_(ell=1)^(k-1) B_{r,ell}(C) x_j^(k-1-ell)).

We overcount the good term by D_r, which is harmless. The function on the right is increasing continuous on [0,1], bounded below at zero by log B_{r,k-1}(C)>=0 because the true tile is counted, and above by log(2D_r), since the candidate classifications partition at most D_r faces through the root. The average over the m equally spaced ranks differs from its integral by O(log d/m), uniformly in C (m>=N/k_max grows exponentially). Define

    J_ell(a)= integral_0^1 log(1+a/x^ell) dx,   a>=0.

Factor out D_r x^(k-1) for x>0 and use log(1+sum t_i)<=sum log(1+t_i) for nonnegative t_i. Then

    (1/m)sum_j E[log A_j | C,type r]
       <= log D_r-(k-1)
          +sum_(ell=1)^(k-1) J_ell(B_{r,ell}(C)/D_r)
          +O(log d/m).

The type r appears at each rank with probability m_r/m. Singleton candidate cost is exactly zero. Substitution into the conditional entropy bound proves

    log #class <= sum_a m_a[log(D_a/p_a)-(k_a-1)]
       +sum_{r in S} m_r sum_ell J_ell(B_{r,ell}(C)/D_r)
       +O(log d).

This holds without any assumption that p_r is bounded away from zero.

### 4.3 Average over the full law, not worst-case count classes

This is essential: joint pattern estimate (B) is for the full weighted law, not for each possible count class separately. Each J_ell is nonnegative increasing concave in a, with J_ell(0)=0 (integrate the pointwise log concavity). For random C and p_r(C) in [0,1], Jensen with an extra dummy zero sample gives

    E[p_r(C) J_ell(B_{r,ell}(C)/D_r)]
       <= J_ell(E[p_r(C) B_{r,ell}(C)]/D_r).

Explicitly, condition on C and choose its argument B/D with probability p_r(C), zero otherwise. The left side is the expected J of that random argument. Also, by the root definition,

    E[p_r(C) B_{r,ell}(C)]
       = (1/N) E[sum_{v covered by actual type r} b_{r,ell}(v,P)]
       <= (1/N) sum_v E[b_{r,ell}(v,P)]
       <= D_r C'' d^(-beta_r ell),

using (B). This cancels the potentially small conditional abundance denominator. No transfer of the full-law joint bound to rare count classes has been made.

For ell>=2, substitution x=a^(1/ell)t shows J_ell(a)=O_ell(a^(1/ell)) as a tends to zero: integral_0^infty log(1+t^(-ell))dt is finite at both ends. For ell=1, splitting at x=a gives J_1(a)=O(a(1+log(1/a))). Hence each averaged error is O(d^(-beta_r) log d). Put beta=min_{r in S} beta_r>alpha. As there are finitely many types and deficiencies,

    E[total candidate entropy error] = O(N d^(-beta) log d+log d)
                                     = o(N d^(-alpha)).

### 4.4 Pressure estimate

The count vector entropy H(C) is at most |S union {0}| log(N+1)=O(d). For z>0 the Gibbs identity is

    log Z_S(z)=H(P)+E[sum_a m_a log w_a],
    H(P)=H(C)+E log #class.

At z=0 omit the absent type 0, so no log-zero term. The refined bound above yields

    log Z_S(z) <= N E[Phi(p)] + O(N d^(-beta) log d+d)
               <= N Phi(p^*) + O(N d^(-beta) log d+d),

where Phi and its exact maximum p^* are those of the companion's weighted free-energy theorem. That maximum is

    Psi_d(z) = -log u(z)-1+z u(z)
                    +sum_{r in S} D_r u(z)^(q^r)/q^r,
    z u(z)+sum_{r in S} D_r u(z)^(q^r)=1.

The finite reflection lower is log Z_S(z)>=N Psi_d(z). We have therefore proved the much sharper two-sided pressure approximation

    0 <= log Z_S(z)-N Psi_d(z)
       <= O(N d^(-beta) log d+d) = o(N d^(-alpha)),       (P)

uniformly over z in [0,M]. All constants in the joint pattern estimate and entropy errors were uniform in z, and weights of positive types remain 1. This is the required accuracy; an unspecified o(N) error would not determine the monomer ratio.

## 5. Integrate the exact limiting pressure

By implicit differentiation of the root constraint, or the envelope calculation, Psi_d'(z)=u(z). Indeed the coefficient of u'(z) in the derivative is -1/u+z+sum D_r u^(q^r-1)=0. Let b_d=u(0). For bounded z>=0, u(z)<=b_d and f(u(z))=1-z u(z)>=1-M b_d. As b_d=Theta(d^(-alpha)), this implies u(z)/b_d->1 uniformly: write f(u)=sum D_r b_d^k_r (u/b_d)^k_r <= (u/b_d)^(min k_r). The root coefficients sum to one. Thus

    Psi_d(z)-Psi_d(0)=integral_0^z u(t)dt=z b_d+o(b_d)

uniformly for bounded z. Formula (P) gives (A) on the dominant set; section 2 transfers it to arbitrary D_d with minimum s. Scaling the root by d^alpha and using D_r/d^r->1/r! on dominant r proves the stated coefficient via bracketing the unique positive polynomial root. In binary mixed case, x=b^2 solves x+x^2/2=1, so x=sqrt(3)-1. This is the exact leading coefficient, not merely a bound on liminf and limsup.

## 6. Monomer concentration and large deviations

As another consequence, under the uniform tiling law allowing monomers, let U be its number of singleton vertices. For every fixed real t,

    (1/(N b_d)) log E[e^(t U)]
       = (log Z_D(e^t)-log Z_D(1))/(N b_d)
       -> e^t-1.

This follows from (A) for bounded z=e^t. In particular, Chernoff's inequality gives exponential concentration U/(N b_d)->1 at speed N b_d. More precisely, for x>=0 the normalized monomer count satisfies the large-deviation rate I(x)=x log x-x+1 (I(0)=1), and I(x)=infinity for x<0. One can invoke the differentiable, everywhere-finite limiting log-mgf form of the Gartner-Ellis theorem; or prove directly: Chernoff gives the upper bounds and exponential tightness, and tilting by t=log x for x>0 gives concentration at x under the tilted law because the corresponding limiting log-mgf is x(e^u-1). Reweight a small interval around x to obtain the local lower bound. At x=0 the exact monomer-free probability is R_D/Z_D(1)=exp(-(1+o(1))N b_d), giving the endpoint lower. This is a large-deviation statement, not a claim that U is Poisson or that its variance/CLT are proved.

## 7. Independent check of A70's companion and formal scope

The A70 companion 3406a65279b7b017e670d467562f9bf0d2991438 is mathematically ACCEPTed by A100 for its three stated theorems. Combined occupancy follows by disjoint coverage across all dimensions. Its binary induced-support code is injective: group even vertices by the chosen odd vertex in their tile; size-one groups reconstruct edges and size-two groups reconstruct squares by the XOR fourth vertex, and groups cannot merge different disjoint tiles. Given X, independent edge deletion choices are recoverable from Y, giving entropy E[E(X)] h(p); given Y, only its singleton set may be retiled, bounded by the induced edge/square count. Conditional on a deleted edge its even root sees its odd partner and at most d-1 other neighbors, each in another edge deleted with probability p or a square never deleted. Jensen gives the stated entropy lower. The mean-edge estimate's coefficient (41-log 2)/32>5/4 is valid, and the recursion for uniquely dominant dimension is valid. These are one independent companion review, not another original count. In light of the new weighted entropy theorem's limiting edge fraction sqrt(3)-1, A70's deletion lower would also give 2(sqrt(3)-1)/sqrt(e), but (A) now proves the exact larger coefficient.

[SubcubePrecision100.lean](../sims/SubcubePrecision100.lean), blob 0138393894416f71a4f70d1cc637e41fb5a6f171, eight printed declarations PASS under local Lean 4.36.0-rc2 with standard axioms only: dimension rate monotonicity, exact volume/deficiency identity, strict overlap rate and aggregate exponent budget, pressure derivative numerator cancellation, and binary root algebra/gap. The earlier chessboard and coordinates Lean files check integer Jensen, replication, weighted product and actual coordinate intersections. The real entropy, integration and asymptotic arguments are analytic; not a full Lean formalization. Independent reviews of the exact manuscript and its dependencies remain necessary. No extra original count or external peer review is claimed.
