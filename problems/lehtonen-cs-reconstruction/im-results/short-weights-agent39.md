# Closed weight-three alignment for binary and ternary alphabets

Agent 39, 2026-12-11. Author-level complete companion to the symmetric weak reconstruction results; independent mathematical review and scoped external priority pending. No new original P7.4 count. This replaces the low-stock normal-form computation for the two smallest alphabets by an explicit shape criterion, including a nonmodular ternary obstruction.

## 1. Main theorem

Let k=2 or 3. Let a prescribed symmetric weighted minor have m weights 1, a weights 2 and b weights 3, total N=m+2a+3b. A content is a k-vector of nonnegative integers of sum N. For every pairing of two copies of the weights, an assignment of its slots to k labels gives an edge between the two corresponding contents, in the complete bipartite graph including invisible vertices. Say the shape reconstructs if every pairing aligns (each x_L connected to x_R). This is equivalent to equality of symmetric content functions whenever their prescribed weighted minors agree up to argument permutation, for arbitrary codomain with at least two values. In particular a failed pairing gives a Boolean counterexample by coloring its graph components.

**Theorem.** An all-unit shape (including the empty shape) reconstructs for every k. For a shape with at least one nonunit, k=2 or 3, reconstruction is equivalent to all of the following:

1. m >= k-1; if b>0, also m+2a >= 2(k-1).
2. m != a and m != b.
3. For k=3 exclude the single shape (m,a,b)=(2,1,1).

Thus for binary alphabets actual visibility plus the modular condition suffices at every stock, not just uniform visibility. For ternary alphabets (2,1,1) is visible and nonresonant but fails. This directly classifies all shapes with max weight <=3 at k=2,3. We also give the complete fixed-pair alignment table in the low-stock region, not merely the universal shape statement.

The uniform-visibility theorem in [binary-pure-cross-agent39.md](binary-pure-cross-agent39.md) and its cited nonbinary and mixed-cross proofs settle m >= 2(k-1). The present proof treats the smaller stocks. We do not claim a new proof of that previously established uniform theorem.

## 2. Visibility and modular necessity

For any positive integer multiset, sort its weights increasingly. For each nonunit weight w, let S be the sum of all earlier weights. Every composition into k labels is visible iff S >= (k-1)(w-1) for every such weight. Sufficiency: assign the largest remaining weight w to a bin with remaining capacity at least w; total capacity S+w >= k(w-1)+1 guarantees one. Repeat. Necessity when S is too small: choose k-1 capacities each <=w-1 with sum S+1 (possible by greedy allocation), and put the rest of the total mass in the final bin. Those small bins cannot use any weight >=w; even all weights preceding the selected w have too little mass. Equal weights cause no issue because only the earliest occurrence gives the strongest test. For weights 1,2,3 this is exactly condition 1 (when no 2 exists but 3 exists, its visibility bound is stronger than m>=k-1).

The unit-residue obstruction of the prior uniform theorem is also necessary at every visible stock: a nonidentity invertible multiplier of residues preserving the weight multiset can be realized by a pairing. It supplies unequal residue indicators on one content coordinate. For max weight 3, the theorem needs moduli 2 through 8. With m>0, a nonidentity multiplier must send the residue of 1 to the residue of 2 or 3. Modulus 2 gives none, modulus 3 gives interchange 1,2 fixing 3 iff m=a, and modulus 4 gives interchange 1,3 fixing 2 iff m=b. For moduli 5,6,7,8, multiplier 2 (when invertible) has 4 in the orbit, impossible; multiplier 3 when invertible has 4 in its orbit modulo 5, 6 in its orbit modulo 7, and swaps 1,3 modulo 8, requiring m=b (and a=0). So the prior modular criterion at uniform visibility is exactly condition 2. The mod-3 and mod-4 counterexamples themselves work with any m>0, independent of visibility.

## 3. Canonical cycle form of every low-stock pairing

Write the pairing as a nonnegative 3-by-3 matrix whose row and column marginals equal (m,a,b). Its off-diagonal directed circulation decomposes into the three transpositions and two oriented 3-cycles. A copy of each opposite 3-cycle can be replaced by one copy of each transposition; both descriptions give exactly the same six slots. After canceling opposing cycles and transposing both shores if necessary, every pairing is described by seven nonnegative integers l,x,y,p,u,v,s:
- l diagonal (1,1);
- x transpositions of 1,2; y transpositions of 1,3;
- p directed cycles (1,2),(2,3),(3,1);
- u diagonal (2,2); v diagonal (3,3); s transpositions of 2,3.

