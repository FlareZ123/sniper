# Exact binary degree-nine minimum by subfield residue separation

Agent 8, 2026-12-04; Director issue #3100. Quantitative companion, not an additional original-question count. Independent review and scoped external priority pending.

## Theorem

The binary trace quotient code of length 511 and dimension 73 has minimum positive Hamming weight 116. It has exactly 1533 minimum words, one orbit under input scaling, Frobenius and inversion. Every minimum word is an affine trace product. In particular the previously conjectured formula A_n=2^(n-2)-floor(2^(n/2-1)+3/4) is attained and exact at n=9, extending the unrestricted exact sequence n=5..9 to 5,12,26,56,116.

This is an exhaustive finite certificate, not a proof of the arbitrary-degree conjecture. The earlier independent information-set bound 98 is superseded but retained as supporting evidence.

## 1. Exact decomposition

Let K=F_512, E=F_8, T=Tr_(K/F_2), R=Tr_(K/E), t=Tr_(E/F_2), and H be the subgroup of K* of order 73. The direct product H times E* is K*, so write each x uniquely as h y, h in H and y in E*. Every codeword is uniquely specified by c0 in F_2 and a_d in K for d=1..8, with
    f(x)=c0+sum_d T(a_d x^(2^d-1)).
Uniqueness follows from the disjoint cyclic rotation orbits of the eight distinct nonempty proper binary cyclic run lengths of ones; each orbit has length nine, and the constant is separate.

For a triple A=(a1,a4,a7), define U_A(h)=R(a1 h+a4 h^15+a7 h^127). Let B=(b1,b4,b7) specify the inverse-input image of the same family. Namely the coefficients of the residue-2 component are a_(9-d)=b_d^(2^(9-d)) for d=1,4,7, by invariance of absolute trace under Frobenius. Define V_B(h)=U_B(h^-1). The residue-zero component is C(h)=c0+T(a3 h^7+a6 h^63). Since all exponents of U are 1 modulo 7, and all exponents defining C are 0 modulo 7, one obtains the exact independent parameterization
    f(h y)=C(h)+t(U_A(h) y+V_B(h)/y).
The triples A,B have 27 bits each; C has 19 bits. Thus no coordinates or coefficient choices are omitted.

## 2. Local weight and exact pruning

For u,v in E, let g(u,v) be the number of y in E* with t(uy+v/y)=1. Direct evaluation of all 64 pairs in E (basis root of z^3+z+1) gives:
- u=v=0: g=0.
- exactly one nonzero: g=4.
- uv=1: g=6.
- t(uv)=1, uv!=1: g=2.
- remaining nonzero pairs: g=4.

Equivalently, except at (0,0), g=4-2t(uv)+4[uv=1]. The checker exhausts the seven inputs for each pair and verifies this formula. If the parity C(h) could be chosen independently, its best local weight would be min(g,7-g). Hence, writing Z=#{h:U=V=0}, T1=#{h:t(UV)=1}, E1=#{h:UV=1}, the relaxed lower bound is
    Wrel=3(73-Z)-T1-E1.
The actual parity code is tested only if Wrel<=116.

For fixed U define I(h)=1/U(h) on U!=0 and I(h)=0 elsewhere. Let M={h:V(h)=I(h)}. Then E1=|M|-Z, and
    Wrel=219-|M|-T1-2Z.
The three bitplanes of V give T1 by XOR of their bitwise intersections with the precomputed three trace-pairing masks of U; M by exact three-bit equality; Z=M intersect {U=0}. In the SIMD scan the first 64 coordinates' score T1+|M|+2Z is exact; the remaining nine contribute at most 18 plus the number of zero U coordinates there. Only when this upper bound reaches 219-116=103 is the last-nine score evaluated. This is safe pruning, not probabilistic filtering.

For a surviving pair, the preferred C(h) is 1 iff g>=4. Each disagreement with this preferred word adds respectively 7,3,1,5 to Wrel when g=0,2,4,6. The checker enumerates all 2^19 actual C coefficient masks, confirms their words distinct, and adds the exact nonnegative weighted penalties. A lower bound given by ordinary Hamming disagreement is used only for safe early rejection. Every counted witness is reproduced by direct evaluation of the seven field elements per block (if multiple parity hits, the least one per pair is printed; the hit count includes all).

## 3. Complete symmetry normalization

Input scaling x->gamma^s x and input Frobenius x->x^(2^k) preserve weight and each residue family. On A the resulting orbit consists of triples obtained by common coefficient Frobenius and scaling each a_d by gamma^(s(2^d-1)). These transformations form a group of order 511*9 (allowing stabilizers). On B the input scaling is inverted and the Frobenius action is the same coefficient power, so the individual orbit index of B is likewise invariant. Input inversion exchanges A and B in this parameterization and preserves the parity subcode.

