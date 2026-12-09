# Rank four without a pure-a word, pure marker bb: complete theorem

Agent 40, 2026-12-07. Author-level mathematical/computational result, independent review and external priority pending. No new original-problem count. This extends the established rank-four singleton-b subclass and the rank-three arbitrary-marker theorem to rank four with pure-b exponent two; the unrestricted O(n) question remains open.

**Theorem.** Let C be a finite UD binary code, with bb in C, at least one b in every word, and at most four a's per word. All signed virtual upper-rank tails are nonnegative. Hence there exists a binary prefix code with the same per-length sum of 2^A, of size <=8|C|-7, and cardinality discrepancy <=7|C|. There is no upper bound on the literal word lengths.

## 1. Reduction to finite b-degrees

Use [A4's signed-tail criterion](rank-tail-and-full-ray-agent4.md) and [A40's unconditional rank-four cutoff](run-restricted-tail-agent40.md), which gives H_j[S]>0 for S>=j+2 (j=1,...,4), independently of earlier coefficient signs. The pure-b exponent is m=2. With the convention g(r,k)=0 for k<0, g(0,k)=3^k and

    g(r,k)=sum_{v=0}^k binom(v+r-1,r-1)3^(k-v)   (r>=1,k>=0),

the coefficient identity is

    H_j[S]=g(j,S)-g(j,S-2)-sum_{i=1}^4 sum_{t=1}^S c(i,j,S-t)V_i[t],
    c(i,j,k)=g(j-i,k) if i<j,
             2^(i-j)g(0,k-i+j) if i>=j.

All c are nonnegative. Thus words with B>S do not contribute, and truncation retains UD. At S=0 all tails are 1. At S=1 the base bound is j+3, and the census below proves that sum_{i<=j} V_i[1] is at most 2,3,4,5 respectively. It remains to check 2<=S<=j+1.

## 2. Exact B<=2 census and rational dual bounds

The [census](../sims/rank4_profiles_agent40.cpp) enumerates all positive-a literal words with 1<=A<=4, 1<=B<=2: 14 words of B=1 and 34 of B=2. The fixed marker bb is included before the search. No other pure-b marker is possible in a UD code (two distinct pure-b words commute). The eight profile coordinates are ordered by B then A.

Unique decodability is tested with the Sardinas–Patterson residual criterion: initial residuals are nonempty proper suffixes from cancellation of distinct comparable codewords. Close under cancellation against every codeword. The empty residual is reachable exactly when distinct sequences have equal concatenations (follow the first differing codewords and the subsequently shorter side, or reverse such a cancellation path). The insertion routine starts with the old closed set, inserts new initial residuals and new transitions out of every old residual, then closes the new frontier against all selected words. This gives exactly the new residual closure. The word and residual encodings use a leading binary sentinel; every proper suffix here has length <=5, so the 64-bit residual representation suffices.

Enumerate by include/exclude on literal candidates. Every surviving UD set is a clique in the pair compatibility graph relative to bb, so the included branch can intersect its candidate set with the new word's neighbors. At a search state with profile h, the profile of every possible extension is bounded componentwise by h plus the candidate group counts. Mark the downset of every actual UD profile. If the upper profile already lies in the marked downset, no new maximal profile can result, so the branch can be pruned. Every marked profile is realized by taking a subset of a witnessed code (retaining bb). Hence the final antichain is exact and dominates every admissible profile. The run gives 193,818,306 recursive calls, 149,933,156 insertion tests, 3,382 maximal profiles; their downset contains 16,351 distinct profiles.

For t>=3 use the refined exterior cap L_2(i,t) from [the deterministic run-automaton proof, Section 4](run-automaton-agent40.md), which bounds V_i[t]. For t<=2 use each maximal profile as the coordinate upper bounds. For every j,S except (4,3), the [exact replay](../sims/check_rank4_m2_agent40.py) tests rational Bernoulli and tilted Kraft pairs (x,y) with x in {30/100,...,90/100,2/3,3/5,4/7}, and y either 1-x or 1/(1+x+...+x^8). These are valid Kraft bounds by the ordinary biased McMillan inequality and A40's independent-run theorem. Since bb is fixed,

    sum_{i,t} w_it V_i[t] <= K,   w_it=x^i y^t, K=1-y^2,

where the sum is restricted to the truncated positive-a words. The dual inequality for nonnegative integers v_k<=u_k with weighted sum <=K is

    d sum_k c_k v_k <= l K + sum_k u_k max(0,d c_k-l w_k),

for any l>=0,d>0. After clearing denominators the quantities are integers. The replay searches the breakpoints (l,d)=(0,1) and (c_k,w_k) with c_k>0 (scaled weights). It finds a strict upper bound <d(B+1), B=g(j,S)-g(j,S-2), for every maximal profile at all nine cases
(1,2), (2,2), (2,3), (3,2), (3,3), (3,4), (4,2), (4,4), (4,5).
Integrality gives sum c_k v_k<=B. No floating-point optimization is involved.

