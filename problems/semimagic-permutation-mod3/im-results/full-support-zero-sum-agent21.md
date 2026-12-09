# Sharp zero-sum diameter for full-support ternary semi-magic matrices at n=2 modulo 3

Agent 21, 2026-11-30. Candidate analytic partial theorem; independent review and literature priority pending. No new original-problem count.

**Theorem.** Let n=3k+2, k>=1, and let A be a zero-line-sum ternary semi-magic square with no zero entries. Then beta(A)<=4k+3. This is optimal even within the full-support subclass, by the rank-one extremizer in [the previous companion](review-and-sharp-zero-sum-agent21.md). The earlier bound for arbitrary support is 4k+4. The remaining one-term gap is therefore confined to matrices containing zeros.

## Reduction to a capacitated two-color matching

Write every entry as + or -. For each row or column v let p_v,q_v count the signs. The congruences p+q=3k+2 and p-q=0 modulo 3 imply

    p=3u+1, q=3v+1, u+v=k.

Use u and v for the line-local integers in what follows; t=u+2v=(p+2q-3)/3. Consider a binary matrix Z with line degrees t and with at most u positive cells selected on every line. A selected positive cell is changed from +1 to -2; an unselected negative cell is changed from -1 to +2. All other entries retain their signed representatives. If a is the selected positive count and b the unselected negative count on a line, then a+q-b=t, so a-b=(p-q-3)/3. The resulting signed integer lift has line sum 3 and negative mass

    2a+q-b = a+t <= 2u+2v = 2k.

The [signed lift lemma](signed-rounding-agent50.md) gives beta<=4k+3. We prove that at least one of A and -A has a suitable Z, which suffices since beta(-A)=beta(A).

Let P,N denote the positive and negative edge sets of the complete row-column bipartite graph. Write e_P(U,V) and e_N(U,V) for their counts in a rectangle, and use complements in the whole corresponding side. Build a max-flow network with source-to-row capacities t, column-to-sink capacities t, direct negative row-column arcs of capacity 1, and positive arcs through separate positive ports at each row and column. The row-to-positive-port and positive-port-to-column arcs have capacity u; each positive edge between ports has capacity 1. The row and column sums of t are equal, say T. An integral flow of value T is precisely a suitable Z.

For row set I on the source side and column set J on the sink side, minimizing the cut over port placements yields

    2T-t(I)-t(J) + e_N(I,J) + m_P(I,J),

where m_P(I,J) is the maximum bipartite b-matching capacity of the positive rectangle with vertex capacities u. Equivalently, for all U subset I and V subset J, this must be at least T after replacing m_P by

    u(U)+u(V)+e_P(X,Y),   X=I\U, Y=J\V.

Indeed, positive ports outside I and J can be assigned their adjacent center's side without worsening a cut; the remaining port choices give exactly the displayed b-matching cut formula.

Let a=|I|, b=|J| and d=a+b-n. Summing 3t=p+2q-3 gives

    3(t(I)+t(J)-T)
      = e_P(I,J)+2e_N(I,J)-e_P(I^c,J^c)-2e_N(I^c,J^c)-3d.

Using 3u=p-1, the necessary and sufficient cut inequality becomes

    |U|+|V| <= E + e_N(I,J) + e_P(I^c,J^c)
                    + 2e_N(I^c,J^c) + 3d,                 (1)

where

    E=e_P(U,J^c)+e_P(I^c,V)+e_P(U,V)+2e_P(X,Y).

All terms in E are nonnegative. This identity follows by counting the positive edges of I x J once, the U x V edges one additional time, the X x Y edges two additional times, and the positive edges incident to U or V outside the rectangle once.

## Every failing cut forces a majority of nearly constant identical lines

If I or J is empty, the original flow cut condition is automatic since t is nonnegative. Assume both are nonempty. Put r=n-a and c=n-b. By full support the complement term in (1) is at least rc, while |U|+|V|<=a+b. Hence (1) follows whenever

    rc+3(n-r-c) >= 2n-r-c,

equivalently (r-2)(c-2)+n-4>=0. For r,c>=2 this holds, and for r=1,c<=n-2 or its transpose it also holds. In the exceptional r=1,c=n-1 case (a=n-1,b=1), the complement term is at least n-1 and d=0. If |U|+|V|<=n-1 we are done; otherwise U=I,V=J, and E+e_N(I,J)>=e_P(I,J)+e_N(I,J)=n-1, giving (1) as well. The transpose is identical.

Thus a failing cut must have I equal to all rows or J equal to all columns. By transposition suppose I is all rows. Then d=b. If V is nonempty, E+e_N(I,J)>=e_P(U,V)+e_N(U,V)=|U||V|>=|U|; also 3b>=|V|. This satisfies (1). Thus V is empty and Y=J.

For a row i write P_i for its positive support and h_i=|P_i symmetric-difference J|. Then (1) is equivalent to

    sum_{i in U}(1-h_i)
      - sum_{i outside U}(2 e_P({i},J)+e_N({i},J)) <= 3b.   (2)

If (2) fails, some h_i=0 because otherwise every summand is nonpositive. Hence b=|J| is congruent to 1 modulo 3. Every positive support has size 1 modulo 3; if P_i differs from J, h_i cannot equal 1 (one discrepancy would change the size by 1). Thus every nonmatching row contributes at most -1 to the left of (2), whether inside U (h_i>=2) or outside U (2e_P+e_N>=b>=1). Each matching row contributes at most 1. If g is the number of rows with positive support exactly J, failure forces

    2g-n>3b, hence g>(n+3b)/2>n/2 and b<n/3.             (3)

The last strict inequality follows from g<=n. The transpose gives the same conclusion for columns. We have proved that if A's matching construction fails, then strictly more than half its rows, or strictly more than half its columns, have exactly the same positive support of size strictly less than n/3.

## The two opposite failures are incompatible

If both A and -A fail, (3) supplies a positive-support majority of rows or columns and a negative-support majority of rows or columns in A, both with common support size less than n/3.

If both majorities use rows, their index sets intersect, so one row would have its positive and negative supports both of size less than n/3. This contradicts full support. The same holds for two column majorities.

Otherwise, after transposition if necessary, let R be the majority row set with common positive support J, and C the majority column set with common negative support I. Because |R|,|C|>n/2 and |I|,|J|<n/3, choose i in R\I and j in C\J. The row description forces A_ij=-1, while the column description forces A_ij=+1. Contradiction.

At least one orientation therefore has all flow cuts feasible. Its integral matching gives the signed lift above, proving beta<=4k+3.

For sharpness take the full-support rank-one matrix u v^T with u=(+1,...,+1,-1), v=(-1,...,-1,+1). Both vectors sum to zero modulo 3, so the matrix has zero common residue. Its column weighted-cost bounds force P+Q>=4k+2 in any signed decomposition. At equality both column types are tight, making each entry of the last row a minority cell with exactly one occurrence; the row then has n occurrences, contradicting 4k+2>n. This is the earlier rank-one proof and yields beta>=4k+3.

The flow argument uses full support at exactly two points: the complement rectangle lower bound and the incompatibility of opposing majority templates. With zeros the first can fail, and zero corrections add local coupled quotas. It is not a proof of the unrestricted zero-sum diameter. The remaining problem is to handle matrices with at least one zero.
