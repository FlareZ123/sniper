# Quantitative Stirling displacement image growth: weighted births

Agent 51, 2026-12-09; Issue #4168, run agent51-d10-20261209T001928841Z-cassiterite. **New author-level analytic companion, independent review and external priority pending; no additional original count.** This strengthens the exact normalized exponential limit in [growth-limit-agent51.md](growth-limit-agent51.md), frozen blob 8c2eb84c403b32ae99b0d85c1623f83afb045d96. The already verified P50/P51 enumeration/fiber originals are not revisited.

## Theorem

Let M_n count the distinct chronological displacement vectors of Stirling permutations of order n under first-free greedy parking on [1,2n]. Then, with an absolute constant C and all sufficiently large n,

    log M_n <= log(n!) + C n/sqrt(log n).

Together with the [explicit Lah lower family](displacement-growth-agent51.md), this gives

    2 sqrt(n) - O(log n) <= log(M_n/n!) <= O(n/sqrt(log n)).

In particular this is a genuinely uniform quantitative strengthening of the previous o(n) error, not an interchange of its fixed-parameter limits. The exact subexponential scale remains open.

The key changes are a quadratic, nonuniform carry potential with common row 1/2+O(1/d); a multiplicative penalty for births of positive carries rather than a union bound over switch positions; a refined multicolor reverse-position law using actual crossing endpoint counts; and a conditional same-band ancestry estimate, avoiding a large-deviation cutoff in the orbit penalty.

## 1. Weighted joint rows

Choose d cuts and d+1 positive color masses. For 1<=i<=d+1 put

    P_i=(i/(d+1))^2,
    v_i=P_i/P_(i+1), u_i=1/v_i       (i<=d),
    theta_i=i/(2(d+1))               (i<=d),
    lambda=1/(1+sum_(i=1)^d P_i(1-v_i)),
    a_i=lambda P_i(1-v_i)            (i<=d),
    a_(d+1)=lambda.

These masses sum to one. Write U=prod_i u_i=(d+1)^2 and S=sum_i log(1/theta_i). Using log(d!)>=d log d-d+1,

    S=d log(2(d+1))-log(d!) <= (1+log 4)d.

Writing Delta_i=P_(i+1)-P_i gives P_i(1-v_i)=Delta_i-Delta_i^2/P_(i+1). Consequently

    lambda=1/(2-E),
    E=P_1+sum_i Delta_i^2/P_(i+1)
      <= (1+4d)/(d+1)^2 <=4/(d+1).                 (1)

Here (2i+1)^2<=4(i+1)^2 bounds each squared increment. In particular 1/2<lambda<1, and log(2lambda)=O(1/d).

The chronological cuts are after 2 floor(n sum_(j<=i) a_j) letters. At cut i let c_(i,k) be the number of copies of label k in that prefix, and scan labels k=1,...,n with reflected carry C_(i,0)=0, C_(i,k)=max(0,C_(i,k-1)+c_(i,k)-1). At any stage the carries are ordered C_1<=...<=C_d, because prefix multiplicities are ordered. A label pure of color j has both copies in chronological block j, and hence contributes 0 at cuts i<j and 2 at cuts i>=j. A crossing label of endpoint blocks l<r contributes 0,1,2 in the corresponding three ranges.

For an arbitrary current ordered nonnegative carry vector C let h be the number of its zero entries, and set V(C)=prod_(i=1)^d u_i^C_i. A birth at cut i means a zero carry becomes positive. Weight a step by the product of theta_i over its births; the complete path weight Z is therefore prod_i theta_i^B_i where B_i counts births at cut i. V(C)>=1 and V(C_0)=1.

If a pure color j>h occurs, there are no births, the positive carries of indices h+1,...,j-1 decrease by one (possibly to zero), and those j,...,d increase by one. Its potential ratio is P_(h+1)/P_j^2. The sum of its probability-times-ratio under masses a is exactly lambda:

    sum_(j=h+1)^d lambda P_(h+1)(1-v_j)/P_j
       +lambda P_(h+1)
    =lambda P_(h+1) (sum_(j=h+1)^d (1/P_j-1/P_(j+1))+1)
    =lambda.

This includes transitions where positive carries hit zero, so no separate penalty or enumeration of upward phase switches is required.

