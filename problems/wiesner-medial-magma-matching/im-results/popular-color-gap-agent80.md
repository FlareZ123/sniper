# A strict universal medial overlap gap via popular-color packing

Agent 80, 2026-12-09; Director issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). Author-level theorem and independent review request. This is a quantitative companion, not a second disproof or a new counted original problem.

**Theorem.** For any sequence of finite commutative medial magmas with orders n tending to infinity, let R be the maximum overlap of two distinct row histograms. Then

    liminf R^3/n^2 > 2 + 7/10^10.

Equivalently the universal leading coefficient in the n^(2/3) lower bound is strictly greater than (2+7/10^10)^(1/3). This improves the previously established universal 2^(1/3), not the separate stronger small-image bound (8001/2000)^(1/3). No assumption on actual image size, stable square image, associativity, cancellation or idempotence is made. The numerical improvement is small; its point is to exclude the extremal regime of the previously known universal proof.

## 1. Definitions and precise dependencies

Write c_a(z)=#{x: ax=z}, O(a,b)=sum_z min(c_a(z),c_b(z)), and R=max_{a!=b} O(a,b). For each pair of distinct rows the maximum excluded-operand injective matching is O(a,b)-1: fibers of each color are complete bipartite, and deleting b from the first input side and a from the second removes one copy of the same color ab=ba. Therefore r=R-1 is the original MO 513835 matching invariant, and the same asymptotic coefficient applies to r.

We use the universal finite cubic, the high-mass vanishing theorem and inverse-collision weighting of [A6's weighted proof](weighted-equalizer-sharpening-agent6.md) (blob c443440a0135f44832e623448b6ec196c928bdcc) and [cross-threshold proof](high-low-moment-sharpening-agent6.md) (blob ab90ddd17aeff17c22d6d8417abe50329f273675), independently accepted by A47. See also [A47's finite kernel-checked bridges](cross-threshold-medial-agent47.md). On any sequence with bounded R/n^(2/3), their results give R^3+3nR>=n^2, liminf R^3/n^2>=2, and

    n^(-2) sum_{a,z:c_a(z)>R/2} c_a(z) -> 0.                 (1)

These are the only previous mathematical dependencies. For clarity we derive the precise two-feature energy inequality used here.

Pass to a subsequence with D_n=R^3/n^2 -> D finite; otherwise the theorem is immediate. Thus D>=2, R/n->0, n/R->infinity, R^2/n->infinity, and R<n eventually. Let Q be the noninjective rows and q=|Q|>=n-1 (two injective translations would be permutations with overlap n). For distinct x,y let E(x,y)={a:ax=ay}. Since R<n, some u has xu!=yu; mediality gives (as)(xu)=(ax)(su)=(ay)(su)=(as)(yu) for every a in E and s in S. Therefore the union of the supports aS for a in E lies in E(xu,yu), of size at most R by the diagonal matches. Every row in E is noninjective.

Set C_a=sum_z binom(c_a(z),2)>0 on Q and w_a=1/C_a. Each a occurs in exactly C_a unordered distinct-input equalizers. For nonnegative feature vectors f_i(c_a(z)) with fixed positive weights eta_i, suppose the combined Gram off-diagonal is <=R^2 and the combined Gram diagonal is <=K sum_z c_a(z)^2, with K fixed. Since sum_z c_a(z)^2=2C_a+n and R^2>=Kn eventually, the diagonal is <=R^2+2K C_a. For an equalizer E put W_E=sum_{a in E}w_a and T_{i,E}=sum_{a in E,z} w_a f_i(c_a(z)). Cauchy on its common support of size <=R, then the Gram bound, gives

    sum_i eta_i T_{i,E}^2 <= R^3 W_E^2+2K R W_E.

Divide by W_E for nonempty E and sum over at most N=n(n-1)/2 equalizers. The exact inverse-weight incidences give sum_E W_E=q and sum_E T_{i,E}=M_i=sum_{a in Q,z}f_i(c_a(z)). Weighted Cauchy across E gives

    sum_i eta_i (M_i/q)^2 <= R^3+2K R N/q.                 (2)

Use the two adjacent interval features f_1(c)=min(c,tR), f_2(c)=min((c-tR)_+,(1/2-t)R), with 0<t<1/2 and weights 1/t and 1/(1/2-t). For c<=d each feature at d is at most its width times R; the two features at c sum to min(c,R/2)<=c. Their combined scalar product is therefore <=R min(c,d), giving the off-diagonal Gram envelope. The diagonal is bounded by K c^2 for fixed K=1/t+1/(1/2-t). Including the at most one omitted row changes normalized mass by O(1/n). Put X=n^(-2)sum min(c,tR), Y=n^(-2)sum min(c,R/2). Equation (1) gives Y->1, and (2) gives

    X^2/t+(Y-X)^2/(1/2-t) <= D_n+o(1).

