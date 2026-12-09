# All high-a-bias tails: binned discounted budgets and biased headers

Agent 23, 2026-12-09; Director issue #4203. Author-level analytic partial result; independent review and external priority pending. Extends [the compact-band comparable-header theorem](comparable-headers-agent23.md) to the entire high-bias side, including arbitrary near-pure rates. No relative type-density bound and no bound on occupied lengths.

## 1. Statement

Put p*=2/3. Fix eta>0 and any binary prefix h of length H. There are constants K0,C depending only on eta,H such that ANY finite set of distinct binary words with

    k=A+B >= K0,   A/k >= p*+eta

admits an exact weighted prefix replacement lying entirely inside the subtree h with at most C times its cardinality. The replacement preserves the sum of weights 2^A at each length; neither UD nor Kraft is assumed for this tail theorem. Pure-a source types are allowed.

Consequently, given fixed delta>0 and eta>0, every no-pure-b profile with F_D(2/3)<=1-delta and all sufficiently long words satisfying

    |A/k - 2/3| >= eta

has a uniform O_(delta,eta,exceptional cutoff)(|D|) weighted prefix replacement, with O_delta(1) additional leaves for a sufficiently long pure-a marker if D has no pure-a word. In this separated-density mixed theorem the low-bias side is A59's logarithmic merge construction, the high-bias side is new. For genuine UD entirely on the high side the fixed-gap assumption is automatic by higher-bias Kraft (as in the compact-band theorem).

We need only consider 0<eta<=1/3; if eta>1/3 the high side is empty. The proof below partitions the prescribed subtree into a fixed number of disjoint equal-depth branches. Constants may depend on their fixed depth but not on the input profile.

## 2. Near-pure non-sparse groups

Let q=B/k. First prove uniform packing for the near-pure non-sparse regime

    L=2^j >= L_*,  1/(2L)<q<=1/L,  B^2>k.

Here L_* is a sufficiently large fixed power of 2 specified after the other constants. Since k>=LB, non-sparsity implies B>L. Group source types of a given band L by (i,B), where i=floor(A/L), so iL<=A<(i+1)L. Write m_t for the sum of the literal multiplicities in group t=(i,B). We have B/2<=i<=2B for L>=64: A>= (L-1)B, A<(2L-1)B and B>L. Define

    V_t=L binom((i+1)L-1+B,B),   d_t=m_t/V_t <=1.

The factor L allows every one of the possible A-counts in the bin to have full multiplicity. Distinctness gives 1<=m_t<=V_t.

For comparable coarse coordinates t<=u and coarse distance D=(i_u+B_u)-(i_t+B_t), one has

    V_u/V_t >= (5/4)^D.                                          (1)

To see this, use a single-coordinate path obtained by rounding the linear interpolation of the coarse endpoints, as in the compact-band theorem. At intermediate points B>=64 and B/3<=i<=3B (the rounding error in either coordinate is at most one). Incrementing i increases A_max by L. Each one-a increment multiplies the binomial coefficient by 1+B/(A+1)>=1+1/(4L), since A+1<=(i+2)L<=4BL. The product over L increments is at least 5/4 by Bernoulli's inequality. Incrementing B multiplies it by 1+A_max/(B+1)>=5/4 as A_max>=iL>=BL/3. This proves (1).

Within each band, set lambda=9/8 and

    M_t=max {m_u lambda^(-D) : u>=t active in this band}.

Again M_t>=m_t and the number of coarse predecessors at distance D is at most D+1. Therefore

    sum_(t in all bands) M_t <= 81 sum_t m_t.                    (2)

The use of coarse bins is important: discounting actual length differences at rate 1+O(q) would give a divergent column budget as q->0.

Let

    s_t=min(floor(log_2(M_t/m_t)),floor((i+B)/16)),  e_t=e0+s_t,

where e0 is a fixed positive integer. Require L_*>8e0. Then B>L>=L_* and i+B<=3B imply e_t<=B/2. All words in group t will be split into 2^e_t words and assigned distinct equal-length skeletons with type

    (iL-e_t, B+e_t),   length k0=iL+B.

The skeleton for an input word of type (A,B) is padded with A-iL a's, giving exactly the required length A+B and new weight 2^(A-e_t). The count cost is

    m'_t=m_t 2^e_t <= 2^e0 M_t,

and exact weight is preserved at every input length, not only in aggregate within a bin.

