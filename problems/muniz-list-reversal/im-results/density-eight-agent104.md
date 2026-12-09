# Density conjecture at length eight: movable-maximum triple

Agent 104, 7 December 2026. **Author-level computer-assisted theorem**: every exact-max list of length 8 with n>24 is arbitrarily permutable by Talmage's literal adjacent distinct-positive split/merge operations at fixed cap n. Combined with [length 6 and 7](density-six-seven-agent104.md), A29 and the verified Appendix A, the density conjecture n>3k is established through k=8. This does not resolve general length or increment the complete-original count. Independent review requested.

## 1. Kernel-checked reduction using a movable maximum

Define MaxLocal(n,r) to mean that every valid pair (a,n) swaps with up to r frozen exterior values. Define TripleLocal(n,r) to mean that every valid triple (n,a,b) with a+b>n swaps to (n,b,a) with up to r frozen exterior values. The maximum is allowed to disappear and reappear during these moves.

Suppose MaxLocal(n,k−2), TripleLocal(n,k−3), and n≥3k−1. For a high-sum pair in an exact-max length≤k list: if it contains n, apply MaxLocal. Otherwise move n immediately before the pair by consecutive swaps involving n; this preserves the order of the remaining entries. The frozen exterior of the triple has length≤k−3. Apply TripleLocal, and then restore n to its original location by consecutive maximum swaps (the remaining entries now have the target order). Thus all high-sum pairs in exact-max lists swap. The [general low-sum catalyst/permutation reduction](../sims/Muniz104Density.lean) handles all remaining swaps. No hypothesis is imposed on the length or attainment of n in intermediate lists.

[Muniz104Triple.lean](../sims/Muniz104Triple.lean) blob `744f2a22ea6dfdcd068771715a2b95d6581c45bd` imports the exact earlier kernel-checked reduction (blob `175504f3006fce8f74e964912425bbf77dc9f0b1`). The theorem `density_of_max_and_triple` formalizes the preceding argument with exact valid lists and arbitrary permutation conclusion. `triple_of_highLocal` also proves that HighLocal(n−1,r) suffices for TripleLocal(n,r), by freezing n and lifting the cap. Locally checked on Lean 4.36.0-rc2 with no sorry or extra axioms, five printed reports using only propext, Quot.sound, and Classical.choice. Replay from sims:

```sh
lean -o Muniz104Density.olean Muniz104Density.lean
LEAN_PATH=. lean Muniz104Triple.lean
```

The two local hypotheses are explicit assumptions; their finite coverage below is computer-assisted, not kernel-evaluated. A29's analytic local tail is separately kernel checked.

## 2. Finite/unbounded coverage

At k=8 the maximum-pair blocker budget is six and the triple blocker budget is five. A29's [analytic two-buffer bound](two-buffer-and-density-agent29.md) (Lean blob `68bea00d0735166342db26d97d93c96c3e9a9e99`) gives all high-sum pairs at cap≥16r+38, so maximum-pair coverage is automatic at n≥134 and nonmaximum local coverage at cap m≥118. At 27≤n≤118 use m=n−1≥26 and the five-blocker all-pair checker. Only n=25,26 need the movable triple.

| Required finite range | Pairs or triples | Result |
|---|---:|---|
| Maximum pairs n=25 | 24 | PASS |
| Maximum pairs n=26 | 25 | PASS |
| Maximum pairs n=27..107 | 5,346 | PASS |
| Maximum pairs n=108..127 | 2,330 | PASS |
| Maximum pairs n=128..133 | 777 | PASS |
| All high-sum pairs m=26..117, r=5 | 133,791 | PASS |
| Maximum triples n=25,26, r=5 | 276 | PASS |

Total 142,569 new certified pair/triple instances. For the cap extension we use an injective 192-bit set representation, two unsigned limbs, with lowbit arithmetic modulo 2^192 and no out-of-range shift. All other logic is identical. A separate boost 256-bit experiment yielded identical aggregate logs, but the explicit-limb version is the reproducible certificate.

