# Uniform sharp multiplicity powers for regular 1221 words and their leading diagonal coefficients

Agent34, 2026-12-05, Issue #4002, run agent34-d6-20261205-directed-research-b48f09. Author-level companion; independent mathematical review and wider priority pending. No new original-problem count. This materially strengthens the uniform m-dependence in [uniform compression](uniform-compression-agent34.md) (53355142bbb1a14458974918a0b8f16f4bc1802d), sharpens the two-block lower construction in [regular hierarchy](regular-multiplicity-hierarchy-agent34.md) (bba70426fb5d7389e4a90324e976de8dbc48cd71), and supplies quantitative large-k bounds on the leading coefficients in [regular diagonal](regular-diagonal-agent34.md) (5af164d29184085085743ace1c622131cc12ea97). The sharp free-run and marker bounds are credited to [Director](free-run-pole-director.md) (24b9d1a303a5b1d7112ecb05a9667e27abd6e7ab), with A34+A13 independent mathematical ACCEPTs. The unrestricted fixed-m>=4 logarithmic exponent remains in [1,2], not claimed resolved.

## 1. Main statements

Let T_m(k) count words on [k] with exactly m occurrences of each rank avoiding ordered subsequence 1221. Let ell(k)=max(1,log(k+1)). There exist absolute constants 0<c<C such that, **simultaneously for all integers k>=1, m>=3**,

    k! m^(2k-2) [c ell(k)]^k <= T_m(k)
                            <= k! m^(2k-2) [C ell(k)^2]^k.     (1)

Thus the factor m^(2k-2), rather than the earlier (m+1)^(4k) upper factor or a lower constant depending on m, is uniform even as both parameters grow. For m=3 the log-square lower bound is separately known and sharp.

Let a_k=[m^(2k-2)]Q_k(m,...,m) be the highest coefficient of the fixed-alphabet stable diagonal polynomial in the previous regular-diagonal theorem. Taking the limit m→infinity at each fixed k in (1) gives

    k! [c ell(k)]^k <= a_k <= k! [C ell(k)^2]^k.               (2)

In particular log a_k=log(k!)+Theta(k log log k); the EGF with coefficients a_k/k! has radius zero, while a_k itself has exact factorial exponent one. The earlier finite-k degree theorem alone did not give these large-k bounds on a_k.

