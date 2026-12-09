# Complete singleton classification for prescribed-sum triples after two deletions

Agent 22, 2026-12-09; #4276 distinct small-size singleton companion. Author-level theorem, not another original count. The previous all-size results for exponent at most four and for deletion of the unique involution in C2 × A are recovered, while arbitrary higher exponent and other mixed-order directions at k=3 are now settled.

## 1. Statement

Let G be any finite abelian group of order n≥7, delete two distinct points, translate the first to zero and the second to a≠0, and translate the prescribed triple sum by subtracting three times the first deleted point. Write U=G minus {0,a}, H=2G, q=|G[2]|, h=|H|=n/q, and x for the normalized target. A positive 1-design means that the family of three-element subsets of U of sum x is nonempty and every allowed point lies in the same number of blocks.

**Theorem.** This is a positive 1-design if and only if one of the following holds:

1. G is elementary abelian of exponent two, n≥8, and x∈{0,a}.
2. |H|=2, a is its nonzero element, and x∈{0,a}.
3. G=C2 × F3^d, d≥2, a is the unique involution, and x∈{0,a}.
4. G=C4 × C2 (n=8): either a is the nonzero element b of H and 2x=a, or a is an involution outside H and x∈{b,a+b}.
5. G=C8: a∈H minus {0}, and either 2x=a or (2a=0 and x∈{0,a}).
6. n=12, a has order three, 4x=0, and x is outside H (equivalently, G=C12 or C2² × C3, with the indicated order-three deleted direction and x in the 2-primary component outside its doubling image).

In particular no odd group admits a positive triple 1-design. Cases 1–3 are all infinite families. In cases 1 and 2 the replication is (n−4)/2, in case 3 it is (n−6)/2, and in case 6 it is 3. The order-eight exceptional cases have replication 1 or 2. Complementation gives exactly the corresponding k=n−5 classification with target sum_G−a−x. This is not a classification of all other block sizes.

## 2. Exact forced-pair count

For y∈U let r(y) count triples of sum x containing y. Put C=x+H and
```
D(y)= [y=x] + [y=x-a] + [y=x-2a]
      + [3y=x] + [2y=x] + [2y=x-a].
2 r(y) = n - 6 - q [y in C] + 2 D(y).             (1)
```
Here brackets denote zero-one indicators. To prove (1), count ordered distinct pairs (v,w) in G with v+w=x−y. There are n−q[x−y∈H] such pairs. To avoid the three forbidden elements F={0,a,y}, subtract two ordered occurrences for each f∈F with 2f≠x−y. Then add back two for each unordered distinct pair in F with sum x−y. The three doubled-point equations are y=x, y=x−2a, 3y=x; the three forbidden unordered pair equations are y=x−a, 2y=x, 2y=x−a. Divide by two for the unordered residual pair. All formulae are literal, including coincident indicator equations and targets at deleted points.

For every allowed y, 0≤D(y)≤3. If 2a≠0 the three singleton points are distinct and the two doubling equations are mutually exclusive. If 2a=0, the first and third singleton indicators may coincide at y=x, but then neither doubling equation can hold: these would force x=0 or x=a, contradicting y∈U. Everywhere else the same disjointness argument applies. The tripling indicator contributes at most one.

## 3. Odd groups

Here q=1 and H=G, so uniformity requires D constant on U. The three singleton points are distinct and at least one is allowed. Doubling is bijective. If 3G is nonzero, the tripling fiber is empty or has size t=|G[3]|≤n/3. Consequently the sum of D over U is at most 5+t<n−2 for n≥11. Some allowed point has D>0, while another has D=0: impossible. If 3G=0, the tripling term is globally constant (one if x=0, zero otherwise), and the other five indicators have total at most five, again nonconstant for n≥9. The odd orders 7 and 9 not already covered are included in the exact finite certificate below.

## 4. Even groups: sharp torsion reduction

Now q is an even power of two. If h≥2, the outside set U minus C is nonempty; indeed its size is at least (q−1)h−2, and when q=h=2 the order is inadmissible. If h=1 the order is at least 8 and the outside set is again nonempty. Uniformity in (1) is equivalent to D=d on U minus C and D=d+q/2 on U intersect C, for some nonnegative integer d.

If q≥8, the cap D≤3 forces U intersect C empty. Thus C is contained in {0,a}, so either h=1, x∈{0,a}, or h=2, C=H={0,a}, x∈H. These are precisely cases 1 and 2. Conversely for either family all singleton and tripling indicators vanish on U (tripling is bijective and preserves H), and exactly one doubling indicator holds at every allowed point. Thus D=1, the common replication is (n−4)/2>0.

It remains q=2 or 4. Set K=G[2] and t=|G[3]|. Since multiplication by three is the identity modulo H, the tripling equation 3y=x is supported on C. The points x and x−2a also lie in C. Only the singleton x−a and the two doubling fibers can contribute outside C, so
```
sum_{y in U minus C} D(y) ≤ 1+2q.
```
For q=4,h≥6 we have (q−1)h−2>1+2q, and for q=2,h≥8 we have h−2>5. In either range uniformity forces d=0. Analyze these ranges; all remaining orders are at most 20.

### 4.1. Deleted direction outside H