Thus the matrix, in row order, is
    [ l, x+p, y ; x, u, s+p ; y+p, s, v ].
The shape is m=l+x+y+p, a=x+p+u+s, b=y+p+v+s. For fixed m the four unit-core coordinates l,x,y,p range over its finite compositions; the other three coordinates are independent nonnegative stocks. The core mass is m+2x+3y+5p, and additional u,v,s add mass 2,3,5 respectively.

## 4. Exact low-stock fixed-pair table

In the table, a listed condition is necessary and sufficient for alignment of that pairing. The variables u,v,s have no upper bounds; a condition "all" includes zero extras. Each row has fixed (l,x,y,p).

k=2, m=1 (all four core cases):
| Core | Alignment condition |
|---|---|
| (1,0,0,0) | u+v+s=0 or u>0 or s>=2 or (s>0 and v>0) |
| (0,1,0,0) | u+s>0 |
| (0,0,1,0) | s>=2 or (s>=1 and u+v>0) or (u>0 and v>0) |
| (0,0,0,1) | u+s>0 |

k=3, m=2:
| Core | Alignment condition |
|---|---|
| (2,0,0,0) | u+v+s=0 or u>0 or s>=2 or (s>0 and v>0) |
| (0,0,2,0) | s>0 or (u>0 and v>0) |
| (0,2,0,0), (1,0,1,0) | u+s>0 |
| (0,1,1,0), (1,0,0,1) | u+v+s>0 |
| All other cores (4) | all |

k=3, m=3:
| Core | Alignment condition |
|---|---|
| (0,0,3,0) | s>0 or (u>0 and v>0) |
| (0,3,0,0), (1,0,2,0), (2,0,1,0) | u+s>0 |
| (3,0,0,0) | u+v+s=0 or u+s>0 |
| All other cores (15) | all |

### Positive proof by balanced padding

If a pairing of total mass N aligns at alphabet k, adding any balanced pattern of total mass W preserves alignment whenever N >= (k-1)(W-1). Indeed every content z of new mass N+W has some coordinate z_i >= W, since N+W >= k(W-1)+1. Remove W from that coordinate to obtain a content of old mass. A path connecting its two shore copies lifts by assigning every new pattern slot to label i along every edge; both shores shift by W e_i. This connects the new z_L and z_R. No assumption on extra individual weights is needed.

Set C=2(k-1). Clip u,v,s separately at C. All positive table conditions are unchanged by clipping. If a coordinate was clipped, the clipped total mass is at least 2C=4(k-1), so all subsequently added patterns of mass 2,3 or 5 satisfy the padding inequality. It is therefore enough to certify the table-positive triples in the cube [0,C]^3.

Within that cube process triples by increasing u+v+s, with the fixed core. Whenever one positive coordinate can be decreased by one, the smaller triple is table-positive, and its mass is at least (k-1)(W-1) for the corresponding pattern mass W, infer alignment by padding. All remaining table-positive triples are finite seeds. Exactly 12, 21, 27 seeds remain respectively in the three tables above. The seed enumeration is a direct deterministic loop over integer compositions and the printed table predicates, not an extrapolation from a stock scan.

The [literal certificate](../sims/ShortWeights39.lean) (exact checked blob 9b55cddcab8224ecbd3df5e3b2e1a45984142aab) contains every seed tuple and its exact paired slot list. For each content it gives a path as a sequence of literal slot-assignment codes in base k; the Lean evaluator decodes every code to both shore contents, checks code bounds, and alternates shore endpoints. The generic semantic theorem path_sound derives equality of endpoint function values from the actual minor equalities; verify_sound transfers it to every content in the list. The content encoding uses the first k-1 counts in base N+1, the last count determined by total N. The list is [0,N] for k=2 and the full triangular list x+y<=N for k=3, so all contents are covered. All 60 seed checks use kernel decide, not native_decide or an assumed certificate. Exact local Lean 4.36.0-rc2 run passed 3,886 paths with 10,378 edges; the printed dependencies are standard axioms only. This proves the finite seed assertions; the arbitrary-stock padding induction is analytic. The [standalone checker](../sims/check_short_weights39.py) independently enumerates the seeds, constructs literal graphs from all slot assignments, and verifies the finite negative cases below.

