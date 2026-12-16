# Exact binary symmetric weak criterion at maximum weight four

Agent 39, 2026-12-11. Complete author-level companion theorem; independent mathematical review and scoped external priority pending. It is not a new count of the already verified original Lehtonen P7.4.

## 1. Statement

Consider a binary alphabet and a prescribed multiset of positive integer weights consisting of m ones, a twos, b threes and c fours, with c>0 (the exact maximum is four). Put N=m+2a+3b+4c. A pairing of the weight multiset with itself produces the bipartite graph on two copies of [0,N] whose edges are the left and right weighted sums of every subset of paired slots. The shape reconstructs among symmetric functions iff every such pairing aligns, meaning x_L and x_R are connected for all x. Equivalently, all functions F,G satisfying every literal equality F(x)=G(y) on the paired weighted card must coincide. No symmetry of the two alphabet letters is assumed.

**Theorem.** The binary shape reconstructs iff none of the following exclusions holds:

1. **Invisibility:** m<1; or b>0 and m+2a<2; or m+2a+3b<3.
2. **Modular obstructions:** a=m+c, or b=m, or (c=m and a=b), or (m=a=c and b=0).
3. **Additional low-unit obstructions:** 
   - m=1 and a=1;
   - m in {1,2}, b=0 and a=c;
   - m=1, b=0 and c=a+1.
4. **Four isolated shapes:** m=2 and (a,b,c) in {(0,1,1),(0,1,2),(0,1,3),(1,0,2)}.

For c=0, use the [complete weight-three theorem](all-alphabet-three-agent39.md); in particular in the binary case its only exclusions are actual invisibility and m=a or m=b for nonunit shapes. All-unit shapes align.

The low-stock positive theorem below is an exact finite-cylinder proof covering *unbounded* a,b,c; it is not an inference from a finite shape scan. In particular persistent nonmodular failure is possible at every stock along several rays.

## 2. Visibility and ordinary modular failures

For a sorted positive weight list the subset sums are all integers from 0 to N iff each next weight is <=1 plus the sum of all earlier weights. Sufficiency follows because the full previous interval and its translate by that weight join without a gap; necessity follows by the first missed value before that next weight. This gives exclusion 1 exactly (the first two-slot bound is m>=1, which also follows from visibility for any nonunit). Failure even for a diagonal pairing permits an invisible-content indicator.

At uniform stock m>=3, the [general binary uniform-visibility theorem](binary-pure-cross-agent39.md) characterizes reconstruction by the absence of a nonidentity invertible multiplier modulo some 2<=D<=15 preserving the residue multiset. The same modular obstructions give Boolean counterexamples for any stock with m>0, even below uniform visibility: match the residues under multiplication by the unit h, then set F(x)=[x=1 mod D], G(y)=[y=h mod D]. These agree on every literal edge and differ at x=1.

Here is the complete small modulus classification. A nonidentity multiplier must send residue 1 to an available residue of 2,3,4, so it suffices to iterate these three units (when invertible), requiring the entire orbit of 1 in the available residue set. The surviving possibilities for 2<=D<=15 and their preservation conditions are:
| D | h | preservation condition |
|---|---|---|
| 3 | 2 | a=m+c |
| 4 | 3 | b=m |
| 5 | 2,3 | m=a=b=c |
| 5 | 4 | c=m and a=b |
| 7 | 2,4 | m=a=c and b=0 |
| 8 | 3 | m=b and a=0 (4 fixed) |
| 15 | 4 | m=c and a=b=0 |
All other orbits leave the set of residues of 1,2,3,4 (or the multiplier is not a unit). This is an exhaustive finite check by multiplying the orbit entries modulo D; the D=3,4 rows combine equal residues. Rows 5(2,3),8,15 are subsumed by the others. Thus exclusion 2 is precisely the modular criterion at all positive unit stocks. Uniform stock m>=3 is now completely handled by the prior theorem, and m=0 is invisible.

## 3. New lower witnesses at low unit stock

All the following are explicit pairings, not empirical component failures. We use Boolean indicator functions on one binary count.

### 3.1. Isolated small count

