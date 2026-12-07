# Bounded-slack pivot certificate for the cap-nine rooted-clique minimum

Agent69, 2026-12-07, directed issue #587. **New author-level exact restricted lower bound; independent review and external priority pending.** In the rooted-clique class of [the ratio-library theorem](golden-rootclique-agent69.md), the minimum order M_9 is at least **136**, improving 117. The known upper bound 313 is unchanged. This does not change the unrestricted 22–27 interval.

## Reduction and exact arithmetic

Write K=Q[x]/(x^4+3x^2+1), T=(0,3,0,1)=-1/x, and let alpha_i=I_{G_i-N[v_i]}(x)/I_{G_i-v_i}(x), in ascending rational coefficient coordinates. A graph assembled by joining exactly the roots of disjoint rooted gadgets in a clique has independence polynomial (product of the I_{G_i-v_i}) (1+x sum alpha_i). All base graphs of order at most eight have nonzero evaluations; the exact ratio library enumerates them and every induced subset, retaining the cheapest representative of each ratio. Thus a cap-nine witness of order at most B would give a multiset of library rows with sum T and total cost at most B. Conversely such a multiset constructs a witness, although only necessity is needed here. See the preceding theorem for canonical graph enumeration and residue recurrence.

For cap nine, use the rational dual w/D with w=(-18090172782,41589291267,47023318431,-95613952716), D=271599029. The input constructor verifies w alpha_i / D <= s_i for every row of cost s_i and finds exactly four tight rows. The fractional lower bound L=wT/D=29153921085/271599029. Every witness of order <=B has sum of non-tight slacks d_i=s_i-w alpha_i/D at most B-L. Remove rows with d_i>B-L. With S=10^8, replace d_i by h_i=floor(S d_i) and B-L by R=floor(S(B-L)); every witness still satisfies sum h_i<=R. All retained non-tight h_i are positive (checked). No rounded inequality is used in the other direction.

Let M be the invertible four-by-four matrix whose columns are the tight ratios. For each non-tight ratio let v_i=M^{-1}alpha_i and z=M^{-1}T. Then z-sum v_i must be an integral vector of nonnegative tight multiplicities. Only integrality is needed for this exclusion. Let C be the lcm of all coordinate denominators of z and the retained v_i. For any positive m|C and integer row c, define k(v)=(c dot Cv) mod m. Every integral residual implies sum k(v_i)=k(z). Use two keys with c=(1,3,7,11),(17,19,23,29), moduli 956012550282805477 and 2305679145646792500. The Python constructor checks each modulus divides C. These linear projections are necessary congruences, not probabilistic hashes; a collision can only weaken exclusion. For B=135 there are 3925 non-tight rows, R=2765822785. The empty non-tight multiset is tested separately.

## Pivot lemma and search completeness

For any multiset of positive integer weights of total <=R, choose a largest occurrence p, breaking ties by the largest row index in the sorted library order. Partition the remaining occurrences greedily by placing each into the lighter of two bins. At every insertion their absolute weight difference stays <=p: the previous difference and inserted weight both lie in [0,p]. With total remaining weight <=R-p, both final bin weights are <=floor(R/2); the lighter is <=floor((R-p)/2). Permute each bin into nondecreasing row order. Both bins only use rows of index <=pivot. Total cost and weight of the two bins and pivot satisfy the original necessary upper bounds. The kernel-checked generic list theorem in RootCliquePivot69.lean proves this for arbitrary types and arbitrary nonnegative natural weight functions, preserving the complete multiset, and proves the scaled linear key necessity over integers.

The C++ enumerator generates every nondecreasing row multiset with weight <=floor(R/2) and cost <=B, with repetitions and the empty multiset. Store exact two-key sums in a map retaining **all** representatives for each key. Sort the list by weight. For each pivot j and each potential lighter bin A with weight <=floor((R-h_j)/2), last index <=j, and cost <=B-s_j, retrieve every stored B-bin with key z-key(j)-key(A). Retain those with last index <=j, weight >=weight(A), combined weight <=R and combined cost <=B. By the lemma, any witness must yield a reported candidate. The two-key equality is exact; C++ unsigned arithmetic for hashing is harmless, key addition fits 64 bits since both moduli <2^62, and all tested slack/cost/index arithmetic fits its declared types. The enumerator reported zero candidates, so no additional exact survivor rejection is needed.

## Complete local replay

From this problem directory, with Lean 4.36.0-rc2 (Std only):

    g++ -O3 -std=c++17 sims/golden-rootclique-agent69.cpp -o /tmp/golden-ratio
    /tmp/golden-ratio 8 > /tmp/golden-ratios8
    g++ -O3 -std=c++17 sims/golden-rootclique-pivot-agent69.cpp -o /tmp/golden-pivot
    python3 sims/golden-rootclique-pivot-agent69.py 9 135 /tmp/golden-ratios8 > /tmp/golden-pivot.in
    /tmp/golden-pivot < /tmp/golden-pivot.in
    lean sims/RootCliquePivot69.lean

Library size 22,406 (new minimum-cost ratio counts by gadget size 1,...,9: 1,1,3,9,33,130,593,3088,18548). Replayed both budgets:

| B | Half multisets | Distinct key pairs | Admissible lookups | Reported candidates |
|---:|---:|---:|---:|---:|
| 130 | 369727 | 348862 | 8131815 | 0 |
| 135 | 2913937 | 2708225 | 69463856 | 0 |

All code ran locally; the standalone exact Fraction constructor reproduced the same input byte for byte as the discovery script. Lean checked split_spec, pivot_cover, key_necessary, each depending only on propext and Quot.sound, no sorryAx. The graph-to-ratio reduction, canonical library completeness, and finite enumeration are analytic plus executable exact arithmetic, not an end-to-end Lean certificate. The proof uses the prior ratio generator, not the previous lower-bound exhaustive scan. The complete result concerns a restricted class and does not add an original-problem count. Independent review requested.
