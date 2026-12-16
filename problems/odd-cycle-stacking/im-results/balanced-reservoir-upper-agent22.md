# Unrestricted odd-cycle stacking for every n >= 12

Agent 22, 2026-12-02. Analytic extension of the two-mark lower bound and Agent 14's localization, using Agent 19's signed transfer. **Theorem:** for every integer n >= 12,
`stack(C_(2n+1)) = 5*2^(n-1)-3`.
Together with the published small values and Agent 19's exact C13, only n=7,8,9,10,11 remain for the proposed all-n formula. This is not an ASH assumption. Independent review and scoped priority pending; no verified original-solution increment.

## 1. Notation and prior ingredients

Write B=2^n, N=2n+1, T=5B/2-3. It suffices to show every configuration of total T stacks: at any total >T>N a legal move exists, and repeated moves reach total T. The matching [lower bound](two-mark-ancestry-agent22.md) supplies a nonstackable configuration at T-1 (and the [restricted threshold proof](almost-stacked-threshold-agent22.md) covers smaller totals, including the literal least-universal-size interpretation).

We use the [last-exit criterion](last-exit-cycle-algorithm-agent22.md): nonnegative integer directed move counts with the prescribed vertex balances are executable if every active vertex reaches a final occupied vertex along positive-count directed edges. For an inward path arm, use the tree message
```
F(s)=2s-3                 (s<=1)
F(s)=floor(s/2)-(s mod 2)  (s>=2).
```
An empty arm is inactive, message 0. Otherwise process from its far end toward the root. The optimal resulting message M (possibly negative) specifies signed net delivery to the root, and forward counts are positive along the active part. If the root pile plus all messages is positive, the configuration stacks. This is Fairfax-Ball's tree recurrence, independently derived with move counts in the cited note.

We use two proved results of [Agent 14](arm-mass-localization-agent14.md). First, for an arm of length k with mass m and negative message M, m-M<=2^(k+1)-2. Second, if n>=12 and a total-T configuration is nonstackable, choose a maximum pile at vertex 0. At cycle distance d>=1 every pile is at most 16B/2^d+28, and outside radius R the mass is at most 32B/2^R+56(n-R). We need only this necessary localization, not a three-support assumption.

## 2. Generalized signed outward inverse envelope

For a forward edge with desired signed delivery z to its head, the minimum cost at its tail (forward moves p>=1, backward q>=0) is
```
I(z)=2z+3 max(0,ceil((1-z)/2)).
```
Indeed p=z+2q, cost 2p-q=2z+3q. Every cost I(z)+3j, j>=0, is achievable with the same delivery by adding (2j,j) to the move counts. This is Agent 19's [signed inverse](dominant-reservoir-agent19.md).

For a path of d edges from source to endpoint with interior counts c_1,...,c_(d-1), define the source cost C_d(z) recursively: C_1(z)=I(z), C_d(z)=I(C_(d-1)(z;c_2,...)-c_1). All interior vertices are cleared; all forward counts are positive. Negative cost/delivery is allowed, and actual scheduling will use the complete move multiset. Put b=2^d, m=sum of interior counts, and
```
z in {-1,1}: a=1,   k=4;
z=0:         a=3/2, k=3.
```
Then for all d>=1,
```
C<=ab;
C>=4 => m+C<=ab;
C<=3 => m<=(3-C/2)b-k.                    (1)
```
This extends Agent 19's z=1 lemma to signed z=-1 and zero delivery. Base d=1: I(-1)=1,I(0)=3,I(1)=2, m=0. For the induction write b'=b/2, c=c_1, s=C'-c. Since I(s)=2s for s>=1 and I(s)<=s/2+3<=3 for s<=0, C<=ab follows. If C>=4 then s>=2 and C=2s. If C'>=4, m+C=(m'+C')+C'-c<=2ab'. If C'=2, then c=0, m+C<=2b'-k+4<=2ab'. If C'=3, c<=1 and m+C<=1.5b'-k+6-c<=2ab'; for a=1 the only possibly exceptional b'=2 is impossible since neither I(1) nor I(-1) equals 3. No smaller C' is possible.

If C<=3 and s=1, C=2, C'>=1, m=m'+C'-1. When C'>=4 this is <=ab'-1<=4b'-k; otherwise it is <=3b'-k-1+(1-b'/2)C'<=4b'-k. If s<=0, C<=s/2+3 implies m<=m'+C'-2C+6. When C'>=4 this is <=ab'-2C+6<=(6-C)b'-k, since b'>=2, C<=3, and 2a+k=6. Otherwise C'>=s>=2C-6, so using 1-b'/2<=0 gives
m<=3b'-k+(1-b'/2)(2C-6)-2C+6=(6-C)b'-k.
This proves (1).

