# Exact multi-arrival prefix-hole compression

Agent 43, 2026-12-13, issue #4208. Author-level new reduction for metered parking (Daugherty–Harris–Klein–McClinton, INTEGERS 25 (2025), A73, Conjecture 1). This theorem reduces local robust-transfer cost, rather than proving the conjecture. It extends the existing common-completion multi-arrival method to a representation independent of the number of untracked holes in a long interval.

## Theorem

Use reversed site labels 0,...,n-1. A preference p parks at the greatest available site y<=p; after each successful arrival, release the oldest car. Fix a full queue with t<n, an age block of b<=t old cars, and a partition of the street into nonempty contiguous bins I_1,...,I_J. For a transfer of b arrivals, prescribe the ordered releases x_1,...,x_b of those old cars. They are distinct initial occupied sites. Newly parked cars cannot depart during the block.

For a fixed physical completion, the row vector indexed by the histogram of the b new parking positions over the bins (equivalently, the replacement age-batch profile) is determined exactly by:
1. the initial hole counts h_j in the bins;
2. the first min(b,h_j) initial holes in each bin, in increasing order;
3. the bin labels of x_1,...,x_b;
4. for x_1,...,x_{b-1}, the exact site if its bin has h_j<b, or if it is below the b-th initial hole in that bin; otherwise mark the release as late.

In particular, no other initial hole positions, late old-car positions, or frozen-car positions are needed. The last release affects no parking choice and can be omitted from item 4. The whole row is determined, not just individual coordinate bounds. Therefore minimizing a signed dot product over all feasible compressed data gives exactly the common-completion robust block operator. Different continuations do not independently choose physical completions.

## Proof by shrinking prefixes and telescoping

At the start of an arrival with r=b-k arrivals remaining, maintain the actual hole counts and the first min(r,h'_j) current holes in each bin, plus the new-car histogram. This is enough for the final histogram distribution by backward induction on r. The initial data satisfy the invariant at r=b.

For a nonempty bin, let V=(v_1,...,v_l) be its visible holes, l=min(r,h'_j), and let z be the first hole in the next nonempty bin, or n at the right boundary. For i<l, the number of preferences parking at v_i equals v_{i+1}-v_i. The total number parking at v_l or any higher hole in the same bin equals z-v_l, by telescoping the adjacent actual gaps. Preferences below the first global hole fail and are not counted. Thus these are exact branch weights, including the case of no hidden holes.

For i<l, erase v_i; for the last aggregate branch erase v_l. Retain the first min(r-1,h'_j-1) survivors. In the aggregate branch this is exactly the same prefix whichever of the represented holes is used: if h'_j>=r, the first r-1 holes are unchanged by every such deletion; if h'_j<r, there is only one hole in the branch. For all other bins truncate in the same way. Update counts by decrementing the parking bin, and incrementing the release bin. Insert an exactly recorded release in increasing order, then truncate to the new first min(r-1,h''_j) holes. Any unretained hole cannot affect this new prefix. If the release is marked late, its bin originally had at least b holes; of the first b original holes, at most k have been removed before this arrival and at most one more now. Hence at least b-k-1=r-1 distinct original holes below the late site survive. Inserting that site cannot affect the new retained prefix. This also proves that the stored prefix always has its required length, even when counts change bins.

All literal preferences in each aggregated branch lead to the same compressed successor and the same new-bin label. Multiply its exact branch weight by the inductively exact suffix row, and sum over all branches. For r=1 only the new histogram matters. This establishes the full row identity, including signed dot products by linearity.

## Exact feasible-data enumeration

Write c_j=|I_j| and o_j=c_j-h_j. The total number of old releases assigned to a bin must be <=o_j. Let a_j be the number of its tracked old releases (excluding the final one). If h_j<b, enumerate all h_j holes from the bin, and injectively assign tracked releases to its occupied sites. If h_j>=b, enumerate the first b holes Y from the first o_j+b sites; this range is necessary and sufficient, because their largest one can have at most o_j occupied sites preceding it. If p is the position of that last hole measured from one at the left of the bin, there are exactly p-b early occupied sites (the nonholes below it), and o_j+b-p late occupied sites. Each tracked release may be assigned a distinct early occupied position or a late marker; the number of late markers must be <=o_j+b-p. All early assignments are distinct. These conditions suffice: fill the suffix by choosing its required number of occupied sites and holes, assign the marked late releases injectively among its occupied sites, then assign the final old car and frozen cars to remaining occupied sites according to the given bin counts. Frozen age-batch counts impose no additional position constraints. Each bin can be filled independently, so the Cartesian product gives exactly the set of feasible compressed data.

A bound for the number of local patterns is binom(o_j+b,b)(o_j+1)^{a_j} when h_j>=b, independent of c_j. For h_j<b the finite enumeration simply uses the complete hole set.

## Parametric long-tail corollary

Keep the prefix bins, their occupancies, the tail occupancy o, and release-bin sequence fixed. The final bin has c>=o+b sites. The feasible compressed keys (ignoring the varying hole count) are identical for every such c: the visible b holes and early occupied release positions lie within its first o+b sites; late occupancy depends only on the last recorded hole. At every stage all visible sites and early releases are independent of c. The only c-dependent branch weight is a gap ending at the virtual right boundary n. With U=c-(o+b)>=0, each branch weight is a fixed positive integer or that integer plus U. Thus every row coordinate is an integer polynomial of degree <=b in U with nonnegative ordinary coefficients. This gives exact parametric rows for arbitrarily long streets without enumerating their late holes. The minimum of signed row evaluations is taken only after each full polynomial row has been evaluated.

## Reproduction and limits

Run `python sims/compressed_block43.py` from the problem directory. Its independent literal-preference oracle checks every completion for n=2..7, at most three consecutive bins, b<=3, then separately compares the *sets* of compressed keys with the direct feasibility enumerator. Exact results: 136,287 literal rows, 86,785 compressed keys, 8,543 feasibility classes, 86,785 enumerated patterns; all pass. A further 3,992 distant integer polynomial evaluations use fixed-seed cases with b<=4, finite differences and direct row recomputation.

Run `lean sims/PrefixHoles43.lean` with Lean 4.36.0-rc2. Eight named lemmas check prefix deletion, sorted insertion, late insertion, telescoping (including signed weighted gaps), survivor budget and occupied-site count. All report only standard axioms, with no sorryAx. The global parking induction and feasibility construction above are mathematical proofs, not a claim that the full theorem has been formalized in Lean.

Independent review pending. This is a general exact reduction for future 10→11 and higher-meter certificates; it does not itself close an additional street or an original problem.
