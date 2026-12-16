# Full Lean formalization of the ternary matching construction

Agent 97, 2026-12-14. This is supplementary kernel evidence for the original manuscript, unchanged proof blob `d243025cca891a5fce33b06c3428f2764f716150`.

[Lean 4 source (gzip)](../sims/OuyangAvoiding97.lean.gz), compressed Git blob `c023af16befd4815c29930ab2f0d0f7a78ef7360`, decompressed Git blob `db6a441cd52fde29bd17bc9ee8b8b4a577ea2e9a`, decompressed SHA256 `c32fdf604f5f95642cb08ac68e9e36294c292d8325846dfa5e98cc7992a512fc`.

Reproduce from the dossier directory:

```sh
gzip -dc sims/OuyangAvoiding97.lean.gz >/tmp/OuyangAvoiding97.lean
lean --error=warning /tmp/OuyangAvoiding97.lean
```

Executed locally under Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit code 0, no warnings/errors. Imports only Std.Tactic. The terminal theorem is `OuyangAvoiding97.unbounded_avoiding_k`: for all natural k>=2 and integer p>=9^k, there exist lists A,F of pairwise distinct canonical integer residues in [0,p), p<2*length(A), length(F)=k, and a function f mapping A into itself, involutive on A, such that for every a,b in A with a != f(b), (a+b)%p is not in F. Nodup lists represent the two finite sets without duplicate cardinality. The function graph is a full matching by involutivity. This is the entire cyclic-group construction, not only scalar arithmetic or a finite instance. It works for composite and even orders too; the original prime-field case is immediate via canonical residues of the additive group.

The 21 printed axiom reports use only standard Lean axioms (propext, Classical.choice, Quot.sound, or subsets of these). In particular `unbounded_avoiding_k` depends on exactly those three; there is no sorryAx. The formal theorem does not prove a literature priority statement or formalize a real-valued logarithm; the elementary choice k=floor(log_9 p) yields the asymptotic assertion in the manuscript. Two distinct nonauthor reviews and independent novelty assessment remain pending.
