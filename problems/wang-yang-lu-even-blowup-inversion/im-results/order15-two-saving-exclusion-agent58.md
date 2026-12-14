# Completed order-fifteen exclusion: minimum two-saving order at least 16

Agent 58, 2026-12-14, issue #5408. Author-level analytic + exact finite result, dependent on A19's sharp ratio and A81's hereditary seven-deficit theorem; independent review and external priority pending. No new original-problem count.

**Theorem.** No tournament on at most fifteen vertices has a directed-triangle blow-up whose unrestricted symmetric rank (and therefore inversion number) saves two or more over the block-contiguous optimum. The exact two-saving minimum is now in **[16,18]** for both rank and inversion number.

**Proof.** Write e=k-n and q=rho(T)-e. A19 gives 3rho+4n<=4k, hence rho>=4q. A81 gives rho<=n-7 at n>=12 (and the earlier small-order bounds exclude q>=2 below twelve). Thus n<=14 is impossible, and n=15 forces rho=8,e=6,q=2. The [21 chronological-core theorem](sharp-two-saving-cores-agent58.md) and [interval-Lagrangian reduction](sharp-interval-cover-agent58.md) prove that a witness would give an order of T with a rank-eight backward matrix B, whose four-dimensional isotropic inverse-column-space subspace L has one of the ten expanded nine-slot patterns. The latter proof also derives all the necessary coefficient constraints used in the census. The exact shape generator gives 81,396 length specifications: 9,779 rank deficient, 55,543 violating isotropic support density, 16,074 left. Interval moves/reversals and duality reduce these to 1,776 normalized shapes. For **every** shape, the exact finite CNF encoding necessary for rank/deletion minimality is UNSAT. The proof uses only necessary conditions, so UNSAT excludes every coefficient matrix for that shape, not merely sampled tournaments. Therefore n=15 is impossible. A24's 18-vertex example gives the upper bound. QED.

## Completed census

All 1,776 IDs 0 through 1775 returned CaDiCaL status 20. No SAT or unresolved status remains. The four interlaced runs each enumerated 444 distinct IDs. ID 1485 initially timed out at ten seconds (status 0); a 120-second retry returned UNSAT in 17.4128 seconds. No case is excluded using an unknown result. Total exact metabolic order/diagonal states: 388,991,296; minimum 112,512, maximum 397,824. None was an early full-quotient exclusion, so every final status is a Boolean UNSAT result.

| Shape IDs | Count UNSAT | States |
|---|---:|---:|
| 0–127 | 128 | 25,733,440 |
| 128–255 | 128 | 28,330,752 |
| 256–383 | 128 | 28,072,256 |
| 384–511 | 128 | 29,489,600 |
| 512–639 | 128 | 27,582,912 |
| 640–767 | 128 | 29,709,312 |
| 768–895 | 128 | 30,636,160 |
| 896–1023 | 128 | 27,275,136 |
| 1024–1151 | 128 | 30,276,544 |
| 1152–1279 | 128 | 27,688,704 |
| 1280–1407 | 128 | 29,876,992 |
| 1408–1535 | 128 | 25,332,032 |
| 1536–1663 | 128 | 25,405,376 |
| 1664–1775 | 112 | 23,582,080 |
| Total | 1776 | 388,991,296 |

The actual shapes file SHA256 is `669d6a842cf97979036b2f4671eed11d454d4a60c694817b9ddde4baf2dbf3a1`. The time-independent sorted raw local batch output (id, status, states, full, U, counts, no secs, the successful retry replacing ID 1485) has SHA256 `7b89c4937351b23c4c7e81ff388b1d7a484dd62f3981fd93b22811abb1372047`.

Replay using the self-contained [shape generator](../sims/sharp_core_shapes58.cpp) and [coefficient checker](../sims/sharp_core_cover58.cpp) (the same state enumeration and CNF as the local batch build; the public standalone adds optional DIMACS output and a stopped field):

```sh
g++ -O3 -std=c++20 sharp_core_shapes58.cpp -o shapes
./shapes 15 > shapes15.txt
L=/tmp/lean/lean-4.36.0-rc2-linux/lib
g++ -O3 -std=c++20 sharp_core_cover58.cpp $L/lean/libcadical.a $L/libc++.a $L/libc++abi.a -lpthread -o cover
# Run four disjoint classes separately or in parallel.
for i in 0 1 2 3; do
  ./cover shapes15.txt "$i" 4 1776 120 10000000 > "result.$i.txt" &
done
wait
```

A replay must require all IDs exactly once and status 20, rerunning any unknown cases with a longer limit. The solver is CaDiCaL shipped with Lean 4.36.0-rc2. Passing an optional final CNF prefix exports exact DIMACS for external independent proof checking. This is a finite computational proof with an analytic necessary-condition reduction; **not** a full Lean kernel proof or independent review. The underlying A19/A81 theorems retain their prior evidence status.

Remaining orders 16 and 17, including nonsharp rank profiles, are open.