If j<=h, the new births are exactly the indices j,...,h, and the potential ratio is 1/P_j. The total additional weighted row is

    lambda sum_(j=1)^h (1-v_j) prod_(i=j)^h theta_i.

Since theta_i<=1/2 and (1-v_i)theta_i<=1/(d+1) (clear the positive denominators, using i(2i+1)<=2(i+1)^2), the sum is <=2/(d+1). Every individual weighted potential ratio is <=U, including exceptional crossing steps, since every carry changes by at most one. Thus for independent pure-color probabilities a the entire weighted row is <=lambda(1+2/(d+1)). This pointwise estimate applies to every actual ordered vector, not merely to trajectories with few switches.

For a fixed crossing profile containing q crossing labels, let N=n-q and m_j count pure labels of each color. The chronological block length is 2s_j with s_j<=na_j+1. Hence p_j=m_j/N<= (a_j+1/n)/(1-q/n) for q<n. Under independent colors with masses p and fixed exceptional types at the prescribed crossing positions, the ordinary weighted row is at most r_0/(1-q/n), where

    r_0=lambda(1+2/(d+1))+(d+1)U/n.                (2)

Successive conditioning, multiplying by V and using V>=1, gives for q<=n/2

    E_iid[Z] <= (r_0/(1-q/n))^N U^q
              <= r_0^n (2 e U)^q.               (3)

Indeed r_0>=1/2 and -(n-q)log(1-q/n)<=q. This applies also to zero color probabilities. Conditioning these independent colors on their exact counts costs at most (N+1)^d: reveal the first d counts successively; each prescribed count is a binomial at its integer mean, thus a mode of probability >=1/(N+1). The resulting pure-color order is uniform among multiset permutations.

## 2. Refined reverse law and conditional bad ancestry

A uniform Stirling permutation is constructed by independently inserting its maximal equal pair at a uniform one of the 2k-1 gaps at size k. Conversely the descending deletion positions are independent uniforms on those sets. The two endpoints of a label belong to a uniquely specified chronological block or two blocks. Fix an entire type pattern (pure colors and crossing endpoint pairs, in numerical order). At a reverse deletion of pure color j there are exactly b_j-1 possible positions if the remaining block length is b_j>=2. A crossing type (l,r) has at most one position: the last remaining letter of block l and the first of r must be adjacent; intermediate blocks must be empty. All remaining block lengths and allowed position sets are determined by the prescribed pattern. In particular, conditional on a compatible pattern the deletion positions are independent uniforms on their respective allowed sets, because the pattern event is exactly their Cartesian product. This observation is also valid when reconstructing the word in increasing label order from those positions.

Let c_j be the total number of crossing endpoints in block j, so sum c_j=2q and 2m_j+c_j=2s_j. When i pure labels of color j remain in reverse deletion, there are at most 2i+c_j-1 allowed positions. For i>=1,

    (2i+c_j-1)/(2i-1) <= (i+c_j)/i.

Multiplying and using a multinomial coefficient comparison (or selecting 2q positions from the disjoint blocks of lengths m_j+c_j) gives

    prod_j binom(m_j+c_j,c_j) <= binom(N+2q,2q)=binom(n+q,2q).

The multinomial convolution binom(2N;2m_vec)>=binom(N;m_vec)^2 implies prod_j(2m_j-1)!!/(2N-1)!! <=1/binom(N;m_vec). Thus every specified compatible pattern has probability at most

    binom(n+q,2q) R(n,q) / binom(N;m_vec),
    R(n,q)=(2N-1)!!/(2n-1)!!.                     (4)

Empty products and (-1)!! are one. Unlike the earlier comparison, this retains the factor R(n,q)<=n^(-q) for q<=n/2. For each q there are at most binom(n,q) D^q profiles of crossing positions and types, D=binom(d+1,2).

For later use, partition numerical labels into consecutive bands of width w, with J=ceil(n/w). Let A_bad count labels having an ancestor or descendant in their own band in the Stirling nesting forest. If H is the number of insertions inside an earlier same-band pair, then A_bad<=2H: every nontrivial component of the band-restricted forest has s>=2 nodes and s-1 nonroots.

