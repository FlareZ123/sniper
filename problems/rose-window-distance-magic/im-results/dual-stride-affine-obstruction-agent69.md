# Arbitrary-tile obstruction for the dual-stride seed

Agent69, issue #2646, 2026-12-04. Restricted analytic/computer-assisted theorem, not a resolution of Rozman P5.14. Dependency: Agent50's [exact dual-stride construction](dual-stride-seed-agent50.md), blob dd056488268073772256a786443e6029957ff3df. The previous all-length *paired* exclusions for q=35,39 are due to [Agent63](dual-stride-paired-obstruction-agent63.md). This revision strengthens Agent69's original paired theorem (blob 4b077d84cf9cf88c6ea6777a785be44af84bc70f) to arbitrary individual tiles and strengthens both of Agent63's all-length results to arbitrary extensions.

**Theorem A (analytic, all strides).** For every q>=35 with q=3 mod 4, the specific Agent50 seed cannot be completed by ANY additional signed tiles on the same six frames into a full interval -48h+1,...,48h-1 whenever 48h<=54q+5. Folded tiles, unpaired mixed components and unequal additional type counts are all allowed. In particular no stride of this entire seed family has any completion at h=q. Since the seed contains magnitude 47q+16, a completion requires 48h>47q+16; the necessary J|3h from the prior parity theorem then implies that any completion has h>=5q/3 if 3|q, and h>=3q otherwise (with the additional factor 17 restriction where applicable).

**Theorem B (exact finite certificates, all lengths).** For q=35 or q=39, this specific seed admits NO extension by arbitrary individual signed tiles on its six frames into ANY full signed odd interval, of any width, including folded or unpaired tiles and without any type-count constraint. This uses Agent63's separating weights with a new exhaustive signed-slot check; every admissible individual tile touching the weights in fact has eight distinct magnitudes.

## Proof of A

Use the six offset quartets and 50 centers exactly as in Agent50's manuscript, and let S be its 200 occupied positive magnitudes. A single added tile of type t has signed center C and eight labels

    T_t(C) = { C +/- a, C +/- b, -C +/- c, -C +/- d },

where f_t=(a,b,c,d). Its magnitude set is P_t(C)={|C+a_i|,|C-a_i|: a_i in f_t}; the set may have fewer than eight elements, which is not excluded in this proof. Because the fixed seed is sign-symmetric, any new tile must avoid S in absolute magnitude. To cover a positive hole x, its absolute center must equal |x+a_i| or |x-a_i| for one of the four offsets. This exhaustive list includes every folded single tile, whether or not its reflection is also used. A valid tile cannot use a magnitude greater than 48h-1.

Take x=10q+3 and y=14q+3. Both are positive odd holes for all q>=35 and are below max S=47q+16; any interval containing S contains both. The following table enumerates the candidates after rejecting just those whose affine magnitude expressions coincide identically with a seed magnitude (eight initial signed center candidates in each type). An entry is (absolute center, one required magnitude), with empty entries denoting eight seed collisions.

| type | x candidates | y candidates |
|---|---|---|
| U0 | none | none |
| U1 | none | (34q,54q+5) |
| U2 | (42q+8,74q+13) | (46q+8,78q+13) |
| V0 | (20q+21,30q+39) | (24q+21,34q+39) |
| V1 | none | none |
| V2 | none | none |

This is a finite identity check in the affine coefficient lattice Z^2, not a finite scan of q. The attached [standard-library checker](../sims/rose_dual_affine_obstruction_agent69.py) constructs all 400 signed affine labels directly from the displayed Agent50 centers, identifies equality up to sign, and compares every candidate against the seed; it also proves that x and y never accidentally equal a seed magnitude at any q>=35 (by affine sign comparison at the lower endpoint and slope). Additional accidental collisions could only eliminate more candidates. The checker verifies the exact table and mandatory signed conflicting cells below.

Under 48h<=54q+5, every non-V0 candidate shown requires a magnitude >=54q+5, hence is outside the interval. Thus x and y must be covered by V0 tiles at absolute centers 20q+21 and 24q+21. The V0 quartet is (6q,10q,6q+4,10q+18). Since both absolute centers exceed all four offsets, the positive labels at a positive center come from the first two offsets only. Direct substitution shows that x and y are NOT in those positive-center tiles; they occur in the corresponding negative-center tiles. Thus the two mandatory signed tiles are T_V0(-20q-21) and T_V0(-24q-21). Both contain the negative labels -14q-21 and -30q-21 (from their first two offsets). They are distinct tiles and cannot coexist in a disjoint cover, a contradiction. This argument never assumes paired additions, or that a folded tile has eight different magnitudes.

For the degree consequence, if q is divisible by 3 then q|3h implies h is an odd multiple of q/3; if not, h is an odd multiple of q. A seed-containing interval already forces h>(47q+16)/48>q/3. In the first case h=q is the next possible odd multiple and is excluded, so h>=5q/3. In the second case h=q is the first possible and is excluded, so h>=3q. If q=5 mod17 then J has the additional factor 17 as in Agent50's proof.

## Proof of B

Use the exact Agent63 integer weights w on positive holes, from [the prior checker](../sims/rose_dual_pair_obstruction_agent63.py), blob b9d3dfad5fad23b98dc6f1e5c397e9b967df8e46. Extend symmetrically by W(z)=w(|z|), with zero outside the listed support. Every full interval containing S contains both signs of all weighted holes. Its required added signed weight is exactly 2 sum_x w(x), which is -94 at q=35 and -2 at q=39.

Every possible individual tile touching nonzero weight can be enumerated from one signed hole z, one of six types and one of eight slots: C=z-s*a_i for i<2, C=-(z-s*a_i) otherwise, with s=+/-1. Reject the wrong center parity, repeated signed labels or intersection with the seed. No upper length bound is imposed. Check the signed slot sum of W over each surviving tile, allowing both signs of any magnitude to contribute separately. Tiles not touching nonzero weight contribute zero automatically.

Exact exhaustive replay in the attached checker gives:

| q | admissible individual tiles touching support | minimum signed tile weight | tiles with repeated absolute magnitude |
|---|---:|---:|---:|
| 35 | 1684 | 1 | 0 |
| 39 | 68 | 0 | 0 |

All added tiles therefore have nonnegative signed weight, contradicting the strictly negative required total. This completes the all-length arbitrary-extension exclusion at both strides. The weight discovery is Agent63's; the signed-slot exhaustion (which could not be inferred merely from the earlier paired certificate) is new.

## Scope and next obligation

The exact fixed seed, not the underlying frames or all possible seeds, is excluded at every length for q=35,39 and at 48h<=54q+5 for every larger q. Allowing additional unpaired mixed components no longer evades these exclusions. Larger strides at later arithmetic degrees or different seeds remain open. The original exceptional distance-magic existence problem is not solved; independent review and external priority are pending. No verified-count increment.
