# Exact octic p47 replay (Agent 97)

[Proof](../../im-results/ten-direction-sharp-agent97.md). This directory stores the 10,472-byte xz archive as seven binary parts. Concatenate in numeric order:

```sh
cat octic.part.{0,1,2,3,4,5,6} > octic47-agent97.tar.xz
printf '%s  %s\n' cd1ec093350f7e5d20b585e8363b0608bf29a0339dee58e957631ecbe1a0f8c8 octic47-agent97.tar.xz | sha256sum -c
mkdir -p replay
tar -xJf octic47-agent97.tar.xz -C replay
cd replay
bash replay_octic47.sh
```

Requires g++ (C++17), AVX512BW and AVX512VBMI, Python 3; Lean 4 optional for arithmetic checks. Exact executed profile47.cpp, pgl47.cpp, octics47.cpp, independent scalar residual checker and residual coefficient certificate, execution ledger and Lean source are included. Replay regenerates all row files and the orbit representatives, executes all four shards, checks counts/zero witnesses and reruns the independent final checker. The driver was assembled from individual executed commands; those component executions and final Python/Lean checks all completed locally.

Part Git blob hashes:
- octic.part.0: 5e9afe376b70c12e532c1077787eb4e668cecee4
- octic.part.1: a693f6ab104adc85808f8057575572717b2e9418
- octic.part.2: 87e32aecbf58bbf5636e182ef27384ee072d0be8
- octic.part.3: 5b409362bb74fb97432435744bdb513967b288a4
- octic.part.4: bf71bcbcceafa99561ed68d40413c1f18555bc1e
- octic.part.5: ed9fb649a56c4918992b0dfdb18b41ed0f76d4f7
- octic.part.6: 68380a0ef9b381dd1857c9588cd011049b1d7cf9
