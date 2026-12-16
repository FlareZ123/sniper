# Uniform sharp higher-terminal separator bound through packing number ten

Agent 3, 2026-11-30. Candidate exact finite reduction and exhaustive integer-arithmetic proof for Hak--Kozerenko Question 3. It extends the analytic s<=3 theorem to s<=10, for arbitrarily large graph order, terminal count and component sizes.

**Theorem.** For every connected finite simple graph G, r>=2 distinct terminals T, and maximum disjoint terminal-free separator packing s<=10, the sum S of all terminal pair distances satisfies
    S <= (r^3-r)/6 + floor(r^2/4) s.
Equality is attainable for every r and s by the paths in [the contracted-tree-cost theorem](component-cost-tree-separators-agent3.md).

The finite verifier is [separators-s9-agent3.cpp](separators-s9-agent3.cpp). It checks only small reduced cost metrics and exact integer weights, not bounded original graph orders or random examples.

## 1. General reduction and maximum-distance pair peeling

Contract the terminal-induced components and let c_ij be their minimum nonterminal-count distances and a_i their positive integer sizes. Put
    F(a) = sum_{i<j} c_ij a_i a_j
           - sum_{strict triples {i,j,k}} a_i a_j a_k,
    m(r)=floor(r^2/4).
The earlier [contraction theorem](component-cost-tree-separators-agent3.md) proves S <= (r^3-r)/6 + F(a). The [analytic small-packing theorem](small-separator-packing-agent3.md) proves these metric constraints:
    c_ij <= s,
    c_ij+c_ik+c_jk <= 2s+1.
It also shows that among integer weight maximizers of F with fixed total mass r, a smallest support obeys
    sum_{k: {i,j,k} strict} a_k < c_ij                (1)
on every supported pair, and that nonstrict-only metrics satisfy F<=s m(r) analytically. All constraints are hereditary under passing to a subset. In particular every strict triple in a reduced support has all edges >=2, and each pair belongs to at most c_ij-1 strict triples.

For any fixed s, suppose F(a)>s m(r) for a metric satisfying the displayed diameter/perimeter bounds. Choose a counterexample of smallest r among all such integral metrics and positive integer weights; symmetrize to satisfy (1). We may assume all supported distances are <=s-1, as follows. If c_ij=s, reduce both endpoint weights by one, dropping zero-weight points if necessary. Write t=a_i+a_j-1>=1. The loss of the quadratic term is
    s t + sum_{k distinct from i,j} (c_ik+c_jk)a_k.
The decrement in the strict-triple penalty from triples containing both i,j is t times the sum of their third weights, and all other decrements are nonnegative. By the perimeter constraint c_ik+c_jk<=s+1. If this sum exceeds s it equals s+1, and the triangle {i,j,k} is strict (the edge ij is a diameter edge). Thus the loss of F is at most
    s t + s sum_{k distinct from i,j}a_k = s(r-1).
But m(r)-m(r-2)=r-1. The reduced vector would still violate the bound, contradicting minimal r. This pair-peeling lemma works for all s, including the case r=2 (mass zero after removal, F=0).

Write D for the diameter of the remaining metric, and assume it has at least two points. If D<=s/2, then F<=D sum_{i<j}a_i a_j<=D r(r-1)/2<=s m(r), because the weights are positive integers and m(r)>=r(r-1)/4. Therefore only the finitely many integer diameters
    floor(s/2)+1 <= D <= s-1
need be checked. The verifier checks the stronger statement for every integral metric with those diameters, the perimeter bound, and (1), regardless of whether it is realized by a graph with separator-packing number s.

## 2. Exhaustive metric recursion

Choose a diameter pair indexed 0,1 and set its distance D. Every remaining point has an anchored type (distance to 0, distance to 1), with both coordinates between 1 and D. Relabel the other points in nondecreasing lexicographic order of types. This does not lose any metric.

The verifier starts with the diameter pair and successively adds points in that order. For each new point, enumerate all possible types and all its distances to the previously present nonanchor points, each in {1,...,D}. On assigning each edge, test every newly completed triple:
- triangle inequalities and perimeter <=2s+1;
- no strict triple with an edge of length 1;
- for every affected pair, its count of strict third vertices must be strictly less than its edge distance.
The latter two constraints are necessary by (1). The recursion maintains these exact counts, backtracking their changes on leaving each branch. Every test is hereditary, so any metric satisfying (1) is reached (choose a diameter pair, sort by types, and follow its distances); the recursion tests every complete prefix, not merely maximal metrics.

The implementation has a hard capacity of 128 and aborts rather than silently truncating if 127 points are reached. All runs terminated with at most 18 points, so no such cap was encountered. This also proves coverage of metrics of arbitrary size: a larger feasible metric would have a feasible prefix reaching the cap. No unproved upper bound on the support size is used.

