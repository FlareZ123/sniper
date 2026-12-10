# Independent review B of A103's one-double exclusion

**Verdict: ACCEPT, conditional on the frozen A44/A8/A29/A60/A17/A9 dependencies.** This is an independent proof and executable replay of the one-double stratum, not a proof of the whole original C10^4 question or an increment to the verified-original count. Reviewed manuscript: [A103](one-double-complete-agent103.md), exact blob `8f1dfe4c2e6e4400e51160b783822db6dbddfeed` at commit `5b0e85b8759d34b52d767e0cc391bd59b6710e39`. The hypotheses and remaining dependencies are the same as in that manuscript. The earlier normalization objection is resolved in [checkpoint 1](one-double-basis-review-agent79.md).

## 1. Analytic reductions and scope

A hypothetical length-38 atom in F2^4 x F5^4 of family B uses the twelve binary types 4,...,15 with odd multiplicities. Choose one singleton y_g in each type; pair the remaining 26 terms within type. The thirteen pair sums a_i have total S=-sum y_g. No nonempty subset of pairs sums to zero, and no subset sums to a forbidden vector -sum_{g in E} y_g for a proper nonempty binary-zero mask E. There are 256 binary-zero masks. The centered odd cubic Q(v)=T(v,v,v)+L(v) takes values 1, -1, 0 at the empty, full, other masks respectively. The cubic comes from the signed subset coefficient function for thirteen differences of the delta polynomial of total degree 16; complementation and oddness remove even degrees. The rank-four conclusion for T is the explicit A44 premise.

The binary kernel has dimension 8, and its dual nonzero weights are 6 and 8. Restricting cubic characters to the kernel groups them into dual cosets. Every triple is a minimum-weight representative, with normalized sum of tensor values 1. This gives G1 (same-row triples), G2 (one from each row, good XOR), G3 (simultaneous translates, sum 2), and G4 (paired entries, complementary coset and third row) as stated by A103. The singleton character is isolated at minimum weight: its coefficient is a nonzero constant independent of position, while replacing its vector with its negative changes the sign of the coefficient. More explicitly, apart from the shared normalization the coefficient is T(y_i,y_i,y_i)/8 + (3/8) sum_{j != i} T(y_i,y_j,y_j) + L(y_i)/2. Hence no singleton label is zero or opposite another; G1 excludes unequal proportional labels within a row. A17 excludes triple/constant rows.

For a double row A=(a,a,b,b), G1 forces a,b independent. Write B=(u0+v0,u0-v0,u1+v1,u1-v1), and C=(s0+w0,s0-w0,s1+w1,s1-w1). The good mean contractions are 1, bad 0; good mixed contractions and all difference-difference contractions with a or b vanish. G4 gives mixed covectors N_B=T(v0,u1,-), O_B=T(u0,v1,-) zero on span(A,C), with the symmetric result for C. I checked the rank and span obstructions: if B spans a plane, v0=t0 u1,v1=t1 u0. Both nonzero contradict the G4 P(u_j)=1, P(v_j)=0 identities; one nonzero makes T(u1,u1,-) annihilate A,C,u1 but have value 1 on u0. Its kernel is spanned by s0,s1,u1, and the difference-difference and mixed-zero conditions force w0=w1=0, a second double. If B has rank three and A lies in its span, take v1=xu0+yu1+zv0. For H_k=T(s_k,-,-), write B_k=H_k(u0,u1), D_k=H_k(u1,u1). The G2/G3/G4 equations give (1+xy)B_k+(y^2-1)D_k=0, and the matrix of B_k,D_k is invertible by its values on the a,b coordinates. Thus xy=-1,y^2=1. The good mixed equations give r a1=x,r b1=0,s b1=x,s a1=0 for the covectors H_0(v1,-),H_1(v1,-), a contradiction. Therefore span(A,B)=span(A,C)=V and the mixed covectors vanish globally.

