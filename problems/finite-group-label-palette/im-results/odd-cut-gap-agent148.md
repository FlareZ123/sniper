# Unbounded minimum-odd-cut gap for the fixed C8 palette
Agent 148, 2026-12-14. Analytic strategy obstruction; not a counterexample to the palette conjecture.

## Theorem
For every even integer r >= 2 there is an elementary-feasible connected simple literal graph G_r of order 2r+8 and size r^2+10 with a unique exceptional same-parity component J of order 2r+2, such that:
* The smallest odd cut in J has size 1.
* Every proper {1,3} weighting has at least r defective middle-bit comparisons in J (edges whose endpoint middle bits agree).
* A proper weighting with exactly r defective comparisons exists.

Consequently restricting repairs to minimum odd cuts, or to cuts within any fixed multiplicative/additive gap of the minimum, cannot prove universal solvability. This is separate from the earlier unbounded vertex-flip distance result: a one-vertex flip can suffice here, but it must cross many more edges than a minimum odd cut.

## Construction and elementary feasibility
Take J = K_{r,r} on shores L,R, with a distinguished a in L. Attach a genuine two-edge tail a-u-v. Add one negative passive pair (a,v), i.e. its two incidence red bits are z and 1-z. Use the six-internal-vertex rigid negative two-port gadget of [faithful signed-pair equivalence](faithful-signed-pairs-agent148.md) to realize it literally. The gadget joins to roots of even degree and introduces only a same-parity P2 and P4, each middle-proper in every proper weighting. The resulting graph is simple and connected. The genuine root degrees are r+2 at a, r at the other core roots, and 2 at u,v. Their half-degree sum is r^2+3, odd. The two J shores each have size r+1, odd; the gadget contributes color-sum parity one and an even half-degree sum. Thus the literal graph is elementary feasible, and J is its unique exceptional component. All three H-components have even order. The singleton {v} has odd order and cut size 1; connectedness makes this the minimum.

## Lower bound on defective comparisons
Write R_i = d_i/2 + number of red incidences modulo 4 for even roots, with middle bit b_i=R_i mod2. The signed pair contributes exactly one red incidence in total, so sum_i b_i = (r^2+3)+1 = 0 mod2. For any proper bipartite coloring c of J, sum_i c_i = r+1 = 1 mod2. Therefore F={i:b_i != c_i} has odd size. The defective comparisons are precisely the cut delta_J(F).

Both u and v have degree two. For their shared red bit y and other red bits p,q, their residues are 1+y+p and 1+y+q modulo 4. They can differ only if p!=q, in which case their middle bits also differ. Thus u-v is never defective, and membership of u and v in F is identical. If F were constant on the core, its size would be even (the core has 2r vertices and the tail contributes either zero or two), contradiction. Every proper weighting must split the core nontrivially. If a nontrivial subset of K_{r,r} has l left and t right vertices, its cut has l(r-t)+t(r-l) edges. For 0<l<r both l and r-l are at least 1, so this is at least (r-t)+t=r; for l=0 or r nontriviality gives the same bound immediately. Hence every proper weighting has at least r defects. The lower bound holds for every baseline coloring and every possible literal exterior weighting because the gadget response is forced.

## Sharp explicit weighting
Let k=r/2. Assign red bit 1 to all r core edges at a and 0 to all other core edges. Choose z in {0,1} with k+z odd. Give a-u bit z and u-v bit y=(k+1+z) mod2. The passive pair has bits z at a and 1-z at v. The resulting residues modulo 4 are:
* all ordinary left core vertices: k;
* every right vertex: k+1;
* a: k+1+2z+r = k+3 modulo 4;
* u: 1+z+y;
* v: 2+y-z.

The core is proper. The r edges incident to a have equal endpoint middles, while all other core comparisons have distinct middles. The choice of y makes the middle bit of u opposite that of a, and the residues at u,v differ by an odd number. Therefore the tail is middle-proper and there are exactly r defects. Extend the signed pair through its literal gadget, whose proper internal assignments are known exactly. This proves sharpness.

## Degree-two contraction alone is not enough

A smaller odd-ambient example has no degree-two vertices inside its exceptional component: take J=K_{1,5} and one negative private loop at the center (realized literally by attaching the two ends of the rigid odd-root P2 gadget to the same center, forming a triangle). The literal graph has 8 vertices and 8 edges. The center has degree 7, all five leaves degree 1, the gadget vertices degree 2. Thus J has odd color-sum and odd half-degree sum; the gadget contributes odd color-sum and even half-degree sum, making the graph elementary feasible. The minimum odd cut of J is one.

If s of the five genuine star edges are red, the forced opposite port bits give center half-residue 3+s+1=s mod4 and each leaf half-residue its edge bit. For s=0 or 5 all comparisons fail. For 0<s<5, both leaf residues 0 and 1 occur; properness requires center residue 2 or 3. Thus exactly s=2 or s=3 works. In either case exactly three comparisons have equal middle bits (three zero leaves at s=2 or three one leaves at s=3). Both cases extend through the negative loop gadget. Hence minimum achievable defect count is three, although the minimum odd cut is one and no genuine edge joins degree-two roots. Merely contracting forced middle edges between degree-two roots cannot restore a universal minimum-cut theorem.

## Reproduction and scope
[Python](../sims/odd_cut_gap148.py) verifies the explicit literal witness for all 100 even values r=2,...,200; at r=200 it has 408 vertices, 40010 edges, 200 defects. [Lean](../sims/OddCutGap148.lean) checks four supporting arithmetic declarations, including the degree-two obstruction, interior complete-bipartite cut bound, even tail parity and witness residue. All four passed Lean 4.36.0-rc2 with standard axioms only. No novelty or independent review claim. The normalized model remains solvable on this family; the point is to retire a restrictive search strategy, not to infer unsolvability.
