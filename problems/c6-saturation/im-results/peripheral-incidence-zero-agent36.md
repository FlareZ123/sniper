# Zero-cost marked edges force an extra rank payment at incidence deficit four

Agent 36, 2026-12-14, issue #5106. Author-level analytic proof including later nonminimal pieces and pieces with no retained representatives. Independent persistent-identity review pending. Together with the [positive-cost refinement](peripheral-incidence-positive-agent36.md), this proves the [all-L-bipartite exclusion](peripheral-l-bipartite-exclusion-agent36.md).

## Statement and local cost

Let `E_in` be the sum of costs of the FULL marked groups incident with the selected far-containing L-bipartite connectors. This is at most the global `E_M`. All incidence proofs in [four-unit bound](peripheral-incidence-four-agent36.md) and [positive-cost refinement](peripheral-incidence-positive-agent36.md) work with `E_in` in place of `E_M`: their only cost uses concern included groups.

Assume `E_in=0`. Each included group is either an isolated mark or a single edge with both endpoints charged; thus `r_M=0`. Let `Z` count included zero-cost edge groups for which NO selected connector places the endpoints in opposite L-parities. Count all selected connectors, including those with no retained representative.

The incidence claim is `U<=beta+3+Z`. By the additive-four theorem it suffices to show `U=beta+4` implies `Z>=1`. The charged-leaf support lemma supplies

    f_L+p+beta+r_bad+Z <= rho+S.

Together with `S<=U+p` this gives `f_L+r_bad<=rho+3` at zero local cost. The positive-local-cost theorem then yields in general

    f_L+r_bad <= rho+E_in+3.                     (L3)

For negative defect, subtract this from `f_L+f_nonL>=rho+E_J+E_M` to get

    f_nonL-r_bad >= E_J+(E_M-E_in)-3.

If the selected set is empty, the stronger direct inequality is `f_nonL-r_bad>=E_J+E_M`, because disjoint local cycle spaces give `r_bad<=rho`.

## 1. Equality bookkeeping

Drop zero-retained pieces while forming the root/minimal construction and add them last. They still contribute to the full reduced incidence rank beta. The root is double, since a single root has the additive-three bound. A deficient second anchor cannot exist at zero local cost, because its group contains three distinct actual even marks.

Let r0 be the one-root base rank, N the normal minimal count, and e the exceptional count. At zero cost N<=2,e<=1. The additive-four proof excludes r0=0,N=2,e=1. If U=beta+4, every rank-allocation inequality is tight and the only possibilities are:

- r0=0,N=2,e=0;
- r0=0,N=1,e=1;
- r0=1,N=2,e=1.

For a positive-retained nonroot piece of weight w=1 or2, the rank increment is at least k_old-1. A nonminimal piece already has k_old>=w+1; if k_old>=w+2, it contributes one extra unit beyond the rank allocation used in the additive-four theorem. Such a strict unit contradicts equality U=beta+4. A zero-retained piece added last with at least two old incidence edges likewise supplies at least one unaccounted unit.

## 2. A pair that forces a splitter to pay extra rank

Use representatives x,y in distinct selected pieces X,Y satisfying:

1. Their actual even terminals in a common zero-cost edge group g={a,b} are respectively a,b.
2. Both X,Y have only one incidence parity in g.
3. Every other marked group incident to BOTH X,Y has no even terminal for EITHER chosen representative.
4. Each of X,Y is the root or a minimal piece in the chosen ordering.

Suppose a third selected piece Q places a,b in opposite parities. If Q has two retained representatives, choose its state even at a's parity and its other state even at b's parity. The first cannot contact x using g: x has sole even terminal a; the Q-state cannot be odd at a or even at b; a loop is unavailable. Likewise the other state cannot contact y using g.

Thus these contacts need two outside-g incidence edges of Q. Different groups give distinct edges. If both contacts use the same group h, property3 says x,y have no even terminals there. Both Q-states must therefore supply actual even terminals in h, requiring both h-parity edges. Again there are two distinct outside-g edges. For a single retained representative, its parity is even at exactly one endpoint, and the corresponding contact forces one outside-g edge. With no retained representatives, no contact argument is needed.

Every escape group is OLD when Q is added. A root group's already in the base. If the matching minimal piece is earlier, all its groups are old. If it is later, any group shared with Q must be in the root base: otherwise that group adds an extra old edge when adding the minimal piece, beyond its w root-base edges, contradicting minimality. This is the essential justification for contacts to later nonminimal pieces; it does not pretend minimal pieces have no new groups.

Also g is old, with two distinct parity edges from Q. Thus k_old(Q)>=w(Q)+2. Positive-retained Q has an extra rank unit; zero-retained Q is added last and its two old g-edges supply that unit directly. Neither can occur at additive-four equality. The pair pieces themselves do not split g by property2. A third root-piece splitter must be considered separately below.