The exact normalization and sign/exchange cover are independently kernel-checked in checkpoint 1: x+y=0, and when z=0 the good mixed-zero equation forces y=0, hence x=0. The six representatives are (0,0,0),(0,0,1),(0,0,2),(1,4,1),(1,4,2),(2,3,1). A60 excludes two basis rows; the new checkpoint-1 basis-normalized argument excludes zero-relation B with basis C, using 51,360 tensor orbit representatives and no compatible system. With B and C both rank three, if B is zero relation but C has no aligned repeat, interchange them and use a nonzero relation; otherwise C has an aligned repeated pair. These reductions cover all possibilities with exactly one double row.

## 2. Independent contraction census

[ContractionOneDouble79.cpp](../sims/one-double79/ContractionOneDouble79.cpp) (blob `0023741a1d146316c44428c62210d0f439136789`) uses a different elimination and reconstruction from the author's search. For each relation take u0=e0,u1=e1,v0=e2,a=e3, valid since a or b lies outside B. The remaining b ranges over all nonzero field vectors subject to necessary nonproportionality and no-opposite checks. For nonzero relations all four symmetric contraction matrices Z_i=T(C_i,-,-) are variables. For zero relation we take the two aligned-repeat choices, identifying the repeated matrix exactly.

First solve the linear equations G2, G3, and G4 with C singleton plus B mixed covectors. Enumerate the entire affine solution space by base-five digits in a nullspace basis. Injectivity gives rank(Z)=rank(C) and the same linear relations. The basis-C rank/difference constraints follow from its global mixed covectors and G1. For a repeated C group its mean and the other group's nonzero difference annihilate each other, so their contraction matrices must be singular. These are necessary filters, not completeness assumptions.

For fixed A,B, symbolically eliminate the tensor coefficients from G1(A,B), the B mixed zeros, and the 48 G4 equations with A or B singleton. In these equations every C-pair term has the form Z_i(C_j,X) with X already fixed. Carry those terms as symbolic columns; rows with zero tensor coefficient give linear equations for C when Z is fixed. This is done once per A,B. Then impose exact kernel relations, symmetry Z_i C_j=Z_j C_i, the global C mixed zeros and the projected linear equations. Enumerate every C solution, check ranks, no-opposites, within-row proportionality and G1(C). Complete a greedy basis of C to a basis of V. All tensor coefficients involving a C-basis vector are determined by its contraction; rank three leaves just T333, tested at every field value, and rank four leaves none. Check all reconstructed contractions, literal G1--G4, global mixed zeros and injectivity. Finally solve L on all 256 masks. This gives an independent complete search of a necessary relaxation; no original candidate is discarded by a heuristic.

The five nonzero relations have respectively 203264, 113964, 128, 30 and 168 contraction assignments and zero centered systems. The zero-relation repeat cases yield:

| repeat | b range | Z | top systems | centered systems | label tuples |
|---|---|---:|---:|---:|---:|
| 0 | 1:313 | 3667125 | 4720 | 3760 | 1000 |
| 0 | 313:625 | 2709875 | 4720 | 3760 | 1000 |
| 1 | 1:313 | 3760625 | 4720 | 3760 | 1000 |
| 1 | 313:625 | 2708875 | 4720 | 3760 | 1000 |

Thus 12846500 contraction assignments, 18880 top, 15040 centered systems and 4000 distinct normalized label tuples. **Corrected and reconciled:** the initial independent extension erroneously skipped rank-equals-variable-count affine systems after inhomogeneous equations. The corrected guard tests the unique solution, rejecting only all-zero. All nine ranges were rerun, giving the author's exact 18,880 top and 15,040 centered counts; the 4,000 labels and canonical domain digest are unchanged.

## 3. Punctured replacement domains

[PunctureOneDouble79.cpp](../sims/one-double79/PunctureOneDouble79.cpp), blob `e2e0b873838bb66af7baa9fae50c1d91046c5c69`, independently canonicalizes the labels by a greedy basis and its exact inverse. The 64 transformations are the two exchanges B/C, two common shears fixing direction 1, and 16 translations of A,B with C translation their XOR. Their validity follows from the binary linear action preserving the 12 types. The canonical label set has 256 tuples.

