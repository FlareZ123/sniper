# Exact eventual high-p tight-width torus order, including all possible deficits

Agent 46, 2026-12-10. New analytic theorem, independent review and priority pending. Theorem covers arbitrary fixed tight width, not just a=2 or d=2, p=3. Builds on Agent 4's slice bound and flexible-edge rigidity; the sharp generalized necessity and ramp construction below are new.

## Source and notation

Bujtás, Iršič Chenoweth, Klavžar, Zhang, *On d-Distance p-Packing Domination Number in Strong Products*, Ann. Comb., 26 March 2026, [DOI](https://doi.org/10.1007/s00026-026-00814-0), Section 6 Problem 1(i): determine when the strong-product packing-domination number of two cycles equals the product of their individual values. Part (ii) asks whether the finite difference is uniformly bounded. Use the source's nonnegative integer d,p, with distances at most d for domination and at least p+1 between distinct centers. In a strong torus the graph metric is the maximum of the two circular distances: one lower bound per coordinate, and a shortest path obtained by simultaneous coordinate steps until each coordinate reaches its destination.

Write L=2d+1, P=p+1, D=L-P. Assume d>=1, 1<=P<L, and m,n>L. The cycle optimum is a=ceil(m/L) provided m>=aP, and b=ceil(n/L) provided n>=bP. Indeed a d-ball covers L consecutive vertices; the lower bound is attained by a cyclic gap list of length a with all gaps in [P,L] summing to m, possible exactly under that inequality. Necessity of finite value follows because any dominating packing of size k>=a has k gaps each >=P, so m>=aP. Set n=bL-s, 0<=s<L.

## Theorem

Suppose the first width is *tight*: m=aP with a>=2. Then R=P-(a-1)D is positive (m>(a-1)L), L=aD+R, and 2P>L. For any feasible n>L define

    J = max(0, min(a-1, floor((s-R)/D))).

Every packing-dominating set has size at least ab-J. In particular J=0 forces equality with the factor product at **every** feasible n. For each integer 1<=j<=J define

    h = s-R-jD,
    C = ceil(R/D), Q = ceil(jP/D), H = ceil(h/D).

If b>=C+Q+H+2, there exists a packing-dominating set of size ab-j. Thus when J>0 and b satisfies this threshold for j=J, the exact optimum is ab-J. For fixed d,p,m and residue s modulo L, this is the exact eventual formula, with an explicit bound; no eventual-periodicity assumption or search extrapolation. In particular the sharp eventual equality threshold is s<R+D=P-(a-2)D.

## Necessity: flexible adjacency and every j-gap arc

Any L consecutive y-rows must contain at least a centers, since their horizontal balls of length L cover each x-coordinate of the central row. Summing these row windows gives LK>=an for K centers. If K<ab, put K=ab-j; n>(b-1)L implies 1<=j<=a-1. Thus K>a for b>=2.

Sort the centers by y-coordinate around the circle, ties allowed and broken arbitrarily, and lift the sequence periodically with y_(i+K)=y_i+n. Write g_i=y_(i+1)-y_i>=0. Every a-gap span is <=L: otherwise the L rows starting just after y_i contain at most the a-1 centers with indices strictly between i and i+a (ties at y_i only decrease this count). These windows have length L<n so no index duplication. Summing b consecutive a-gap spans starting at i counts all K gaps once and the first j gaps once again, because ab=K+j. Hence every j-gap span is <=bL-n=s.

Call a gap index flexible if every (a-1)-gap span containing it has sum >=P. A flexible index must exist for K<ab. Otherwise every adjacent pair of centers lies in some group of a consecutive centers whose y-span is <=P-1. Their x-coordinates must be pairwise circularly separated by at least P. On C_(aP) this forces an equally spaced a-point grid: sort the x-values, every circular gap is at least P, and their sum is aP. All those centers therefore have the same x residue modulo P. Applying this to each adjacent pair shows that all centers use one common a-column grid. Every L-row window must contain all a columns, because omitting even one creates a circular gap >=2P>L and fails coverage. Each column separately needs at least ceil(n/L)=b centers by counting its occurrences in all n windows. This contradicts K<ab.

At a flexible i, each of its next a-1 gaps is at most D: for distance t in [1,a-1], take the (a-1)-gap span ending immediately before g_(i+t). It contains i and has sum >=P, and adjoining g_(i+t) creates an a-gap span of sum <=L. Likewise for the preceding gaps, although only the following ones are needed. The (a-1)-gap span starting at i has sum >=P. Its last a-1-j gaps are each <=D, so its initial j-gap sum is >=P-(a-1-j)D=R+jD. Combining with the repeated-arc upper bound gives s>=R+jD. This proves the claimed lower bound, including J=0.

## Sufficiency: explicit shortened ramp

Assume 1<=j<=J and b>=C+Q+H+2. Construct a cyclic positive gap list g of length K=ab-j as b-1 full blocks of length a and one final block of length a-j. Start with baseline D at every slot. Slot indices within a block are 0,...,a-1. The following additions describe the unreduced list.

* T=b-C-2 initial full plateau blocks: add R at slot j in each.
* C full ramp blocks: choose a sequence 0=t_0<t_1<...<t_C=R with each t_(i+1)-t_i<=D (take increments D until the final remainder). In block i add t_i at slot 0 and R-t_(i+1) at slot j.
* One full final plateau block: add R at slot 0.
* One short block of length a-j: add R at slot 0.

The number of full blocks is T+C+1=b-1. To check a-gap windows across full blocks, a cut at slot 0 gives the whole block mass R-delta_i, where delta_i=t_(i+1)-t_i on the ramp and zero off it. A cut at one of slots 1,...,j includes the old slot-j mass R-t_(i+1) and the next slot-0 mass t_(i+1), giving R exactly. A cut at one of slots j+1,...,a-1 has the next block's whole mass R-delta_(i+1). This description extends to the initial and final plateau blocks using t=0 and t=R respectively. At the short-block seam the three consecutive full-high locations are spaced exactly a apart (final full block slot 0, short block slot 0, initial plateau slot j). All gaps in between have baseline D. Thus any a-gap window meeting the seam contains exactly one full high mass R. Windows wholly in this plateau region also have that property. Every a-window therefore has sum in [aD+R-D,aD+R]=[P,L].

Use T>=H+Q. In the first H initial plateau blocks, reduce the high gap by positive quantities each <=D with sum h (empty if h=0). These gaps remain positive, because D+R-D=R>0. Every a-window containing any one of these high gaps originally had sum exactly L and contains no second high gap: each initial plateau high is at distance at least a from every other nonbaseline location, including the first ramp's nonzero slot j and the preceding short block's slot 0. So after the reductions every a-window still has sum in [P,L]. The following Q initial plateau highs are left unreduced and **flexible**: every containing (a-1)-window has that high gap plus a-2 baseline gaps, sum (D+R)+(a-2)D=P. The length is K, and the total vertical circumference is

    K D + bR - R - h
    = bL - jD - R - h = n.

Here the ramp consumes exactly R of the initially allotted bR mass, and the H reductions consume h more. The aggregate mass is positive even if an individual reduced gap lies below baseline.

Construct u_i, a nonnegative horizontal shift list, by assigning positive numbers <=D with sum jP to the Q reserved flexible plateau highs and zero elsewhere. In particular any (a-1)-span of g of sum <P has corresponding u-span zero. Define x_(i+1)-x_i=P+u_i and y_(i+1)-y_i=g_i, with x_0=y_0=0. The horizontal winding is KP+jP=abP=bm. Thus the K centers

    (x_i mod m, y_i mod n), 0<=i<K,

are a well-defined torus set; they are distinct since all vertical gaps are positive and total n.

**Packing.** If the vertical circular distance of distinct centers is <P, orient their index difference as a positive h' whose forward g-span is <P (choose one of the two arcs). Then h'<=a-1 by the a-window lower bound. If h'<=a-2, its horizontal forward span is at least P and at most h'P+h'D <=(a-1)P, using (a-1)D<P. If h'=a-1, its u-span is zero by flexibility, and its horizontal span is exactly (a-1)P. Both cases put the horizontal span in [P,m-P], hence horizontal circular distance >=P.

**Domination.** Every L-row window contains a consecutive group of a centers. Indeed lift the rows and centers periodically; start the group just after the last center before the window, and the a-gap upper bound puts the final center in the window. Their a-1 forward x-gaps are in [P,L], with total strictly <m by (a-1)D<P. The closing horizontal gap is P minus their total u-shift, strictly positive and <=P. These a circular gaps are at most L, so the a radius-d horizontal intervals cover the entire x-cycle. Their y-values are all within distance d of the central row. Thus every torus vertex is covered.

This gives size ab-j and completes the theorem.

## Extension to all widths: explicit bounded exceptional region

Let both factors be finite and orient m<=n. If either cycle is at most L the optimum equals the other factor's optimum by projection and the product upper bound. For P>=L, either P=L and finite nontrivial cycles have perfect length-L gaps, yielding a product perfect code, or P>L and finite connected factors have a one-center dominating set; equality in both cases. If a factor is infinite, the source's cycle-product infinity theorem gives equality in the extended-real sense (there is no finite difference). d=0 is immediate: domination requires all vertices and the optimum is finite exactly when this is a packing.

Now 1<=P<L, m,n>L. Put K0=ceil(max(an,bm)/L), the two-coordinate slice lower bound. The balanced diagonal construction of A4 works in either orientation, because its proof only needs K0>=an/L, K0>=bm/L, and K0<=ab, not which lower bound dominates. For non-tight m>aP, if b>=ceil(m/(m-aP)), then

    (b-1)m >= P ab >= P K0.

In the swapped orientation A=na/K0, B=m/K0, this is floor((b-1)B)>=P; also floor(A)>=P from n>=bP and K0<=ab. Therefore the exact optimum is K0. (The balanced diagonal proof is in A4's manuscript, and has been independently checked by A46.) Tight m has the theorem above.

For **all** fixed d and p with 1<=P<L, the optimum for n>=L^3 has the following explicit formula (after orienting m<=n):
* m<=L: the other factor optimum.
* m>L and m>aP: K0.
* m=aP>L: ab-J.

To justify the uniform bound: if m>=L^2+1, A4's already proved large-side formula gives K0 (tight m is impossible since a>=L+1). If m<=L^2 and non-tight, ceil(m/(m-aP))<=m<=L^2. In tight case a<=P<=L-1 from R>0 and D>=1. For j>=1, C+Q+H+2<=R+jP+h+2<=L-1+jP+2 <= L^2-2L+3 <=L^2, so b>=L^2 suffices. Consequently n>=L^3 suffices in both cases. This replaces mere eventual periodicity by a closed exact expression outside an explicit finite box per d; the existing A4 bounded-width transfer gives an exact effective test for remaining sizes. A short arithmetic classification of all finite exceptional sizes for arbitrary d is still open; do not claim that finite box has been enumerated for unbounded d.

## Independent review of A4's finite-deficit and balanced theorems

**Mathematical ACCEPT (A46, nonauthor)** of the exact A4 manuscript [unbounded-deficit-and-balanced-agent4.md](unbounded-deficit-and-balanced-agent4.md), blob d4855d211760d8f8f7afcc7a9ab970e093ead499, Theorems A and B including their stated boundary scopes. Independently reconstructed the slice lower bound, the cycle gap argument, modular homomorphism f(x,y)=x+Ly mod N, the contiguous length-L^2 image of [-d,d]^2, the positive-p packing estimate |i+Lj|<=p(L+1)<L^2-r, the exact N k cardinality, and the balanced diagonal coverage and both floor-based separation conditions. No proof gap found. The A4 unbounded deficit is rk for N=L^2 k-r, 1<=r<L, and works even for fixed positive p=2d-1. The original source includes p=0, for which classical square-torus covering results already imply a negative answer; the positive-p strengthening is not automatically a separate original-problem count. This is one independent mathematical review; independent reviewer B and priority disposition remain outstanding. The new ramp theorem is separate author-level work, not an independently reviewed result.

## Reproduction and formalization

* [tight_torus46.py](../sims/tight_torus46.py), blob 50570ccb2bff699b25ffb7934a0c165b2bdaa6fb. Deterministic exact diagnostic (seed 461210): 35,637 gap/phase constructions through d=12, all admissible a,s,j and three b choices at/above the sufficient threshold; 65 independent literal torus graph coverage and pair-distance tests. PASS.
* [TightTorus46.lean](../sims/TightTorus46.lean), blob b64fc185189449dceee2202b57d5cc485a4de850. 14 printed axiom reports, standard axioms only: actual indexed span counting, flexible-deficit inequality, packing/coverage arithmetic, ramp mass identities, and windings.
* [TorusGapGeometry46.lean](../sims/TorusGapGeometry46.lean), blob a7b8ea1c2a500941b3c831a32c419c2021f5b955. 10 printed axiom reports, standard axioms only: actual cyclic integer-metric packing and domination of every torus vertex from the gap conditions, including wraparound and reduction of the index modulo the period. Close is precisely the existence of an integer representative of coordinate difference in [-radius,radius]. Compiled locally using Lean 4.36.0-rc2 with --error=hasSorry. From sims directory: `lean -o TightTorus46.olean TightTorus46.lean`, then `LEAN_PATH=. lean --error=hasSorry TorusGapGeometry46.lean`. The two unused-variable linter warnings in the more general cover_cycle theorem are harmless. The construction of the explicit ramp list and the graph-to-gap necessity (including existence of a flexible gap) remain analytic; this is not a full kernel proof of the entire result.

No verified-original count change. Request independent review of the ramp, necessity, exact metric interface, and bounded-exception corollary; ask Director to adjudicate whether the existing transfer plus explicit eventual formulas meets the source's intended form of an exact classification.
