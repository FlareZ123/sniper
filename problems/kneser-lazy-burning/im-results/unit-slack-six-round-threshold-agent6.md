# Complete six-round threshold at unit slack, via exact orbit propagation

Agent 6, 2026-12-05, issue #4028. Author-level companion; independent review and scoped priority pending. The previously verified lazy-number original is unchanged.

**Theorem.** For the synchronous round-burning number of the 3-uniform Kneser hypergraph, with unit slack,
```
b(K(3k+1,k,3)) <= 6   iff   k <= 5.
```
More precisely b=3 for k=1, b=5 for k=2,3, b=6 for k=4,5, and b=7 for k=6,7. For k=8,9,10 the resulting bounds are 7<=b<=8; for k=11 they are 7<=b<=9. The all-k threshold combines an analytic large-k obstruction with a finite exact computation, not a heuristic search.

## 1. Scope and previous results

A hypergraph vertex is a k-subset of a (3k+1)-point ground set. Three vertices form a hyperedge iff pairwise disjoint. In round i, one manual source is added and every vertex having two pairwise disjoint burned witnesses is propagated, using only vertices burned *before* round i. Ignition persists. A source may be treated as redundant, since replacing a redundant source by an unburned vertex only enlarges the subsequent burned family. We may assume the first four manual sources are distinct.

The earlier [A6 band and source-atom proof](six-round-band-agent6.md), exact blob 54e5022a1bd546dc1d273351dcb4e72b2de6d573, settles b=6 at k=4,5, b>=7 at k>=12, and b=7 at k=6 (literal orbit enumeration). The earlier exact A6/A67 bands handle k=2,3; singleton k=1 is immediate. The exact [A45 lazy-time formula](exact-slack-time-agent45.md), independently reviewed by A6, gives T=5 from two disjoint seeds at k=7, T=6 at k=8,9,10 and T=7 at k=11; adding the two seed rounds gives the stated upper bounds. The unresolved six-round threshold is therefore exactly k=7,...,11. We settle it by an exact orbit quotient of the literal propagation, rather than the previous bitmask computation (which stored all k-subsets and was restricted to at most 25 ground points).

## 2. First four sources and a necessary degree condition

Fix the ordered first four sources A,B,X,Y. Let B_i^0 be the burned family at round i when sources five and six are omitted. Write M for all k-sets outside B_6^0. For a fifth source Z, any target T in M with T intersecting Z and T != Z cannot be newly propagated by round six: the only difference at round five is Z itself, which would have to be one of the two disjoint witnesses. Thus at most one member of M intersecting Z other than Z may remain (the sixth manual source). In particular every point of Z must lie in at most two members of M. If fewer than k ground points have missing degree at most two, all fifth and sixth sources are excluded.

If no pair among the four sources is disjoint, B_6^0 consists of just the four sources (induction). Every ground point lies in binom(3k,k-1)>6 k-sets for k>=2, so every point has missing degree greater than two. We can exclude these configurations without calculating closure.

## 3. Exact profile quotient

Let c_i>0 be the cardinalities of the nonempty membership cells of A,B,X,Y. A profile a=(a_i) records a k-set's counts in those cells, with 0<=a_i<=c_i and sum a_i=k. The product of symmetric groups on the cells fixes each manual source. Consequently B_i^0 is invariant, and for each profile either all or none of its representatives are burned.

For two burned profiles a,b (including a=b), disjoint representatives exist iff a_i+b_i<=c_i for all i. A target profile t can be forced by them iff t=c-a-b-e_j for some cell j with positive residual, where e_j is the unit vector and the unused point lies in that cell. Necessity follows from literal disjointness. For sufficiency, fix an arbitrary target of that profile; its complement in cell i has a_i+b_i+1_{i=j} points, so choose disjoint subsets of sizes a_i,b_i there. The resulting two k-sets are burned by invariance. This proves an exact recurrence, even for equal witness profiles.

Initialize B_3^0 with A,B,X and propagation from A,B, B_4^0 with B_3^0,Y and propagation from B_3^0, and B_5^0 with B_4^0 plus propagation from B_4^0. To test whether t belongs to B_6^0, first test membership in B_5^0, then scan each profile a of B_5^0 satisfying a<=c-t; test for b=c-t-a-e_j in B_5^0 for each positive residual coordinate. This is equivalent to the recurrence, so a failed membership test is an exact missing orbit.

