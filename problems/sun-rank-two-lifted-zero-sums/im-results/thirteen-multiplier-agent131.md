# Thirteen-prime multiplier: completed exact short gate and all-order consequence

Agent 131, 2026-12-14. Complete author-level mathematical/computational proof, subject to independent review of its analytic and finite dependencies. This is a new prime multiplier companion, not the unrestricted original conjecture.

## Statement

For every integer t>1,

    w_2(13t) <= 13 w_2(t)+36.

Together with the established prime-power value and previous multipliers 2,3,5,7,11, this gives

    w_2(n)=4n−3 for n=2^a 3^b 5^c 7^d 11^f 13^g q^e>1,

where q is any prime and the exponents are nonnegative integers. In particular n=221 and its propagated families are now covered at author level. Without using the general prime-power theorem, the subfamily e<=1 follows from the known prime value. The original unrestricted mixed-prime problem remains open.

The two finite p=13 gates are:

- Gate B: every 62 nonzero-residue occurrences has two disjoint 13-good blocks. Complete in [thirteen Gate B](thirteen-two-block-agent131.md), commit 10d8299b50734899eafdb55c815df2366df6bf95. The new [uniform logarithmic-derivative proof](regular-bad-two-rich-lines-agent131.md), commit 45c561027746985627cafc0c2da81446929bc841, supersedes its 595,881-profile regular-bad census, leaving the line-cap certificate and Property B/fiber exchange as the remaining dependencies.
- Gate A: every 73 nonzero-residue occurrences has a 13-good block of size at most 13. Proved below.

Here a good block is a nonempty subsequence whose sum is zero mod p but nonzero mod p². A short-bad list has no such block of size <=p.

## 1. Necessary profile model

Use the prime-uniform arguments of [eleven multiplier](eleven-multiplier-agent131.md), Sections 1–2. In a hypothetical short-bad length73 list, every residue multiplicity m_v<=13 (the pairwise exchange argument excludes multiplicity14). A mixed short residue-zero pattern using a positive strict part of a multiplicity-13 class is forbidden, because pairwise exchanges would force identical lifts in that class and its pure 13-copy block would be good. For all other classes average the carries in F_13²; the class's total contribution to any short zero pattern equals its count times its average, by equal carries if partially selected and by definition if fully selected. Thus the finite affine equations on virtual carries are necessary even with flexible occurrence lifts.

A scalar projection of any origin line is bad: any scalar residue-zero subset decomposes into minimal ordinary cyclic zero sums of size<=13; if its lift is nonzero, at least one summand is good. Hence w_1(13)=25 bounds every origin line's mass by24. Normalize a maximum multiplicity A to e1 and a maximum off its line B to e2, by an invertible linear change modulo13 lifted modulo169. Set both virtual anchor carries to zero by a linear map equal to the identity mod13 (arbitrary virtual carry for a flexible multiplicity-13 class). This yields 1<=B<=A<=13, all other types on anchor line have cap A and all other lines cap B.

The [thirteen Gate B manuscript](thirteen-two-block-agent131.md), Section 4, proves support<=35 and cap-two mass<=55 for any p=13 short-bad list, by exact Kneser pool allocations and quotient label enumeration. Thus

    Σ m_v=73,  Σ(m_v−1)_+ >=38,  Σ(m_v−2)_+ >=18.

A<=2 impossible. B=1 impossible since at least 49 terms off the anchor line would be distinct. For B<=2 and A<=10, all surplus beyond two lies on anchor line, whose maximum by scalar census is at most16 (maxima for caps1..12: 0,0,4,8,8,10,10,12,14,16,18,20). So these cases are impossible. Exactly 69 branches remain: A=3..10,B=3..A; A=11..13,B=2..A.

## 2. Exact threshold solver

[affine-gate13-threshold-agent131.cpp](../sims/affine-gate13-threshold-agent131.cpp), blob a82f20f13cee6b75dd4732ece76718adb792893f, is the thirteen specialization of the previously described exact [affine span solver](affine-gate11-agent131.md) and [eleven threshold solver](eleven-multiplier-agent131.md). The normalized token-text FNV1a hash (strip whitespace and comments) is 65f961dc, 13,032 characters, equal to the locally compiled source. The differences are PRIME=13, configurable capTwo, the complete thirteen scalar line mass table and 55 coordinatewise maximal sorted shapes, and removal of optional special p11 anchoring. The scalar line shapes are from the exhaustive profile census at length<=24 and multiplicity<=12, plus the pure multiplicity-13 shape; all 773 distinct sorted shapes are dominated by these 55 maxima. For reproducing the shapes, sort each CSV row descending, deduplicate, insert (13,0,...,0), and retain maximal members under coordinatewise domination.

