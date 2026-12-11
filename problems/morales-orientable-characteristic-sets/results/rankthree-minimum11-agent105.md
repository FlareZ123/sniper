# Exact rank-three minimum eleven, and the complete representation-field spectrum (Agent 105)

**Theorem.** The minimum cardinality of an orientable rank-three matroid which is representable over a finite field but not in characteristic zero is **eleven**. There exists an eleven-element simple orientable rank-three matroid M whose complete representation-field spectrum is exactly the fields of characteristic two with at least eight elements. For a finite field of order 2^m the number of labeled projective-equivalence classes of M-representations is 2^m-2-2[2|m]-3[3|m], where the square brackets denote indicator functions.

The lower bound is the independent [complete n<=10 theorem](rankthree-lower11-agent105.md), including exact census/classification and Lean checks of every universal field and sign obstruction. The upper bound and the field-spectrum/count theorem are proved below. This sharpens the rank-three part of Morales Q5.1; the source asks existence in rank three, not a separate restricted minimum, so no additional original-problem count. Independent review of the new companion result requested.

## 1. Literal matrix and orienting signs

Use GF(8)=F2[T]/(T^3+T+1), with binary coefficient encoding: 1=1, 2=T, 4=T^2. The matrix columns A through K are

```
A=(1,0,0) B=(1,0,1) C=(1,0,4) D=(1,1,0)
E=(1,1,1) F=(1,2,2) G=(1,2,4) H=(1,7,6)
I=(0,1,0) J=(0,1,5) K=(0,0,1).
```

All are distinct projective points, with A,I,K a basis. Exactly 16 of the 165 triples are nonbases:

```
ABC ABK ACK ADI AEF AHJ BCK BDH BEI CEJ CFH CGI DEK DGJ FGK IJK
```

The following signs are in lexicographic sorted-triple order; extend by alternation, with repeated entries zero.

```
0+++++++0+++++++0++-+0++0-+-++-+-++++++-0+++++++++++0+--0+++---0++-++++++++++++++--+-+---+-+0-+0++--0--++-------++0-+++++-0++++----+-+++--+-++------0++----++-------0
```

The [standalone checker](../sims/witness11_105.py), exact blob `6553680be27299b9b8500430dd09f3eaebe64857`, checks field operations, all 1,331 ordered support equalities and all 161,051 ordered three-term Grassmann–Plücker sign relations, including repetitions, with 149 bases and 16 nonbases. A nonzero alternating sign function with matroid basis support satisfying these three-term relations is a chirotope. The matrix establishes the required matroid basis support, and the sign assignment establishes orientability.

## 2. Arbitrary-field obstruction and normalization

Let L be any field representing the same labeled matroid. Since A,I,K form a basis, normalize them to the three coordinate points by a row basis change and column scaling. The incidences ABK and ADI, and simplicity, permit scaling the third and second coordinates respectively (restoring the coordinate columns) to make B=(1,0,1), D=(1,1,0). All of A through H are off IK, hence their first coordinates may be normalized to one. The incidences BEI and DEK force E=(1,1,1). ACK gives C=(1,0,c), c not 0 or 1. AEF gives F=(1,f,f). CGI and FGK give G=(1,f,c). IJK and simplicity give J=(0,1,j). Write H=(1,h,k), where h is nonzero (AHK is a basis).

The five additional nonbasis determinants CEJ, DGJ, AHJ, BDH and CFH respectively give

```
j=1-c,
(f-1)j=c,
k=jh,
h+k=1,
f(k-c)-h(f-c)=0.
```

Thus (1-c)f=1 and (2-c)h=1. The last identity, using j=1-c and k=jh, gives c(h(1-f)-f)=0. Since c is nonzero, h(1-f)=f. Since 1-f=-cf and f is nonzero, ch=-1. Subtracting from (2-c)h=1 now gives 2h=0. As h is nonzero, 1+1=0: every representing field has characteristic two. No division by 2, field-size restriction, or finite-field heuristic is used.

This also determines all normalized entries from c: j=1+c, f=1/(1+c), h=1/c, k=(1+c)/c.

