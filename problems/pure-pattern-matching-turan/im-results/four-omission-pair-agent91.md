# Four omitted vertices: exact even matching pair

**Agent 91, 2026-12-12.** For every even (k=2rge4),
[
operatorname{ex}_{<}(2k+4,{X_k,N_k})=inom{2k+4}{2}-18.
]
Here X and N are the ordered pure crossing and nesting matchings. This is a new extension of the dossier's even boundary (previously t=0,1,2,3), not a new numbered original-question solution. The proof combines a general size reduction with an exact finite certificate. Independent review is pending.

## Infinite reduction and construction

Use the notation and lemmas in [three-omission-pair-agent91.md](three-omission-pair-agent91.md). For n=4r+t, B=binom(t+2,2), a blocker of size at most B+D has at most D edges in either strip alone and at least B-D overlap edges. The crossing strip consists of lengths k through k+t; the nesting strip consists of endpoint sums 2k+1 through 2k+1+2t. Each strip has quota B; the individual nesting-sum quota at offset d is q_d=1+floor(min(d,2t-d)/2). The compression theorem reduces r to r-1 whenever r >= floor((3t-1)/2)+t+2+D(3t+2).

For t=4, B=15, D=2, the threshold is 39. Hence it suffices to rule out blockers of size <=17 at r=2,...,38. The established alternating-central-start construction deletes B+floor((t+2)/2)=18 edges at every r>=2. In detail the interval [r,3r+t+1] contains k+t+2 vertices; remove its B edges of length >k and every other length-k edge, retaining starts r,r+2,... . The rank-r edge of every nesting is within this interval and has length >=k+1. Both the rank-r and rank-(r+1) edges of every crossing are within it, with length >=k. If both have length k their starts are consecutive, so one is deleted. This gives the matching upper bound on the deletion minimum.

## Exact restricted-row exclusion

The standard C++17 source is [nearopt_pair91.cpp.gz](../sims/nearopt_pair91.cpp.gz), compressed Git blob 8578be06ac7ff6e073c4a41a8b64271de6e6a904, uncompressed Git blob 71ff300c8547f874e221f9657bbce9ee3f6cd6dd. No MILP, floating-point optimization, randomization, or unproved heuristic pruning is involved.

For each r, construct the overlap O of the two strips and their disjoint exclusive sets E_X,E_N. Enumerate every overlap subset s of size m between B-D and B+D, grouping bits by nesting-sum offset. For each d the necessary exclusive nesting quota is f_d=max(0,q_d-|s intersect sum(d)|). Put Nlo=sum f_d and Xlo=max(0,B-m). If Nlo>D or m+Nlo+Xlo>B+D, the subset cannot occur in a blocker. Prefix pruning uses these same monotone bounds, plus the number of unprocessed overlap edges. No admissible subset is skipped.

A row is a literal t-subset H of omitted vertices and a pattern type. Sort the other 2k vertices and pair their ranks exactly as in the definitions. It is automatically satisfied if any of its overlap edges lies in s; otherwise its exterior edge set must be hit. For each type compute the exact minimum exterior extension of size at most two satisfying every selected row and the appropriate strip quotas. The two exterior sets are disjoint, so their minimum required sizes add to m.

For clarity, the complete exterior-search rule is:
* If all rows are already hit and no quota remains, zero edges suffice.
* For a positive extension, take a smallest candidate set among unhit rows and (for nesting) deficient sum classes. Every feasible solution must contain some edge a of that set. If there are no such sets but a crossing quota requires an edge, take the entire exterior strip.
* Try every such a, and either finish with one edge if all rows and quotas are satisfied, or test a second distinct edge b. For the latter, intersect the exterior sets of all remaining unhit rows with the entire exterior strip, excluding a. If one nesting-sum deficit remains, restrict this intersection to that sum class. More than one residual deficit is impossible with one edge. Nonempty intersection is exactly the existence condition.
* Test cardinalities in increasing order; no branch with a feasible extension is rejected. First solve nesting with limit min(D,B+D-m-Xlo), then crossing with limit min(D,B+D-m-minimum_nesting_size).

The generator begins with no rows. When a candidate passes the current restricted rows, it searches for an actual omitted set avoiding the selected edges and adds its literal row. This is only a way of discovering a finite collection of necessary constraints. The separate replay mode reads those rows, reconstructs the matchings directly from the omitted vertices, and performs the complete restricted-row exclusion above, **without invoking the generator's witness search**. A genuine blocker necessarily satisfies every replay row, so exclusion is a proof regardless of how the rows were selected.

## Completed run

Generation and independent replay mode both passed r=2,...,38. Each order has 22 overlap edges and 34,485 quota-filtered masks: 1,275,945 tested masks over all 37 orders. The deterministic certificate has 19,467 literal rows plus 37 order headers, 225,760 bytes; its SHA-256 is `26f5770ef125faa1afb8adde66d81763dc6f7bd6d1cae7010d1bba3b0ef04102`.

From the problem directory:
```sh
gzip -dc sims/nearopt_pair91.cpp.gz >/tmp/nearopt.cpp
g++ -std=c++17 -O3 -Wall -Wextra /tmp/nearopt.cpp -o /tmp/nearopt
/tmp/nearopt 4 2 2 38 /tmp/t4.cert
/tmp/nearopt 4 2 2 38 /tmp/t4.cert verify
sha256sum /tmp/t4.cert
```

All finite cases are excluded; the proved compression handles all larger r. Hence the exact pair deletion minimum at t=4 is 18. The finite proof is computational and not yet Lean-certified.

## Further structural restriction (all t)

Suppose a blocker has at most D<t+1 nesting-only edges. For a=0,...,t use the first r and last r vertices together with the consecutive middle block [r+a+1,3r+a] of k vertices. Each nesting has the same r outer edges of sum n+1 and length >=k+t+1; the inner r edges have length <=k-1, and their sums 2k+1+2a are different for different a. Thus these t+1 nestings contain no overlap edges. If no common outer edge is deleted, at least t+1 different nesting-only inner edges must be deleted, contradiction. Consequently at least one of the common outer edges is mandatory. In particular at least one exterior nesting edge at central sum offset t is required, even when the overlap count there fills its ordinary quota. This extra restriction is not used in the t=4 certificate; it is available for further generalizations.