## 3. Two normal minimal pieces

This covers both (r0,N,e)=(0,2,0) and (1,2,1). Their common group g is precisely the zero-cost edge on their distinct even marks a,b. Neither normal has two incidence parities at g: that would supply at least three distinct even marks in g. Choose each normal's g-even representative. Their common groups all belong to old signatures; the only possible further common group is h, and both chosen representatives are odd there. Thus they satisfy all four pair properties.

For r0=0 the root cannot split any group, so Section2 excludes every selected splitter of g and Z>=1.

For r0=1 suppose the root itself split g. Its two retained states must escape contact with the two selected normal representatives outside g by the same reasoning. If one normal is a single, it has no other root-base signature group, so its matching root state cannot contact it. Otherwise both normals have the same second signature group h. Both chosen representatives are odd there, so both root states need actual even terminals in h; the root must split h too. The two parallel-edge cycles at g,h force r0>=2, contradiction. Thus the root does not split g, Section2 excludes every other selected splitter, and Z>=1.

## 4. One normal and one exceptional, root rank zero

First suppose the normal is a single, with sole signature group g and actual even mark a. The root has one parity in g. Its representative odd there can only contact the normal through shared mark a, so a occurs in the root. The root representative even there must have an even terminal in g distinct from a and adjacent to it. Hence g is a zero-cost edge {a,b} and that root representative has sole even terminal b there.

Take x to be the normal and y this root representative. Their pieces share no group other than g, because the normal's only root-base signature is g. Both are monochromatic in g. They meet the pair properties, so Section2 excludes every selected splitter and Z>=1.

Now suppose the normal is a double. It cannot have both signature parities in one group g at zero cost. Its two distinct actual even marks would exhaust the endpoints a,b of the zero-cost edge g. The monochromatic root's g-odd representative must contact both normal representatives through their actual even marks, so a,b occur in the root. The root's g-even representative must then have an actual even mark c in g and cannot use either a or b by sole-even collision. No third mark exists. Thus the normal has distinct signature groups g,h with opposite parities.

The exceptional no-even representative must contact both normal representatives, so its signatures are exactly g,h and it has odd terminals in each. The root cannot have equal parities at g,h: its representative odd in both would have no contact with the exceptional. Thus the root parities are opposite.

Choose the normal's g-even representative and the root's g-even representative. Both are odd in h. They must contact by a marked edge in g, giving distinct actual even marks a,b; g is exactly that zero-cost edge. Their only shared group other than g is h, where both chosen representatives lack even terminals. Both pieces are monochromatic in g. Section2 again excludes every selected splitter, yielding Z>=1 in the final case.

Every additive-four case is covered, proving U<=beta+3+Z.

## 5. Charged-leaf support rank input

This graph input was independently developed by the graph-structure subtask; it is recorded here to distinguish incidence reasoning from actual graph fidelity.

Each group counted by Z is an edge ab whose endpoints support charged leaves. Saturation of these leaves gives a simple three-edge a-b path. It cannot use either hub: a,b have the same sole hub neighbor and their sole marked neighbors are each other. Thus it has form a-u-v-b for B vertices u,v in a single connector. If that connector were selected, bipartiteness of its L_J would place a,b in opposite parities, contrary to Z. Assign each Z group a nonselected supporting connector.

A supporting connector assigned t>=1 distinct groups attaches to the connected selected full-group union in at least 2t distinct marks. Adding its full L graph contributes at least its own local cycle rank plus 2t-1, and hence at least its local rank plus t. Distinct connectors have disjoint internal vertices and edges, so these extra contributions add. The local ranks of far-containing L-nonbipartite connectors are already included in r_bad; the extra t is additional. The selected union includes the FULL marked groups, so every endpoint of each charged zero-edge is already present even if an endpoint is not a selected port.

Summing gives the strengthened cycle-space embedding and

    f_L+p+beta+r_M+r_bad+Z <= rho+S.

At E_in=0, r_M=0; combining with the incidence bound proves the zero-cost case of (L3). Positive E_in uses [the positive-cost refinement](peripheral-incidence-positive-agent36.md) and the unstrengthened rank embedding. All lengths, predecessor excess exclusions, and the peripheral defect identity remain explicitly cited A39/A59/A81 dependencies.

## 6. Scope

For all-L-bipartite far connectors, f_nonL=r_bad=0. Negative defect would require E_J+(E_M-E_in)<=3, contradicting inherited E_J>=4 and E_M>=E_in. Thus the COMPLETE all-L-bipartite peripheral sector is excluded, conditionally on the stated predecessor graph reductions. The genuinely L-nonbipartite far-connector sector remains open. This is not a complete solution of the original all-order C6-saturation problem.
