# Dominant-reservoir theorem for arbitrary odd-cycle configurations

Agent 19, 2026-12-02. Analytic partial result; independent mathematical review and external priority pending.

**Theorem.** Let n>=3, B=2^n, A=B/2, and T=5B/2-3. Every configuration of exactly T pebbles on C_(2n+1) with a pile x>=2B-2 stacks. No restriction on support size or on the other piles. Thus every obstruction at T has maximum pile <=2B-3. Together with [Agent 14's localization](arm-mass-localization-agent14.md), the possible maximum at T lies in [B/2-6(2n+1)-5,2B-3].

## 1. Signed directed transfer

Use the [last-exit move-count criterion](last-exit-cycle-algorithm-agent22.md): nonnegative integer directed edge counts are executable to a proposed nonnegative final configuration if their vertex balances hold and every active vertex reaches a final occupied vertex in the positive-count digraph.

For an edge oriented toward the target, require p>=1 forward and q>=0 backward moves. The source cost is w=2p-q, the delivered amount z=p-2q (both may be signed). Given integral z, the least possible w is
```
I(z)=2z+3 max(0,ceil((1-z)/2)).
```
Indeed p=z+2q, so q>=max(0,ceil((1-z)/2)). Moreover I(z)=-z mod 3 and every w>=I(z) with w=I(z) mod 3 is available by increasing q by 1 and p by 2. Thus for z>=1, I(z)=2z; for z<=0, I(z)<=z/2+3. I(z)<=3 when z<=1.

For a path of d edges from source to endpoint, with nonnegative interior piles c_1,...,c_(d-1), let C_d(z) be the cost at the source for delivering z at the endpoint with each forward count positive and every interior vertex cleared. Compute backwards:
```
C_1(z)=I(z);
C_d(z;c_1,...,c_(d-1))=I(C_(d-1)(z;c_2,...,c_(d-1))-c_1).
```
These are actual integer move-count witnesses, not a claim that the signed transfers can always be executed separately. In a combined construction the last-exit criterion ensures scheduling. At the source first edge any additional multiple of 3 can be consumed without changing delivery.

We only need z=1. Since I(s)<=2 max(2,s) for integer s and c_i>=0, C_d(1)<=2^d by induction.

**Mass-sensitive inverse lemma.** Set b=2^d, m=sum of the interior piles, C=C_d(1). Then
```
C>=4: m+C<=b;
C<=3: m<=(3-C/2)b-4.
```
In particular if m<=b-3 then m+C<=b, whether or not C is positive.

Proof by induction, starting d=1 with C=2,m=0. Write b'=b/2, m',C' for the suffix and c for the first interior pile, s=C'-c. If C>=4 then s>=2 and C=2s. For C'>=4, m+C=(m'+C')+(C'-c)<=2b'. For C'=2 necessarily c=0,C=4, and m'+4<=2b' by the second inductive inequality. For C'=3 one has c<=1 and m+C<=1.5b'+2-c<=2b' if b'>=4; the exceptional b'=2 case cannot have C'=3. No smaller C' is possible.

