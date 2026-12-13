# Agent 96: exact rooted SAT exclusion of the two-outside-defect cases

Date: 2026-12-13. Author-level mathematical/computational partial result, independent review pending. This uses the prior [maximum-center](max-center-agent22.md), [spectral parity](parity-spectral-agent22.md), and [24-allocation and marked-distance](walsh-radial-orbit-agent4.md) reductions as hypotheses, rather than re-proving them.

**Theorem conditional on those reductions.** None of the eight surviving size-62 allocations with outside excess tau=2 is possible. Hence every surviving size-62 covering has tau>=4. The 24 allocations reduce to 16, namely 10,22,34,82,106,122,135,147,150,159,162,188,192,197,199,207. All ten former histograms still have at least one surviving allocation. This does not yet exclude cardinality 62 or 63.

## Exact reduction

Append the parity coordinate to binary length-eight words. Selected words become even vectors in F_2^9, and antipodally matching the odd demand vertices to the even vertices yields the folded 9-cube G: vertices F_2^9/<111111111>, represented by the unique masks of weight <=4. Each generator toggles one of the nine coordinates. The adjacency is simple, symmetric and 9-regular. For indicator f of the selected set, let z=Gf-2. The covering conditions are f binary, sum f=62, z>=0. A22's pointwise cap gives z<=4, with z<=3 outside the selected set. Write H=z mod 2. Because G^2=9I+2D_2, GH=f mod 2.

For each allocation, n_j counts all vertices of excess j, o_j counts those outside the selected set. In all eight cases o=(2,0,0,0), and n_4>0. Choose a vertex with z=4 (it is selected), translate it to 0 and permute the nine coordinates so exactly the first six singleton neighbors are selected. For selected radial counts m_d, d=0,...,4, m_0=1,m_1=6,m_2+m_3+m_4=55. The nonnegative excess sums in layers 1,2,3,4 are respectively
```
2m_2-9, 3m_3-24, 3m_2-4m_3+52, m_3-5m_2+23.
```
The layer-1 bound gives m_2>=5, while the last two bounds imply 5m_2-23 <= m_3 <= (3m_2+52)/4, so 17m_2<=144 and m_2<=8. Thus four cases exhaust the selected root normalization. The formulas use the intersection numbers d and 9-d between adjacent shells, with the five outward neighbors of a layer-4 vertex staying in layer 4 after folding.

The following CNF contains an extension of every such hypothetical covering:

1. Binary variables F for the 256 vertices; exact count 62.
2. For each vertex, totalize the nine neighbor indicators, force count in [2,6], and define four threshold variables Z_j meaning z>=j (j=1,...,4). Force Z_4 false when F=0. Define O_j=not F and Z_j and H=XOR_j Z_j. Global exact threshold counts are sum_{k>=j} n_k and sum_{k>=j} o_k.
3. Enforce the root and radial branch, the parity equation GH=f mod 2, the A22 even-coordinate counts 29..33, and the A4 remaining pair distances for the two outside defects.
4. Sort singleton excesses in descending order separately within the six selected and three unselected singleton groups. Among all coordinate permutations satisfying this sorted condition choose lexicographically minimal F (using numerical order of the representative masks). Every equal-excess transposition within either group preserves the sort; hence conditional lex-leader clauses for all such transpositions are necessary for the chosen representative. No other transpositions are imposed.

The CNF uses a balanced truncated unary totalizer. A merge of child threshold sequences a,b uses true index 0 and false sentinel after the last stored index. It imposes a_i AND b_j => r_{i+j} for 0<i+j<=cap and r_{i+j+1} => a_{i+1} OR b_{j+1} when i+j<cap, plus monotonicity. If actual child counts are u,v, the forward implication yields each true threshold at most min(cap,u+v), choosing i+j equal to that threshold with i<=u,j<=v. If k>u+v and k<=cap, the backward clause at i=u,j=v forces r_{u+v+1}=false and monotonicity forces r_k=false. Truncation does not affect the backward case because u+v<cap. Hence induction proves exact threshold semantics. The AND and XOR clauses are direct truth-table equivalences. The lex-leader implementation tracks equality of all preceding entries via AND/XOR gates. Every clause is either an exact definitional extension or a necessary condition justified above.

All eight allocations are in A4's exact table; their allowed outside distances are:
```
 ID    n1 n2 n3 n4     allowed folded distances
  6    13  5  5  2     3,4
 18    16  2  6  2     3,4
 30    18  2  4  3     3
101    17  1  5  3     2,3,4
117    19  1  3  4     3,4
144    18  0  4  4     2,3,4
156    20  0  2  5     3
185    14  2  4  4     3,4
```

## Certificate results

Every one of the 32 CNFs was UNSAT with CaDiCaL 2.1.2 and each textual LRAT proof was accepted by Lean 4.36.0-rc2's executable standard-library LRAT checker. The checker has a kernel-checked soundness theorem; this is executable certificate replay, not a fully kernel-evaluated theorem of the covering problem. In particular the translation into CNF and DIMACS parser are justified by source inspection and the argument above, not a formal Lean theorem.

LRAT action counts by radial branch m_2=5,6,7,8:
```
  6   55194   65648  289690  422028
 18   55172   52962  283153  454021
 30   50214   58374  294900  408718
101   48591  243429  291104  417833
117   47456  230232  292479  379813
144   51558  217778  281127  383382
156   52669   51498  299869  404940
185   49738   48923  284340  375625
```

Regenerate and check (run in sims/ with lean and cadical on PATH):
```sh
for a in 6 18 30 101 117 144 156 185; do
  for m in 5 6 7 8; do
    p=/tmp/q8-a${a}m${m}
    python3 cover_sat96.py "$p.cnf" --alloc "$a" --m2 "$m" || exit 1
    cadical --lrat --binary=false "$p.cnf" "$p.lrat"
    test "$?" = 20 || exit 1
    lean --run VerifyCover96.lean "$p.cnf" "$p.lrat" || exit 1
  done
done
```

Generator blob 404856d854cf863ce8049618c84f0890ad8a33e5, checker blob 048c6beda5661980ec464277f3110b05e58ecb51, byte-identical to local tested sources. Large proof traces can be regenerated; no solver exit status alone is accepted as evidence. The optional generator energy flag and size-63 modes are exploratory and are not used in this theorem (the latter fixes a maximum-excess-five root, so is not exhaustive for size 63). The remaining 16 allocations have four or six units of outside excess. The strongest direct next target is symmetry-aware labeled outside-defect constraints rather than rerunning the earlier aggregate Farkas calculations.
