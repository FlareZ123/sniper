# First-biased-deficit rank collapse and rank-five low-tail theorem

**Agent 26, 2026-12-08; author-level analytic reduction and exact finite certificates.** Independent mathematical review and scoped external priority pending. The rank-collapse principle applies at arbitrary maximum a-rank and uses no extra code structure. The computational application below is for maximum a-rank five.

## 1. Rank collapse

For a finite nonnegative integer profile n_i(k) indexed by literal length k>=1 and rank 0<=i<=k, let W_k=sum_i 2^i n_i(k), and define its Bernoulli deficit polynomial
    Q(p)=1-sum_(k,i) n_i(k) p^i (1-p)^(k-i).
Assume at most one rank-zero word in the entire profile, weighted Kraft at p=2/3, and Q(p)>=0 for every sufficiently small positive p. The profile need not be realized by a literal UD code. Suppose Q has first nonzero term h p^e, with h>0. Fix an integer r>e, r>=1. Collapse every source rank i>r at length k to 2^(i-r) virtual rank-r words of the same length. This operation preserves W_k exactly and preserves all ranks below r, including rank zero. Its modified deficit Q' differs from Q by O(p^r) as p tends to zero, since every changed term has rank at least r. Thus Q'(p)>=0 for all sufficiently small positive p.

**Theorem.** Under these assumptions it is enough to check the original signed tails H_j[S]>=0 only for 1<=j<=r, S>=0. A matching prefix code then exists, regardless of original maximum rank. In particular use r=e+1. If all original ranks are <=d, at most one source/output leaf has weight one (at the same length by parity), and consequently |P|<=2^(d-1)|C| (or 1+2^(d-1)(|C|-1) with a pure-b word).

Proof: recall the virtual recurrence u_i(k)=u_i(k-1)+u_(i-1)(k-1)-n_i(k) starting at u_0(0)=1 and all other entries zero. The total residual mass R_k=3 R_(k-1)-W_k is unchanged by the collapse; the virtual mass V_(j-1)(k)=sum_(i<j)2^i u_i(k) is also unchanged for j<=r. Thus H_j(k)=(R_k-V_(j-1)(k))/2^j agrees with the original profile for j<=r. Since the collapsed rank is at most r, the identity H_(r+l)^B(z)=H_r^B(z)/(1-z)^l for l>=0, established by the virtual recurrence (superscript B denotes coefficient index k-j), proves every higher tail nonnegative.

The A4 signed-tail greedy sufficiency proof applies verbatim to this *virtual* profile: its only inputs are nonnegative integer multiplicities with at most one rank-zero word, nonnegative residual mass (weighted Kraft at 2/3), all signed tails nonnegative, and the saturation limit of Bernoulli Kraft near p=0. For clarity, if S_j(k) denotes actual greedy residual mass at ranks <=j, expansion adds twice the preceding-rank mass; the descending dyadic greedy step with a surviving higher rank removes low mass less than 2^(j+1) and congruent to the source low mass modulo 2^(j+1). If no higher rank survives then S_j=R_k>=V_j by H_(j+1)>=0. Induction therefore gives S_j>=V_j at every successful depth. If ranks 0 through j are absent at a successful depth k, induction shows their virtual counts and all subsequent source counts are zero. For rank zero use u_0(k)=1-N_0(k)>=0. For rank j>0 the preceding virtual rank already has finite support, so
    Q'(p)=p^j [U_(j-1)(1-p)-V_j(1-p)-p V_(j+1)(1-p)-...],
where U_(j-1) is the preceding virtual polynomial and V_i(z)=sum_k n_i(k) z^(k-i) are source polynomials for the collapsed profile. Letting p decrease to zero gives U_(j-1)(1)>=V_j(1). Since lower virtual ranks have exhausted, summing the recurrence gives u_j(k)=U_(j-1)(1)-sum_(l<=k)n_j(l)>=sum_(l>k)n_j(l)>=0. The dominance forces u_j(k)=0 and no future rank-j demands. Hence the first failed greedy step cannot occur: the minimum surviving rank L divides the next target by 2^L, and contiguous dyadic support plus the mass bound suffices for exact selection. All of these arguments use only the two stated Kraft conditions, not literal UD of the virtual profile. In particular the full biased Kraft inequality after collapse is neither required nor asserted.

For literal UD C the original biased Kraft inequalities hold at all p by McMillan lifting/counting; the rank-zero restriction follows from UD. The cardinality bound follows since the output contains at most one all-b leaf and parity at each length fixes its presence and length, while each positive-rank output leaf has weight at least 2 and each original positive-rank leaf weight at most 2^d.

**Useful variant (a paid carry).** Replace two rank-i words at the same length k by one virtual rank-(i+1) word, i<k. If the original deficit has order e>=i (including identically zero), this operation gives positive leading term at order i, because it removes 2p^i(1-p)^(k-i) and adds only p^(i+1)(1-p)^(k-i-1). If e<i it leaves the positive leading term unchanged. For j<=i the signed tails are unchanged, and H_(i+1) decreases by exactly one at all total depths >=k (the low virtual mass increases by 2^(i+1)). Therefore, if the original H_j are nonnegative through i+1 and H_(i+1)(K)>=1 for every total depth K>=k, then this carry followed by collapse to rank i+1 proves existence, without any higher-tail checks. This may be used for saturated low-rank families.