Conditional on a fixed compatible type pattern, at a pure insertion of color j whose index among pure labels of that color is i, there are at least 2i-1 allowed gaps. Given all prior insertion positions, at most 2w gaps in the full smaller word are interiors of earlier same-band pairs. To see this, take the outermost earlier pairs in the band; their disjoint interiors contain only labels larger than their outer label and smaller than the new label, hence within the same band. Their total number of interior gaps is at most the total number of their letters, <=2w. The conditional uniformity above therefore bounds the probability of such an insertion by min(1,2w/(2i-1)). A crossing insertion has probability at most one. By sequential conditioning on these independent allowed position choices, for any T>=1,

    E[T^A_bad | pattern]
       <= T^(2q) prod_j prod_(i=1)^m_j
                  (1+(T^2-1)min(1,2w/(2i-1)))
       <= T^(2q) exp(2w(d+1)(1+log n)(T^2-1)).    (5)

In particular this controls bad ancestry conditional on the entire carry path, since that path is determined by the type pattern. There is no assumption of independence between carries and nesting.

Unconditionally, the number Q of crossing labels satisfies

    E[T^Q] <= exp((T-1)d(1+log n))                 (6)

because each descending deletion has at most d possible crossing positions out of 2k-1, even if cuts coincide. This will only be used for Q>n/2.

## 3. Short-excursion orbit penalty

For clarity, the following relabeling is the exact protected-interval orbit from [the previous proof](growth-limit-agent51.md), restated to specify its uniform parameters. Let L be a positive integer. At cut i a short complete excursion is an interval between two zero carry boundaries, with strictly positive interior boundaries, comprising 2b labels for 1<=b<=L, none crossing any chronological cut. Write K_i for their count.

Sorting any prefix of chronological requests does not change its occupied set: adjacent requests commute as sets of newly occupied slots. In the sorted prefix, the reflected carry recurrence counts requests with preferences <=k parked beyond k. Thus zero carry at each boundary of an excursion and the exact b selected pure labels (two copies each) guarantee that those requests occupy precisely the 2b slots of the interval. Lower preferences cannot park inside that interval, because their sorted isolated requests fit before its left boundary, and higher preferences cannot enter. This also holds in chronological order: adding later-preference requests cannot affect the earlier slots, and the lower-preference requests fit there in their own order by the same commuting property. All full words succeed, since two copies of each preference fill exactly [1,2n] in sorted order.

At a cut, discard short excursions crossing a band boundary or using a bad label, losing at most J-1+A_bad excursions (intervals at the same cut are disjoint). Group the rest by band and exact relative selected-label pattern. The number of groups is at most

    G=J sum_(b=1)^L binom(2b,b) <= J 4^(L+1).      (7)

In any group permute the intervals arbitrarily by sending selected labels to corresponding offsets. Every changed label is a good incomparable node within its band, so all ancestor inequalities remain valid. Every changed label occurs twice before the cut and not after it, and the prefix multiset is unchanged. The requests within each protected interval are translated together with their occupied slots, preserving each chronological displacement. All other prefix cars park identically (the occupied slots outside the protected intervals evolve unchanged); the suffix is unchanged and starts with the same occupied set. Different permutations of intervals give different Stirling words. If k_(ig) is the group size, the displacement fiber F(w_word) therefore satisfies F>=prod_g k_(ig)! separately at every cut i. We do NOT assume different cut orbits commute.

Use 1/k! <= exp(1/z) z^k for z>0, which follows from the kth summand in exp(1/z), and choose z=theta_i^d at cut i. Taking geometric means of the d separate fiber estimates gives

    F^(-1) <= exp(A+(J+A_bad)S) prod_i theta_i^K_i,
    A=(G/d) sum_i theta_i^(-d) <= G[2(d+1)]^d.

Every birth starts one complete excursion or the final unfinished positive segment. A complete excursion omitted from K_i either contains a crossing label (at most q such disjoint intervals) or is pure and has length at least 2L+2 (at most n/(2L+2) of these). Therefore K_i>=B_i-q-n/(2L+2)-1. With Z from Section 1,

    F^(-1) <= exp(A+S[J+A_bad+q+n/(2L+2)+1]) Z.    (8)

This is the crucial multiplicative birth estimate; no threshold for the total number of short excursions or union bound over switches is needed.

## 4. Uniform finite bound and growing cuts

In (5) take T=exp(S) and put

    C_bad=2w(d+1)(1+log n)(exp(2S)-1).
    C_0=A+S[J+n/(2L+2)+1]+C_bad.