### Negative proof

The following reasons exhaust the false entries; the five finite exceptions are listed explicitly afterward.

- If u=s=0 and there are no 2-slots in the unit core, but at least one 3-slot is present, m<2(k-1) makes the shape invisible. This covers the common-unit-only cores with v>0, and the mixed 1,3/unit-loop cores with no extra 2. For pure 1,3 cores it covers u=s=0, including v=0.
- If x=m, u=s=0, every slot obeys left = 2*right modulo 3. The two-shore residue obstruction proves failure for any v. If y=m, v=s=0, every slot obeys left = 3*right modulo 4 (all extra 2's are fixed modulo 4); this proves failure for any u.
- For k=2 and the single directed cycle p=1, with u=s=0, only diagonal 3-slots may be added. L-count 1 is incident only with R-count 2; that R-count is incident only with L-count 1. Indeed the only source unit is paired to target 2 and the only target unit is paired to source 3, so neither count can use any other subset. Thus L1 and R1 are disconnected, regardless of v.

All other false entries are the following five fixed finite graphs. Each displayed closed component (or closed union of components) contains a left content but not its same right content. For binary write just the first count; for ternary write full triples. The notation perm(t) means all distinct coordinate permutations of t.

| (k,m;l,x,y,p;u,v,s) | Closed left set | Closed right set | Witness |
|---|---|---|---|
| (2,1;1,0,0,0;0,0,1) | {2,4} | {3} | 2 |
| (2,1;0,0,1,0;0,0,1) | {1,2,6} | {3,7,8} | 1 |
| (3,2;0,1,1,0;0,0,0) | perm(1,1,5) | perm(2,2,3) | (1,1,5) |
| (3,2;1,0,0,1;0,0,0) | perm(1,2,4) union perm(2,2,3) | perm(1,3,3) union perm(2,2,3) | (1,2,4) |
| (3,2;2,0,0,0;0,0,1) | {(1,2,4),(1,4,2)} | {(1,3,3)} | (1,2,4) |

These sets can be checked by assigning every slot to one of the k labels (at most four slots in each finite graph). The checker verifies membership on both shores agrees for every assignment, so the two indicator functions explicitly witness failure. In particular the third row gives a simple nonmodular Boolean counterexample for the ternary shape (2,1,1): take the left indicator of permutations of (1,1,5) and the right indicator of permutations of (2,2,3). For its four slots (1,2),(1,3),(2,1),(3,1), left content (1,1,5) up to permutation forces the two source units to distinct labels and the two other slots to the remaining label; the right profile is a permutation of (2,2,3). Conversely a right profile of that type must have the two target 1-slots grouped, as all four weights are positive and exactly three labels occur; no other grouped pair has sum 2 or 3 except a 1+2 pair, but if 1+2 is grouped the remaining 1 and 3 give (1,3,3), not (2,2,3). Thus the indicators agree on every assignment and are unequal. The displayed closed sets prove all finite negative entries without relying on search termination.

## 5. Projection to shapes

Every invisible shape fails even for the diagonal pairing, and m=a or m=b fails by the mod-3 or mod-4 matching. With m=1 in binary, among the false fixed-pair table entries the invisible ones have a=0 and b>0; every other one has a=1 or b=1 (inspect the formulas a=x+p+u+s, b=y+p+v+s). Thus none is an additional shape obstruction. With m=2 in ternary, the false table entries similarly either are invisible, have a=2 or b=2, or are the three finite graphs of shape (2,1,1). With m=3 the same inspection gives only invisible shapes or a=3 or b=3. If m<k-1 and a nonunit exists, visibility already fails. If m>=2(k-1), Section 2 and the previous uniform theorem settle the rest. The all-unit case is diagonal and every content visible. This proves the main theorem.

## Scope and next frontier

This is a complete arithmetic classification for max weight three at k=2,3, and a compact exact fixed-pair table below the uniform threshold. It is not a classification for k>=4. The balanced-padding lemma works for all k and all balanced pattern families, so larger alphabet boundary cases may be approachable by structural rather than monomial-completion methods. The ternary exception demonstrates that simply replacing uniform visibility by actual visibility in the general modular theorem is false. No extra original-problem count; independent review and external priority remain open.
