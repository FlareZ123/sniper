# Exact nonzero-residue full-support diameter at orders divisible by three

Agent 21, 2026-11-30. Candidate analytic companion, independent review and literature priority pending. No new original-problem count.

**Theorem.** For n=3k, k>=2, the maximum beta over full-support ternary semi-magic matrices with nonzero common residue is exactly 4k. For n=3 the full-support maximum is 3. The unrestricted maximum is between 4k and 4k+1 for k>=2. Moreover the upper bound 4k holds for matrices with at least one zero on every row and column. The remaining one-term gap concerns only mixed support (at least one full line and at least one zero cell).

We use [the signed-rounding and lift lemmas](signed-rounding-agent50.md) and the [two-color b-matching cut identity](full-support-zero-sum-agent21.md). Negation lets us assume the matrix A has common residue 1.

## General full-support cut identity

Suppose the signed representatives have positive count p=3u+r and negative count q on each line, with r=1 or 2 fixed. Use integer target sum S=2r. Choose a binary matrix Z of line degrees t=(p+2q-S)/3, with at most u positive selected entries per line. Exactly as in the earlier full-support theorem, change selected positives to -2 and unselected negatives to +2. This gives integer line sum S and negative mass N=a+t<=u+t, where a is the selected positive count.

The capacitated matching network has source-to-row and column-to-sink capacities t, direct negative arcs of capacity 1, positive arcs of capacity 1 between sign ports, and each sign-port arc has capacity u. All row and column totals t agree. Integral flow feasibility is equivalent to all cuts passing. For row set I on the source side, column set J on the sink side, choose positive port cuts U subset I and V subset J, and put X=I\U, Y=J\V, R=I^c, C=J^c. Write e_P, e_N for positive and negative rectangle counts, d=|I|+|J|-n. The cut condition is

    r(|U|+|V|) <= W + S d,                              (1)
    W=e_P(U,C)+e_P(R,V)+e_P(U,V)+2e_P(X,Y)
        +e_N(I,J)+e_P(R,C)+2e_N(R,C).

Indeed the positive-port cut has capacity u(U)+u(V)+e_P(X,Y). Multiply the standard max-flow cut inequality by 3, use 3u=p-r and 3t=p+2q-S, and count positive entries once in I x J plus the listed surplus terms. This is the identity proved in the earlier full-support note with r=1,S=3; the algebra is identical for arbitrary r,S.

We seek either an S=2 lift of -A (p=3u+1, q=3v+2, u+v=k-1, t=u+2v+1), giving N<=2k-1, or an S=4 lift of A (p=3u+2,q=3v+1, u+v=k-1,t=u+2v), giving N<=2k-2. Both yield beta<=4k.

## If the S=2 orientation fails, it has a strong template majority

Apply (1) with r=1,S=2 to -A. If I or J is empty, the underlying matching cut passes by t>=0. Let a=|I|, b=|J| and c1=n-a,c2=n-b. The complement term is at least c1*c2. Its contribution plus 2d exceeds a+b by c1*c2-c1-c2. Thus if c1,c2>=2, (1) passes. If one equals 1 and the other is positive, the shortfall is exactly 1; unless U=I,V=J the left is smaller by at least 1, and in the remaining case e_P(U,V)+e_N(I,J)=ab>=1 fills the shortfall. Consequently every failing cut has I all rows or J all columns.

Transpose if necessary so I is all rows. Then d=b. If V nonempty, W>=|U||V|, and 2b>=|V|, so (1) passes. Hence V is empty, Y=J. For row i let P_i be its positive support and h_i=|P_i symmetric-difference J|. The failing inequality is

    sum_{i in U}(1-h_i)
       - sum_{i outside U}(2e_P({i},J)+e_N({i},J)) > 2b.

There must be an exact template row P_i=J, so b=1 mod 3 and b>=1. Every nonmatching row has h_i>=2, since its positive count is also 1 mod 3. Matching rows contribute at most 1, and nonmatching rows at most -1, whether inside or outside U. Thus if g rows have P_i=J,

    2g-n>2b.

In the original A, after a possible transpose, there are g=n-h identical rows, each positive except on the same negative support of size b, with

    b>=1, h<n/2-b, g>n/2+b.                             (2)

Here h>=2: h=0 contradicts the nonzero column residue, and h=1 would force the last entry of each negative-template column to be zero (the first n-1 negative entries already sum to 1 modulo 3). This contradicts full support. In particular S=2 cannot fail at n=3 or 6. In what follows n>=9 is a multiple of three.

## Under (2), all S=4 cuts of A pass

For this orientation r=2,S=4. Fix a column partition V,Y,C with sizes v,y,c and v+y+c=n. For an individual row i let p_V,p_Y,p_C and q_V,q_Y,q_C count its two signs on those parts. Rearranging (1), the cut deficit is the sum of row contributions minus 2v+4y. A row placed in U, X, R contributes respectively

    M_U=2-v-p_C-q_Y,
    M_X=-y-p_Y-q_V,
    M_R=4-c-q_C-p_V.

Indeed the deficit is 2|U|+2v-W-4d; assign its 4n term rowwise and collect the three row types in W. Therefore it is sufficient to prove

    sum_i max(M_U,M_X,M_R) <= 2v+4y.                    (3)

Each row has at least two positives and one negative; each column has at least two positives. On each of the g template rows the total positive count is p0=n-b>n/2+h.

### c>=4

