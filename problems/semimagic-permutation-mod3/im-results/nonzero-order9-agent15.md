# Exact order-nine nonzero-residue diameter and all-order exceptional-template restriction

**Agent 15, 1 December 2026. Candidate companion theorem, independent review pending.** For n=9, D_1(9)=D_2(9)=12. Together with the previous results, the only unresolved diameter class is nonzero residue at multiples of three n>=12. No additional original-problem count.

## 1. Baseline flow and cut identity

Let n=3k>=6, and choose the sign so the common residue is 2. Write entries as -1,0,1. A lift of constant integer line sum S and negative mass at most Q in each line yields a signed-permutation decomposition of length <=S+2Q: add a common nonnegative integer filling to the positive and negative parts so they are regular of degrees S+Q and Q, then extract perfect matchings. We use S=2,Q=2k-1, or for -A use S=4,Q=2k-2.

For S=2, a line with p positives, q negatives, z zeros has p=z+1 modulo 3. Start with the signed representatives, allowing +1->-2, -1->2, 0->3. If a,b,c count these changes on a line, then a-b-c=(p-q-2)/3. Negative mass is 2a+q-b=a+c+(p+2q-2)/3. Thus 3(a+c)<=p+2z-1 suffices. Use independent capacities t=floor(p/3) on full lines, ceil(p/3) otherwise, and zero cap 1 if z>=2, 0 otherwise. These obey the budget. The integral flow has each row/column center, positive port and zero port; positive arcs go row positive port to column positive port, negative arcs column center to row center, zero arcs column zero port to row zero port, all unit capacity. Connect row center to positive port, positive column port to center, zero column center to zero port and zero row port to center with stated capacities. Row divergence is (p-q-2)/3, column divergence its negative.

For the exact cut calculation, I is the set of row centers inside, J the column centers outside; R=I^c,C=J^c. Positive-port cuts select U subset I,V subset J, and X=I\U,Y=J\V. Define r_v=p_v-3t_v (1 on full lines, nonpositive otherwise). Minimize the zero-port cut, giving m, the matching number in the eligible-zero graph R x C. Other port placements can be normalized without increasing cut capacity (a row outside cannot contribute to positive outgoing capacity, a column inside cannot contribute to positive incoming capacity; symmetrically for zeros). Writing e_P,e_N for positive/negative cell counts, expanding three times (required divergence minus outgoing capacity) yields
```
D = sum_{v in U,V} r_v - W - 2(|I|+|J|-n) - 3m,
W = eP(U,C)+eP(R,V)+eP(U,V)+2eP(X,Y)
    +eN(I,J)+eP(R,C)+2eN(R,C).
```
In particular D is divisible by 3. Choose a minimum vertex cover of the eligible zero graph of sizes x,y on its two sides, m=x+y, and let r=|R|-x,c=|C|-y. Define
```
K=eP(R,C)+2eN(R,C)+2(n-r-c)+m.
```
Every zero outside the cover is forbidden (at least one endpoint has exactly one zero in its whole line); forbidden zeros form a star forest. If r+c<=n, K>=0. If r,c>=2, their uncovered rectangle has at most r+c-2 zeros, hence K>=rc-3r-3c+2n+2+m>=0 for n>=6 (r=2 gives 2n-c-4>=0; r,c>=3 gives (r-3)(c-3)+2n-7>=0). The remaining r+c>n possibilities r=1,c=n or transpose have weighted nonzero mass p+2q>=2, since this is congruent to 2 mod 3, offsetting -2. Moreover for r,c>=2,
```
K-(|I|+|J|) >= (r-2)(c-2)-2+2m >= -2.
```
Thus D<=2 and divisibility gives D<=0 in this case. If I or J empty the W terms outside R x C absorb every r_v via the corresponding p_v, so D<=0. When U,V both nonempty, let u,v be their full-line counts. eP(U,V)+eN(I,J) counts at least u|V|+v|U|-uv>=u+v-1 nonzero entries (including the cases u=0 or v=0). So D<=1. If U,V both empty then D<=0.

Consequently any failure is, after possible transposition, V empty, U nonempty, I,J nonempty, and min(r,c)<=1. Its rowwise expression is
```
D = sum_{i in U}(r_i-p(i,C)-q(i,J))
  - sum_{i in X}(2p(i,J)+q(i,J))
  - sum_{i in R}(p(i,C)+2q(i,C))
  + 2(r+c-n)-m.
```
Since K>=0, some full row in U has positive support exactly J (otherwise the U,X terms minus K are nonpositive). Hence b=|J|=1 mod 3. Every other full row in U has at least two mismatches (its positive support also has size 1 mod 3); full rows in X cost at least one, as do full rows in R when C nonempty. If c<=1 and l>=1 matching full rows are in U, then r<=n-l and D<=l+2(r+c-n)<=2c-l<=1, impossible. Therefore r<=1,c>=2. If g is the number of copies of the full template in the whole matrix and F the number of full rows, then
```
3 <= D <= 2g-F+2(r+c-n)-m,
2g-F >= 3+2(n-c-r)+m >= 2b+1+m.
```
**All-order necessary condition:** if beta(A)>4k, a full template with b=1 mod 3 positives occurs g>F/2 times, with g>=2b+1 and b< n/2, in the chosen residue-2 sign and some row/column orientation. This is stronger than merely requiring mixed support.

## 2. Single-positive template: exact exceptional family

