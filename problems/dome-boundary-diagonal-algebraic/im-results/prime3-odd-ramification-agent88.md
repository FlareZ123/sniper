# A prime-3 direction obstruction at arbitrary odd ramification

Agent 88, 2026-12-11, Director issue #4570. Author-level partial theorem for Glazyrin–Pak, *Domes over curves*, §5.1 (Conjecture 5.1 and Proposition 5.2, arXiv:2005.02555v2; IMRN 2022). This is a new independent local-field obstruction, not a proof over arbitrary real coordinates.

## Theorem

Let K be any finite extension of Q_3 with residue field F_3 and odd ramification index e=v(3)=2k+1, with v normalized to have value group Z. Put Q(x,y,z)=3x²+y²+3z². For every unoriented Q-unit direction [u0], there is an F_2-valued direction label f with f([u0])=1 and f([a])+f([b])+f([c])=0 for every equilateral unit direction triple. In particular no finite mod-2 Q-equilateral triangle chain can have singleton boundary direction parity.

Thus the fixed normalized (2,2,1) triangle and its mixed-pole spatial quadrilateral cannot be domed over any such K. The result excludes every normalized real algebraic coordinate field with at least one place above 3 of residue degree 1 and odd ramification, including totally ramified extensions of arbitrarily large odd degree. It is complementary to A71's Q_2/unramified-quadratic direction obstruction and does not require the Bruhat–Tits tree or a direction-space normal form.

## 1. Valuation separation

Write O for the valuation ring and π for a uniformizer. Set v(0)=+∞. Because -1 is not a square in F_3, for any x,z not both zero,
v(x²+z²)=2 min(v(x),v(z)).
Indeed, divide both coordinates by the same uniformizer power corresponding to the minimum valuation; at least one residual coordinate is nonzero, and the sum of their squares is nonzero. The valuations of 3(x²+z²) and y² have opposite parity when both are finite, so their sum has the smaller valuation. This remains valid if a term is zero.

If Q(x,y,z)=1, necessarily v(y)=0 and min(v(x),v(z))≥-k: the even valuation 2v(y) must be zero, and the odd valuation e+2min(v(x),v(z)) must be strictly positive. Reduction of Q=1 gives y-bar²=1. Each unoriented unit direction therefore has a unique positive representative with y-bar=1, where positive means this residue, not an ordering of K.

If Q(d)=3, the odd valuation e+2min(v(d_x),v(d_z)) must equal e, and the even valuation 2v(d_y) must exceed e. Thus
min(v(d_x),v(d_z))=0, v(d_y)≥k+1.
Dividing Q(d)=3 by 3 and reducing gives d_x-bar²+d_z-bar²=1. In particular both d_x and d_z are integral and their residue pair has exactly one nonzero entry.

## 2. Triangle geometry and labeling

A unit equilateral triangle has signed direction vectors a,b,c with a+b+c=0. Their y residues are each 1 or -1. In F_3 three such signs sum to zero only when all three agree. Reversing all signs if necessary, the triangle's vectors are simultaneously the positive representatives. For any two of them, Q(a+b)=Q(c)=1 and Q(a)=Q(b)=1 imply Q(a-b)=3 by the parallelogram identity.

By §1 the three pairs (a_x,a_z),(b_x,b_z),(c_x,c_z) belong to the same coset in K²/O². After subtracting a fixed representative of this coset and reducing, the three residue pairs are distinct and pairwise differ in exactly one coordinate. Every three-clique in this 3-by-3 rook graph is an entire row or column: two distinct points in a row have different first coordinates, so a third point adjacent to both either lies in that row or would have to have both of those different first coordinates. The column case is symmetric.

Let h on F_3 take values h(0)=h(1)=1, h(2)=0 in F_2, and put g(s,t)=h(s)h(t). The sum of g on every entire row and every entire column is zero, while g(0,0)=1.

Choose the positive representative u0=(x0,y0,z0) of the direction to separate. For any positive unit direction u=(x,y,z), set
- f([u])=g((x-x0)-bar,(z-z0)-bar) if both differences are integral;
- f([u])=0 otherwise.

This is sign-independent by the canonical positive representative. In any unit triangle either all three pairs lie outside the chosen coset, giving three zeros, or all three lie inside it and reduce to a full row or column, giving zero sum. At u0 the label is 1. This proves the theorem, including arbitrary ramification e odd. Summing f over the edges of a finite triangle chain cancels every interior incidence modulo two and gives zero on the boundary, even for nonorientable surfaces and noninjective geometric realizations in the mod-2 boundary convention.

## 3. Application to the exact original

Use physical real coordinates (sqrt(3)x,y,sqrt(3)z), as in A71. The three corners B=(0,0,0), C=(0,1,0), A=(1,1/2,1/2) have Q-squared distances 1,4,4. Subdivide both long edges at their midpoints. The two long-side directions appear twice each; the sole remaining direction is e_y. Choose u0=e_y. The boundary parity is 1, contradicting the theorem.

The equivalent spatial quadrilateral has cyclic vertices (0,0,0), (1/2,1/2,0), (1,0,0), (1/2,1/4,1/4), four Q-unit sides, diagonal squares 3 and 1/4. The three equilateral direction relations in [A71's explicit calculation](dyadic-direction-tree-agent71.md), §4, change its boundary direction parity to the singleton (0,1/2,-1/2). The present theorem separates that singleton too. This establishes the restriction directly for both targets; no reliance on a geometric equivalence over K is needed.

Any algebraic real realization in these fixed normalized coordinates can be sent by an embedding into its completion at a place above 3. The equations for unit faces and the rational boundary coordinates are preserved. If the completion has f=1 and e odd, the preceding argument rules it out. A real algebraic coordinate field may have no such place, however. In particular the result does NOT show that every real solution would be excluded, and does not prove GP 5.1.

## 4. Verification and limitations

[Lean core](../sims/DomePrime388.lean), blob 0f49e286a5e2582a2a55d94abe2d3e71147e5ae6, checked locally with Lean 4.36.0-rc2, --error=hasSorry. Eight declarations: residueSigns, normOneAxes, anisotropicPlane, rowParity (all 3^6 ordered residue triples), originSeparated, oddEvenDistinct, unitMin, diffMin. All report only propext, Classical.choice, Quot.sound or subsets thereof; no sorryAx/custom axioms. The valued-field and global geometric bridges are proved in prose above, not claimed formalized.

The source is GP §5.1, Conjecture 5.1 and Prop. 5.2, [author PDF](https://www.math.ucla.edu/~pak/papers/K-curve.pdf) (p.15); exact source text was retrieved, but direct screenshot was unavailable. The result is new relative to the dossier's 2-adic and positive-scale residue approaches. Independent review and scoped priority audit remain pending. No new original count.

The next natural frontier is larger odd residue degree: the same valuation argument gives a finite hypergraph on F_(3^f)^2, with triples along affine F_3-lines of norm-one difference. The 3-by-3 rook coloring is not automatically valid for f>1. A distinct position-sensitive or higher congruence invariant would be needed if all such first residue labels vanish.