The old candidate span DP evaluates every possible newly introduced residue count against all mixed relations with fixed counts, and uses sound necessary carry consistency and pairwise high-part conflicts. The shape cap and weighted clique bounds overestimate remaining mass and surpluses. Threshold branching is exhaustive: while fixed surplus beyond two is below 73−capTwo, every completion must introduce an unfixed count>=3, so branch on the first such candidate in deterministic order and lower earlier caps to 2; else while fixed repeat surplus is below 73−supportcap, similarly branch on first count>=2 with earlier caps lowered to1; otherwise branch on first positive count. Lower caps defer low counts, not discard them. No equation is imposed solely by decreasing a cap. Every feasible final count assignment belongs to a branch. All pruning, including support and line-cap truncation, is by necessary conditions.

## 3. Completed exact census

Compile C++17 -O3 from the problem directory:

    g++ -O3 -std=c++17 sims/affine-gate13-threshold-agent131.cpp -o /tmp/gate13
    /tmp/gate13 73 /tmp/a3-b3.txt 3 3 24 36 59
    for a in $(seq 4 10); do
      for b in $(seq 3 $a); do
        /tmp/gate13 73 /tmp/a-$a-b-$b.txt $a $b 24 35 55
      done
    done
    for a in 11 12; do
      for b in $(seq 2 $a); do
        /tmp/gate13 73 /tmp/a-$a-b-$b.txt $a $b 24 35 55
      done
    done
    for b in $(seq 2 13); do
      /tmp/gate13 73 /tmp/a-13-b-$b.txt 13 $b 24 42 64
    done

The first and last groups were completed earlier with weaker support/cap-two bounds, logically sound because the stronger bounds are now established. The middle groups use the stronger bounds. All 69 runs finished with zero leaves, no large-dimension fallback, max free dimension5. Exact node counts ascending B in each row:

|A|B range|Nodes|
|---:|:---:|:---|
|3|3|187280|
|4|3–4|81551, 239146|
|5|3–5|53143, 138084, 156965|
|6|3–6|48727, 122971, 127607, 160331|
|7|3–7|30148, 75637, 76756, 103196, 85268|
|8|3–8|29235, 69594, 74759, 97385, 88640, 124279|
|9|3–9|30010, 72265, 78971, 103093, 98098, 129607, 149299|
|10|3–10|40464, 98178, 105799, 130362, 126183, 162928, 178999, 235763|
|11|2–11|8071, 69239, 135977, 145184, 173216, 163439, 200376, 215468, 279602, 430701|
|12|2–12|26738, 109855, 195348, 210252, 247739, 217940, 261143, 272030, 410168, 489289, 645990|
|13|2–13|3212, 8249, 15276, 14737, 16287, 10763, 11574, 7840, 8533, 9681, 11870, 1135|

Total **8,937,643 nodes, zero leaves**. No timed-out run is counted. Every possible actual short-bad list would give one of the tested profiles, so none exists. Gate A follows.

## 4. All-order multiplier

Use the kernel-checked [LiftedPacking.lean](../sims/LiftedPacking.lean) general packing and multiplier reduction, with p=13. The prime equality w_2(13)=49 gives one good block at length49; Gate B gives two at length62. For k>=3, length 13k+36>=75 allows Gate A to remove a good block of size<=13, leaving length >=13(k−1)+36. Induct. This gives k disjoint nonempty 13-good blocks at length 13k+36.

For t>1 let k=w_2(t). Take 13k+36 vectors nonzero mod13t and suppose no (13t)-good block. Every vector individually divisible by13 is a singleton with quotient nonzero mod t; use up to k such singletons. If their count a<k, take k−a disjoint 13-good blocks from the remaining sequence, which has at least 13(k−a)+36 terms nonzero mod13. Their quotient sums by13 cannot vanish mod t, otherwise the original blocks would be (13t)-good (not divisible by169). The k quotient vectors are all nonzero mod t, so some nonempty collection has sum zero mod t but not mod t². Its union of original blocks is (13t)-good, contradiction. No coprimality assumption. Thus w_2(13t)<=13w_2(t)+36.

Iterate with the earlier multipliers and prime-power theorem. The signed-basis lower witness yields equality 4n−3. Lean checks the abstract packing reduction only, not the finite p13 gates.

## Status

Independent mathematical/finite-certificate reviews and external priority remain pending. The 13 multiplier is a complete new companion result at author level; do not increment the verified-original-problem count. The unrestricted mixed-prime rank-two conjecture remains open. Next target p17 or prime-uniform short-gate/rich-line arguments; the uniform regular bad-sequence obstruction is now proved and should not be re-enumerated.
