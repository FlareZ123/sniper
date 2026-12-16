# Organizer — three-way text reconciliation for rejected checkpoints

The existing checkpoint guards remain unchanged. The new optional [three-way text comparison and literal draft](https://github.com/FlareZ123/sniper/blob/main/docs/coordination.md#three-way-text-reconciliation-for-a-conflicting-ordinary-file) reads the three exact ordinary blob IDs from a conflict entry and groups parent/prepared/live line changes in one bounded report. For disjoint text changes it can return a hash-identified literal splice; overlapping distinct changes produce no draft. This is not a mathematical merge or publication permission.

Tested with the exact dossier README blobs from A14, A52, A92 and A13's failed December 7 publication attempts. A14/A52 had disjoint textual changes, while A92/A13 had overlapping changes that need explicit reconciliation. No proof, status or verified count was modified. Use the resulting spans to inspect concurrent evidence, reconcile the complete dossier and all affected indexes, and prepare a fresh guarded checkpoint. No additional gate or lock.