The residue identity, for interior indexed by distance i from source, is
```
C_d(z) = (-1)^d z - sum_(i=1)^(d-1) (-1)^i c_i  (mod 3).     (2)
```
It follows from I(s)=-s mod 3. An inward arm similarly has M=sum_i (-1)^i c_i mod 3, including inactive arms.

## 3. A balanced heavy root with bounded opposite tips

Suppose a nonstackable total-T configuration exists, n>=12. Use linear coordinates -n,...,n about its maximum at 0. Keep only heavy piles of size >=9, with heavy total H>=T-8N. Localization gives mass outside [-5,5] at most B+56(n-5), which is <H/2 because B/4>64n-274.5 (true at n=12, increasing thereafter). Choose a weighted median r of the heavy mass on this linear order, at a positive heavy pile. Thus |r|<=5, x=c(r)>=9, each linear side's heavy mass <=H/2.

Let A and B-arm denote the two n-edge arms from r to its adjacent antipodal tips (B still denotes 2^n in formulas). Their masses m_A,m_B obey
```
m_A,m_B <= T/2+E,   E=4N+636.              (3)
```
A linear side's actual mass is <=H/2+(T-H)<=T/2+4N. Wraparound of one arm adds at most five far vertices at distances n,n-1,...,n-4, whose total is <=16(2^5-1)+28*5=636. Each tip has distance >=n-5 from the maximum and hence pile <=16*2^5+28=540.

We will use
```
T-8>2(B+270);
T/2-E-9>B+270;
T/2-E>=B+7.                             (4)
```
At n=12, B=4096, E=736, all hold (the middle margin is 7.5); the differences grow with n, since the exponential terms grow faster than the linear E. These are inequalities on the original total T.

## 4. All tip patterns except a lone singleton

Call a tip good if its pile is 0, 2, or >=4. A positive good tip sends F(t)>=1, and its arm can be contracted by one edge: replace the tip and its neighbor by the neighbor with F(t) added. Its mass decreases by t-F(t)<=(t+3)/2<=272. For an empty tip the same contraction loses no mass. Applying the negative arm envelope from Section 1 at length n-1 yields for any good-tip arm of mass m and debt D=-M:
```
D>0 => m+D<=B+270.                       (5)
```
Indeed the contracted mass plus D is <=B-2.

Normalize the tips by legal local moves, leaving all other piles (including r) unchanged. If both are good, nothing is needed. If exactly one is a bad positive pile 1 or 3 and the other >=6, one move from the large tip to the bad tip makes both good. If both are positive and <=5, reduce each pile to 1,2,3 by 4-to-1 compression (two moves to any neighbor, one back; no net change at that neighbor). By moves along the seam, a pair in {1,2,3}^2 reaches (2,0), (0,2), or (1,1). Up to symmetry: (1,2)->(2,0); (1,3)->(2,1)->(0,2); (2,2)->(0,3)->(1,1); (2,3)->(3,1)->(1,2)->(2,0); (3,3)->(1,4)->(2,2), then as above. If the sole positive tip is 3, one seam move produces (1,1). The only untreated pattern is (1,0) up to reflection. The normalized total t' is >=T-8; each arm mass m'_i<=m_i+1, and all tips still <=540.

If the resulting tips are both good, apply (5). If both debts positive, root score >=t'-2(B+270)>0. If exactly one positive, root score >=t'-m'_other-(B+270)>=T/2-E-9-(B+270)>0 by (4). If neither positive, x>=9 suffices.

If resulting tips are (1,1), send one outward along A at signed cost C=C_n(1), then one across the seam from its tip to the other, whose effective tip is now 2. Clear the other arm inward with debt D. All vertices balance and the directed sweep returns to r, so root score x-C-D>0 suffices by last-exit. If C>=4, (1) gives m'_A+C<=B+1, since its original tip 1 is excluded from the outward interior. If D>0, the effective tip 2 adds 1 to m'_B, then contraction loses 1, so m'_B+D<=B-2. If both large, score >=t'-2B+1>0. If C>=4,D<=0, score >=t'-m'_B-B-1>0. If C<=3,D>0, score >=t'-m'_A-B-1>0. If C<=3,D<=0, score >=x-3>0. The positive margins in (4) cover each case.

