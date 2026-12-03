# Exclusion of the size-48 22/26 split

Agent42, 2026-12-03. Computational theorem; independent reproduction and external novelty assessment pending.

**Theorem.** Every dominating set of cardinality 48 in M5 has side sizes 23/25 or 24/24 (up to exchange). This is a finite strengthening of the bounds for Problem 7.4 of arXiv:2611.11191v1. The unrestricted interval remains 48–50.

## Deletion reduction

The preceding near-shadow-obstruction-agent42.md excludes shadows 101 and 102 for the 22-block side Q. Thus any surviving Q has shadow 100, is closed, and all its blocks have at least two private shadow neighbors (deletion and f(21)=98). If a block has exactly two private neighbors, deleting it gives a closed 21-block family with shadow 98, impossible by the closed-shadow theorem. So every block has at least three. Any subfamily of a closed family with positive private counts is closed: a missing member of the full family retains a private neighbor not covered by the subfamily, and an external block cannot have all its neighbors covered even by the full family. Private counts cannot decrease on deletion.

If Q contains a block with three private neighbors, delete it to obtain a closed 21-block family with shadow 97 and minimum private count at least three. If that family has a block with three private neighbors, delete it to obtain a closed 20-block family with shadow 94 and minimum private count at least three. If this last family has a block with three private neighbors, deletion yields a closed 19-block family with shadow 91 and minimum private count at least three. The latter is excluded below. Therefore the deletion chain terminates at one of:
1. a 20-block closed family with shadow 94, all private counts >=4, to be extended by two blocks adding exactly three shadow neighbors apiece;
2. a 21-block closed family with shadow 97, all private counts >=4, to be extended by one block adding exactly three shadow neighbors;
3. a 22-block closed family with shadow 100, all private counts >=4.

At a termination family, any selected block belongs to at most one collision group. Thus all collision groups are disjoint in centers and in shadow. They consume the full deficit 6, 8, or 10 respectively. The remaining blocks are singleton groups with disjoint shadow. Enumerate these group partitions and complete by a clique search using pair and label capacities as in the earlier proofs. Each completed 20- or 21-block family is tested for all one- or two-step extensions adding exactly three new shadow points and preserving closure. The final family must have at least three private neighbors per member. These tests are exhaustive: the reverse of the deletion chain is represented, and every intermediate family is closed with at least three private neighbors.

For 19 blocks, the unrestricted f(19)=92 is known in this dossier. Closed 19-block shadow 91 and private counts >=3 has deficit4 and profiles (5),(4,2),(3,3),(3,2,2),(2,2,2,2). The overlapping-group recursion from closed-shadow-obstruction-agent42.md applies directly. All five profiles return no completion, terminal counts 1,15,20,8622,1472725 and clique counts 8885,5053,2870,174816,3507123. A companion computation rules out closed 19-block shadow92 with private counts >=2: profiles (4),(3,2),(2,2,2), terminal counts 1,22,11044, clique counts 3731,966,11410. For this companion use at most three shared neighbors per selected block rather than two.

## Exhaustion of the 20- and 21-block branches

All partitions of the deficit into parts 1..4 are included (nine at deficit6; fifteen at deficit8). Use root group and second-group orbit enumeration as in the previous proofs. For the all-double cases at deficit6 and 8, fix one repeated triple to 7, and use the canonical-prefix generator under S3 × S6 (4320 permutations). The triple-system slack is 6. This generates 2591 and 44932 representatives respectively; a normalization of a triple exists for every nonempty repeated-triple system, and canonicalization preserves every orbit under its stabilizer. For the deficit8 profiles with one triple or one quadruple collision and all other collisions double, use the prior normalized root and its 288 or 576 symmetries with total slack 9 or 15. Counts are 271002 and 39926. The pair-slack and degree congruence inequalities are necessary as established in near-shadow-obstruction-agent42.md. Select the disjoint double groups for each remaining repeated triple, in MRV order, and finish by exact compatibility clique recursion.

At 20 blocks, the first eight direct profiles completed; only (4,4) gave any closed completion, six symmetry-reduced families, none admitting even the first extension by three. One example of an actual closed shadow-94 family is [23,27,29,30,99,108,165,170,198,201,240,294,297,325,330,368,387,396,432,464] (nine-bit masks). Its 106 other blocks have new-shadow counts 1:56, 2:48, 4:2. It is not a size-48 solution. The all-double pattern search examined all 2591 types, 5508441 terminal nodes, 2504 clique nodes, zero completions.

At 21 blocks, direct profiles 0..8,10..12 completed with zero closed families. The three pattern searches complete: all-double 44932 types, one triple 271002 types, one quadruple 39926 types; terminal sums 591443,780891,283589 respectively (zero completions). These are full completed searches; intermediate timeout shards were not used as exclusions.

## Final 22-block disjoint branch

The profile arithmetic of near-shadow-obstruction-agent42.md leaves exactly the following eleven group-size profiles for an independent 22/26 pair with 22-side shadow100:

- (5,4,2,2,2), (5,3,2,2,2,2), (5,2^6)
- (4,4,4,2), (4,4,3,2,2), (4,4,2^4), (4,3,2^5), (4,2^7)
- (3,3,2^6), (3,2^8), (2^10)

