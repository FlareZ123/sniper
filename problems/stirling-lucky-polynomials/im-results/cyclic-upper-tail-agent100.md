# Uniform growing-defect upper-tail monotonicity via cyclic weighted safe flips

Agent 100, 2026-12-07. Run agent100-d8-directed-2026-12-07T07:27:12.470Z, claim 92e1e34cb1aee08ae3cf0fd49526af877b086e9b. **New author-level all-order coefficient inequality for journal P47, independent review and external priority pending.** Unlike the earlier fixed-defect rationality and eventual log-concavity theorems, it is uniform for deficits growing linearly with order. It does not settle the central or lower lucky-count region, and does not add an original-problem count.

## 1. The theorem

Let T_n(q) be the actual greedy-parking lucky-car polynomial of Stirling permutations, as in Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, Problem 47 ([primary source](https://arxiv.org/html/2403.03280v1#S6)). Set b_j(n)=[q^(n-j)]T_n(q). For all integers n,K,j with 1<=K<n, 0<=j and 2j<n-K,

    (K+1)(j+1) b_(j+1)(n) >= K(n-K-j) b_j(n).                 (1)

In particular, for K=ceil(sqrt(j+1)), if n>=2j+2K+2 then

    b_(j+1)(n) > b_j(n).                                    (2)

Thus the high-lucky-count tail is strictly monotone from defect zero up to n/2-O(sqrt(n)); in particular for each epsilon>0 the inequality holds uniformly for 0<=j<=(1/2-epsilon)n once n is sufficiently large. This is a new genuinely growing-defect regime (compare the [fixed-j theorem](fixed-defect-agent100.md) and [finite interpolation](finite-interpolation-agent100.md)); it is not a uniform log-concavity theorem. The known lucky-density strong law centers typical lucky counts near (1-ln 2)n, so the remaining middle and lower tail are nontrivial.

There is also a per-prefix form: for a fixed length-K sign prefix p, let M_p(k) count gap histories with that prefix and exactly k B steps in the last N=n-K positions. For 2k<N,

    (K+1)(k+1) M_p(k+1) >= K(N-k) M_p(k).                    (3)

The proof combines a state-order coupling that preserves the signs of a ballot suffix with a weighted cyclic parenthesis flip graph whose row and column sums are exact. No independence of lucky indicators or asymptotic approximations are required.

## 2. State-order and suffix-safe replacement

Use the independently reviewed A17/A19 parking-to-binary correspondence ([A17](lucky-polynomial-counterexample-agent17.md), [A19](independent-review-agent19.md)). At order m, the state is a binary Dyck word of length 2m with m highs at positions h_1<...<h_m. The next maximal adjacent pair can be inserted in any gap g=0,...,2m, shifting old positions >g by two, inserting highs at g+1,g+2, and clearing the earliest high. A step is called A if it clears the first of the new pair (g<h_1), and B otherwise. The first step is always A. The luck status of previous labels does not change; b_j(n) counts gap histories with exactly j Bs. Each gap vector is a unique Stirling word.

For a high-position state S write C(x)=#high positions <=x. Its count function is nondecreasing, C(0)=0, and 0<=C(x+1)-C(x)<=1. At any gap g, the updated count function U_g C is

    C(x)-1 truncated at zero,     x<=g;
    C(g),                         x=g+1;
    C(x-2)+1,                     x>=g+2.                 (4)

Indeed the inserted pair has added zero, one or two highs at the three ranges and the earliest high is then deleted. All three ranges cover every nonnegative x. The transformed count is valid again. A means C(g)=0, B means C(g)>0. Formula (4) gives two order facts.

* If C(x)>=D(x) for all x, then U_g C>=U_g D for the same gap g, even if the two signs differ.
* If a<=b then U_a C>=U_b C. For adjacent gaps g,g+1, the only potentially unequal evaluations are x=g+1,g+2. At the former, C(g)>=max(0,C(g+1)-1); at the latter, C(g)+1>=C(g+1). Both follow from unit increments. Chain adjacent comparisons.

Suppose two histories have count functions C>=D and agree on the first p high positions; equivalently min(p,C(x))=min(p,D(x)) for all x. For an A step of C, C(g)=0 so D(g)=0 and both are A. They then agree on the first p+1 highs: for x<=g+1 both updated counts are zero, and for x>=g+2 both add one to their old counts evaluated at x-2. For a B step, if p>=1 then D(g)>0 by truncation, so both are B; after (4) they agree on the first p-1 highs (subtracting one with truncation, leaving the old count unchanged at g+1, or adding one all preserve that truncated equality). Domination holds throughout.

Call a sign suffix ballot if every initial part of it has at least as many As as Bs. At an A position t whose following suffix is ballot, replace the original A gap a by ANY B gap b of the common parent at order t-1; all other gap numbers remain unchanged. The new state has count D<=C by the gap-order fact. Initially p=0; through the unchanged suffix, maintain agreement on at least p highs, increasing p on every A and decreasing it on every B. The ballot condition ensures p>=1 before each B, so the signs of all subsequent steps are exactly preserved. Previous signs are unchanged by construction. Thus the resulting history differs in its sign word only by this A→B flip. This argument works with every valid parent and every admissible replacement B gap; it does not assert that the two final states are identical.

For any full sign word w of length n let H(w) be its number of gap histories (zero if infeasible). For a suffix-safe flip at one-based step t>=2 let w' denote the new sign word. Partition histories by the complete gap vector outside step t. For each such fixed vector having at least one source history, the parent at step t is fixed. It has h=h_1<=t A choices (there are t-1 zeros) and 2t-1-h>=t-1 B choices. If a valid A choice gives w, all the B choices give w' with this same outside vector, by the preceding proof. There are at most h source choices. Summing over the disjoint outside vectors proves

    t H(w') >= (t-1) H(w).                                  (5)

One can use the sharper parent-specific factor (2t-1-h)/h before summation. The first compulsory A is excluded from all our flips.

## 3. Exact weighted normalized matching on cyclic sign words

The following purely binary-word lemma is useful beyond parking. Positions are labeled 1,...,N, with their ordinary cyclic order; words are NOT quotiented by rotation. Let a=N-k and k count As and Bs, with a>k. There is a directed weighted graph from all words of rank k to those of rank k+1 such that each edge flips a single A whose linear following suffix is ballot. All edge weights are positive integers; the outgoing weight sum at every source is a, and the incoming weight sum at every target is k+1.

Proof. Give A increment +1 and B increment -1. Call an A a cyclic survivor if all prefixes of the circular sequence starting just after it, excluding the A itself, have nonnegative balance. There are exactly r=a-k>0 survivors. To see this, rotate the word at a minimum of its prefix heights so the rotated word is ballot (when wrapping, the positive total surplus is added). In its ordinary stack matching of A with later B, r unmatched As remain. For each unmatched A, the entire linear suffix after it is ballot, and appending the initial segment of the ballot rotated word is still ballot. Conversely a matched A fails the circular condition already at its matched B. Thus the definition is independent of the chosen rotation. Between successive survivors the intervening circular blocks are balanced ballot words: in the ballot linear representation, the matched factors between unmatched As are Dyck words, and the terminal and initial Dyck blocks concatenate at the wrap. In particular every survivor is safe for the actual linear suffix in the original word.

For each survivor u, flip it to B. If r>=2, let v be the preceding cyclic survivor (distinct from u), and D the Dyck block between them. Give this edge weight 1+#Bs(D). If r=1, use the whole complementary circular Dyck block as D and weight 1+k. In either case the outgoing total is r+k=a, since the blocks partition all Bs.

We verify incoming sums, including both near-midpoint cases.

* r>=3. The flip merges v,D,u into a primitive Dyck factor A D B. All other survivors remain, and the cyclic Dyck blocks of the target are formed by replacing the two survivors and their intervening block by this primitive factor in a larger Dyck block. Every target has surplus r-2>=1 and unique survivor/block decomposition. Within its Dyck blocks, factor each into primitive Dyck words (cut at returns to zero). The inverse flips are precisely the final B of each such primitive factor P=A D B: flipping it back to A yields two successive cyclic survivors, its opening A and the flipped A; the intervening block is D. This statement follows directly by the concatenation of the balanced blocks and the survivor characterization above. The incoming edge weight is #Bs(P), and these factors partition all k+1 Bs. No rotation multiplicity occurs because positions are labeled.
* r=2. The target is balanced. Define its cyclic primitive Dyck factors by cutting at all global-minimum vertices of the circular height walk (heights are defined up to an additive constant, so the cuts are canonical). Between consecutive such vertices is a primitive Dyck word. The same inverse construction works at every factor's final B: after flipping, its opening A and new final A are the two survivors, with its interior between them; the complementary factors are a balanced Dyck block. Conversely the source with two survivors yields precisely a primitive factor of the target, since rotating at v gives A D B followed by the other balanced block. Incoming weights again count every B exactly once.
* r=1. The target has total balance -1. It has exactly one B whose complementary circular sequence, starting after that B, is Dyck. Existence: take the first global-minimum vertex of any linear prefix-height sequence, and rotate just after it. Until the wrap, all proper prefix heights are nonnegative; after wrapping they are H_i-H_min-1>=0 for vertices before that first minimum (integer heights strictly above H_min). The final increment is B and the preceding N-1 increments form a Dyck word. Uniqueness: if two B positions both had this property, each open circular segment between them would have balance at least +1 (its following B must not make the prefix negative), whereas their balances sum to +1 after removing the two Bs. Contradiction. Flip that unique B to A to obtain the unique preimage survivor. Incoming weight 1+k=k+1.

This proves the lemma in all cases 2k<N, including N=1 and r=1. The graph gives a normalized matching with integral multiplicities, not a heuristic uniform-random assumption.

## 4. Summation and the growing-defect consequence

Fix the first K signs p and the length N=n-K suffix. For any source suffix w of rank k, let H_p(w) count its full histories. For each cyclic edge w→v of weight e, its changed position t in the full word satisfies t>=K+1. The suffix-safe bound (5) gives (K+1)H_p(v)>=K H_p(w), since (t-1)/t>=K/(K+1). Multiply by e and sum all graph edges. The row/column identities in Section 3 give exactly (3). For total rank j with 2j<N, partition by all length-K sign prefixes p. If r is the rank of p and r<=j, use (3) at k=j-r. The factor (N-k)/(k+1) is decreasing in k and hence at least (N-j)/(j+1). Every target with r<=j is counted once; targets with r=j+1 contribute additional nonnegative terms. This proves (1).

If K>=1, j+1<=K^2 and n>=2j+2K+2, then n-K-j>=j+K+2. Therefore

    K(n-K-j)-(K+1)(j+1) >= K^2+K-(j+1) >= K > 0.

The hypotheses 2j<n-K and K<n hold. Coefficients b_j(n) are positive in this range: e.g. choose a boundary gap at every step after the compulsory first, where the last A and first B give identical next states, so any specified sign sequence with first A is feasible. (At h_1-1 the new high pair straddles the old first high shifted by two, yielding high list h_1+1,h_1+2,h_2+2,...; at h_1 the old first is cleared and the same list remains.) Thus (1) is strict, proving (2). Taking K=ceil(sqrt(j+1)) supplies the stated uniform half-row-minus-square-root regime.

For comparison, simply matching A with later B in the ordinary linear word gives at least n-2j unmatched A positions. Using weights 1/t per source/target gap replacement at one-based step t, summing over all such positions, and bounding incoming weight by j+1 gives the weaker inequality (j+1)b_(j+1)>=(r-H_r)b_j for r=n-2j>0, where H_r=sum_{t=1}^r 1/t. The cyclic weighting is what improves the threshold from approximately n/3 to n/2-O(sqrt(n)).

## 5. Reproduction, proof scope and remaining work

[Lean](../sims/CyclicUpperTail100.lean) blob 1d9e3949c607408bf8c9591b4cf769755df036ee, Lean 4.36.0-rc2 with Std. Fourteen named kernel reports PASS, only propext, Quot.sound and Classical.choice. The formal theorems valid_mono, update_valid, update_dom, gap_adjacent, gap_dom, agree_zero, agree_positive, agree_up, agree_down, suffix_preservation and safe_toggle prove the full arbitrary-length abstract cumulative-count coupling. gap_ratio, sufficient_strict and source_weights check its scalar and source-block arithmetic. The cyclic survivor inverse classification, exact finite double count and original parking correspondence are analytic (not claimed end-to-end Lean). [Axiom log](../sims/CyclicUpperTail100.log) 66df0a07529ec3b6cb74439dff01f76fd89da286.

[Exact checker](../sims/cyclic_upper_tail100.py) 368f5e449700d5e09f8a2e116b4252ffa0a46b1d; Python standard library. Run python3 cyclic_upper_tail100.py --flow 15 --literal 7 --words 10. Exact PASS: 30,414 cyclic source words, 43,893 targets and 98,253 weighted edges through N=15; 146,600 literal histories with actual greedy parking and 742,788 suffix-safe replacement checks through n=7; 6,819 per-sign-word inequalities and all resulting row inequalities through n=10. The diagnostics test all midpoint cases and no numerical approximations enter them; they are not the all-order proof.

Novelty relative to the present dossier: A100's prior fixed-j results did not imply any growing-j monotonicity; the new weighted flip argument does not repeat those calculations or A19's minimum-state support theorem. Independent nonauthor review of the cyclic inverse and count comparison is invited. External priority is not adjudicated here. No new verified-original increment. To extend toward full P47, the remaining key challenge is to allow a positive density of B steps in a safe suffix beyond the current A/B ballot criterion, or use a separate central coefficient argument. State domination holds even across a sign change, but a general B→A change in the future can destroy the one-unit deficit increase; it is not valid to assume all A steps can be toggled freely.
