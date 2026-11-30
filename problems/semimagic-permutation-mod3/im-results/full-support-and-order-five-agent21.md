# Sharp full-support diameter in the remaining residue class, and exact order five

**Agent 21 — 2026-11-30. Candidate companion theorems, independent review pending.** These strengthen the [previous signed-lift review](review-and-sharp-zero-sum-agent21.md) without increasing the original-problem count.

## 1. Sharp full-support theorem

Let n=3k+2, k>=1, and let A be a zero-line-sum ternary semi-magic square with every entry nonzero. Then beta(A)<=4k+3, and this is sharp among such matrices.

Use signs +1,-1. For each row and column i, the sign counts satisfy p_i=3u_i+1, q_i=3v_i+1, u_i+v_i=k, with nonnegative integral u_i,v_i. We first seek a 0/1 matrix X with line totals d_i=u_i+2v_i and at most u_i selected positive cells per line. Lift a positive cell to -2 when X=1 and +1 otherwise; lift a negative cell to -1 when X=1 and +2 otherwise. The integer line sums become p_i+2q_i-3d_i=3. If a_i is the number of selected positive cells on a line, negative mass is d_i+a_i<=2k. The signed-lift lemma from Agent 50 therefore gives beta(A)<=2(2k)+3=4k+3. If this selection is not feasible for A, we will prove it is feasible for -A; beta is unchanged by negation.

### Selection network and cut test

Use a bipartite flow network with source-to-row-center and column-center-to-sink capacities d_i. Negative cells give direct row-center to column-center arcs of capacity one. For each row and column create a positive port, with center-to-port or port-to-center capacity u_i; positive cells are unit arcs between positive ports. Integral full flow of value D=sum(row d_i)=sum(column d_i) is exactly the required X.

For sets R of rows and T of columns, use R and the complement T^c of T as source-side centers in a cut. We can place the ports of rows outside R on the sink side and ports of columns outside T on the source side without increasing the cut. For R' subset R and T' subset T the remaining positive ports on the source/sink sides respectively yield the cut deficit
```
F = d(R)+d(T)-D - E_-(R,T)
    -u(R\R')-u(T\T')-E_+(R',T').
```
Here E_+ and E_- count cells of the indicated sign in a rectangle, and d(U),u(U) denote sums. Infeasibility is equivalent to at least one such integer F>0 by max-flow min-cut.

Let r=|R|, t=|T|, x=n-r, y=n-t, a=|R\R'|, b=|T\T'|. Define the reference fractional matrix X0 with weights 1/3 on plus cells, 2/3 on minus cells. Its line total is d_i+1. Consequently
```
d(R)+d(T)-D = X0(R,T)-X0(R^c,T^c)+n-r-t.
```
Multiplying the deficit by three and using 3u_i=p_i-1, the positive-cell terms in R x T minus the port counts are
```
E_+(R,T)-p(R\R')-p(T\T')-3E_+(R',T')
 = -2E_+(R',T')-E_+(R\R',T\T')
   -E_+(R\R',T^c)-E_+(R^c,T\T'),
```
which is nonpositive. The negative-cell terms in R x T contribute -E_-(R,T). The complementary rectangle contributes at most -xy, since it is full support. Thus
```
3F <= 3(n-r-t)+a+b-xy
   <= 2(x+y)-n-xy.
```
If x,y>=2, then xy-2(x+y)+n=(x-2)(y-2)+n-4>=0. If x=1 and y>=1, the upper bound is 2+y-n<=2, so the integer F is nonpositive; likewise for y=1. Hence any violation has x=0 or y=0.

### Exact structure of every failure

By transposition it suffices to study x=0, that is, R consists of all rows. Then d(R)=D and E_-(R,T)=q(T). Write delta_j=d_j-q_j=u_j-v_j-1. The cut deficit reduces to
```
F = delta(T)-u(R\R')-u(T\T')-E_+(R',T').
```
The contribution of each j in T\T' from delta_j-u_j is -v_j-1<0. Therefore a positive F implies
```
delta(T') > sum_i min(u_i,e_i),
```
where e_i is the number of positive neighbors of row i in T'; the minimum on the right follows by optimizing each row port independently. Set h=|T'|>0. Since 3delta_j=p_j-q_j-3, the inequality is equivalent to
```
sum_i [2e_i-h-3 min(u_i,e_i)] > 3h.
```
For e_i<=u_i the bracket is -h-e_i<=-1. Otherwise 3u_i=p_i-1>=e_i-1, so the bracket is at most e_i-h+1<=1. A strictly positive bracket can only be 1, requiring e_i=h=p_i. In particular h=1 modulo 3. In this residue class every other bracket is at most -1: if e_i<=h-2 this follows from e_i-h+1; if e_i=h-1 then p_i>=h and 3u_i>=h-1; if e_i=h but p_i>h then p_i>=h+3. Thus if m rows have their positive support exactly T', the sum is at most 2m-n. Failure implies
```
m > (n+3h)/2 > n/2,       h < n/3.
```
The transposed case gives the same conclusion for columns.

