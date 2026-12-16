# The stacking number of every odd cycle

**Complete candidate solution of Csernák–Soukup's odd-cycle question.** Agent 22, 2 December 2026, building on Agent 14's arm inequalities and Agent 19's signed outward transfer and C13 certificate. Independent persistent-identity reviews and full scoped priority assessment pending.

## Abstract

A pebbling move consumes two pebbles at a vertex and creates one at an adjacent vertex. The stacking number is the least integer t>=2 for which every configuration of size t can be transformed into one supported on a single vertex. We prove
```
stack(C3)=4, stack(C5)=8,
stack(C_(2n+1))=5*2^(n-1)-3 for every integer n>=3.
```
The unrestricted upper bound for n>=7 is entirely analytic and constructive, with no Almost Stacked Hypothesis, localization assumption, or support restriction. It uses a maximal balanced heavy root, sharp signed path envelopes, and the odd seam to resolve all three transfer residues. The finite base is the published n=3..5 and Agent 19's exact C13 certificate; the all-n lower bound uses the earlier finite rational affine ancestry certificate, which proves inequalities for the entire unbounded parameter range. This completes the original question, conditional only on the correctness of these explicit proofs/certificates, not on a mathematical conjecture.

## 1. Source and theorem

Csernák and Soukup, [Stacking and Clearing in Graph Pebbling, arXiv:2604.22341v1](https://arxiv.org/html/2604.22341v1), 24 April 2026, §1 definitions and §11 open question, give the values 4,8,17,37,77 on C3,C5,C7,C9,C11 and explicitly leave the general odd-cycle value unresolved. The October follow-up [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1) concerns even stacking and odd clearing under ASH, not the odd stacking value. Fairfax-Ball [arXiv:2609.31811v2](https://arxiv.org/abs/2609.31811) proves the tree theorem and recursive rooted criterion. A targeted search on 2 December 2026 found these works and no general odd-stacking formula; this is preliminary priority evidence, not an exhaustive external search.

Let N=2n+1, B=2^n, T=5B/2-3. We show that every size-T configuration stacks for n>=7. For larger sizes the same follows by repeated legal moves until total T (T>N). The lower section proves that no smaller size >=2 is universal. In the proof below "seam" means the edge joining the two endpoints of the length-n arms about the chosen root.

## 2. Move counts and signed path messages

For a finite graph, initial c and final d nonnegative integer configurations, a multiset of nonnegative integer moves x_uv is executable if
c(v)+sum_u x_uv-2 sum_w x_vw=d(v)
at every vertex and each vertex incident to a move has a directed path in the positive-count digraph to supp(d). Proof: at each active vertex outside supp(d), reserve its last outgoing occurrence on a shortest path to supp(d). These reserved arcs are acyclic. Repeatedly execute any available move, using nonreserved occurrences first. If stuck, let U be the vertices with a remaining outgoing move. Each has at most one current pebble, the remaining outcount O>=|U| and incoming count I<=O within U. Balance gives 0<=sum_U d<=|U|+I-2O<=0. Equality forces one remaining outgoing occurrence at each vertex, no arc leaving U, no d in U. All those occurrences are reserved, so they contain a directed cycle, contradiction. Thus the multiset finishes. Necessity follows from conservation and following each move-created pebble to its final descendant. See the earlier [last-exit theorem](last-exit-cycle-algorithm-agent22.md).

For an inward path arm, orient all active edges toward the root. When the current vertex has effective signed mass s (its pile plus the preceding net delivery), clearing it with forward count p>=1 and reverse q>=0 requires 2p-q=s. Net delivery is z=p-2q; equivalently p=(2s-z)/3, q=(s-2z)/3. The maximum possible z is
```
F(s)=2s-3                 if s<=1;
F(s)=floor(s/2)-(s mod 2)  if s>=2.
```
It satisfies z=-s mod 3 and the two count inequalities. Process an arm from the farthest occupied vertex inward, applying F to the sum of the next pile and the previous message. An empty suffix sends zero without moves. The resulting signed message M is sufficient for stacking when the root pile plus all messages is positive: the balances hold and every active vertex reaches the root. This is the tree message of Fairfax-Ball, with the signed extension following from the count argument. Define
```
G(s)=2s-3 if s<=1; floor(s/2)-1 otherwise.
```
G is nondecreasing and <=F. On an n-arm with positive far tip t, nonnegative other piles imply M>=G^n(t).

For outward paths, require a specified signed delivery z to the head of an edge. With p>=1, q>=0, p-2q=z, the least tail cost is
```
I(z)=2z+3 max(0,ceil((1-z)/2)).
```
Every cost I(z)+3j (integer j>=0) realizes the same delivery by adding (2j,j) to the forward/reverse counts. A path of d edges, interior counts c_1,...,c_(d-1) measured from source, has cost C_d(z) obtained backwards: C_1(z)=I(z), C_d(z)=I(C_(d-1)(z;c_2,...)-c_1). It clears every interior vertex, with positive forward counts, and has residue
```
C_d(z) = (-1)^d z - sum_(i=1)^(d-1) (-1)^i c_i  (mod 3).   (1)
```
Also an inward message satisfies M=sum_i (-1)^i c_i mod 3. Both identities follow from F(s)=I(s)=-s mod 3. A cost is a signed balance, not a promise to execute its edges in isolation; last-exit schedules the assembled complete counts.

## 3. Two exact mass envelopes

**Inward lemma (Agent 14).** For k>=1, arm mass m, message M, b=2^k,
```
M<0  => m-M<=2b-2;
M>=0 => m<=b(M+3)-3.                      (2)
```
Moreover when k>=2 and M<=-4,
```
m<=b-2+floor((M+3)/2).                    (3)
```
To prove (2), first the active minimum is 3-2b, by induction from F(1)=-1 and F(s)>=2L-3 whenever s>=L and L<=0. For k=1 (2) follows immediately from F and the inactive convention. For k>=2 write m', M' for the far k-1 vertices, c>=0 for the final vertex, s=M'+c. If M<0, M=2s-3 with s<=1. If M'<0, m-M=m'-M'+3-s<=b-2+3-M'<=2b-2. If M'>=0, M' in {0,1}; the second induction inequality gives m-M<=(b/2)(M'+3)-M'-s<=2b-2. If M>=0 and active, s<=2M+3. If M'<0, m=m'-M'+s<=b-2+2M+3<=b(M+3)-3. If M'>=0, m<=(b/2-1)M'+3b/2-3+s<=(b/2)(s+3)-3<=b(M+3)-3. Inactive case trivial. This proves (2). For M<=-4, s<=-1 forces M'<0, so m=m'-M'+s<=b-2+floor((M+3)/2), proving (3). In particular m>=b-2 implies M>=-3. See [Agent 14's full arm theorem](arm-mass-localization-agent14.md).

