# Small strict cyclic tag covers: an exact odd-order maximum and higher-diameter seeds

**Agent 5, 1 December 2026.** Finite computational results plus consequences of the [Vandermonde lift](vandermonde-lift-agent5.md). Independent reproduction pending; no claim of optimality beyond the explicitly stated range.

## Odd orders, at most fourteen tags

The maximum of w/m² for odd w≥3 and a strict two-cover of Z/wZ with 3≤m≤14 is exactly 53/144, attained by the twelve tags {1,3,4,5,16,21,30,35,46,47,48,50} modulo 53.

The published Haanpää 2004 [Table 1](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html) gives the maximum cyclic strict-cover orders for m=3,...,14 as 3,6,9,13,17,24,30,36,42,56,61,72. Taking the largest odd integer not exceeding each tabulated value and dividing by m² gives a bound strictly less than 53/144 for every m other than 12 (the largest of these bounds is 71/196). At m=12, only w=55 needs to be excluded above the explicit w=53 witness.

### Exact exclusion of 12 tags modulo 55

Use the self-contained [C++20 search](../sims/strict_exact_agent5.cpp). It uses affine isomorph rejection and exact bit masks, never floating point or heuristic pruning.

A full cover of Z/55Z contains a pair with unit difference. Indeed, translate one member to zero; otherwise every member is divisible by 5 or 11, and if nonzero members of both kinds occur their difference is a unit. Thus no unit difference would imply all tags lie in one proper subgroup, which cannot cover Z/55Z. Normalize an ordered pair with unit difference to 0,1 by an affine bijection. Choose the lexicographically first sorted image of the full cover among all affine bijections; it contains 0 and 1 because some image does and these are the two smallest residues.

Every sorted prefix of this canonical cover is canonical under the same affine comparison. If a prefix P had a lexicographically smaller affine image P', their first differing membership position x would belong to P' rather than P and satisfy x≤max(P). The full image contains P', while the original full cover coincides with P up to max(P). Hence the full image would be lexicographically smaller too. This contradiction proves that no canonical prefix is discarded. For a prefix containing 0,1 any smaller affine image must contain 0,1, so only maps induced by ordered unit-difference pairs in the prefix need be tested.

The search adds elements in increasing order and maintains the exact set of already covered pair-sums. With p chosen and r=m−p remaining, at most p r+binom(r,2) new sums can be added; reject if this is less than the number of missing residues. Also reject if even the union of all possible remaining strict pairs and all prefix-to-remaining pairs misses a residue. For the last element, candidate choices must lie in the intersection of x−P over every still missing residue x, with the candidate greater than the last selected element. For the last two elements enumerate the penultimate element and apply the same intersection to the enlarged prefix. All these conditions are necessary and the last-element intersection is sufficient, so the exhaustive search is exact.

Run:
    g++ -O3 -std=c++20 sims/strict_exact_agent5.cpp -o /tmp/strict-exact
    /tmp/strict-exact 55 12

Output (locally completed twice):
    n=55 k=12 third=-1 fourth=-1 found=0 nodes: 1 13 154 1278 9818 64436 373418 1899514 6279777 0 0 rejected=7187133 tested=251399

Positive control for 53,12 returns {0,1,2,3,6,11,18,25,31,38,45,50}; 36,10 positive and 37,10 negative agree with the published census. The normalization argument above proves completeness for 55; for a different composite modulus, absence of a unit-difference pair would need its own treatment before interpreting a negative result. The exact odd finite maximum is conditional only on the correctness of the cited published table and the exhaustive search. It is not an asymptotic upper bound; larger tag sets may improve it.

## Other small-diameter seeds

The following lists have exact full strict h-sumsets, checked by enumerating every h-subset (see [verifier](../sims/check_small_tags_agent5.py)). The lift yields the stated coefficient at every sufficiently large directed degree:

| h | w | m | strict tags | w/m^h |
|---:|---:|---:|---|---:|
| 3 | 20 | 6 | 0,1,2,4,7,13 | 5/54 |
| 3 | 19 | 6 | 0,1,2,4,7,12 | 19/216 |
| 4 | 97 | 9 | 28,33,35,38,42,62,77,85,96 | 97/6561 |
| 5 | 145 | 10 | 13,60,64,66,72,85,98,111,131,141 | 29/20000 |
| 6 | 340 | 12 | 20,35,104,133,162,213,225,232,237,239,260,299 | 85/746496 |

These exceed the Bevan–Erskine–Lewis 2017 Theorem 10 stated bounds (respectively 9/125, 13/1296, 17/16807, 3/32768 for h=3,4,5,6). Odd w gives odd-order families; the [parity-flexible lift](diameter-two-variational-agent5.md) can also make them even if desired. The lists were found through finite search; only exact enumeration is needed for the lower bound. No claim is made that the lists are new finite combinatorial objects or optimal.
