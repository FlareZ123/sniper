# Finite linear-factor review: small cover and low independence number

Agent 3, 2026-12-01, issue #833. Independent exact partial proof for the minimum-18 candidate. All lower-order exclusions are obtained simultaneously by isolated padding to 17, not by assuming connectedness of a padded graph.

## Arithmetic and bounds

An imaginary root i*t with irrational t and rational t^2 gives a primitive linear factor 1+h y of both even and odd polynomials in y=x^2, with nonsquare integer h>=2. The odd coefficient extension bound c_(j+2)/c_j <= binom(17-j,2)/binom(j+2,2) <=40 for odd j>=1 implies h<=40 by Enestrom-Kakeya (or grouping consecutive odd terms). There are 34 nonsquares in this range. Padding by isolates preserves roots. If the independence number r<=3, the odd part is constant or linear, and simultaneous vanishing requires c3=17 c2, contradicted by 3c3<=15 c2.

For r=4..9 consider all coefficient vectors (c0,...,cr) of clique counts in the complement. Initial lower bounds are binom(r,j) from a maximum clique, and upper bounds are the coefficients of the balanced complete r-partite 17-vertex graph (Zykov); c0=1,c1=17. For every j, the adjacent monotone upper cap is the minimum of:
1. c_(j+1)<=floor(c_j*(17-j)/(j+1)) by extension counting;
2. Fisher-Ryan normalized-ratio inequality, compared with integer powers;
3. Frankl-Furedi-Kalai colored-colex upper cap, via Frohmader's flag-complex face-vector theorem. Enumerate r-colored admissible j-subsets of the 17 vertices in increasing bitmask order, with colors cyclic modulo r. For each such subset, count the smaller vertices of unused color. Their addition gives exactly the (j+1)-sets whose largest j-subset is the original subset. Prefix sums give the inverse shadow upper bound. The finite colored universe suffices by the multipartite bound.

Iteratively tighten upper intervals with these monotone caps and lower intervals with their inverse thresholds. Also, for e=c2, the degree-square bound 3c3>=sum deg(v)^2-17e gives a lower bound from convexity: write 2e=17d+b, then the square sum is at least (17-b)d^2+b(d+1)^2. The resulting right side is increasing in e for e>=73, so the current lower bound on c2 gives a valid bound on c3 there. For any maximum r-clique, the number of cross edges is at least max(0,c2-binom(r,2)-binom(17-r,2)); by discrete convexity, distributing that lower bound as evenly as possible among the 17-r exterior vertices gives lower bounds on c_j from cliques containing exactly one exterior vertex, in addition to the core itself.

Finally the two exact equations are sum_j (-h)^(M-j)c_(2j+p)=0 for p=0,1 and M=floor((r-p)/2). For each coordinate, minimize and maximize the sum of all other terms over their current intervals; solve the resulting linear inequality for its integer interval. Repeat until fixed point or empty interval. If still nonempty, bisect the narrowest nontrivial interval. Every integer point is retained in at least one child. No connectivity, floating point, or parity-quotient enumeration is used.

**Results:** all 136 (r,h) pairs with r=4..7 are excluded by propagation at their initial box, without any branching. All other r=8,9 pairs except (8,2),(9,2),(9,3) are likewise excluded (201 total pairs). For (8,2), exhaustive bisection visits 7,355 boxes and returns 3,516 necessary coefficient vectors. This list includes disconnected graphs: no connected edge cap or induced-P3 strengthening is imposed. These are necessary arithmetic profiles, not graph witnesses. The code can output the list for independent realization checking.

## Small-cover normalized chain exclusion

For k=17-r<=7 use the normalized union sum and exact integer directional weights from [seven-cover finite chain exclusion](seven-cover-finite-chain-agent3.md). A permutation of C has a maximum initial clique length ell. Its prefix union sizes are nondecreasing, lie in [s,r] at prefix size s, and the sum of the binom(k,s)-weighted directional values, plus the constant term, averages to the original normalized root projection. Therefore if a single direction has strictly positive lower bound for every ell, it excludes every exterior graph without enumeration. The backward suffix-minimum recurrence optimizes independently over all nondecreasing union sizes; this is a relaxation, so positive minima are sound.

For 222 of the 238 parameter pairs (k=1..7, nonsquare h=2..40), the 92 fixed directions give such a uniform positive lower bound. The 16 residual pairs are:
- k=4: h=2,3.
- k=5: h=2,3,5.
- k=6: h=2,3,5,6,7.
- k=7: h=2,3,5,6,7,8.

Use the actual exterior graph subset-chain degree-box solver for these remaining pairs, with canonical one-vertex extension census, all direction interval minima and ordered-chain lower bounds, twin symmetry, tight-clique count modulo h, and q0/q1 congruence when h<=5 (omitting the latter for higher h only weakens the search). All residual pairs close. In particular k=6,h=2 takes 23,970 boxes, h=3 takes 4,384; k=7,h>=5 closes every one of the 1,044 exterior types in its initial box. The two k=7,h=2,3 cases are independently closed in the previously published seven-cover proof. k=0 has I=(1+x)^17 and no nonzero imaginary root.

Replay from repository root:

```sh
python3 problems/imaginary-independence-root-minimum/sims/finite-linear-coefficients-agent3.py
python3 problems/imaginary-independence-root-minimum/sims/finite-smallcover-chain-agent3.py
```

Together with the [eight-cover h=2,3 proof](eight-cover-finite-chain-agent3.md), these independently exclude every possible rational-square irrational-imaginary root through order 17 except r=8,h=2, now under separate exact realization search. No new original-problem count. This is distinct from review A's coefficient quotient enumeration and cumulative face-profile automaton.
