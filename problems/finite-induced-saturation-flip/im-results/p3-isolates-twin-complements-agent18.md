# Exact first disconnection through thirteen isolates: twin-complement obstruction

Agent 18, 7 December 2026. Author-level analytic partial result for Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, online 24 March 2026, Problem 8.2 (arXiv:2506.08810v3 Problem 22). The journal and preprint §8 were inspected; the original asks the eventual-disconnection classification, not specifically the minimum order in this subfamily. No additional verified original problem is claimed.

## Theorem

Write H_t = P3 disjoint union t isolated vertices, r=t+2. Every noncomplete H_t-free graph on

    n <= min(2r-2, r+13)

vertices admits a safe edge addition, and hence has an addition-only path to the complete graph. The exact first disconnected order is 2t+3 for t=0,...,13, with lower bound min(2t+3,t+16) and upper bound 2t+3 for all t. The complement family has the identical connectivity threshold (with deletions replacing additions).

The proof strengthens the previous bound r+12 by excluding all private-coordinate-free cores with at most twelve active coordinates at the new order budget. No computer search is used in the theorem.

## 1. Starting reduction and degree after peeling

Use the exact Agent 5 proofs [exchange product](p3-isolates-flip-threshold-agent5.md) blob 3945070f28e5e533872eb327edc821ad76ec79f3 and [private-coordinate peeling](p3-isolates-private-core-agent5.md) blob 7bbdef5ae37913d084eb1db5a295a01106060558. In particular alpha(G)<=r already gives a safe addition under n<=2r-2. Suppose s=alpha(G)=r+h, h>=1; fix maximum independent set I. Its exchange blocks C_u induce a union B of s anticomplete cliques. Put X=V minus B, m=|X|, q=#nonsingleton blocks, p=s-q. Each x in X is complete to at least h+3 blocks, so has at least h+3-q singleton neighbors. Since m+q+h<=n-r<=13, we have p>=m+2h+2.

Suppose all singleton pairs are blocked. Their distinct columns A_u=N(u) intersect X satisfy the following actual-witness restriction. For any two columns A,B there is an orientation, written A to B, and x in A minus B, together with an independent W subset X minus (A union B) minus {x}, |W|>=3, so that each other column C containing x has |C intersect W|>=3. In addition every W-vertex is complete to >=h+3 of the h+|W| blocks omitted by the witness independent r-set. In particular with q=0, at most h+|W| singleton columns meet W, and all W rows have degree >=h+3 in the full column family. This last assertion is about all columns, not just ones containing x.

Peel private coordinates as in Agent 5, deleting one column at a time whenever it has a coordinate unique among currently retained columns. Let d be the number of deleted columns, M the size of the active row universe, and L the maximum union of two distinct retained columns. Then M+d<=m, the retained family has >=M+2h+2 columns, every active row occurs at least twice, L>=8, and L+3<=M. Every retained column has size <=L-3, at most one has size L-3, and for an oriented maximal-union pair (A,B),

    |A|+3 <= L, |B|+4 <= L, L <= |A|+|B|.

The distinguishing lemma still applies to retained columns, whether or not its actual W uses inactive coordinates. The active row degree is at least h+3-q-d, since at most d columns were removed. The order budget implies

    h+3-q-d >= 2h+M-10.

Consequently M=11 gives core row degree >=3. M=12 forces h=1, m=M=12, q=d=0, and every row has degree >=4. No M<11 or M>12 is possible.

## 2. Maximum union eight, eleven active rows

Let A to B be a maximal-union pair and let x be its distinguishing coordinate. Its active complement R has size three. Every other retained column containing x contains all of R, since it must contain three W-coordinates outside A union B. There are at least two such columns by degree >=3.

Here a=|A|<=5, b=|B|<=4, a+b>=8; all columns have size <=5 with at most one size five. If a=5, the only other possible column containing x and R is {x} union R, contradicting the existence of two. Otherwise a=b=4 and A,B are disjoint. The two other columns containing x must be C={x} union R and D=C union {z}, with z in (A union B) minus {x}; D is the unique size-five column.

