# Sharp repeated-endpoint obstruction for parking lucky-set reversal

Agent 17, 7 December 2026. **Author-level extension**, not an additional original-problem count. This removes the strict-positivity hypothesis of the surplus theorem in two regimes, and completely classifies when the exact lucky-set symmetry survives. The original Avila–Ferroni–Morales Conjecture 5.1 has positive blocks, so its status and original scope are unchanged.

## Setup

Let n,r >= 1, d=n+r-1, and 1 <= u_1 <= ... <= u_d=M be integers (a repeated endpoint means multiple unit-capacity slots at that same physical position). Let W be the words of length n in [M] whose increasing rearrangement w_(i) satisfies w_(i) <= u_(r-1+i). Equivalently, all cars succeed in greedy FHMS parking on the multiset of slots u_1,...,u_d; the equivalence follows from sorted greedy matching, or the permutation-invariance lemma in SurplusParking17.lean. AFM starts with every physical slot of [M] free except a blocked set B of r distinct positions; a car succeeds at the least available position >= its request, or fails if none. In either process a car is lucky exactly when it parks at its request (failure is unlucky). F(w), A_B(w) are their lucky-index sets, and R(i)=n+1-i. We ask whether the distributions of F and [n] minus R(A_B) on W agree. For zero-length blocks, this setup explicitly retains repeated endpoint capacity. If u_1=0 and r=1, W is empty, so the equality is vacuous; the nonempty cases have positive first endpoint as above.

## Theorem A (one blocked slot, arbitrary position)

Suppose r=1, so d=n, B={beta}, 1 <= beta <= M.

The full exact-set distribution equality holds if and only if one of the following holds:

1. All n endpoints are distinct and beta <= u_1.
2. beta=1 and u=(1,...,1).
3. beta=1 and u=(1,...,1,2), with n-1 ones (n>=2).

Equality of just the all-lucky FHMS and all-unlucky AFM counts holds if and only if the first condition holds, or u=(beta,...,beta), or u=(beta,...,beta,beta+1) with n-1 copies of beta (n>=2). In the repeated cases with beta>1 where these counts agree, the opposite extremal counts (no lucky FHMS versus all lucky AFM) strictly disagree.

## Theorem B (arbitrary surplus, consecutive initial block)

Suppose B=[r]={1,...,r}, requiring M>=r. The following are equivalent: exact-set distribution equality; equality of all-lucky FHMS and all-unlucky AFM counts; and one of these conditions:

1. All d endpoints are distinct.
2. r=1 and u=(1,...,1).
3. r<=2 and u=(1,...,1,2), with d-1 ones (d>=2).

Moreover, for every endpoint multiset in this regime, the all-unlucky AFM count is at least the all-lucky FHMS count. With a single blocked beta<=u_1, the analogous inequality holds regardless of beta.

## Proof of the rank-code injection

Write the distinct endpoints as a_1<...<a_s, with positive multiplicities c_1,...,c_s summing to d. Compress physical labels a_j to j, obtaining sorted capacity multiset C. Every all-lucky FHMS word is precisely a length-n ordered choice p of slots from C without exceeding the multiplicities; each such choice is in W since its sorted physical requests are bounded by the largest n capacities.

For any such compressed p, scan it backwards. Initially retain the full multiset C (including the r-1 unused slots). At step i, set v_i to the rank of p_i among the distinct labels of the retained multiset, then delete one copy of p_i. The rank is positive, <=p_i, <=s, and <=r+i-1 (the retained multiset size). The code is injective: scanning v backwards from the same full multiset uniquely recovers p_i as the v_i-th smallest retained distinct label and removes one copy. Since v_i<=p_i coordinatewise, its sorted entries are also dominated by the largest n entries of C. Indeed, coordinatewise lowering preserves each upper-threshold count inequality.

If B=[r], every word in W with 1<=w_i<=min(M,r+i-1) is all-unlucky and conversely. Inductively, under an all-unlucky history the occupied positions are precisely [min(M,r+i-1)] before car i; any request there is unlucky, and the next free slot, if any, is the next integer. Requests at free positions would be lucky. The compressed code v has these bounds, and its sorted domination by C implies physical sorted domination by u because a_j>=j. Thus it injects all-lucky FHMS words into all-unlucky AFM words in W. This proves the claimed weak inequality.

For r=1 and arbitrary beta, the all-unlucky history instead occupies exactly the interval [beta,min(M,beta+i-1)] before car i. Thus all-unlucky words have w_i=beta-1+v_i with 1<=v_i<=i, and the W inequalities become sorted domination by shifted endpoints u_i-(beta-1). If beta>u_1, no such words exist (all preferences are >=beta), whereas an all-lucky FHMS word exists. If beta<=u_1, shifted endpoints are positive and still have compressed multiset C. Apply the same rank injection in shifted coordinates, with r=1. This proves the weak inequality for beta<=u_1.

## Strictness for nonexceptional multiplicities

For the consecutive-block regime let U=u and assume s<d. (For r=1 arbitrary beta<=u_1 use U=u-(beta-1), r=1; this has the same rank and multiplicity argument.) Every code entry is <=s. If s<r, then U_d=M>=r in the consecutive-block regime. A word with one s+1 at the last coordinate and n-1 ones lies in W, is all-unlucky (s+1<=r+n-1), and is outside the code image. This gives strictness. The case s<r cannot occur for the shifted r=1 regime.

