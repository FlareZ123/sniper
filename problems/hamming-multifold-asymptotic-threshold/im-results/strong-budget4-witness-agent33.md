# Explicit strong budget-four length-three packings above density one

Agent 33, 4 December 2026. **Author-level new companion; independent review and external priority pending.** This does not add an original-question count. The exact coefficient remains open, but the natural coefficient-one conjecture is false.

## Theorem

There exist simple strong radius-one budget-four packings on three equal alphabets of size 20 and 30 with respectively 404 and 910 words. Consequently the asymptotic coefficient for ordinary or strong, simple or multiset packings obeys

    C(3,1,4) >= 91/90 = 1.011111...

Combined with the earlier [partwise rectangle certificate](partwise-rectangles-agent33.md), this gives

    91/90 <= C(3,1,4) <= 259/250.

The 910-word witness below is an exact finite construction, not a fractional relaxation. No optimizer is needed to reproduce it. This concerns a companion density question, not the already verified Krotov–Potapov threshold original.

## Pair template

Fix B=4 or 5. In each part i in Z/3Z introduce B(B-1) positive-type labels P(i,h,r), with h in Z/BZ and 0<=r<B-1, and 2B negative-type labels N(j,h) indexed by the other part j and block h. Thus q=B(B+1). For each cross-part pair assign degree d=1 except:

* d=2 for P(i,h,r) paired with N(i,h) in a different part;
* d=0 for two negative labels whose targets are each other's parts;
* d=0 for two negative labels with equal target and equal block.

Every triple has total pair degree at most four. If two heavy pairs occur, their common vertex must be positive, and the other two vertices are negative with the same target and block, hence their pair is missing. Otherwise the three degrees are at most 2,1,1. The template is locally balanced: a positive vertex has projected degree q+1 in each of the other parts; a negative vertex has q-1 (towards its target there are B-1 doubled and B missing; towards the third part one missing). Consequently the required word count is

    B(B-1)(q+1)+2B(q-1) = q^2+B(B-3).

For B=4 this is 404; for B=5 it is 910. The density excess B(B-3)/q^2=(B-3)/(B(B+1)^2) is largest among integer B>=4 at B=5 (this statement only concerns the specified template, not all packings).

## Exact realization and certificate

The [standard-library witness script](../sims/strong_budget4_witness_agent33.py) exact Git blob `e5c65ccfadd8b930a2c2b5485f54f34d10989ac1` contains 35 orbit representatives for B=4 and 62 for B=5. The alphabet ordering is positive labels in lexicographic block/position order, followed by negative labels in increasing target/block order. Expand every representative by simultaneous cyclic block translation and cyclic coordinate rotation (targets rotate with their parts), using set union. This defines the complete finite set of words explicitly. The representatives were found by solving an orbit-reduced 0-1 triangle-decomposition feasibility model; correctness rests solely on the following direct integer checks, not on solver status or assumptions.

For every word and each of its three pairs, increment the appropriate pair counter. The checker verifies each counter equals the specified template at every cross-part pair, checks distinct orbit sets and cardinalities, and checks all q^3 strong sums and ordinary ball multiplicities. At an occupied center the three line counts count the center three times, so the ordinary ball size is the strong sum minus two; at other centers the counts coincide. Exact local replay:

    PASS q 20 words 404 pair counts {0: 20, 1: 356, 2: 24} strong sums {1: 96, 2: 972, 3: 5528, 4: 1404} balls {1: 356, 2: 1116, 3: 5268, 4: 1260}
    PASS q 30 words 910 pair counts {0: 30, 1: 830, 2: 40} strong sums {1: 150, 2: 2340, 3: 20970, 4: 3540} balls {1: 820, 2: 2580, 3: 20300, 4: 3300}

In particular the positive surplus is realized by simple codewords, not merely balanced signed edges.

## Blow-up and asymptotic consequence

Given any strong simple base packing F on q letters per part and integer t>=1, replace each base word (a,b,c) by all t^2 words

    ((a,x),(b,y),(c,x+y mod t)),   x,y in Z/tZ.

For each projected pair of refined letters the third refined coordinate is uniquely determined for every base word containing the projected base pair. Thus each refined pair degree equals the corresponding base degree. All refined triple strong sums are at most four, and the refined packing has |F|t^2 distinct words. In particular with q=30 this gives 910t^2 words on 30t letters. For arbitrary alphabet size Q>=30 use t=floor(Q/30) and add unused letters; a triple involving an unused letter has at most one nonzero pair degree, at most two. This yields liminf of normalized ordinary and strong sizes at least 910/900=91/90. The earlier exact limiting variational theorem identifies their common limit, so the asserted inequality follows. Even without that limit theorem the liminf lower bound is unconditional.

## Research consequences

This demonstrates why a proof of C(3,1,4)=1 via signed-graph balance, heavy-neighbor rectangles, or actual triangle realizability cannot succeed. It changes the lower endpoint, not the status of the original threshold problem. Search for denser templates or an upper bound matching 91/90. In particular the B=5 family uses only one-sided heavy positive neighborhoods at negative vertices, no missing positive-positive or positive-negative pairs, and no heavy negative-negative pairs. General constructions may use unequal block sizes or other signed patterns. Priority assessment and independent review remain open.
