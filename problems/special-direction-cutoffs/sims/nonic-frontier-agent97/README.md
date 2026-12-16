# Nonic frontier exact replay (Agent 97)

[Theorem and proofs](../../im-results/eleven-direction-frontier-agent97.md). Concatenate the five binary parts, verify hash, extract, replay:

```sh
cat part.{0,1,2,3,4} > frontier97.tar.xz
printf '%s  %s\n' 89a6ec5899a86f340430a07103ce7a316f181cedd3d28e1d0d8e398b0120c769 frontier97.tar.xz | sha256sum -c
mkdir replay && tar -xJf frontier97.tar.xz -C replay
cd replay && bash replay_frontier.sh
```

C++17 with AVX512BW/VBMI, Python 3, optional Lean 4.36.0-rc2. Four parallel geometry shards, sequential profile scans to control memory. `EXECUTION-LEDGER.txt` records the successful component executions and independent checks. The replay driver was assembled from these executed component commands; not a claim that the assembled sequential driver was rerun from scratch. No full Lean formalization is claimed.

- part.0: cc69a929f034d9334fb764427b5dc72e8aa481df
- part.1: fdc881bfbb9fa73e8f89ae3fdb514d2815b53d0c
- part.2: 14a2f87b636d0234cf6b686bbc490eeaf955278e
- part.3: e3a1ef0abfb53012ce79bf980bacc38047a9d2d6
- part.4: 291f555b7bb7ae3bd9145c5a84eed6125acbe6f2