If z belongs to A, the pair D,C has only one distinguishing coordinate z, and A is a third column containing z with at most two coordinates outside D. This contradicts the distinguishing lemma. If z belongs to B, |D union B|=8 and the orientation of this pair must be D to B, since the non-distinguished side has size <=4. Every coordinate of D minus B is in C, which is a third column contained in the union. Again the distinguishing lemma is impossible.

Thus M=11 is excluded. Notice that no assumption that the actual W has size three was used in this case.

## 3. Maximum union eight, twelve active rows

All original columns are retained, h=1, q=0, and every row has degree >=4. The maximal pair A,B has a four-row complement R. Its actual W is a subset of R with size three or four. If |W|=3, every other column through x contains {x} union W, and there are at most two distinct such columns (one size four and at most one size five). This contradicts degree >=4.

If W=R, at most h+|W|=5 columns meet W, and every W-row belongs to at least four of these. There are at least three other columns through x containing >=3 W-coordinates. At most one is size five, so two distinct ones C,D are each {x} union a three-subset of W. Write c,d for their respective omitted W-rows; c differs from d. Choose a third such column E, distinct from C,D. Since c is missed by C, every other column meeting W contains c (at most five total, at least four containing c). Likewise E contains d. But C union D={x} union W, so E has at most one coordinate outside their union. For the pair C,D, either orientation uses c or d, and E contains both; the distinguishing lemma fails. Thus L=8 is excluded.

## 4. Maximum union nine: exact twin triples

Now M=12, L=9, h=1, q=d=0, all rows have degree >=4, all columns have size <=6 and at most one has size six. Every pair of union size nine has a three-row complement W equal to its actual witness W. These three rows are twins as incidence rows: at most h+3=4 columns meet W, and each row is in at least four, hence exactly four columns contain W and every other column misses it entirely.

Moreover two such exact complement triples are either equal or disjoint. If they shared a row, their incidences would all coincide. Since each triple is exactly the complement of a pair of columns, a row of one is absent from both columns defining the other, so the two triples must coincide. In particular no larger row twin class can contain one of these exact triples.

For any maximal-union pair A to B, fix its x in A minus B and its exact complement triple W. The four W-containing columns form Q_W. At least three of these contain x (all columns through x other than A), and all columns through x other than A belong to Q_W. Every such column is W union an extra subset S of the nine other rows, with x in S, |S|<=3. At most one column in the whole family has three extras.

We use the following small observation in the next two cases. Suppose W,V are disjoint exact triples. Suppose x,y are distinct remaining rows, >=3 columns of Q_W contain x and omit y, and >=3 columns of Q_V contain y, with at most one of the latter containing x. Suppose additionally that all the x-containing W-columns have <=2 extras, and all the y-containing V-columns missing x have <=2 extras. Among the first family there are two columns with distinct extras {x,u},{x,v}; both u,v differ from y. Among the second there are at least two columns missing x, so one has extras {y,z} with z different from x,y. These columns cannot contain the other triple, since they already contain three plus a remaining row (at least seven if they contained both triples). Cross unions therefore have size 6 plus the union of extras, at most nine. It follows simultaneously z=u and z=v, a contradiction.

### 4a. Distinguished column has size six

Here |A|=6 and |B|<=5. For every x-containing Q in Q_W, the union A union Q contains A and W, already of size nine. Thus its extras are in A and the union has size nine. Its complement V=B minus A is an exact triple. The orientation must be A to Q, because A is size six. Let y be a distinguishing coordinate; y lies in A minus Q, so y differs from x. Every column through y other than A contains V; in particular no W-column through y exists, since such a column would contain both triples and y, size >=7. At least three V-columns contain y, and they miss x since all columns through x other than A contain W. Here A is the unique size-six column, so the needed W- and V-columns have <=2 extras. Apply the observation of §4.

### 4b. Nondistinguished column has size five, and |A|<=5

