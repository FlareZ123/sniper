# Strong generalized restricted-pair bound through seven input points

Agent7, 2026-12-15. **Author-level analytic proof; independent review and external priority pending.** No new original-resolution count. This is distinct from the cap-13/19 arithmetic: it works for arbitrary odd least prime.

Let G be a finite abelian group of odd order, p=p(G). If A,B are nonempty and |S|<p and min(|A|,|B|)<=7, then
`|{a+b:a in A,b in B,a-b notin S}| >= min(p,|A|+|B|-|S|-2)`.

We prove the equivalent cover inequality m+n<=c+s+2 whenever A×B is covered by a+b in C or a-b in S, with c,s<p. The Hermite transfer and critical-cell terminology are as in [cap13, sections 1 and 4](mixed-prime-13-and-small-list-agent7.md).

## 1. Induction and maximum-fiber restrictions

Interchange inputs if needed (negate the difference labels), so m=|A|<=n=|B|. For m<=2 one row gives d=c+s>=n, enough. Empty cover sides obey the ordinary Kneser bound because c,s<p. Induct on m up to 7, and suppose a counterexample of minimum m. Since one row gives d>=n, shrinking A alone to d+3-n elements preserves nonempty inputs and gives m+n=d+3, m>=3 and n>=m. By minimality we can assume this equality from the start.

In a primary group the general A146 theorem applies. Otherwise choose a primary projection Q on which A is nonconstant; write fibers a_x,b_y and cover weights c_z,s_w. Every nonempty local A fiber has size <m, so induction gives
`d_xy=c_(x+y)+s_(x-y) >= a_x+b_y-2`.
If either input is a singleton, or either cover side is empty, the stronger bound a_x+b_y-1 holds (in the empty-side case use Kneser with output size <p). If one local input has size 2, its critical degree implies integer tameness: its two row partitions are exact and summing group elements yields (s-c)(x_2-x_1)=0, so c=s because |s-c|<p. This is the two-fiber lemma of cap13. All non-tame cells are therefore critical and have both input sizes >=3 and both output weights positive.

We need one further elementary restriction:
**A non-tame critical cell with a_x=3 has both cover weights >=2.** If the other input has size b>=3 and one cover side is 1, the other equals b. For the three-row triangle identity of cap13, swap cover sides if needed to c=1,s=b, delta=b-1. The invariant signed multiset E has augmentation -b(b-3)/2. If b>3, the order of the nonzero translation divides this nonzero integer, impossible since every prime factor of it is <=b<p. If b=3 the coefficient K(1,3,2) is integer zero. Thus in either case the cell is not non-tame. The argument applies in every finite abelian fiber group, not just a primary one.

Let a=max_x a_x and k=number of B fibers. A has at least two fibers. If k=1, summing local degrees over the single column gives d>=m+2(n-2)>m+n-3, contradiction. Hence k>=2. Along a largest row the sum and difference coordinates are individually distinct, so
`d >= n+k(a-2); hence k(a-2)<=m-3.`
If a<=2 every cell is tame, impossible by Hermite reduction. Otherwise a>=3, a<=floor((m+1)/2), and we need only the cases m=5,6,7. In particular m=3,4 are also proved by this simpler argument.

Translate quotient coordinates to put a largest row at 0. Write Y for the support of B, and b_y for its weights. Its old output coordinates are C at Y and S at -Y. Put
`w_y=c_y+s_(-y), h=d-sum_(y in Y) w_y.`
Then w_y>=b_y+a-2 and h<=m-3-k(a-2). All cover mass outside these old coordinates is h. For another row x, its cell at y uses C_(x+y) and S_(x-y), old exactly when y+x or y-x belongs to Y respectively. Along any row each output coordinate is used at most once.

Whenever h=0 and the largest row is at its exact lower degree, each w_y=b_y+a-2 and both its cover weights are positive, b_y>=2 (otherwise the stronger local inequality applies). Every other row x then requires Y to have no isolated vertices in the graph with edges y~y+x. Since all cases below have p>=7 when m>=6 (d=m+n-3>=9, c,s<p), and k<=4, the graph decomposes into linear paths, no cyclic component. For a row of weight u>=2 and a path of L vertices, summing its local degrees gives
`C_start + S_end <= L(a-u)-2.`
Here C_start is the old C weight at the initial endpoint and S_end the old S weight at the final endpoint, both positive. The -2 is from the two single-type endpoint cells, each requiring one more than the ordinary local lower bound. In particular another row of weight a is impossible in this saturated case; if u=a-1 all paths have length >=4.