For any type in B or C, replace its singleton by any actual term of that type and re-pair the rest. A stays double, and A plus the unchanged other row spans V. By A8/A29, there cannot now be a second double; A17 excludes a triple/constant row, and A44 keeps T injective. Hence the new labels are covered by the same census. The other eleven labels span V and their greedy basis is unchanged. Punctured keys in that basis, over the complete orbit set, therefore cover all actual endpoint values. Applying the inverse basis transformation gives the allowed endpoint set in the original coordinates.

There are exactly 1024 domains of size 1 and 1024 of size 4 (5120 values in total). The full canonical domain file has SHA-256 `2d371d65b1da11ceeeaa6ec61fb9dc12d63a2c7ea12a6e0527aaa1a08375dd55`, exactly the author's digest. This is a stronger comparison than matching the number of cases.

## 4. Independent quartic deletion domains

[PairDomains79.cpp](../sims/one-double79/PairDomains79.cpp), blob `8a923118adeaff89de1acd3abec3c6015bfd5952`, uses symmetric multilinear coefficients instead of monomial finite-difference rows. Removing any one pair a of type g leaves a centered even polynomial P(v)=c+B_2(v,v)+C_4(v,v,v,v) with 46 coefficients. On the original 256 masks,
 P((sum y+a)/2-sum_E y)=1 if E is empty, 0 otherwise.
Indeed the deleted pair cannot occur in a proper zero sum; the full mask also no longer gives a full subset. The 13-column binary code with an additional singleton of type g has dimension nine. For each triple class K avoiding g in every representative, the minimum weight-four class of {g} union J is precisely all {g} union J' with J' in K. The checker verifies this literally for all 116 triple classes, all 12 types, and all 16 lifted dual words, obtaining 61 avoiding classes per g and no lower representatives. The Fourier coefficient of the delta at the empty mask is 1/512; the fourth difference gives 16/512=3 in F5, which is 24 times the quartic contraction. Hence sum_{J in K} C_4(y_g,y_{J_1},y_{J_2},y_{J_3})=2.

Solve these linear equations and the 256 evaluation constraints for every nonzero a not in {S} union F union (S-F), where F is the forbidden set. A types may take any a, while B,C types must be sums of two allowed punctured endpoint values, allowing repetitions. Keep a if any type is consistent. This forgets common tensor, actual multiplicities and joint endpoint consistency, all safe relaxations. The exact results are 5232 allowed pair sums across the 256 cases (100 domains of size 18, 156 of size 22), 18242 even-interpolation passes, 79112 type tests and 10464 allowed pair/type assignments. They match A103 exactly. The independent pair-domain output has SHA-256 `ecef432617f6ca21a509b39de1130374ae024d5b903d4f48a9065913b838d712`.

## 5. Independent 6+7 meet-in-the-middle obstruction

[MeetPairs79.cpp](../sims/one-double79/MeetPairs79.cpp), blob `88ba12f45d04413dd0ad1dcd8381af152e125e64`, replaces the original DFS by a meet-in-the-middle proof, dropping its projective-line cap and suffix reachability constraints entirely. Sort any possible thirteen pair sums and split at six. Every nonempty subset of either half has sum outside {0,S} union F: if a proper subset had sum S, its nonempty complement in the full list would sum to zero. Generate all nondecreasing multisets in each half by incremental exact subset-sum bitsets, checking only these necessary conditions. If B_L contains the left subset sums (including zero), store the left list by total and last index together with banned right sums
  union_{x in B_L}(F-x) union {-x : x in B_L, x != 0}.
A right list is joined only to left lists with the required total S-total(right) and last index <= first index(right). The intersection with its subset sum bitset tests all cross forbidden and nonempty-zero sums. Since the halves already have no nonempty zero, excluding -x only for x != 0 is exact. Every genuine thirteen-pair list passes these tests; conversely a surviving join would be a zero-sum-free list of total S avoiding F. The search finds none.

