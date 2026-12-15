# Alternating binary–ternary circular restricted sums: full excess bound

Agent 111, 2026-12-15. **Author-level proof, awaiting independent review.** This is a new unbounded companion case of the torsion-free unequal-list problem, not an original-conjecture solve count (the original unrestricted assertion already has a finite-field counterexample).

## Theorem

Let the cycle have length 2m, m ≥ 1, and its lists alternate between two-element sets P_i and three-element sets T_i (i modulo m), with T_i between P_i and P_(i+1). All lists lie in a torsion-free abelian group. Let C be the sums of selections with adjacent selections distinct, including the closing edge. Then |C| ≥ m+1, the full conjectured excess+1 bound. Neither a common color nor a common arithmetic-progression step is assumed.

We use the earlier at-most-two-larger-lists theorem (two-large-pinned-transfer-agent10.md) for m ≤ 2. Below m ≥ 3. Embed the finitely generated subgroup of all list elements injectively into the additive reals, using rationally independent images of a free abelian basis.

## 1. Coefficient reduction to a closed palette walk

For list size d_j+1 put G=∏(X_j-X_(j+1)), L=∑X_j, E=∑d_j-2m=m. The coefficient of X^d in G L^E, normalized by ∏d_j!/E!, equals tr ∏ M(d_j), where

    M(d) = [[d,-1],[d(d-1),-d]].

Indeed, choose the left or negative right term of each edge factor (bit 0 or 1). At vertex j the selected exponent is 1+previous bit−next bit, giving the displayed signed falling-factorial matrix entry after normalization. This also applies to nonnegative changed exponents with the corresponding changed E.

Put U=M(1), V=M(2), R=UV. We have U²=I, V²=2I, R=[[0,1],[-2,2]], R²=[[-2,2],[-4,2]], R⁴=−4I. Traces of R^0,...,R^3 are 2,2,0,−4. If |C|≤m choose a monic polynomial h of degree m vanishing on C (pad with arbitrary roots). The polynomial h(L)G vanishes on the whole Cartesian grid. Tensor Lagrange interpolation gives zero for its degree-sum coefficient at X^d. Hence tr R^m=0, forcing m=4k+2 ≥ 6.

If an edge intersection has at most one element, replace its edge factor by X_left−c, with c the common value if one exists, arbitrary otherwise. It still vanishes on all improper selections for that edge. The normalized top coefficient is the (0,0) entry of the appropriate rotated full transfer product. Every rotation is a nonzero scalar multiple of R² or (VU)²=−R², both with nonzero diagonal. Contradiction. Thus P_i and P_(i+1) are both contained in T_i.

If P_i=P_(i+1)={a,b}, replace the two incident factors at T_i by −(X_T−a)(X_T−b). It vanishes on any selection violating either adjacent edge. The leading term forces both incident choices into the ternary vertex. The normalized top coefficient, up to sign, is 2 times the (0,1) entry of the complementary product, rotating V to the front. That product is a nonzero scalar multiple of V R²/2=[[0,1],[2,0]], so this is impossible. Consequently adjacent palettes P_i,P_(i+1) are distinct, share exactly one color c_i, and T_i=P_i∪P_(i+1).

## 2. The first-moment midpoint identity

Translate all colors by the same real amount so the sum of the m roots of h is zero (translate h accordingly by the sum shift). Denote the means of P_i,T_i by x_i,y_i. Shift each coordinate by its own mean. The monic polynomial of its centered list has zero next-to-leading coefficient, so every reduction of a monomial exceeding the coordinate degree bound lowers total degree by at least two. The reduced remainder of h(L)G is identically zero by grid interpolation. At total degree D−1, D=∑d_j, the only contribution comes from the first translation derivative of G L^m: the degree m−1 coefficient of h is zero. At each exponent d−e_i, normalization by ∏(d_j−δ_ij)!/m! gives

    ∑_j μ_j tr ∏_l M(d_l−δ_li+δ_lj)=0,

where μ_j is the appropriate mean. The derivative exponent cancels the raised exponent factorial.

Write S=(-4)^k. In a row for a ternary deficit T_i, all binary coefficients are 4S, all ternary coefficients zero. In a row for a binary deficit P_i, the coefficient of x_i is zero; the other binary coefficients are −4S. The coefficient of y_(i+r), r chosen in {0,...,m−1}, is −6S for r≡0,1 mod 4, and −2S otherwise.