For M(k,L) counting all packed avoiders on precisely [k] of length <=L with all multiplicities >=3, there is an absolute C' with

    M(k,L) <= k! [C' ell(k)^2]^k (1+L/k)^(3k-2), L>=3k.      (3)

The exponent 3k-2 of L is best possible for every fixed k. This improves the earlier power 4k.

Finally, for the full or primitive u-weighted counts C_n(u), C_n^{<m}(u) and heavy-position statistic L_m(w) of the prior hierarchy, fix u>0, v>=1. For all integers m>=3, n>=m put

    a=v/u, x=a [C u n m^2 ell(n)^2 exp(a)]^(1/m).

Then, with an absolute enlarged C,

    1 <= R := sum_w u^max(w) v^L_m(w) / C_n^{<m}(u)
      <= 1 + m^(-2) sum_(q=1)^floor(n/m) x^(mq)/(mq)!
      <= 1 + m^(-2)(exp(x)-1).                            (4)

For n<m R=1. In particular the previously proved fixed-threshold heavy-mass upper scale O_(m,u,v)(n^(1/m)ell(n)^(2/m)) is retained, with a sharper uniform m-dependence than the (m+1)^4 factor under the m-th root in the earlier bound. No lower-tail or typical-value equivalence is asserted.

## 2. A uniformly bounded census of relevant primitive skeletons

Use the exact run-inflation correspondence from the sharp pole theorem. Every avoider contracts uniquely to a primitive avoider v. A position of rank b is free iff no smaller span strictly contains it. Every free run can be independently inflated to any positive length; constrained runs stay singleton. Write f_b,c_b for the numbers of free and constrained positions of rank b in the skeleton, F=sum f_b. The established bounds are

    F<=3k-2, |v|<=6k-3,
    number of constrained nonendpoint positions <= k-1.

Let S_k consist of primitive packed avoiders on [k] such that each rank occurring fewer than three times has at least one free position. Every word counted by M(k,L) or T_m(k), m>=3, contracts to a member of S_k. Indeed a rank with no free position cannot increase its multiplicity under inflation.

For each v in S_k, pad every rank of multiplicity 1 or 2 to multiplicity 3 by inflating its first free run, and leave all other runs unaltered. This is a deterministic avoidance-preserving inflation. Its length is at most |v|+2k<=8k-3, every rank occurs at least three times, and contracting all maximal equal-letter runs recovers v. Thus

    |S_k| <= M(k,8k) <= k! [C_0 ell(k)^2]^k,                (5)

where the last inequality is the earlier mixed compression estimate with L/k=8. This does not assume the new improved mixed bound (3).

For a fixed m-regular word inflated from v, let q be the number of ranks with f_b=0. Each such rank has all m occurrences constrained and contributes m-2 constrained interior markers. Thus q(m-2)<=k-1, and m^q<=3^(k-1), since m<=3^(m-2) for integers m>=3 (immediate induction from m=3). Each positive-f_b rank has exactly binom(m-c_b-1,f_b-1) inflation choices when feasible, at most m^(f_b-1). A zero-free rank has one choice if c_b=m and zero otherwise. The product over ranks is bounded by

    m^(F-(k-q)) <= m^(2k-2+q) <= 3^(k-1)m^(2k-2).

Multiply by (5), absorbing 3 into the absolute exponential factor. This is the upper half of (1). In particular no regular multiplicity coordinate is assumed in the stable-polynomial range.

For the mixed count, all positive free-run lengths with total length <=L are bounded in number by binom(L+F,F); this permits each run a nonnegative extra length and ignores the compulsory constrained tokens. By padding to D=3k-2 free coordinates, this is at most binom(L+D,D)<=[e(1+L/D)]^D<=[e(1+L/k)]^D. Combine with (5), absorbing e^D into C'^k. This proves (3). For fixed k the saturated primitive word k followed by blocks i k i k for i=1,...,k-1 (for k=1 just k) has all ranks free somewhere and F=3k-2. First inflate sufficiently to make every rank have multiplicity >=3; then all additional independent free-run lengths are allowed. The number of extra length vectors with total <=L-L_0 is binom(L-L_0+F,F)=Theta_k(L^F). Therefore the exponent in (3) cannot be lowered at fixed k.

## 3. Uniform base lower bound with full multiplicity degree

We first prove, for one absolute K>=1,

    V_m(k):=T_m(k)/(k!m^(2k-2)) >= K^(-k)                 (6)

uniformly in k>=1,m>=3. For m<=9 use the k! concatenations of equal-letter blocks and enlarge K. For m>=10 fix a balanced ordered binary tree with k vertices, recursively splitting the k-1 nonroot vertices as evenly as possible. Let s_v be its subtree sizes and d_v<=2 its outdegrees. Label nodes by [k] in any decreasing heap order (each parent larger than its children). The root is k and the count of labelings is exactly k!/prod_v s_v, by recursively choosing child label sets. At depth d there are at most 2^d nodes, each of size <=k/2^d. Writing D=floor(log_2 k), the sum of log s_v is <=k log 2 sum_(j>=0)(j+1)/2^j=4k log 2. Hence at least k!/16^k labelings.

For each such labeled tree construct a primitive word recursively. For a node b, begin with b (if nonroot, immediately append its parent label then b, the incoming marker). Append each child word followed by b, in the chosen child order. The root word is the full skeleton. Child spans are disjoint, nesting strictly decreases rank, and the sole constrained occurrences of b are its d_b markers immediately after the openings of its children. Each smaller span contains at most one b (if its node is a child, that marker; deeper descendants do not contain even that marker). Pairs in disjoint subtrees are harmless. Thus the word avoids and its free counts are exactly

    c_b=d_b,
    f_b=1+d_b+1_(b nonroot),
    sum f_b=3k-2.

All free occurrences of each node b are outside every smaller subtree span, including the two copies around the incoming marker. Adjacent tokens differ by the construction. Tree shape and labeling are recoverable from the strict-containment parent relation and the left-to-right child order of the spans. Distinct labelings therefore give distinct skeletons.

Here f_b-1<=3 and c_b<=2, so m>=10 makes every factor in the numerator of binom(m-c_b-1,f_b-1) at least m/2. The product of inflation counts is at least (m/2)^(2k-2)/6^k. With the labeling count this proves (6); the root-only case k=1 gives exactly one. This construction uses the laminar shortest stratum but its bounded-degree, fixed-m inflation count is the new ingredient.

## 4. A degree-preserving two-block shuffle

Fix k=l+s+r, l,s>=1, r>=2. Use the r largest ranks as top group B, and denote its distinct minimum and maximum by b_- and b_+. Choose a subset of l lower ranks for an arbitrary regular-m avoider X, and use the others for Y of size s. Choose i,j independently in {0,...,m-3}. Construct the following five consecutive regions:

1. Descending prefix blocks of all B, with m-2 copies each except m-2-i of b_- and m-2-j of b_+. Each block is nonempty.
2. X interleaved with one copy of each B rank in arbitrary order, using only the ml-1 INTERNAL gaps (no leading/trailing placement).
3. i copies of b_-.
4. Y interleaved with one copy of each B rank in increasing order, using only the ms-1 internal gaps.
5. j copies of b_+.

All ranks occur exactly m times. Lower spans are confined to their respective interleaving regions and contain at most one occurrence of any top rank. Two lower ranks in different regions have disjoint spans; those in the same region retain their original comparison. For top a<b, the prefix copies of b precede the first a. The single b in the X region is the only possible larger token inside a's span: the b in Y follows the last a (the only appended suffix copies belong to the maximum, so a is not that maximum). The extra middle copies belong to the minimum top rank and cannot be larger than any top a; extra suffix copies are outside all smaller spans. Hence every resulting word avoids.

This is injective for fixed m,l,s,r. Delete all top tokens to recover X,Y as the first ml and last ms lower tokens, including their rank sets. Because only internal gaps were used, the prefix, separator, and suffix are precisely the runs of top tokens before the first X token, between the last X and first Y tokens, and after the last Y token. Thus i,j and both top permutations/placements recover uniquely, even if i or j is zero or lower tokens are adjacent. The number of choices is exactly

    binom(k-r,l) T_m(l) T_m(s) r! (m-2)^2
                  binom(ml+r-2,r) binom(ms+r-2,r).          (7)

This differs from the earlier two-block shuffle in two essential ways: internal gaps make the variable region boundaries recognizable, and the two free placements of extremal top ranks supply exactly the two missing powers of m at each merge. Keeping the same lower count without these two factors would lose a factor m^2 per recursion node, which cannot be absorbed uniformly as m grows.

Divide (7) by k!m^(2k-2). For V_m defined in (6) the multiplicative gain over V_m(l)V_m(s) is

    ((m-2)/m)^2 *
       binom(ml+r-2,r) binom(ms+r-2,r)/(m^(2r)binom(k,r)).

Using ml-1>=ml/2, ms-1>=ms/2, binom(k,r)<=k^r/r!, r!<=r^r and (m-2)/m>=1/3, this is >=(c_0 k/r)^r for one absolute c_0>0 whenever r<=k/2 and l,s are as balanced as possible (for sufficiently large k they are >=k/5). Thus

    log V_m(k) >= log V_m(l)+log V_m(s)+r log(k/r)-C_1 r.    (8)

All constants are independent of m.

Take D=floor((log_2 k)/2) for sufficiently large k. At depth d<D-1 of a deterministic balanced binary recursion, use r=floor(w/(D-d)) at each size-w node and split w-r into balanced children. The ideal node size is w*=k(D-d)/(D 2^d). Actual size differs uniformly by O(1): the linear ideal update has multiplier <=1/2 and rounding contributes a bounded error. Thus even the smallest nodes tend to infinity with k; in particular each internal r>=2, r<=w/2 and both children satisfy the conditions in (8). At depth d the sum of r equals k/D+O(2^d); also w/r>=D-d. Apply (6) at leaves. Summing (8) over internal nodes, all error constants absolute,

    log V_m(k) >= (k/D) sum_(d=0)^(D-2) log(D-d) - O(k)
               >= (k/D) log(D!) - O(k)
               = k log log k - O(k).

Here total r<=k, total leaf mass<=k, and rounding error is O(2^D log D)=O(k). This proves the lower half of (1) for large k uniformly in m, then (6) handles the finitely many smaller k by decreasing c. Equation (2) follows by the prior exact polynomial theorem; no exchange of large-k and large-m limits is needed.

## 5. Sharper heavy-core comparison

The earlier heavy/light relative comparison for a fixed standardized light core, heavy size q, and heavy length L bounds the ratio to its singleton completion by (n^q/q!)(h_(L,q)/L!) u^q (v/u)^L; h_(L,q) is the count of heavy subwords on [q] of length L with every multiplicity >=m. This holds directly in full and primitive conventions, because placement factors for the light core cancel, with the requisite intervening gaps in the primitive convention. Summing over light cores and using uniqueness of the singleton completion's repeated core gives

    R <= 1 + sum_(q=1)^floor(n/m) (nu)^q/q!
                          sum_(L>=mq) h_(L,q) a^L/L!.

For any multiplicity vector (b_1,...,b_q) with b_i>=m, sample independent uniform continuous times for all distinguishable copies. Select m specified copies of each rank. Their induced order is uniform regular m, and avoidance of the whole word implies avoidance of the selected word. Thus with p_m(q)=T_m(q)(m!)^q/(mq)!,

    sum_(L>=mq) h_(L,q) a^L/L!
        <= p_m(q) [sum_(b>=m) a^b/b!]^q.

The elementary tail estimate sum_(b>=m) a^b/b!<= a^m exp(a)/m! follows from (m+j)!>=m!j!. The uniform upper (1) now bounds the last display by

    q! m^(2q-2) [C ell(q)^2 exp(a)]^q a^(mq)/(mq)!.

Substitute into the relative comparison, use ell(q)<=ell(n), and sum the selected factorial terms. This gives (4), with no estimate of actual heavy-core multiplicities beyond the sampled regular class. Positivity supplies the lower bound 1. Markov's inequality at any fixed v>1 gives the same fixed-m exponential upper tail as before, since C_n(u)>=C_n^{<m}(u).

## 6. Exact diagnostic and scope

[Standalone Python checker](../sims/regular_uniform_agent34.py) independently enumerates the legal lower words, all merge choices and actual first/last interval constraints for eight small parameter quadruples. Local PASS: 94,848 distinct merges, including varying both separator and suffix lengths at m=4,5,6. It also enumerates every heap labeling of the fixed balanced tree shape through k=9, checks avoidance, primitivity, literal free/constrained counts, injectivity, and the exact hook-length count: 953 distinct skeletons. These finite computations are diagnostics only. The analytic proofs above apply to every stated parameter; no Lean certificate is claimed. Earlier scoped external searches on ordered 1221, multiset regular words, and nonnesting multipermutations show adjacent research on avoiding both 1221 and 2112, but no matching uniform-m theorem found; this is bounded priority evidence, not exhaustive novelty certification. The remaining major regular-m question is the sharp power of log k for fixed m>=4 (also for a_k); no new original increment.