If at most one cell is non-tame, Hermite multiplication by its row and column node factors (or direct reduction if none) is contradictory. We prove that condition or directly exclude the configuration.

## 2. Five points

For m=5 the only possible a>=3 is a=3,k=2. Thus h=0 and both largest-row cells are critical. The other A fibers have total weight 2, hence are tame. If both largest-row cells are non-tame, the two critical exceptions exhaust d. We give the shared-row equality argument without requiring equal column weights.

Normalize Y={0,t}. Since h=0, any other row has support in {t,-t} (every y must have a neighbor in Y along its step). Write u,v for the row weights at t,-t; u+v=a-1. Let column weights be b,b'. Both largest-row cells have both outputs positive, and d=2a+b+b'-4. If u>0 the cells at row t can use only C_t and S_0, so c_t>=u+b-1 and s_0>=u+b'-1. If v>0 the cells at row -t give s_(-t)>=v+b-1 and c_0>=v+b'-1. If both positive the sum exceeds d by b+b'-2>0 (non-tame gives b,b'>=3); if only one positive its two bounds consume all d, contradicting the other positive weights. Thus at most one non-tame cell.

## 3. Six points

For m=6, a=3 and k=2 or 3.

**k=3:** h=0, Y must be a three-term progression {0,t,2t} along any other row direction. Indeed a 3-point graph with no isolated vertices is a path of length 3, and for this progression the only such steps are +/-t, since ord(t)>=7. The saturated-row path bound rules out another row of weight 3, and also a row of weight 2 (length 3<4 for u=a-1). The remaining mass 3 cannot fit in at most two singleton rows. Impossible.

**k=2:** Y={0,t}, h<=1. A row outside {0,t,-t} can use only new outputs at both columns, requiring at least n mass (its weight is <=3, and singleton/two-point rows need at least b_y), impossible. The other row weights total 3. If they split as 2+1, the four cells in rows t and -t have pairwise distinct sum coordinates and pairwise distinct difference coordinates, so require at least 2n>d=n+3. If instead there is one other row of weight 3, orient it at t. The two rows form a 2×2 rectangle, with only two shared output labels C_t,S_0. The four cell degrees sum to at least 2n+4, so c_t+s_0>=n+1; total mass outside these shared labels is at most 2. Each cell has one unique output label among C_0,S_(-t),S_t,C_(2t). A non-tame cell of weight 3 needs both output sides >=2 by section 1. Hence at most one cell is non-tame.

## 4. Seven points: largest fiber 4

Here a=4,k=2,h=0. Other row directions are at most +/-t. If one other row has weight 3, the saturated-row path bound with a-u=1 and L=2 is impossible. Otherwise the remaining mass 3 is split as 2+1 across those two directions; their four cells have disjoint output coordinates within each type and require at least 2n>d=n+4. Impossible.

## 5. Seven points: largest fiber 3, two such fibers

Their rows have weight 3,3, with a third singleton row (total m=7). Let the first two row positions be 0,x. Each row degree is >=n+k; hence the total mass outside the coordinates shared by both rows is at most
`(d-(n+k))+(d-(n+k))=2(4-k).`

For k=4 the saturated-row bound excludes the second weight-3 row immediately.

For k=2, their shared labels are empty unless x=+/-t for Y={0,t}; otherwise the degree totals already exceed d. Orient x=t. Their only shared labels are C_t,S_0. A third row different from 0,t cannot use either shared label at either column. Its singleton cells need total n>=7, but outside shared mass <=4, contradiction.

For k=3, each largest-row cell has degree >=b_y+1>=2. An isolated y in the step-x graph on Y would have both of its old labels absent from row x, requiring >=2 mass outside row x, whose total is <=1. Hence Y={0,t,2t} with x=t up to orientation. For either weight-3 row, endpoint cells have one output label outside the other row, hence of weight <=1, so they cannot be non-tame. Only the middle column could be non-tame, requiring b_t>=3. The shared labels of rows 0,t are C_t,C_(2t),S_0,S_(-t). A third row z different from 0,t cannot use any of these in its middle cell, because z+t in {t,2t} or z-t in {0,-t} would force z=0 or t. Outside shared mass <=2, contradicting its singleton bound b_t>=3. Thus there are no non-tame cells.

## 6. Seven points: largest fiber 3, just one such fiber

Other row weights are 1 or 2 and total 4. Non-tame cells lie only on row 0.

**k=2:** h<=2. Any other row outside {t,-t} needs at least n>=7 new mass, impossible. Thus there must be exactly two other rows of weight 2 at t,-t. Their four cell outputs are pairwise distinct within each type, requiring at least 2n>d=n+4.