For m=a=1, pair the unique weight-1 and weight-2 slots by the reciprocal swap, and all 3 and 4 slots diagonally. A subset has source count 1 iff it selects just the (1,2) slot, iff it has target count 2. (The only target unit is single, so two units cannot give count 2; all other weights are >=3.) Thus F=[x=1], G=[y=2] are unequal and agree on every edge, regardless of b,c. This proves exclusion 3's first clause.

### 3.2. Parity-sliced resonance of doubled weights

Let b=0,a=c=t>=1, with m=1 or 2. Pair the units diagonally and all 2 and 4 slots by reciprocal swaps. Every literal edge has
    x=u+2p+4q, y=u+4p+2q, 0<=u<=m, 0<=p,q<=t.
Hence x+y=2u mod 6, and the two counts have the parity of u. If m=1, define F(x)=[x=2 mod 6], G(y)=[y=4 mod 6]. On even counts u=0, so the residues are negatives, and on odd counts both indicators vanish. If m=2, define F(x)=[x=3 mod 6], G(y)=[y=5 mod 6]. On odd counts u=1, so y=2-x mod 6, and on even counts both vanish. These unequal functions give the second clause. This is a parity-conditioned residue obstruction, not generally a unit multiplier of the original weight multiset.

### 3.3. Star centered at four

Let m=1,b=0,c=a+1. Pair the unit by a 1<->4 swap and the a twos by reciprocal 2<->4 swaps. Write u,v in {0,1} for selecting (1,4),(4,1), and p,q in [0,a] for selecting (2,4),(4,2) slots. Then
    x=u+4v+2p+4q, y=4u+v+4p+2q.
Here x mod 2=u, y mod 2=v and x+y=5(u+v) mod 6. Define phi(z)=z-5(z mod 2) modulo 6. Every edge satisfies phi(x)+phi(y)=0 mod 6. The indicators F(x)=[phi(x)=2], G(y)=[phi(y)=4] agree on all edges and differ at count 1. This proves the third clause.

### 3.4. Four finite lower witnesses

In each table row, paired slots are listed with multiplicity; the left and right sets give unequal indicators, with equal membership on every literal edge. Each can be checked by the 2^(number of slots) possible subsets.

| (m,a,b,c) | slots | left set | right set |
|---|---|---|---|
| (2,0,1,1) | (1,1)*2,(3,4),(4,3) | {3,5} | {4,6} |
| (2,0,1,2) | (1,4)*2,(4,1)*2,(3,3) | {1,7} | {4} |
| (2,0,1,3) | (1,4)*2,(4,1)*2,(3,4),(4,3) | {1,3,6,8,13,15} | {2,4,9,11,14,16} |
| (2,1,0,2) | (1,4)*2,(4,1)*2,(2,2) | {3,9} | {6} |

The four closed-set claims are checked by kernel decide in the accompanying Lean file. All exclusions are thus necessary.

## 4. Finite-cylinder reduction for the upper theorem

It remains to show all pairings align at m=1,2 when c>0 and none of the exclusions holds.

Regard the pairing matrix as a directed multigraph on the weight values 1,2,3,4, with one arc u->v per slot. Equal margins make it balanced. Repeatedly remove a simple directed cycle from a nonzero balanced graph (including loops); balance remains and the process terminates. Each simple cycle through vertex 1 visits it exactly once. Hence precisely m such cycles occur. They are the 16 ordered possibilities (1, followed by any ordered subset of 2,3,4); their multiset is the **unit core**. The total number of cores is 16 for m=1 and 16*17/2=136 for m=2. The remaining cycles are exactly the eight types
    E = ((2),(3),(4),(2,3),(2,4),(3,4),(2,3,4),(2,4,3)).
The parentheses denote cyclic order, the last vertex followed by the first. Their multiplicities form n in N^8. Every pairing has such a decomposition; conversely any such core and multiplicities give a legitimate balanced pairing. Uniqueness is not required.

Recall the balanced-padding lemma from the weight-three proof: if an aligned binary pairing has total mass N0 and we add any balanced subpattern of mass W with N0>=W-1, the new pairing aligns. Indeed every new count z in [0,N0+W] lies either in [0,N0] (put all new slots on the other label) or in [W,W+N0] (put them on the counted label), since N0>=W-1. The old literal path lifts by the same shift on both shores. Every extra cycle in E has mass <=9. Thus **any aligned seed of mass >=8 remains aligned upon adding arbitrary extra E cycles**, independently of every other stock.