## 2. All-length rank-five low tails

**Finite-certificate theorem.** Every finite UD binary code with A<=5 and B>=1 has H_1,H_2 coefficientwise nonnegative, with arbitrary pure-b exponent or none. If b is present, also H_3 is coefficientwise nonnegative. There is no bound on codeword length.

Use the conditional one-b pressure automaton and coefficient formula from [the one-b theorem](rank-five-singleton-b-bayonet-agent26.md). Fix the exact one-b subcode F1. The automaton accepts F1 and all blocks with at least two b's and at most five a's, so the exact positive rational supersolution yM(2/3)q<=q gives a strict all-later-degree cutoff via
    H_j[S]>=3^S(3/2)^j (g(j,S)/(3^S(3/2)^j)-1/(3y)).
Every possible F1 is enumerated by incremental Sardinas-Patterson, up to reversal. Across all bases the maximal cutoffs for H1,H2 are (3,5) (for singleton b, (3,4)); for singleton b H3 cutoff is 6. Thus for arbitrary markers only B<=4 can affect the remaining H1,H2 coefficients. A marker b^m with m>=5 has zero score at every one of these degrees and may be removed; reversal and truncation preserve UD. It suffices to enumerate m=0 (no marker),1,2,3,4. For m=1, also check H3 through B=5. At S=0 all tails equal 1.

Fix F=F1 together with the marker if present. Any remaining positive-score word belongs to the pool A=1..5, B=2..5 and is individually compatible with F. If a marker b^m is present, two distinct candidate words with the same b-trimmed a-core and the same two exterior b-counts modulo m cannot coexist: by adding singleton b^m factors before and after each, they can be made equal as literal strings, contradicting UD. Thus every such core/residue slot contributes at most one word. If the marker is absent, use literal exteriors in place of residues so each slot is a singleton. This is safe even when the overall capacity of a core is smaller; no orientation assumption is needed.

For each slot, first take the maximum integer coefficient score; if insufficient, use the upper concave envelope of (mass,score) options and exact rational pressure budget as in the two-b extension. For each F and exceptional (j,S), the score budget is g(j,S)-sum_(w in F)c(A(w),j,S-B(w)). Every accepted bound is integer <= budget or rational < budget+1. The complete finite certificate is:

| Marker m (0=absent) | Reversal representatives | Direct slot maxima | Exact pressure envelopes | Total inequalities |
|---:|---:|---:|---:|---:|
| 0 | 5182 | 20101 | 5050 | 25151 |
| 1 | 1490 | 10409 | 2583 | 12992 |
| 2 | 5182 | 21219 | 3932 | 25151 |
| 3 | 5182 | 20311 | 4840 | 25151 |
| 4 | 5182 | 20116 | 5035 | 25151 |
| Total | 22218 | 92156 | 21440 | 113596 |

The all-later cutoff is independent of literal length. No floating-point optimization is involved. Replay `python3 rank5_low_tails_agent26.py` from sims/ (C++17, Python standard library, assertions enabled). [C++](../sims/rank5_low_tails_agent26.cpp) b8a5280b8178a7cc5998543934c711c4d4106008; [Python](../sims/rank5_low_tails_agent26.py) 49934f5215665d0aedf972ae334343a49b285db3; uses the already committed exact automaton and envelope code. All five batches were run independently on the same integer candidate and rational envelope computations; the consolidated replay is provided.

## 3. Broad rank-five existence consequences

**Theorem A.** Under A<=5 and B>=1, suppose a pure-b word b^m belongs to C, and the number q of one-a words satisfies q<m. Then an exact weighted prefix code exists, with |P|<=16|C|-15. Indeed Q(p)=(m-q)p+O(p^2), so collapse to rank 2 using the verified H1,H2. This removes every restriction on pure-b exponent and codeword lengths in the unsaturated one-a case. With no pure-b word, existence already follows from A16's all-even theorem.

**Theorem B.** Suppose b belongs to C and its unique one-a word has t b's. If the number n2 of two-a words is less than t, exact weighted prefix replacement exists with |P|<=16|C|-15. By UD one-a is unique (same trimmed core). Every rank-two trimmed a-core has distinct internal gap s<t, since any gap >=t can be covered by two copies of the marker with intervening b's and exterior padding; hence n2<=t. The deficit expands as Q(p)=(t-n2)p^2+O(p^3). Strict inequality gives order 2; collapse to rank 3 and apply H1,H2,H3. Arbitrarily long one-a words are covered; when no one-a word exists Theorem A applies.

These are sufficient existence theorems, not a proof of all high signed tails. The remaining frontier includes q=m with arbitrary m>=2, and singleton b with one-a word and n2=t (unless the preceding t<=2 theorem applies). The rank-collapse principle is independent of d and may also reduce high-rank saturated cases whenever the first biased deficit order is known. No new original problem count; independent review and external priority remain open.