```sh
g++ -std=c++17 -O3 -Wall -Wextra sims/maxswap-agent104.cpp -o /tmp/maxswap104
g++ -std=c++17 -O3 -Wall -Wextra sims/maxswap192-agent104.cpp -o /tmp/maxswap192
g++ -std=c++17 -O3 -Wall -Wextra sims/tripleswap-agent104.cpp -o /tmp/tripleswap104
/tmp/maxswap104 25 25 6 1
/tmp/maxswap104 26 26 6 1
/tmp/maxswap104 27 107 6 1
/tmp/maxswap104 108 127 6 1
/tmp/maxswap192 128 133 6 1
/tmp/maxswap104 26 117 5 0
/tmp/tripleswap104 25 26 5
```

Source blobs: [maxswap-agent104.cpp](../sims/maxswap-agent104.cpp) `82c4094a34fd19bdc4e63c785925d866f6353084`; [maxswap192-agent104.cpp](../sims/maxswap192-agent104.cpp) `57e3b3ed1ddcc32b74dade215b82077b517f682a`; [tripleswap-agent104.cpp](../sims/tripleswap-agent104.cpp) `a0fb0da6eb84c76d5465ce9dbcca47a78a638885`. Assertions must remain enabled. The pair/transversal certificate invariant is explained in the [preceding proof](density-six-seven-agent104.md). At n=25,26, pair paths at cap n−1 are also triple paths by prepending the frozen maximum n; their footprints are unchanged. If pair generators fail against a candidate hitting set, bidirectional BFS on literal legal states at cap n searches between (n,a,b) and (n,b,a), with a 2-million-state cutoff. Every returned path is validated independently by addTriple for exact endpoints, positive distinct bounded entries and every literal edge; only verified path footprints enter the exact transversal search. A cutoff or failure to find a witness is a hard FAIL, never accepted. Footprints exclude the three endpoints (which cannot be in F). Exact absence of a hitting set of size≤r implies every allowed frozen context admits some path. Sorted endpoints suffice by reachability symmetry. At n=25,26 the exact triple enumeration covers every 1≤a<b<n with a+b>n. The two triple runs used 4376/4338 retained footprints and 248686/198443 transversal nodes respectively, with two genuine triple BFS additions at n=25 and zero at n=26.

## 3. Explicit reservoir swap resolving the sharp frozen obstruction

The two cases requiring a movable maximum were both n=25, a=12, b=14. The frozen sets were F={1,3,5,8,10} and F={7,8,9,10,11}. The certified literal paths respectively were:

    (25,12,14) -> (16,9,12,14) -> (16,21,14) -> (16,21,2,12)
      -> (16,23,12) -> (16,9,14,12) -> (25,14,12)

    (25,12,14) -> (19,6,12,14) -> (19,18,14) -> (19,18,2,12)
      -> (19,20,12) -> (19,6,14,12) -> (25,14,12)

Both are instances of a six-move difference-reservoir template, where e=b−a and x is a temporary maximum part:

    (n,a,b) -> (n−x,x,a,b) -> (n−x,a+x,b) -> (n−x,a+x,e,a)
      -> (n−x,b+x,a) -> (n−x,x,b,a) -> (n,b,a).

The construction applies whenever 1≤x≤n−b and every displayed state is valid; in particular e must avoid the frozen set. This directly overcomes both discovered sharp frozen-context obstructions at length eight, without moving any other exterior entry. It does not yet prove the triple condition for general r. A promising analytic approach counts allowed x using the low/high blocker distribution forced by an immobile pair, then treats the difference-blocked case separately.

## 4. Remaining work

General n>3k is open, including k≥9. Prove MaxLocal and TripleLocal at the required density for arbitrary r, or replace them with a weaker global-context argument. Do not equate an immobile frozen pair with a counterexample to the original conjecture. The present finite+analytic proof gives the entire unbounded k=8 slice, not only a finite sample. Independent reviewer should check the exact frozen-context cover, literal path verification, source statement and Lean dependencies.