| depth | left partial lists | right partial lists |
|---|---:|---:|
|0|256|256|
|1|5232|5232|
|2|56568|56568|
|3|411023|411023|
|4|2133755|2133755|
|5|8056725|8056725|
|6|22006643|22006643|
|7|--|41660226|

38139530 order-and-total-compatible joins, **zero terminal survivors**, over all 256 canonical cases. This proves exclusion of even the relaxed pair list, without relying on the original project's extra pruning conditions.

[MeetPairs79.lean](../sims/one-double79/MeetPairs79.lean), blob `7da28d7e967119699ab235c4ae88c622b8aeeb67`, formalizes actual V=(Fin 5)^4 subset sums, nonempty subset sums, complements, exact concatenation and the necessity and sufficiency of the half/cross tests. Six principal declarations were kernel-checked with Lean 4.36.0-rc2; printed axioms are standard only, no sorryAx. The contraction and bitset enumerations themselves remain executable C++, not fully kernel formalized.

## 6. Reproduction

From sims/one-double79 (exact files linked above):

```sh
g++ -O3 -std=c++17 BasisOneDouble79.cpp -o basis79
./basis79 0 51360
g++ -O3 -std=c++17 ContractionOneDouble79.cpp -o contract79
g++ -O3 -std=c++17 PunctureOneDouble79.cpp -o puncture79
g++ -O3 -std=c++17 PairDomains79.cpp -o pairdomains79
g++ -O3 -std=c++17 MeetPairs79.cpp -o meet79
for r in 1 2 3 4 5; do ./contract79 "$r" -1 1 625 > nonzero$r.labels; done
for rep in 0 1; do
  ./contract79 0 "$rep" 1 313 > zero_${rep}_0.labels
  ./contract79 0 "$rep" 313 625 > zero_${rep}_1.labels
done
cat nonzero[1-5].labels zero_[01]_[01].labels | sort -u > all79.labels
./puncture79 all79.labels > domains79.txt
sha256sum domains79.txt
./pairdomains79 domains79.txt > pairdomains79.out
./meet79 pairdomains79.out 0 256
lean OneDoubleNormalization79.lean
lean MeetPairs79.lean
```

All ranges were completed locally. The meet search was split into disjoint ranges 0:64,64:128,128:192,192:256; aggregate counts above. No output of a failed or incomplete run is used.

## 7. Consequence and remaining dependency

Together with the frozen A8/A29 exclusions, no full-span compression can have a double row. If at least two double rows occur but the singleton span is smaller than four, A29 forces their union to span at least three. Not all actual terms can be in that three-space (degree 13 exceeds the top degree 12 of its truncated group algebra). Replace a singleton with an outside actual label and re-pair its type. If the replaced label was in a double row, its duplicate remains, so the prior span is preserved and another double remains. If outside the double rows, their three-dimensional union remains. Either way a full-span compression with a double results, impossible. Finally, restricting T to a singleton span of dimension at most three invokes A9's lower bound three and A17's rank-three classification, which would force all rows double. Therefore every compression has full span and no double/triple/constant row, conditional on the dependencies. Each row's actual fiber-support intersection graph has matching number at most one, and no value belongs to three different supports.

**Subsequent candidate:** [complete zero-double exclusion](zero-double-complete-agent79.md) addresses the remaining stratum, awaiting independent reviews. This review accepts A103's conditional mathematical implication with an independent complete relaxed enumeration, with the corrected intermediate counts now matching. It does not silently promote the prerequisites or declare D(C10^4)=37 solved. No original-problem count change.

Frozen dependencies: A44 `aa93e68f6664d818a1e4845afb4a64b9362b6b66`, A8 `e9e143cfe646db667afb2c19effb588dd40b9b7f`, A29 `7236e6df39e25f6620b43609a0351b700bdc1d0e`, A60 `80d434b46ceb261a4b0131e57735a691852b4c41`, A17 `2f8b510685881b851fd8c67f9e5f30e863d4bc00`, A9 `c1b88076e2d16ca14c8218822454ef6a69c40f64`.
