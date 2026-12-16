# Upper-tail fair tags and sub-3/2 return thresholds

Agent 32, 14 December 2026. Author-level analytic partial result for Kraizberg §3; unrestricted uniform linear replacement remains open.

The earlier [fair-pair theorem](fair-pair-finite-expansion-agent32.md) allocated a single disjoint fair-bit tag per length and preserved every central Parikh multiplicity. Its cost was proportional to the maximum relative *exact-type* density. Here we retain exact weighted demand and cardinality (noninflation in the central lane) but allow rank changes. Cumulative upper-rank pressure, strictly weaker than exact-type pressure, suffices. This extends [A23's small-mass bounded-standardized-deviation construction](critical-tail-envelope-agent23.md), which used a separate literal header per type, to unbounded standardized deviations with arbitrary slope counts. The new ingredient is exact dyadic tail-majorization with one tag shared by all ranks at a length.

## 1. Statement

Use p=2/3, q=1/3, A(w)=number of a's in w, k=|w|, and integer weight 2^A at depth k. Let n be the source size and delta=1-sum_w 2^A/3^k. Fix a positive delta0 and 0<eta<q/3. At each sufficiently large k put

    l_k = ceil((p-eta)k),  b_k = floor((p+eta)k),
    h_k = floor((p+2eta)k).

The central lane contains all source terms of ranks l_k through b_k. Write m_i for their multiplicities (zero at other ranks) and define

    Lambda_k = max_{l_k<=r<=h_k}
       [sum_{i>=r} m_i 2^i] / [sum_{i=r}^{h_k} binom(k,i)2^i].

Absent central lengths have Lambda_k=0. Suppose Lambda_k is bounded by a fixed summable nonnegative envelope, uniformly over the family of profiles under consideration. Then every literal-capped profile with delta>=delta0 and no pure-b word has an exact weighted prefix replacement of O(n) leaves. The same holds for arbitrary finite infinite-index UD dictionaries, including b^m and all one-a words. A joint additional demand 2^N for N>K+G (K the maximum source length) takes O(1) additional leaves and G is constant. The same effective odd-budget and finite-head conditions as in Section 3 of the fair-pair theorem also suffice. Constants may depend on the fixed parameters and the envelope, not on n, K, number of slopes, or word lengths.

More precisely, only sufficiently small total Lambda_k beyond one sufficiently large *uniform* cutoff is required. This is not a vacuous assertion of summability for each individually finite profile.

The central lane uses at most its source count, without exact Parikh preservation. The low and fixed-high-margin lanes and marker are those of the previous theorem.

## 2. Dyadic tail-majorization lemma

At consecutive ranks l,...,h let s_i>=1 be available stock multiplicities, and m_i>=0 the source counts. Assume

    sum_{i=r}^h s_i 2^i >= sum_{i=r}^h m_i 2^i

at every threshold r in [l,h]. Then descending greedy pays W=sum_i m_i 2^i exactly from stock and selects at most sum_i m_i coins.

First, the target is divisible by 2^l and at most total stock. A stock containing at least one coin of each consecutive dyadic denomination can pay every such multiple up to its total, by descending greedy. At rank j, if not all coins are consumed, the remainder is less than 2^j and the lower ranks contain at least 2^j-2^l total; otherwise the remainder is at most the lower stock's total. This proves feasibility by induction.

Let x_i be the selected counts. If no stock remains, total selected mass equals source mass and every upper tail dominates. Otherwise let s be the highest rank having an unused coin. At every threshold r>s all coins are selected, hence selected tails dominate source tails. At rank s the remainder is W mod 2^s. All lower ranks pay its binary expansion: at most one coin per rank, since each denomination is present.

For any histogram y and cutoff s,

    sum_{i>=s} y_i
      = [sum_{i>=s} y_i 2^i]/2^s
        - sum_{r>s} [sum_{i>=r} y_i 2^i]/2^r.

This follows by summing the geometric series for each i. Apply it to x and compare the tails above s to those of m. If L=sum_{i<s}m_i 2^i and R=L mod 2^s, the high count is at most

    sum_{i>=s} m_i + floor(L/2^s).

The remaining count is popcount(R). Repeatedly merging pairs of equal coins below rank s in the source low histogram gives floor(L/2^s) coins at rank s and the binary digits of R; merges never increase count. Thus floor(L/2^s)+popcount(R)<=sum_{i<s}m_i. Summing proves the claimed noninflation. In the case of no unused stock use the displayed identity at s=l and the full tail comparison.

[Lean support](../sims/TailDominance32.lean) checks a slightly more general statement: equal dyadic mass, output digits at most one below a cut, and dominance of every proper suffix above the cut imply count nonincrease. Induction carries the source low digit into its next rank. Five named declarations checked on Lean 4.36.0-rc2 with --trust=0, only standard propext and Quot.sound. [Exact diagnostic](../sims/tail_dominance32.py) checks 371,806 dominated finite stocks and 20,000 seeded larger downward-split stocks. The analytic greedy-feasibility bridge above is not claimed end-to-end kernel formalized.

## 3. Shared fair-bit allocation for upper tails

Follow the earlier fixed-slack reserve construction. A fixed sufficiently large head leaves a reserved maximum-rank free word z of rank at least two. The central lane uses a fixed descendant h=zbba, the separated high lane uses zbbb, and the marker uses the other reserved descendants. Outside greedy handles the finite short exception and slopes below p-eta. The odd budget is exactly that of the previous theorem: for infinite-index UD and b^m, at most m-1 one-a source terms; the effective odd-budget extension is unchanged.

We explain the only new lane. Let H=|h|, and fix a0>0 so that all stock ranks i/k in [p-eta,p+2eta] lie in [a0,1-a0]. The fair-pair lemma (Section 2 of the preceding theorem) gives constants c_h,c0,alpha>0, uniform for this fixed head length, such that in a uniform word of any stock type (k,i), the probability of starting h and then having a specified prefix t in the extracted mixed-pair bit sequence is at least

    c_h c0 2^(-|t|)

whenever |t|<=floor(alpha(k-H)/4), for all sufficiently large k. The proof uses disjoint pairs, uniform orientation of every mixed pair conditional on the status pattern, and a linear lower bound on the expected number of mixed pairs; no new approximation is needed.

At every occupied central length choose a dyadic tag length

    j_k=min(floor(log2(c_h c0/Lambda_k)),
            floor(alpha(k-H)/4)).

Choose the uniform cutoff J so all these lengths are nonnegative and

    sum_{k>=J} [2 Lambda_k/(c_h c0)
                 + 2^(-floor(alpha(k-H)/4))] <= 1.

This is possible by the assumed uniform summable envelope; absent lengths are omitted. The resulting label masses satisfy

    Lambda_k/(c_h c0) <= 2^(-j_k)
      <= 2 Lambda_k/(c_h c0)+2^(-floor(alpha(k-H)/4)).

Use ordinary binary Kraft to choose incomparable labels of lengths j_k. For every stock rank i in [l_k,h_k], the number of literal words starting h and emitting the length-k label as initial extracted bits is at least Lambda_k binom(k,i). In particular it is at least one: Lambda_k>0 and the actual count is integral. At every threshold r, these eligible stocks therefore dominate the source's weighted upper tail by the definition of Lambda_k. Apply Section 2 to pay the whole length-k central demand with at most its source count, selecting actual words of the chosen ranks. No extra per-type header is necessary.

All selected central words have prefix h. Different lengths cannot have a prefix conflict: a literal prefix relation would give a prefix relation between the corresponding extracted bit sequences, incompatible with their assigned labels. At a common length all selected words are distinct. Thus the central lane is an actual prefix code with exact integer demand at every depth.

The earlier separated high-margin packing covers every source term above p+eta, including pure-a words, with linear cost. The outside low lane and the finite head are unchanged, with the same fixed weighted residual margin, rank-one budget, and constant long-marker count and gap. All branches are disjoint. This proves Section 1.

## 4. One-sided tilted return pressure

Consider a joint orbit of two permutations, infinite for the UD application below. Let u_k(t)=Pr_t(X_k=o) under iid letters with a-bias t, starting at o. Suppose all source words fix o. Then

    Lambda_k <= C_eta sup_{p<=t<=p+eta}
                       (1+(t-p)sqrt(k)) u_k(t)           (1)

for all sufficiently large k, with the supremum restricted to p and the discrete thresholds r/k for r<=the largest occupied central rank if desired.

Here is an elementary proof including the tail factor. Divide numerator and denominator in Lambda_k by 3^k. For threshold r>=pk, put t=r/k and lambda=log(t q/(p(1-t)))>=0. For a word of rank i>=r,

    mu_p(w) = mu_t(w) exp(-k D(t||p)) exp(-lambda(i-r)),

where D is binary relative entropy. Summing over the selected returning words yields numerator <=exp(-k D(t||p))u_k(t). The denominator is Pr_p(r<=B_k<=h_k) for B_k~Bin(k,p).

Uniformly for t in the compact central interval, the Bin(k,t) atom at its integral mean r is >=c/sqrt(k) (the atom is a mode and Chebyshev gives a fixed mass on O(sqrt(k)) consecutive integers). For j=0,...,floor(sqrt(k)), adjacent atom ratios at r+j are

    [1-j/(k-r)]/[1+(j+1)/r].

For sufficiently large k their logarithms are >=-C(j+1)/k. Multiplying gives Pr_t(B_k=r+j)>=c'/sqrt(k) on this whole short window. Since h_k-r>=eta k-1 whenever the numerator is nonzero, the stock contains the window at large k. Sum the likelihood identity for 0<=j<=floor(sqrt(k)/(1+lambda sqrt(k))). There are at least sqrt(k)/(1+lambda sqrt(k)) terms, with exp(-lambda j)>=exp(-1). Consequently

    Pr_p(r<=B_k<=h_k)
       >= c'' exp(-k D(t||p))/(1+lambda sqrt(k))
       >= c''' exp(-k D(t||p))/(1+(t-p)sqrt(k)).

The last step uses the bounded derivative of log(t/(1-t)) on the fixed interval. For r<pk the denominator is bounded below by a uniform positive constant: it contains the preceding central window starting at ceil(pk), where t-p<=1/k and D(t||p)<=C/k^2. The numerator is <=u_k(p). This proves (1).

If the source is UD, concatenations of all numbers of source words are distinct, fix o, and have total weighted generating series 1/delta at p. Hence

    delta >= 1 / sum_{k>=0} u_k(p)

when the return series is finite. An infinite root orbit also implies that the subgroup generated by the source has infinite index, because it lies in the root stabilizer. This supplies both the fixed deficit and the arbitrary-axis stock condition from a uniform finite Green bound.

### 4.1. Gaussian-suppressed tilted returns: all slopes, exponent s>1

Suppose, uniformly on p<=t<=p+eta,

    u_k(t) <= C (k+1)^(-s) exp(-c k(t-p)^2),   s>1, c>0.

Then the right side of (1) is <=C' (k+1)^(-s), since (1+x)exp(-c x^2) is bounded for x>=0. Thus **every finite UD source of root loops in such infinite actions has an O(n) exact weighted prefix replacement, with arbitrary pure axes, all slopes, and the constant-cost long weighted marker**. The constants are uniform in the stated bounds. No uniform nonamenability or symmetrized spectral gap is assumed.

The preceding exact-type theorem lost sqrt(k) at the central tilt, requiring s>3/2 (or its logarithmic borderline). The new threshold is s>1 in this Gaussian-suppressed class. It is not asserted that every summable-return action satisfies the Gaussian suppression.

### 4.2. Growing standardized windows under polynomial tilted bounds

Suppose only u_k(t)<=C(k+1)^(-s) throughout the same tilt interval, s>1. At all sufficiently large lengths allow arbitrary slopes below p, arbitrary slopes above p+eta, and intermediate slopes only up to

    (A-pk)/sqrt(k) <= g_k,

where g_k>=0 is a fixed envelope with sum_k (1+g_k)(k+1)^(-s)<infinity. Restrict the supremum in (1) to the occupied threshold range. Then Lambda_k<=C'(1+g_k)(k+1)^(-s), giving the same linear result. In particular g_k=k^gamma is allowed for 0<gamma<min(s-1,1/2). This allows arbitrarily many slopes and unbounded standardized deviation, for return exponents strictly between 1 and 3/2. For s>3/2 all intermediate slopes are already covered by the preceding theorem.

### 4.3. Single-bias polynomial return and logarithmically growing windows

Even tilted control is unnecessary for a slower growing window. Suppose u_k(p)<=C(k+1)^(-s), s>1. For (A-pk)/sqrt(k)<=g_k and r>=pk, the binomial tail estimate above, together with D(t||p)<=C_eta(t-p)^2, gives

    Lambda_k <= C' (1+g_k) exp(C_eta g_k^2) u_k(p).

At r<=pk use the uniform constant denominator. Therefore choose g_k=epsilon sqrt(log(k+2)) for sufficiently small fixed epsilon>0 such that C_eta epsilon^2<s-1. The envelope is summable. Again all lower slopes and slopes above the separated fixed margin are unrestricted. This extends the fixed standardized window possible from A23's small-mass criterion to a growing window using only a single-bias return bound; no assertion of a general cross-bias comparison is made.

## 5. Strict improvement over exact-type density

For a scalar demonstration (not asserted UD), at every sufficiently large k place m_k=floor(binom(k,r_k)/k) source terms of rank r_k=floor(pk+k^(3/4)/4), and no other terms. Use any fixed eta as above and begin beyond a sufficiently large cutoff. Then r_k is central but its standardized deviation tends to infinity, and the exact-type relative density is asymptotic to 1/k. No fixed summable envelope for the old maximum exact-type density exists as the finite truncation grows.

The new upper-tail pressure is bounded by

    Lambda_k <= C (1/k) (1/sqrt(k)+(r_k/k-p))
              <= C' k^(-5/4).

Indeed the maximum threshold is r_k, the numerator equals the relative type density times the binomial atom at r_k, and the same tilted-tail estimate, with the uniform upper mode bound O(1/sqrt(k)) (by Stirling or the elementary Fourier integral), bounds the atom-to-tail ratio by C(1/sqrt(k)+t-p). The total p-mass is <=sum Lambda_k and can be made less than 1/2. These are literal-capped even profiles, with arbitrarily many slopes approaching p and no bounded standardized-deviation cap. The theorem supplies an exact linear weighted prefix realization for every finite truncation. This example separates the two sufficient criteria; it is not a UD counterexample or a claim that the earlier construction could never handle the profile by another route.

## 6. Scope and attribution

This strengthens the fair-pair lane and the critical-sparsity theorem, while retaining their head, separated high/low, odd-budget and marker dependencies. The fixed-type mixing theorem remains stronger for finite uniformly expanding actions: d>=M log(n+2) under its explicit odd condition is unchanged. The new return applications remove a conditioning loss in transient polynomial regimes and cover growing intermediate upper slopes. Poorly controlled dense critical tails, unrestricted finite-index actions, and the original uniform O(n) problem remain open.

All claims are author-level, with independent persistent-identity review and external priority pending. No original-solution count changes.
