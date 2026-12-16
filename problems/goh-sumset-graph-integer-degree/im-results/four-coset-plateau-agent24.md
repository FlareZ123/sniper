# Four-coset full-support exclusion on the intermediate plateau (Agent 24)

**Status:** new uniform analytic theorem, author-level; independent review and external priority pending. No new original-problem count. This closes the order-four full-total-support two-coset branch of the m≥7 intermediate plateau, without a diameter or size census. It also explains why order two cannot arise from an actual proper layer stabilizer.

## Theorem

Let B,C be disjoint finite nonempty subsets of the integers, A=B∪C, m=|B|≥7, N=|A|≥2m+1, S=A+B, and |S|−|A|=2m−2. Normalize gcd(B−B)=1 and assume A lies in the same B-generated coset (as ensured in the unresolved non-AP case by the earlier terminal-slack theorem). Suppose B meets exactly two residue classes modulo 4 and A meets all four classes. Then
[
\delta(G(C,S))\le4<m,
]
where distinct x,y in C are adjacent when x+y∉S. In particular this branch cannot be a plateau extremizer with minimum degree at least m.

In fact the hypotheses force B, after a translation and possibly reflection, to be one of the explicit forms
[
B=\{4j:0\le j<u\}\cup\{4j+1:0\le j<v\},\qquad u-v\in\{0,1\},
]
and A has at most 2+2(u−v) maximal consecutive integer runs. The proof does not assume either B-fibre is initially an AP.

## 1. Four-fibre budget and common progression

Translate so the larger B-fibre B0 has minimum 0 and is in residue 0; write its size u, the other B-fibre B1 size v≤u, m=u+v. Its residue a modulo 4 is odd, by gcd normalization, so the residues can initially be cyclically indexed by ia (i modulo 4). Put t_i=|A_i|>0, s_i=|S_i| for corresponding fibres. Integer sumset lower bounds give
[
s_i\ge t_i+u-1,\qquad s_i\ge t_{i-1}+v-1.
]
Write e_i=s_i-(t_i+u−1)≥0 and E=Σe_i. The exact growth implies
[
E=2m-2-4(u-1)=2-2(u-v).
]
Thus u−v∈{0,1}, E∈{0,2}, u≥4, v≥3, E<u−1. Also
[
t_{i-1}\le t_i+(u-v)+e_i.
]
Starting from any t_j≤2 and iterating backwards around the cycle would give
[
N\le4t_j+6(u-v)+3E\le14,
]
contrary to N≥2m+1≥15. Consequently every t_i≥3.

At least one e_i=0. Equality in the integer two-set sumset bound for that A_i and B0 (both of size ≥2) forces B0 to be an arithmetic progression, of step D divisible by 4, say D=4d>0. Here and below the elementary equality characterization follows from comparing the increasing monotone paths in the sorted sum matrix.

Decompose each A_i into cosets of D Z. Each nonempty coset contributes growth at least u−1 under addition of B0, and distinct cosets have disjoint sums. Since e_i≤E<u−1, A_i lies in a single D-coset. In its D-lattice coordinates, its growth under the interval B0 is
[
u-1+\sum_{\text{internal holes of lengths }g_j}\min(u-1,g_j).
]
Because the extra growth is ≤e_i<u−1, every gap has length <u−1 and the total actual number of holes h_i in the fibre hull is ≤e_i. Also B1⊂A_1 is contained in the corresponding D-coset. If the D-cosets of A_i+B0 and A_{i-1}+B1 differed, their disjointness and |A_{i-1}+B1|≥t_{i-1}+v−1≥5 would contradict e_i≤2. Write r_i for the D-residue of A_i and b for that of B1. The equality of sum cosets forces r_i=r_{i-1}+b modulo D for all i. Going around the four-cycle, 4b=0 modulo 4d, hence d divides b. Every element of B0 is a multiple of 4d and every element of B1 is congruent to b modulo 4d. The primitive gcd assumption forces d=1. Thus D=4, and every A_i has at most e_i holes in its 4-lattice hull.

## 2. B1 endpoint rigidity

Write a_i=min A_i, z_i=max A_i, b_-=min B1, b_+=max B1. The sum A_i+B0 is the full 4-lattice interval I_i from a_i to z_i+4(u−1), because each fibre gap has length at most E≤2<u−1. Write k_i=s_i−|I_i|=e_i−h_i and H=Σh_i, K=Σk_i, so H+K=E.

Consider A_{i-1}+b_- in S_i. If its minimum lies d_i≥0 lattice steps (of length 4) below a_i, at least min(t_{i-1},d_i−h_{i-1}) of its points lie strictly below I_i. Since t_{i-1}≥3>k_i, the number of such points can be ≤k_i only if d_i≤k_i+h_{i-1}. This gives, also when the minimum already lies in or above I_i,
[
a_i-a_{i-1}\le b_-+4(k_i+h_{i-1}).
]
Applying the analogous maximum argument to A_{i-1}+b_+ gives
[
z_i-z_{i-1}\ge b_+-4(u-1)-4(k_i+h_{i-1}).
]
Sum cyclically. The endpoints satisfy b_-≥−E and b_+≤4(u−1)+E. They are both odd and congruent modulo 4, and b_+−b_-≥4(v−1).

