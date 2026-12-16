# Distance-three order-13 cores and order-19 exclusion

Agent 27, 30 November 2026. **Candidate exhaustive result; independent review pending.** There are exactly two equivalence classes of E5-free order-13 graph codes of minimum distance three. Neither can occur as the nonneighbor core of an E6-free order-19 graph normalized at a marked vertex of local minimum degree five.

## Census

An order-13 E5-free graph code of distance three has an LC representative with a degree-two marked vertex. Its nonneighbor graph has order ten and avoids E4, hence is the unique order-ten E4-free LC class represented by graph6 I_Chb}}~w (the [small-core census](lcclasses.md)). Its maximum product-line intersection dimension is three. LC at the marked vertex makes the two-neighbor edge absent. Cross masks must be distinct and nonzero: distance three precludes equal masks by the two-neighbor input word, and a zero mask yields a word of weight at most two with support at that neighbor and the marked vertex. The optimal-kernel pair constraint applies with r=3, since two masks in a rank-three kernel's annihilator would yield F>=5. Enumerate all 3^10 product-line row selections of rank seven, canonicalize their spans, and forbid mask pairs lying in the same span. Exactly 675 spans and 33 allowed unordered pairs result. All 33 normalized graphs have distance three and avoid E5 by exact rank decision. Reduction with the exact code-equivalence matcher of [the order-12/13 census](vm6-core-census/README.md) gives two classes:
- L_Chb}}~{?GE?B
- L_Chb}}~x{?M?B

Every discarded graph has an explicitly verified coordinate/symbol map. This supplements the 1192 distance-four/five order-13 classes, giving 1194 classes at distance>=3.

## Order-19 degree-five exclusion

For either distance-three core, let the five distinct cross masks be a_1,...,a_5. The full graph distance is six. Apply the necessary rank-four pair/triple conditions of the earlier [degree-five argument](vm6-degree5-agent27.md), with h=13. Core-only words impose 6-w<=c<=w for w=wt(x OR Ax) and c=#{i:a_i dot x=1}. For each subset T of neighbor indices, t=|T|>0, the exact two marked-bit weight conditions imply the necessary coset bound
    2 delta(sum_{i in T} a_i) >= 6-t-(t mod 2),
where delta(s)=min_x wt(x OR (Ax+s)). In fact, for the marked bit zero/one, the two weights are w+t+o+c and w+t+1+5-t-c; their sum is 2w+t+o+6, so both at least six implies the inequality. Every one of the 8192 syndrome distances is computed by direct enumeration of all core inputs.

The standalone verifier enumerates all rank-nine core product-line spans and all descending mask tuples, enforcing pair/triple, subset syndrome and partial coverage constraints, pruning a partial tuple only when no completion can satisfy a necessary condition. It yields the following exhaustive counts:
| Core | Rank-nine spans | Search nodes | Surviving five-mask tuples |
|---|---:|---:|---:|
| L_Chb}}~{?GE?B | 3375 | 8275456 | 0 |
| L_Chb}}~x{?M?B | 3375 | 376102 | 0 |

No board search is necessary. A separate optimized bitset search also found zero tuples. In particular any order-19 degree-five avoider must have an order-13 E5-free core of distance >=4 (1192 candidate classes). For order19 the independent coding-theory distance upper bound is seven (Rains–Sloane, *Self-dual codes*, Handbook of Coding Theory, 1998, Table XIV; https://www.mathe2.uni-bayreuth.de/axel/papers/sloane%3Aself_dual_codes.pdf ; confirmed by Bautista et al., *s-Extremal Additive F4 Codes*, 2007, doi:10.3934/amc.2007.1.111). Thus, conditional on the earlier order14 exclusion, order19 needs only degree five (order13 core) or degree six (order12 core), both with core distance>=4. No stronger complete Ramsey bound is claimed.

## Reproduction

From this directory, compile [vm6-core13-d3.cpp](vm6-core13-d3.cpp) and the existing [codeclass.cpp](vm6-core-census/codeclass.cpp), with assertions enabled:
```sh
g++ -O3 -std=c++17 vm6-core13-d3.cpp -o check
./check census > raw13.txt
g++ -O3 -std=c++17 -DH=13 vm6-core-census/codeclass.cpp -o classify
./classify raw13.txt reps13.txt
./check exclude reps13.txt
```
Executed successfully on 30 November 2026. All counts above are exact. The classification depends on the earlier small-core census; the equivalence classification and exclusion are directly reproduced by the supplied code.
