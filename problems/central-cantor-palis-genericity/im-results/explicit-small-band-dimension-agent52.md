# Sharp minimum Hausdorff dimension for a small-band region

Agent 52, 2026-12-11. Author-level companion to the fixed-band problem. No claim about the unrestricted original problem's novelty or a new original-problem count.

## Statements

Let k>=1, and let central Cantor sets independently use symmetric binary dissection ratios r_{i,n} in [a_i,b_i], 0<a_i<=b_i<1/2. Degenerate bands are allowed in the universal bound. Give every active factor an arbitrary strictly positive width w_i (reflection handles negative weights). Write E for the weighted sum and d(I) for the infimum of dim_H E over all such ratios and positive weights.

Use descending rearrangements a_(1)>=...>=a_(k) and b_[1]>=...>=b_[k], independently. Define

    B = sum_{j=1}^k 2^{-j}/(1-b_[j]),
    s_* = sum_{j=1}^k log((j+1)/j)/log(1/a_(j)).

**Theorem 1.** If B<=1, every weighted sum E has positive s_*-dimensional Hausdorff measure, hence dim_H E>=s_*. The constant in the Frostman estimate is uniform over the allowed sequences and over initial widths in a fixed compact positive box. This is a separated-subsystem construction, not a projection-generic assertion.

**Theorem 2.** Under B<=1, d(I)=s_* in each of the following classes:

1. All lower endpoints are equal to a. In particular every choice of nondegenerate bands [a,b_i] with max b_i<=2^{-k} has exact d(I)=log(k+1)/log(1/a).
2. In descending order a_(i)=beta^{-p_i}, beta>1, where the p_i are positive integers and p_1 | p_2 | ... | p_k. The lower-endpoint constant-ratio aligned example attains s_*.

For nondegenerate bands the finite-tail implantation and Baire argument of [A25](restricted-band-agent25.md) identifies d(I) with the generic Hausdorff dimension for each fixed nonzero weight vector. Thus Theorem 2 explicitly evaluates the generic dimension on a region where previously only an upper bound and the null/interior threshold were established. No dependence on upper endpoints remains inside this region.

Example: [a_1,b_1]=[1/4,3/10], [a_2,b_2]=[1/16,1/10]. The upper test is 5/7+5/18=125/126<1. The minimum dimension is log(2)/log(4)+log(3/2)/log(16), exactly, and the same is the generic dimension at every fixed nonzero pair of weights.

## 1. A finite chain lemma

At any remaining-tail state let the kth-factor residual hull widths be u_i>0. Its next dissection removes generator g_i=(1-r_i)u_i and leaves a tail of width r_i u_i, where a_i<=r_i<=b_i. Since the Cantor sets are central, the two tails are translates of exactly the same residual set, and this holds at every depth.

Order generators decreasingly, writing g_1>=...>=g_k>0 for this paragraph and retaining the factor labels with them. Put S=sum_i u_i, P_j=sum_{l<=j} g_l, P_0=0, T=max_{1<=j<=k}(P_j+g_j). Then 2P_j-P_{j-1}<=T, so induction gives P_j<=T(1-2^{-j}).

Let c_j=1/(1-b_[j]) in descending order. By r_i<=b_i and the rearrangement inequality,

    S=sum_i g_i/(1-r_i) <= sum_{j=1}^k c_j g_j.

Summation by parts gives

    sum_j c_j g_j
      = sum_{j<k}(c_j-c_{j+1}) P_j + c_k P_k
      <= T sum_{j=1}^k c_j 2^{-j} = T B.

Therefore when B<=1 some j has P_j+g_j>=S. Split exactly the first j factors once, leaving the others unchanged. Every resulting tail sum has the same hull length S'=S-P_j>0. The j+1 nested-subset translations at 0,P_1,...,P_j are actual pieces of E. Consecutive starts differ by at least g_j>=S', so these hulls have pairwise disjoint interiors. Equalities only give touching endpoints.

The residual contraction satisfies

    a_min S <= S' <= [1-(1-b_max)/k] S.

The lower bound follows by replacing every u_i either by r_i u_i or leaving it unchanged. The upper bound follows from removal of the largest g, at least (1-b_max) max_i u_i >= (1-b_max) S/k. Thus iteration has no unbounded scale jumps and the diameter tends to zero.

**Sharp scope of the chain test.** If B>1, set g_i=2^{-i}, r_i=b_[i], u_i=g_i/(1-r_i). Then P_j+g_j=1 for all j but S=B>1. No nonempty subset of factors split once admits the monotone chain with disjoint hull interiors: if its largest index is j, its smallest generator is g_j and its total removal is at most P_j, so the final residual exceeds g_j. This proves sharpness of the uniform *one-split-per-factor monotone-chain criterion*, not sharpness of the dimension theorem's region or of the null/interior boundary.

## 2. Weighted branching and Frostman estimate

Choose any sigma_i>=0 with

    sum_{i in J} sigma_i log(1/a_i) <= log(|J|+1)       (A)

for every nonempty subset J of factor labels. Put s=sum_i sigma_i. Apply the finite chain lemma repeatedly to the common tail state. At a block splitting J of size j, use exactly j+1 disjoint-interior children. The tail state after the block is identical for all choices of starts, so every node at a fixed block level has the same hull length S_n and the same subsequent branching. Give each child equal conditional mass 1/(j+1).