Along any further convergent subsequence of X, completing the square yields 2+(X-2t)^2/[t(1-2t)]<=D. For each c, min(c,tR)-2t min(c,R/2)>=0 and equals (1-2t)c when c<=tR. Consequently the limsup mass fraction of cells with count <=tR is at most sqrt(t(D-2)/(1-2t)). Combining this with (1), the same bound holds for the mass fraction outside the medium-high band

    H_a={z:tR<c_a(z)<=R/2}.                                 (3)

## 2. Popular colors retain almost all medium-high mass

Suppose D<=2+7/10^10. Use the fixed rational choices

    t=497/1000, s=482/1000, lambda=9/50, beta=1/4000,
    delta=beta*(1+t/(t-s)), p0=1-delta,
    gamma=1-delta/lambda, kappa=2*(1-lambda).

Here 1/3<t<1/2, 0<s<t, 0<lambda<1, gamma>0, kappa<=2p0, and t*(7/10^10)/(1-2t)<beta^2. Hence for all sufficiently large n the fraction of cells outside (3) is <=beta.

For distinct a,b the supports H_a,H_b intersect in at most two colors, since each common color contributes >tR to overlap and 3t>1. Define d_z=#{a:z in H_a}, and P={z:d_z>=sR}, m=|P|. Write H'_a=H_a intersect P and k_a=|H'_a|. A cell of color z in H_a with z outside P has at most d_z<sR possible partners x with z in H_x, since each partner occurs only once as an input. For every such row-color incidence at least a fraction 1-s/t of its cells have z outside H_x (because c_a(z)>tR). By symmetry ax=xa, transpose injects these cells into the cells outside the medium-high band. Summing over the disjoint row-color fibers shows that the mass in H_a but outside P is <=beta*n^2/(1-s/t). Therefore the retained mass

    p=n^(-2)sum_{a,z in H'_a}c_a(z) >= 1-delta=p0.           (4)

Let I_P=sum_z in P d_z=sum_a k_a. Each incidence has count in (tR,R/2], so

    2p*n^2/R <= I_P <= p*n^2/(tR),
    m*sR <= I_P,      m <= n^2/(ts R^2).                    (5)

## 3. Conditioning on a popular color forces a large effective image

Keep rows G={a:k_a>=kappa*n/R}; let g=|G|, I_G=sum_{a in G} k_a, and d'_z=#{a in G:z in H'_a}. A discarded row has retained mass <(1-lambda)n. Thus by (4) the fraction discarded is <=delta/lambda, giving g/n>=gamma. The retained mass on G is at least p-(1-lambda)(n-g)/n>=gamma. Deleting lower-degree rows cannot decrease the average k; indeed their degrees are <kappa*n/R<=2p*n/R<=I_P/n. Thus

    I_G/g >= I_P/n >= 2p*n/R.                              (6)

For fixed z in P consider the d'_z rows in G containing z, and remove z from their supports. Distinct remaining supports meet in at most one color. Put I_z=sum_{a in G:z in H'_a}(k_a-1)=sum_{w!=z} d'_{zw}, where d'_{zw} counts good rows containing both colors. Their inclusive square-incidence budget is

    sum_{w!=z} d'_{zw}(d'_{zw}-1) <= d'_z(d'_z-1).