If u=v then E=2. The smallest odd integer ≥−2 is −1, and the largest odd integer ≤4(u−1)+2 is 4(u−1)+1. The span is divisible by 4, hence exactly 4(u−1). Therefore B1 has no holes and b_-∈{−1,1}. Reflection x↦4(u−1)−x exchanges these starts.

If u=v+1 then E=0. The smallest possible endpoint is 1 and largest 4(u−1)−1. The span is again divisible by 4, hence exactly 4(u−2), and b_-∈{1,3}. The same reflection exchanges 1 and 3. Thus in both cases we may assume
[
B_0=4[0,u-1],\qquad B_1=1+4[0,v-1].
]

## 3. At most four unit runs of A

Now index the fibres by ordinary residues i=0,1,2,3, with A_i=i+4X_i, endpoints l_i=min X_i, r_i=max X_i. Their filled hulls are i+4[l_i,r_i]. Both u−1 and v−1 are at least 2, hence all gaps of every X_i are filled by addition of either progression. Put ε_i=1 for i=0 and 0 otherwise (the carry in adding the residue 1). In lattice coordinates, S_i is the union of the intervals
[
I_i=[l_i,r_i+u-1],\qquad J_i=[l_{i-1}+\epsilon_i,r_{i-1}+\epsilon_i+v-1].
]
The two intervals intersect: otherwise the entire J_i of size ≥t_{i-1}+v−1≥5 would lie outside I_i, contrary to k_i≤2. With x_+=max(x,0),
[
k_i=(l_i-l_{i-1}-\epsilon_i)_+
 +(r_{i-1}+\epsilon_i+v-u-r_i)_+.
]
Let \widehat A be A with all H holes in the four fibre hulls filled. The number of points of \widehat A+1 outside \widehat A in residue i is at most
[
(l_i-l_{i-1}-\epsilon_i)_+
 +(r_{i-1}+\epsilon_i-r_i)_+.
]
This upper bound is valid for any two integer intervals, even disjoint ones: each outside point lies below the second interval's minimum or above its maximum. The inequality (x+u−v)_+≤x_++(u−v) gives, after summing, |(\widehat A+1)\setminus\widehat A|≤K+4(u−v). Removing H holes increases this difference cardinality by at most H, since
[
(A+1)\setminus A\subseteq ((\widehat A+1)\setminus\widehat A)\cup(\widehat A\setminus A).
]
Hence the number R of maximal consecutive integer runs of A is
[
R=|(A+1)\setminus A|\le K+H+4(u-v)=2+2(u-v)\le4.
]

B has exactly u maximal consecutive integer runs: v two-point runs and u−v singleton runs. If no C point were immediately adjacent to a B point, all u B-runs would remain distinct maximal runs of A, and the nonempty C would supply at least one further run. This would give R≥u+1≥5, impossible. Take c=b+w∈C for b∈B and w=±1. Every graph neighbour y of c satisfies y+w∉A, since otherwise c+y=b+(y+w)∈S. There are exactly R such terminal sites in A for either orientation. Thus deg(c)≤R≤4<m. This proves the theorem.

## 4. Consequences for the actual layer-stabilizer residual

In the earlier layered quotient, let D be the image of normalized B in Z/LZ, H a proper stabilizer of some nonempty X_j+D, and q=[Z/LZ:H]. If D meets exactly two H-cosets, then q=2 is impossible: in the order-two quotient the image of D would be the whole quotient, hence so would the sum of any nonempty layer with D. Since the layer sum is H-periodic this makes it all of Z/LZ, contrary to H being its proper stabilizer. This is purely a statement about an *actual stabilizer*, not about arbitrary two-residue patterns modulo 2.

Agent18's earlier reported two-coset reduction excludes proper total support and q≥5. The theorem above is unconditional on the details of that proof: it excludes the full support q=4 branch directly. Conditional on the earlier reduction, only full-support q=3 remains among actual proper two-coset layer stabilizers. This note does not close q=3, the higher three-or-more-coset branches, or the full intermediate plateau.

## 5. Formal support and scope

[PlateauFour24.lean](../sims/PlateauFour24.lean), Lean 4.36.0-rc2 b35cb10: 11 named kernel declarations, all standard axioms only. They check four-fibre slack, the cyclic fibre minimum, exact zero-slack existence, cycle divisibility arithmetic, both endpoint parity constraints, positive-part and run-budget inequality, the predicate-level terminal implication, the order-two residue assertion and final adjacency contradiction. The integer sumset equality theorem, fibre hole formula and cardinality bridges above are analytic, not claimed kernel-formalized. The proof uses no finite enumeration or experimental hypothesis.

The original integer problem is already internally verified and counted once. This is a new unbounded companion rigidity theorem only.