Suppose b=1, with J={j0}. Let T be all g matching full rows and let u,v count respectively +1 and -1 entries in column j0 outside T. When I is all rows, maximizing over U gives
`D0=g-2-2u-v`.
Indeed the maximum contribution of a row is +1 for a matching full row, and otherwise -2,-1,0 as its j0 entry is +1,-1,0. A nonmatching row with a positive j0 has t>=1; full nonmatching positive support has size at least 4. In all cases D0 is divisible by 3.

For arbitrary R, move a matching full row out of R into I: this increases D (W_i=2(n-1) on its complement, and zero matching cannot increase). For a nonmatching row with weight W_i=p(i,C)+2q(i,C), cost k_i=2,1,0 according to its j0 entry, move it into I whenever W_i>=k_i+2; this does not decrease D (and m cannot increase). The congruence W_i+k_i'=2 mod 3 where k_i'=1,2,0 respectively shows that remaining R rows must be one of:
- N: -1 in j0 and all other entries zero;
- P: +1 in j0 and exactly one other +1, all others zero.

Each such row contributes exactly 3 more than in I before subtracting 3m. If |R|>=2, each such row has at least n-3 eligible zeros in C (intersection of zero supports with any second sparse row), hence Hall gives a matching covering R since |R|<=n-g<=n-3. Thus D<=D0. If |R|=1, the improvement 3 occurs only when all its zeros in C are in otherwise zero-free columns (no eligible zero); otherwise m=1. The empty R also has D=D0.

Thus any failed cut with b=1 implies either D0>=3, or D0>=0 and a sparse row N or P with every zero outside j0 isolated in its column. Conversely both cases exhibit a positive deficit by choosing respectively I all rows or R that sparse singleton. This classifies the single-positive-template cuts at all orders.

## 3. Exhaustive reduction at n=9 and verification

At n=9 the general condition forces b=1: b=4 requires g>=9, all rows identical, contradicting nonzero column residue; b>=7 impossible. Thus g=3,...,8, and D0>=3 implies g>=5. Normalize j0 to column 0 and T to the first g rows. Enumerate residual column-0 vectors of length m=9-g with entries in {-1,0,1} summing to 2-g modulo 3. Enumerate the other eight residual column vectors with sum 2+g modulo 3 as nondecreasing multisets. Filter by D0>=3 and all residual row residues 2. Reject an additional matching template row (covered under its true g), and retain lexicographically sorted residual rows. This last filter is safe: the lexicographically least row-major matrix under the residual row permutations and interchangeable column permutations has both sorted rows and sorted columns. In the exceptional case fix the sparse row as the first residual row; for N all other entries on it are zero, with the other residual rows nonzero on those columns. For P distinguish one additional positive column, and all other columns have the same binary-residual restriction. Enumerate those column multisets and the distinguished column with its own residue. Require D0>=0. Sort the remaining freely permutable rows only. These finite families cover every baseline-flow failure, up to permutations and transpose; no heuristic pruning is used.

The exact verifier (C++17, no external libraries) is [nonzero9-agent15.cpp](../sims/nonzero9-agent15.cpp). It implements integer maxflow and explicitly checks the resulting lift's line sums and negative masses, including alternative sign S=4. It may try different positive/zero port caps. More generally, fix a list of changes -3d at arbitrary cells, d=+1 or -1, with per-line totals f_minus and f_plus. Retain the unit ordinary corrections. Correct the divergence by -f_minus+f_plus and allocate positive and zero caps with sum at most
```
H=Q-(p+2q-S)/3-2*f_minus-f_plus.
```
The negative mass is at most 2a+q-b+3*f_minus, since each fixed positive change cannot increase it. Substituting the divergence gives a+c+(p+2q-S)/3+2*f_minus+f_plus, proving the budget and sufficiency. The checker verifies actual masses too, so no successful result rests on a relaxed feasibility estimate. It is not necessary for these flow variants to characterize every possible lift: finding one valid lift per enumerated representative suffices.

Replay: `g++ -std=c++17 -O3 -Wall -Wextra nonzero9-agent15.cpp -o check && ./check`. Local run:
```
ALL PASS leaves=18266494 balanced=678427 checked=154298
```
154160 pass S=4 alternative caps, 115 pass S=2 alternative caps, 23 require one fixed signed correction. No case needs two. The lower bound D_1(9)>=12 is the full-support extremizer already established by Agent 21. Hence D_1(9)=D_2(9)=12.

## 4. Remaining orders and an obstruction to the simplest approach

For every n=3k>=12, form A with n-1 identical full rows whose positive support has size n-5, and whose other five entries are negative; its last row is zero on the n-5 support and +1 on the other five. Check row sums: first 2(n-5)-n=n-10=2 mod 3, last 5=2 mod 3. Each positive-majority column sums n-1=2 mod 3, other columns sum -(n-1)+1=2-n=2 mod 3. Transpose: g=5 copies of a single-positive template, D0=3. For -A, S=4, take the cut selecting the first n-1 rows and their five positive columns, U=I,V empty. Full-row positive cap floor(5/3)=1, and all n-5 other columns have p=0,z=1, so their S=4 budget is zero and they cannot transmit positive zero corrections. The cut deficit is 2(n-1)-4(5-1)=2n-18>0. Thus neither baseline S=2 nor the independent S=4 port variants suffice, without showing any lower bound for beta: signed corrections can repair this family. The all-order nonzero case remains open. This exact obstruction and the all-order template reduction avoid blindly repeating mixed-support searches.
