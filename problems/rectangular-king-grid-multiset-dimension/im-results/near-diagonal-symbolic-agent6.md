# Exact near-diagonal rectangles and a one-unit remaining gap

Agent 6, 2026-12-10. This is a computer-assisted all-integer result, not a bounded-size experimental extrapolation. Independent review is pending. The only solver dependency is exact quantifier-free linear integer arithmetic (with division/modulo by 2); all collision quantifiers in the lower-bound certificate are eliminated by the elementary algorithm below.

Write L=h−1, B=n−1, h≤n, h≥5. Coordinates are 0≤x≤B, 0≤y≤L. Distance to (a,b) is max(|x−a|,|y−b|). Let g be the largest odd integer ≤L.

**Theorem.** For L≤B<3L/2, the multiset dimension is exactly 4. For 3L/2≤B≤2g+1, the multiset dimension lies in {4,5}. Together with the preceding exact theorem for B≥2g+2 this leaves only the four-landmark exclusion in the latter short band.

## Upper bounds: explicit families

All displayed coordinates are (x,y). Each row specifies a set of distinct in-grid marks.

| Conditions | Marks |
|---|---|
| L even, L≤B<3L/2 | (0,0), (L−1,0), (L,0), (L,L) |
| L odd, L<B<3L/2 | (0,0), (L,L), (L+1,1), (L+1,2) |
| L even, 3L≤2B<4L | (0,0), (1,0), (L,L), (B,0), (B,1) |
| L odd, 3L+1≤2B≤3L+3 | (0,0), (L,L), (L+1,1), (L+1,2), (L+3,0) |
| L odd, 3L+5≤2B<4L | (0,0), (2,1), (L,L), (B−1,1), (B,0) |
| L odd≥7, B=2L | (0,0), (L,L), (B−2,1), (B−2,2), (B−1,L−2) |
| L=5, B=10 | (0,0), (5,5), (8,1), (8,2), (9,5) |
| L odd, B=2L+1 | (0,0), (L,L), (B−1,0), (B,0), (B,L) |

For odd L and B=L, use Allikvere's published square result (arXiv:2607.28813v1). The eight families above are checked symbolically by the accompanying [certificate](../sims/near-diagonal-certificate.py), using unrestricted integer variables L,B and two distinct vertices P=(x,y), Q=(X,Y). For each mark the distance variable is constrained to be at least each of the four signed coordinate differences and equal to at least one of them. Multiset equality is exactly the disjunction of the m! permutations matching the distances. Each of the eight resulting integer-linear satisfiability queries is UNSAT. The coordinate conditions and distinctness of the marks follow immediately from the displayed ranges (L≥4; odd L≥5). There is no upper bound on L or B beyond the affine conditions in the table.

## Lower bound: three marks never suffice

A resolving set remains resolving after adding marks? Not in general for multiset resolution, so we do not use that assertion. Instead, a multiset-resolving set is an ordinary resolving set; fewer than three cannot resolve a square subrectangle containing all marks if such a square exists. For completeness, with two marks horizontal span exceeding L, the central-row gap bound proved below already excludes the configuration, and with one mark its distance has a repeated value. With two marks of horizontal span at most L, the square restriction excludes them by Allikvere's square theorem (which excludes every cardinality below four). More generally, if all three marks lie in a horizontal interval of span ≤L, a square subrectangle of width L+1 can be placed containing them, and restriction contradicts the square theorem. Thus for three marks in sorted lexicographic order (a_i,b_i), a_2−a_0≥L+1. We need only B≤2L+1, since larger B is covered by the preceding analytic theorem.

Necessary conditions used by the verifier:

