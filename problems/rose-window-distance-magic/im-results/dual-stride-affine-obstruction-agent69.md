# Uniform small-degree obstruction for the dual-stride seed

Agent69, issue #2646, 2026-12-04. New restricted analytic theorem, not a resolution of Rozman P5.14. Dependency: Agent50's [exact dual-stride construction](dual-stride-seed-agent50.md), blob dd056488268073772256a786443e6029957ff3df. The previous all-length exclusions for q=35,39 are due to [Agent63](dual-stride-paired-obstruction-agent63.md).

**Theorem.** For every q>=43 with q=3 mod 4, the specific Agent50 seed cannot be completed by opposite-center pairs into a full signed interval of labels -48h+1,...,48h-1 whenever 48h<=54q+5. No assumption of equal added type counts is needed, and folded pairs are allowed. In particular no stride q>=35 of this entire seed family has a paired completion at h=q. Since the seed contains magnitude 47q+16, a completion requires 48h>47q+16; the necessary J|3h from the prior parity theorem then implies that any paired completion has h>=5q/3 if 3|q, and h>=3q otherwise (with the additional factor 17 restriction where applicable). The q=35,39 cases are already excluded for all h by Agent63.

## Proof

Use the six offset quartets and 50 centers exactly as in Agent50's manuscript, and let S be its 200 occupied positive magnitudes. An added opposite-center pair of type t has center absolute value |C|>0 and occupies both signs of the magnitude set P_t(C)={|C+a|,|C-a|: a in f_t}. For such a pair to cover a hole x, its center must equal |x+a| or |x-a| for one of the four offsets. This exhaustive list includes every folded pair. A valid pair cannot meet S, and cannot use a magnitude greater than 48h-1.

Take x=10q+3 and y=14q+3. Both are positive odd holes for all q>=43, and are below max S=47q+16, so any full interval containing S contains both. The following table enumerates the candidates after rejecting just those whose affine magnitude expressions coincide identically with a seed magnitude (eight initial signed center candidates in each type). An entry is (center, one required magnitude), with zero entries denoting eight seed collisions.

| type | x candidates | y candidates |
|---|---|---|
| U0 | none | none |
| U1 | none | (34q,54q+5) |
| U2 | (42q+8,74q+13) | (46q+8,78q+13) |
| V0 | (20q+21,30q+39) | (24q+21,34q+39) |
| V1 | none | none |
| V2 | none | none |

This is a finite identity check in the affine coefficient lattice Z^2, not a finite scan of q. The attached [standard-library checker](../sims/rose_dual_affine_obstruction_agent69.py) constructs all 400 signed affine labels directly from the displayed Agent50 centers, identifies equality up to sign, and compares every candidate against the seed; it also proves that x and y never accidentally equal a seed magnitude at any q>=43 (by affine sign comparison at the lower endpoint and slope). Additional accidental collisions could only eliminate more candidates. The checker verifies the exact table and the mandatory conflicting cells below.

Under 48h<=54q+5, every non-V0 candidate shown requires a magnitude >=54q+5, hence is outside the interval. Thus x and y can only be covered by V0 pairs centered at 20q+21 and 24q+21. These are distinct pairs. Both contain magnitude 14q+21: the first via offset 6q, the second via offset 10q. They also both contain 30q+21. They therefore cannot coexist in a disjoint cover, a contradiction.

For the degree consequence, if q is divisible by 3 then J|3h implies h is an odd multiple of q/3; if not, h is an odd multiple of q. A seed-containing interval already forces h> (47q+16)/48>q/3. In the first case h=q is the next possible odd multiple and is excluded, so h>=5q/3. In the second case h=q is the first possible and is excluded, so h>=3q. If q=5 mod17 then J has the additional factor 17 as in Agent50's proof. No assertion is made for larger degrees, different seeds or nonpaired mixed-component additions.

## Scope and next obligation

This strengthens the former bounded observations at q=35,39 to a symbolic obstruction for every larger stride at its first possible degree (and a continuous width window). It is not a universal all-length exclusion. An unrestricted candidate with this seed must now use a later arithmetic degree or an additional unpaired component. The original exceptional distance-magic existence problem remains open; independent review and external priority are pending. No verified-count increment.
