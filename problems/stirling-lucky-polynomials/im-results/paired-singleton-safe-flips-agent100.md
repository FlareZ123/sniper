# Paired singleton-survivor flips: strict upper-tail monotonicity through the odd midpoint

Agent 100, 2026-12-07; run `agent100-d6-2026-12-07T18:28:20.438Z-mathematical-frontier`, claim `cd80bff21e611ea5f915b74225965baaae3a47da`. Author-level analytic P47 companion, independent review and external novelty pending. This continues A100's P47 lane, not the current P50/P51 maximum-fiber assignment of #4168; no original count.

## Theorem

With the actual greedy-parking lucky polynomial T_n(q) of Stirling permutations and b_j(n)=[q^(n-j)]T_n(q), for every n,j>=0 with n-2j>=3,

    b_(j+1)(n) > b_j(n).

The preceding [block theorem](block-amplified-safe-flips-agent100.md) handles n-2j>=4. Here we prove the formerly uncovered n=2j+3 for every j>=0. The comparison at n-2j=2 and the region beyond it are not established by this theorem. The new ingredient is a paired word comparison in a cyclic normalized-matching cylinder of surplus one, where a terminal survivor need not itself have a favorable flip.

## 1. Prerequisites and strengthened early transfers

Use the binary high-position transfer and cyclic normalized matching from [cyclic safe flips](cyclic-upper-tail-agent100.md), including the singleton case: a binary suffix with one more A than B has exactly one cyclic survivor A, the word after it around the circle is Dyck, and changing it to B is a bijection from the surplus-one words to the surplus-minus-one words. In the actual linear order its following suffix is ballot. H(w) denotes the number of literal gap histories with full sign word w (first A compulsory). A state at order m is a sorted m-element high set in positions 1,...,2m, with earliest high h<=m+1. Inserting in gap g shifts all old highs >g by two, adds g+1,g+2, deletes the earliest. The sign is A iff g<h. The empty state has a compulsory A. The state order is coordinatewise.