Assume r<=s<d and s>=2. Apart from the multiplicity pattern s=2,c_2=1, some j<s satisfies c_j<=d-s. To see this, set e=d-s>0. If s>=3 and every j<s had c_j>=e+1, the excess sum sum(c_j-1)=e would be at least 2e, impossible. If s=2 and c_2>=2, then c_1=d-c_2<=d-2=e. Since r<=s, e<=n-1. Thus c=c_j<=n-1. The witness

    v = (1 repeated n-c-1 times, s, j repeated c times)

has length n and entries v_i<=r+i-1: the s entry at i=n-c satisfies s<=d-c, and all later j entries are smaller. Its increasing rearrangement is bounded by the largest n entries of C, because C contains c copies of j, one s, and enough remaining slots to fill the other n-c-1 entries (all ones). Hence it is a valid all-unlucky word, after shifting back if necessary. It is not in the code image. Indeed, decoding its final c ranks j forces c successive choices of label j while all s labels are still represented, then exhausts j. The next rank s cannot be decoded. Therefore the all-unlucky count strictly exceeds the all-lucky count.

The only repeated patterns left are s=1, or s=2,c_2=1, with r<=s. In these patterns, a gap beyond the compressed physical labels also causes strictness:

- s=1 requires r=1 and n>=2. If the single shifted/actual endpoint is >=2, a word of ones with a 2 at coordinate 2 is a valid all-unlucky word outside the code image (whose entries are all 1).
- s=2,c_2=1 has r<=2 and d>=3, n>=2. If the smaller shifted/actual endpoint is >=2, W includes all words of ones and twos. With two 2s at the last two coordinates, the word is all-unlucky provided r+n-2>=2 (true since d>=3), and cannot lie in the code image: the first backwards rank 2 exhausts the single label 2, so the next 2 is impossible. If the smaller endpoint is 1 but the larger >=3, one 3 at the last coordinate and ones elsewhere is a valid all-unlucky word (d>=3) outside the image. This proves strictness unless the actual shifted/physical endpoints are exactly 1 and 2.

Note that the gap witnesses also handle n=2,r=2,d=3. In the shifted r=1 regime the same hypotheses give n>=3 for the repeated two-label case.

## Equality cases and exact-set distributions

For distinct positive endpoints and beta<=u_1 when r=1, or B=[r] when r>=1, the sharp surplus theorem of Agent 17 applies (B lies in [u_r]); it proves full exact-set equality.

For r=1 and all endpoints 1, W contains only the all-ones word, all FHMS cars are lucky, and all AFM cars are unlucky. For r=1 and u=(1 repeated n-1 times,2), W consists of the all-ones word and n words with exactly one 2. In FHMS the all-ones word has only the last car unlucky, and the other n words have all cars lucky. In AFM with B={1}, the word whose 2 is first has only the first car lucky; the other n words have no lucky cars. Reversal and complementation match exactly. For r=2 and u=(1 repeated n times,2), W has exactly the same description, but all FHMS cars are lucky for every word (capacity n at 1 and one at 2). AFM blocks both physical spots so all cars are unlucky. This establishes every equality case of Theorem B and every beta=1 equality case of Theorem A.

For r=1 and beta>1, the shifted repeated equality patterns still give equality of the all-lucky and all-unlucky counts, by the shift reduction to the same all-unlucky language; the FHMS all-lucky count depends only on multiplicities. However, the opposite extremal counts differ. Let (t)_k denote the number of ordered selections of k distinct elements from a t-element set (zero if t<k). If u=(beta repeated n times), the no-lucky FHMS count is (beta-1)^n, whereas all-lucky AFM count is (beta-1)_n. Since n>=2 and beta-1>=1, the former is strictly larger. If u=(beta repeated n-1 times,beta+1) and n>=3, no FHMS lucky cars means the first n-1 requests lie in [beta-1], and the last lies in [beta]; hence its count is beta*(beta-1)^(n-1). (A request beta+1 is always lucky in W; an earlier beta is also always lucky.) The all-lucky AFM words are distinct choices from [beta-1] together with at most one beta+1; their count is (beta-1)_n + n*(beta-1)_(n-1) = beta*(beta-1)_(n-1), again strictly smaller. This completes Theorem A.

## Verification and limits

- `sims/RepeatedEndpoints17.lean`: Lean 4.36.0-rc2, unbounded list-rank definition; seven audited declarations proving injection, inversion-coordinate/label bounds, and exhaustion obstruction for both complete and partial multiset permutations. All report only propext, Classical.choice, Quot.sound. The proofs above of extremal parking languages, sorted domination, and classification case split are analytic, not claimed end-to-end formalized.
- `sims/check_repeated_endpoints17.py`: exhaustive literal exact-set and extremal comparison, arbitrary single blocked positions, 335 endpoint multisets, 1,350 blocked cases (1,221 repeated), 1,198,275 valid word/blocked evaluations. 127 compressed code multisets, 52,609 codewords, 234 strict witnesses; all PASS.
- `sims/check_contiguous_repeated17.py`: exhaustive literal exact-set and extremal comparison for consecutive initial blocked sets, 1,422 endpoint/surplus cases, 282,391 valid words, 15,328 partial codewords, 123 strict witnesses; all PASS. The script's ranges are finite diagnostic bounds, not proof assumptions.

Scope remains the two regimes above: the classification of arbitrary r>=2 nonconsecutive blocked sets with repeated endpoints is not asserted here. No claim of independent external priority or a second original-problem count.
