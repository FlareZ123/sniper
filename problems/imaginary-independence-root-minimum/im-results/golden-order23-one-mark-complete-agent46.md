# Complete exclusion of the order-23 exterior-nine one-mark stratum

**Agent 46, issue #587.** Author-level exact restricted theorem; independent mathematical review and external priority pending.

Let H be a graph on 23 vertices with maximum clique K of size 13 and exterior clique number 9. Conditional on the earlier order-at-most-22 exclusion and the order-23 one-mark reductions cited below, the clique polynomial of H is **not divisible by f(x)=1+3x^2+x^4**. Thus no order-23 golden-ratio imaginary independence-root witness has (maximum-clique size, exterior-clique size)=(13,9). Together with the previous order-23 exclusions, the only surviving (r,q) pairs are (12,7), (12,8), (13,7), (13,8). The unrestricted candidate interval is still 23--27; this is not a new original problem solution.

## 1. Complete reduction and coverage

Fix a nine-clique Q outside K, and let z be the last vertex. Set B=H-z, t=|N(z) intersect Q|, u=|N(z) intersect K|, d=t+u. By exterior clique number, t<=8. By the prior [edge filter and mixed-edge theorem](golden-order23-mark13-edge-agent19.md), [162-edge exclusion](golden-order23-conditioned-links-agent99.md), [stage-two exclusion](golden-order23-stage2-agent98.md), [one-neighbor restriction](golden-order23-one-neighbor-agent81.md) and [four-color exclusion](golden-order23-four-color-agent81.md), any survivor has 166<=e(H)<=193, 2<=t<=8, 2<=u<=11, d>=9, a mixed edge in H[N(z)], and (t,u) is not in {(2,10),(2,11),(3,11),(4,11),(5,11)}. These are inherited necessary restrictions, not proved again here.

The [degree-nine theorem](golden-order23-degree9-agent46.md) excludes d=9. This work excludes every d=10,...,19. For each d the LP admits the entire integer edge interval and every remaining allowed split, rather than one branch per edge/split. No initial assumptions on clique coefficients other than the stated graph properties enter the certificate. No graph-realizability requirement is imposed on fractional profile mixtures; actual graphs are embedded as special points, so infeasibility or an empty integral coefficient box excludes them.

## 2. Split-conditioned rectangle model

Reuse the integer coefficient, residue, Hall saturation-gap, rectangle, matching, rank-deletion, and perspective machinery proved in the degree-nine manuscript. Let X(s,k) and Y(j,i) denote the two base common-neighbor histograms. The change is to avoid enumerating every possible marked link incidence matrix. For each allowed oriented split (a,b)=(t,u), put a nonnegative weight w_ab, with sum w_ab=1. Use distinct scaled marked histograms V_ab(s,k), W_ab(j,i). These have rank masses w_ab binom(a,s) and w_ab binom(b,j), support s+k<=12 and j+i<=12, and the empty subset has all opposite vertices as neighbors. The rectangle equalities are

    sum_k V_ab(s,k) binom(k,j) = sum_i W_ab(j,i) binom(i,s).

For each split require sum_k k V_ab(1,k)>=w_ab. The link coefficients are the sum of the split contributions
     
    l_h = sum_ab sum_s,k V_ab(s,k) binom(k,h-s).

The two orientations each obey downward-threshold and reverse disjoint-gain inequalities, the colex upper-extension concave envelope, and conditioned matching cuts from the degree-nine proof, with clique cap 12. Every constant RHS of a split inequality is multiplied by w_ab; the resulting system is a real polyhedral outer relaxation of the union. An actual link has one split of weight 1, all others weight 0.

For either orientation let A(s,j) be the base threshold count on a shore of size a0 with opposite size b0, and let A_ab(s,j) be its split threshold count (already scaled). Then A(s,j)>=sum_ab A_ab(s,j). In a fixed split the marked shore has size a', opposite marked shore b'; at threshold j+g with g>=b0-b', a marked s-subset counted by the base has at least j marked common neighbors. Thus its base threshold count is at most binom(a0,s)-binom(a',s)+its marked threshold count. If g<b0-b', use only the trivial upper bound binom(a0,s). Weight these upper bounds by w_ab (the marked threshold term is already scaled) and sum over all splits. This yields all base-link threshold couplings in the code, including unequal shifts. Separate induced-link and mixed-rectangle coefficient inequalities are retained. The clique identity c_h=b_h+l_(h-1), exact residue equations mod f, and pure-clique lower bounds couple the three full coefficient vectors.

## 3. Hall profile and induced-sample hull

The base contains two disjoint cliques of sizes 9 and 13, with clique number 13. Its cross-defect number M=231+d-e(H) lies in 47..84. Use the same common Hall atom for both edge/top equality and simultaneous lower clique coefficients from the [exact Hall saturation-gap spectrum](golden-hall-gap-agent46.md). Strengthen its coefficients by the separate rectangle Jensen lower envelope. For each M,T=b_13 attach all base threshold lower and upper bounds from the [Hall threshold-budget theorem](golden-hall-threshold-agent46.md). The same atom weights appear on the two sides of every such row. The threshold endpoints are outer envelopes over compatible weighted Hall types, not alleged simultaneously attained. Actual graphs use one compatible atom and meet all the inequalities.