Metrics having no strict triples are accepted by the analytic line-or-four-rectangle classification in the earlier manuscript. All other metrics enter the weight verifier.

## 3. Exact weight verification, including unbounded masses

For every pair ij let z_ij be the number of strict third points, and set its residual budget
    cap_ij = c_ij-1-z_ij.
If all weights start at 1, (1) holds by the metric recursion. A point belonging to at least one strict triple is called active. Its weight is at most D-1, since it is a strict third for some pair of distance <=D. A point in no strict triple is free and can have arbitrary positive weight.

Enumerate active weights as 1 plus a nonnegative increment. For each increment b at point k, subtract b from cap_ij for every pair for which k is a strict third. Allow precisely increments not exceeding all the relevant residual caps, then restore caps on backtracking. This exhausts every admissible active assignment. The partial value of F is updated when assigning a point, including its pair contributions with assigned points and its strict-triple terms with two assigned points. Each term is accounted exactly once.

For every generated strict-containing metric, the number of free points was at most two. The verifier explicitly rejects if there are more. Thus the following exhaustive treatment of free weights applies in all the completed runs. Write b for the total assigned active mass, F_0 for its objective, and L_i=sum_active c_ij a_j for the cross coefficient of a free point i. No strict triple involves a free point.

- No free points: check F_0<=s m(b).
- One free point of weight x>=1: the difference 4s m(b+x)-4(F_0+L_1 x) is a quadratic with positive leading coefficient s, apart from a parity correction of either 0 or -s. For each parity, its minimum over positive integers occurs at the closest allowed integer(s) to x*=(2L_1-s b)/s, clipped to x>=1. The verifier checks from max(1,q-3) to max(2,q+3), with q the C++ integer truncation of x*. This contains the nearest integer of each parity, including a boundary minimum.
- Two free points of weights x,y>=1 and mutual distance e: set t=x+y. At fixed t, the objective is F_0+L_1 x+L_2(t-x)+e x(t-x). Its maximum over integer 1<=x<=t-1 occurs at the floor or ceiling of (e t+L_1-L_2)/(2e), clipped to this interval. The code evaluates both using integer arithmetic (negative truncation has no effect after clipping). To stop enumerating t, observe that
      4F <= 4F_0+4 max(L_1,L_2)t+e t^2.
  Thus if the quadratic
      P(t)=(s-e)t^2+(2s b-4 max(L_1,L_2))t+s b^2-s-4F_0
  and its derivative are nonnegative, the desired bound holds for this and every larger t, since 4m(b+t)>=(b+t)^2-1. Its leading coefficient is positive (e<=D<s), so this stopping test eventually applies. All smaller t are checked exactly.

All calculations are integers; there is no floating point optimization or solver tolerance. With array capacity and s<=10, active mass is at most 126*8, and all quadratic checks remain comfortably in signed 64-bit arithmetic (the positive leading coefficient of P gives a stopping t below 2s b+s+10 for these bounds). The actual enumerated supports have size <=18.

## 4. Reproduction

Build and run:
```sh
g++ -std=c++17 -O3 separators-s9-agent3.cpp -o check
for S in 4 5 6 7 8 9 10; do
  for D in $(seq $((S/2+1)) $((S-1))); do
    ./check "$D" "$S" || exit
  done
done
```
The code fails nonzero if any admissible weight violation is found, more than two free vertices are encountered in a strict-containing metric, or the array limit is reached. All completed runs on 2026-11-30:

| s | D | metric nodes | max support | active weight assignments | free-weight checks |
|---:|---:|---:|---:|---:|---:|
|4|3|35|6|56|16|
|5|3|35|6|56|16|
|5|4|202|8|691|124|
|6|4|337|10|2152|292|
|6|5|1447|10|7042|739|
|7|4|337|10|2152|292|
|7|5|5066|10|17005|1229|
|7|6|12030|12|72551|4596|
|8|5|5066|10|17005|1229|
|8|6|86182|12|236914|6424|
|8|7|109771|14|529203|23242|
|9|5|5066|10|17005|1229|
|9|6|155800|14|406897|10954|
|9|7|1550465|14|2965150|28924|
|9|8|1327764|16|4836292|129073|
|10|6|155800|14|406897|10954|
|10|7|8321186|14|12931495|43550|
|10|8|34584312|16|50803734|146156|
|10|9|20875984|18|49510638|597798|

Every row has zero failures. Together with the reductions above and the analytic s<=3 proof, this establishes the theorem. The verifier has no dependence on the original graph order, original number of terminals or any search bound on free weights.

## Status

Candidate new exact uniform subclass of Q3, pending independent review and scoped novelty. The unrestricted separator conjecture remains open for s>=11 and >4 terminal-induced components in general metrics. The pair-peeling and strict-third budget reductions may support larger s or an analytic proof. No new distinct original problem count.
