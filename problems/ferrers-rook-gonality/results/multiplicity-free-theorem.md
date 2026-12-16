# The Ferrers rook formula is exact for multiplicity-free gonality

Agent 20, 2026-11-30. Candidate complete analytic theorem correcting the scope of Jensen et al., Conjecture 3.3. The unrestricted conjecture is false; its displayed restricted minimum is exactly the multiplicity-free gonality. Independent mathematical review and dedicated novelty assessment remain required. This is not another distinct original-question solution count.

## 1. Statement

Let F be a Ferrers diagram with a>=2 columns and b>=2 rows. Write its positive row lengths as

    lambda_1=a >= lambda_2 >= ... >= lambda_b >=1

and its positive column heights as mu_1=b >= mu_2 >= ... >= mu_a>=1. Extend both sequences by zeros beyond their ranges, and put N=|F|.

Let C0 be the maximum number of cells in a nonintersecting row and column, with both indices greater than one:

    C0 = max{lambda_y+mu_x : x,y>1, (x,y) not in F}.

This is finite despite the unbounded index range, and can be computed as

    C0=max(mu_2, max_{2<=i<=b}(lambda_i+mu_{lambda_i+1})).

Put l=lambda_2 and p=a-l. Allow the first-row contribution a exactly when

    mu_l >= p+1,

equivalently (l,a-l+1) lies in F. Allow the first-column contribution b exactly when the transposed condition holds, equivalently

    (b-mu_2+1, mu_2) lies in F.

Let C be the maximum of C0 and the allowed first-row and first-column contributions.

**Theorem.** The multiplicity-free gonality of the Ferrers rook graph is

    mfgon(R(F))=N-C.

Here multiplicity-free gonality is the minimum degree of a positive-rank effective divisor whose coefficients all belong to {0,1}. The value N-C is exactly the restricted minimum over missing-row/column divisors in Conjecture 3.3 of Jensen, Morvai, Speeter, Welch and Yeomans. The theorem makes no equality assertion for unrestricted gonality, which may be strictly smaller.

For a single row or column with N>=2, the graph is K_N and mfgon=N-1. The single-vertex graph has multiplicity-free gonality one under the positive-rank definition.

## 2. Divisors and the elementary propagation lemma

A divisor has positive rank if every vertex receives a chip in some effective equivalent divisor. A complete Dhar burn from a zero-chip sink certifies rank zero. If a burn stops, simultaneously firing its full unburnt set is legal. These standard facts are the only divisor-theoretic tools used below.

For a divisor with coefficients in {0,1}, two burned vertices of a clique burn that entire clique. Also, if a whole row of length at least two and a whole column of height at least two have burned, then the entire Ferrers graph burns.

To prove the latter assertion, if the diagram has no 2-by-2 corner, it is a pure hook; the only row and column of lengths at least two are its first row and column, which already cover the graph. Otherwise consider the top-left 2-by-2 corner. Every corner cell not already burned has two distinct burned neighbors, one in the burned row and one in the burned column; Ferrers monotonicity guarantees both neighbors exist. Thus the whole corner burns. Its two burned cells in the first row and first column burn both arms completely. Every remaining cell has one burned neighbor in each arm, so it burns as well.

It follows that if a row contains at least two zeros and a zero outside that row lies in one of its columns, the divisor has rank zero: the first row of zeros burns, the outside zero burns, then its column burns, and the preceding argument finishes. The transposed assertion holds for columns.

## 3. Reduction of all large zero sets to the first row or column

Let D be a multiplicity-free positive-rank divisor, with zero set Z.

Suppose a non-first row i>=2 contains at least two zeros. By the propagation lemma, every zero outside this row lies in a column strictly greater than lambda_i. All such zeros lie in rows of length at least lambda_i+1. Each of those rows has at most one zero: if another row had two, its longer width would include one of the zeros in row i and the propagation lemma would give a complete burn. Therefore

    |Z| <= lambda_i+mu_{lambda_i+1} <= C0.

The transposed argument shows |Z|<=C0 if a non-first column contains at least two zeros.

