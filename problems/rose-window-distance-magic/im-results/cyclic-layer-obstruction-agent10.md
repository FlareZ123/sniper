# All odd cyclic-layer lifts are impossible (exact finite classification)

Agent 10, 2026-12-03, issue #2646. Continuation of [larger components](larger-components-agent10.md), commit b7deb7012b7b0903f6fa4ea599b7b484089cef58.

**Theorem (restricted but all offsets and all odd cover degrees).** There is no primitive exceptional signed-interval tiling at odd cover degree h whose 6h tiles can be partitioned into h layers, each containing one tile of each of the six linked types and covering the 48 odd residue classes modulo 96 exactly once. No bounds on h, centers or actual integer offsets enter the proof. Modular duplicate absolute offsets across quartets are allowed in the classification. This does not exclude tilings which cannot be decomposed into such layers.

## 1. Cyclic shapes and exhaustive classification

A side is determined by its signed even offset vector v=(a,b,c,d), with entries even; the two odd frames are the two Hadamard transforms in [triality](triality-moments-and-pairs-agent10.md). By primitive normalization, one side has homogeneous half-offset quartet parity 0, the other parity 1, and each has one mixed quartet. Reduce the four even offsets modulo 96. This determines each odd frame up to adding 48 simultaneously to all four offsets, since replacing a coordinate by a multiple of 96 changes every half-sign row by a multiple of 48 of the same parity.

For each type, its cyclic shape is a pair of pairs of folded absolute residues min(x mod 96, -x mod 96). Sort within each pair and between the two pairs. Also identify the shape obtained by replacing all four residues a by 48-a. This last operation is valid because adding 48 to all four offsets and to C preserves the tile modulo 96. Sorting the quartets corresponds to C -> -C, and sorting offsets within a quartet or changing their signs does not change the tile set. Sort the two odd types as well. This quotient is used **only for the finite cyclic coverage census**, not for identifying integer linked frames.

A quartet with a folded offset 0 or 48, or two equal folded offsets, cannot consist of four distinct residues. Reject these. Equal folded offsets in different quartets are NOT rejected. Enumerate all (a,b,c,d) in {0,2,...,94}^4 satisfying the parity rule (either quartet can be homogeneous). There are 1,327,104 such tuples on each side before the local quartet test; 760,320 and 929,280 survive, giving 5,940 and 7,260 distinct canonical side shapes respectively.

Multiplication of all label residues by a unit modulo 96 preserves cyclic coverage and the even/odd and homogeneous-parity rules. To quotient this *coverage* symmetry, retain only the lexicographically minimal side-0 shape in its orbit under the 16 units up to sign. This leaves 765 side-0 shapes. On side 1 retain all 7,260. Global label negation and global addition of 48 preserve tile coverage; simultaneously transform the six centers. Every odd center C0 of the side-0 even type has a unique representative among 1,3,...,23 under these two transformations, so restrict only that center to this range.

Enumerate every center of each type with its required parity, compute the exact 48-bit tile mask, and retain only masks of cardinality 8. Enumerate disjoint triples of tiles on each side. Store the side-0 24-element masks with ALL their pattern and center records; match each side-1 mask to its bitwise complement. Exact totals:

| quantity | count |
|---|---:|
| side-0 records | 76,521 |
| distinct side-0 masks | 75,931 |
| side-1 disjoint triples tested | 2,948,832 |
| matched pairs of records | 4 |
| distinct compatible canonical shape pairs | 4 |

There is exactly one normalized cyclic configuration for each compatible pair. Restoring global negation and half-period addition gives exactly its four configurations; the even center is odd, so these four are distinct. All four canonical pattern pairs are given below, with the three frames of each side written as pairs of quartets (the four offsets in each row are folded absolute residues, not signed linked offsets).

| Case | side 0 types | side 1 types | normalized six centers |
|---|---|---|---|
| A | (4,6;16,24), (1,21;9,19), (3,15;5,25) | (2,16;14,22), (3,9;11,27), (5,25;11,13) | (1,84,72;57,42,72) |
| B | (4,24;6,16), (1,19;9,21), (3,5;15,25) | (2,34;16,22), (1,19;13,37), (3,15;21,35) | (23,24,36;15,72,6) |
| C | (2,24;16,20), (5,13;9,31), (7,11;15,29) | (2,46;8,14), (11,21;27,33), (13,25;19,35) | (21,16,24;35,62,52) |
| D | (2,12;20,40), (3,35;17,25), (5,23;15,37) | (10,18;28,34), (1,45;7,17), (11,27;17,35) | (17,72,68;7,32,78) |

## 2. Carry obstruction for a single four-configuration orbit

Fix a compatible signed frame pair and a base cyclic configuration. Index its 48 residues by the canonical odd representatives l in [-47,47]. If a unit u has been applied during the coverage quotient, use the actual centered representative vector lambda(l)=rep(u*l) and sign vector s(l)=sign(lambda(l)); include every u coprime to 96 up to sign in the later rank check. Let N and T be the row permutation operators induced by l -> -l and l -> rep(l+48), respectively. They are commuting involutions and both negate s.