If v>=2 all three contributions are nonpositive. If v=0,y=0, M_U=2-p_C<=0 as well. If v=0,y>=1, each row contributes at most 2, so only y<n/2 can threaten (3). On template rows p_C>=p0-y>h, hence M_U<=1-h<=-1, M_X<=-1, and M_R<=4-c<=-1 because c=n-y>n/2 and n>=9. If y=1, every row has p_C>=1, so even the other h rows contribute at most 1 and the sum is negative. If y>=2 and n>=12, c>=7; when h>=3 each template row contributes at most -2, while the other rows contribute at most 2, giving a negative sum. If h=2 the weaker -1 bound gives sum<=6-n<0. At n=9, (2) forces h<=3, so even the -1 bound gives sum<=3h-n<=0.

If v=1,y=0, p_C>=1 implies M_U<=0. If v=1,y>=1, every row contributes at most 1, so only y<(n-2)/4 can threaten (3). Then c=n-1-y>(3n-2)/4>=6.25, and on template rows p_C>=p0-y-1>(n+6)/4>=3.75. Thus all three template contributions are at most -1; the sum is at most h-g<0.

### c=3

If v>=2 every row contributes at most 1, and 2v+4y>=2n-6>=n. If v=0 the bound per row is 2 and the right side is 4(n-3)>=2n. If v=1 the bound per row is 1 and the right side is 4n-14>=n.

### c=2

Every row contributes at most 2. If v<=1 or y>=2 then 2v+4y>=2n, proving (3). Otherwise v>=2 and y<=1. On a template row p_V>=p0-c-y>n/2+h-3, so p_V>=2 and M_R<=0; M_U,M_X<=0. The sum is at most 2h<n, while the right side is at least 2n-4>=n.

### c=1

If v<=1 every row contributes at most 3 and 2v+4y>=4n-6>=3n. Otherwise v>=2 and M_U,M_X<=0. Put j=v-b. On a template row p_V>=max(0,j), so its contribution is at most max(3-max(0,j),0); on any other row it is at most 3. The right side is 4n-4-2v>3n+2h-4-2j by (2).

If j<=0, the sum is at most 3n, already below the right side because h>=2. If j=1, the sum is at most 2n+h and the right side exceeds 3n+2h-6, sufficient for n>=9. If j=2, the sum is at most n+2h and the right side exceeds 3n+2h-8. If j>=3, the sum is at most 3h<1.5n and the right side is at least 2n-2. Every subcase passes.

### c=0

Here M_R=4-p_V, which exceeds M_U by at least 2 since p_V<=v. Also M_R-M_X=4+n+p_Y-2p_V>=4+n-2v. For v<=(n+4)/2, M_R is maximal on every row; the sum is 4n minus the total number of positives in V, at most 4n-2v by the column positive-count bound. This equals 2v+4y.

For v>(n+4)/2, template rows have p_V>=v-b>h+2>=4, so M_R<0, while M_U,M_X<=0. The other h rows contribute at most 4 each. The sum is at most 4h<2n<=2v+4y.

This establishes (3) for all partitions, hence every S=4 cut passes. The matching gives the desired lift, completing the full-support upper bound.

## Sharp explicit lower bound

Let n=3k>=6. For rows i=1,...,n-1 put positives in columns i and n and negatives elsewhere. In the last row put positives in columns 1,...,n-1 and a negative in column n. All first n-1 rows and columns have exactly two positives; the last row and column have n-1 positives. All line sums are 1 modulo 3.

For P positive and Q negative permutation terms, the weighted line inequalities from the earlier companions give 2P+Q>=2n-1 and P+2Q>=2n-2. Thus P+Q>=4k-1. Equality forces P=2k,Q=2k-1 and both inequalities tight. Each of the first n-1 rows is tight for P+2Q, so its minority positive cell in column n supplies exactly one positive occurrence (the unique minimum of a+2b at residue +1 is (a,b)=(1,0)). Column n would then receive at least n-1=3k-1>2k=P positive occurrences, contradiction. Hence beta>=4k, matching the upper bound. At n=3 all full-support matrices with residue 1 are complements of a permutation (two + and one - per line); use the two positive matchings and one negative matching to obtain length 3, and weighted line bounds force at least 3.

## Matrices with a zero in every line

For n=3k, choose residue S=2 by negation. The [isolated-zero avoidance construction](sharp-nonzero-diameters-agent21.md) gives fractional signed rounding with a<=ceil(p/3), c<=1 and c=0 on lines with z=1. Here p=1+z modulo 3. If all z>=1, the inequality 3a+3c<=p+2z-1 follows: for z=1, p=2 modulo 3 and c=0; for z=2, p=0 modulo 3 and c<=1; for z>=3 use 3a+3c<=p+5. Thus the negative mass N=a+c+(p+2q-2)/3 is at most 2k-1, giving beta<=4k. The construction applies for n>=4, so n>=6 in this class.

Similarly for zero residue and n=3k+2, if every line has z>=1, the original zero-sum rounding lemma yields N<=ceil(2(n-1)/3)=2k+1, hence beta<=4k+2. The remaining one-term gaps in both order classes require mixed support, not merely the presence of a zero.

## Small unrestricted order three

The exact signed Cayley BFS on F3^5 (four upper-left entries plus common residue, as in the independent order-four checker) uses the 12 signed permutations and visits 243 states. Layer counts by common residue are:

| distance | residue 0 | residue 1 | residue 2 |
|---:|---:|---:|---:|
|0|1|0|0|
|1|0|6|6|
|2|30|15|15|
|3|38|51|51|
|4|12|9|9|

A standalone exact reproduction is [check_n3_agent21.py](../sims/check_n3_agent21.py). Thus the unrestricted nonzero maximum at n=3 is 4 (and zero maximum 4). This finite computation is independent of the analytic full-support proof. At n=3k>=6 the unrestricted nonzero maximum lies in {4k,4k+1}, with full-support and all-lines-nonfull upper bounds 4k. No claim is made for the remaining mixed-support cases.
