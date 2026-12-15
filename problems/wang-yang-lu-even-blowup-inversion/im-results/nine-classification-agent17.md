# Exact classification of strict interleaving at the minimum base order nine

Agent 17, 2026-12-15. **Complete author-level finite companion theorem**, conditional on the published A19 sharp-ratio theorem, A58 saturated radical-size core theorem, and A47 ten-class census. Independent review and scoped external priority pending. The original verified Wang–Yang–Lu disproof and original-problem count are unchanged.

## Theorem

Among nine-vertex base tournaments T, precisely **one isomorphism class** has
[
  operatorname{tmr}(T[C_3]) < 9+ho(T)
]
(or equivalently, strict inversion-number interleaving). It is A47's explicit tournament, canonical code **51560056100** under A47's ordered-refinement encoding. It has rho=4 and unrestricted tmr=inv=12 versus contiguous optimum 13. For every other rho-four nine-vertex class, unrestricted tmr=inv=13. For rho<=3, A19's sharp inequality gives equality with the contiguous optimum.

This settles the classification question left open in [A47's minimum-order theorem](minimal-strict-base-agent47.md), not merely another construction of its already known example.

## 1. Necessity of the one-saving chronological cores

A47's exhaustive census gives rho<=4 on every nine-vertex tournament, and precisely ten isomorphism classes have rho=4. A19's sharp bound
[
 n+lceil 3ho/4ceille operatorname{tmr}le operatorname{inv}le n+ho
]
shows that a strict witness at n=9 must have rho=4 and a symmetric backward matrix M of rank 12. It therefore attains the sharp ratio with saving q=1.

Apply the all-q fully sharp case of [A58's saturated radical-size core theorem](saturated-radical-core-agent58.md). There are m=2-t0 noncontiguous triangle blocks, where t0 is 0 or 1. All other triangle blocks are contiguous, with local chronological flags 101. Each of the m special blocks has three distinct boundary-component incidences. The full boundary matching graph has n+1 cycles and one path. Removing each contiguous 101 block deletes its isolated two-edge cycle and contracts its third, outer edge, leaving m+1 cycles and a path. (A cycle consisting solely of the outer edges of contiguous blocks is impossible: these edges form a subgraph of a chronological path with consecutive blocks collapsed.) The coordinate-unit cycle set J has size j=q+t0=3-m. All regular blocks are inserted in chronological gaps on the path or in J, since their singleton edge contributes a coordinate unit if on a cycle.

This gives an easily enumerated necessary superfamily. Relabel the special blocks by first appearance (m=1 or 2), and the regular blocks by their chronological order. For each word with three copies of each special, each binary flag triple per special, construct the exact boundary matching graph: for the chronological positions a<b<c and flags u,v,w, its three edges are
[
(a+u,b+1-v),quad (b+v,c+1-w),quad(c+w,a+1-u).
]
Keep only m+1 cycles and three distinct components for each special. Choose every set J of 3-m cycles, and every weak composition of 9-m regular blocks among the gaps on path/J. Insert each as a 101 triple. We need not test every additional incidence, span, or noncontiguity condition from the structure theorem: retaining a superfamily is safe because every accepted base code below is checked against an actual rank-12 matrix. This construction covers every possible sharp witness after some relabelling of its nine base vertices; no prescribed ansatz for the special word is imposed.

## 2. Exact linear residual test (no search over base coefficients)

Fix a chronological block word w of length 27 and its flags f. In this fixed event coordinate space let P_i be the indicator of the three positions belonging to block i, and E the 18-dimensional span of the two consecutive-pair sums within each block. Let A be the symmetric backward matrix for base code zero (arc j->i for i<j), local short chronological arcs forward and long arc backward, and diagonal f.

A base code x has bit j(j-1)/2+i equal to 1 precisely for the arc i->j (i<j). This is A47's convention. Independently let t_i=1 reverse the orientation of the directed triangle in block i and toggle its three free diagonals, preserving the flags. Then the actual matrix is
[
 M=A+sum_{i<j}x_{ij}(P_iP_j^t+P_jP_i^t)+sum_i t_iP_iP_i^t .
]
Every such local orientation is a copy of the directed triangle. Every displayed perturbation vanishes upon pairing with E, since P_i is orthogonal to E under ordinary coordinate dot product. Thus M E=A E and the rank of the restriction to E are independent of x,t. Let r=rank(M|E), d=rank(ME), s=d-r. In the nondegenerate Gram quotient V/rad M, the image of E has dimension d and radical dimension s. Its orthogonal complement is the image of K=ker((AE)^t), with restricted rank g=rank(M|K). Consequently rank M=r+2s+g (dimensions of the two orthogonal complements, with common radical of dimension s). This is also A19's exact rank identity.

For a sharp q=1 witness, saturation gives r=n-1=8, d=n+1=10, s=2 and g=0. Reject any pattern with the wrong first two ranks. For the others, rank M=12 **iff** M|K=0. Compute a basis of K by exact binary elimination. For each pair of basis vectors a,b (including a=b), put p_i(a)=P_i^t a. The necessary and sufficient equation is
[
 sum_{i<j} x_{ij}ig(p_i(a)p_j(b)+p_j(a)p_i(b)ig)
 +sum_i t_i p_i(a)p_i(b)=a^t A b .
]
These are linear equations in 36 base bits and nine local bits. Eliminating the nine t bits first leaves an exact affine system in the 36 base bits. The existential projection is exact: each pivot on a t bit can be solved in increasing pivot order after the base equations hold; a contradiction is explicitly rejected. Reduce the remaining rows to canonical echelon form to remove identical systems. No SAT assumptions, floating-point arithmetic, or search caps enter this test.

## 3. Complete enumeration and results

[Python core/constraint generator](../sims/nine_class17.py), [C++17 exact relabelling checker](../sims/nine_class17.cpp).

| Special blocks m | Compressed cores | Expanded word/flag/mark choices | Passing fixed r,d ranks |
|---:|---:|---:|---:|
| 1 | 1 | 165 | 156 |
| 2 | 6 | 2832 | 536 |
| Total | 7 | 2997 | 692 |

All 692 projected affine systems are consistent (not necessarily with rho-four base classes). There are 162 distinct systems after exact elimination: 49 of rank 21, 78 of rank 20, and 35 of rank 19. For each of A47's ten canonical base codes, enumerate every permutation of the nine vertices, compute its relabelled 36-bit orientation code, and evaluate all 162 systems. Stop early only for a positive literal witness. For each negative class there are exactly 362,880 permutations and 58,786,560 system tests.

| A47 canonical code | Strict interleaving |
|---:|:---|
| 272769024 | no |
| 369640336 | no |
| 4042007098 | no |
| 4664607696 | no |
| 6543655362 | no |
| 17721001217 | no |
| 19378811053 | no |
| 23673446906 | no |
| 34634604544 | no |
| 51560056100 | yes |

The positive occurs at permutation 023654871 (new label i is old label p[i]), relabelled code 67656501316, chronological word and flags
```
222010133344455566610777888
101100110110110110111101101
```
with local orientation mask t=1. The reconstructed 27-by-27 symmetric matrix has rank exactly 12 and nonzero diagonal mask 95270629. The Python verifier checks the relabelling, every backward arc and diagonal, rank and nonalternation. Independently A47's earlier literal 12-inversion labels already establish this positive; this reconstruction additionally checks the precise affine-coordinate convention. Since the symmetric Gram quotient is nonalternating it is ordinary binary dot product in dimension 12, giving 12 inversions.

Every other rho-four class therefore has no rank-12 witness; the sharp bound excludes ranks <=11, while the contiguous construction gives inv<=13. Both unrestricted parameters are exactly 13. The rho<=3 case follows directly from A19, so the classification is complete, conditional only on the stated earlier theorems/census. No new original-problem count.

## 4. Replay

From the problem's sims directory:
```sh
python3 nine_class17.py nine17_constraints.txt
g++ -O3 -std=c++17 nine_class17.cpp -o nine_class17
./nine_class17 nine17_constraints.txt > nine17_results.txt
python3 nine_class17.py verify nine17_results.txt
```
The finite counts are asserted in both scripts. Negative tests total 529,079,040 system evaluations over the nine classes; the positive search first succeeds after 6,180 permutations and 1,001,143 evaluations. These are exact executable checks, not a fully Lean-formalized enumeration. An independent reviewer should check the all-q sharp-core dependency and the exhaustive projection argument rather than merely rerunning the positive example.