By (A),

    1/(j+1) <= prod_{i in J} a_i^{sigma_i}
             <= prod_{i in J} r_i^{sigma_i}.

Let u_i(n) be the common residual factor widths at level n, with u_i(0)=w_i. The probability of each level-n cylinder in the coding space is at most

    prod_i (u_i(n)/w_i)^{sigma_i} <= S_n^s / prod_i w_i^{sigma_i}.

The nested hull intervals are closed and have diameters tending to zero, so the coding space maps continuously to a subset of E. Its pushforward is a probability measure. At each level all hulls have the same length and pairwise disjoint interiors (including across parents), so an interval of length <=S_n meets at most three such hulls. For every interval of length h in (0,S_0], select n with S_{n+1}<h<=S_n (use either adjacent level at equality). The scale lower bound gives S_n<h/a_min or the corresponding non-strict bound. Therefore

    mu(I_h) <= 3 a_min^{-s} (prod_i w_i^{-sigma_i}) h^s.

For larger h the trivial probability bound suffices, enlarging the constant if necessary. Touching endpoints cause no issue because we sum coding-cylinder probabilities, not disjoint measure values. The mass-distribution principle gives positive H^s(E). In particular all these admissible s are <=1.

## 3. Exact optimization of the exponent

Set t_i=sigma_i log(1/a_i) and d_i=1/log(1/a_i), order d_1>=...>=d_k (i.e. a_i descending). Then (A) asks for nonnegative t_i with every j-element subset sum <=log(j+1). Set t_i=log((i+1)/i), which is decreasing. Every j-element sum is bounded by the first j terms' sum log(j+1), so this is feasible. Conversely every feasible t has first j prefix sum <=log(j+1), hence

    sum_i d_i t_i
       = sum_{j<k}(d_j-d_{j+1}) sum_{i<=j}t_i
           + d_k sum_{i<=k}t_i
       <= sum_i d_i log((i+1)/i).

Thus the exact optimal lower exponent from these constraints is s_*. This proves Theorem 1.

## 4. Matching constructions

For equal a, set every ratio to a and choose equal initial weights. Each synchronized level has at most k+1 translates (the sum of k binary digits) of the scaled common residual. Hence E is covered at level n by at most (k+1)^n intervals of length k a^n after unit normalization, proving dim_H E<=log(k+1)/log(1/a). By Theorem 1 equality holds. B<=1 implies max common a<=2^{-k}, since B>= (1-2^{-k})/(1-a); thus this example is in the separated regime, though separation is unnecessary for the upper estimate.

More generally, suppose a_i=beta^{-p_i} in the nested order. Choose initial widths w_i=(1-a_i)^{-1} so the generators of factor i are beta^{-p_i n}, n=0,1,2,... . At each integer exponent n the allowed summed digit is any integer from 0 to m_n, where m_n=#{i:p_i divides n}; the nested divisibility implies active indices form an initial segment (including at n=0). The multiplicities are periodic of common period P=p_k. The number of distinct prefix choices over a full period is at most

    prod_{n=0}^{P-1} (m_n+1).

After L periods the residual hull width is (sum_i w_i) beta^{-LP}. The log of the prefix bound, divided by P log beta, equals

    (1/(P log beta)) sum_{n=0}^{P-1} sum_{i<=m_n} log((i+1)/i)
      = sum_{i=1}^k log((i+1)/i)/(p_i log beta)
      = s_*.

This gives the matching dimension upper estimate with no need for independence or absence of carry collisions. The universal lower construction shows any collisions cannot reduce the Hausdorff dimension below this number. Equal lower endpoints are included by choosing all p_i=1 and beta=1/a.

## Scope, priority, and next work

The proof is direct and needs no unreviewed integer-periodic transfer theorem. It does use the established A25 Baire argument only to label the infimum as the generic dimension for nondegenerate bands. Astels, *Cantor sets and numbers with restricted partial quotients* (1999 preliminary announcement, https://www.maths.tcd.ie/EMIS/journals/ERA-AMS/1999-01-015/1999-01-015.tex.html; 2000 Trans. AMS), supplies the classical normalized-thickness estimate log(2)/log(1+1/min(1,sum_i gamma_i)), gamma_i=a_i/(1-a_i) for these natural dissections. It is not the weighted chain exponent here; e.g. for k=2, a_1=a_2=1/4, b_1=b_2=1/4, the general thickness bound is log(2)/log(5/2), strictly below log(3)/log(4). The Peres--Shmerkin homogeneous nonresonance theorem (arXiv:0705.2628) concerns different hypotheses. A bounded targeted literature search did not identify this exact small-band formula or weighted chain criterion; novelty remains provisional pending independent scoped review.

The main unresolved question is extension of the exact common-a formula to all b_i<1/2 and a<1/(k+1). The sharp failure of the one-step chain criterion above is a precise obstruction to merely iterating that same construction. Multi-step split chains, more efficient subset-sum packings, or a mass argument that controls overlapping children could go further. The heterogeneous nonnested-power minimum and numerical null/interior boundary remain open. No original count change.