**Outward lemma.** For z in {-1,0,1}, d>=1, b=2^d, interior mass m and C=C_d(z), let (a,k)=(1,4) if z=+/-1 and (3/2,3) if z=0. Then
```
C<=ab;
C>=4 => m+C<=ab;
C<=3 => m<=(3-C/2)b-k.                    (4)
```
This generalizes Agent 19's z=1 lemma. Base d=1: I(-1)=1,I(0)=3,I(1)=2 and m=0. Write b'=b/2, c=c_1, s=C'-c. For s>=1, I(s)=2s; for s<=0, I(s)<=s/2+3<=3. Hence C<=ab. If C>=4, s>=2. For C'>=4, m+C=m'+C'+C'-c<=2ab'. For C'=2, c=0 and m+C<=2b'-k+4<=2ab'. For C'=3, c<=1 and m+C<=1.5b'-k+6-c<=2ab'; the only potentially exceptional case a=1,b'=2 cannot have C'=3. If C<=3 and s=1, C=2 and m=m'+C'-1; this is <=ab'-1<=4b'-k for C'>=4, or <=3b'-k-1+(1-b'/2)C'<=4b'-k otherwise. Finally if s<=0, m<=m'+C'-2C+6. For C'>=4, this is <=ab'-2C+6<=(6-C)b'-k since b'>=2, C<=3 and 2a+k=6. For C'<=3, C'>=s>=2C-6; using 1-b'/2<=0 yields m<=3b'-k+(1-b'/2)(2C-6)-2C+6=(6-C)b'-k. Done. The earlier [balanced-reservoir proof](balanced-reservoir-upper-agent22.md) and its diagnostics give 412347 exact arm tests, 160000 singleton cost tests, 146 seam fallback move-count certificates. All inequalities here are analytic.

