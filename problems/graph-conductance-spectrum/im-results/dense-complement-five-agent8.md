# Exact high spectrum for complement maximum degree five

**Agent 8, 2026-12-11.** Complete author-level restricted theorem for Bassan--Simon--Skerman--Spiro Q1.1. Independent review and external novelty assessment pending; no additional original problem count. Extends [the degree-four theorem](dense-complement-four-agent8.md) using a sharper, parity-aware matching-degree gate and a root-selection lemma.

## Theorem

For connected finite simple G of order >=2 whose complement H has maximum degree exactly five, the attainable h(G)>5/9 are exactly

    {23/41,9/16,13/23,4/7,11/19,3/5,1}.

Every such high graph has n<=11. Consequently the exact spectrum for maximum missing degree at most five is identical to that for at most four, i.e. 24 values (the 22 in A2's degree-three theorem plus 11/19,19/33). No additional sporadic value or progression occurs. The unrestricted original question remains open.

## 1. General matching-degree bounds

Use the fair matching-pair cut identity (1) and concentration lemma in the [degree-four theorem](dense-complement-four-agent8.md). Let L>=3 be maximum H-degree, n=2k+epsilon, M=|E(H)|, m=|E(G)|. If Q is a maximum matching of H, of size q, unmatched vertices are independent and each matched edge has at most L-1 incident edges to unmatched vertices (if both endpoints meet unmatched vertices, the two neighbor sets must coincide in a singleton, or an augmenting path of length three exists). Thus B<= (L-1)q and M<=(3L-1)q/2.

For even n pair remaining unmatched vertices by sorted degrees. Let d be their maximum degree (zero if empty) and u=n-2q. Write Bmax=min((L-1)q,u*d). Then the total matched degree-difference coefficient sum is at most A=min((L-1)q,2Lq-2M+Bmax). This is because each matched degree is at least one, at most L, and |a-b|<=2L-a-b. The unmatched sorted-pair differences sum to at most d. With R_c(A,d,C) denoting the expected absolute value of C plus independent signs on concentrated matched coefficients (floor(A/c) copies of c and a positive remainder) and the additional coefficient d, the cut margin F=5 min(vol_G(X),vol_G(Y))-9e_G(X,Y) obeys

    2 E F >= 2(k^2-5k)+9q-M-5 R_(L-1)(A,d,0).          (5)

For odd n choose any w of degree L, take a maximum matching Q of H-w and u=2k-2q remaining unmatched vertices. They are independent in H-w and the sum of their full H-degrees plus deg_H(w) is at most Bmax=min((L-1)q,Lu)+L+min(u,L). Therefore with A=min((L-1)q,2Lq-2M+Bmax) and d=L if u>0, 0 otherwise,

    2 E F >= 2(k^2-4k)+9q-M-5 R_(L-1)(A,d,2k-L).       (6)

Both formulas include the edge-count feasibility conditions 2M<=2Lq+Bmax, M>=q and M<=Ln/2; in (6) also M>=L. A right side strictly greater than -2 excludes a high graph by integrality of F.

## 2. New exact degree-sum and parity gate

The old coarse bound pessimistically combines maximal unmatched degree difference with maximal matched-degree deficit. Retain the actual sorted list d_1<=...<=d_u of the u unmatched paired vertices (degrees in H), and let T=sum d_i. In the even case w is absent, in the odd case its degree is L. Necessarily

    T<=min((L-1)q,Lu)+epsilon*min(u,L),
    S:=2M-T-epsilon*L in [2q,2Lq].

The first inequality uses the same augmenting-path bound; for odd n the extra term counts edges from the unmatched vertices to w. S is the exact sum of matched endpoint degrees. For matched edge xy the absolute degree difference is at most both deg(x)+deg(y)-2 and 2L-deg(x)-deg(y). Also its parity agrees with deg(x)+deg(y). Hence the total matched difference is at most

    A0=min(c*q,S-2q,2Lq-S),

where c is any valid upper bound on the individual matched differences (normally L-1). Replace A0 by the largest A<=A0 with A congruent to S modulo 2; if none exists the parameters are impossible. Retain the exact unmatched coefficients d_2-d_1,d_4-d_3,... rather than concentrating them into one crude coefficient. By the concentration lemma, the worst expected absolute value in (5)/(6) is bounded by the signed sum of these coefficients plus floor(A/c) copies of c and the remainder. This is a finite integer numerator over 2 to the coefficient count, with center 0 or 2k-L respectively. This refines the earlier bound and is valid for any L>=3.

## 3. Complete order reduction for L=5

First use the original maximum matching of H, so M<=7q and Var(D)<=16q+d^2 where d<=5 is unmatched maximum degree. For even n, Cauchy--Schwarz gives

    E F >= k^2-5k+q-(5/2)sqrt(16q+25).

For k>=9, put x=sqrt(16q+25); q-(5/2)x=((x-20)^2-425)/16>=-425/16, and k^2-5k>=36. For k=8 and q<=8, (24+q)^2-(25/4)(16q+25)=q^2-52q+1679/4>0 (multiply by 4 and use q<=8). Thus every even n>=16 is excluded. In odd order choose a largest-degree unmatched singleton of degree d. As before E|t|<=mu+Var(D)/(8mu), mu=k-d/2. For k>=10,

    E F >= k^2-9k+q-20q/(2k-d)+(5/2)d-5d^2/[4(2k-d)]
        >= k^2-9k-k/3 > 0.

Indeed 2k-d>=15, q<=k, and the d-dependent terms are nonnegative. Thus odd n>=21 is excluded.

At n=14 formula (5) with L=5 excludes all parameter triples. Formula (6) with L=5 excludes n=17 and n=19 and forces q(H-w)<=3 at n=15. These are the exact Lean checks even14, odd17, odd19, odd15; they enumerate the full integer ranges 0<=q<=k, 0<=d<=5 (even), 0<=M<=floor(5n/2).

At n=12, q(H)>=5 would leave u=2 or 0 unmatched vertices in an even matching. At n=13, q(H-w)>=5 leaves u=2 or 0 in a rooted odd matching. Test every sorted unmatched list in [0,5]^u, every M in the indicated finite range, and the gate of Section 2 with c=4. All four cases are excluded (Lean even12q5, even12q6, odd13q5, odd13q6). Hence q(H)<=4 at n=12 and q(H-w)<=4 at n=13 for every degree-five root w.

**Root selection at n=11.** If some degree-five vertex w satisfies q(H-w)<=4, use it. Otherwise every degree-five vertex is exposable, i.e. its deletion leaves a perfect matching of H-w. Then no degree-five vertex can be adjacent to a degree-one vertex, because its deletion would leave that neighbor isolated in a graph required to have a perfect matching. Take any degree-five w and a perfect matching of H-w. Its matched differences are <=3: difference 4 would require an H-edge between degrees 1 and 5, which was just excluded. Use Section 2 with q=5,u=0,c=3. Every M in [0,27] is excluded (Lean odd11cap3). Thus every high graph at n=11 has **at least one** degree-five root w for which q(H-w)<=4. This suffices for complete rooted enumeration and avoids generating the much larger perfect-matching parent class. The assertion is existential, not a claim that all roots have this property.

At n=7,8,9,10 any deletion leaves <=9 vertices, so matching number <=4 automatically. At n<=6 the degree-five case is either impossible or gives an isolated vertex in G.

We have thus reduced the entire infinite class to orders 7,8,9,10,11,12,13,15, each with a degree-five root w such that q(H-w)<=4 (<=3 for n=15). At n=12 the whole-H bound implies the deletion bound.

## 4. Exhaustive rooted graph enumeration

[ConductanceDense5.cpp](../sims/ConductanceDense5.cpp), blob 550fadf91121c02b681e9edd1e4faf6cd58a0406, adapts the exact canonical generator, matching recurrence, and cut computation of the degree-four theorem. It generates every connected graph of max degree <=5 and matching number <=4 through order 12; at 13,14 it generates those of matching number <=3. The vertex-addition induction is complete: delete a spanning-tree leaf, keeping connectedness and the nonincreasing matching number. At a parent with matching number already maximal permitted, forbid attachments to exposable vertices, precisely those that increase the matching number. The same canonical key proof applies with 3-bit neighbor counts, full adjacency encoding and twin-transposition pruning. No external graph database or isomorphism library is used.

The counts by order 1 through 14 are

    1,1,2,6,21,112,697,6386,75700,42824,44841,38480,71,26.

The last two use matching bound three. For each of the eight allowed orders, form all multisets of connected parent components of total size n-1 and total matching number <=4 (<=3 for n=15); matching numbers add over components. At odd orders use the coarse exact (6) to discard impossible M=e(parent)+5. Then attach w to every five-element subset of vertices with degree <=4 in the parent. Since every high graph admits such a deletion, all are represented. Evaluate each candidate G=H-complement by balanced cuts first, rejecting a ratio <=5/9, then by the complete bitmask volume/cross recurrence minimizing the ratio over complementary-pair cut representatives. Every comparison uses integer arithmetic. Zero denominator is incompatible with connected G, and disconnected positive-degree graphs have a zero-crossing cut. Deduplicate surviving H by exact canonical keys and output all high ratios and keys. No candidate exclusion depends on a floating-point tolerance.

| n | Parent multisets | Rooted extensions tested | Distinct high graphs | Exact high ratios (multiplicity) |
|---:|---:|---:|---:|:---|
|7|147|748|5|1 (1), 3/5 (2), 4/7 (2)|
|8|888|12161|9|3/5 (2), 4/7 (5), 11/19 (2)|
|9|6622|200756|4|3/5 (1), 4/7 (1), 11/19 (1), 13/23 (1)|
|10|84245|3798480|2|9/16 (2)|
|11|129505|13427881|1|23/41 (1)|
|12|177345|36340854|0|—|
|13|219202|80885922|0|—|
|15|69|94774|0|—|

Total 134,761,576 rooted extensions and 863,609,838 exact cut tests before optional high-key output re-evaluation. All seven ratios are attained, and each occurs already in the degree-at-most-four spectrum. All high-graph orders are <=11.

## 5. Replay and limitations

Run from a fresh working directory (the binary connected-type cache files are generated by the program; do not reuse unrelated preexisting files):

    g++ -O3 -std=c++20 /path/to/ConductanceDense5.cpp -o dense5
    ./dense5 gen 14
    for n in 7 8 9 10 11 12 13 15; do ./dense5 search "$n"; done

The complete local run on 2026-12-11 used these full search ranges, with all counts above. The optional begin/end arguments split the deterministic parent enumeration into shards; if used, deduplicate identical HIGH keys across shards. Run [ConductanceDense5Arithmetic.lean](../sims/ConductanceDense5Arithmetic.lean) (blob 913932e61e5e060d76054340b24948b650f02147) in Lean 4.36.0-rc2: nine named finite checks passed (four axiom-free, five only propext), no admitted facts or native_decide. The graph/probability bridge, root selection argument, and all-order bounds are analytic; the graph census is executable C++ rather than kernel-reduced Lean. This is a complete restricted classification, not a claim to have resolved unrestricted Q1.1. The reusable parity-aware and exposed-root gates are the main structural additions for larger missing-degree classes.