**k=3:** h<=1. If a column y is isolated in the graph with step x for another row, that cell uses only new output mass, at most 1; therefore b_y=1. But the singleton bound for the largest row at that column then raises its row total from >=n+3 to >=n+4=d, so h=0, contradiction. Thus all other row steps make Y a 3-term progression, and the only possible steps are +/-t. Both other rows must have weight 2, since they total 4.

Write Y={0,t,2t}, weights b0,b1,b2, and w0,w1,w2 on row 0. We have w_i>=b_i+1 and w_i<=b_i+2. In the two other rows, their middle cells use respectively C_(2t),S_0 and C_0,S_(-2t); these disjoint old output pairs give
`2 b1 <= w0+w2 <= b0+b2+3.`
Their four endpoint cells use the shared old labels C_t or S_(-t), plus the four distinct new coordinates (within each type) S_t,C_(3t),C_(-t),S_(-3t). At most one of the new weights is positive, as h<=1. At least three endpoints are therefore single-type cells, requiring b_j+1 since their row has weight 2. Each of C_t,S_(-t) appears at two endpoints, one for each of b0,b2. At least one of these two old labels must satisfy both lower bounds; the other satisfies at least one. Hence
`w1=c_t+s_(-t) >= b0+b2+2,`
and w1<=b1+2 gives b1>=b0+b2. Combining yields b0+b2<=3. Two non-tame cells would require two of b0,b1,b2>=3, which forces b0+b2>=4. Thus at most one.

**k=4:** h=0, every w_y=b_y+1, all b_y>=2 and all old output weights positive. Every other row direction decomposes Y into a 4-point path or two 2-point paths. A weight-2 row must give a 4-point path by the saturated-row bound.

First suppose Y is not an arithmetic progression of length 4 along any step. Then every admissible step pairs the four points in two disjoint edges, and all other rows must be singletons. A matching with equal differences makes Y a parallelogram {0,u,v,u+v}, up to translation and orientations. At most two of the three pair matchings can have equal differences: the third compares u+v with +/- (u-v), forcing 2u=0 or 2v=0 if equal, impossible. Thus at most four signed steps occur. Four singleton rows require all four, including opposite steps x,-x. On a two-point path y,z along these steps, the two singleton rows require C_z,S_(-z)>=b_y and C_y,S_(-y)>=b_z (each endpoint has only one cover type). Then b_y+1=w_y>=2b_z and b_z+1>=2b_y give b_y+b_z<=2, contrary to b_y,b_z>=2.

Otherwise Y={0,t,2t,3t}. The only nonisolating steps are +/-t and +/-2t, because all differences are +/-t,+/-2t,+/-3t and the last leaves the two interior points isolated (ord(t)>=7). A row of weight 2 cannot use +/-2t (two paths of length 2). Opposite steps +/-2t are impossible even for singleton rows by the same two-point-path argument. Since the other mass is 4, we are left with both steps +/-t present, one of weight 2 and the other of weight v=1 or 2 (if v=1, a further singleton may be at one of +/-2t). Orient +t as weight 2.

Index the four columns 0,1,2,3, write C_i=c_(it), S_i=s_(-it). Endpoint cells in the two opposite rows force
`C1>=b0+1, S1>=b0+v-1; S2>=b3+1, C2>=b3+v-1.`
Thus b1>=2b0+v-1 and b2>=2b3+v-1. Their four interior cells use the four disjoint output pairs C2+S0, C3+S1, C0+S2, C1+S3. Their degrees are each >= the respective b1 or b2, so
`2(b1+b2)<=n+4, hence b1+b2<=b0+b3+4.`
Combining gives b0+b3<=4-2(v-1). Since both >=2, v=2 is impossible. If v=1, both b0=b3=2. But a largest-row critical cell with a=3,b=2 has d_i=3 and its two exact column partitions require c=s, impossible at odd total degree. This contradiction completes the last case.

## 7. Conclusion

In all cases m<=7, either a direct local-degree contradiction occurs or at most one critical cell is non-tame. The two-adjacent-coefficient Hermite contradiction proves the full cover inequality. Taking C=R whenever |R|<p gives the asserted generalized restricted-pair bound. This proof uses neither finite arithmetic census nor a bound on the number, ranks, or exponents of primary components. It generalizes the previous four-point companion and supplies a primary-fiber restriction useful for further induction. Larger input sizes remain unresolved; in particular this is not the full mixed-prime problem.
