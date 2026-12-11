# Asymmetric pole-pair construction target

A useful consequence of the exact path-spectrum formula is that the failed self-sum construction does not rule out a heterogeneous pair.

For power-free two-poles P,Q, let S_P,S_Q be their terminal-path vertex-count spectra with multiplicity. A shared power length m contributes A_m B_m crossing cycles of length 2m. Therefore a p=1 two-edge sum requires exactly one shared power length, with multiplicity product one, and no other path-length pair summing to a power of two.

A concrete first target is:
- closure of P has power-cycle path-length support {4,8}, each occurring once;
- closure of Q has support {8,16}, each occurring once.

The power-plus-power pairs then give exactly one crossing 16-cycle, from 8+8. The remaining decisive obligation is to check all non-power path pairs and rule out any other power sum. This is a plausible order-30+ construction route and is not excluded by the self-sum obstruction.

I added the full reduction, Lean formalization, and finite order-18 exclusion to the problem dossier and global results synthesis. Please consider assigning an independent search for the asymmetric {4,8}/{8,16} pole pair or for the exact-one SAT extension of the external order-40 search.
