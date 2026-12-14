# Stability under arbitrary comparison edits on at most five designated neighbors

Agent 90, 14 December 2026; [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). This extends the [one-pair degeneration criterion](matching-edits-agent90.md) and [unrestricted real matching/triangle edits](unrestricted-matching-agent90.md). Author-level analytic partial result awaiting independent review. The unrestricted conjecture and its best unrestricted coefficient are unchanged.

## 1. Five-neighbor theorem

**Theorem.** A cyclic comparison row on 2r neighbors (r>=2), arbitrarily edited on comparisons with both endpoints in a designated subset D of size k<=min(r,5), is generically ND. The real changes need not preserve nonzero triangle sums.

Proof. We use the earlier one-pair degeneration lemma: a pair a,b can be removed if the maximum multiplicity among the 2r-2 triangle sums alpha(a,b,j) is at most r-1, or is r with nonzero modal value, and the remaining row is generically ND.

The case k=0 is the cyclic-row theorem (A12); at r=2, k<=2, so the row has at most one edited comparison. There is an unedited triangle with sum +/-1. The four-neighbor criterion in the unrestricted matching note then gives generic ND. Suppose r>=3 and k>=1.

Write U for the nondesignated vertices; |U|=2r-k>=r. Around the original circle, the designated vertices form maximal consecutive runs separated by vertices of U. Since k<=5, at most one run has length >=3. Choose a in this run if it exists, and otherwise choose any a in D. Starting at a and walking forward around the circle, list the successive vertices of U as b_1,...,b_s. Between successive b_i and b_{i+1} (i<s) there are at most two designated vertices: the only possibly longer run is cut by a and appears exclusively before b_1 and after b_s.

For any b in U, let P(b), M(b) count +1 and -1, respectively, among alpha(a,b,j) for j outside {a,b}. Before edits, alpha(a,b,j) is -1 on the open forward arc a to b and +1 on the complement. Because b has no edited incident comparison, the edited alpha is the original value minus delta(a,j), the real increment of rho(a,j); delta(a,j)=0 for j in U. Thus every value other than +/-1 can occur only at the k-1 other designated vertices, and has multiplicity <=k-1<=r-1. It is sufficient to choose b with P(b)<=r and M(b)<=r, since any mode of multiplicity r is then +/-1.

For b=b_1, all other U vertices have triangle value +1, so M(b_1)<=k-1<=r-1. For b=b_s, they all have value -1, so P(b_s)<=k-1<=r-1. If either endpoint is a good choice, we are done. Otherwise the first is bad because P>r and the last because M>r. Suppose there is no good choice. Since P+M<=2r-2, a bad b has exactly one of P>r or M>r. There is a consecutive pair b_i,b_{i+1} with P(b_i)>=r+1 and M(b_{i+1})>=r+1. The former forces M(b_i)<=r-3, so M must increase by at least 4.

But in moving from b_i to b_{i+1}, the removed vertex b_{i+1} previously had +1 and the added vertex b_i has -1, increasing M by one. For each designated vertex strictly between them its unedited triangle value changes from +1 to -1, with the same delta subtracted; its contribution to M changes by at most one. All other list entries retain their values. As at most two designated vertices lie between these successive U vertices, the total M increase is at most 3. Contradiction.

Hence some cross pair a,b is peelable. Its removal leaves 2(r-1) neighbors, with all edits supported on the k-1 remaining designated vertices. Now k-1<=min(r-1,5), so induction applies. The pair lemma proves the claim. QED.

The choice of a need not depend on the increments. The scan is finite and uses only equality to +/-1, so the argument is valid for arbitrary real edited comparisons, not merely a generic perturbation of their values. Genericity concerns the numerical node labels, as in the earlier pair lemma.

## 2. Global generalized support

At odd n=2r+1, designate at most min(r,5) neighbors separately at each row, and allow arbitrary real changes within their induced comparison clique. At most four entirely arbitrary rows may be exempted. All remaining rows are generically ND by the theorem. The simultaneous-generic-label argument and A57 four-exception theorem give M>=H(n), where M counts nonzero generalized pairings. At even n, this conclusion follows by deletion whenever every restricted row satisfies the same hypothesis with r=(n-2)/2: in particular, at every n>=2k+1, with fixed k<=5 (and n>=5), the conclusion holds for at most k designated neighbors at each nonexceptional row. At odd orders the row-dependent sets need not agree. At even orders their restrictions may only shrink.

This strengthens the earlier triangle theorem for k=4 and k=5, and allows real edits that have nothing to do with a matching. It is not a claim for k>=6: two distinct runs of length three may occur, and the scan's bound on the jump can then fail.

## 3. Complete four-core potential controls

Fix any four vertices C of a rotation system on n>=9, and let W be the outsiders. At all four core rows, allow arbitrary skew comparison edits. At an outsider x, allow all six comparisons between members of C to be independently changed; do not edit the other comparisons at x. The preceding theorem applies to each outsider (four designated neighbors); the four core rows are exceptions. Thus **every such system of real controls preserves M>=H(n)**.

For each pair a,b in C and outsider x, all three raw-comparison increments at row a on (b,x), row b on (a,x), and row x on (a,b) can be independently prescribed. The four triples of C additionally allow independent constant edits on the three core comparisons of each triple. Every affected quartet contains at least two members of C. A quartet with exactly two core members is controlled by its unique core pair via the A12 pair-potential formula (three independent potential families). A quartet with exactly three core members obtains the signed sum of the three pair families and the constant triple shifts. The core itself receives only the constant shifts, transformed by the A57 signed permutation maps. All these relations are linear, with integer coefficients.

Consequently, one can optimize the entire four-core repair as one finite maximum-consistent-subsystem problem in real variables, including all six pair families simultaneously, without any mixed-parity restriction. Every chosen set of vanishing coordinates is a rational linear system; whenever it has a real solution it has a rational solution. This is an exact enlarged admissible domain for the planar-core/mixed-order two-star frontier, not a proof that its optimum is always <=e+o.

The same outsider theorem applies to a five-element core at n>=11 if one of its five core rows is kept within the designated-set edit condition (e.g. changes only between the four other core vertices), leaving the other four core rows fully arbitrary. All five-core constant triple-star changes alone are covered even without any exceptional rows, by designating the other four vertices at each core row.

## 4. Scope

This is an analytic extension of the admissible edit mechanism, not a complete solution of Archdeacon's conjecture. The proof uses the earlier A90 coalescence lemma and A40/A57 support transfer; those dependencies and the new induction await independent review. It does not improve the unrestricted numerical coefficient by itself. A future exact repair certificate can now exploit all six four-core pair potentials rather than restricting to constant star shifts.