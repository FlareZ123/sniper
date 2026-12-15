# Rank-five Davenport: parity support and position-preserving transfer (Agent49)

2026-12-15. **Author-level partial result, not a complete solution.** Issue [#5799](https://github.com/FlareZ123/sniper/issues/5799). The precise question is whether every indexed sequence of length 26 in (Z/6Z)^5, allowing repetitions, contains a nonempty zero-sum subsequence.

## Bounds and source status

Five copies of each standard coordinate basis vector give a zero-sum-free sequence of length 25, hence D>=26. Write G=F2^5 x F3^5 via CRT. For a sequence of n terms, let C be the kernel of its binary column matrix and D=C^perp be the binary row code. The function
    f(z)=prod_{j=1}^5 (1-(sum_i y_{ij} z_i)^2)
on binary inputs is a polynomial over F3 of squarefree degree <=10. It is the indicator of ternary sum zero. Restricted to C, if the sequence is zero-sum-free this is delta_empty. The characters (-1)^(w.z) on C are indexed by cosets w+D; the squarefree polynomial degree bound implies a zero Fourier coefficient for every coset of minimum weight >10, whereas delta_empty has every coefficient nonzero (2 is invertible). Graham--Sloane, *On the covering radius of codes* (1985), Theorem 22, gives the smallest possible covering radius t[n,5]=floor((n-5)/2) in the relevant range n=27. Lower row ranks can be extended to rank five, which only decreases covering radius. Thus D<=27. See DOI 10.1109/TIT.1985.1057039 and https://mathweb.ucsd.edu/~ronspubs/85_01_covering_radius.pdf. The exact value is therefore 26 or 27, not yet decided.

Girard, *An asymptotic formula for the Davenport constant*, J. Ec. polytech. Math. 5 (2018), 605--623, Conjecture 1, states the general homocyclic formula. The recent Gao et al. preprint arXiv:2611.24775v5 (2026-12-03) disproves the unrestricted formula at sufficiently high rank; its abstract does not settle rank five at exponent six. A scoped search on 2026-12-15 for exact rank-five exponent-six values did not identify a resolution. This is a preliminary source screen, not an exhaustive priority decision. The separate rank-four result is recorded in ../davenport-c6-rank4/README.md.

## Exact binary reduction

Assume a zero-sum-free sequence of length 26 exists. Append its negative total to obtain a minimal zero-sum atom M of length 27. For every binary type g let m_g be its multiplicity. Let O={g:m_g odd}, k=#O, p=(27-k)/2. Then k is odd and xor(O)=0. Pair within every type, leaving one singleton per type of O. The compressed sequence of p zero-binary pair sums a_i and k singletons (g,y_g) is minimal, since every selected compressed block represents disjoint original positions. The pair sums are zero-sum-free.

For a_i in V=F3^5, let q(t) be the coefficient of X^t in prod_i(1-X^a_i) in F3[V]. The delta polynomial on V has total degree 10; each finite difference lowers degree by at least one, so deg q<=10-p. If p>10, the product vanishes, contradicting q(0)=1. Thus k>=7. Let C_O be the kernel of the distinct binary columns in O and let D_O=C_O^perp. On C_O,
    q(-sum_{g in E} y_g)=delta_empty(E)+(-1)^p delta_full(E).
The coefficient at a character indexed by w+D_O is (1+(-1)^(p+wt(w)))/#C_O. Every row codeword has even weight because xor(O)=0. A contradiction follows if wt(w)=p mod 2 and its coset has minimum weight >10-p. Equivalently, if w satisfies that parity and max_a (k-2 wt(w xor R_a))<=3, where R_a={g in O:a.g=1}. Indeed 27-2(p+min_dist)=max_a(k-2wt(...)), and p+min_dist is even. This is the parity-refined covering test for minimal atoms, not the ordinary covering-radius test on a length-26 zero-free sequence.

For a direct proof on the actual 27 columns, use the same zero detector as above: on the full binary kernel the detector is delta_empty+delta_full, whose Fourier coefficients are nonzero at every even character and zero at odd characters. Any even character of coset minimum weight >=12 is impossible. A balanced sign choice on each paired type (one positive, one negative) adds exactly one to every row distance. This recovers the compressed test.

A further necessary condition concerns one actual pair at binary type g. Make that pair unbalanced (both signs equal) and all remaining pairs balanced. Choose singleton w of parity opposite p. Then the singleton Walsh scores W_a=k-2wt(w xor R_a) are all 1 modulo 4. A single unbalanced pair contributes +/-2(-1)^(a.g) to W_a. If max W<=5 and (-1)^(a.g) is constant across the rows with W_a=5, choose its sign to decrease these rows by 2. All other rows are <=1 and stay <=3. If there are no rows of score 5 either sign works. The resulting word has even weight and distance >=12, impossible. Therefore g cannot have a pair if such a witness exists. This condition includes types in O and outside O and retains actual multiplicities. It is necessary, not sufficient for a surviving multiset.

## Complete finite support classification

The accompanying C++ program enumerates all 2^26 XOR-zero subsets of the 31 nonzero vectors: choose arbitrary memberships of the 26 nonbasis vectors, then uniquely determine membership of the five basis vectors. Include the zero vector exactly when necessary for odd size. The cyclic permutation of the five coordinates and the transvection adding coordinate 1 to coordinate 0 generate GL(5,2): conjugation gives cyclic adjacent elementary transvections, and commutators along directed paths yield all elementary transvections. Their BFS orbits preserve size and xor. The visited bitset covers exactly 67,108,864 nonzero masks; canonical representative is the least integer mask. For each representative, select a column basis of O. Every sign mask can be shifted by a row word to vanish on those positions (preserving parity and the multiset of Walsh scores), so enumeration of submasks of O minus that basis covers every sign class. One-pair forbidden types are obtained by intersecting the sets of g satisfying a.g=h.g for every W_a=5 row relative to a first such row h, then taking the union over all opposite-parity signs.

Local exact run of the same algorithm (CI version adds generator assertions) produced 176 total orbits, including the empty nonzero support orbit, and 36 residual orbits. Counts by k:
| k | all labelled supports | all orbits | residual supports | residual orbits |
|---:|---:|---:|---:|---:|
|1|1|1|0|0|
|3|155|1|0|0|
|5|6293|2|0|0|
|7|105183|5|0|0|
|9|876525|9|29760|1|
|11|4032015|16|213528|2|
|13|10855425|24|1753360|5|
|15|17678835|30|3789936|6|
|17|17678835|30|4583040|6|
|19|10855425|24|3282125|7|
|21|4032015|16|1160888|5|
|23|876525|9|221340|2|
|25|105183|5|8680|1|
|27|6293|2|1085|1|
|29|155|1|0|0|
|31|1|1|0|0|

k>27 is impossible by length; k<7 is excluded by the augmentation ideal argument. The 36 surviving representatives (hex masks, bit g denotes binary type g) and one-pair-forbidden masks:
```
O          forbidden
000355a8   0000aa55
00035ff8   0000a005
000f1770   0000000f
000f33c2   fff0cc3f
000f3ff2   0000c00f
000f77e0   00000001
00173f7c   00000003
00173f8c   00000003
00177e0e   18000081
0017ff16   00000069
0017ff80   00000001
003f3ffe   03000003
003f5f34   00000003
003f5ff8   00000001
003fff02   00000001
003fff58   000000a5
00ffff0e   0000000f
011f2ffc   00000001
011f37d8   00000001
011f67ee   00000001
011f7ff6   00000009
011fe3fc   00000003
011feff0   0000000f
017f7f3c   00000001
017fbf56   02000001
017fbffc   00000003
033f5ff4   00000003
035f77bc   00000001
035ff6fe   00000001
035ffff8   00000001
03ffff3e   00000001
03ffff58   00000001
077f7ff6   00000009
077feff0   00000001
0ffffffe   00000000
17ffffbc   00000001
```
Every survivor spans F2^5 and excludes zero from O. For p>0 every forbidden mask contains zero; for p=0 no pairs exist. **Consequently every hypothetical atom of length 27 has full binary rank and no binary-zero original position.** This is stronger than the interval bound and applies to arbitrary repetitions. It is a computer-assisted partial theorem awaiting independent review. Compile with g++ -O3 -std=c++17 and run [binary_support49.cpp](../sims/binary_support49.cpp). CI push [79d0e1d](https://github.com/FlareZ123/sniper/commit/79d0e1d20b12bd21841080b1729d5c7c63db2c1b), matched [run 49450929385](https://github.com/FlareZ123/sniper/actions/runs/49450929385) queued at checkpoint; no remote test conclusion claimed.

## Position-preserving rank-free puncture transfer

For fixed compressed singleton labels, total pair sum S=-sum_g y_g and d=10-p. Complementation gives q(S-t)=(-1)^p q(t). Since p and d have equal parity, a centered polynomial q(S/2+v) has only monomials of total degree congruent to p mod 2, using the unique reduced polynomial representation with each exponent <=2. Translation preserves reducedness and degree (each coordinate exponent <=2). This remains valid even when d>=3; no polarization or division by a factorial divisible by 3 is permitted.

Fix g in O, and put U=sum_{h!=g} y_h. Any actual replacement z at type g can become the singleton by re-pairing the other positions, retaining all original positions. It is therefore necessary that there exist a reduced polynomial q_z of degree <=d with
    q_z(-sum_{h in E} y_h)=delta_empty(E)
for all E in C_O omitting g, and
    q_z((-U-z)/2+v)=(-1)^p q_z((-U-z)/2-v).
For every candidate z in F3^5 these are affine-linear equations in the reduced monomial coefficients, including the shift condition. This is an exact characterization of the centered moment relaxation: complementing any omitted-mask E gives the required value on its complement containing g. This transfers A48's rank-independent puncture argument from exponent 10, with the correct reduced polynomial ring in characteristic 3. It does not impose that alternative compressions have a particular rank, and it does not assert that every interpolation solution arises from actual pair sums.

For even-only types, or to exploit actual split endpoints, delete a compressed pair a=x+x' at binary type g. For the other p-1 pairs, q_a has degree <=d+1, parity p-1 about (S-a)/2. On C_O, q_a(-sum_E y)=delta_empty, since the selected positions omit the removed pair. On the affine binary coset C_g={E:xor(E)=g}, q_a(-x-sum_E y)=q_a(-x'-sum_E y)=0: adding either endpoint gives a proper original subset (the other endpoint is absent). These are again linear interpolation constraints for fixed endpoint values. They are position-preserving, even if a type has no singleton. Pair sums and endpoint compatibility still have to be solved.

A limitation: pure binary compression of additional disjoint zero-binary blocks cannot strengthen the binary parity test. If b such blocks are removed from the singleton support, a distant sign mask on the remaining columns of parity p+b extends by an odd sign choice on each block; every binary rowword restricts to an even word on each block, so the distance increases by at least b. Thus a contradiction from that compressed parity test would already follow from the original full 27-column parity test (balanced choices on existing pairs). A genuine improvement must exploit the ternary labels or the actual endpoint constraints, not just more abstract zero-block contractions.

## Remaining mathematical problem

Eliminate every one of the 36 binary support classes using ternary label constraints, or construct an actual length-27 atom. The smallest class k=9 has nine pair sums and a linear coefficient polynomial; its seven core labels lie in a common affine hyperplane in every compression, with the sum of its two exterior singleton labels behaving as an eighth virtual affine label. The k=27 case has no pair sums, so any argument assuming a nontrivial pair is insufficient. Neither the finite binary classification nor the rank-free interpolation transfer settles the original question.