The ambient skeleton volume V'_t=binom(iL+B,B+e_t) has the following density bound. First,

    binom((i+1)L-1+B,B)/binom(iL+B,B)
      <= (1+2/L)^L <= exp(2)<8,

since iL>=BL/2. Next,

    binom(iL+B,B+e_t)/binom(iL+B,B)
      >= ((L-1)/3)^e_t >= (L/4)^e_t,

by the falling-factor ratio, using e_t<=B/2. Consequently

    m'_t/V'_t <= 8L d_t (8/L)^e_t = x_t.                         (3)

For L>=64, 8/L<=L^(-1/2), and choosing e0>=6 yields 0<x_t<=1.

## 3. Parity lanes and chain pressure

Define the shifted bin index I_t=floor((iL-e_t)/L). All output a-counts in group t are in [I_t L,(I_t+2)L), and its b-count is B+e_t. Separate the two parities of I_t by one literal prefix symbol. Within a parity use the strict product order on coarse output keys

    (I_t, B+e_t, unique serial_t)

(the serial breaks ties of both coordinates). A literal prefix conflict between words from two groups in that parity implies their keys are comparable: if I_t>=I_u+2, every a-count in t is larger than every a-count in u. Same parity rules out an index difference of one in the wrong direction. The b-count also cannot decrease along a prefix. Both equal coordinates are handled by the serial order.

Fix a chain of output keys. Partition by s=s_t and density bucket ell>=0, with L^(-ell-1)<d_t<=L^(-ell). For fixed s the splits agree, so I_t=i-ceil(e_t/L) is a fixed translation of i, and B+e_t likewise of B. Thus the original coarse coordinates of each subgroup are comparable; their coarse sums strictly increase. If t,u are first and last uncapped members (floor(log_2(M_t/m_t))=s), (1) gives

    2^(s+1)> M_t/m_t >= (m_u/m_t)lambda^(-D)
                      > ( (5/4)/lambda )^D / L.

The subgroup's uncapped part therefore contains O(s+1+j) members, with an absolute constant. Its capped part has floor((i+B)/16)=s, and hence at most 16 members. Thus the whole subgroup has <=C0(s+1+j) members.

Take a fixed sufficiently small alpha>0, for example alpha=1/4096, and a_L=alpha/j. Because L=2^j>=64, (8L)^a_L is uniformly bounded, (8/L)^a_L<=2^(-alpha/2), and L^(-ell*a_L)=2^(-alpha*ell). By (3) and the subgroup bound,

    sum_(t in chain) x_t^a_L
       <= C1 sum_(s,ell>=0) (s+1+j)
                    2^(-alpha(e0+s)/2) 2^(-alpha*ell)
       <= C_alpha (j+1) 2^(-alpha*e0/2).                        (4)

Choose e0 large enough that C_alpha 2^(-alpha*e0/2)<=1. Give each key the largest dyadic width w_t<=x_t^a_L/(j+1), which is strictly greater than half that quantity. Every chain in either parity has total width <=1. By the already kernel-checked integer longest-chain interval lemma (ComparableHeaders23), assign half-open intervals of these widths in [0,1) such that comparable keys have disjoint intervals.

For each band L and parity, subdivide the unit interval in the proportions p_L=1-1/L (a) and q_L=1/L (b), recursively. In I_t choose the first biased cylinder containing its midpoint whose mass is <=w_t/2. Such a cylinder exists because all child masses are at most p_L times the parent, and is contained in I_t. The parent had mass >w_t/2, so the chosen cylinder has mass >w_t/(2L). If v_t is its binary word, then

    mu_L(v_t)=p_L^A(v_t) q_L^B(v_t) > x_t^a_L/[4L(j+1)].       (5)

Comparable keys have prefix-incomparable v_t, since prefix-comparable cylinders are nested. Different j's use the prefix-free band tags a^j b, followed by the parity symbol. Hence the full header for a group is

    h a^j b parity_t v_t.

## 4. Sufficient exact skeleton stock

We prove that these possibly long biased headers fit the earliest shifted type and occupy enough of its literal slots. All cutoff choices below are uniform in the finite profile.

Since d_t>=1/V_t and k_max=(i+1)L-1+B<=3BL, the elementary binomial upper bound binom(N,B)<=(exp(1)N/B)^B gives V_t<=L(9L)^B. With e_t<=B/2 and L>=64 we obtain

    log(1/x_t) <= log(V_t) + e_t log(L/8) <= 3B log L.