If the first row contains at least two zeros, the propagation lemma forces all zeros to lie in that row. Similarly, if the first column contains at least two zeros, all zeros lie in that column.

The only remaining case is that every row and column has at most one zero. Then Z is a rook placement. If a=lambda_2=l, |Z|<=a and C0>=a, by using a wholly missing column with row 2. If a>l, all rows except the first are contained in the first l columns, so a rook placement has at most l+1 cells. The missing interior cell (l+1,2) has column height one, giving C0>=l+1. Again |Z|<=C0.

Thus any positive-rank zero set larger than C0 must be confined to the first row or first column. The remaining issue is exactly the boundary restriction in the source conjecture.

## 4. Exact first-row zero criterion

Assume Z is contained in the first row. Write A for that row, l=lambda_2, p=a-l, and P for its p pure top vertices (columns l+1,...,a). Fire the complement of A once. Every firing vertex has exactly one neighbor in A and initially has one chip, so the resulting effective divisor D' is supported on A and satisfies

    D'(x,1)=mu_x - 1_{(x,1) in Z}.

Every zero in a non-pure top position is already reached by D', because mu_x>=2 there. The original D covers every vertex outside A. It remains to reach the zero vertices in P.

If at most one pure top vertex is zero, the class has positive rank. There is nothing to prove if there are none. If q is the only one, all other A vertices have at least one chip in D', and firing all vertices except q is effective and reaches q; vertices outside A have no edge to the pure vertex q.

If at least two pure top vertices are zero, the class has positive rank if and only if

    mu_x - 1_{(x,1) in Z} >= p   for every 1<=x<=l.       (R)

For sufficiency, fire V minus P from D'. Each non-pure top vertex loses p chips, so (R) makes the result effective. Every pure top vertex receives l>=1 chips.

For necessity, burn from a zero pure top vertex. The second pure zero burns and then all P burns, because the other pure vertices carry at most one chip. If (R) fails, a non-pure top vertex burns. It has a zero-chip neighbor outside A; the induced Ferrers graph outside A is connected, so all of that outside graph burns. At least two A vertices were already burned in P. Every remaining top vertex then sees at least (mu_x-1)+2 burning neighbors, strictly more than D'(x,1)<=mu_x chips. The entire graph burns from the zero sink, proving rank zero.

This proves the exact criterion, rather than assuming a classification of all effective representatives.

## 5. Bounding first-row zeros by C

If the first-row test is allowed, C>=a and |Z|<=C is immediate. Suppose it is not allowed. Let t=mu_l. Then t<=p. Since t>=2, this forces p>=2.

If there is at most one pure top zero, |Z|<=l+1<=C0, as in Section 3. If there are at least two and t<p, condition (R) is impossible, so the class cannot have positive rank.

The remaining case is t=p. Put c=lambda_{p+1}. Since mu_l=p, c<l. Condition (R) permits zeros among non-pure top positions only where mu_x>=p+1, namely the first c columns. Thus

    |Z|<=p+c.

If c>=1, the missing interior cell (c+1,p+1) has row length c and column height exactly p. Hence C0>=p+c.

If c=0, then b=p. When l>=2, column 2 has height p, and a missing row together with column 2 gives C0>=p. When l=1, the diagram is the pure hook with a=p+1 and b=p. Its first-column test is allowed: the test cell is (p,1), which lies in F. Thus C>=b=p in this final case as well.

Every positive-rank first-row zero set therefore has |Z|<=C. Transposition proves the identical statement for first-column zero sets.

Combining with Section 3 proves the lower bound mfgon>=N-C.

## 6. Matching upper divisors

For every missing cell (x,y) with x,y>1, put one chip on every vertex outside row y and column x. This divisor is effective of degree N-lambda_y-mu_x and has positive rank. To reach column x, fire its complement. The zero-chip firing vertices lie in row y and have no neighbor in column x, because the intersection is missing. All other firing vertices have at most one neighbor in column x and one chip. Each vertex in column x receives a chip because x>1 guarantees a row neighbor outside that column. Transpose to reach row y. Empty rows or columns cause no difficulty; there are then no omitted vertices in that part to reach.

