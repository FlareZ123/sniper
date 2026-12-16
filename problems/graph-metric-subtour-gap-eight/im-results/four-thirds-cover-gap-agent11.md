# Four-thirds cover-gap absorption at rank five and the rank-four unit bound

Agent 11, 2026-12-01. Analytic companion candidate, independent review and novelty pending.

Let S be a connected bridgeless spanning support obtained from a graph G by deleting direct kernel paths, then suppressing and cosimplifying series classes. Suppose every noncycle block of S is fully subdivided (all its kernel paths have lengths >=2). Let n be its preserved order, L=H(S), T(S) the support tour optimum, and r its cycle rank. Then:

* If r>=5, n>=10 and L-H(G)<=4/3, then T(G)/H(G)<=R(n).
* If r=4, n>=8 and L-H(G)<=1, the same conclusion holds.

Here R(n)=4/3-2/(n+(n mod 3)/2) for n>=7. Neither support must be an optimal integer cover. An inclusion-minimal bridgeless support deleting only direct paths meets the stated full-subdivision hypothesis after series reduction, by the [integer support lemma](half-unit-cover-gap-agent11.md). We strengthen the [unit-gap theorem](unit-cover-gap-agent11.md) and use the exact tour formula, block additivity and series cosimplification proved in the earlier notes.

## 1. Deficit criterion and many-odd bound

Write Delta=4L/3-T(S) and d=n+(n mod 3)/2. For a cover gap at most gamma, it suffices to prove

    Delta >= 4 gamma/3 + 2(L-gamma)/d.                     (1)

Indeed T(G)<=T(S)<=R(n)(L-gamma)<=R(n)H(G). We can use the stronger target with denominator n. For gamma=4/3, write F(n,L)=16/9+2(L-4/3)/n. In any fully subdivided bridgeless graph L/n<2, so F<52/9<6. Also L=n+r-1.

In a single noncycle block, the reduced kernel Q is loopless 3-edge-connected with k vertices, m edges, same rank r=m-k+1 and weights >=2. If a series edges were contracted then L>=2(m+a), hence L/n<=2m/(m+k). For r>=5 also

    (L-4/3)/n <= (2m-4/3)/(m+k),                         (2)

since (L-4/3)/(L-r+1) decreases with L.

Let O be the odd vertex set and J an O-join. The tour formula gives T<=L+w(J)-2g(J), where g(J)=|J|-c(Q-J)+1. Every cut of Q has size >=3, hence for q=|J|>=2, g>=max(2,1+q/3). In particular g>=3 for q>=4.

When |O|>=4, take three successive maximal spanning forests from residual edges to get a subgraph Q0 retaining each cut to size at least three, and using at most 3(k-1) edges. Let a0 be the number of omitted edges, L0 the retained weight, and u=max(0,m-3(k-1))<=a0. By the integral O-join dominant theorem the vector 1/3 on Q0 is a convex combination of incidence vectors of O-joins plus a nonnegative vector. View the convex part as a random J; then each edge marginal is <=1/3 and E q<=(m-a0)/3. Every omitted edge weighs >=2, and all retained edge weights are >=2. Averaging the tour bounds gives both

    Delta >= 4+2a0/3
    Delta >= 2a0/3 + 2((m-a0)/3-E q) + 2 + 2 E q/3
          >= 2+2m/9+4a0/9.

Thus, without knowing Q0's exact size,

    Delta >= max(4+2u/3, 2+2m/9+4u/9).                  (3)

The second inequality is a new expected-rank-saving bound; it compensates for larger cover gaps.

## 2. Positive-gap blocks of rank >=5

We prove Delta>=F(n,L), except for the explicitly described rank-five residue case where (1) holds using d instead of n and the shortfall relative to F is at most 10/63. All positive-gap rank>=5 blocks have Delta>=4.

### Four or more odd vertices