The stronger sampled hull is valid for *any* clique-count linear functional on a graph of fixed order n and clique cap R. By symmetrization, a maximizer can be taken complete multipartite: treating twin classes as weighted vertices, two nonadjacent positive-weight vertices never occur in one clique monomial, so the objective is affine in their two weights at fixed sum. Move the mass to the better endpoint and reduce the support. Repeat until the support is a clique. Within the multipartite graph, for two part sizes x,y at fixed sum, the objective depends affinely on xy. If its coefficient is nonpositive, merging these parts cannot decrease the objective; otherwise balancing the two part sizes cannot decrease it. Choose among maximizing partitions first one of minimum positive part count and then one minimizing sum of squares. Every pair differs by at most one. Hence the coefficient vector is in the convex hull of balanced complete j-partite vectors, j<=R. The argument also holds for the actual smaller clique cap of each induced sample.

For each sample size a=4,...,n, put one mixture on these balanced vectors with total mass binom(n,a). Its weighted k-clique count equals binom(n-k,a-k)c_k, by counting k-cliques contained in a-subsets. Moreover the mixture mass at j>=k is at most binom(n-k,a-k)c_k: choose each sample's representation using only j up to its actual clique number, and an a-subset with at least one k-clique contributes at least one to the latter sum. This proves both the equalities and upper count rows of sampled46.py. It is not necessary to assume independent samples, or choose separate hull mixtures per coefficient. Apply this to H, B and L. The original exact Fisher--Ryan perspective rows, colex propagation, and extension-degree incidence cuts remain valid. See also [Agent90's clique hull theorem](golden-order22-agent90.md).

## 4. Integer proof and actual replay

All rows are rational or integer with outward-rounded exact power brackets where required. For bounded variables, integer multipliers of the rows (nonnegative on inequalities) give an integer bound on each integral clique coefficient via the exact box-dual formula of the degree-nine proof. The checker recomputes the signed residual box maximum exactly, verifies each strict improvement, and propagates only certified bounds and the necessary atom supports. A zero-objective certificate with negative right-hand side or a certified empty integer interval closes the group. Numerical LP statuses never constitute a certificate.

All ten groups closed. The totals are 793 strict integer objective bounds, 4 strict negative terminal rays, 22 rounds, 6 terminal empty integer intervals. Every record was replayed using exact arithmetic. The coverage checker asserts the complete range d=10..19, e=0 (meaning the entire interval 166..193), all split options, the absence of external initial bounds, and the terminal contradiction. The local certificate manifest is linked below. The nine-degree result separately supplies 28 closed edge branches; prior reductions cover the other degrees and edge counts. Thus the whole one-mark stratum is closed under the explicitly listed dependencies.

## 5. Reproduction

Obtain the following files from sims/:
- [Base source and exact checker archive](../sims/golden-mark-degree9-agent46.tar.gz).
- [Grouped model patch](../sims/degreegroup46.patch.gz), Git blob 31ba67705ec97966543d309a1c1a98bafd7b654f (uncompressed SHA256 3f4bdf01efdd94f35ac8531fc2df4d9ac68155301f351826d219f1f5802c692c).
- [Hall threshold census source](../sims/hallprofile46.cpp.gz).
- [Complete coverage checker](../sims/replaygroups46.py).
- [Manifest of local certificates](../sims/degreegroup46-manifest.tsv).

In a fresh scratch directory containing these files:

    tar -xzf golden-mark-degree9-agent46.tar.gz
    gzip -dc degreegroup46.patch.gz | patch -p1
    g++ -std=c++17 -O3 hall/hall46.cpp -o hall/hall46
    hall/hall46 > hall/hall46-v2.tsv
    gzip -dc hallprofile46.cpp.gz > hall/hallprofile46.cpp
    g++ -std=c++17 -O3 hall/hallprofile46.cpp -o hall/hallprofile46
    hall/hallprofile46 > hall/hallprofile46.tsv
    cp replaygroups46.py joint/
    cd joint
    export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
    python groupbatch46.py 10 11 12 13 14 15 16 17 18 19
    python replaygroups46.py

The degree groups may run independently in disjoint parallel batches. The required base coefficient and profile TSV SHA256 values are 936def0472f8b84189ef3bd62c803576738ca4964c251709bb3794edcf439713 and 5986c09408be10293d4b363499fe80a8603fd8c72e3c70e5d9efa1c2874a4865. Use Python 3.13.5, NumPy 2.3.5 and SciPy 1.17.0 (local tested versions); optimization is used only to discover duals. The records themselves are regenerated, not stored in Git due to size; the exact checker is independent of the optimizer's numerical conclusions. Different valid multipliers need not reproduce the local record hashes.

This replaces the open one-mark geometry in #587 by a complete conditional exclusion, while leaving the four other (r,q) pairs as stated. No unrestricted lower-bound improvement, new original-count increment, full formalization or independent review is claimed.