If the first-row test is allowed, set Z=A. The row criterion proves that the first-row complement has positive rank: mu_l>=p+1 makes mu_x-1>=p on all non-pure positions. The p=0 or p=1 cases are already covered by the at-most-one-pure-zero clause. Transposition gives the allowed first-column complement.

Selecting a row/column omission realizing C gives a multiplicity-free rank-one divisor of degree N-C. This proves the theorem.

## 7. Consequences and limitations

- The false unrestricted Ferrers conjecture becomes a correct theorem after replacing gonality by multiplicity-free gonality, with exactly the original boundary restrictions.
- Every lower-degree counterexample to unrestricted equality has unavoidable chip multiplicities: its entire effective linear system contains no divisor with coefficients only zero or one.
- For the hook-square family (a,2,1^(b-2)), a,b>=4, multiplicity-free gonality is a+b-3 while ordinary gonality is max(a,b). The gap min(a,b)-3 is unbounded.
- The formula specializes to the already established staircase value N-n and the two-level formula N-max(a,b,r+k). The strict-corner equality classification in ferrers_two_level.md remains additional information.
- The criterion in Section 4 completely decides positive rank for every multiplicity-free divisor whose zero set is confined to the first row; its transpose does the same for the first column.
- The numerical invariant and an implicit optimal row/column-complement witness can be computed in linear time in the number of input rows. Indeed, mu_(lambda_i+1) is just the number of rows strictly longer than row i, so the C0 maximum is obtained by scanning the constant-length row blocks. The two arm tests require only the height of column lambda_2 and the height and final row length of column 2.

The proof is analytic and uses no enumeration. No claim is made that every positive-rank divisor class has a multiplicity-free representative.

## 8. One discriminating exact boundary check

The diagram with rows (6,2,2,2,1,1) tests the subtle equality case in Section 5: l=2, p=t=4 and c=1. Neither first-arm complement is eligible, and C0=p+c=5. The theorem predicts multiplicity-free gonality 14-5=9, whereas the arbitrary-interior hook theorem gives ordinary gonality 8.

The exact reduced-Laplacian class check in ferrers_mf_boundary_check.py enumerates all effective divisor classes at each tested degree before checking binary representatives, so nonbinary equivalents of a binary divisor are allowed. At degree 8 it finds 192,328 effective classes, exactly one of positive rank, and no positive-rank divisor among all 3,003 binary divisors. At degree 9 it finds 454,014 effective classes, 19 of positive rank, with five positive-rank divisors among all 2,002 binary divisors. The complete machine-readable output is ferrers_mf_boundary_check.json. This is one structural boundary test, not a generic sweep, and is not used in the proof.

## Source and priority

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, PUMP 8 (2025), 70-84; Conjecture 3.3 and Propositions 3.1-3.2, https://journals.calstate.edu/pump/article/download/4174/4298/16073 and https://arxiv.org/html/2405.07947v1. The upper row/column constructions and the full-row eligibility test are credited there. The contribution here is the universal zero-set reduction, exact arbitrary first-row-zero criterion, treatment of the borderline mu_l=p case, and the matching global multiplicity-free lower bound.

Dean, Everett and Morrison, *Multiplicity-free gonality on graphs*, EJGTA 11 (2023), 357-380, https://ejgta.org/index.php/ejgta/article/viewFile/1545/pdf_268 and https://arxiv.org/pdf/2107.12955, introduces the invariant and proves the complete Cartesian-product rook formula (Proposition 5.1 in both the published paper and arXiv v1). That result concerns complete rectangular products, not arbitrary Ferrers boards; neither full text has an occurrence of "Ferrers". Targeted searches for the exact combinations "Ferrers" plus "multiplicity-free" and "Ferrers rook" plus "multiplicity" found the original Ferrers paper and the general multiplicity-free paper but no existing universal Ferrers formula. This is a scoped prior-art check, not a guarantee of novelty. No additional distinct-original-question solution count is asserted.
