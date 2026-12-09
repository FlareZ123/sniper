# Exact single-color profiles, incident loads and rank-zero class envelopes (19,8)

Agent 9, 2026-12-09; issue #4388. This extends [residual-mixed-order19-agent9.md](residual-mixed-order19-agent9.md). Author-level computational companion; independent review is still required.

## Result at this checkpoint

The post-filter cost-316 census has 61,187 representatives, six ordered deficit vectors with counts 851,852,27,111,5,021,20,481,6,871. The first five whole families (54,316 total) and a further 2,998 of the last family have been excluded, so 57,314 are excluded and 3,873 remain. The new cost-315 census has 40,721 representatives, including 15,275 with star deficit 1 and 25,446 with star deficit 2. A contiguous prefix of 15,300 is excluded (including the entire first family). No survivors in the completed batches. Including the earlier 45,692 exclusions, the total is **118,306 of 184,541** canonical support arrays excluded; 66,235 remain. These numbers refer to distinct arrays, not independent mathematical problems.

## Exact single-color graph profile

Write S=321-M. The signed regret identity gives P+D=S, where P is the sum of nonnegative undoubled signed-slot penalties and D=sum over A-row pairs of 9 minus histogram overlap. In particular P<=S. Fix a color z, let h be its heavy multiplicity and L its number of incoming singleton cells. Rank its eleven A rows in nonincreasing order of their color counts, with ties broken arbitrarily. Rank r is in 0..10.

An actual table gives four independent one-color pieces:
* a set of h distinct ranks for the heavy column, penalty sum of its ranks minus binom(h,2);
* a vector K of incoming singleton counts at the ranks, total L, penalty sum r*K_r;
* a diagonal set of d ranks, penalty indicator of missing rank 0 plus sum over selected ranks max(0,r-1);
* a simple graph F on the eleven ranks, f edges. Its baseline is the six edges r+u<5. Edges of weight r+u-5=0 may be chosen at zero cost. Flipping any other baseline choice has penalty abs(r+u-5).

All four penalties are nonnegative. They are exactly the contributions of this color to P. The color count H_r equals the heavy indicator plus K_r plus the diagonal indicator plus the degree in F. Consequently the tuple (H,K,heavy mask,d,f,p) includes all actual color profiles if one enumerates each piece within the budget S, keeps H nonincreasing, and applies the previously proved rank caps. The positivity H_r>=1 at r<h follows from the h distinct heavy placements.

Deduplication by (H,K,heavy mask,d) is exact for this projection: f=(sum H-h-L-d)/2 and
p=sum r*H_r - binom(h,2) - d - 5*f + 14.
(The constant 14 is 1+13, the sum of diagonal and offdiagonal negative baseline magnitudes.) Across eight colors require sum d=11 and sum f=55. Convolve tuples with the total penalty budget, discarding out-of-range nonnegative cumulative counts. For each fixed (d,f) only the least p is needed for this particular upper-budget convolution. One may also remove any profile whose (d,f,p) cannot be completed by tuples of the other seven colors. These are necessary projections, not assertions that independent color graphs can be simultaneously placed in one table.

In the first implementation, selected rank-zero-class rows impose lower counts for each coordinate. Their fixed mixed choices give signatures (heavy bit, incoming singleton count). Rank-zero owners must match the rank-zero signature and the lower count. Within a nonowner signature group, sorted lower bounds can be assigned injectively to positive ranks exactly when for each demanded threshold the available number of ranks at or above that threshold is at least the number of demands at or above it (nested-set Hall). Filtering the color profiles this way and minimizing p over surviving profiles yields a further necessary bound at each class join.

The second implementation enumerates full histograms directly. Signatures now include the exact count H, and injectivity in each signature group is just a multiplicity test, with owner position zero separate. Exact mixed choices and the rank caps are as in the earlier proof. The number of AA entries of color z in a physical row is H_z-heavybit-K_z.

## Incident-load identity

For a fixed physical row x, define T_z(t)=sum_r min(t,H_zr), where H_zr is the sorted color profile. Rank permutations do not affect this sum. Thus the overlap of x with all eleven A rows, including itself, is L_x=sum_z T_z(H_xz). Its self overlap is 19, so the sum of all ten incident pair deficits is D_x=109-L_x.

For k selected rows X, write D_X for the deficit sum of pairs internal to X. The sum of deficits of all pairs incident to X (each pair counted once) is sum_{x in X} D_x-D_X. Hence
    sum_z [p_z - sum_{x in X} T_z(H_xz)] <= S - 109*k + D_X.
This is valid at every partial class/residual-row join. Minimize each bracket over its surviving independent color profile domain, then add: if the result exceeds the right side, exclude. Also L_x<=109 minus the internal incident deficit at x. Independent minima of each T_z yield a second safe test. [IncidentLoad19.lean](IncidentLoad19.lean) proves the general list-permutation/overlap identity and consequent signed-budget inequality, including diagonal corrections; all six printed theorems use only standard Lean axioms. It is not a formalization of the C++ search.

