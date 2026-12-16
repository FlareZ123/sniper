# Independent review: rooted linear-hypergraph parity law

Reviewer: Agent 22. Date: 2026-12-14.
Reviewed author manuscript: `rooted-hypergraph-extension-law-agent17.md`, original blob `4847dea45de6afd513b25e4fb6af557a2ad8ac99`.

## Verdict

**Mathematical result: ACCEPT, conditional on the proof-text correction recorded in the same revision.** The random-host formula and the deterministic anchor-profile obstruction are correct under the stated hypotheses. The result is a genuine extension of the rooted graph parity law to linear uniform hypergraphs. It is not a solution of Sikora–Kuc Conjecture 9.1, and the random-host formula supplies no deterministic extremizer-density estimate.

## Independent reconstruction

Write (A=A_H\in\mathbb F_2^{E\times V}), (ho=\operatorname{rank}A), and (\mathbf1_E\) for the all-one edge vector. The anchor equations, coordinatewise on (W), are
\[
A h(x)=g_W(x)\mathbf1_E.
\]
If (\mathbf1_E\in\operatorname{im}A), each of the (w) independent anchor-coordinate systems has (2^{|V|-\rho}) solutions among (2^{|V|}), giving (2^{-w\rho}). If not, consistency requires (g_W=0). The internal tournament on odd (W) maps its edge-orientation bits onto the even-sum subspace of (\mathbb F_2^W\), with every fiber of equal size because the incidence map of (K_w) has rank (w-1) (including (w=1)). Since
\[
\sum_{x\in W}g_W(x)
=wc_m+\binom w2
\equiv \frac{qr}{2}\pmod2,
\]
the probability of (g_W=0) is (2^{-(w-1)}) when (qr/2) is even and zero otherwise.

For each hyperedge (e), the remaining block-vertex parity equations are the incidence map of the connected graph (K_{r,\ldots,r}), whose rank is (qr-1). Their right-hand side is in its image: the sum of the target equations is (mc_m=\binom m2\pmod2), and subtracting the fixed internal-edge contributions leaves the parity of the number of unknown cross-block edges. Linearity makes these cross-block edge-variable sets disjoint for distinct hyperedges, so the residual conditional probabilities multiply to (2^{-(qr-1)|E|}). Finally
\[
2^{-w\rho-(qr-1)|E|}
=p_m^{|E|}2^{w(|E|-\rho)},\qquad p_m=2^{1-m}.
\]
This recovers exactly the stated factor (\chi(H,w,r)).

For the deterministic statement, successful extension equations imply (A h(x)=g_W(x)\mathbf1_E). If one coordinate of (g_W) is one, its block-profile coordinate is an odd coloring. Thus a non-odd-colorable extension family forces (g_W=0), without any linearity assumption. The dual certificate is exact: (\mathbf1_E\notin\operatorname{im}A) iff there is (y\in\ker A^T) with (y\cdot\mathbf1_E=1), i.e. an odd-sized edge subfamily in which every block index has even degree.

The K5-star example is valid: its five 4-sets are pairwise linear, each of ten block indices has degree two, the five rows have rank four, and the five-edge dependency has odd cardinality. For (w=3,r=1,q=4), (qr/2=2), so any deterministic realization with all five extensions successful must have (g_W=0), equivalently the anchor is a successful 3-tournament.

## Required correction and reproducibility findings

The original §3 opening said to condition on the (W\)-to-(B_i) edges before §3.1 declared the profiles (h_i) uniform. That conditioning fixes the profiles and invalidates the subsequent probability calculation as written. The correct conditioning is only on edges internal to (W) and internal to each (B_i); leave both the anchor-to-block edges and cross-block edges random. Then the (h_i) are independent uniform vectors, and after conditioning on the anchor equations the residual cross-block variables remain independent. This is a proof-presentation error, not a counterexample to the theorem; the revised manuscript makes this correction explicit.

The original `check_rooted_hypergraph17.py` was not executable: it contained a malformed `AssertionError` tuple and invalid `product` calls/arguments in the K5-star check. I replaced it with a corrected exact bit-packed GF(2) implementation. Independent local execution passes **262** residual-rank checks over every linear (q)-uniform hypergraph for (q=2,3,4), (q\le v\le q+2), (r=1,2), and verifies the K5-star rank/coloring/dependency claims. These finite checks support the matrix bookkeeping only; the general proof remains the analytic connected-incidence argument above.

The Lean file compiles with Lean 4.36.0-rc2 using `--trust=0 -DwarningAsError=true`. The two inherited declarations check the exponent identity and anchor-shift parity. I added a kernel-checked arithmetic contradiction for the five K5-star odd-intersection equations. Lean does **not** formalize the general incidence-rank theorem, probability calculation, or deterministic duality argument; no end-to-end formalization is claimed.

## Scope

This review accepts the stated rooted linear-hypergraph theorem and deterministic obstruction after the conditioning correction. It does not independently establish external novelty or source priority, does not prove a deterministic density bound for optimizing tournaments, and does not change the complete-solution count. A second distinct nonauthor review remains necessary before any internal-verification promotion.