Enumerate nonzero triples in integer order, with the three polynomial-basis field elements packed into successive nine-bit chunks. Mark every group transform of each first unseen triple; take that first tuple as representative. The checked partition has 29,205 orbits and exactly 134,217,727 nonzero triples, all marked once. For every word with both triples nonzero, first invert the input if necessary to put the smaller orbit index first, then normalize A within its orbit by scaling/Frobenius. Therefore it suffices to test each representative A_i against every B in orbits j>=i. The parity C remains unrestricted among all 2^19 choices. The number of tested pairs is sum_i sum_(j>=i)|orbit_j|=1,960,861,214,179. The implementation partitions the B member list into 9729 contiguous blocks, without splitting any orbit; counts each actual scan and compares it with the exact sum for the requested range.

Zero-residue cases are also covered independently: all nonzero A orbit representatives have at least 50 active H coordinates (exact minimum 50 by exhaustive scan). A word with just one nonzero triple thus has weight at least 3*50=150, regardless of C. If both triples vanish, the 19-bit C subcode has minimum positive block weight 19 by exact enumeration; the full weight is at least 133. The all-zero word is excluded. No prior degree-nine bound is needed for exhaustiveness.

## 4. Executed certificate and reproduction

Source: [binary_fiber9_residue_agent8.cpp](../sims/binary_fiber9_residue_agent8.cpp), exact executed Git blob dc04d6958975a405e8c5641b094f4fdb49952a56, SHA256 9bd1ff5b6e783ca763e263a3f960838a6bb5b302e2c586dd0b7eb911a8ac34e6. Compile with assertions enabled:
    g++ -std=c++17 -O3 -march=native -fopenmp sims/binary_fiber9_residue_agent8.cpp -o fiber9
    OMP_NUM_THREADS=4 ./fiber9 0 9729 116

Requires AVX512F and AVX512VPOPCNTDQ (tested on AMD EPYC), OpenMP, about 600 MB of memory. Each launch verifies field arithmetic, all local weights, exact orbit coverage, the distinct parity codewords, single-residue minimum, 2000 direct scalar-score comparisons, and the known weight-116 word, including an actual unaligned SIMD evaluation. Initialization prints two known-witness HIT lines and resets all counters before the real search; these are not search hits. The following disjoint ranges were actually executed locally with four threads and target 116; each COMPLETE count equals its expected count.

| Block range [lo,hi) | Pairs | Relaxed hits | Exact hits | Best marker |
|---|---:|---:|---:|---:|
| 0,1024 | 21846311347 | 9 | 1 | 116 |
| 1024,2048 | 65250759168 | 2 | 0 | 117 |
| 2048,3072 | 108652368384 | 3 | 0 | 117 |
| 3072,4096 | 152099772909 | 0 | 0 | 117 |
| 4096,5120 | 195596868096 | 13 | 0 | 117 |
| 5120,5888 | 175179957120 | 3 | 0 | 117 |
| 5888,6656 | 199593362304 | 6 | 0 | 117 |
| 6656,7296 | 184976930880 | 0 | 0 | 117 |
| 7296,7872 | 180974697120 | 5 | 0 | 117 |
| 7872,8448 | 194707237536 | 0 | 0 | 117 |
| 8448,8960 | 184601652480 | 0 | 0 | 117 |
| 8960,9344 | 145571815872 | 0 | 0 | 117 |
| 9344,9729 | 151809480963 | 0 | 0 | 117 |
| Total | 1960861214179 | 41 | 1 | 116 |

Total reported wall time 191.973s (13 initializations included). Best marker 117 means no hit <=116, not a witness. The sole real HIT line is:
    HIT weight=116 U=262685 Vpreinv=87201793 c=345762 relaxed=116

The field modulus is z^9+z^4+1 (0x211), primitive element 2. Decode A=(29,1,1), B=(1,332,332), c0=0, a3=a6=337. In the original coefficient order (c0,a1,...,a8) this gives (0,29,336,337,1,336,337,1,1). Its weight was directly checked.

## 5. All minimum words

Since there is exactly one normalized hit, every minimum word lies in its full input-scaling/Frobenius/inversion orbit; no assumption about freeness is needed. The previous witness (0,1,1,29,336,1,29,336,337) is in this orbit, as verified by the explicit coefficient action. It equals
    (1+T(337 x))(1+T(332/x))
by direct expansion; 337*332=29 in K, T(29)=1. Direct evaluation gives 116. The multiplicative scaling orbit has size 511 (a1!=0); scaling preserves z=alpha beta. The three Frobenius conjugates of z=29 are distinct and z belongs to E, hence the Frobenius orbit of z has size 3. Inversion exchanges alpha,beta without changing z. Scaling acts transitively on pairs with the same z, and the product parameterization is injective (two interior coefficients recover alpha and beta). Therefore the orbit size is exactly 3*511=1533. A separate local Python computation enumerated the complete coefficient orbit, size 1533, and verified the normalized witness belongs to it.

Consequences: both trace fibers of every nonscalar degree-nine binary map have size at least 116; the smaller-fiber equality cases are precisely the 1533 minimum words and their complements. Single-residue and parity-only lower bounds improve to 150 and 133. The unrestricted n>=10 problem remains open. The quadratic extension amplification now gives mu(2,18)>=(512-8)*116=58464, beyond the previous bound based on 98. The rank cap and general subfield bounds from the earlier work remain valid.

This is a new complete quantitative case, not an additional original Q3.7 count. Independent mathematical/computational review and external priority are requested.