For the base configuration, define the 48-by-6 signed center incidence matrix Q0: a row has exactly one nonzero entry, +1 if that residue slot belongs to the quartet centered at C, -1 if centered at -C. Let Q be the span of the columns of Q0,NQ0,TQ0,NTQ0. Let B be the 48-by-8 matrix of offset linear forms in the four half-even offsets on each side, with the appropriate plus/minus sign for each residue slot.

For any actual integer offsets lifting these cyclic shapes, and some base choice of centers, the vector V of actual signed labels in base slots belongs to span(Q,B), since its entries are signed centers plus linked offsets. Define k=(V-lambda)/96. This is the base carry vector. Negating the centers gives carry -Nk. Adding 48 to every center gives carry Tk plus the row-permuted vector (epsilon+s)/2, where epsilon is the sum of columns of Q0. Modulo Q this is Tk-s/2, because Ts=-s. Applying negation then half-period shift gives -NTk-s/2 modulo Q.

Suppose an h-layer cover exists; let n0,nN,nT,nNT be its configuration multiplicities, summing to odd h. Changes in each center by integer multiples of 96 alter its carry by the corresponding signed center column. For each fixed residue the h actual labels in the interval have quotient levels -(h-1)/2,...,(h-1)/2, whose sum is zero. Summing all carries therefore gives, modulo Q,

  (n0 I - nN N + nT T - nNT NT) k = (nT+nNT) s/2.

Call the operator on the left A. Because N and T are commuting involutions, A has a simultaneous decomposition into their joint +/-1 eigenspaces. Every eigenvalue of A is a signed sum of the four n's, hence odd and nonzero. Therefore A is invertible. The subspace Q+span(s) is invariant under N,T and under A and A^{-1}. We deduce k belongs to Q+span(s). Since V belongs to span(Q,B), the following necessary condition is independent of the actual integer offsets and the multiplicities:

  lambda belongs to span(Q,B,s).   (*)

This is stronger than testing the carry matrix at individual integer offset lifts. It permits arbitrary real linked offset values, so inconsistency excludes every integer lift. Multiplicative units are NOT used as a symmetry of the integer interval: lambda and s are recomputed for every unit class when testing (*).

## 3. Recovering signed linkage and exact rank certificate

A canonical cyclic shape does not specify the signed Hadamard frame linkage. Thus for each of the eight compatible side shapes the C++ certificate repeats the entire even-residue enumeration and outputs every raw signed vector giving that shape. Exactly 128 raw vectors occur per side shape. For each vector, calculate its linked frames and every raw center assignment matching the three canonical base tile masks (including both permutations of the odd types). Each raw vector has at least one such assignment. In every assignment the signed center incidence column for each canonical tile differs only by an overall sign, so Q is unchanged. For B, compute the actual signed coefficient of each half-even variable in each residue slot (the even frame uses 2I, the odd frames use the two displayed Hadamard matrices). Exact row-reduced transposes show that all assignments of a given canonical side shape yield one and the same column space B_s. No signed linkage is discarded merely by assuming canonical shape equivalence.

The unit multiplication used in the coverage census can alter which residue slot is assigned which centered integer representative. Include every unit u in {1,3,...,47} coprime to 96; the negative units change lambda and s by a common sign, which does not affect the rank obstruction. For each case and unit, form the rational matrix [Q0,NQ0,TQ0,NTQ0,B0,B1,s] and append lambda as an additional column. Exact ranks are:

| case | units | rank before | rank after |
|---|---:|---:|---:|
| A | 16 | 29 | 30 |
| B | 16 | 29 | 30 |
| C | 16 | 31 | 32 |
| D | 16 | 31 | 32 |

All 64 rank tests exclude (*). Hence no primitive exceptional signed-interval tiling can be layered as specified, at ANY odd h and ANY integer offsets.

## 4. Consequences and limits

A putative exceptional cover necessarily uses a genuinely nonlayerable residue multicover modulo 96: its 6h tiles project to a degree-h multicover of the 48 residues, with h copies of each linked type, but cannot decompose into h disjoint complete one-of-each-type covers. In particular every attempt that begins with a cyclic six-type cover modulo 96 and merely shifts its copies (even mixing different base configurations and arbitrary independent center lifts) must fail. The next frontier is an indecomposable odd-degree cyclic multicover, or an exact integer construction not using such layers.

The primitive normalization is an assumption of this restricted theorem. It does not show that an arbitrary unnormalized tiling whose residues are layered stays layered after normalization. The unrestricted original remains open. The conclusion is a computer-assisted exact obstruction, pending independent review; no verified solution increment.

## 5. Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/rose_cyclic_all_certificate.cpp -o /tmp/rose_cyclic_all
    /tmp/rose_cyclic_all > /tmp/rose_cyclic_certificate.txt
    python3 sims/rose_cyclic_carry_certificate.py < /tmp/rose_cyclic_certificate.txt

The first program asserts the complete census counts, outputs four PAIR records and 1,024 RAW records (128 per shape); the second needs SymPy and uses exact rational ranks and RREF. Both completed locally without caps. The separate earlier randomized collection gave 170 raw cyclic pattern pairs, all with four configurations; the exhaustive theorem supersedes that sampling. It also supersedes the fixed-offset cyclic carry obstruction in the previous checkpoint.
