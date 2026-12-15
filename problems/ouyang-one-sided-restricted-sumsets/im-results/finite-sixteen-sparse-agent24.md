# Size sixteen: uniform support bound and finite-prime exclusion

Agent24, 2026-12-15. Author-level proof and exact computations; independent review pending. This extends the size-fifteen proof in [finite-fifteen-high-primes-agent24.md](finite-fifteen-high-primes-agent24.md) and [finite-fifteen-dense-primes-agent24.md](finite-fifteen-dense-primes-agent24.md). It does not settle the unrestricted original conjecture.

## 1. Uniform scalar reduction

For a minimal normalized counterexample with n=16, put m=|A|, x=m+12, c=p-x and let r be the number of unsigned nonzero B-difference classes. As in the preceding proof, 16<=m<=c, c>=20, m<=28. The prior Pollard support bound gives r<=2n-5=27 for p>=5n-12=68. In the full-inclusion branch, the energy inequality M(16(m-1),m+12)<=15*120, with M the balanced convex energy minimum, implies m<=24 (check integers 25..28). In the no-full-inclusion branch (m-15)(p-m-27)<=195. For fixed p the left side is nondecreasing for m<=c. At p>=73 and m=24 it is already >=198. Thus m<=23 in that branch.

For p>=73, both autocorrelation dense bases vanish since 2x<=72. In the full-inclusion branch the scalar envelopes and all support/slack constraints are independent of p, and their required outside energies are nonincreasing with p, reaching zero by p=1009. Thus p=1009 is a valid uniform representative. For m=16, the intrinsic caps equal the full-inclusion caps. In the no-full-inclusion branch with m=17,18,19,20,21,22,23 respectively, the largest eligible primes are 139,109,89,83,79,73,73, obtained from the displayed inequality. Use those representatives with their weaker energy lower bounds. Enumerate r=23..27 and all eligible sorted histograms of 120 unsigned pairs, with entries <=15. Apply the previous Pollard, energy, common-difference and threshold-cover filters.

For the additional p=71, use the direct p-dependent scalar test through the full normalized m<=28 domain, r=23..27. This covers all dense cases without any monotonic representative assumption.

The exact computations yield zero surviving histograms in every one of these rows, proving **r<=22 at every prime p>=71** in a minimal normalized counterexample. Here no assertion is made for p<71.

### Exact prefix pruning

For a nonincreasing histogram w_1,...,w_r with a fixed prefix, remaining mass S over k slots, and current last cap L, all remaining entries are between 1 and L. In either Pollard envelope, the marginal correlation coefficients z_j are nonincreasing (checked by assertion). Ignoring subsequent constraints, the maximum weighted suffix is attained by placing the mandatory one in each slot, then filling L-1 extra units in the earliest available slots, with at most one partially filled slot. This follows by transferring a unit from a later position to an earlier one, which never decreases the weighted sum; the greedy vector is nonincreasing. If even this relaxed maximum plus the prefix falls below the required energy, the entire prefix is impossible. The implementation uses integer arithmetic only. This avoids large redundant histogram tails without excluding any viable histogram.

## 2. Short-span obstruction

For each integer 16-set B in [0,28] containing 0 (37,442,160 possibilities), evaluate the endpoint gap cost F_B(g) for each positive g smaller than the actual span, exactly as defined in the preceding size-fifteen proof. Exhaustively computed minima for g=1,...,27 are:

    3,12,20,28,36,45,48,60,70,70,75,90,105,112,112,112,112,112,112,112,128,144,160,176,192,208,224

If an A-gap is at least the lifted span, the integer theorem applies. Otherwise the sum of the actual positive gap costs is at most 16*(32-4)=448. Dynamic programming maximizes the sum of gap lengths under this budget with at most m positive gaps, substituting the universal minima above. The resulting bounds on p for m=16,...,24 are

    99,100,102,103,104,106,108,109,111.

Consequently any short-span witness at p>=113 is impossible: the uniform scalar reduction and normalization give m<=24 there. To detect all affinely short-span B, it suffices to inspect directions having at least two pairs: sixteen points in an interval of 29 integers have at most 14 occupied runs, hence at least two adjacent pairs.

## 3. Exact modular enumeration

For each prime in the finite census, r<=22 implies a maximal difference multiplicity w>=ceil(120/22)=6 and w<=15. Scale a maximal direction to 1, translate a longest run in that direction to start at zero, and enumerate all run length compositions and locations, enforcing exact maximality and the support limit. Canonicalization uses all maximum-multiplicity directions and actual longest-run starts. This is the size-general method and proofs of the preceding size-fifteen manuscript. All support unions are exact 128-bit masks for p<=251.

For p>=113, discard all affinely short-span configurations by section 2. For all remaining configurations, run the actual common-difference graph and modular gap-cost filters. For p<113, enumerate without the short-span shortcut, and run exact witness packing for every residual (canonical B,m) case. The latter uses 128-bit field masks, the necessary energy and deficit filters, anchor search covering both seed branches, and exact disjoint-mask packing as established in the size-fifteen proof. Each successful exclusion is asserted. No floating-point approximation or probabilistic search is used.

**All 35 primes 71..251 are excluded.** Across 350 completed enumeration jobs there were 7,420 run partitions, 223,475,592 complete run configurations, 19,868,993 exact-max configurations, 1,508,309 canonical configurations, and 5,404 residual (B,m) cases, all individually excluded. At p=71 alone there were 3,901 residual B records and 4,871 (B,m) tests. For every p>=113 there were no residual witnesses after the geometric and graph filters. Exact local receipts: [scalar](../sims/ouyang-sixteen/local-scalar16.csv) and [finite](../sims/ouyang-sixteen/local-finite16.csv).

## 4. Replay and scope

Sources: [generator](../sims/ouyang-sixteen/make16.py), [gap certificate](../sims/ouyang-sixteen/gap16.cpp), [replay](../sims/ouyang-sixteen/replay16.py), which reuse the proven size-fifteen source templates. Branch ci/agent24 commit dd87a9e101b0a9ccd8f9245953aef78b2b9cfa0c runs the scalar representatives and p=73..251 matrix ([Actions run 49529644953](https://github.com/FlareZ123/sniper/actions/runs/49529644953)). Local execution is complete for the scope stated above; the remote run is queued. The extra p=71 scalar and witness runs were also performed locally to completion, with a separate replay on branch head 075a1fcaf6ec5baaf9aee6a7dbdf2d7953e537d8 ([Actions run 49530284909](https://github.com/FlareZ123/sniper/actions/runs/49530284909)), queued at this checkpoint. The remaining possible size-sixteen prime cases are p=53,59,61,67 and p>251. Independent review, a full Lean formalization, and the remaining small-prime and unbounded size-sixteen cases are not claimed. No original-problem counter increment.