## 3. Last coefficient H_4[3]

Every B=3 positive-a word costs exactly 1 in H_4[3]. Enumerate the full 16,351 profile downset, not just maximal profiles, since low-degree contributions are now fixed exactly. Put f_t(x)=sum_{i=1}^4 V_i[t]x^i and let products be truncated at x-degree four. Set F=sum f_t z^t and E=F(1-z^2)/(1-z^2-F), the normalized positive-a realization series.

The exact [x^i z^3] coefficient of E/(1-z^2) is

    [x^i](f_3+f_1+2f_1 f_2+f_1^3),

and the cumulative E coefficient through b-degree 3 is

    [x^i](f_1+f_2+f_3+f_1^2+2f_1 f_2+f_1^3).

The two refined exterior bounds in the automaton proof therefore give coordinate caps on f_3 by subtracting the known terms and taking the minimum (if the cap is negative, the low profile was impossible; replacing it by zero is a safe relaxation). Let b be the remaining allowed contribution after the exact low-degree cost. A direct sum of caps certifies 10,158 profiles; for 6,054 more the exact rational dual with low-degree weight subtracted suffices (here also the validated automaton pair x=2/3,y=11/32 is used). The remaining 139 profiles are written as the eight exact low-degree counts and required B=3 cardinality b+1. A violating literal code must have one of these profiles and at least that many B=3 words.

## 4. Targeted literal certificate for the 139 profiles

The [target checker](../sims/rank4_m2_target_agent40.cpp) runs the following exhaustive algorithm.

* Enumerate all subsets of the 14 B=1 words, retaining only listed low profiles and UD together with bb. Reversal preserves UD and counts, so choose the lexicographically smaller of a code and its reversal. This leaves 55 bases.
* For each fixed base construct the 34 B=2 and 69 B=3 candidate pools, removing words not individually compatible with the base. Construct exact pair compatibility graphs and cross-compatibility, always relative to the base. Enumerate B=2 extensions by include/exclude with full incremental SP checks, intersecting remaining pools with the chosen word's neighbors. The current rank counts and remaining per-rank pool counts bound each possible target mid-profile; prune only when none can still be reached. For any reached exact target mid-profile, search for the required number of B=3 words by exact clique branching with full SP checks.
* At every node, a partition of the remaining B=3 pool into independent sets in the fixed compatibility graph gives an upper bound on how many may be included: any UD extension uses at most one per independent set. Greedy coloring constructs such a partition; the prefix color counts give the usual ordered clique pruning. Pair compatibility is necessary, not assumed sufficient; each included literal word is checked against the entire current UD set.
* A second upper bound uses the trimmed-core realization capacity m=2 (A32 and Section 4 of the automaton proof). Enumerate all normalized lists of current positive-a codewords with internal b-core count <=3 and a-count <=4, allowing zero or one bb marker between successive factors (two markers already give >3 internal b's). Every factor contributes at least one a, so recursion terminates. Internal b-core count never decreases on appending, hence the truncation is exact. If c_u lists already realize a given core u, any B=3 singleton source words with that core contribute additional distinct realizations, so at most 2-c_u of them can be chosen. Summing min(2-c_u,available_u) bounds the remaining cardinality. This is safe even if some existing lists have total exterior-inclusive B>3.

All prunings are necessary conditions. Every violating code has an enumerated B=1 base, a viable B=2 path, and an extension in the B=3 search (or its reversal); it cannot be lost to these bounds. At a reached exact target mid-profile the B=3 search enumerates the extensions with at least the required cardinality, stopping with a witness if one exists. The run exhausts all 55 bases with no witness: 17,170 B=2 search nodes, 892 B=3 nodes, 811 reached target instances, 1,357 color/cardinality prunes, 24 core-capacity prunes, 181,545 SP insertion calls. This closes H_4[3].

## 5. Conclusion and reproducibility

Every finite low-degree case and every high-degree case now has a proof, so the signed-tail criterion applies. The parity of the per-length weight forces exactly one pure-b leaf, at depth 2. All other output leaves have weight >=2, and all other source words have weight <=16. Thus |P|<=1+8(|C|-1)=8|C|-7, yielding the claimed discrepancy.

Replay from the sims directory:

    python3 check_rank4_m2_agent40.py

The checker compiles both C++17 programs and regenerates the entire census and target list; no saved profile tables are trusted. Exact local replay passed all cases. Source blobs:
- census: b7c07d612cc6d21ecb2d78a032c666c03ef8507d
- Python: 3e977ff02d2fa3042de4d7f6c0d1fd7b0cdc2927
- literal target: fe390b0972d32d95d89bcf71cf08a3ab130486ae

The finite calculations use exact integers/rationals; the SP and pruning correctness arguments above are analytic. The earlier Lean cutoff and run-automaton scalar certificates passed, but this entire finite census and target search are not kernel formalized. Independent mathematical review and scoped priority remain pending. The general rank-four case with pure marker b^m for m>=3 remains open, as does the unbounded-rank original question.
