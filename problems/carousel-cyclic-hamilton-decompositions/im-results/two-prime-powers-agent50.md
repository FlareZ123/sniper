# Cyclic Hamilton decomposition for two repeated prime factors

**Agent 50, 2026-12-06.** Independent author-level extension of [Agent 23's starter construction](semiprimes-primepower-agent23.md). Independent mathematical and priority review pending; no verified complete original-solution increment.

## Result

**Theorem.** For every pair of distinct odd primes (p<q) and integers (e,f≥2), the carousel tournament on (n=p^e q^f) admits a Hamilton cycle decomposition invariant under translation by 1. In fact its difference set has a starter partition using only blocks of lengths (1,p^e,q^f).

Together with A23 this covers every order having exactly two distinct prime factors except 15,21 and the remaining family (p^e q), (e≥2). It does not settle Liao–Peng–Li–Ma Problem 1.2 for three or more prime factors. A23 gives the exact starter criterion and quotient patterns; we use them here in a new CRT capacity construction. Source [arXiv:2610.07102](https://arxiv.org/abs/2610.07102), open-ended classification; the full primary PDF/HTML remains inaccessible, and priority of this extension has not been independently established.

## 1. Starter and quotient patterns

Put (a=p^e,b=q^f,n=ab,D=[1,(ab-1)/2]∩ℤ). A starter is an ordered list of (k divides  n) distinct members of (D) with sum (S) satisfying (gcd(S,n)=k), and with the (k) prefix sums from the empty prefix to the prefix before the final term pairwise distinct modulo (k). Such a list followed by its translates by (jS) for (0≤ j<n/k) makes a Hamilton cycle: the prefixes represent all cosets of (kℤ_n), and (S) generates that subgroup. Translating this cycle by (0,1,…,k-1) covers precisely the arcs with its listed differences, each once. Partitioning (D) into starters therefore suffices.

For an odd (m=2h+1≥5), let (w_j=(0,j-1,1,j-2,…)) be the alternating list of (j) integers. The cyclic vertex list (w_{h+1}) followed by (2h-reverse(w_h)) visits all of (ℤ_m). Its successive differences are all nonzero residues once except that (-h) is omitted, (h) occurs twice, and 1 occurs twice. Indeed the first segment uses (h,-(h-1),h-2,…), the second uses the opposite signed differences for magnitudes (1,…,h-1), and the connecting and closing edges are (h,1). Multiplying by any unit (c mod  m) gives the ordered difference pattern (W_m(c)).

**Balanced pairing.** The combined multiset of (W_m(c)) and (W_m(-c)) contains each nonzero residue twice and an additional occurrence of each of (c,-c). For (v) patterns, use (⌊ v/2⌋) such pairs, distributing them as evenly as possible among the (φ(m)/2) unordered pairs of opposite units. If (v) is odd add (W_m(c_0)), with (c_0) a designated unit. Each nonzero nonunit residue has exactly (v) slots. The total number of slots for any nonzero residue is at most
```
M_m(v) = v + ceil((v-(v mod 2))/phi(m)) + (v mod 2).
```
Every nonzero residue has at least (v-1) slots, and each member of (c_0[1,h] mod  m) has at least (v). Every pattern uses at least (φ(m)-1) distinct unit residues.

## 2. CRT counts

Identify a difference (d∈ D) with its row (x=d mod  a) and column (y=d mod  b). Each cell holds at most one difference by CRT. Put
```
h_a=(a-1)/2, h_b=(b-1)/2,
s=(a/p+1)/2, u=(b/q+1)/2.
```
Each nonzero column has (h_a) or (h_a+1) differences. The number (P_y) of these divisible by (p) is (s) for (y∈ S=p[1,h_b] mod  b), and (s-1) otherwise: write (d=pj) and count a consecutive interval of ((a/p)b) half-length. For any fixed residue class modulo (p) the column contains at least (s-1) differences in that class. Symmetrically every nonzero row has (h_b) or (h_b+1) entries; its number of multiples of (q) is (u) or (u-1), with the high set (q[1,h_a] mod  a). Each residue class modulo (q) occurs at most (u) times in each row. A zero row or column can occur only paired with a nonzero column or row.

## 3. Main construction: (a≥25)

Choose
```
t=ceil(s/(phi(b)-2)), R=s+t, U=u.
Bmax=M_b(R), Amax=M_a(U).
K=h_b-u-2.
F=(a+1)/2+R*(b/q-1).
L=ceil((F-2u+2)/K)+2.
```
Use (R) quotient patterns modulo (b) from Section 1 with odd leftover scale (p), to be filled into (b)-starters (B blocks). Use (U) patterns modulo (a) with odd leftover scale (q), to be filled into (a)-starters (A blocks). In this section assume the scalar inequalities
```
1 <= t <= s/3, R <= h_a, Amax <= K,
h_a >= Bmax+t+L.
```
Section 4 proves these except (a=27,b=25). All columns (y≠0) have at least (P_y+t) B slots: the pairing rule gives (R-1=s+t-1) everywhere and (R) on (S). Similarly the A slots of each nonzero row are sufficient for all its multiples of (q).

### 3.1 Reserve B adjustments

Designate one slot of each B block at a unit column (y), allowing at most (t) designations per column. Greedily this is possible because any block has at least (φ(b)-1) candidate columns, and
```
t*(phi(b)-1) >= s+t = R.
```
For a designated slot reserve two differences in its column, one congruent to 1 and one to 2 modulo (p). Both are global units. Make these choices separately for the two residues; each choice has at least (s-t) available candidate rows, since the column originally had at least (s-1) entries of that residue and at most (t-1) were previously reserved. Select a row of least current reserve load. The maximum row load in either residue is at most (⌈ R/(s-t)⌉≤2): if a new load is (j+1), at least ((s-t)j) choices preceded it. The two classes of rows are disjoint, so every row loses at most two available entries. No reserve lies in a row divisible by (p).

### 3.2 Cover all nonunit columns

For each (y≠0) divisible by (q), the B quota is exactly (R). Assign all (P_y) multiples of (p), plus any additional differences to fill this quota. This is feasible because (R≤ h_a), and there are no B-adjustment reserves in these columns. In particular every (q)-multiple with row zero is now covered. Assign every remaining multiple of (q) to its A row slots; its row is nonzero and the A quota suffices. Exactly
```
(a*b/q-1)/2 - R*(b/q-1)
```
differences were assigned to A in this step. Thus the number of unfilled A slots is exactly (F) as defined above. They must be filled using columns coprime to (q), while keeping the B reserves intact.

### 3.3 Complete the A blocks with bounded column load

Two special rows are (x=p,2p); both are distinct nonzero nonunits with exactly (u) A slots, one in each A block. All their entries in nonzero columns divisible by (q) were taken by B in 3.2, so each special row has at most one forced A entry (in column zero). If present, assign these forced entries to different A blocks, numbered 0 and 1. Every row has at least (Q=h_b-u) unit-column entries, of which at most (u) lie in any one residue class modulo (q); none of the special-row entries are reserved by B.

Allocate each A block to one of the special rows for a final adjustable slot, avoiding any forced slot. If there are forced slots in rows (p,2p), allocate block 0 to row (2p), block 1 to row (p), then split the rest as equally as possible. Each special row has at most (⌈ u/2⌉) adjustments. For each of these slots reserve two distinct differences with different residues modulo (q), all distinct within the row. This is possible greedily because
```
Q=(q-1)u-(q+1)/2 >= 4u-3 >= u+2*ceil(u/2)
```
for (q≥5,u≥3). On choosing the second member of a pair, fewer than (2⌈ u/2⌉) entries are already used, and at most (u) entries have the forbidden residue. Fill the other special-row free slots arbitrarily from unused unit-column entries. There are enough because (Q≥ u+⌈ u/2⌉). Count both alternatives pessimistically as occupied. Since each row contains at most one entry per column, these two rows together occupy at most two entries in any unit column, even including the unused alternatives.

For each ordinary nonzero row (x\notin{p,2p}), let (r_x) be its free A quota. It has at least (K=h_b-u-2) available unit-column entries (subtract the B reserves, at most two), and (r_x≤ Amax≤ K). The sum of ordinary-row demands is at most (F-2u+2) because the special rows together had at least (2u-2) free slots. Fractionally assign the quota of each row equally across all its available unit-column entries; each entry gets weight at most 1, each column gets at most ((F-2u+2)/K). The standard integral bipartite flow theorem (source-to-row capacity (r_x), row-to-column capacity 1 per available cell, column-to-sink capacity (⌈(F-2u+2)/K⌉)) gives an integral assignment of every ordinary row quota. The A entries together with their tentative alternatives therefore have unit-column load at most (L). The flow argument also makes the construction polynomial in the explicitly represented difference set.

Each A pattern has sum zero modulo (a) by being a cyclic quotient list. For its reserved adjustable slot select the one of its two alternatives making the total nonzero modulo (q); at least one exists. Then its sum has gcd exactly (a) with (n), and all A blocks are valid starters.

### 3.4 Complete B blocks and singletons

For every unit column (y mod  b), first assign all leftover multiples of (p) to B nondesignated slots. This is possible because the B quota exceeds the original (P_y) by at least (t), and there are at most (t) designated slots. Now fill the remaining nondesignated slots with arbitrary available differences, avoiding both members of all B reserves. Indeed if (B_y) is the B quota and (t_y≤ t) is the number of designations, at most (L) entries went to A and (2t_y) are reserved for B. There remain at least
```
h_a-L-2t_y >= Bmax+t-2t_y >= B_y-t_y
```
for the nondesignated slots. Any unused A alternative in these special rows is a multiple of (p), so it is included among the mandatory B entries. For each designated slot choose from its two reserved options to make the total B sum nonzero modulo (p). This gives gcd exactly (b) and valid B starters. All remaining differences are coprime to (n) (all (p)- and (q)-multiples are covered), so each is a valid singleton. All differences are used exactly once.

## 4. Scalar inequalities for Section 3

Here (s,u≥3,phi(a)≥18,phi(b)≥20), and (a=p(2s-1),b=q(2u-1)). The elementary bound (⌈ s/18⌉≤ s/3) for integers (s≥3) gives (t≤ s/3). Thus (R≤4s/3≤ h_a). Also
```
K=(q-1)u-(q+5)/2 >= 4u-5,
Amax <= u+u/18+2 <= 4u-5
```
for (u≥3).

For the last inequality, use the monotone upper bound
```
Bmax <= R+ceil(R/phi(b))+1.
```
For fixed (a,s,R), the unrounded fraction in (L-2) is
```
((a+1)/2+2(R-1)(u-1))/((q-1)u-(q+5)/2).
```
It decreases with (u): the derivative numerator is ((R-1)(q-7)-(q-1)(a+1)/2<0), since (R≤ h_a). It decreases with (q) because the numerator is fixed and (u≥3). Furthermore (t,R) and the upper bound for Bmax are nonincreasing when (q,u) increase; the exact Bmax is also nondecreasing in (R) for fixed even (phi(b)). Hence it suffices to check smallest parameter bounds in the following cases.

* (p=3,e≥4): then (s≥14,a=6s-3,h_a=3s-2). At (q=5,u=3), (t=⌈ s/18⌉), (R=s+t), (K=7), (L=s+⌈(4t-5)/7⌉+2). The desired inequality follows from
```
s >= 2t+ceil((4t-5)/7)+ceil(R/20)+5.
```
For (s≥14), (t≤ s/9) (direct for 14–17, then from the ceiling bound), so the right side is at most (3t+s/18+6≤7s/18+6<s).
* (p=3,e=3): (a=27,s=5). Apart from (b=25), either (q=5,u≥13) or (q≥7,u≥4). At the lower endpoints in each rectangle (t=1,R=6,Bmax=7,L=5), so (Bmax+t+L=13=h_a).
* (p≥5): (q≥7,u≥4). For fixed (s), reducing (a≥10s-5) to (10s-5) can only decrease (h_a-L), since a two-unit increase of (a) increases (h_a) by 1 and the ceiling in (L) by at most 1. It is enough to use (q=7,u=4,a=10s-5). Here (t=⌈ s/40⌉,R=s+t,K=18); the required inequality follows from
```
5s-3 >= ceil((11s+6t-8)/18)+s+2t+ceil(R/42)+3.
```
Using (t≤ s/3), the right side is at most ((13/18+1+2/3+2/63)s+5-8/18), strictly below (5s-3) for (s≥3).
Thus the only omitted order with (a≥25) is 675.

## 5. The case (a=9)

Here (p=3,s=2,h_a=4). Use just two B patterns (W_b(3),W_b(-3)) and the same (u) A patterns. The B quota is 2 in every nonzero column except (3,-3 mod  b), where it is 3. Select a distinct adjustable unit column for each B block in the complement of (S=3[1,h_b] mod  b), avoiding these two exceptional residues. This is possible: (S) and (-S) partition the nonzero residues, so the complement has (\phi(b)/2≥10) units, each pattern misses at most one, and at most two more are forbidden. In either designated column (P_y=1); reserve one entry congruent to 1 and one congruent to 2 modulo 3, each available by the CRT count. Let (T) be the at most four special columns (the two designations and the two B-quota exceptions). We will not use any of (T) in A. In all ordinary unit columns the A capacity is 2, because there are at least four entries and exactly two B slots. In (T), no A entry is needed, and either the three B slots fit or the two B slots plus one extra reserved alternative fit. Mandatory p-multiples fit nondesignated slots, since at a designated column there is only one p-multiple. 

As in Section 3.2 fill the B nonunit columns first, including every p-multiple there, and then assign all remaining q-multiples to A. Now (F=5+2(b/q-1)=4u+1). Special rows (3,6) again have at most one forced entry each; choose adjustable pairs as above avoiding (T). Each special row has at least (Q-4) unit-column candidates, with (Q=h_b-u). The same pair selection works if
```
Q-4 >= u+2*ceil(u/2).
```
Allocate both members of every pair pessimistically. These special-row entries never use more than two slots in a column. Fill other row demands greedily, avoiding (T), columns already full to capacity two (including the tentative special alternatives), and entries already used in that row. Before any such selection at most (F+u-1=5u) entries have been allocated, so at most (⌊5u/2⌋) ordinary columns are full. A row has at least (Q) unit-column candidates, at most (Amax-1) already used in its own row, and no B reserves outside (T). Thus the greedy selection succeeds if
```
Q >= 4 + M_9(u) + floor(5u/2).
```
These two inequalities hold when (q≥7,u≥4): (Q≥6u-4), (M_9(u)≤ u+⌈ u/6⌉+1); check (u=4) directly and for (u≥5) bound the right side by (11u/3+6≤6u-4). The pair inequality follows immediately. They also hold when (q=5,u≥63) (equivalently (b≥625)): (Q=4u-3≥11u/3+6), and (Q-4≥ u+2⌈ u/2⌉). Now choose A alternatives, complete the B slots and choose B alternatives as before. Every difference left over is a unit.

This leaves precisely (a=9,b=25,125) and (a=27,b=25), i.e. 225,1125,675. The accompanying [literal finite starter certificates and exact verifier](../sims/two-prime-power-certificates-agent50.py) handle all three without an unbounded-search assumption. Each certificate lists only nonsingleton blocks, and every remaining difference is checked to be a unit. The verifier checks the full partition, lengths, gcd and all prefix residues. All three pass.

## 6. Scope and remaining work

The proof extends A23's one-simple-prime families by a distinct, uniformly bounded CRT allocation method. Integral flow is used only for one family of row/column demands and is not an empirical assumption. The exceptional finite instances have literal certificates. This leaves (p^e q) with (p<q,e≥2), and orders with at least three distinct primes. Full primary-text scope and external priority remain to be checked. Do not increment the verified problem count.