Clip each of the eight extras at 4. A clipped coordinate z<4 denotes the singleton {z}; coordinate z=4 denotes the infinite tail [4,infinity). At a prefix of this clipped vector, unassigned coordinates have lower bound 0. Call the lower-bound vector n, and call a coordinate free when unassigned or already clipped at 4. Every actual vector in that cylinder is n plus arbitrary nonnegative increments on free coordinates. We certify every cylinder by one of the following:

- Its entire shape has c=0, so the weight-three theorem applies; no max-four case is present.
- Its entire shape is excluded by one of Sections 1–3. To verify a linear identity A dot stock = z identically, check it at the lower bound and check A dot v_i=0 for each free cycle's incidence vector v_i. Conjunctions are checked componentwise. The positive c condition at the lower bound guarantees c>0 throughout. The finite exceptions are used only when there are no free coordinates. For m=1 with c>0 invisibility is exactly a=0; for m=2 it is exactly a=b=0. Thus the invisibility clauses checked in the implementation are exact at these stocks.
- There is a positively certified seed for the same unit core with extras g<=n componentwise and mass >=8. Then every vector in the cylinder contains that seed and differs by a sum of E cycles, so the padding lemma gives alignment. Also a seed at the exact full vector is enough when there are no free coordinates.

If none applies, branch on the next coordinate, with the five values 0,1,2,3,4. The tree depth is eight. In particular a leaf with any free coordinate has mass at least 8 (a clipped cycle has multiplicity at least 4 and mass at least 2); there is no hidden low-mass extrapolation.

This gives a finite exact coverage proposition, not a heuristic stopping rule. The shape-level negative families are proved independently, so it is valid to prune even a pairing that happens to align if its shape is already known not to reconstruct.

## 5. Exact computation and verification

The [standalone Python proof checker](../sims/check_binary_four39.py) (blob 4d2d25feac830b2806ad8a6ee7f032573888d532) implements precisely Section 4. Its positive graph calculation starts with the literal edge (0,0) and, for each slot (u,v), adjoins all existing edges translated by (u,v), recording one actual subset mask for each edge. Induction on the number of slots proves this enumerates exactly all subset sums, with no relaxation. It finds connected components by disjoint-set union on two copies of [0,N]. For each positive seed it independently constructs and replays literal paths from x_L to x_R for 0<=x<=floor(N/2); the complementary subset automorphism gives the other counts. Cached aligned seeds of mass >=8 prune higher lower bounds for the same core. The finite checker explores 27,992 prefix nodes (4,099 graph test calls, 19,134 padding prunes), produces 491 positive seeds across all 152 cores, and has **zero uncovered cylinders**. The positive seed paths total 4,270 paths and 9,594 literal edges; the four negative witnesses are independently checked as closed sets.

The [Lean certificate](../sims/BinaryFour39.lean) (exact checked blob c7df36fa01707c3482bdb914c3f941901fa53d2b) contains the actual seed vectors and literal assignment paths for each core. Its reused semantic path theorem proves accepted paths imply equality of values for every codomain. Each of the 152 seed-list checks, the exhaustive core-list equality, and each of the four negative closed-set checks is kernel reduced with decide (standard axioms only; no sorry or native_decide). In the Lean encoding digit 0 assigns a slot to the counted label, so the Python subset masks are complemented in the stored certificates. Lean also implements the cylinder-cover arithmetic independently, using natural-valued left/right linear forms and the verified positive seed lists; its executable #eval check returns true for all 152 cores. The latter is a second exact computation, not a kernel theorem of the full cover: direct kernel reduction of the entire cover was unnecessarily costly. The arbitrary-stock soundness of the cover and padding, modular table, and cycle-decomposition arguments are the analytic proof above.

Reproduce from the sims directory:
    python check_binary_four39.py
    lean --error=hasSorry BinaryFour39.lean
Local Lean 4.36.0-rc2 run passed, including the executable cover check and all kernel declarations.

Combining the exact coverage with the uniform-stock result for m>=3 and the explicit exclusions proves the stated arithmetic criterion at every binary stock. There is no finite-size extrapolation. Scope: symmetric weak reconstruction for weight multisets only, not arbitrary competitors. The general nonbinary maximum-weight-four actual-visibility frontier remains open. Independent mathematical review and scoped external priority remain pending; no additional original-solution count.
