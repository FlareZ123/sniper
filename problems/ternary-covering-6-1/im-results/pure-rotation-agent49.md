# No covering through 72 words invariant under a pure coordinate 3-cycle

Agent 49, 2026-11-30. Candidate exact computational theorem, independently checkable CNF certificates. Independent review and novelty assessment pending.

Let (g(a,b,c,d,e,f)=(b,c,a,d,e,f)) on (mathbb F_3^6). No (g)-invariant radius-one covering code has at most 72 words.

## Quotient

A first triple has one of eleven cyclic orbit types: (F_a=(a,a,a)) (three types of weight one), (A_{ab}) consisting of the rotations of ((a,a,b)), (a
e b) (six types of weight three), and (D_+,D_-), the two orientations of all-distinct triples (weight three). Each type is a layer of 27 positions (X=mathbb F_3^3), the unchanged last triple. Within a layer the covering neighborhood is the ordinary seven-point closed Hamming ball. Between layers the graph is a direct identity-coordinate lift of the type adjacency graph:

- (F_a) is adjacent to (A_{ab}) for the two (b
e a).
- (A_{ab}) is adjacent to (F_a,A_{ac},A_{ba},D_+,D_-), where (c) is the remaining symbol.
- (D_+) and (D_-) each have all six (A) types as neighbors and are not adjacent to each other.

This follows by changing one coordinate of a representative first triple; the type graph is undirected. With selected masks (C_isubseteq X), covering is exactly
[
N[C_i]cupigcup_{jsim i}C_j=X
]
for each type (i). A cover of size at most 72 can be padded to size exactly 72 using unused weight-one orbits, because there are 81 such orbits. Thus the profile ((f_0,f_1,f_2,a_{01},a_{02},a_{10},a_{12},a_{20},a_{21},d_+,d_-)) has weighted sum 72.

For (k) centers in (H(3,3)), the safe internal coverage bound is (H(0),...,H(4)=0,7,14,21,23), and (H(k)=27) thereafter. The values through four are checked by exhaustive small masks. Enumerate all profiles obeying
[
H(|C_i|)+sum_{jsim i}|C_j|ge27.
]
There are 4,527 labeled profiles, 642 modulo the 12 type-graph automorphisms given by a common alphabet permutation and independent interchange of the two (D) types.

## Twin-layer and paired-layer filters

The two (D) types have identical external neighbors. Put (a=sum |C_A|). Then (N[C_{D_+}]cap N[C_{D_-}]) has size at least (27-a). For center sizes (p,q) and exact intersection size (t=|C_{D_+}cap C_{D_-}|), the following table gives the maximal intersection of the internally covered sets, indexed by (t=0,1,dots,min(p,q)):

| (p,q) | Maxima |
|---|---|
| (2,2) | 10,10,14 |
| (2,3) | 12,12,14 |
| (3,3) | 18,17,17,21 |
| (3,4) | 19,19,19,21 |
| (4,4) | 22,22,21,23,23 |

Compute these by enumerating every second mask and one representative of every first-mask orbit under the 1,296 Hamming automorphisms of (X). The profile's minimum admissible (t) bounds the actual union of the two (D) masks by (p+q-t); for unlisted pairs use the safe bound (p+q). Each (A) layer sees this union rather than two independent sets. Rechecking its volume bound excludes 443 of the 642 profiles.

For each majority symbol (a), consider the pair (A_{ab},A_{ac}) with masks (M,N), and reversal neighbors of sizes (r,t). After accounting for their mutual coverage, the missing sets are (U=X\setminus(N[M]cup N)) and (V=X\setminus(N[N]cup M)), where the operator (N[cdot]) denotes the Hamming-ball union. Each reversal neighbor covers at most its own cardinality, and the remaining common supply is (C_{F_a}cup C_{D_+}cup C_{D_-}), of size at most (s=f_a+p+q-t_D) with the twin-overlap lower bound (t_D). Therefore a necessary bound is
[
max(u,v,u+v-|Ucap V|)le s,quad
u=max(0,|U|-r),quad v=max(0,|V|-t).
]
This follows because sharing a supplied point between both demands can save at most (|Ucap V|) slots. Enumerate the exact triples ((|U|,|V|,|Ucap V|)) over all pair masks modulo the common Hamming automorphisms. Another 142 profiles are impossible, leaving 57.

## Final exact CNFs

For each remaining profile choose a layer of size one, two or three having the fewest internally admissible masks up to the common Hamming automorphisms (ties broken by slack and layer index). Enumerate these masks and fix one in each case. This gives 75 exhaustive cases, using:

- Exact per-layer cardinalities and all 297 quotient covering clauses.
- The upper bound on the (D)-union, and containment when the required intersection reaches the smaller size.
- The necessary bound on the union of the two (D)-deficit sets from the six (A) masks.
- For each majority symbol, the exact mandatory (F_a) centers forced by the two (A)-layer equations once their internal, mutual, reversal and (D)-union coverage is accounted for. If (r) of the (F_a) slots are already mandatory, every remaining uncovered (F_a) point (after those centers and the two (A) neighbors) must fit in the (7(f_a-r)) available internal capacity.
- Pair-union capacity cuts after accounting for mutual supply, with the twin-overlap correction when both (D) layers occur among the external sources.

Every extra cut follows from the covering equations, so every putative code gives a satisfying assignment in at least one of the case CNFs.

**All 75 CNFs are UNSAT by LRAT certificates checked by Lean's sound LRAT checker.** The accepted proofs comprise 12,170,065 LRAT actions and 928,223,329 bytes. One case (profile index 547, case 0) timed out at the initial limit; an extended run returned a checked proof with 1,144,311 actions and no remaining UNKNOWN. This establishes the restricted exclusion, not a fully Lean-formalized original theorem.

## Reproduction

From the problem directory:
```bash
g++ -O3 -std=c++17 sims/rotation0_profiles.cpp -o rotation0_profiles
./rotation0_profiles > rotation0_profiles.txt
python sims/rotation0_pairfilter.py
python sims/rotation0_certificate.py --proof --cut 2 --seconds 600 --jobs 1
```
The second script checks the small Hamming-volume and twin tables as well as reproducing the 57 survivors. The certificate runner uses the previously committed common CNF/cardinality and LRAT utilities. It generates each proof in temporary storage and checks it against its generated CNF. The extended difficult case can be run separately with `--cases 547.0`.

## Consequence

The pure-coordinate-cycle symmetry is excluded through 72 words. Together with the one- and two-shift rotation exclusions, the translation results and the three-shift singleton lemma, this reduces the remaining order-three symmetry problem to the three-shift class with no singleton layer and the simultaneous two-coordinate-3-cycle class. No unrestricted upper or lower bound improves from this restricted theorem.
