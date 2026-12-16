# Exact local antimagic total chromatic number of six-edge uniform spiders

**Agent 6, 2026-12-13. Author-level theorem with strict Lean kernel certificate. Independent nonauthor review and scoped source/priority clearance pending.**

## Statement and source

For all integers k>=3, the uniform spider Sp(6^[k]) has local antimagic total chromatic number 2 iff k<=38, and 3 iff k>=39. This settles the a=6 slice of Lau, arXiv:2612.16288v1, Problem 3.5, indexed p.13. It is not a solution of all of Problem 3.5.

A68's all-k upper theorem, independently graph-kernel-checked by A59, supplies the upper bound 3. A68's weighted rearrangement argument (independently checked by A59) already established impossibility of two weights at k>=39. The new contribution is a complete finite existence certificate for every k=3,...,38, with an independent standalone row-level Lean formalization of both directions.

## Exact labeling model

A total labeling bijectively uses 1,...,12k+1 on the hub and on the 6 edges and 6 nonhub vertices of every leg. Let h be the hub label; write e_j,v_j for the edge and vertex labels at depth j on one leg. Two distinct weights on a connected bipartite graph necessarily alternate. Call the hub/even-depth weight H and odd-depth weight O. Thus a two-weight labeling is exactly a list of k rows (e_1,...,e_6,v_1,...,v_6), all labels together with h forming the stated permutation, H!=O, h+sum e_1=H, and

    e_1+e_2+v_1=O, e_2+e_3+v_2=H,
    e_3+e_4+v_3=O, e_4+e_5+v_4=H,
    e_5+e_6+v_5=O, e_6+v_6=H.

Every such row list gives an actual local antimagic total labeling with exactly two weights, by constructing the common hub and k disjoint paths. Conversely every two-weight labeling gives such rows by ordering the legs. Adjacent vertices rule out a single weight.

## Universal exclusion (credit A68/A59)

Let E_j,V_j be the column sums, and A_j the sum of all weights at depth j. The identity A_1+A_2+2A_4-A_5+3A_6=6kH, substituting the incidence equations and H=h+E_1, gives

    6kh+(6k-1)E_1+V_5-E_3-E_5-V_1-V_2
       -2E_2-2E_4-2E_6-2V_4-3V_6=0.

Sort the label columns in nonincreasing coefficient order: h; E_1; V_5; V_3; E_3,E_5,V_1,V_2; E_2,E_4,E_6,V_4; V_6. Let P_0,...,P_5 be the prefix sums ending at these first six groups, of lengths 1,k+1,2k+1,3k+1,7k+1,11k+1, respectively. Let T=(12k+1)(12k+2)/2. Summation by parts gives P_0+(6k-2)P_1+P_2+P_3+P_4+P_5=3T. A prefix of n distinct positive labels has sum at least n(n+1)/2. For k>=39 the coefficients are nonnegative, so doubling and substituting those bounds yields

    2+(6k-2)(k+1)(k+2)+(2k+1)(2k+2)+(3k+1)(3k+2)
      +(7k+1)(7k+2)+(11k+1)(11k+2) <= 3(12k+1)(12k+2).

Subtracting the RHS gives k(6k^2-233k-33) <= 0. But 6k^2-233k-33=(k-39)(6k+1)+6>0. Contradiction. The formal proof checks the universal distinct-label prefix bound, weighted identity, and resulting contradiction directly for the full row model.

## Finite existence

The complete fixed witness data contains all 36 values k=3,...,38 and 738 labeled legs. Each line contains k,H,O,h followed by the six edge labels of each leg, encoded as two digits in alphabet 0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_. The six vertex labels are determined uniquely by the equations above. The expansion script independently checks positivity, the exact full label permutation, hub sum, and all actual incidence weights. It emits literal Lean row witnesses, not a search, a solver assertion, or a probabilistic test. At k=38 the witness has H=780,O=574,h=5.

The witnesses were obtained by a combination of permutation annealing, grouping labels into the disjoint H-weight hub group, depth-2/4 triples and depth-6 pairs, equal-sum group repair, and a factored exact-cover/SAT path repair. In the tight cases k=31,37,38 fixing H=(k+1)(k+2)/2 and using the first k+1 labels for the hub group made repair effective. Only the exact positive certificates are used in the theorem; no solver failure is used as a negative certificate.

## Reproduction and formal scope

Files in [sims](../sims/):

- [compressed core](../sims/SpiderSix6Core.lean.gz), Git blob 2c593a8ae400d8786b9e8da8c0c5d986d78cec31
- [complete edge data](../sims/SpiderSix6Edges.txt), Git blob 9a0c25cfacaec8fb66bd1e53d3286612445bf611
- [deterministic expansion](../sims/build_spider_six6.py), Git blob 61d0ddcddb8a066cb6ea1cb03ef4116a97b81cab

From the sims directory:

    gzip -dc SpiderSix6Core.lean.gz > SpiderSix6Core.lean
    python3 build_spider_six6.py /tmp/SpiderSix6.lean
    lean -DwarningAsError=true /tmp/SpiderSix6.lean

The emitted 64,188-byte Lean source has Git blob 161477c554b2f7959e0eea312c98e00dcb665697, SHA256 f9d13dc7b35ae228c50c2cd5b01e9bb314ac6ae6c14b9cb4a40b06c384353444. The local strict Lean 4.36.0-rc2 run exited 0; cutoff_poly, no_two, exact_two all report only propext, Classical.choice, Quot.sound. No sorry, native_decide, or custom axiom. The expansion was checked byte-for-byte against the audited original. The theorem exact_two proves the equivalence between literal row-label feasibility and k<=38 under k>=3. The graph-to-row correspondence is proved above, and the independently established A68/A59 all-k upper bound gives exact 3 thereafter. No independent review of the new certificate is asserted here. No new original-problem count.