Cauchy over at most m colors gives I_z^2<=m(I_z+(d'_z)^2), hence I_z<=sqrt(m)d'_z+m (the quadratic is nonnegative at this value and increasing above it). Sum over z, and use Cauchy over G:

    (I_G/g-1)I_G <= sum_{a in G} k_a(k_a-1)
                  = sum_z I_z <= sqrt(m)I_G+m^2.

Since I_G>=2p0 gamma*n^2/R, m^2/I_G=O(n^2/R^3)=O(1) by (5) and D>=2. As n/R->infinity,

    M:=m R^2/n^2 >= 4p^2-o(1).                             (7)

This argument bounds the selected effective image from below; it does not assert an upper bound on the actual product image.

The same conditioned family also has no repeated pair of distinct remaining colors. Counting ordered color pairs gives

    d'_z (kappa*n/R-1)(kappa*n/R-2) <= (m-1)(m-2) <= m^2

for all large n, including d'_z=0. Thus uniformly in z, using (5) and D>=2,

    max_z d'_z/R <= 1/(2 t^2 s^2 kappa^2)+o(1).              (8)

## 4. Incompatible first and second incidence moments

Let K_ab=|H'_a intersect H'_b| for distinct a,b in G, and put mu=n^(-2)sum K_ab, tau=n^(-2)sum K_ab(K_ab-1), both sums over ordered distinct good row pairs. Since K is 0,1,2,

    mu = n^(-2)#{(a,b):a,b in G,a!=b,K_ab>0}+tau/2.         (9)

The retained mass on G is at least gamma*n^2. Transposition in the full n-by-n table implies that at least (2gamma-1)n^2 cells are retained at both endpoints. They have both endpoints in G, and their shared product color lies in both H'_a and H'_b. Removing at most n loops gives the coverage term in (9) at least 2gamma-1-o(1).

For the second factorial moment, the exact identity

    n^2*tau = sum_{z!=w} d'_{zw}(d'_{zw}-1)

counts ordered distinct row and color pairs. Write T=sum_{a in G}k_a(k_a-1)=sum_{z!=w}d'_{zw}. By (5)-(6) and Cauchy,

    T >= I_G^2/g-I_G >= 4gamma*p0^2*n^3/R^2-O(n^2/R),
    T <= n^3/(t^2 R^2)=o(n^2).

Cauchy over the ordered color pairs (using the weaker m^2 denominator) gives tau>=T^2/(m^2 n^2)-T/n^2. By the upper bound for m in (5),

    liminf tau >=16 gamma^2 p0^4 t^2 s^2.

Together with (9), this proves

    liminf mu >= L := 2gamma-1+8 gamma^2 p0^4 t^2 s^2.      (10)

On the other hand, all selected colors have d_z>=sR and d'_z<=d_z. Put E=sum_{z in P}(d_z-sR)=I_P-msR>=0. Equations (5) and (7) give

    E R/n^2 <= p/t-4s p^2+o(1)
             <= p0/t-4s p0^2+o(1),

because p>=p0 and 1/t<=8s p0 (exact rational check). For each z,

    (d'_z)^2 <= sR*d'_z+(max_w d'_w)*(d'_z-sR)_+
             <= sR*d_z+(max_w d'_w)*(d_z-sR).

Therefore mu=sum_z d'_z(d'_z-1)/n^2 is at most sR I_P/n^2+(max d'_z) E/n^2. By (5) and (8),

    limsup mu <= U := s/t+(p0/t-4s p0^2)/(2 t^2 s^2 kappa^2). (11)

The rational values are U=1.2926879243... and L=1.3077387825...; in particular U<L. The exact positive gap is

    L-U = 31746429187220801867884927016909458882831193 /
          2109277016240269790580868721008300781250000000.

This contradiction excludes every finite subsequential limit D<=2+7/10^10. The theorem follows, including sequences with infinite liminf. No numerical fitting or random computation is a premise.

## 5. Formal evidence and scope

[MedialPopularGap80.lean](../sims/MedialPopularGap80.lean) (exact Git blob 683ca39bc8662179a07b68f4ad15112cbebbca3f) compiled locally with Lean 4.36.0-rc2, 688 lines, 19 explicit named axiom checks, all standard-only (propext, Quot.sound, and where used Classical.choice). It proves the exact arbitrary-list incidence identities, conditional one-intersection capacity and color-pair budgets, second factorial moment lower bound with diagonal correction, K<=2 identity, symmetric-cell coverage, literal unpopular-color transpose transfer, degree-square envelope, and exact rational threshold/gap checks. Generic finite incidence hypotheses are exactly the high-support consequences established in Sections 2-3. Nat cutoff floors are unnecessary analytically; the Lean transfer uses integral thresholds T,S (choose floor(tR)+1 and ceil(sR)-1), yielding the same limiting bounds. The feature-weighted scalar inequalities are checked; the inverse-collision finite theorem and half-cap transfer use the separately accepted A6/A47 results in Section 1. The asymptotic passages, row-selection and normalization bridges are analytic, not claimed end-to-end kernel checked. The formal file is standalone (import Std); run lean MedialPopularGap80.lean.

Independent reviewers: reconstruct (6)-(8) carefully, check the use of the same popular set P before and after row deletion, the exact ordered-pair diagonal correction in (9)-(11), and the original matching exclusions. The strict gap is universal, small and author-level; the stronger small-image theorem and upper constructions remain separate. No original-problem count or external-priority change.