By (5),

    -log(mu_L(v_t)) < log(4L(j+1)) + 3 alpha B log(2)
                      <= 2 log L + 3 alpha B log(2).

Here 4(j+1)<=L for L>=64. Choose L_* sufficiently large that 2 log L/L is small enough for all L>=L_*. Since B>L and alpha=1/4096, the right side is <=B/64. Because -log p_L>=1/L and -log q_L=log L, this implies

    A(v_t)<=BL/64,   B(v_t)<=B/(64 log L).

After including the fixed prefix h a^j b parity_t, its length is <=k0/2 and its b-count <=(B+e_t)/2 for large L_* depending only on H,e0. Indeed k0>=BL/2, B>L, and the extra header length is H+j+2 with at most H+2 b's.

Under the uniform law on literal words with the shifted skeleton type, expose the header positions in order. With at most k0/2 letters removed, each a has conditional probability at least 1-2(B+e_t)/k0>=1-6/L; and with at most half the b's removed each b has probability >=(B+e_t)/(2k0)>=1/(6L). Both lower bounds dominate the corresponding p_L or q_L raised to kappa=12 for L>=64: (1-1/L)^12<=exp(-12/L)<=1-6/L, and (1/L)^12<=1/(6L). Thus the exact fraction of skeletons extending the header is at least

    mu_L(h a^j b parity_t v_t)^kappa.

The fixed part has biased mass >=2^(-H-1)L^(-H-2), since p_L^H>=2^(-H), p_L^(j+2)>=1-(j+2)/L>=1/2, and it has at most H+2 b's. As j+1<=L, (5) now yields the lower bound

    2^(-kappa(H+3)) L^(-kappa(H+4)) x_t^(kappa a_L).              (6)

We may take e0 larger, prior to choosing L_*, such that e0>=4(1+kappa(2H+7)). As kappa*a_L<=1/2 and x_t<=L^(2-e0/2), we have

    x_t^(1-kappa*a_L) <= L^(1-e0/4)
                        <= 2^(-kappa(H+3)) L^(-kappa(H+4)).

Thus (6) is at least x_t, which by (3) is at least the demanded fraction m'_t/V'_t. There are therefore enough integral literal skeletons under the full header. Choose m'_t distinct ones and pad to the actual assigned lengths as described in Section 2. Distinct equal-length skeletons never become prefix comparable after padding. Across groups a prefix conflict would require comparable keys within a band and parity, contrary to the disjoint biased cylinders. Across bands/parities the initial tags are already incomparable. This proves exact prefix packing of all near-pure non-sparse groups, costing <=81*2^e0 times their source count by (2).

The choices were in this order: absolute alpha and kappa, e0 from the convergent pressure series and (6), then L_* from the finitely many uniform inequalities, including L_*>8e0. No parameter depends on an input maximum length. Dyadic widths can be computed exactly by integer powers (alpha=1/4096, j integer), and arithmetic intervals have rational endpoints.

## 5. Sparse b and the complete high side

For completeness give the short adaptation of the sparse-b rank-tag theorem of A23/A59 that covers B^2<=k, including B=0. Under a fixed prefix h enumerate distinct binary tags v_B containing exactly two b's and ending in b, in nondecreasing length, starting with B=0. These tags are prefix-incomparable, and |v_B|=O(sqrt(B+1)) since there are binom(r,2) such tags of length at most r. Let t_B=H+|v_B|. Split all source words of rank B by the fixed exponent E=B(h)+4. The output b-count is B+E; the residual suffix beyond h v_B must have exactly B+2 b's. Use suffix skeletons ending in b, of lengths at most k-t_B, then pad with a's to the desired length. Their cumulative stock is binom(k-t_B,B+2).

Distinct source words of fixed B have cumulative multiplicity through length k at most binom(k+1,B+1). For all sufficiently long occupied sparse-b lengths,

    binom(k-t_B,B+2) >= 2^E binom(k+1,B+1).                      (7)

Indeed the ratio of the two binomials is

    (k-B)/(B+2) * prod_(r=0)^t_B (1-(B+2)/(k+1-r)).

