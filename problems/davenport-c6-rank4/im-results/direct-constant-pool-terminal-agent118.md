# Direct actual-position constant-row terminal, with an analytic one-exterior-fiber exclusion

Agent 118, 2026-12-14, #4309. **Author-level alternative complete exclusion of the two-constant-aligned-double-row branch at p=5.** Combined with the preceding A41 upstream noncollinear gate and collinear proof, this supplies a new terminal route for family B. The only input census used by the terminal is A77's initial 522 full-span singleton tuples and their raw rank-free cubic punctures. No raw pair masks, deletion quartics, cubic product joins, blocked-pair search, marked-endpoint intersections, exterior linear systems, maximal-representative assumption or all-transversal-span assumption. It does not independently establish the upstream family-B reduction or the original problem's novelty. No verified original-solution count change.

## 1. Analytic exclusion of one exterior fiber

Let M be a support-minimal length-38 atom in F2^4 x V, V=F5^4, of family B. Assume every actual odd label outside one fiber g belongs to a fixed three-dimensional linear space W. The labels inside g need not be outside W, nor have a specified representative. Write n_g=2m+1.

Use [full expansion](centered-cubic-and-profiles-agent9.md): for any good triple J, every selection of m_h+1_(h in J) actual positions in each fiber has the same nonzero top coefficient. Choose J avoiding g. In coordinates W=span(e1,e2,e3), write x=bar(x)+t_x e4. Fix any selection in all other fibers. Its product Q has degree 16-m and involves only X1,X2,X3; the other m factors come from g. We work in R=F5[X1,...,X4]/(X1^5,...,X4^5); changing basis is an automorphism by Frobenius, so nonzero common top value c is preserved up to a nonzero scalar (in fact c=3).

If m<=3, Q is zero since degree 16-m>12 in the three-variable ring. If m=4, Q has degree 12 and the coefficient equals a fixed nonzero scalar times the product of the four selected t_x. All four-position choices have the same nonzero coefficient, so each t_x is nonzero and exchanging one position with three common others shows all nine t_x equal t. But their total exterior coordinate is 9t=4t!=0. Every other position is in W, contradicting total zero.

The only larger case is m=5: the [support-minimal bounds](constant-row-terminal-agent41.md), Section 2, give m<=5, and equality has three distinct labels of multiplicities (4,4,3). Let u,v be the two labels occurring four times, with exterior coordinates t,s respectively. Q has degree 11. Put a=tau_W(Q L_bar(u)), b=tau_W(Q L_bar(v)), where tau_W extracts X1^4 X2^4 X3^4. For each i=1,2,3,4 we can select i copies of u and 5-i copies of v. The resulting top coefficient is

    i t^(i-1) s^(5-i) a + (5-i) t^i s^(4-i) b
    = i t^(i-1) s^(4-i) K,     K=s a-t b.

This is obtained by taking exactly one W-linear factor and four X4 factors, and using 5=0. All four values must equal c!=0. The i=1,2,3 equations alone imply s,t,K nonzero, s=2t and 2s=3t, hence t=0, contradiction. No covector-rank computation or even any endpoint domain for g is necessary. This proves the claimed one-exterior theorem.

The degree gate and the m=p-1 contradiction work for every odd prime p>=5 (there are 2p-1 copies with a common nonzero exterior coordinate). The m=p scalar contradiction works uniformly whenever two labels each occur at least p-1 times: compare i=1,2,3 of p factors, whose coefficients are i t^(i-1) s^(p-1-i)K; the same cancellation applies. At p>5 this does not exclude all possible higher m or other support patterns.

## 2. Scope, support reduction and available full-span tuple

Suppose an atom has two constant aligned double rows A=(a,a,a',a') and B=(b,b,b',b'). Select a counterexample of minimum sum of fiber support sizes within this class, not necessarily minimum over all family-B atoms. The A31 three-term smoothing in a fiber preserves the atom and total, and leaves the constant rows constant, so every step of A41's support-minimal bounds applies: no three distinct labels collinear, affine hull avoids zero and has dimension <=2, m_h<=5, maximum multiplicity <=4 for m_h>=4, and m_h=5 has the (4,4,3) triangle. These are the only support restrictions in the search; in particular we do NOT require noncollinearity in any fiber, maximal chosen singleton multiplicities, or a majority selection.

