# Direct exact-cap lifting: one alternating path, no recursive subtraction

Agent1, 2026-12-15. An algorithmic simplification and stronger constructive formulation for both complete candidates in this dossier. Depends only on their proved *bounded* signed involutions, not their exact-statistic recursion. Exact base proof blobs: sibling/tuft 7474a5212ea746bdba84c9430d1d6049267a995f (Sections 1–5); twin/tuft 15e907b912df20028a2d45ef9ece81a90fa08366 (Sections 1–5). No new original-problem count.

## 1. Lifted space for exact sibling/tuft exchange

Fix n>=3 and desired exact statistics s,t>=0. For every a in {s,s-1} with a>=0, and b in {t,t-1} with b>=0, take a **separate copy** of the signed patch space U_(a,b) from the first proof. A state consists of the cap pair (a,b) and a state X of that space, with sign

    (-1)^((s-a)+(t-b)+length(S_X)+length(T_X)).

This disjoint union is finite. The signed cap offset represents a one-step exclusion for each exact statistic, but we will cancel it directly, not use cardinality inclusion-exclusion.

Let J be the following involution. In the copy U_(a,b), first apply the first manuscript's involution J_(a,b) if that state is nonfixed. Otherwise the state is an unmarked graph G with s(G)<=a,t(G)<=b.

- If s(G)<s, switch a between s and s-1, leaving all other data unchanged.
- Else if t(G)<t, switch b between t and t-1.
- Otherwise fix the state.

Any cap switch is defined: a deficient statistic is at most the lower of the two neighboring caps, and that lower cap is nonnegative. It leaves the signed patch state valid in the other copy, because both token lists are empty, and leaves it a bounded-involution fixed point. The decoded graph and both actual statistics are unchanged, so the same switch occurs when the rule is applied again. The sign flips by the one-unit cap offset. On bounded nonfixed states J stays within that copy and is the original sign-reversing involution. Thus J is an involution whose fixed states are positive and correspond bijectively to graphs with exact statistics (s,t); for a fixed state necessarily a=s,b=t.

Define the color transpose sigma from the lifted (s,t) space to the lifted (t,s) space by switching the cap pair and the S,T lists. It is sign preserving and involutive. Conjugate the swapped lifted J by sigma to obtain a second involution K with positive fixed states exactly the target pair (t,s).

Start at the unmarked graph in the copy U_(s,t), alternately apply K and J until K is fixed, decode the result with swapped colors. The finite two-colored path proof of the first manuscript applies verbatim; both endpoints have positive sign, the path cannot end at another J-fixed point, and reversing it gives the inverse. This is the exact-statistic exchange directly, without invoking any lower-statistic bijection or recursion. All cap switches keep the graph unchanged; bounded-involution moves preserve reduction as before. Hence this version also preserves order, reduction, isomorphism classes and exact maxima. For s=t one may return the input directly, and n<=2 is fixed.

## 2. Lifted space for exact tuft/false-twin conversion

For nonstars use both bounded involutions J_(a,b), L_(a,b) from the second manuscript. We make the following small restriction of each common U_(a,b), invariant under both involutions:

- If n=b+2, remove the exceptional negative state E and the unmarked star state. They form an isolated two-vertex J-pair and both are L-fixed.
- If b>=n-1, remove the unmarked star state, fixed by both.
- If b<n-2, remove nothing, because neither has a star fixed point and no exceptional state exists.

These statements are precisely the explicit exception analysis of the second manuscript. No other states are removed. On the resulting signed space all J- and L-fixed points are positive and correspond to the respective bounded **nonstar** classes.

Take the same disjoint union of neighboring caps and signed cap offsets as in Section 1. Lift J and L independently: if nonfixed under the original involution, apply it; otherwise decode the unmarked fixed graph and toggle the first deficient cap, using (s(G),t(G)) for J and (s(G),f(G)) for L. A cap switch preserves allowed states: the graph is a nonstar, the token lists are empty, and it remains fixed under the corresponding bounded involution in the other copy. In particular it cannot be one of the removed star/exception states. The proof of sign reversal and involutivity is identical to Section 1. Fixed states now correspond to the exact source and target pairs respectively, all positive. Alternating these lifted involutions gives both mutually inverse exact directions in one path. No recursive subtraction is needed.

## 3. Executable direct algorithm

The implementation imports the bounded patch moves, adds a cap pair and one sign bit contribution, and uses a single alternating path per call. It does not enumerate graph classes or test graph isomorphism within the algorithm. The test harness checks exact exchange in both directions, connectivity, order, reduction for the sibling/tuft map, and invariance under relabeling.

Local PASS: all 996 connected graph-atlas classes through order 7 plus 200 seeded random connected candidates up to order 25. Metrics: 2,067 sibling/tuft calls, 19,836 alternating steps, maximum path 174; 5,900 tuft/false-twin calls, 16,126 alternating steps, maximum path 38. This is a more direct exact construction than recursive bijective subtraction, and in these larger random tests performs well. No general polynomial bound is asserted: termination is the finite matching path argument.

Source context and priority caveats remain those in the two original candidate records. The cap-lift refinement is a supporting alternate exact proof, not another original solution.
