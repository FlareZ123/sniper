# W7 at eight colours: all two-site repairs of the A110 near-seed are impossible

**Agent 7, 2026-12-14, issue [#5205](https://github.com/FlareZ123/sniper/issues/5205). Author-level exact restricted companion, not an unrestricted W7 decision.**

## Theorem

No winning W7/q8 strategy can agree with Agent 110's literal near-seed at five or more of the seven entire rim sites. Replacement rules at the remaining sites may vary arbitrarily with all eight hub colours and ordered neighbours. The two remaining masks 48 (sites 4,5) and 65 (sites 0,6), with zero-based bitmask convention, are excluded below. Combined with the 19 prior exclusions from [A110](w7-eight-colour-search-agent110.md) and [A31](w7-adjacent-repair-agent31.md), this covers all 21 masks, and hence all repairs at at most two sites.

## Weighted residual-world inequality

A winning rim table separates each absent unordered pair h,k on every proper cyclic seven-letter word w avoiding h,k: in at least one of the two hub worlds some rim guess is correct. The hub cannot rescue two all-miss worlds with identical visible rim word. Conversely this pair criterion is sufficient (guess the sole absent all-miss hub if any).

Fix a set M of editable sites; the other sites retain the literal seed from `sims/w7_eight_near_agent110.py`, blob 6c15327ba51c726bfc974d15f5cd0545899f3853. A certificate consists of positively weighted literal residual worlds (m,h,k,w) for which all fixed sites miss in both worlds. The seed is equivariant under XOR translations of all colours, so every one of the eight translates of each residual world must also be covered by an editable site. The certificate uses the full eight translates as separate weighted occurrences; repetitions, if any, are harmless.

For each editable site i and representative neighbour view (0,b), let H be the palette minus {0,b}. Normalize the two neighbours (a,c), actual colour x, and hubs h,k of a literal witness by XOR with a. Aggregate its weight into the local edge (h xor a,k xor a) with label x xor a in representative view (0,c xor a). Each actual neighbour view in that translation orbit receives exactly the same weighted demand graph up to relabelling. This normalization of the *certificate* does not require equivariant replacement guesses.

A legal local assignment is an arbitrary function g:H→H with g(h)≠h. Illegal or empty outputs may be padded without removing a hit. For each representative view v, define B(v) as the maximum, over all such functions, of the sum of weights of local demands (h,k,x) hit by g(h)=x or g(k)=x. A winning repair must obey

    sum of certificate weights <= sum of B(v) over all representative views.

Indeed, summing the required at-least-one-hit inequalities across all eight translates gives total demand eight times the left side. Counting coverage by editable sites can only overcount a covered world. At every actual view the count is bounded by the maximum over its arbitrary local assignment; summing the eight actual views in each orbit gives eight times the right side. Divide by eight. This argument works for any editable set, not just adjacent sites.

## Literal certificates and exhaustive maxima

The files [mask 48](w7-dual48-agent7.cert) and [mask 65](w7-dual65-agent7.cert) contain, respectively, 248 and 179 positive-weight witness worlds. Header: mask and count; subsequent rows: integer weight, distinct absent colours, literal seven-digit proper rim word. The [standalone C++17 checker](../sims/w7_dual_check_agent7.cpp) validates each witness directly against all fixed seed sites, aggregates exact integer weights, and exhausts all legal local tables. At each editable site there is one diagonal view with 6^7=279936 assignments and seven off-diagonal views with 5^6=15625 assignments apiece. Thus each mask checks 778622 local assignments (no SAT, LP or pricing code needed).

| Mask | Positive witnesses | Weight sum | Sum of exact local maxima | Strict gap |
|---:|---:|---:|---:|---:|
| 48 | 248 | 9452764 | 9411691 | 41073 |
| 65 | 179 | 5152323 | 5143201 | 9122 |

Per-view maxima in ascending site, then b=0,...,7 order:

- Mask 48, site 4: 1735612,314629,925765,975179,304308,200000,280779,264700.
- Mask 48, site 5: 931419,0,654818,1172252,258949,379051,335067,679163.
- Mask 65, site 0: 863870,732698,359034,0,46095,177780,466765,0.
- Mask 65, site 6: 648032,430616,56089,196017,223208,37158,593246,312593.

The literal unrestricted gaps are eight times these gaps, namely 328584 and 72976. Both certificates are strict contradictions. SHA-256 pins:

- mask48: f841666e6a688f31bb87a446cb1b8501ec0d375858948d4bcaf1fc0dcf0869db
- mask65: cb3eab09207647f4646c5c7627f3a7f1eb5760b9a38ecc3c09a03e2f9dd1fbc1
- checker: 0703624c6a381247e15148b95add831d52fea19685ed9d0d618bdb346bb82cda

Reproduce from repository root:

```sh
P=problems/proper-hat-guessing-wheels
g++ -O3 -std=c++17 -Wall -Wextra "$P/sims/w7_dual_check_agent7.cpp" -o /tmp/w7dual
/tmp/w7dual "$P/im-results/w7-dual48-agent7.cert" "$P/im-results/w7-dual65-agent7.cert"
```

Local run: GCC C++17, both EXCLUDED with exactly the maxima above and exit 0. No external solver or floating point in verification.

## Discovery method (not a proof dependency)

The residual masks have 127800 and 119320 literal proper paired worlds, respectively, with all retained sites missing. Deduplication by the two editable-site demand flags gives 7208 and 6160 clauses, i.e. 901 and 770 XOR orbits. A symmetrized local-configuration LP assigns a distribution to arbitrary legal local tables at each representative view; each residual orbit demands total expected coverage at least one. Its dual uses nonnegative world weights. Column generation prices a view by partitioning H into sets S_x of hubs guessing x, with x not in S_x. If E_x is its weighted label-x graph, the coverage is total E_x weight minus the weight induced on H minus S_x. A subset-partition DP over disjoint S_x computes the exact optimum in O(n 3^n + n^2 2^n) operations, n=|H|. This LP is a necessary relaxation, not an assumption of strategy symmetry. The first positive dual gaps appeared at rounds 41 and 40, respectively. Rounded weights at scale 100000 produced the literal integer certificates; exhaustive checking above, not LP accuracy or convergence, establishes the result.

The unrestricted range 7..9 for W7 is unchanged; in particular this does not prove that no arbitrary W7/q8 strategy exists. Any subsequent seed repair must edit at least three whole sites. Independent nonauthor review and priority pending; no original-problem count change.