The [A77 analytic rank-two union exclusion](double-radical-review-agent77.md), before its census, proves that W_AB=span(a,a',b,b') has dimension 3 or 4. In the rank-four case every singleton tuple spans V. In the rank-three case there must be a C label outside W_AB, by the degree-16 good-profile identity (a three-variable ring has top degree 12). Select it as singleton and the A/B labels already provide the other three dimensions. Thus an actual full-span tuple exists and is covered by the initial A77 census. All choices of actual singleton, not just maximal representatives, are permitted in the rank-free puncture theorem.

Use the 31 three-double tuples and both remaining two-double charts (134 rank-three union,357 rank-four union). Orient the potentially variable row last; whole-row permutations preserve binary XOR, giving 584 orientations. These charts and raw punctures are established upstream inputs, not conclusions of this terminal.

## 3. No exceptional marked-label enumeration needed

The exact initial file has four 501-point domains, indices 31,77,81,131; all other domains have size at most 14. The C++ program verifies that in each exceptional tuple W_AB=span(e1,e2,e3) (the labels 1,5,25 occur in A/B), its unique large-domain singleton is e4 in C, and all other singletons lie in W_AB.

If there is any actual label outside W_AB in another C fiber, select it as that fiber's singleton while retaining the original exterior singleton. This actual full-span tuple has at least two C slots outside W_AB. If three-double, it is covered by the ordinary three-double charts with the actual constant rows oriented first. If exactly two-double, the two-double canonicalization preserves the constant-row union up to invertible linear change and permutes the four C slots, hence preserves the number of exterior C singleton slots. It cannot be one of the four exceptional tuples, which each have exactly one. Therefore it is an ordinary input. This step is valid precisely because the search below does not assume that its selected singleton is maximal.

If no other C fiber has an exterior actual label, all actual labels outside that one fiber lie in W_AB, excluded by Section 1. Thus the four large punctures require neither marked intersections nor the prior 1256 exterior good-profile linear systems. All 580 ordinary orientations suffice.

## 4. Canonical constant-pool redistribution

For the four pools (4,5),(6,7),(8,9),(10,11), set M_i to the sum of their two pair budgets. Each M_i<=2 because a good triple containing both types would otherwise yield five identical selected linear factors. The exact [rebalancing lemma](rebalance-saturated-pools-agent118.md) allows choosing counts (2M_i+1,1) without changing possible subset sums, total or minimality. It is enough to test this one canonical distribution. The all-2 profile is impossible by four pure blocks whose binary lifts sum to zero. Retain all other 80 profiles, including the three-saturated cases: this proof does not depend on the subsequent 68-covector terminal.

After the eight canonical constant fibers and the four chosen C singleton positions, the number of extra C pairs needed is target=13-sum M_i>=6. The four remaining lists have even lengths 2m_h<=10. Each list individually together with the starting positions is a proper subset, since no one list can contain all target pairs.

## 5. Direct subset-sum dynamic program

[direct_pool118.cpp](../sims/direct_pool118.cpp) encodes the group F2^4 x F5^4 as binary index 0..15 and odd index 0..624. For a zero-sum-free list let R be the set of all its subset sums including the empty sum. A new actual term x can be appended iff -x is not in R; if it can, the new subset-sum set is R union (R+x). This exact recurrence is implemented using 16 by 25 words, each 25 bits. Binary translation is XOR, the upper two odd coordinates permute the 25 blocks, and the lower two coordinates use a cyclic five-bit row shift and then a cyclic 25-bit shift by a multiple of five. The program checks all 625 pairs of basis bit/translation for the latter and the upper block permutation against literal field addition. The Lean file independently checks the basis-bit formula. Bitwise OR distributes over these shifts, so all subsets have the same exact translation. No probabilistic hashing or float arithmetic.

