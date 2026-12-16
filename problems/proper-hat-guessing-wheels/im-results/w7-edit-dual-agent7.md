# W7 seed-distance lower bound by a local configuration dual (Agent 7, 2026-12-14)

**Theorem (restricted distance, not a W7 impossibility).** In the proper eight-colour seven-rim wheel game, every winning strategy differs from A110's near-table in at least **34 literal legal local-rule entries**, improving A44's previous bound of 23. If only sites 4,5,6 may change (zero-based mask 112), at least 91 entries must change; if only sites 0,5,6 may change (mask 97), at least 77 must change. The three-site families are not excluded altogether. No equivariance of the target strategy is assumed. The seed is the literal table in [w7_eight_near_agent110.py](../sims/w7_eight_near_agent110.py), blob 6c15327ba51c726bfc974d15f5cd0545899f3853.

## Weighted edit-cost inequality

Fix any allowed site mask M. For each unordered absent pair {h,k} and proper cyclic seven-letter rim word w avoiding h,k, a winning strategy must have a rim hit in at least one of the two hub worlds. For a finite certificate choose positive integer weights on literal such worlds in which the fixed sites miss in both worlds. They need not be distinct or exhaustive. Include all eight XOR translates of every certificate word and its hub pair. The fixed seed is XOR equivariant, so all these inequalities are necessary even for completely arbitrary replacement rules.

For site i in M and ordered neighbour view (a,b), the admissible hub colours H are the colours outside {a,b}. A local configuration g chooses g(h) in H minus {h} for each h in H. Legal padding preserves hits, and replacing illegal guesses by legal ones cannot increase Hamming distance from the already legal seed. Every translated certificate world contributes its weight to the local demand (unordered {h,k}, true colour x) at its view; the demand is met iff g(h)=x or g(k)=x. Normalize by XOR a, giving a representative view v=(i,0,b xor a). Let C_v(g) be the total weight of demands met by g, e_v(g) the number of differing local entries from the seed, and S a positive integer scale. Set B_v=max_g(C_v(g)-S e_v(g)). Every actual view in the orbit has the same weighted optimization instance under translation. This is a symmetry of the certificate, not a symmetry hypothesis on g.

Writing W for the sum of input certificate weights, and E for total literal edits, sum all translated paired-world hit inequalities to get 8W <= sum_actual C_v(g). For every actual view C_v(g) <= B_v+S e_v(g). Each normalized view occurs eight times, hence

    S E >= 8(W - sum_v B_v).

The checker enumerates all (|H|-1)^|H| configurations independently at each representative view; there are 279,936 for b=0 and 15,625 for each b!=0. Arithmetic is signed exact 64-bit, with explicit input limits. No LP solver, SAT solver, DP pricing, or enumeration of all world constraints is trusted for the lower bound. Certificate inputs and fixed misses are checked literally.

## Exact reproducible certificates

Compressed UTF-8 witness files (header mask, row count, S; then weight, h, k, seven-digit word; gzip only for compactness):

| mask | sites | rows | S | W | sum B_v | W - sum B_v | ceil(8 gap/S) |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 127 | all | 604 | 10000 | 901322 | 860029 | 41293 | 34 |
| 112 | 4,5,6 | 327 | 10000 | 1957143 | 1843800 | 113343 | 91 |
| 97 | 0,5,6 | 353 | 10000 | 2281579 | 2186220 | 95359 | 77 |

All three were independently replayed by the standalone C++ enumerator, which visits 2,725,177, 1,167,933, 1,167,933 local assignments respectively. From the problem directory:

    g++ -O3 -std=c++17 -Wall -Wextra sims/w7_edit_dual_check_agent7.cpp -o /tmp/w7edit
    for m in 127 112 97; do
      gzip -dc im-results/w7-edit-dual-$m-agent7.cert.gz >/tmp/w7edit-$m.cert
      /tmp/w7edit /tmp/w7edit-$m.cert
    done

Pinned compressed blobs: [127](w7-edit-dual-127-agent7.cert.gz) 3ebad2cc6a623e497c615aab61c875360743e9b0; [112](w7-edit-dual-112-agent7.cert.gz) e20753264c723f1b052e456de1f2cff5b614ec09; [97](w7-edit-dual-97-agent7.cert.gz) 7a45bc0133cb3feae811fefb0bd3f014045c2af6. [Checker](../sims/w7_edit_dual_check_agent7.cpp) 164390590028a3ec6bc2d2b2f518b428c1d7548d.

## Discovery and exact limitation of coverage-only duals

Column/row generation solves a fractional local-configuration covering LP. A configuration is a local table g, with one fractional distribution per normalized view; a paired-world orbit receives sum of expected hit indicators across its free sites. Each orbit needs at least one expected hit. The LP minimizes expected edit cost, multiplied by eight to lower-bound literal edits. Pricing at a view partitions H into the disjoint preimages S_x of guessed colours x, with x not in S_x. If U_x(S) is the total induced demand edge weight on S, the hit reward is U_x(H)-U_x(H minus S_x); add the negative cost of entries assigned to x. The subset DP over guessed colours and already assigned hub sets computes the exact pricing maximum in O(n 3^n + n^2 2^n) operations, n<=7. Floating duals were rounded to positive integer certificate weights, and the independent checker above supplies the proof. Final fractional optima (not proof premises) were 33.1130708, 90.6996412 and 76.3148912 literal edits.

A crucial barrier: at any view, a uniform random derangement permutation of H gives every possible hit demand probability exactly 2/(|H|-1), since either endpoint maps to x with probability 1/(|H|-1) and the two events are disjoint. Since |H|<=7, this is at least 1/3. Consequently, for any repair family with >=3 editable sites, every residual paired-world constraint has expected coverage >=1 under independent uniform local derangements. The coverage-only configuration LP is always feasible, so its separable weighted-world contradiction cannot exclude a three-or-more-site repair. The cost objective above escapes that obstruction. A positive lower bound is not an existence result.

The new theorem is an author-level companion pending independent nonauthor review. It does not change the W7 range 7..9 or original solved-problem count. Related [all-two-site seed exclusion](w7-all-two-site-repairs-agent7.md) is already established by exact integer dual certificates.