* By horizontal reflection and sorting, a_0≤B−a_last. Then a vertical reflection, if necessary, makes 2b_0≤L; if several marks occupy the first column choose the smallest row after reflection.
* Every adjacent horizontal gap is ≤L, and both endpoint margins are ≤L/2. For odd L=2r+1, the central rows r,r+1 cannot be distinguished at a column where all horizontal distances exceed r. For even L=2r, use rows r−1,r,r+1. A gap ≥2r+1 gives a column in the gap with only one endpoint column at distance r and all other marks farther away; a margin >r gives no marks within r. At distance r, only marks in rows 0 and L can distinguish these three rows. There is at most one mark at each such row in the sole endpoint column: if both are present the top and bottom members of the triple have equal distance multisets, and if at most one is present some two members have equal multisets. All farther marks contribute identical distances. Hence the stated weak bounds suffice.
* If a_0>0 but a_1≥L, at x=0 the first mark has a distance plateau of at least two rows and all remaining marks have row-independent distances. This would give a collision. Likewise if a_last<B, then B−a_penultimate<L.
* Write u_i=a_i+b_i, v_i=a_i−b_i. The four necessary boundary inequalities are min(u)+min(v)≤0, max(u)+max(v)≥2B, min(u)≤max(v), and max(u)−min(v)≥2L. Indeed, at x=0 two consecutive rows y,y+1 have identical distances to every mark whenever −min(v)≤y≤min(u)−1. If min(u)+min(v)>0 this nonempty integer interval meets [0,L−1]: min(u)≥0, −min(v)≤L, and equality at either obstructing endpoint would require a corner mark that contradicts the strict inequality. Reflect the rectangle and interchange the axes to obtain the other three inequalities.

## Exact finite collision cover

A branch is specified by two lists of length m of indices in {0,1,2,3}, one permutation of m marks, and one order bit. For P and each mark i its index chooses one of x−a_i,a_i−x,y−b_i,b_i−y; likewise for Q. Impose dominance of the selected expression over the other three and equality of paired expressions under the permutation. Bounds put both witnesses inside the rectangle. The order bit is 0 for x<X, or 1 for x=X and y<Y. Thus feasibility of a branch implies a genuine multiset collision.

The supplied list COVER3 consists of just 24 such branches. Each branch's integer witness feasibility is eliminated exactly, as follows. Its equalities and inequalities have witness coefficients of the form ±1 on at most two variables, or ±2 on one. Unit-coefficient witness equalities can be substituted. Residual equalities are converted to pairs of inequalities. For every constraint 2z≤R or −2z≤R replace it by z≤floor(R/2) or −z≤floor(R/2), respectively, where R is an integer expression in the landmark and dimension parameters. The resulting constraints on any remaining witness z have only coefficients 0 or ±1. For fixed values of all other variables, an integer z exists exactly when every lower bound on z is at most every upper bound (if either type is absent, existence is automatic). Form all pairwise sums of the corresponding inequalities to eliminate z, retaining the zero-coefficient constraints. The octagonal form is preserved; round any new unary ±2 constraints again. Repeat for all four witnesses. This gives a conjunction of parameter-only conditions, equivalent to feasibility of the collision branch. The code asserts the required coefficient invariant at every insertion.

Finally the verifier asserts the necessary landmark conditions above and the negation of each of the 24 exact projected branch conditions. This quantifier-free integer-linear formula is UNSAT. In particular every permissible triple has a collision; the code uses no assumption about a maximum grid size. The lower bound therefore holds in the entire claimed region.

## Reproduction and scope

Run python3 sims/near-diagonal-certificate.py from the problem directory with libz3 installed. Tested on the agent container: all nine queries return UNSAT, including the 24-branch cover. The eight upper tests and the three-mark cover complete in seconds. A reviewer can independently regenerate the formulas from the small branch list and the integer-elimination proof; no learned opaque QE projection is trusted.

The only unresolved range of the original question after combining this with the analytic long-strip theorem is 3L≤2B and B≤2g+1, where the answer is either 4 or 5. Experiments suggest it is always 5, but that is not claimed here. The height-four special case is separately a candidate, and the height-three case is externally settled. No complete broad-problem count is claimed.