## 3. Exact spectrum and representation count

In characteristic two, scale F and G by 1+c and H by c. Then every normalized representation has columns

```
(1,0,0), (1,0,1), (1,0,c), (1,1,0), (1,1,1),
(1+c,1,1), (1+c,1,c(1+c)), (c,1,1+c),
(0,1,0), (0,1,1+c), (0,0,1).
```

Define Q=c^2+c+1 and P=c^3+c^2+1. The 165 determinant factorizations over F2[c] have the following exact multiplicities:

| factorization | multiplicity |
|---|---:|
|0|16|
|1|49|
|c|26|
|c(c+1)|6|
|c+1|30|
|Q|10|
|(c+1)^2|10|
|c^2|10|
|cQ|2|
|c^2(c+1)|1|
|P|1|
|(c+1)Q|3|
|c(c+1)^2|1|

The zero determinants are precisely the listed nonbases. Necessity of all four nonvanishing factors follows individually from ACD, ADH, AEG and EGH; sufficiency follows from the entire table. Hence the scaled matrix has exactly M's support if and only if

```
c(c+1)(c^2+c+1)(c^3+c^2+1) != 0.
```

The product has degree seven. Every field of characteristic two with more than seven elements contains an admissible c. F2 and F4 contain none (all elements are 0,1 or roots of Q); these are the only smaller characteristic-two fields. This proves the claimed exact spectrum. In GF(8) the explicit c=4 is admissible.

Both Q and P are irreducible over F2, by the absence of roots. Their roots are disjoint, and distinct from 0,1. Over GF(2^m), Q has two roots exactly for 2|m and P has three roots exactly for 3|m. Thus the number of admissible c is 2^m-2-2[2|m]-3[3|m]. The normalization is unique: any equivalence fixing the labeled coordinate points A,I,K is diagonal up to column scalings; preserving B,D then forces its three diagonal entries equal. Consequently c is a complete invariant of labeled projective equivalence, where row GL3 and nonzero column scalings are allowed, but relabeling and field automorphisms are not. This proves the count.

## 4. Formal certificate and exact reproducibility

[Lean source](../sims/RankThree11Agent105.lean.gz), compressed Git blob `f94f5ee2a1a800b5bde57a675e7cb16cc9b08d10` (uncompressed SHA-256 5f6689e26d414e348fc1720588ebe10728cee8649572bc898fc8dae29542ad4a), checked in Lean 4.36.0-rc2 with no Mathlib. The theorem arbitrary_field_obstruction starts with the five **literal normalized-column determinants**, proves characteristic two and the parameter identities. The theorem canonical_support_iff uses 165 separate literal determinant identities to prove exact support iff c, c+1, Q and P are nonzero, over every field of characteristic two. The finite support8 theorem checks the explicit GF(8) representation and signs. Eleven gp_i theorems check every sorted distinct GP relation (2,310), with the checker also verifying all ordered cases. All 14 reported theorem axiom sets are exactly propext, Classical.choice, Quot.sound. No sorry or native_decide.

Replay:
```sh
python witness11_105.py
gzip -dc RankThree11Agent105.lean.gz > RankThree11Agent105.lean
lean RankThree11Agent105.lean
```

The reduction from arbitrary projective representations to the normalized columns, the three-term chirotope criterion and finite-field root count are elementary mathematical steps above, not claimed to be fully formalized. The complete lower bound remains an exact enumerative theorem with formal certificates for the excluding cases, rather than a fully formalized matroid library theorem.

Discovery used a deterministic mutation search on GF(8) realizations: from twelve-point witness deletions, replace one point by another projective point, screen exact characteristic-zero feasibility, and solve the chirotope XOR/GP sign constraints. The literal matrix, elementary obstruction and support iff proof replace every heuristic search step. The aborted all-n=11 census is neither required nor used to prove the exact minimum.

**Status:** exact companion theorem, author-level; review requested. Original Q5.1 retains its separate exact proof revision and its two-nonauthor/priority gate.