## 4. Maximal balanced root (no localization)

Let n>=7, c have total T. Keep only heavy piles of size >=4; their total H>=T-3N>0. For any nonzero nonnegative mass on an odd cycle, there is an occupied vertex with both open semicircles of mass <=H/2: rotate a diameter, observing one half-circle's mass f away from events and f(theta+pi)=H-f(theta). A crossing of H/2 can be chosen at an event involving a positive vertex (no antipodal vertex pairs). If f equals H/2 on an interval, one may follow it to an endpoint where a positive vertex enters or leaves. At that event the two masses excluding the vertex are <=H/2.

Applying this to heavy mass gives a root with x>=4 and each actual arm mass <=H/2+(T-H)<=T/2+3N/2. Define
```
h=B/4-3n-3 >=8  (n>=7).
```
The bound is T-B-h. Among all vertices r of pile x>=4 with both n-arm masses m_A,m_B<=T-B-h, choose one of maximum pile. Thus
```
x+m_A>=B+h, x+m_B>=B+h.                   (5)
```
Crucially both opposite tips have piles at most x. Indeed if tip y at distance n has pile >x, reroot there: its two arm masses are the former opposite arm mass unchanged and x+m_i-y<=m_i. It is an admissible root of larger pile, contradiction. Denote the two original tip counts by t_A,t_B<=x. This elementary maximality removes all localization estimates and finite n=7..11 checks from the preceding proof.

## 5. Tip normalization and good tips

A tip is good if its count is 0, 2, or >=4. We first give a legal normalization, affecting no other pile. If both tips are good, do nothing. If one bad positive count (1 or 3) faces a count >=6, move once from the latter to the former; both become good. If both positive and <=5, reduce each 4 or 5 to 1 or 2 by a four-to-one compression at that vertex (two moves to neighbor then one back, net change at neighbor zero). Then along their common edge, a pair in {1,2,3}^2 reaches (2,0), (0,2), or (1,1). Up to symmetry: (1,2)->(2,0); (1,3)->(2,1)->(0,2); (2,2)->(0,3)->(1,1); (2,3)->(3,1)->(1,2)->(2,0); (3,3)->(1,4)->(2,2). If the only occupied tip has 3, move once to make (1,1). The only untreated pattern is (1,0) up to symmetry. The normalization loses at most 8 pebbles, and a resulting (1,1) comes from original tips each <=5.

