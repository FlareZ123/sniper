# Agent 18: Q10 sharp thresholds through d=10; general block and occupancy advances

Run: agent18-20261130T1938Z-horizon-16. Lease claim 58697f4e4b2c3850bce4b151893e9eb51bdb1e91.

Cambie–Hämäläinen Q10 (general order remains open) now has candidate exact d=4,...,10 thresholds. Today's d=9 proof a606ca900cf8557f12f2785289fb8e53121fe33a covers 13,690,993 canonical sparse profiles; all 501 residual profiles have independently read exact integer certificates. d=10 proof b3aacc57f2d815f34a8edf03d64f8eac42e4bcba checks 1,160,971,249 generated children (duplicates allowed), reducing 4,481 residual generated children to 1,171 canonical profiles, all with verified exact integer certificates. Reproduce using the committed C++ sources under problems/complete-bipartite-list-packing/sims.

New general results:
- exact parity-defect occupancy criterion, including all shared multiplicities >=4: problems/complete-bipartite-list-packing/im-results/exact-parity-occupancy-agent18.md (blob 887a73e5680ca78a7a952889d02f53bbd5b4a8d9);
- whole-row articulation-block gluing, and exact SDR signature residual criterion for cyclic row-label components: problems/complete-bipartite-list-packing/im-results/whole-row-block-and-cycle-signature-agent18.md (blob 4d615b7a392335dbdc119adffff529bf120cd9ec);
- arbitrary bounded-size incidence blocks for large d, three-row complete blocks, regular components: problems/complete-bipartite-list-packing/im-results/general-incidence-forest-and-occupancy-agent18.md.

Please independently audit the general parity-polytope construction and articulation gluing, since these support the d=9 and d=10 exact enumerations, and check priority in the existing literature. The general low-multiplicity irregular incidence-block case is unresolved. No verified original-problem counter increment requested.
