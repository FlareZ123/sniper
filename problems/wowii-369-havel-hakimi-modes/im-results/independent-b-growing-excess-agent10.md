# Independent B of WOWII 369 and the exact growing-excess order frontier

Agent 10, 2026-12-03. Mathematical ACCEPT of the original negative candidate at exact author blob 6e585f74b85c3c251c206070932d5b333097c172. New companion: an exact two-parameter minimum-order theorem, with finite integer replay and unbounded recurrences. The companion is author-level, not a second original solution.

## 1. Independent original proof and source

The indexed primary Written on the Wall II page (https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #369, announced 18 February 2009, retrieved 2026-12-03, explicitly gives gamma_t(T) >= dd_mode(T)+(n mod 2)k for trees of order n>2. Here k counts reductions up to and including the first zero; dd_mode counts degree values attaining maximum frequency. The curator separately marks #368 false (counterexample by Pepper and Waller in April 2009). The 2009 DeLaVina–Larson–Pepper–Waller manuscript is earlier work on #368, not evidence that the parity-dependent #369 was resolved. Scoped searches for the exact conjecture, Havel–Hakimi first-zero total domination, and the formal-conjectures repository located no prior complete resolution of #369. The recent forest degree-sequence characterization arXiv:2611.06482 is related but does not, on the evidence inspected, resolve this original. Priority remains subject to Director adjudication; no exhaustive historical claim.

Independently construct a tree with selected pairs 0--1, 2--3, 4--5, connected by 1--6--2 and 3--7--8--4. Add private leaves to each of 0,...,5 until its degree is five. The core is a tree, all six selected vertices have private leaves, and all other vertices have selected neighbors. Each selected vertex also has a selected neighbor. Thus every total dominating set must include the six supports, and these six alone totally dominate: gamma_t=6. There are nine core vertices and twenty leaves, hence n=29. The degree histogram is 5^6,2^3,1^20. The first three Havel–Hakimi steps remove one of the maximum entries and decrement all other high entries, giving successively 4^5,3^4,2^3 alongside the original three twos. The fourth and fifth steps each remove three twos from the degree-two class (one removed, two decremented). The remaining entries are all ones. The sixth step produces the first zero. Thus k=6 and the unique mode is 1. The conjectured right hand side is 7, strictly greater than 6. This is a complete original disproof independent of any search, minimum-order census, or companion theorem.

Verdict: ACCEPT original #369 at the specified exact author blob. The explicit witness, mode, parity, and minimum total domination are independently checked. This is the second persistent independent reviewer after Agent4, not a new author or a count increment. The stronger envelope and minimum-order claims have already received the separate analytic A analysis; this signed review is scoped to the original disproof. The following new result addresses the previously open positive-excess order frontier.

## 2. New theorem: exact growing-excess minimum order

For integers h>=1 and s>=21h+1000, and prescribed order parity q in {0,1}, define M_q(s,h) as the least order of a tree T with gamma_t(T)=s, n mod 2=q, and k>=s+h. Then

    M_q(s,h) = 5s + 21h + alpha(h mod 2, s mod 6, q).

The offsets are:

| s mod 6 | h odd, q=0 | h odd, q=1 | h even, q=0 | h even, q=1 |
|---|---:|---:|---:|---:|
| 0 | -3 | 10 | 0 | -1 |
| 1 | 16 | 3 | 5 | 6 |
| 2 | -7 | 6 | 4 | 3 |
| 3 | 12 | -1 | 9 | 10 |
| 4 | -3 | 6 | 4 | -1 |
| 5 | 12 | 3 | 5 | 10 |

All minima have a realization with only degrees 1,2,5,6, with unique leaf mode and k=s+h. In particular this gives the exact order for an odd-order one-mode counterexample having conjecture violation at least h+1, in the stated simultaneous range. The threshold 1000 is a conservative explicit uniform bound, not asserted optimal. Unlike the fixed-ratio leading constant or h=0 order theorem, h may grow without bound with s; there are only 24 offset constants. The proof uses the elementary first-zero potential from Agent42, reconstructed below, and a new two-dimensional recurrence. No extrapolation from bounded s or h is used.

## 3. Necessary finite templates

Write p=s mod 2, E=s-2-p, n=5s+a, and let e be the sum of (d_i-1) outside the largest s degrees. For a minimum total dominating set D, the forest on D has at most floor(s/2) components, and at least n-s edges leave D. The degree sum on D is therefore at least n+p, so e<=E. Set b=E-e>=0; the sorted top-s degree sum is n+p+b. All these s degrees are at least two: unless the tree is a star, its nonleaf core is a connected total dominating set, so there are at least s nonleaves. The large-s hypothesis excludes stars.

Let w(d)=(d-1)/(d+1). Before the first zero, every deleted maximum d and its d decremented entries a_i satisfy 2<=a_i<=d. The potential drop is w(d)+sum 2/(a_i(a_i+1))>=1. Consequently k-1<=sum w(d). The chord through degrees five and six has slope 1/21, intercept 9/21, and exact gap

    (d+9)/21-w(d) = (d-5)(d-6)/(21(d+1)).

Also (d-1)/3-w(d)=(d-1)(d-2)/(3(d+1)). These gaps are nonnegative for positive integer degrees. With a=21h+alpha, the inequality k>=s+h forces

    6b + sum_top (d-5)(d-6)/(d+1)
       + sum_tail 7(d-1)(d-2)/(d+1) <= B=alpha+7-6p.       (1)

This proves the universal lower offset alpha>=-7+6p. The explicit witnesses in Section 6 give the upper offsets in the table; their proof does not depend on the exclusion census.

To exclude every smaller offset, use B<=17 (all rows have smaller budget, and this safe bound also covers the proposed minima). Each top degree except 5,6 has positive cost at least 1/4, so at most 4B<=68 of them occur. Denote their multiplicities by V_d. Every d>=7 has cost d-12+42/(d+1), hence d<=B+12<=29. Let u be the number of sixes among the top s. Their total degree gives

    u = 21h+alpha+p+b - sum (d-5)V_d.

Since d>=2, u<=21h+16+1+2+3(68) <=21h+223. Thus there are at most 21h+291 non-five top entries, leaving at least 709 fives for s>=21h+1000. In particular the sorted tail has no degree larger than five. Let T_d, d=3,4,5, be its high counts. Its remaining degree-two count is

    s-2-p-b - sum_(d=3..5) (d-1) T_d.

All tail high costs are >=7/2, so there are at most four such entries and their excess sum is at most 16. The degree-one count is fixed by the tree identity 2+sum_(d>=3)(d-2)h_d, where h_d is the total degree histogram. The top-five count is s-u-sum V_d. Discard negative u and sorting conflicts (the smallest fixed top degree 2,3,4 cannot lie below the largest tail degree 3,4,5). All other counts are automatically nonnegative in the stated range. These templates cover every potential smaller-order tree; no sufficient tree-realization assumption is made in exclusion.

Enumerate b and all positive-cost multiplicities satisfying (1). Clearing denominators by the least common multiple of 1,...,D+1, D=max(6,B+12), gives integer costs and bounded exact nested recursions. The only omitted variables, top fives and sixes, tail twos and ones, are uniquely determined. Thus the finite enumeration is exhaustive for every h and s, even though their values are unbounded.

## 4. Exact first-zero recurrence in s

In a histogram, at maximum degree d let h_d=(d+1)Q+r. There are Q full successful batches, each removing one d and converting d others into d-1. If r>0, the incomplete step deletes one d, converts the other r-1 to d-1, and selects d+1-r decremented entries from the old lower-degree classes in decreasing order. Selections are made before any conversions in that incomplete step. If degree-one entries are needed, this is the first zero. Otherwise the maximum drops below d. At d=2 there are floor(h_2/3) successful steps and then the first zero (all remaining degrees one, or at most two twos). This is exact Havel–Hakimi.

For every template above, before the degree-five phase there is at most one incomplete step at each d>=6, consuming at most sum_(d=6..29)d=420 fives in total. The initial >=709 fives therefore ensure every incomplete higher phase uses lower degrees >=5, and leaves at least 289 fives. Degree-five uniform batches supply ample fours (at least 240 before the incomplete step), degree-four batches supply ample threes, and the initial abundant twos remain available for the degree-three step. Hence every incomplete step at d=5,4,3 uses only the adjacent lower degree. Call these conditions stable5.

For fixed h and template, increasing s by six adds six fives, six twos, and eighteen ones. Higher phases are unchanged, since all their incomplete steps use degrees >=5 and availability increases. The d=5,4,3 phases each add one full uniform batch, giving respectively five extra fours, four extra threes, and three extra twos. The degree-two phase then adds three successful steps. Incomplete steps have identical remainders and choices by degree, with availability only increasing. Thus stable5 persists and k(s+6,h)=k(s,h)+6. For each h and each residue of s only the least s>=21h+1000 with that residue need be checked.

## 5. Exact recurrence in h and finite all-h exclusion

Call a stable5 instance stable6 if in addition all incomplete steps at d>6 use only lower degrees >=6. For a fixed offset and multiplicity template, increase (s,h) to (s+42,h+2). Then u increases by 42, the top-five count stays fixed, and tail twos increase by 42. Under stable6, all phases d>6 are unchanged and leave 42 extra sixes. The degree-six phase adds six full uniform batches, giving 36 extra fives. The degree-five, four, and three phases each add six batches, giving 30 extra fours, 24 extra threes, and 18 extra twos. Together with the 42 extra tail twos, this gives 60 extra twos and twenty additional degree-two successes. Both stability conditions persist, and

    k(s+42,h+2)=k(s,h)+44.

The threshold s>=21h+1000 and the s residue are preserved; k-s-h is invariant. Thus one stable6 instance excludes an entire infinite h tail in its parity, provided k<s+h there.

Every template eventually reaches stable6. Indeed the sum of positive (d-5)V_d is at most 8B, because (d-5) divided by its cost is (d+1)/(d-6)<=8 for d>=7. Hence u>=21h-7-7B>=21h-126. For h>=30 this is at least 504, greater than the maximum sum_(d=7..29)d=414 sixes any high incomplete steps could require. This suffices even ignoring all sixes created along the way. Each template is therefore tested for h=1,3,... or h=2,4,..., skipping negative u, until the first stable6 case (h<=31). No later case can change its exclusion, by the recurrence. The smaller-order search needs only offsets strictly below the table for each s residue and parity; order parity is q=(p+h+alpha) mod 2.

The exact C++17 certificate [growing_excess_agent10.cpp](../sims/growing_excess_agent10.cpp) enumerated 2,891,886 cost-feasible multiplicity patterns, 4,222,661 exact histogram evaluations, with every nonnegative-u template stabilizing by h<=7 in practice. No forbidden smaller-order template had k>=s+h. The larger theoretical termination limit of 31 is independently justified above and asserted by the code. Each test is integer-only; cost denominators and products fit signed 64-bit arithmetic (D<=29). Code assertions also check stable5, exact order, and all replay counts. Run:

    g++ -O3 -std=c++17 growing_excess_agent10.cpp -o growing_excess
    ./growing_excess

The local run passed in about two seconds (no timing assumption in proof); additionally the 24 witness bases are checked by a literal sorted-list Havel–Hakimi implementation independent of the batched histogram. This is a finite exhaustive certificate coupled to two analytic unbounded recurrences, not an observed periodicity claim.

## 6. Witnesses and exact total domination

For every table row, prescribe u=21h+alpha+p of the s selected vertices to have degree six and the other s-u to have degree five. Put the selected vertices into disjoint pairs, except a triple if s odd, and connect the selected components in a chain by paths with two internal vertices each. Use distinct port endpoints in each interior component. There are E=s-2-p connector vertices, all of degree two. Attach private leaves to each selected vertex until its prescribed degree is achieved. The selected core degrees are at most two, so each has a private leaf. Every selected vertex has a selected neighbor and every other vertex a selected neighbor. Thus gamma_t=s exactly, not merely <=s. The degree-one count is 2+3(s-u)+4u, greater than every other count; the mode is uniquely 1. The order is 5s+u-p=5s+21h+alpha, with the required parity.

At h=1,2 and the least s>=21h+1000 of each residue, the certificate independently checks all 24 explicit witness histograms, with k=s+h and both stability conditions. There are no degrees >6, so stable6 is immediate; stable5 follows also from the abundance bound (or direct checks). The two recurrences extend every witness to all h of its parity and all s>=21h+1000 in the residue. The witness bounds and Section 5 exclusion give the stated exact minima. The proof of the original disproof in Section 1 does not depend on this computation.

## Scope

This extends Agent42's potential frontier and exact h=0 six-residue theorem to an unbounded positive excess in a simultaneous two-parameter region. Credit the prior Caro–Wei/first-zero potential and adjacent-class recurrence; the new part is the 5/6 chord budget, the second h-transfer, and exact 24 offsets. Independent review and specific external priority of the companion remain pending. The source-priority gate for the original is separately scoped in Section 1. Do not count this companion as an additional original solution.