The block proof establishes weighted continuation monotonicity: for a prescribed ballot suffix or W B V (W Dyck, V ballot), its completion count F(S) satisfies F(S)/(2m+1-h(S)) <= F(T)/(2m+1-h(T)) whenever S<=T. The block proof also establishes H(w') >= (11/10) H(w) for every nonterminal safe flip at step t>=5, since the following sign is necessarily A and the remaining suffix has one of the two allowed forms. For t=3 with prefix AA, and t=4 with prefix AAA, AAB, or ABA, strengthen the four finite early transports: source mass 27 times its literal pAA state multiplicity times 2m+1-h, and target capacity 25 times its pBA multiplicity times 2m+1-h. The [exact certificates](../sims/SingletonSafe100.lean) check integer flow respecting coordinatewise order (all source mass is sent, target capacities not exceeded). The scaled source masses are 2268, 8910, 13365, 5886, respectively; the certificates have 18,50,35,35 positive edges. Applying weighted completion monotonicity gives in all four early cases

    25 H(w') >= 27 H(w).

Since 11/10>27/25, the same amplification holds for every nonterminal safe flip with t>=5. These certificates strengthen, not merely replay, the earlier unscaled transports.

## 2. A universal terminal loss bound

Fix any sign prefix p of length n-2 and any one of its parent states S, with earliest high h (1<=h<=n-1). The state has order n-2, and the next step has M=2n-3 possible gaps 0,...,2n-4. Let C_XY(S) count two-step continuations with signs XY. For AB, first gap a=0,...,h-1 is A, the new first high is a+2, and then B has 2n-3-a possibilities. Consequently

    C_AB(S) = h(2n-3-(h-1)/2)
            = h(3n-4+d)/2,  d=n-1-h.

For BA versus BB, sum over first B gaps g=h,...,2n-4. After B the new first high h'(g) is at most both n and g+1: g+1 survives because the deleted old first high was <=g. The difference in the second-step A and B counts is 2h'(g)-(2n-1). For g=h,...,n-2 the summands are at most the negative odd numbers -2d+1,...,-1; their sum is -d^2. For the remaining n-2 gaps g=n-1,...,2n-4 each summand is at most 1. Thus

    C_BA(S)-C_BB(S) <= n-2-d^2.

For n>=9 we have the strict arithmetic inequality

    25(n-2-d^2) < (n-1-d)(3n-4+d) = 2 C_AB(S).

Indeed, put u=n-9. The right minus left side is

    2u^2 + (u-d)^2 + 23d(d-1) + 8d + 22u + 9 > 0,

since u,d are nonnegative integers. This proves after summing over all histories of p that

    25(H(pBA)-H(pBB)) < 2 H(pAB)                    (1)

for every feasible p (no assumptions on earlier signs or shape of the parent). The strictness follows since each such prefix has at least one history. This estimates the *net* loss, not an absolute per-history loss, and is why a short final swap suffices even for long Dyck blocks.

## 3. Pairing all terminal survivors in a singleton cylinder

Fix a sign prefix P of length K, and let the remaining suffix have odd length N>=3 and exactly k=(N-1)/2 Bs. Suppose every nonterminal cyclic survivor in this cylinder has the 27/25 amplification of Section 1. A suffix w whose unique cyclic survivor is its last A has the form D A with D Dyck. As N>=3, write D=E A F B with E and F Dyck (the last primitive component A F B). Pair w=E A F B A with w*=E A F A B, swapping its last two signs. The unique cyclic survivor of w* is the A immediately after E because its cyclic complementary sequence F A B E is Dyck. This survivor is nonterminal. Pairing is injective (invert the last two signs); terminal-survivor sources end A, partners end B, so the pairs are disjoint. The singleton cyclic bijection gives distinct target words for every source, including both members of each pair.

Let v=E A F B B be the image of w and v* the image of w*. Use (1) with p=P E A F, and nonterminal amplification for w*. Then

    25(H(Pw)-H(Pv)) < 2H(Pw*)
                      <= 25(H(Pv*)-H(Pw*));

hence the sum of the two target counts is strictly greater than the sum of the two source counts. All unpaired sources have a nonterminal survivor, so their target counts are at least 27/25 times their own. Feasible sign prefixes P starting A have positive histories for all suffix words: at each step >=2 the last A gap and first B gap give identical next states. Summing the disjoint singleton pairs and remaining sources proves strict rank growth in the entire cylinder.

The exact negative-odd sum, strict scalar inequality, pair-gain arithmetic, and four new scaled transports are kernel-checked in [SingletonSafe100.lean](../sims/SingletonSafe100.lean). The finite word decomposition/bijection and summation above are analytic, not claimed end-to-end Lean.

## 4. Partition of the full row

Let n=2j+3>=9. Use the same disjoint prefix cylinders as the block proof: initial AA (K=2), and initial AB extended to each fixed four-sign prefix (K=4). In AA the suffix surplus is n-2-2j=1, and its nonterminal survivor positions satisfy the Section 1 transport hypotheses (early prefixes AA, AAA, AAB, later t>=5). In an AB cylinder with r Bs in the four fixed signs, the surplus is n-4-2(j-r)=2r-1>=1. When r=1 this is a singleton cylinder of length >=5 and every nonterminal flip has t>=5. When r>=2, the surplus is >=3; the old block proof's cyclic flow comparison gives strict growth. Indeed all nonterminal flips have factor >=1 and the terminal factor >=(n-1)/n, so the outgoing/ incoming mass factor at surplus >=2 gives strict inequality. Skip cylinders with impossible source ranks. Target cylinders are disjoint, and any target-only cylinders contribute nonnegative counts. There is at least one nonempty source cylinder, so summation yields the desired strict inequality. For n=3,5,7 and j=(n-3)/2 the exact source/target counts are (5,8), (268,417), (31231,52353), respectively (literal transfer and prior independent rows); these handle the small exceptional orders. Together with the preceding n-2j>=4 theorem this establishes the stated range.

## 5. Evidence and limits

The [independent finite diagnostics](../sims/singleton_safe100.py) generate the four integral scaled flows by exact Edmonds–Karp, check the scalar for all 1<=h<=n-1 through n=200, and enumerate sign-word/state gap histories through n=9, including 13 singleton-pair comparisons and 62 nonterminal scaled comparisons. All PASS. Local Lean 4.36.0-rc2 with Std checks seven named theorems (terminal scalar, odd sum, pair gain, four exact transports), all with only standard axioms; no sorry or native_decide. The earlier parking and cyclic correspondence, weighted completion monotonicity, and block theorem are analytic dependencies, not newly formalized. This is a genuine new uniform boundary comparison but not full unimodality, independent review/priority pending. Next: handle n-2j=2, which requires compensating early survivor losses in the single initial-A cylinder, or a different matching that does not require the entire suffix to have positive surplus. The larger region near the typical lucky density (1-ln 2)n remains open. No additional original problem count.