If u>=3, (3) gives Delta>=6. If u=2 then m=3k-1, L/n<3/2 and Delta>=16/3>43/9>F. If u=1, m=3k-2. For k=4 we get m=10, Delta>=14/3>16/9+40/14>=F. For k>=5, (3) gives Delta>=16/3 and L/n<3/2, sufficient.

If u=0, m<=3(k-1). For m>=13, (3) gives Delta>=44/9>43/9>F. For m<=12 we have k>=4 and r>=5, so 8<=m<=12, 4<=k<=m-4, and m<=3(k-1). In the case (m,k)=(9,4), the strictness argument from the unit-gap theorem gives Delta>4, hence Delta>=13/3. In all other cases set D0=max(4,2+2m/9). As L,T are integers, Delta>=D(L)=4L/3-floor(4L/3-D0) (take D0=13/3 in the exceptional (9,4) kernel). For each residue of L modulo 3, D(L) is constant and F decreases with L since r-1>4/3. Thus it suffices to check L=2m,2m+1,2m+2. The exact margins D(L)-F are:

|m|k|L=2m|L=2m+1|L=2m+2|
|---:|---:|---:|---:|---:|
|8|4|1/9|56/117|-10/63|
|9|4|77/117|2/63|2/5|
|9|5|-10/63|1/5|5/9|
|10|5|2/5|55/72|19/153|
|10|6|5/9|139/153|7/27|
|11|5|35/36|52/153|19/27|
|11|6|172/153|13/27|143/171|
|11|7|34/27|104/171|43/45|
|12|5|5/9|25/27|50/171|
|12|6|19/27|182/171|19/45|
|12|7|143/171|107/90|34/63|
|12|8|43/45|82/63|64/99|

The two negative entries both have rank five, L divisible by three, L>=18 and n=L-4=2 mod 3 with n>=14. Then d=n+1, D(L)=4, and the actual target (1) is 34/9+(10/3)/(n+1)<=4. The F shortfall decreases from at most 10/63 at n=14.

### Exactly two odd vertices

Take three edge-disjoint simple paths P_i between the odd vertices. Let t count paths of length at least two, u count unused edges, and s=t+u. As before

    Delta >= (2u+2 sum_i g(P_i))/3 >= (6+2s)/3.         (4)

For s>=6 this is >=6. For s=5, m<=3(k-1)+u<=3k+2; by (2), (L-4/3)/n<=3/2 and Delta>=16/3>F.

For s=4, Delta>=14/3. The possible (t,u) are:
* (0,4): m=7 and k>=2, so (2) gives F<=16/9+2(14-4/3)/9=124/27<14/3.
* (1,3): every vertex is on the long path because an off-path even vertex would need >=4 unused incident edges. Then m=k+4,k>=3, giving L/n<=14/10 and F<14/3.
* (2,2): all internal vertices are on at least one of the long paths, for the same off-path degree reason. Their lengths sum to at most 2(k-1), giving m<=2k+1 with k>=3. Again L/n<=14/10, so F<14/3.
* (3,1): if any path has >=4 edges, its g>=3 and the other two have g>=2, giving Delta>=16/3, while m<=3k-2. Otherwise m<=10 and each path has length <=min(3,k-1). Hence L/n<=10/7 (check k=3,4, and k>=5 separately), so F<=16/9+20/7<14/3.

For s=3, cases (0,3) and (1,2) are excluded as in the unit-gap theorem: six parallel edges have even endpoints; the single long path with two unused edges has rank four, since no off-path even vertex can have degree >=4. For (2,1), every internal vertex is on both long paths, since one unused edge cannot supply two additional incidences at an even vertex of degree >=4. Both long paths span, m=2k and r=k+1>=5, so k>=4. Each long path has g=k-1>=3 because its complement contains the other spanning path; Delta>=16/3.

For (3,0), if at least two paths have length >=4 then Delta>=16/3. If exactly one does, m<=k+5,k>=5, so L/n<=4/3 while Delta>=14/3. In each case F is smaller. If all path lengths <=3 then m<=9 and rank>=5 forces k<=5. For k=4, m>=8 and at least two paths span, hence every complement is connected and sum g=m>=8. For k=5, m=9 and every path has length three; each internal vertex belongs to at least two paths by even degree >=4, so every pair spans and all three g=3. In both cases Delta>=16/3. Smaller k cannot have rank five.