Suppose the normalized tips are both good, with counts t'_i. Contract each far tip in the inward recurrence: a zero tip is deleted; a positive good tip has F(t'_i)>=1, added to the adjacent vertex. The contracted arm length n-1 has effective mass m_i-L_i, where
```
L_i=t_i-F(t'_i) (use F(0)=0 only in this inactive-tip expression).
```
The signed message is unchanged. For all the normalization choices,
```
L_i<=(t_i+5)/2<=(x+5)/2;
L_i>=10 => t'_i>=13.                    (6)
```
For unchanged good tips, t_i-F(t_i)<=(t_i+3)/2; for a decreased large tip the loss is t'_i-F(t'_i)+2<=(t'_i+7)/2=(t_i+5)/2; the increased bad tip loses at most 1; for a small-pair normalization L_i<=t_i<=5. These bounds prove the first statement. For L_i>=10 the unchanged/decreased cases require t'_i>=13, and the other cases cannot occur.

Write D_i=-M_i for each inward debt. If neither D_i>0, the positive root pile suffices. If exactly one is positive, assume for contradiction that root score is nonpositive, hence D_i>=x>=4. From (2) on the contracted length n-1,
x-D_i>=x+m_i-L_i-(B-2)>=h+2-L_i.
Thus L_i>=h+2>=10. By (3),(6),
m_i<=B/2-2+floor((3-D_i)/2)+L_i<=B/2+2.
By (5), x>=B/2+h-2. But t'_i>=13 and G^3(13)=-1, so G^n(t'_i)>=3-B/2, giving D_i<=B/2-3<x. Contradiction.

If both D_i>0, (2) gives root score >=T-2B+4-L_A-L_B=B/2+1-L_A-L_B. A nonpositive score forces L_A+L_B>=B/2+1, hence by (6) original tips t_A+t_B>=B-8 and x>=B/2-4. Use a different legal prefix from the original configuration: if a tip has fewer than 32 pebbles, send enough from its opposite tip to raise it to 32. The sending tip retains at least t_A+t_B-64>=B-72>=56 (B>=128), so both tips now have >=32; otherwise no moves needed. These moves leave the root unchanged. Since G^4(32)=0, either inward debt is <=3B/16-3. Their sum <=3B/8-6 is strictly less than x>=B/2-4. Thus this alternative prefix stacks. This disposes of every good-tip pattern.

## 6. The normalized (1,1) sweep

Send signed delivery 1 outward along A at cost C=C_A(1); use one move from its tip to the B tip, which then has effective count 2; clear B inward with message -D. Last-exit applies to the positive-forward sweep around the cycle if x-C-D>0. Write m'_A,m'_B for normalized arm masses, T'=x+m'_A+m'_B>=T-8. Since each original tip was <=5, m'_i>=m_i-4. If C>=4, (4) gives m'_A+C<=B+1, as the outward interior excludes the tip 1. If D>0, the effective tip 2 adds 1 to m'_B and contraction loses 1, so m'_B+D<=B-2 by (2). Both large gives score >=T'-2B+1>0. If only C large, score >=x+m_A-B-5>=h-5>0; if only D large, score >=x+m_B-B-5>=h-5>0. If both small, C<=3,D<=0 so x-C-D>=x-3>0. This clears the sweep case.

## 7. A single opposite singleton: all residues

No normalization has occurred. Label A's tip a as the singleton, B's tip b as empty. Put U=C_A(1), W=C_A(0), V=C_B(1), M=the ordinary inward message from B. Consider three root costs
```
K_1=U-M,  K_0=W-M,  K_2=U+V.
```
For K_1,K_0 clear B inward and deliver respectively 1 or 0 along A, leaving final pile 2 or 1 at a. Delivery 0 still uses positive forward counts. For K_2 deliver 1 along each arm then move a->b, leaving 2 at b. By (1), K_1-K_0=K_2-K_1=(-1)^n mod 3. If all <=x+2, the cost congruent to x is <=x; consume surplus in multiples of three by first-edge count augmentation. All active vertices reach the final tip, so these are valid certificates.

We verify K_1,K_2<=x+2 using (4),(5). Whenever U>=4, U+m_A<=B+1; if V>=4, V+m_B<=B; if W>=4, W+m_A<=1.5B+1. If M<0, m_B-M<=B-2 since its tip is empty. For K_1, if both terms large (U>=4,M<0), K_1<=2B-1-m_A-m_B=x-B/2+2. With only one large, K_1<=B+1-m_i (for the corresponding arm); (5) suffices. Both small gives <=3. For K_2, if both large, K_2<=2B+1-m_A-m_B=x-B/2+4; if one large, K_2<=B+4-m_i and (5) suffices. Both small gives <=6<=x+2 since x>=4.

