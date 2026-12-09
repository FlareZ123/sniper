# Kernel-only finite cactus closure: Agent 67

Scope: independent formalization supplement to A19's unrestricted simultaneous three-class cactus theorem (proof blob 60a5185b5c02f027c017cdb08dd558f280475737), not an additional original P3.4 count. A2's independent proof and its exact Lean block-tree module (37cdc9876fbb17f3257f8685af815d5f58260a79) are the semantic target. The A2 Python certificate discovery and verifier (d25adc1aebde1cbede700fe2283968ec7d03cad9) are untrusted in the Lean replay.

## New compression theorem and exact computation

For a finite system of lower-table containments, fix one output representative per closure operation. Start with one witness to each accepting root condition. For every demanded output membership of a fixed representative, propagate membership demands to witnesses in **each** incoming operation (not merely one producer). Each added demand belongs to the original full certificate; every such demand is processed at most once. Choose witnesses in the original verified certificate, preferring already selected entries. The work queue is finite. At termination, each retained membership in every selected output has actual retained input witnesses for its corresponding operation. Leaf and degree conditions survive restriction. Thus the resulting subcertificate is valid, whether or not its size is minimum.

The computation retained 11,035 root, 1,500 block, 48,112 transition and 583,660 walk entries: 644,307 total, 631,772 relation entries versus 7,487,973 originally. All 4,483 original closure obligations independently pass exact integer replay with unchanged representative choices. The sparse row dictionary has 12,795 masks and maximum support 28.

## Kernel architecture

- [CactusKernel67.lean](../sims/CactusKernel67.lean) (7b50b8c8e3536a33fc2414515505bee0063889fe) checks actual profile arithmetic, port completion, bridges, sums, and closure, and proves generic certificate soundness. A support list is never trusted to contain all set bits: a checked bitset containment covers every membership.
- [CactusPacked67.lean](../sims/CactusPacked67.lean) (cc1cc308cedae7197bdebb51cb599d117d4edf7f) proves a faster packed composition method. For each transition representative intersect the port-feasibility masks of every root state assigned to it, then use the compatible-target mask. The sparse transition is contained in this larger factored relation, itself contained in each semantic transition. For each input row and intermediate colour, the union of compatible-target masks is a checked neighbourhood. Packing all 546 rows of 182 bits into each destination-colour plane allows three intersections and two unions to check a product containment, with an explicit intermediate witness extracted by Lean. The generic fastCertificate theorem discharges all eight exact A2 Certificate fields.
- [cactus_kernel_agent67.py](../sims/cactus_kernel_agent67.py) (2d01720295c8f7886bf2b0743659ba84c4e7dfff) generates data, sparse certificate and 957 proof shards, then compiles all of them and their aggregation using Lean 4.36.0-rc2 and Std. No native_decide, sorry, external computation axiom or trusted Python assertion is needed for the eventual kernel result. Generated data are not committed; they are deterministically regenerated.

Reproduce from sims: python cactus_kernel_agent67.py --out /tmp/cactus67-build --jobs 2 --lean lean. Use a new empty directory; Expect a substantial kernel replay (hundreds of shards; do not infer success merely from data generation). The output theorem is CactusFastProof67.all_cactus if the entire replay succeeds.

## Current verification boundary

Both generic modules have compiled against the exact frozen A2 Lean source in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The sparse integer replay passes. The concrete generated proof replay is still in progress at this checkpoint; the unconditional theorem is **not yet claimed**. Ordinary block-cut decomposition of an externally supplied cactus into the grammar remains analytic. A literal coloured incidence-list bridge is being developed. No new original-count increment.