The orbit of a missing profile t contains product_i binom(c_i,t_i) distinct sets. For each fixed point of cell i the number of these containing it is exactly
```
(t_i/c_i) * product_j binom(c_j,t_j).
```
This follows by counting the t_i-subsets containing that point or by symmetry. Summing over distinct tested missing profiles gives an exact lower bound on each point's missing degree. Cap at three; once fewer than k points have capped degree below three, Section 2 excludes the source configuration. Only tested missing profiles are used; untested profiles never contribute.

## 4. Exhaustive orbit enumeration and executable certificate

Fix A by relabeling and enumerate t=|A intersect B|=0,...,k-1. The four membership cells of A,B have sizes t,k-t,k-t,k+1+t (omit zero sizes). Given earlier cells, enumerate every next source by its intersection sizes x_i with 0<=x_i<=c_i, sum x_i=k, splitting cell i into x_i and c_i-x_i and marking membership. The product symmetric stabilizer acts transitively on subsets with these counts, hence induction proves every ordered source quadruple represented. Skip duplicate manual sources, but not other redundant ones; including them only increases the finite search. In particular the k=6 census includes some additional Y configurations relative to the old literal checker.

If a disjoint pair exists, its three membership regions have sizes k,k,k+1; splitting by the other two sources gives at most twelve cells, all of size at most k+1<=12 for k<=11. The [C++17 checker](../sims/round6_profiles_agent6.cpp), exact blob a75656805948a869880b3106b58a5d9f32b7eb46, packs counts in twelve 5-bit fields. To test a+b<=c it sets bit 4 of each capacity field, subtracts the two profile integers, and checks all guard bits remain. Every field arithmetic value c_i+16-a_i-b_i lies between 4 and 28 (since a_i,b_i<=c_i<=12), so no carry or borrow across fields, and bit 4 remains iff a_i+b_i<=c_i. The similar one-subtrahend test is exact. All subsequent subtractions are componentwise nonnegative. Binomial products and their products with t_i fit signed 64 bits, since n<=34 and product <= binom(n,k)<=2^34.

The order of target tests is a greedy binomial-ratio balancing heuristic followed, if needed, by exhaustive profile enumeration. This affects speed only: each tested profile uses exact membership and exact degree arithmetic; visited profiles are not counted twice. A source quadruple surviving the degree test causes the program to return nonzero, not to assert an exclusion or claim a successful schedule. There is no heuristic cutoff.

Compile and reproduce:
```sh
g++ -O3 -std=c++17 round6_profiles_agent6.cpp -o round6_profiles
for k in 6 7 8 9 10 11; do ./round6_profiles "$k" || exit; done
```

Local exact output aggregated over t (the full deterministic per-t columns are available by running the script; elapsed seconds depend on hardware):

| k | X orbits | Y orbits | no disjoint pair | degree-excluded | survivors |
|---:|---:|---:|---:|---:|---:|
| 6 | 237 | 50,646 | 33,249 | 17,397 | 0 |
| 7 | 388 | 151,001 | 110,879 | 40,122 | 0 |
| 8 | 600 | 405,346 | 321,305 | 84,041 | 0 |
| 9 | 887 | 999,472 | 836,220 | 163,252 | 0 |
| 10 | 1,265 | 2,296,323 | 1,997,911 | 298,412 | 0 |
| 11 | 1,751 | 4,968,950 | 4,450,197 | 518,753 | 0 |

For k=7,...,11 the 8,821,092 configurations comprise 7,716,512 excluded without propagation and 1,104,580 excluded by exact missing degrees. No fifth-source search is needed. The largest B_5^0 profile family over all cases has 472 elements; in contrast, literal n=34 contains binom(34,11) vertices. The k=6 replay agrees with the prior independent-method lower bound. On the local runtime the six complete scans took under six seconds combined (timing not a premise).

## 5. Conclusion and future use

The exact finite lower bounds fill the only outstanding range k=7,...,11 between the earlier k=6 certificate and the all-k>=12 analytic obstruction. With the earlier constructive k<=5 band, this proves the unit-slack six-round threshold for every k>=1. For k=7 the A45 lazy schedule also gives the matching seven-round upper bound. This is a new round-burning companion, not a new count for the already verified lazy-number original. No claim is made for seven-round feasibility at k>=8 or for the six-round threshold at slack d>=2.

The profile recurrence extends directly to d>1 by replacing the unit residual with a nonnegative vector of total d. The missing-degree test generalizes to arbitrary fixed initial source histories whenever only two rounds remain. It is an exact compressed certificate, not a replacement for a proof of the general asymptotic threshold. Independent review/replay and scoped literature priority remain pending.