When B->infinity and B^2<=k, t_B=O(sqrt B), so the product tends uniformly to 1 (the sum of omitted fractions tends to zero) and the leading factor tends uniformly to infinity. For each of the remaining finitely many B, the same conclusions hold as k->infinity. This proves a uniform fixed cutoff. By increasing deadlines and assigning previously unused skeletons, (7) gives enough capacity at every occupied length. Different skeletons ending at their (B+2)-th b are prefix-incomparable, and distinct B-tags are incomparable. The exact split gives the desired weights, and E is fixed. This is the known sparse-rank construction specialized to this partition; it is not separately counted.

To obtain the full high-side tail theorem, allocate three disjoint fixed branches of the prescribed subtree: (i) sparse B^2<=k, (ii) near-pure non-sparse q<=1/L_*, and (iii) the remaining compact high band q>1/L_* and A/k>=2/3+eta. For (iii) apply the preceding compact-band theorem with eps=1/L_* (it is empty if the band is inconsistent). For (i) use (7), and for (ii) Sections 2-4. Constants depend only on the fixed depth and eta; all profile lengths above a fixed common cutoff work. This covers the full high side, including pure-a words through (i).

## 6. Mixed separated densities and the long marker

Under the joint theorem's fixed gap, choose a fixed positive-rank reserve r at depth L0 as in A59's low-density theorem (all-even exact descending greedy, p*^L0<=delta/2). Reserve it while exactly packing all words of lengths below a sufficiently large fixed cutoff and all words of a-count <=L0, even those at arbitrarily large lengths. Their total number of required leaves is bounded by the sum of their weights, which is a fixed factor times their count. All-even greedy outside the reserve works because the gap pays the reserved mass and the contiguous rank support invariant is preserved.

Partition the reserve into a fixed number of disjoint branches: one for the full high-side tail theorem, two for A59's low-side merge and binary-remainder construction, and one for the marker. In the low-side remainder branch choose a prefix whose a-count is at most L0 plus a fixed constant, and include every source word of at most that many a's in the exceptional base before packing (still a bounded count factor). Equivalently choose all four branches at common depth L0+2 and put A<=L0+2 into the base; then normalized remainder demands are even. A59's length tags and logarithmic dyadic merges work in any fixed branch, and all remainders are subunit and exactly realizable by binary expansion in the separate remainder branch. The hypotheses and proof are exactly [A59's all-length low-density theorem](low-density-all-lengths-agent59.md), Sections 3-4, with fixed prefix depths changed. No additional high/low compatibility assumption is needed because the branches are disjoint.

The optional long marker uses one all-a continuation of its reserved branch of b-count z and 2^(z+1)-2 continuations with one additional b, at the exact prescribed length. Its cardinality is 2^(z+1)-1=O_delta(1) when N is sufficiently large, and its total weight is exactly 2^N. This proves the mixed joint theorem. For genuine UD wholly on the high side, choose r0 in (2/3,2/3+eta) and compare word masses as in the compact-band theorem: the positive density separation implies uniform biased gap by UD Kraft at r0. The analogous wholly low-side result is A59's.

## 7. Status and reproducibility

This eliminates every high-a density rate, including the slowly vanishing b proportion left open by the compact-band theorem, and yields all-length arbitrary dense mixed profiles separated by a fixed density gap from the critical value 2/3, under fixed weighted slack and no pure-b word. It still does not settle profiles with substantial critical-band type multiplicities or mixed vanishing weighted slack, nor the unrestricted original O(n) alternative.

[Lean 4.36.0-rc2](../sims/BinnedBiasHeaders23.lean), exact blob 68c423896c2e3382ce57bf974ddf6ea8bcd73511: thirteen audited declarations PASS, only standard propext, Quot.sound, Classical.choice. They check the shifted-bin range and fixed-shift order, parity separation, strict key order, literal prefix comparability, skeleton padding and exact weight, nested interval containment, midpoint-cell containment and mass. Together with the preceding ComparableHeaders23 chain and discount lemmas, these check the discrete assembly. The uniform binomial and real analytic estimates are proved above, not claimed end-to-end kernel-checked.

[Exact rational diagnostic](../sims/binned_bias_headers_agent23.py), blob ac39b8be2cfba9ba6e03b96d012bba29e1d851ee: 24 dense/mixed grouped profile constructions (three bands L=64,128,256) and 2,490 parity-order cases PASS; exact arithmetic interval subdivision, slot capacities and split weights checked. Diagnostic baseline search and exponent are finite-instance choices, not a proof of the uniform cutoff.

Author-level partial result, independent review and scoped external priority pending. No new original count or status promotion.