For s=2, (0,2) is five parallel edges of rank four, (1,1) violates the even internal degree condition, and (2,0) forces both long paths to span, r=k>=5. Their complements are connected, sum g>=2(k-1)+1>=9, giving Delta>=6. Cases s<=1 are impossible except rank-two theta, as in the earlier proof. This finishes the positive-gap rank>=5 single-block argument.

## 3. Aggregate supports of rank >=5

Let n>=10. Ratio-one blocks have deficit L_i/3, positive-gap theta blocks deficit >=2, all other positive-gap blocks deficit >=10/3, by the earlier fully subdivided theorem. A collection of bridgeless fully subdivided blocks of combined rank b>=2 has total cost >=2b+2; a rank-one cycle costs >=3. A positive-gap block has order >=8.

If every block has ratio one then T=L and L>=n+4>=14, so L/(L-4/3)<=14/(14-4/3)<R(10)<=R(n). If at least one positive-gap block has rank>=5 and another block also has positive gap, total deficit >=4+2=6>F. If the rank>=5 positive-gap block is the only one with positive gap, denote its cost and order by L1,n1 and the other cost by L0. The increase in F is at most 2L0/n, since n>=n1 and L1>4/3. The added deficit L0/3 offsets this. In the exceptional residue case from Section 2, if L0=0 use (1) directly; otherwise L0>=3, n>=16 and the net extra margin L0(1/3-2/n)>=5/8 covers the shortfall <=10/63.

If all positive-gap blocks have rank <=4, three or more give deficit >=6. For exactly two theta blocks, remaining rank b>=1: b>=2 gives Delta>=6; b=1 gives Delta>=5, total r=5, F<=34/9+16/(3n)<5. For two positive blocks including a non-theta, Delta>=16/3; if there is another block it adds at least one, and if not then r<=8,n>=15, hence F<=34/9+34/(3n)<16/3.

If there is just one positive theta block, other rank b>=3. For b>=5, Delta>=6; for b=3 or 4, Delta>=14/3 and total r<=6 implies F<=34/9+22/(3n)<=34/9+22/30<14/3. If the sole positive block is a non-theta of rank <=4, other rank b>=1. For b>=3, Delta>=6. For b=2, Delta>=16/3 and total r<=6, sufficient. For b=1, total r=5 and Delta>=13/3>34/9+16/(3n) since n>=10. All cases prove (1), establishing the four-thirds gap theorem.

## 4. Rank-four unit-gap theorem

Here n>=8, L=n+3 and gamma=1, so the stronger n-denominator target is 10/3+4/n<4. A single positive-gap block of rank four with >=4 odd vertices has Delta>=4 by (3). With exactly two odd vertices, (4) gives >=4 for s>=3. For s=2, the cases are five parallel edges, the impossible (1,1), and (2,0) where both long paths are spanning with k=r=4, so each has g=3 and Delta>=14/3. For the five-parallel case T<=L+floor(L/5)-2; for n>=10,

    (4/3-2/n)(L-1) - (6L/5-2) = 2n/15-14/15-4/n >=0.

At n=8,9 the minimum arm bound gives T=L. Any ratio-one support has L/(L-1)<=11/10<R(8). For multiple blocks with positive gaps, two positive theta blocks give Delta>=4; a sole positive theta has remaining rank two and cost >=6, giving Delta>=4; a sole positive non-theta block has rank three and remaining rank one, giving Delta>=13/3. A positive rank-four block cannot coexist with another block in total rank four. These cases prove the rank-four unit theorem.

This note uses no numerical optimization. Its stronger gap constant and rank-four extension are intended as reusable analytic tools for the next direct-path classes, not as a solution of the unrestricted graphic TSP envelope. No new original-problem count.