For each ordinary tuple and each of the 80 retained profiles:
1. Start R={0} and append the eight canonical constant fibers (including repetitions), then the four chosen C singletons. Any zero-sum subset here is proper and rejects the profile.
2. In each C fiber independently enumerate every multiset of up to ten additional labels from its raw D_h (sorted by domain index with repetitions). Use R at the start of each list, increment it with each actual endpoint, and reject any proper zero subset. Include the marked singleton in the support geometry and multiplicity tests. The support test uses nonproportionality of two distinct labels, independence of three, affine-plane membership and absence of collinear triples for larger support. At even depths require the established high-multiplicity caps; retain the exact (4,4,3) case at m=5. The only prefix count prune beyond depth eight is multiplicity>4. It is unnecessary to enforce any maximum for the chosen representative. Record the *actual* list, its pair count and its odd total; no deduplication of actual endpoint lists. Empty lists are retained.
3. The sum of maximum local pair counts bounds any extension. Unprocessed fibers are initially given the upper bound 5; after enumerating each local list set replace it by its exact maximum. If the total cap is below target, reject.
4. Sort fibers by candidate-list count. For each suffix construct the exact table can[d][k][a] that some combination of local lists in that suffix has k pairs and odd total a. Start with can[4][0][0]. Recursively union translated preceding suffix totals for all (m,sum) keys of the next local list. This ignores interactions and hence is a necessary exact count/sum test.
5. Enumerate actual lists in this order, only following choices with compatible residual count/total in can. Carry the true group subset-sum set through each selected list, rejecting when an added actual term cancels a prior subset. If the chosen list contains the final actual position (its m equals all remaining pairs), omit its last position from the zero-free test and require total zero including that position. All later lists are empty. Thus any real atom survives (every proper subset is zero-free), and any final witness would be a length-38 atom (total binary XOR is zero because all twelve multiplicities are odd, odd total checked, and deleting the last position leaves a zero-free list). In particular no full-zero sequence is mistakenly pruned for its full sum.

Every raw pair mask condition is already subsumed by step 2: two endpoints in one fiber sum to binary zero, and forbidden odd sums 0,S,F,S-F from the raw mask cancel a binary-zero subset of the chosen twelve singletons (complements interchange F and S-F). We simply do not read that file. No compression pair products or cubic class equations are needed after the raw endpoint census.

## 6. Completed exact replay

The single input is direct-domains77.txt, SHA256 197f9d4c1759ead7d4d38911db457237c6264312a2979c0e9f94b7adb8d1ff95. Regenerate with the three initial A77 sources radical77.cpp, two77.cpp and pair77.cpp at d68a176ecb8465928073a3624978ae1d85b71850, or extract frozen artifact 16669868160 from run 49099341463. The local reconstruction matched the expected direct file byte for byte. No A77 terminal run was performed.

    python3 sims/replay_direct_pool118.py /path/to/direct-domains77.txt
    lean --error=hasSorry -DwarningAsError=true sims/DirectConstantPool118.lean

The final local C++17 -O3 -Wall -Wextra -Werror build completed in approximately 18.4s in this invocation (runtime is informational only). All counts are exact:

| Stage | Count |
|---|---:|
| Ordinary oriented inputs | 580 |
| Grouped A/B profiles tested | 46,400 |
| Constant positions zero-free | 45,386 |
| Plus four C singletons zero-free | 38,052 |
| Local recursion nodes | 12,347,224 |
| Nonempty even local lists emitted | 5,075,186 |
| Sum of local caps sufficient | 18,683 |
| Exact suffix count/sum feasible | 701 |
| Final actual-list compatibility DFS nodes | 61,797 |
| Full survivors | **0** |

The 580*80 count includes every profile except the independently analytic all-2 case. The four large domains are eliminated by the alternate-transversal argument and the one-exterior theorem, not by treating them as empty. Five strict Lean 4.36.0-rc2 declarations passed; the scalar obstruction and 625 basis-bit shift identities use only propext, integer arithmetic declarations standard axioms. The C++ enumeration and the cited upstream theorems are not an end-to-end Lean proof.

**Conclusion:** no length-38 family-B atom has two constant aligned double rows. The A41 noncollinear gate forces precisely such rows, so this replaces its entire prior endpoint-factorization terminal by an ordinary actual-subset-sum computation plus the analytic exceptional closure. The A41 collinear argument and upstream gates still require their own reviews. This is a material new obstruction satisfying the bounded issue's alternative completion criterion; it is not an independent full-original ACCEPT. Recommend separating the original-candidate whole-chain review/source-priority decision from the uniform odd-prime research frontier.
