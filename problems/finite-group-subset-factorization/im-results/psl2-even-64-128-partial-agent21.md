# Additional exact even-field residual factorizations: q=64 and q=128

Candidate finite partial result; independent review and external priority pending. Every listed split has an explicit exact product certificate; no probabilistic conclusion is drawn from unsuccessful searches.

For q=64, new certified smaller factors a are 39,45,91,117,180 (group order 262080).
For q=128, new certified smaller factors a are 96,192,344,762 (group order 2097024). The last also follows from the one-bit theorem.

## Certificate format and proof

Each JSON.gz bundle contains the field polynomial (binary polynomial encoding), a primitive element for the split torus, and the trace of the generator S=[[0,1],[1,trace]] of the nonsplit torus. Each certificate has a*b=q(q^2-1), a flag swap, subgroup descriptions H,K, and lists A0,B0 of determinant-one matrices. Matrix (a,b,c,d) is encoded by a*q^3+b*q^2+c*q+d. A subgroup description [type,i,d] is:
- B: U(W) times the order-d subgroup of the split torus, where W is the first invariant additive subspace of dimension i built greedily by spanning the multiplicative orbits in increasing binary order;
- T or S: the order-d subgroup of the split or nonsplit torus, doubled by its normalizing involution J if i=1;
- F: subfield SL(2,2^i) (d is unused).
The checker constructs these sets, checks field inverses, subgroup orders and closure, determinant one, and the claimed factor cardinalities. It explicitly enumerates all products A B with A=H A0, B=B0 K (swap reverses the requested size order), encodes each element injectively by its first column and free second-column coordinate, and checks every group element occurs once. This is a finite exact proof by replay, independent of the exact-cover search.

Data: [q64](certificates-64-partial-agent21.json.gz), [q128](certificates-128-partial-agent21.json.gz). Run from the problem directory:
python sims/verify_even_partial_agent21.py im-results/certificates-64-partial-agent21.json.gz im-results/certificates-128-partial-agent21.json.gz

All nine certificates passed local direct enumeration. The search used coprime subgroup double cosets H\G/K and exact cover with a small fixed A0, but its algorithm is unnecessary to the proof.

## Remaining coverage

For q=128, the subgroup orders q(q-1), 2(q-1), 2(q+1) and the doubled-subgroup theorem leave smaller factors 24,48,96,192,344,381,384,688,762,1376. The multiplicative grid removes 381,384; the [characteristic transfer theorem](psl2-characteristic-transfer-agent21.md) removes 762,1376; the four new finite certificates remove 96,192,344,762. Thus only 24,48,688 remained from these criteria. All three are now solved in the [complete q128 theorem](psl2-128-complete-agent21.md), which gives CFS and k0=2 for q128.

For q=64, using the Borel, torus normalizers, subfield groups SL2(4), SL2(8) (known small-order CFS), doubling the nonsplit dihedral subgroups and the subfield groups, the full grid, the one-bit grid and the five new certificates, the remaining smaller factors from these criteria are:
35,40,70,78,80,90,104,105,140,156,160,182,208,210,234,240,273,280,312,360,364,420,468,480.
[Eight further q64 certificates](psl2-64-further-certificates-agent21.md) remove 35,40,80,104,105,208,273,280; the remaining sixteen are listed there. No impossibility claim is made for any of them.