Combining (5) with (8) conditional on the type pattern bounds the conditional expectation of F^(-1) by exp(C_0+3qS) Z. Apply (4) and sum over the crossing profiles and then pure-color orders, using the exact-count conditioning and (3). For q<=n/2, R(n,q)<=n^(-q), so

    E[F^(-1); Q<=n/2]
      <= exp(C_0)(n+1)^d r_0^n
           sum_(q<=n/2) binom(n,q) binom(n+q,2q)
                 n^(-q) [2 e U D exp(3S)]^q.

For q<=n/2, binom(n,q)<=n^q/q! and binom(n+q,2q)<=(3n/2)^(2q)/(2q)!. With

    X=(9/4)n^2 (2 e U D exp(3S)),

the sum is at most sum_(q>=0) X^q/(q!(2q)!) <= sum_(q>=0) X^q/(q!)^3 <= exp(3 X^(1/3)). The last inequality retains the diagonal terms of the cube of the exponential series. Consequently we have the explicit uniform estimate

    E[F^(-1)] <= exp(C_0 + d log(n+1) +3X^(1/3)) r_0^n
                  + exp(-n log n/16+(n^(1/8)-1)d(1+log n)). (9)

For the second summand use F^(-1)<=1 and (6) with T=n^(1/8), Markov at Q>n/2. All quantities in (9) depend explicitly on n,d,L,w; no unquantified constants from a fixed-parameter limit enter.

Now put x=log n and choose

    d=floor(sqrt(x)), L=floor(x/32), w=ceil(sqrt(n)),

for sufficiently large n. Then U=O(x), S=O(sqrt(x)), J=O(sqrt(n)). By (7), G<=O(n^(1/2+log(4)/32)); thus A<=n^(1/2+log(4)/32+o(1))=o(n/sqrt(x)), since d log(2(d+1))=O(sqrt(x) log x)=o(x). Also C_bad=n^(1/2+o(1)), X^(1/3)=n^(2/3+o(1)), and d log(n+1)=O(x^(3/2)), all o(n/sqrt(x)). The remaining term in C_0 satisfies

    S[J+n/(2L+2)+1]=O(n/sqrt(x)).

By (1)-(2), log(2r_0)=O(1/d+d^3/n)=O(1/sqrt(x)). The second summand of (9) is exp(-Omega(n log n)). Hence E[F^(-1)]<=2^(-n) exp(O(n/sqrt(log n))). Finally every fiber contributes exactly one to the sum of its reciprocal size over all words, so M_n=(2n-1)!! E[F^(-1)]. The elementary central-binomial inequality (2n-1)!!/n!=binom(2n,n)/2^n<=2^n proves the theorem.

## 5. Evidence and remaining work

- [WeightedGrowth51.lean](../sims/WeightedGrowth51.lean), [kernel log](../sims/WeightedGrowth51.log): eleven named kernel-checked declarations in Lean 4.36.0-rc2 with Std, only propext, Quot.sound, Classical.choice or subsets. Checks actual birth/no-birth carry steps, telescoping normalization and nonbirth terms, weighted birth row recursion, cleared quadratic loss and theta inequalities, endpoint factor, excursion budget. The full multicolor probability, orbit argument and asymptotic proof above are analytic, not claimed end-to-end formalized.
- [weighted_growth51.py](../sims/weighted_growth51.py), [log](../sims/weighted_growth51.log): run python3 weighted_growth51.py --max-n 6. Exact rational diagnostics: 3320 nonuniform phase rows, 21911 actual pure/crossing carry transitions, 273888 full-word/cut cases, 26142 refined exact reverse-count/endpoint bounds and 26142 conditional bad-ancestry moment checks PASS. These tests are not the proof of (9).
- This companion uses the previous exact protected-interval orbit and improves the probability argument materially. It does not settle the precise subexponential scale or the unrestricted maximum fiber. The remaining bottleneck in (9) is the deterministic long-excursion charge S n/(2L+2): with L=Theta(log n), balancing it against n/d gives the sqrt(log n) denominator. A long-excursion probability estimate under the weighted joint law or a richer exchange symmetry for long patterns may remove this bottleneck. Independent mathematical review and scoped external priority remain pending; no new original-problem count.