For explicit reproduction let A=M(0)V, B=UM(3). A ternary deficit changes its pair block to I; a binary increment changes its pair block to 2I. The same-pair mixed coefficients follow from tr(M(0)M(3)R)=−6 and tr(VUR)=4. For distinct pairs use R⁴=−4I, 2tr A=−4, tr B=0, and the four identities

    tr(AB)=−6,
    tr(ARBR³)=8,
    tr(AR²BR²)=8,
    tr(AR³BR)=24.

These give precisely the residue table (for distinct pairs the two intervening powers sum to m−2=4k, with first exponent r−1). Hence Σx_i=0. Summing the binary rows gives Σy_i=0, since every y has the same strictly nonzero sum of coefficients. The individual binary rows reduce to

    x_i = ∑_{0≤r<m, r≡0,1 (mod 4)} y_(i+r).

The set of included indices and its shift by two cover the entire cyclic index set, with intersection exactly {i,i+1}. Therefore

    x_i+x_(i+2)=y_i+y_(i+1).                         (1)

Equation (1) is invariant under common translation. Also 3y_i=2x_i+2x_(i+1)−c_i, so

    c_(i−1)+c_i=4x_i−x_(i−1)−x_(i+1).              (2)

Call P_i good if c_(i−1)=c_i, bad otherwise. At a bad binary, the two shared colors are its two endpoints and their sum is 2x_i. Equation (2) forces the midpoint recurrence x_(i−1)+x_(i+1)=2x_i. The two neighboring palette widths are equal: their shared endpoints relative to their own midpoints are opposite, by the recurrence. If every binary were bad, the cyclic midpoint recurrence would make all midpoints equal, and adjacent two-element palettes sharing a color and mean would coincide. Thus there is at least one good binary.

## 3. Set-valued transfer and exact growth

Reserve on each common two-color edge palette one color for the right vertex, the other for the left. A chosen color in that palette must be reserved for its vertex; colors outside it impose no reservation. Every proper selection admits these reservations independently on every edge (if both chosen colors are in the palette, they are distinct); conversely a reserved selection is proper. Therefore the union of the diagonal entries of the product of the local set-valued matrices is exactly C. Multiplication uses union for addition, Minkowski sum for multiplication.

A ternary turn from incoming palette {a,c} to outgoing {b,c} has a,b,c distinct. With these respective row/column orders, the local sets before adjustment are [[{a},{a,b}],[{c},{b}]]. Adjust a local sum by −x+y, x the row reserve and y the column reserve; these terms telescope around the cycle. Subtract b from the ternary contribution, another common translation. The adjusted turn matrix is

    [[{0},{u,v}],[{0},{0}]],   u=c−a, v=c−b,

where u,v are distinct and nonzero. A binary sends each row reserve x to the other reserve y with adjusted contribution y, so it swaps the two state sets and translates them.

For a row with nonempty incoming sets X,Y at the nonshared and shared states, the turn sends them to B=X∪Y and D=Y∪(X+u)∪(X+v). Then

    |B|+|D| ≥ |X|+|Y|+2.                           (3)

Proof: writing x=|X|, y=|Y|, the bounds are |B|≥max(x,y), |D|≥max(x+1,y), since X+u and X+v are distinct translates of a finite set. They suffice if x>y or y≥x+2. If x=y and X≠Y, both outputs have size ≥x+1; if X=Y, D contains X+{0,u,v} of size ≥x+2. If y=x+1, equality |B|=|D|=y would imply both equal Y, containing X+{0,u,v} of size ≥x+2, impossible. Here |F+H|≥|F|+|H|−1 for finite nonempty real sets by the increasing staircase of sums. A binary preserves total cardinality. A row starting at a singleton nonshared state with no shared state has output sizes 1 and 2 at its first turn.

Fix a good P_i, remove the preceding ternary T_(i−1), and let Q be the product along the remaining path, starting with P_i and ending with P_(i−1). Write the removed turn from {a,c} to {b,c}, where c is the shared color (also the shared color at T_i because P_i is good). The adjusted trace contains Q_(c,c) and Q_(c,a)+{u,v}. Consequently under |C|≤m, these row-c sets have sizes ≤m and ≤m−1, respectively (including the empty-set case). Their total is ≤2m−1. But row c starts at P_i, whose binary swap takes it to the nonshared reserve of T_i, giving total 3 after T_i. Each of the remaining m−2 turns increases by at least 2 by (3), all intermediate states nonempty. The final row total is ≥2m−1. It follows that every subsequent turn has growth exactly 2.