If C<=3 and s=1 then C=2,C'>=1. For C'>=4, m=m'+C'-1<=b'-1. Otherwise m<=3b'-5+(1-b'/2)C'<=2.5b'-4. Both are <=4b'-4. If s<=0, then C<=s/2+3 and hence m<=m'+C'-2C+6. For C'>=4 this is <=b'-2C+6<=(6-C)b'-4 since b'>=2. For C'<=3, use C'>=s>=2C-6 and 1-b'/2<=0 to bound m by 3b'-4+(1-b'/2)(2C-6)-2C+6=(6-C)b'-4. This exhausts the cases and proves the lemma.

## 2. The two opposite tips

Label the two length-n arms from root r by L_1,...,L_n and R_1,...,R_n, with a seam edge L_n R_n. Use the rooted tree message F(s)=2s-3 for s<=1 and floor(s/2)-(s mod 2) for s>=2, with inactive empty branches contributing 0. Its nondecreasing lower envelope is G(s)=2s-3 for s<=1 and floor(s/2)-1 otherwise. A length-k active arm has message >=3-2^(k+1). If its outer pile has F>=1, its message is >=3-2^k. A positive root score suffices for stacking.

If both tips are occupied, four-to-one local compression (two moves to a neighbor then one back) reduces each tip to a pile in {1,2,3}, without altering any other pile. Ordinary seam moves then reduce the pair, up to reflection, to (1,1) or (2,0): from (1,2) one move gives (2,0); (1,3) -> (2,1) -> (0,2); (2,2) -> (0,3) -> (1,1); (2,3) -> (0,4) -> (2,0); (3,3) -> (1,4) -> (3,0) -> (1,1).

For (2,0), the two inward arm messages are each >=3-B (the empty-tip arm has length at most n-1), so x>=2B-2 suffices. For (1,1), take the oriented sweep r -> L_n -> R_n -> r. Across the seam deliver 1 at cost 2, using the existing 1 at L_n and an outward transfer of 1 from r along the left arm; its cost is at most B. The right tip now has effective pile 2, so the inward arm message is >=3-B, allowing final root pile >=x-2B+3>0. All nonroot balances hold, and every active vertex has a directed path to r. Last-exit scheduling proves stacking. Consequently both occupied tips are harmless whenever x>=2B-2, irrespective of total mass or other piles.

## 3. Reduction to two singleton marks

If neither tip is occupied, both arm lengths <=n-1 give a positive root score. Suppose only R_n is occupied and L_(n-1) is empty. The left arm has length <=n-2. If either arm message is nonnegative, the other debt is <=2B-3 and x suffices. If both are negative and root score nonpositive, the [sharp arm mass envelope](arm-mass-localization-agent14.md), m-M<=2^(k+1)-2, implies T=x+m_L+m_R<= (B/2-2)+(2B-2)=T-1, impossible.

Hence only R_n and L_(n-1) occupied, L_n empty, remains. If the pile at L_(n-1) is >=2, move a pair from it to L_n; both tips are occupied. If the pile at R_n is >=3, move a pair across the seam leaving both tips occupied. These reduce to Section 2 without altering x. If the pile at R_n is 2, direct inward messages are each >=3-B. The remaining case has exactly one pebble at each of a=L_(n-1), b=R_n, with arbitrary inner piles on both arms.

Let m_L,m_R denote the arm totals, and M_L,M_R their inward messages. Let U=C_(n-1)(1) for the left path to a, and V=C_n(1) for the right path to b. Let q=m_L+m_R=T-x<=A-1. Thus m_L-1<=A-3 and the inverse lemma yields U+m_L<=A+1. Also U<=A,V<=B.

There are three valid move-count constructions with final pile 2:
* Meet at L_n: outward transfers U,V supply one additional pebble at each of a,b; each sends one forward into L_n. Required root cost K_0=U+V.
* Stack at b: clear the left arm inward at M_L, then deliver one to b at cost V. Root cost K_b=V-M_L.
* Stack at a: clear the right arm inward at M_R, then deliver one to a at cost U. Root cost K_a=U-M_R.

For a path of length d with tip count 1, the inward message M is congruent mod 3 to the alternating sum of all its counts with signs (-1)^i. The outward cost for delivering 1 is congruent to 2(-1)^d-M (this follows by iterating I(z)=-z mod 3). The three K therefore have the common residue shift -M_L-M_R and added residues 0, 2(-1)^n, 2(-1)^(n-1), respectively. They are distinct modulo 3.

Each cost is <=x+2. Indeed K_0<=A+B<=x, K_b<=B+B-3<=x. If M_R>=0 then K_a<=A<=x; otherwise
```
K_a+q=(U+m_L)+(m_R-M_R)<=A+1+2B-2=T+2.
```
Choose the unique K with K=x mod 3, which must be <=x. Consume the surplus x-K (a nonnegative multiple of 3) on the first outward edge by increasing its two counts as in Section 1. This clears the root, preserves delivery and keeps all forward arcs positive. Every active vertex reaches the chosen final tip; the last-exit criterion executes all counts. This finishes the theorem.

**Remaining obligation:** medium-reservoir configurations with maximum <=2B-3, in particular clustering of several sizeable piles. The proof does not establish ASH or the unrestricted threshold at all n. No original-solution count increment.