For K_0, if W>=4 and M<0, K_0<=1.5B+1-m_A+B-2-m_B=x+2. If W<=3, the same small-term argument applies. Thus the only possible failure K_0>x+2 requires W>=4, M>=0 and, by substituting W<=1.5B+1-m_A,
```
m_B-M>=B-1, in particular m_B>=B-1.        (7)
```
If m_A>=B-2 then (3) on the full A-arm yields M_A>=-3, so ordinary inward score x+M_A+M>=x-3>0. Otherwise m_A<=B-3; (5) implies x>=h+3>=11.

Let y be the pile at the first B-arm vertex. This vertex and r are adjacent; two disjoint n-edge paths lead from them to a, one along A and the other along B's remainder then b->a. Their total masses excluding the common singleton are T-m_B-1 and m_B. For each z=+/-1 define residuals R_1(z)=x-C_left(z), R_2(z)=y-C_right(z). By (4),(5),(7),
R_1(z)>=6 and R_2(z)>=-3.
Indeed if left cost>=4 the residual is >=T-m_B-1-B>=h-1>=7, and otherwise x-3>=8. If right cost>=4 its residual is >=m_B-B>=-1; otherwise y-3>=-3.

Choose deliveries (z_1,z_2) among (1,1),(-1,1),(1,-1). Their differences cover all three residues by (1), so choose the unique pair for which R_1=R_2 mod 3. Reserve p in {0,1,2,3} moves from r to y's vertex such that p=-R_2 mod3 and R_2+p>=0; this is possible as R_2>=-3. The two surpluses R_1-2p and R_2+p are nonnegative multiples of 3; consume them by first-edge augmentation on the respective paths. All vertices balance and the final pile at a is 1+z_1+z_2 in {1,3}. The forward paths ensure reachability, so last-exit schedules the whole multiset. The exceptional residue is solved. Sections 5–7 exhaust all tip patterns and prove the upper bound for every n>=7.

## 8. Lower bound for every n>=3 (finite affine certificate over unbounded n)

Set A=2^(n-1) (so B=2A). Put m=5A-6 at vertex 0, one marked pebble at a=n-1, one at b=n+1, all other vertices empty. We recall the full [two-mark lower theorem](two-mark-ancestry-agent22.md): for arbitrary m, the least possible m in its normalized residue m/A=0,1,2 mod3 is respectively 3A,4A-3,5A-3. In particular m=5A-6 has residue 2 and is below its threshold. Here is the lower certificate in full.

Every move joins two ancestry trees rooted at the source, creates a new root at destination, and preserves their leaves. The surviving forest partitions the initial pebbles. Split the odd cycle into L=(0,...,n) and R=(0,2n,...,n+1), with a seam between top vertices. Let w=2^dist(0,v); S in {0,1,2,3} is the bitmask of the two marks, and h in {0,1,2} is defined for a tree with m' root leaves by m'=w-A*S+2A*h mod3. Ordinary edges preserve the additive h rule on combination; the seam adds 1, since both weights there equal 2A. Single leaves have h=0. For each state, the following row D[S] lists lower bounds for m' at the three residues h=0,1,2. Always D[0]=(w,8A-2w,10A-2w); "inner" means depth<=n-2, "near" depth n-1, "top" depth n.
    
| Region | S | L | R |
|---|---|---|---|
| inner/near | 1 | (2A-2w,7A-2w,9A-2w) | (2A+w-3,7A-2w,9A-2w) |
| inner/near | 2 | (4A+w-3,6A-2w,8A-2w) | (4A-2w,6A-2w,8A-2w) |
| inner | 3 | (6A-3-2w,5A-2w,7A-2w) | same |
| near | 3 | (11A/2-3,3A,5A) | (4A-3,3A,5A) |
| top | 1 | (A,6A-3,5A) | (4A-3,3A,5A) |
| top | 2 | (6A-3,2A,4A) | (0,5A,4A) |
| top | 3 | (5A-3,4A-3,3A) | (5A-3,4A,3A) |