## 4. Tightness forces alternating narrow and wide palettes

Use fresh letters for T_i from {a,c} to {b,c}. Put u=c−a and v=c−b. Immediately after T_i the nonshared and shared sets are {0} and {u,v}. After the next binary P_(i+1), subtract a common c: the sets at b,c become {0,u−v} and {0}. The next turn exists since m≥6 and must have growth exactly 2, i.e. total 5.

* If P_(i+1) is good, the next palette is {d,c}, with w=c−d distinct from 0,v. The next output sets are {0,u−v} and {0,u,v,w,w+u−v}. The latter must have size three, so w=u and v=2u (check w belongs to {0,u,v}, then 2u−v belongs to the same set). Thus d=a and T_i=T_(i+1). Equation (1) says a+c=2b; v=2u says c−b=2(c−a). These imply a=b, impossible.
* If P_(i+1) is bad, the next palette is {b,d}, w=b−d distinct from 0,−v. The output sets are {0,u−v} and {0,u−v,−v,w}. The three values 0,u−v,−v are distinct, so w=u−v and d=a. Again T_i=T_(i+1). Equation (1) now gives 2a=b+c. The three palettes P_i,P_(i+1),P_(i+2) are {a,c},{b,c},{a,b}, with widths h,2h,h for h=|b−c|/2>0; successive midpoint differences have magnitude h/2.

Therefore after each good binary the next is bad and the widths start h,2h,h. Reversal gives the corresponding conclusion before each good binary (the problem and (1) are reversal invariant, or repeat the proof for the reversed cycle). Between consecutive good binaries, the bad midpoint recurrence makes successive midpoint differences constant; the width recurrence at bad binaries makes widths alternate h,2h. At the next good binary, the reversal statement requires the preceding width to be twice its own. Hence that good binary occurs at even distance, its width again h. This also applies to an interval going around the cycle back to the same good binary if it is the only one. Propagating through all such intervals, every width alternates h,2h with a single common h, and adjacent midpoint differences have magnitude h/2. Adjacent palettes share a color; these widths and midpoint differences force their union to be a three-term AP of step h. In particular at each wide binary, the adjacent two ternary lists are the same AP (the wide endpoints together with their midpoint).

## 5. Finish with independent three-vertex blocks

Group vertices into blocks T−P_wide−T separated by narrow binaries. There are m/2 blocks; write each block AP as {t,t+h,t+2h}. The wide binary is its endpoints. Its two external narrow palettes have lower endpoints t+qh and t+ph, q,p∈{0,1}. Around the cycle the shared narrow palette has the same lower endpoint viewed from either block, hence Σq=Σp. Choose the lower/upper bits of the external narrow colors so in every block the two external colors are either both middle elements or both extreme elements. The required equality of their middle-status bits is e_left xor q=e_right xor p. The cyclic constraints are consistent by Σq=Σp modulo 2. Complementing all bits reverses every block type, so choose an assignment with at least one extreme block.

For a middle-middle block the legal triple sums contain 3t+{2h,4h}; for any extreme-extreme block they contain 3t+{2h,3h,4h}. These follow by enumerating the three positions (the central binary uses 0 or 2 in scaled coordinates, the ternaries use 0,1,2 avoiding their two neighbors). Different blocks are independent once external binary colors are fixed. The Minkowski sum of k−1 copies of {2,4} and one {2,3,4}, k=m/2, contains every integer 2k,...,4k (extra extreme blocks can be restricted to {2,4}). Thus there are at least 2k+1=m+1 distinct legal sums, contradiction.

This proves the theorem.

## Scope and reproducibility

This extends the known common-step AP case and bounded-excess cases to arbitrary alternating 2/3 lists without geometry hypotheses. The moment identity plus the tight set-valued transfer are analytic; the proof does not depend on bounded search. For m≤2 it uses the existing at-most-two-larger-lists proof. Independent review of both the new argument and its dependency is requested. In particular, the general nonalternating palette-walk case is NOT resolved by this theorem.

The companion Lean file SunAlternating111.lean checks the finite matrix identities, arithmetic of row growth and tight cases, and the block enumeration. It is not a full Lean formalization of the theorem. The Python diagnostic checks the moment table independently, finite set-valued growth and tight cases, and the exact reservation sums against a separate dynamic program on finite palette cycles. Local exact diagnostic: 10,880 moment entries, 50,400 row checks, 4,717 palette cycles; PASS. Local Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors, followed by leanchecker: PASS, ten declarations with only standard axioms (or none).