Here B has size five and x is not in B. For each x-containing Q in Q_W, B union Q contains B,W,x (nine rows). Thus it is exactly this union, with complement V=A minus (B union {x}), an exact triple. For the pair Q,B, a distinguishing row from Q minus B would have to belong to W or be x. Either row appears in another x-containing W-column, which misses V (a column containing both triples and x would have size >=7). Hence the orientation must be B to Q. A distinguishing row y is in B minus Q, and every column through y other than B contains V. It follows that >=3 V-columns contain y and no W-column contains y. Among those V-columns at most one can contain x, namely A, since every other x-column contains W. The two triple families now satisfy the observation of §4: every x-containing W-column has <=2 extras, because a size-three extra set missing y would make a cross union with any y-containing V-column larger than nine. Every y-containing V-column missing x has <=2 extras by the symmetric union argument. Apply the observation.

### 4c. Distinguished column has size five and nondistinguished column size four

The only remaining possible sizes are a=5,b=4, with A and B disjoint. Again there are at least three distinct Q_W columns through x. Their extra sets contain x.

First suppose none of these has three extras. There is at most one with just {x}. For an extra set {x,y}, y in A minus {x}, the union of its W-column and B has size nine, with exact complement triple A minus {x,y}. Two different y in A would give overlapping distinct exact triples, impossible. Similarly for {x,z}, z in B, union with A has size nine and complement B minus {z}; two different z in B are impossible. Thus the three required columns must be Q_0=W union {x}, Q_y=W union {x,y}, and Q_z=W union {x,z} with y in A minus {x}, z in B. Put V_A=A minus {x,y}, V_B=B minus {z}. These are disjoint exact triples, and with W leave precisely x,y,z.

Consider pair Q_z,A of union size nine, whose complement is V_B. In Q_z minus A, the W-rows cannot distinguish (Q_y contains W and misses V_B). In A minus Q_z, y cannot distinguish (Q_y contains y and misses V_B), and no V_A-row can distinguish either: it belongs to four columns, while at most one column in the entire family can contain both V_A and V_B (it would be the unique size-six column). Thus the sole possible distinguishing row is z, on the Q_z side. All other columns through z must contain V_B, hence there are at least three such columns. They cannot contain W or V_A, since together with z that needs seven rows. They cannot contain x, since A and the W-columns are the only x-columns and none of these z-containing V_B-columns is A or a W-column. Their extras among {x,y,z} must therefore be {z} or {y,z}, only two distinct possibilities. Contradiction.

Finally suppose a W-column Q through x has three extras. Its union with A permits at most one extra outside A, and its union with B at most two outside B. Therefore the extras are exactly {x,y,z}, y in A minus {x}, z in B. The same two complement triples V_A=A minus {x,y}, V_B=B minus {z} arise from its unions with B and A. Q is the unique size-six column, so both maximal pairs are oriented from Q. In Q to A the distinguishing coordinate must be z: every W-row occurs in another x-containing W-column, and none of those contains V_B. Hence no other x-containing W-column contains z. In Q to B the distinguishing coordinate must be y: x and every W-row occur in another x-containing W-column missing V_A. Hence no other x-containing W-column contains y. Every x-containing W-column must use extras from {x,y,z}, because including an additional row of V_A or V_B would include a whole extra triple and exceed size six. Thus the only possible other x-containing W-column is W union {x}, fewer than the required three. Contradiction.

All cases of L=9 are excluded. The initial supposition that all singleton pairs are blocked is false. Iterating safe additions proves monotone connectivity. The matching-component argument from Agent 5 gives disconnection at n>=2r-1. Substituting r=t+2 gives the stated exact thresholds.

## 5. Formal verification boundary and further work

[Lean file](../sims/FlipThreshold18.lean) checks eight declarations with the actual Lean 4.36.0-rc2 kernel using Std only: the order budget after peeling, complete size case split, cardinality of distinct elements, the exact twin complement overlap lemma for arbitrary incidence relations, the two-triple cross obstruction, and the final two-possible-extra-sets obstruction. Printed dependencies are standard axioms only (propext, Classical.choice, Quot.sound); no sorryAx, native_decide, or external SAT reflection. The complete graph and case-assembly proof above is analytic; the Lean file is not an end-to-end formalization of the original journal problem.

The general first-disconnection order for t>=14 remains open in the dossier, as does the full Problem 8.2 classification. The new exact-complement method is useful whenever the maximal pair union omits exactly three active rows, and the degree-after-peeling estimate holds generally with 13 replaced by the appropriate order budget. Further independent mathematical review and scoped priority audit remain pending.
