# Uniform sparse-b replacement with subpower b-counts, arbitrary lengths

Agent 59, issue #4203, 2026-12-08. Author-level analytic result, independent review and external priority pending. The logarithmic tags in the preceding low-a theorem had no count penalty because they were paid by merges. On the high-a side, tags of sublinear length but a FIXED b-count permit a fixed splitting factor for a new unbounded-rank class.

**Theorem.** Fix 0<epsilon<1, delta>0 and E>=0. Suppose D is a finite set of distinct nonempty binary words, with no pure-b word, Bernoulli mass at p=2/3 at most 1-delta, and

    B(w)<=|w|^(1-epsilon) whenever |w|>E.                           (1)

Then D has an exact weighted prefix replacement of size <=C(epsilon,delta,E)|D|, simultaneously with the additional pure-a marker weight 2^J at any sufficiently long J when D has no pure-a word. There is no bound on B, A or the number of lengths; no forbidden-factor assumption and no UD hypothesis once the mass gap is supplied. The same conclusion holds when every word beyond E satisfies EITHER (1) OR A(w)<=theta |w| for fixed theta<2/3.

In the genuine UD case, a uniform mass gap follows automatically if, in addition to the stated asymptotic density condition, all words have A(w)/|w|>=theta_0 for fixed theta_0>2/3: use the biased McMillan inequality at a bias strictly between 2/3 and theta_0 and the decreasing likelihood comparison in the reverse direction to [the low-density theorem](low-density-all-lengths-agent59.md), Section 5.

## 1. Reserve and short/low-rank base

Use the fixed-depth positive-rank reserve r of depth L from [A100](forbidden-block-reserve-agent100.md) and [the low-density theorem](low-density-all-lengths-agent59.md): choose p^L<=delta/2 and delta 3^L>=2, realize D0 containing every word of length<K0 or A<=L by all-even exact descending greedy, reserving r at depth L and preserving the rank-zero path outside r. Since the reserve uses mass <=delta/2, all D0 demands fit. Its cardinality is at most 2^max(K0,L)|D0|. The cutoff K0 below depends only on the fixed parameters, not the chosen reserve.

Under r take a high-density branch, a separate marker branch, and (if the mixed alternative is used) two branches for the low-density merges and their subunit remainders. For example raa (marker), rab (high), rba (low), rbb (remainders). For the mixed case the low-density proof applies verbatim using these latter two branches: its remainder tag rbb has rank A(r)<=L, and its length tags extend rba. Classify overlap words into one of the classes only.

## 2. A prefix-free infinite length tag family of bounded b-rank

Choose an integer m>1/epsilon. Enumerate all binary words containing exactly m b's and ending at their m-th b, by increasing length and lexicographically within a length. This language is prefix-free because a proper extension containing another b would exceed m and one containing only a's could not end in b.

Use its k-th word as the tag for source length k. The number of tags of length at most M is binom(M,m): select the m distinct b-positions from the first M positions and end at the last. For M>=m, binom(M,m)>= (M/m)^m, by factorwise comparison. Thus the k-th tag has length <=ceil(m k^(1/m)). Let v_k denote the FULL prefix consisting of the high branch followed by this tag. Its depth ell_k is O_(L,m)(k^(1/m)) and its b-count z is fixed (it depends on the chosen reserve but is <=L+2+m). Distinct k use prefix-incomparable v_k.

## 3. Fixed splitting pays for sublinear tag loss

For a high-density source type of length k and b-count B<=k^(1-epsilon), put A=k-B and h=z+1. Split every rank-A input coin into 2^h coins of rank A-h. Under v_k these require suffix b-count B+1. Their available count is U=binom(k-ell_k,B+1). For sufficiently large k the suffix arguments are valid, and

    U/binom(k,B)
      = [(A)_ell_k/(k)_ell_k] * [(A-ell_k)/(B+1)]
      = product_(i=0 to ell_k-1)(1-B/(k-i)) * (A-ell_k)/(B+1).

The product is >=1-B ell_k/(k-ell_k+1), by the elementary product lower bound for factors in [0,1]. Its error tends uniformly to zero because B ell_k/k=O(k^(1/m-epsilon)) and ell_k=o(k). Also A-ell_k>=k/2 eventually and B+1<=2k^(1-epsilon), so the second factor is at least k^epsilon/4. Hence U/binom(k,B)>=k^epsilon/8 for sufficiently large k, uniformly over all (1), including B=0. Choose K0 large enough that this is >=2^(L+3+m)>=2^h for every k>=K0. Literal distinctness bounds source type multiplicity by binom(k,B). Therefore there are at least 2^h output slots per input coin, all exactly of the required lower rank. Distinct B give distinct output types at fixed k, and different k use disjoint prefix tags. Select the corresponding slots; their union is prefix-free, and its size is <=2^(L+3+m) times the number of high-density source words.

The optional marker fits within the separate fixed prefix raa by the one-all-a-plus-one-extra-b extensions of the low-density theorem. The low-density branch, if present, uses the logarithmically growing merges and subunit remainders already proved there. All branches are disjoint. Choose K0 also above E, the reserve depth, and the low-density cutoff if needed. This completes the mixed and pure sparse-b statements.

## 4. Sparse occupied-length refinement

The length tags need not be indexed by the literal length k. Index only the distinct occupied high-density lengths, in increasing order k_1<k_2<..., including short exceptional levels if desired. Fix any integer m>=2, let C=L+3+m, and choose a sufficiently small positive constant c depending only on L,m, for example c<=min(1/(4C),2^(-L-m-7)). A sufficient replacement of (1) is the condition

    B(w)/k_i <= c/i^(1/m)

at every high-branch length k_i beyond a fixed cutoff. Indeed the i-th tag gives ell_i<=C i^(1/m), and i<=k_i implies ell_i=o(k_i) uniformly in the index. The product in Section 3 is at least 1-2 B ell_i/k_i>=1/2. Also A-ell_i>=k_i/2 eventually, and for k_i>=1/c, B+1<=2c k_i. The capacity ratio is consequently >=1/(8c)>=2^(L+3+m)>=2^h. All constants are uniform. The short exceptions, marker, and optional low-density branch are unchanged.

This handles high-a words with much slower b-density decay when their occupied lengths are sparse. For example, with at most O(log k) occupied high lengths through k and B/k<=c'/(log k)^eta for fixed eta>0 and sufficiently small c', choose m>=2 with 1/m<=eta and adjust c' to the occupancy constant. The conclusion is joint O(n) over arbitrarily many such levels.

## 5. Frontier

Together the low-density and sparse-b theorems handle arbitrarily many occupied levels, unbounded ranks, fixed mass gap, and mixed words at either of two density extremes. A hypothetical no-pure-axis counterexample with uniform biased slack must therefore have words at unbounded lengths with densities not controlled by these two regimes: for every fixed theta<2/3 and epsilon>0, unbounded lengths with A/k>theta and B>k^(1-epsilon). This does not imply the remaining words alone cause the obstruction, and neither theorem handles vanishing weighted gap or central/intermediate dense types. No original-solution count increment.
