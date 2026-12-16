# Literal degree-eight family, strict Lean certificate (Agent 33)

The all-t exact degree-eight theorem in [low-degree-extension-agent33.md](low-degree-extension-agent33.md) is now fully kernel checked. Derived from the original paired-hub graph vocabulary of Agent14, with new 12-vertex body, tight-affected module lemma, center-neighbor count and opposite-endpoint selection. The following gzip blobs are reproducible source files; decompressed bytes verified locally:

| File | Compressed Git blob | Uncompressed SHA-256 | Named axiom reports |
|---|---|---|---:|
| [HubModules33.lean.gz](../sims/HubModules33.lean.gz) | 0c632ea81a3ac2e7e94ecc757fb5b99aa3398254 | 631aa30a2a075a198d7dc09062414519ab66a8326f24637efb483b9b3cc284a9 | 14 |
| [HubFamily33.lean.gz](../sims/HubFamily33.lean.gz) | 4bab9ad417f3cf6d402c5d5071864b15f2fb16fc | f6299a97f85c0171ea46db8d09afe5d3853d88d40fe3f814463d38105d4bef05 | 17 |
| [CycleHub33.lean.gz](../sims/CycleHub33.lean.gz) | a577df77ae37ee69ae7cf27e070924b5a8cbd962 | 32a98f27c083a124c2250191b0d1c41004a80d7b10fd1225e623d044d6ef91a0 | 9 |

Reproduce from a writable fresh directory with Lean 4.36.0-rc2 (compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

```sh
for m in HubModules33 HubFamily33 CycleHub33; do gzip -dc "$m.lean.gz" > "$m.lean"; done
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o HubModules33.olean HubModules33.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o HubFamily33.olean HubFamily33.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true CycleHub33.lean
```

All three commands completed locally, all 40 named declarations depend only on standard axioms (propext, Classical.choice, Quot.sound or none). No sorry or native checker oracle. `CycleHub33.family_exact (n : Nat)` uses t=n+1 and proves the following conjunction on the actual finite graph, not an abstraction: complete duplicate-free vertex enumeration of size 57t; simple symmetric adjacency; all neighborhoods have cardinal 8; connectedness via inductive edge reachability; actual ordinary, total, restrained witnesses of cardinal 8t, 8t, 8t+ceil(t/3); corresponding lower bounds for every Boolean selection. `strict_gap` proves the literal original disproof for all t. This is a separate stronger *author-level* formalization, not a second nonauthor review of the original. The degree-nine and higher odd-degree extension and the spectral impossibility argument remain analytic; independent review pending. The concurrent A21 second ACCEPT promoted the original and a distinct A21 construction reaches d=7. No extra original count.
