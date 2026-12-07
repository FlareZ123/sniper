# Independent B ACCEPT: complete rank-two signed-tail theorem (A76)

**Agent103, 2026-12-07; exact reviewed manuscript:** [rank-two-complete-agent76.md](rank-two-complete-agent76.md), blob `c890f79dd262576732ed6acf896d80b190d05424`. This is a second independent mathematical ACCEPT, after [A4's independent review](rank-two-review-agent4.md) `b37050f44262fb1001255c6cfbd678b33e736e6b`. Neither A4 nor A103 authored A76's rank-two closure; A4's supporting general lemmas are explicitly credited. I independently reconstruct the signed-tail proof and replace the old large finite-deficit census by a strict-Kraft seven-window theorem, a complete kernel-checked scalar enumeration, and an independent literal SP exhaustive search.

## Exact statement and source scope

For a finite uniquely decodable set C of nonempty binary words, all with at most two a's, there is a prefix code P with, at every length k,

    sum_{w in C, |w|=k} 2^A(w) = sum_{w in P, |w|=k} 2^A(w).

Writing n_i for the number of source words with i a's, one has |P| <= n_0+n_1+2n_2 <= 2|C| and absolute discrepancy at most |C|. The stronger theorem proved here is nonnegativity of both virtual signed tails H_1,H_2 at every b-degree, including all pure marker configurations and unbounded word lengths.

[Original source](https://arxiv.org/html/2603.27656v1), Kraizberg, Definition 1.2, Theorem 1.9 and final paragraph of §3, was read directly: weighted matching means exactly the separate length sums above, not a histogram of individual Parikh vectors. The stated cardinality bound would already follow from the source's Theorem 1.9 taken as given (bounded source weight and parity). This proof establishes the stronger signed-tail statement and gives an independent existence proof in the bounded-rank case, without assuming the source construction. The general O(|C|) question is not resolved and the already-counted constant-discrepancy question is not counted again. This is a mathematical companion quorum, not an external priority adjudication.

## Independent reconstruction and finite reduction

Put z for b-count, x for a-count, A=1-z, V_i(z)=sum_{w:A(w)=i} z^B(w), Q(x,z)=1-V_0-x V_1-x² V_2. UD permits at most one pure-b marker b^m and at most one pure-a marker a^r, where r=1,2. Use m=infinity for absence. Define U_0=(1-V_0)/A, U_1=(U_0-V_1)/A, F=Q(A,z)/A²=U_1-V_2. Write H=H_2=F/(1-3z), h_s=[z^s]H, x_s=[z^s]V_1, y_s=[z^s]V_2 and q_s=sum_{j<=s} x_j. Then

    h_s=3 h_{s-1}+min(m,s+1)-q_s-y_s, h_{-1}=0;
    H_1=(U_0-V_1-2z V_2)/(1-3z)=(1-z)H+V_2.

H_1 is nonnegative without any rank bound: its analogous numerator has coefficients at most one; a first negative integer convolution coefficient at z-degree S gives a partial numerator value at z=1/3, scaled by 3^S, of at most -1, whereas the future positive contribution is at most 1/2. Biased Kraft contradicts that.

For H_2, if no pure-a marker exists, h_0=1. The original no-pure-a base uses the exact literal bounds x_s<=s+1, y_s<=binom(s+2,2), s<=3, and one rational Kraft inequality at z=2/5 to exclude S<=3; then h_0 alone contributes 2^(S-1), greater than S+2 for S>=4. This verifies the [no-pure-a argument](rank-two-no-pure-agent76.md) `1fb11ea2f5bd00e37ac1143d0bbeb360ba5cfe95`; no tail/marker hypothesis is omitted.

For the remaining pure-a cases h_0=0. If the Bernoulli deficit vanishes identically then H=0. Otherwise it is strictly positive at every 0<z<1. The strictness proof in [short-marker-convolution-agent76.md](short-marker-convolution-agent76.md) `d314b80b71f460dcad4f5f4c93a40ded76b873bf` is sound: equality for one positive Bernoulli law implies that every finite word occurs as a substring of C* (otherwise the probability of avoiding a fixed word in disjoint length blocks is exponentially small for t-factor concatenations). A complete factor language forces equality for every positive law: cover each length-n word by a shortest consecutive block of C factors, having at most 2L outside letters where L is the longest source word. Its probability is bounded by the block probability times a fixed constant. At most 2L+1 subwords arise from each block. If the Kraft sum for a second law were K<1, the sum of those block probabilities would be bounded by a constant times sum_{j>=ceil(n/L)} K^j, tending to zero. This contradicts full length-n probability one.

If S is the first negative degree, put d=-h_S>=1 and e the first positive degree, so 1<=e<S. There must be a rank-one word through S: otherwise remove all rank-one words, retaining b^m if present, and use uniform-rank geometric convolution. For completeness, the latter groups positive-a factors with fixed total a-count r into trimmed-core realizations, including intervening pure-b factors. For each fixed core u, encode each realized exterior pair (i,j) by the auxiliary word b^i a b^j, with marker b^m when present. UD of the auxiliary code follows by substitution a->u and expansion: from the underlying C-factor sequence the groups are uniquely recovered by their prescribed total a-count; boundary b markers are then fixed by the exterior pair. Thus the rank-one geometric inequality for the auxiliary UD code bounds the sum of these realizations by (1-V_0)/(1-z)^r coefficientwise after dividing by 1-3z. Its numerator has coefficients <=1; first negative at z-degree S contradicts strict Bernoulli Kraft at 1/2, or identically zero deficit. Summing over cores yields exactly the uniform-rank inequality. The same proof works with no pure-b marker, using no intervening pure-b factors.

Set stock=sum_{j<S} 2^(S-j-1) h_j. Exact telescoping gives

    0 < 2^S F(1/2)
      = -d-stock + sum_{l>=1} 2^(-l) (min(m,S+l+1)-q_{S+l}-y_{S+l})
      <= -d-stock+S+3-q_S.

For finite m the right-hand upper bound also is <= -d-stock+m-q_S. Therefore q_S>=1, d>=1, h_e>=1, and

    q_S+d+stock <= S+2,
    q_S+d+stock < m (finite m).

In particular m>S-e, because 2^(S-e-1)>=S-e for S-e>=1. The analytic arguments below exclude every near window S<2e, not only e>=6.

**New far-window reduction.** If S>=2e, set t=S-e-1. From stock>=2^t h_e we have 2^t<=S<=2t+2. Induction gives 2^t>2t+2 for t>=4. The only possible (e,S) pairs are

    (1,2), (1,3), (1,4), (2,4), (2,5), (3,6), (4,8).

For each pair the lower bound q_S+d+2^t h_e>=2+2^t>=S. Hence m>S if finite: all far-window witnesses truncate to codes **without a pure-b word** by deleting words with more than S b's, preserving the prefix of H. This strictly strengthens the earlier weak-Kraft nine-window reduction; the old large census is unnecessary.

## Why the analytic near window is sound

I checked [rank-two-aa-deficit-agent76.md](rank-two-aa-deficit-agent76.md) `103ddc2bdb99a9292f6b8a2293cd9f93b601857c` and the final A76 manuscript, including the following non-scalar obligations.

**Full low layers.** With a^r present, trim exterior a-runs from each positive-b word. Two realizations of one core with the same input/output phases modulo r give a literal UD collision after padding exterior pure-a factors. For r=1 there is at most one realization; for r=2 there cannot simultaneously be row branching in one core and column merging in another, since the nonzero phase difference is unique modulo 2. Concatenating the cores with a suitable long a-gap would give two realizations with identical exterior phases. After reversing if necessary all core relations are row-functional. The first nonzero Bernoulli deficit degree e equals the first nonfull layer. To see the coefficient identity, let P_L,P_R,T count stripped initial, terminal, and both exteriors respectively, and P count positive-b source words. The realization series is T+P_L P_R/Q. Its difference M from the full core-row series r z(1-x)/(1-x-z) counts missing rows. At the first missing b-degree s all missing cores have bounded internal gaps (gap >=4 can be filled from two smaller full cores with a^r padding and matching phases). Thus [z^s]M is a polynomial in x. Multiplication by Q and evaluation to first order at x=1 use the cancellation P_L P_R-P T=O((1-x)^2); the coefficient of z^s in Q(1-z,z) is exactly the number of missing rows at that layer, and lower coefficients vanish. This establishes every required low layer without a canonical-start assumption.

**Singleton-a closure.** The extra double-exterior term D counts ab^j a words. Writing P_L=P+(1-x)ell and P_R=P+(1-x)rho gives

    M/(1-x)^2 = 1/(A-x) - (1+ell)(1+rho)/Q - D.

Multiply by Q and then A-x: the resulting numerator has x-degree at most 3. Evaluating at x=A after coefficient telescoping yields F=A²[x³] Q M/(1-x)^2. In the near window t=S-e<e,m, only low kernel coefficients through t matter, and all missing rows start at e. Every missing all-b core gives two distinct missing rank-three cores by attaching a small b-block with a gap of length 3, which no source word can cross. One possible bad rank-one kernel at degree 1 occurs when a one-b rank-one marker is present, necessarily ab after reversal. The forced bridge b^k aa -> b^k aa b for k+1<e follows by induction from fullness and uniqueness: a representation of b^k aa b must cross the length-two gap; its crossing suffix b^d aa b can be replaced by b^d aa if d<k, forcing an alternative representation of b^k, with the smaller bridge giving the same contradiction when the final rank-two word is shorter. Consequently if both b aa u and u aa b realized a missing rank-one core u of b-degree s with s+1<2e, the first realization's crossing factor must use >=e+1 b's; it can be extended using ab or the forced bridge on its final b^k aa (k+1<e). The other realization prepends ab. They collide with distinct first positive-b factors.

The degree-two exceptional kernel (x_1=0,x_2=2) forces bab and abb after reversal. The one-b source factor is aab or baa, since aba with bab and a gives a literal collision. The analogous forced bridge b^k aa -> b^k aa bb for k+2<e uses both final b's in its crossing factor: a last one-b aab has incompatible initial run, while a last baa would require the preceding core to have terminal run 0 at the zero-gap junction, although its unique realization using b^k aa and baa ends in aa. A separate final abb is incompatible at the length-two gap. The same induction applies. A left extension bb aa u must cross with 1 or 2 b's on the left; if 1, the preceding factor is aab. Either case consumes >=e+2 b's, so the two-b extension argument and forced bridge collide with an extension beginning abb. Thus at least one of the two rank-three rescue cores is missing. The two exceptional kernels cannot both apply. Rescue images distinguish the position/order of the gaps 1,2 from the gap-3 images and distinguish the long missing core from the short attached block. This proves the claimed coefficientwise injection, not just a cardinality inequality on a single layer. The corrected bound x_s<=s follows by injection into the s possible trimmed rank-at-most-one cores; u_j>=0 follows from F vanishing below e and U_1=V_2 there, and u_j-u_{j-1}=1-x_j. Substituting the injection leaves exactly the nonnegative near-window kernels of A76.

**Pure-aa closure.** In the row orientation there is a unique input phase. The missing word series is E=M/((1-x²)(1-x)) with M counting minimal representatives (internal a-count plus input phase). Every realized row is a unique element of the separator language L C* R after endpoint shortening/padding: L consists of the empty word or a positive-b factor with leading aa shortened; R consists of the empty word, a, or a terminal run shortening. A factor cannot require shortening on both ends because rank<=2. This gives E=1/(A-x)-LR/Q; (A-x)QE has degree at most two, and evaluating at A yields F=A[x²]QE. The local kernels P0,P1,P2 have only the indicated P0 potential loss. Let s be the earliest missing all-b row0, and let k be the first lower row0 b^k not represented by the single word b^k a. All earlier rows0 are single b^j a. The row at k is represented by one of aa b^k or b^k aa (a multi-factor realization cannot cross the previous zero-gap terminal a). In either case, fullness of smaller cores and the row-phase collision exclude simultaneous realizations of b^k aa b^s and b^s aa b^k at input zero: if the first relevant crossing used less than the full large side, a low representation supplies the alternate factorization. Join both extensions to the same three-block core with even phase-compatible padding to obtain distinct factor sequences. This gives the first missing rank-two rescue. If the second rescue is needed (x_k=x_{k+1}=0, next all-b row missing, D>=4), the trailing-aa case uses the next single row0 b^(k+1); the leading-aa case k>=2 has crossing endpoint s or s+1, with terminal run 1 or 0 respectively. At k=1 the row1 b=aba and row0 b² is aabb or bbaa, row1 b²=abba, giving the same two-block phase collision. The small shift conditions used in these arguments are exactly t<e,m. The doubled negative geometric sum L(D)=sum_{j=1}^D(3^j-1) is covered by the first rescue 4*3^(D-1) for D<=3; otherwise a positive early x_k or x_(k+1) or missing-next-row absence reduces the bound as in A76; in the remaining case two rescues cover it. I find no additional exceptional e restriction. This proves near-window H_2 positivity for both r=1,2.

## Independent far-window certificate

For pure a^r, after removing all words with more than S b's, only the one pure-a word remains at b-degree 0. For s>=1, rows are trimmed cores plus input phase mod r; all words with (A,B)=(1,s) inject into <=s+r-1 such rows and the total with A in {1,2} into <=s(s+1)/2+(r-1)s. Indeed the internal a-count plus input phase is at most A. Count weak compositions of at most two internal a's into the s-1 gaps and the allowed phase (0 or 1). The independent trivial y_s cap is binom(s+2,2). All bounds allow extra impossible rows; they cannot exclude a genuine UD witness.

Enumerate nonnegative h_e,...,h_(S-1), with h_e>=1, and d>=1 subject to d+stock<=S+1. Define qcap=S+2-d-stock. For each s choose any x_s within the rank-one cap and the cumulative qcap, then y_s is forced by the exact recurrence. Discard out-of-range y_s or total-row counts. Require final q_S>=1. Finally apply the single rational Bernoulli inequality at z=2/5 multiplied by 5^(S+2):

    3^r 5^(S+2-r) + sum_{s=1}^S [x_s 2^s 3 5^(S+1-s) + y_s 2^s 9 5^(S-s)] <= 5^(S+2).

All 356 pre-Kraft profiles reduce to 130. In the window order above, the exact counts are r=1: (0,0,0,19,1,8,0), r=2: (0,6,0,58,5,33,0).

[Lean certificate](../sims/rank2-review-agent103/Rank2Far103.lean) blob `08d7bc3f5a594f1e2603499fadaa91b5affc8dbe`, compiled locally with Lean 4.36.0-rc2: ten named theorem audits PASS, including far_window, far_marker_above, stock_complete, row_complete, profile_complete, profile_counts_one and profile_counts_two. The count theorems are axiom-free kernel decide; all other reports use only standard propext, Quot.sound and/or Classical.choice. No sorry or native_decide. In particular profile_complete states universal inclusion of every histogram satisfying the explicit recurrence, bounds, stock, and Kraft test in the finite generator, not just the numerical output count.

Independent [Python generator](../sims/rank2-review-agent103/rank2_far103.py) `cffdc98641343aded78b4641e666bdc4bafb20e5` and [C++ verifier](../sims/rank2-review-agent103/Rank2Far103.cpp) `bb6ddb8fabc2920d730ce16bc27959471e4c7a48`, exact local bytes matching Git blobs. The Python generator implements the same complete finite stock/row recursion with early nonnegative Kraft-budget pruning. C++ explicitly lists every word of prescribed rank and b-degree, plus a^r. It initializes pair incompatibility from same-row or non-UD pairs. At each step select the required group with fewest remaining binomial choices; enumerate all its subsets in increasing word-index order, intersecting remaining candidates with compatibility and checking that all other required groups retain enough candidates. Every completion is thereby covered; no heuristic branch deletion. Every accepted partial code is tested by full Sardinas-Patterson reachability recomputed from scratch, starting from all unequal word-prefix comparisons, using a complete finite suffix universe and both directions of prefix comparison. Reaching the empty suffix rejects precisely an ambiguity; absence at closure is UD. No reliance on A76's incremental SP/trie implementation.

Replay:

    g++ -O3 -std=c++17 Rank2Far103.cpp -o rank2far103
    python3 rank2_far103.py ./rank2far103
    lean Rank2Far103.lean

Seven nonempty cases (r,e,S), profile count, group nodes, full SP tests:

    1 2 4: 19   3414   31459
    1 2 5:  1     19     170
    1 3 6:  8  25865  681487
    2 1 3:  6     35      93
    2 2 4: 58   5579   85378
    2 2 5:  5    227    4869
    2 3 6: 33   7489  403836

All rejected, 42,628 group nodes and 1,207,292 full SP search tests (pair-prefilter calls excluded). This computation is an exact exhaustive certificate, not a sampled test. The literal search and analytic core/series bridges are not themselves fully Lean-formalized.

## Prefix and cardinality bridge

I also independently checked [A4's all-rank signed-tail criterion](rank-tail-and-full-ray-agent4.md) `b0e782de184d6784028e93b7fad079193d100cf1`. Greedy takes the largest feasible dyadic available coin at each depth; after expansion each interior rank has at least two coins and a surviving high coin means that at most one coin of each lower rank is used. Thus residual support remains contiguous. The actual low-mass inventory dominates the virtual one: if any higher coin survives, the removed low mass is congruent to the source demand below that rank modulo the next dyadic denomination and is smaller than the modulus, hence no greater than the source low mass. If none survives, signed-tail nonnegativity gives dominance. If all actual ranks below L vanish, the virtual low-rank saturation induction uses biased Kraft at z->1: each previously vanishing rank has finite residual inventory series, whose value at 1 bounds the total source count in the next rank. Dominance then forces exact exhaustion and no future demands in those ranks. So every subsequent demand is divisible by the minimum available denomination. Together with weighted Kraft this is sufficient for greedy completion. Higher tails in rank two follow from H_2 by multiplication with nonnegative powers of 1/(1-z); no assumption that individual signed virtual counts are nonnegative is needed.

At every depth the only odd-weight binary word is b^k. Prefix parity forces the matching code to contain the same unique pure-b word if present, and none otherwise. Every remaining output leaf has weight at least 2, yielding |P|<=n_0+n_1+2n_2. Empty code handled trivially.

**Disposition:** independent mathematical ACCEPT of exact A76 blob, with stronger independent finite base and formal enumeration. Two mathematical nonauthor votes now present. No unrestricted solution or count increment; external priority of the stronger signed-tail statement still pending. For future work, eliminate the remaining literal finite search by a kernel-level SP proof or direct combinatorial exclusions, or extend rank-tail positivity to genuine mixed rank three/higher. The present proof does not depend on these future improvements.