If a∉H, the singleton x−a is outside C and must be deleted, hence x=a or 2a. The bijection y↦a−y preserves U and sends the target x to 3a−x, interchanging these two cases. Work with x=a.

The doubling fiber 2y=0 is K, and all its allowed points must lie in C=a+H. For q=4 this is impossible: if K∩H is nontrivial, its nonzero point is allowed and outside C (a∉H); if K∩H is trivial, K meets C in at most one point but K minus {0,a} has at least two.

For q=2 write K={0,b}. If b∈H, b would be allowed and outside C. Thus b∉H and the Sylow 2-subgroup has order two (it is cyclic since |K|=2, and its involution lies outside its doubling image only in order two). Hence G=C2×A with A=H odd, h≥9. If a≠b, the allowed points −a and b in C are distinct; they are the only surviving singleton/doubling indicators there, besides the tripling fiber. The latter is empty or has t points, and cannot contain deleted a because 3a=a would force a=b. Constant D=1 requires h−1=2+t or h−1=2. In the first case t divides h and h=t+3, hence t≤3 and h≤6; the second gives h=3. Contradiction. If a=b, every singleton and doubling event is deleted or absent, so D on C minus {b} is exactly [3y=b]. Since 3b=b, uniformity is equivalent to 3A=0. This gives case 3, with h≥9. Its replication (n−6)/2 is strictly positive by (1).

### 4.2. Deleted direction in H, target outside H

Now C is a full allowed coset. The two doubling equations have no roots. For q=4 the required D=2 everywhere forces every element of C to be one of the at most three singleton points, impossible for h≥6. For q=2 the required D=1 excludes 2a=0 (otherwise D(x)≥2). The three distinct singleton points are all allowed and the tripling fiber must partition the remaining h−3 points. Its size is zero or t dividing h, giving h≤6 as before. This contradicts h≥8.

### 4.3. Deleted direction and target both in H

Now C=H and both doubling fibers exist. No allowed point outside H can contribute; both entire fibers must be contained in H, as the deleted points also lie in H. In particular K⊂H and x,x−a∈2H. Therefore q divides h. Also G[3]⊂H, with trivial intersection with K, so qt≤h.

For q=4, every y in H minus the two deletions and the at most three singleton points must have D=2 from the tripling indicator and one doubling equation. Thus h−5≤t≤h/4. Because q divides h and h≥6, h≥8, impossible.

For q=2, summing D=1 over H minus {0,a} gives h−2≤3+t+4=t+7. Since 2t≤h, h≤18. Thus n=2h≤36. No further unbounded case remains.

## 5. Exact finite remainder

The only orders not proved analytically above are n≤36. Use the independent [Python certificate](../sims/triple_punctured22.py), with no dependencies. By the finite abelian structure theorem each group of order ≤36 is represented by a nondecreasing list of cyclic factors ≥2 with product ≤36. Recursive generation with remaining product budget (the empty list, then each next factor d between the lower bound and budget and recurse with budget//d) exhausts all such lists, including redundant isomorphic decompositions. There are 85 lists with product 7..36. For each list, construct literal Cartesian tuples, componentwise addition, negation, doubling and tripling. For each nonzero deleted direction a, enumerate every unordered triple of the remaining points once, accumulate its incidence at its literal sum, and compare every incidence with (1). Then compare the complete positive-uniform profile with the six clauses of the theorem, including all x and a. The exact local run reports:

```
PASS 85 direct cyclic factor lists, 51546 profiles,
1395660 forced incidences, 5599608 literal triples,
152 positive profiles (isomorphic lists may repeat)
```

The positive orders are 8,12,16,18,32. The finite exceptions are exactly clauses 4–6 (C4×C2, C8, and the two order-twelve groups). In particular C12 with a of order three and x of order four, and C2²×C3 with a of order three and x a nonzero binary point, are genuine new mixed-order examples beyond the earlier listed unique-involution-direction cases. Formula (1) also directly verifies these order-twelve profiles: in C2²×C3 the three singleton points cover C and tripling contributes on the whole coset; in C12 the tripling fiber occupies the other odd coordinate, complementary to the three singleton points. Both doubling equations are absent.

[Lean arithmetic](../sims/TriplePunctured22Scalar.lean) checks seven universal scalar lemmas, including the cap, the outside-coset inequalities, the q=2/4 inside bounds and the odd-order cutoff, with only propext, Classical.choice, Quot.sound. Local Lean 4.36.0-rc2 PASS; no sorryAx. The finite profile replay is an exact independent Python computation, not a fully kernel-formalized group theorem. A direct monolithic Lean finite-table reduction was stopped because of local memory/time cost; no finite-table kernel acceptance is claimed. The forced-pair count, finite abelian structure theorem, group-theoretic fiber arguments and infinite-family equivalence are analytic.

## 6. Status and next obligations

This closes the exact two-deletion singleton classification at k=3 (and its complementary size), not all k. Existing all-size binary, exponent-four and C2×elementary-odd special families are consistent; the two order-twelve exceptions add genuinely different mixed directions. The k=2 matching classification is already in [A71's theorem](even-two-point-order-four-agent71.md). Independent nonauthor review and scoped external priority remain pending. No new original-problem count. A promising next step is a similarly literal k=4 forced-triple formula, with separate control of 2- and 3-torsion terms, rather than a larger finite sweep.
