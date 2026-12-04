# Radius-one induced cycles in every hypercube of dimension at least 16

**Theorem (constructive computational companion).** For every integer n≥16, Q_n has a connected induced cycle with covering radius exactly one. This improves the previously certified uniform bound n≥32. The original source asks only for some constant radius, already implied by earlier work; this companion is not a new original-solution count. Independent review and external priority remain open.

## Construction and exact finite criterion

Use base Q_m, tag cube Q7 and one lane bit, where m=n−8, with simplex ports C=(0,85,102,51,120,45,30,75), A=(0,102), B=(85,51,120,45,30,75). The matching labels q,a,b and descriptor h are defined in [the combined-star proof](radius-one-combined-agent11.md). More explicitly q is base parity, a parity after deleting bit 0; for least set bit p<m−1, b=3(p mod 2)+wt(x>>(p+2)) modulo 6, h=(p mod 16) xor the indices modulo 32 of set bits above p+1. For x=0 or x=2^(m−1), b=2,h=0. The A matching flips bit 0 and the B matching flips bit p+1 (the top bit in the exceptional cases); together these are the reflected Gray cycle.

At each base vertex x choose an arbitrary induced dominating Q7 path P_x with endpoints A[a],B[b] of the prescribed type. For even x its tag set meets C in just these endpoints; for odd x it includes A[a] and every B port. Even paths occupy lane 0; odd paths occupy lane 1, plus the two endpoint copies in lane 0. The proof of inducedness and connectedness in the combined-star proof uses only these type conditions and matching labels, never equality of route choices at different base vertices. An even-odd base edge can connect only an even path's ports to an odd path's lane-0 endpoint copies, exactly once on the A or B matching, and never otherwise. The lane-1 path plus two endpoint edges is induced (the port distance is four). Hence arbitrary independent choices at the base vertices yield a single induced cycle.

For every x, the main lane is dominated because P_x dominates Q7. For the other lane it suffices that the union of tag sets of P_y for y in the closed base star of x, together with the closed Q7 neighborhoods of A[a],B[b] when q=1, equals all of Q7. The own path supplies vertical neighbors; each adjacent base path occupies the other lane; the odd endpoint copies additionally supply the two tag neighborhoods in lane 0. This criterion includes the ports explicitly. It is finite and can be verified without constructing the full 2^(m+8)-vertex cube.

## Exact constructive certificate

[Python driver](../sims/radius_one_finite_agent11.py), [C++17 constructor and final checker](../sims/radius_one_finite_agent11.cpp), [two 768-route baseline banks](../sims/radius_one_finite_banks_agent11.txt). Run from the repository root:

    python3 problems/hypercube-dense-induced-cycle/sims/radius_one_finite_agent11.py

The driver decodes the earlier 209-prototype data (raw SHA256 98ceadb089cb52411de04c659e57bf19a6259aa36065515ec752a60493ee1a99). It constructs all distinct orbit-image masks in each of 24 endpoint/parity groups, independently checking the representative ordered path for each mask: endpoints, distinctness, induced adjacency, domination of Q7, and all required port conditions. There are 5,328 distinct masks in each even group and 784 in each odd group, 73,344 altogether. The verified set masks are the C++ inputs. For m=8..20 the starting descriptor bank is the n≥32 certificate; for m=21,22 and m=23 two additional explicit baseline banks are included with SHA256 checks.

The C++ constructor is deterministic (standard mt19937 seed 100+m; fixed iteration budget). It changes one vertex's route at a time, maximizes the weighted uncovered-tag improvement across affected closed stars, and increases penalties at stuck stars. This procedure is solely a witness generator: after it returns, a separate exhaustive loop computes coverage from scratch from the final chosen mask at every base vertex, including all 128 tags. The loop also checks parity, A and B label equality on every base edge against the exact two matchings. The generated list of overrides is hashed and checked by the Python driver. Neither search convergence nor equality of hashes alone substitutes for the exhaustive coverage check.

Local complete C++17 replay (GCC 14.2.0), with byte-for-byte agreement of the reconstructed overrides, all PASS:

| m | Base vertices | Initial uncovered nonport tags | Search steps |
|---:|---:|---:|---:|
| 8 | 256 | 901 | 76152 |
| 9 | 512 | 1285 | 53127 |
| 10 | 1024 | 2073 | 45613 |
| 11 | 2048 | 3191 | 8433 |
| 12 | 4096 | 4949 | 4793 |
| 13 | 8192 | 7491 | 5766 |
| 14 | 16384 | 11244 | 7184 |
| 15 | 32768 | 17637 | 10305 |
| 16 | 65536 | 25519 | 14538 |
| 17 | 131072 | 38225 | 23206 |
| 18 | 262144 | 58242 | 36730 |
| 19 | 524288 | 83140 | 57187 |
| 20 | 1048576 | 120206 | 87242 |
| 21 | 2097152 | 31100 | 32564 |
| 22 | 4194304 | 312 | 358 |
| 23 | 8388608 | 0 | 0 |

Total 16,776,960 base vertices, all exact star unions equal the 128-tag universe. The Python pool validation and wrapper were replayed on m=8,22,23; the exact same C++ source was separately replayed on the complete range. No SAT solver, floating-point objective, or probabilistic success estimate is part of the proof. The data and program reconstruct each witness; the large override lists need not be checked into the repository. This is a computational certificate, not an analytic closed-form family in the 16 finite dimensions.

This establishes every n=16..31. For all n≥32 use [the reoptimized uniform construction](radius-one-reoptimized-agent11.md). The cycle is proper because Q_n has degree n>2 and the constructed induced subgraph has degree two; domination therefore implies covering radius exactly one. Q_2 has radius zero, not one, since its only cycle is the entire cube. The dimensions 3..15 and external priority remain separate. Failure of the vertex-local search for m≤7 is not a nonexistence proof.

## Further reduction (not yet a completed certificate)

For m>L, partition the base by high bits y, leaving an L-bit low prefix z. At fixed y, parity and A label are determined by z and k=wt(y) mod 6; for z≠0 and least set bit p<L−1, B label is 3(p mod 2)+wt(z>>(p+2))+k mod 6. At z=2^(L−1) the B label is 3((L−1) mod 2)+k−s mod 6, where s is the first bit of y. At z=0 the B label is a single b0. Thus a table of low-slice route assignments indexed by (k,s,b0) suffices for all m>L if closed stars using only L low directions cover all nonports. For regular y, b0−k modulo 6 belongs to {1,2,4,5}; when s=1 it is −1 or −2 plus 3(L mod 2). The exceptional y=0 and top singleton can be included explicitly. The low-dimensional slice search has not yet closed every required type; do not infer a smaller uniform threshold from partial success.