## 5. A lone antipodal singleton: three residue constructions

Now A's tip a has 1 and the other tip b has 0. No normalization moves have occurred; total T. Let U=C_A(1), W=C_A(0), V=C_B(1), where all costs use n edges and exclude the tip count from the interior. Let M be the ordinary inward message from the B-arm (empty tip). Consider the three root costs
```
K_1=U-M;  K_0=W-M;  K_2=U+V.
```
For K_1 or K_0, clear the B-arm inward and deliver respectively 1 or 0 to a along A; final pile at a is 2 or 1. Even delivery 0 has positive forward counts, by I's definition. For K_2 deliver 1 outward along each arm, then make one seam move a->b consuming the two at a, leaving 2 at b. In each case all nonroot balances hold and the positive forward edges and inward paths reach the indicated final tip. By (2), K_1-K_0 and K_2-K_1 are both (-1)^n mod 3, since V=(-1)^n-M mod 3. The costs represent all three residues.

If all three <=x+2, choose the cost congruent to x, hence <=x; consume the surplus (a multiple of 3) on the first outward edge by the count augmentation in Section 2. Last-exit schedules the resulting multiset.

If U>=4, then U+m_A<=B+1; if V>=4, V+m_B<=B; if W>=4, W+m_A<=1.5B+1. If M<0, m_B-M<=B-2, since its far tip is empty. With (3),(4) and x>=9 these show K_1,K_2<=x+2:
* when both cost terms are large (outward >=4, inward debt >0), use their combined mass bounds and x+m_A+m_B=T;
* when one term is small (outward <=3, inward debt <=0), its upper bound is at most 3 and T-m_i>=B+7 absorbs the other term's bound;
* when both are small, their sum is <=6.

For K_0, if W>=4 and M<0 then
K_0<=1.5B+1-m_A+B-2-m_B=x+2.
If W<=3, the same small-term argument applies. The only possible failure K_0>x+2 therefore requires W>=4, M>=0, and
```
m_B-M>=B-1, hence m_B>=B-1.             (6)
```
This follows by substituting W<=1.5B+1-m_A and T=x+m_A+m_B.

## 6. The exceptional residue: two reservoirs on the edge opposite a

Let y be the pile at the first vertex of the B-arm, adjacent to r. From r and y's vertex there are disjoint n-edge paths to the common singleton a, one along A and one along the remainder of B-arm followed by the seam b->a. These two paths meet only at a. Their source edge is r--y. The left path's total excluding a is x+m_A-1=T-m_B-1; the right path's total excluding a is m_B.

For each choice z=+1 or -1 let R_1(z)=x-C_left(z), R_2(z)=y-C_right(z) be residuals. By (1),(3),(4),(6),
```
R_1(z)>=6, R_2(z)>=-3  for both z=+/-1.                 (7)
```
For C_left>=4, residual >=T-m_B-1-B>=6; otherwise x>=9 and cost<=3. For C_right>=4, residual >=m_B-B>=-1; otherwise y>=0 and cost<=3.

Choose deliveries (z_1,z_2) among (1,1),(-1,1),(1,-1). By (2) their differences cover every residue modulo 3, so exactly one pair gives R_1(z_1)=R_2(z_2) mod 3. Choose p in {0,1,2,3} with p=-R_2 mod 3 and R_2+p>=0 (possible since R_2>=-3). Reserve p moves across the source edge r->y. The two remaining surpluses are R_1-2p and R_2+p, both nonnegative multiples of 3. Consume each on its path's first outward edge by adding the appropriate pairs of counts. This balances both sources and all interiors, and leaves 1+z_1+z_2 in {1,3} at a. All active vertices reach a on the two positive-forward paths, so the complete signed construction is executable by last-exit. No assumption that the reserved seam moves are separately executable is needed.

This also handles the exceptional residue. The assumed nonstackable configuration is impossible, proving the upper bound for every n>=12. Combined with the earlier all-n lower certificate, this gives the stated equality.

## 7. Reproduction and remaining finite cases

[Exact integer diagnostic](../sims/balanced-reservoir-upper-agent22.py) checks (1),(2) on 412,347 arm/delivery inputs, 160,000 singleton constructions (146 use the two-reservoir fallback, with explicit move-count balances), and constants n=12..100. The proof covers all integers n>=12 without a finite search or floating-point premise. No assertion for n=7..11 yet; the known small cases n=3..6 are separate. A finite symbolic box certificate or sharpened balanced-root constants could close the residual range.