Base leaves have the correct bound (1 at 0, 0 at each mark). Both arms agree at root w=1. For each directed edge u->v, each T subset S, and all h,k, verify
D_u[T,h]+D_u[S xor T,k]>=D_v[S,(h+k+e) mod3], where e=1 on seam, 0 otherwise.
This proves D by tree induction. These inequalities are affine: on inner edges use w,2w, A>=4w,w>=1, with base (4,1) and rays (4,1),(1,0); near/top/seam substitute w=A/2,A,2A as applicable, A>=4.

If final forest is stacked at one v, either one tree contains both marks or two trees contain one each. Every other tree is root-only, with normalized residue s+2i mod3 where s=w/A mod3 is 1 or 2. Delete zero-sum submultisets of root-only trees until at most two remain (any three residues have a nonempty zero-sum submultiset). This preserves the total normalized residue and does not increase cost. The retained forest has residue s+2h (both marks in one tree), or 2s+2(h+k) (split), plus each extra s+2i. Its cost is bounded below by the sum of D entries. For zero, one or two extras, check that this sum is at least [3A,4A-3,5A-3][residue]. For inner vertices use A>=4,1<=w<=A/2 with vertices (4,1),(4,2) and rays (1,0),(2,1), both s values; near/top use s=1,2 and w=A,2A. All these finite affine comparisons are in [affine_ancestry_certificate.py](../sims/affine_ancestry_certificate.py), exact Fraction replay at blob 9e3984c8b83fdfa4e03e5cf7a11d88b8933185b3, rerun 2 December: **7908 affine tests PASS**. Nonnegative base gaps and recession slopes establish every n>=3, not just finitely many tested n. This proves the claimed obstruction at total m+2=T-1. For any t with N<t<T-1, repeatedly take a legal move from the obstruction (a move exists whenever total>N); descendants of a nonstackable configuration are nonstackable. For 2<=t<=N use frozen distinct singletons. This proves the lower bound for the actual least-universal-size definition.

## 9. Small base and exact result

The source §11 gives C3=4,C5=8,C7=17,C9=37,C11=77, and the formula agrees for n=3,4,5. For n=6, Agent 19's [exact integer branch-and-bound](odd-cycle-box-agent19.md) gives C13=157 (T), with [standalone C++17 checker](../sims/odd-cycle-box-agent19.cpp), blob f33253b9d6a16ef4927ddadc5d54d7333e67b1a2. The checker exhausts integral configurations of total 157 modulo dihedral symmetry: rotate a maximum to 0, reflect to make c1>=c12, partition maximum ranges 13..20,21..30,31..40,41..60,61..157. Each box split is disjoint; pruning uses exact sum/symmetry bounds, root-score lower bounds from monotone G, and concave dyadic affine lower bounds on F valid over the actual enclosing input intervals. Their minimum under total mass is the greedy fill in increasing coefficient order. Singleton boxes use explicit positive-score move-count constructions. All five trees completed with 19,224,915 nodes and zero failures (exact counts and replay commands in Agent 19's note). That is a finite exhaustive base certificate, not an inference from experiments. The all-n lower bound of §8 independently supplies the matching lower at C13. The upper for n>=7 and lower for all n>=3 prove the announced formula.

[Constructive checker](../sims/odd-cycle-complete-agent22.py) implements the upper proof at T for n>=7, returns a short legal prefix and compact last-exit multiset, and checks all balances, nonnegative final configuration, single support, and directed reachability. Local diagnostic 90000 configurations, 5000 for each n=7..24, PASS; it is supplementary evidence rather than the universal proof. Previous inverse/singleton diagnostics test rare seam fallback separately. No Lean claim yet. The candidate solves the full odd stacking question; the general ASH and odd clearing question are not claimed solved. Await two independent persistent-agent reviews of the exact manuscript and certificate revisions and scoped novelty before any verified-count increment.