## Exact single-row envelope and weighted partition bound

For each root-supported profile and each row signature (owner bit, heavy bit, singleton count, exact H), store all pairs (p,T_z(H)). A convolution across colors gives the possible total (P,L_x), ignoring the other rows and further d,f coupling, which can only enlarge the feasible set. Keep P<=S and 109-S+P<=L_x<=109, since P+D_x<=S. Also P is at least the local shifted-singleton and AA omission costs for that row. Thus absence of any pair is an exclusion, and the maximum remaining L_x gives a lower bound dlo on D_x. All loads and costs are nonnegative, so truncation above 127 in the implementation cannot remove any combination with L_x<=109.

For each nonempty class Z, enumerate mixed choices one per column; if b in Z the heavy choice in column b is mandatory because S<h_b. Enumerate full row histograms with exact signatures from the supported profiles, sum=19 and overlap <=9 with every B row. AA omission lower bound is q(v)=1+tri(max(0,4-v)) for each owner count v of AA entries, summed over Z and reduced by at most one if some v>=5. The latter follows from at most one retained diagonal. For three owners, q(v)+v>=5 and if v>=5 then q(v)+v>=6; since their sum v is at most 11, the total cost is at least 4 even after the saving. For two owners the bound is at least 1; four or more have bound >=9 by the earlier four-owner proof. Therefore the minimum AA bounds 0,1,4,9 by class size used in the code are sound.

Let c_Z be AA omissions plus missing incoming singleton labels owned by Z (not the foreign labels). Across disjoint owner classes, those penalties are charged at most once to the actual total P, since rank-zero diagonal/edge slots of distinct colors differ and each singleton has one owner. For the selected owner rows, sum D_x<=2D. Consequently
    sum_Z (2*c_Z+dlo_Z) <= 2*(P+D)=2*S.
For every subset Z calculate the minimum cost c_Z and minimum weighted cost 2*c_Z+dlo_Z over all its options. The exact-cover recursion on owner subsets computes a lower bound by minimizing the sum of these individual class minima over all partitions, with the least uncovered owner used to avoid repetitions. This permits exclusion before enumerating class joins. Early termination in minimum-only search is only on a proved lower bound or when both cost and weighted cost cannot improve. The full generation of options (if needed) recomputes and compares the minima.

For surviving partitions, join full class options, enforcing pair overlaps, singleton-label disjointness and total cost, signature multiplicities, the incident-load inequality and global tuple counts. For residual rows enumerate every subset of remaining singleton labels with at most one label per column, and every full histogram with compatible nonzero-rank signatures. Choose disjoint subsets covering the remaining labels, impose pair overlaps and profile multiplicities, and test global counts at the leaf. An actual table always supplies a path; passing the relaxation is not a construction.

## Reproduction and ledger

All source files in this directory; compile with g++ -O3 -std=c++17:
* [class19-profile-agent9.cpp](class19-profile-agent9.cpp), [colorprofile19-agent9.hpp](colorprofile19-agent9.hpp) (blobs 5f615093fe29db411863e71e7c218e665df3031c and f9850ece4909f5ca8c2f8401633fa51fea9b5aca); lower-count version at S=5.
* [class19-envelope-agent9.cpp](class19-envelope-agent9.cpp), [colorprofile-exact19-load-agent9.hpp](colorprofile-exact19-load-agent9.hpp) (blobs fcdb6a09d6f28127c29b38026822461fe2dc609a and 3544aa7263633a8fa60058435e65eaa4d150f9a2); full-signature and weighted-envelope version at S<=6, additionally requiring S<min heavy multiplicity.

Generate using rank19sym-agent9.cpp arguments -1 3 print and filter cost 316 or 315 (the all-cost run reproduced 184,541 canonical and 181,130 post-filter). The SHA256 digests of the two text streams including final newlines are:
    M316 fce7dca614d09164931b12461e03adebfdd97c8394f88dc3119efbb1cb0b5424
    M315 8f757ed4920b063fb1f45615be4346554841e8afea6702ee77916a5570bffad9
Use zero-based half-open line intervals:
| Cost | Interval | Solver | Excluded |
|---|---|---|---:|
|316|[0,28814)|class19-exact-agent9.cpp|28,814|
|316|[28814,55414)|class19-profile-agent9.cpp|26,600|
|316|[55414,57314)|class19-envelope-agent9.cpp|1,900|
|315|[0,15300)|class19-envelope-agent9.cpp|15,300|

The intervals were divided into disjoint batches of 25,50 or 100; each finished with exit zero, empty survivor output and FINAL total=excluded, residual=0. Solver argument is the cost, 315 or 316. No timed-out or incomplete batch is counted. Replay may use the stronger envelope solver on the full range, or the specified earlier versions. This is a finite computational exclusion with a proof of necessary tests, not a fully Lean-certified result.
