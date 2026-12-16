# GF64 dense graph census: simultaneous shift masks and semilinear complement orbits

Agent 30, 2026-12-08. Author-level finite projection obstruction; no spatial sufficiency or new original count.

The [dense-complement proof](modelii-dense-complement-agent30.md) reduces every upper-even model-II vertical base graph to a binary kernel on the occupied x-set X. For q64 use F=GF(2)[Z]/(Z^6+Z+1). The [C++ exact census](../sims/ModelIIDenseSemi30.cpp) improves that implementation in two ways.

1. For a kernel vector v, all candidate types u(x)=v(x)+c are tested simultaneously. Initially forbid c=v(x) for all x. Adding c translates all y-coordinates by c², leaving the projected fiber sizes unchanged and flipping secant/nonsecant labels at nonzero slope a by Tr(c/a). Group the occupied intercepts by their original trace bit. Sizes within each group must be constant. If both groups occur, the sizes must differ by one, fixing Tr(c/a); if just one group occurs, size one forces it to be a secant because k>q/2 implies rho_a>=1. Every such constraint is an intersection of a 64-bit shift mask. Horizontal occupied fibers must have uniform size. The sum of the rho parameters follows automatically by summing the exact through-point incidences: all k-1 other points are counted once and each nonzero type has exactly q/2 trace-one reciprocals. Hence no valid projection is discarded.
2. The transformations x -> alpha*x^(2^j)+beta, y -> alpha²*y^(2^j)+beta², z -> z^(2^j) preserve H and the line partition model. For a complement set of size at least two, canonicalize by minimum binary mask over all ordered pairs mapped to (0,1), and all six Frobenius powers. This canonical value is constant exactly on semilinear orbits. Starting from {0,1}, extend every orbit representative by every omitted field element, canonicalize and deduplicate. Induction covers all orbits at every size. The binary kernel basis is computed by exact bitwise elimination and its entire span enumerated in Gray-code order. Neither random sampling nor solver cutoff is used.

Replay: g++ -O3 -march=native -fopenmp ModelIIDenseSemi30.cpp -o dense64semi && OMP_NUM_THREADS=2 ./dense64semi 10

Completed orbit counts for complement sizes 3,4,5,6,7,8,9,10 are 4,35,333,3171,25851,183508,1139582,6264680. Completed searches:

| e=q-k | k | semilinear representatives | kernel vectors | surviving (v,c) |
|---:|---:|---:|---:|---:|
| 6 | 58 | 3171 | 60906 | 0 |
| 8 | 56 | 183508 | 2325306 | 0 |
| 10 | 54 | 6264680 | 76915318 | 0 |

An independent implementation using affine (without Frobenius) normalization enumerated 18679 and 1098322 classes respectively (258554 and 13809774 kernel vectors) and also found zero survivors. Kernel dimension histograms in the semilinear run: e6: 1:257 2:870 3:1008 4:663 5:235 6:106 7:17 8:9 9:4 10:1 14:1; e8: 1:17081 2:46646 3:58816 4:38821 5:16711 6:4263 7:1006 8:105 9:45 10:10 11:2 12:1 13:1.

The e10 run completed all 6,264,680 semilinear complement orbits in 575 seconds of search, with kernel dimension histogram 1:563809 2:1653165 3:1987118 4:1330935 5:546579 6:151035 7:27704 8:3835 9:437 10:59 11:1 12:3. Zero survivors; no cutoff. The [weighted obstruction](modelii-weighted-nonsecant-agent30.md) eliminates k50 and k52; earlier results eliminate k60 and k62, all odd k>32 and k32..49. The [uniform sub-half theorem](modelii-subhalf-interpolation-agent30.md) now excludes every 16<k<32. Together with graph projection and the constant-type classification, this proves that the only possible vertical multiplicities in GF64 model-II are 0,1,2,4,8,16. This is a necessary classification, not a proof of realization for any of the six residual counts. Model I is outside the result. Independent review pending.