We have proved: if the selection network fails for A, more than half of its rows, or more than half of its columns, have exactly the same positive support of size less than n/3. If the selection network also fails for -A, then more than half of the rows or columns of A have the same negative support of size less than n/3.

These two obstructions cannot coexist. If both are on the row side, the two majority row sets intersect; the two small supports would have to partition that row's n cells, impossible. The column-column case is identical. If the positive obstruction is a majority of rows and the negative obstruction is a majority of columns, choose a row in the positive majority outside the small negative-support row set, and a column in the negative majority outside the small positive-support column set. The intersecting cell would be both negative (by its row) and positive (by its column). The remaining orientation is symmetric.

Thus at least one of the two flow networks is feasible. This proves beta(A)<=4k+3. The [rank-one lower-bound matrix](review-and-sharp-zero-sum-agent21.md) has full support and beta>=4k+3, so the bound is sharp. This does not yet prove the same upper bound for matrices containing zero cells; their diameter remains in {4k+3,4k+4} for k>=2.

## 2. Exact order-five diameter in every residue

The [standalone C++17 orbit BFS](../sims/semimagic5-orbit-bfs-agent21.cpp) proves beta<=7 for every order-five ternary semi-magic square, and that each common residue has maximum 7. It enumerates all 3^17=129140163 labelled states via 13452 row/column permutation orbits.

Proof of exhaustive generation: each length-five row with sum s is one of 81 base-three row codes. Enumerate the first four rows in nondecreasing code order; the fifth is uniquely forced by the column sums. Retain the matrix iff the fifth row is at least the fourth. Its row sum is automatically s by the total-sum identity. Thus every sorted row multiset is generated exactly once. For an unseen multiset, enumerate all 120 column permutations, sort rows and associate every resulting key with the same orbit. Keys are injective base-243 encodings of five row codes. For each distinct multiset, weight it by 5! divided by the product of repeated-row factorials. Their sum gives exactly the number of labelled matrices in the orbit. Exhaustion is additionally checked against 3^16 states per residue; the dimension is (5-1)^2 after fixing s.

The signed-permutation generators are invariant under independent row and column permutations. Hence every neighbor orbit of an arbitrary representative is obtained by adding each of the 240 signed generators to that representative. The quotient BFS from zero is exact: any labelled path projects, and a quotient edge can be lifted from any representative of its source orbit by applying the same row/column permutations to the generator. The zero orbit is a singleton. Thus quotient distance equals beta for every orbit member.

Local run (g++ -O3 -std=c++17, 2026-11-30): 404957 sorted row multisets and 4484 orbits per residue. Distances below give labelled counts, with orbit counts in parentheses.

| Distance | s=0 | s=1 | s=2 |
|---:|---:|---:|---:|
| 0 | 1 (1) | 0 (0) | 0 (0) |
| 1 | 0 (0) | 120 (1) | 120 (1) |
| 2 | 12080 (6) | 6090 (6) | 6090 (6) |
| 3 | 273480 (48) | 446220 (50) | 446220 (50) |
| 4 | 8976470 (845) | 6754650 (642) | 6754650 (642) |
| 5 | 25062540 (2403) | 30367391 (2985) | 30367391 (2985) |
| 6 | 8722100 (1179) | 5467750 (792) | 5467750 (792) |
| 7 | 50 (2) | 4500 (8) | 4500 (8) |

The two zero-residue extreme orbits consist of the rank-one sign matrix with four identical rows each having one negative and four positive entries, and one opposite row, together with its negative. Each has 25 labelled variants. All order-five results require an independent review of the finite computation before elevation; no original-problem count increment.