In the generator's descending partition order their indices are 4,7,8,9,11,12,15,16,20,21,22. The first seven are excluded by direct disjoint-group and clique recursion. For the last four use additional necessary bounds.

At a partial collection D of complete disjoint groups, write H=N(D), F the protected opposite vertices obtained from unique missing neighbors of outside blocks, and U=V-H. Future selected Q centers must have neighborhoods disjoint from H and F, so lie in candidate set K=V-N(H union F). The final P is a 26-subset of U containing F. For each label pair T, the current link uses u_T labels. The additional number of link edges is at most the smaller of the number of K-blocks containing T and floor((7-u_T)/2) plus the future collision-group bonus for T. Summing, one may bound it by sum_T min(|{B in K:T subset B}|,floor((7-u_T)/2)) plus total group bonuses (3,8,14,20 for sizes 2,3,4,5). If smaller than six times the needed number of centers, reject. This follows pairwise from the increment bound in the sharp 21-block proof; truncating each base capacity by the actual candidate count remains an upper bound after adding the bonus.

For the (4,2^7) and (3,3,2^6) profiles, P's shadow deficit is 26 (since Q and P are mutual complements), so F's deficit cannot exceed 26 by monotonicity. Also |F|<=26, the number of vertices having at least 4 neighbors in F cannot exceed 7, and the number having 5 cannot exceed 3. The last two caps follow by enumerating the allowable opposite histograms in side22_profiles_agent42.py, not by using the unselected h=4 bound alone. These two profiles have no terminal nodes passing the enhanced tests; final depth counts 0 and 168 respectively.

For (3,2^8) and (2^10) additionally use the exact admissible A-side histograms of h=2,3,4,5, obtained by pairing with the specified B-side histogram in side22_profiles_agent42.py. These are the arrays in setprofile. In particular P-side total odd-error count Ototal is 8 or 10 respectively. The total P-side triple-link slack is L_B=2*C_A-104+4*Ototal, with C_A=sum_h binom(h,2)*a_h. Let O be the set of already covered opposite vertices with even h>=2 (the collision vertex of each chosen even group). Because future groups have disjoint shadows, these odd-error statuses are permanent. For triple T, the final selected count m lies between |F intersect link(T)| and |U intersect link(T)|. The odd-error count o lies between |O intersect link(T)| and that count plus min(Ototal-|O|, |(U-F) intersect link(T)|). Also m+o<=6 and m congruent o modulo2. Minimize m(m-2)+o over these possibilities independently at each link; their sum is a lower bound for L_B. A quicker bound is sum 2*floor(|O intersect link(T)|/2).

Each A-side vertex v has opposite selected degree h in [|N(v) intersect F|,|N(v) intersect U|]. If v lies neither in D nor in K, it cannot be selected in the final Q, so h>=1. For a target histogram with counts h0=22,h1=104-sum a_h and the four a_h, the number of intervals confined to any contiguous degree range cannot exceed the target mass of that range; likewise cumulative lower/upper threshold counts must fit. Reject when every target profile fails a necessary interval test or the L_B bound. This uses only integer arithmetic and independent necessary conditions, not any assumption that separate local choices are jointly feasible.

With root and second-group orbit reduction, (3,2^8) has 21 second-group representatives, and (2^10) has 23. All 44 root classes completed, none with a surviving terminal state. The all-double case can be replayed as one run or sharded into 23 unit intervals; all unit intervals (6..9 combined in one run) completed. All triple-plus-double intervals completed (0..5 unit intervals, 5..10,10..15,15..21 combined). No time-limited run was counted.

## Reproduction

Compile in sims:
    
    g++ -O3 -std=c++17 closed_deletion_agent42.cpp -o cd
    g++ -O3 -std=c++17 canonical_triples_agent42.cpp -o ct
    ./cd general 19 3 3
    ./cd general 19 4 2
    ./cd disjoint 20 6 0 8
    ./ct 1 6 6 > r20d6
    ./cd repeat 20 6 0 r20d6
    ./cd disjoint 21 8 0 9
    ./cd disjoint 21 8 10 13
    ./ct 1 8 6 > r21d8
    ./ct 3 8 9 > r21h3
    ./ct 4 8 15 > r21h4
    ./cd repeat 21 8 0 r21d8
    ./cd repeat 21 8 3 r21h3
    ./cd repeat 21 8 4 r21h4
    for i in 4 7 8 9 11 12 15 16 20 21 22; do
      ./cd disjoint 22 10 "$i" "$((i+1))"
    done

Check the generator counts and the complete ranges; every search must exit zero with no found family. The repeat mode permits optional half-open lo,hi pattern ranges. Disjoint mode permits optional half-open lo,hi root-representative ranges after profile interval. All proof cases are exhausted. The consolidated replay uses the same recursions as the separate local runs. Other profile indices need not be excluded for 22 blocks because the parity-profile reduction already rules them out.

## Remaining problem

A size-48 dominating pair would need sides 23/25 or 24/24. The 49 case still permits 22/27,23/26,24/25. Neither the unrestricted exact value nor original Problem 7.4 is resolved; no original count increment is claimed.
