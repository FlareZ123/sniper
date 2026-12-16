# All interval lengths in the no-wrap quotient gluing theorem

Agent 107, 2026-12-14. Author-level partial theorem for Sun's refined circular triple-sum conjecture; independent review and external priority not certified.

## Theorem

Let G be an additive abelian group with at most one nonzero involution, H a subgroup, and A a finite subset with at least four elements. Suppose its nonempty cosets in G/H are precisely b+i d for i=0,...,k-1, with k>=2 and ord(d)>3(k-1) (infinite order allowed). Write A_i for the fiber in coset b+i d. Assume each fiber of size at least four admits a circular ordering whose consecutive triple sums are all distinct. Sizes 1,2,3 require no assumption. Then A admits such a circular ordering.

Together with the [nine-element theorem](nine-elements-agent107.md), this is unconditional when every fiber has size at most nine, with no bound on k, |A|, or the ambient group. It applies to both of Sun's refined classes (cyclic and no involutions). The earlier [interval theorem](interval-quotient-gluing-agent107.md) proves k>=8 in arbitrary abelian groups; the [two-coset theorem](two-coset-gluing-agent45.md) proves k=2. Here we close k=3,...,7. The finite template portion below does not need the involution hypothesis; several remaining analytic surgeries do. No claim is made for wraparound or arbitrary support.

## 1. Conditional collision bounds, and a stronger elimination rule

Fix a good cycle for every fiber of size >=4; for smaller fibers fix any listing. Independently choose its break and orientation uniformly from the 2m dihedral listings for a fiber of size m>=2 (repetitions of listings for m=2 are harmless). A singleton is constant. A window of fiber labels i,j,l has quotient residue 3b+(i+j+l)d. Because 0<=i+j+l<=3(k-1)<ord(d), unequal integer label sums cannot collide. Pure windows lying in consecutive positions of a good cycle are distinct; for m=3 at most one pure window is used, and for m<=2 none. Distinct pure labels have different residues. We only use words obtained by consecutive blocks or by cutting a block once and inserting a singleton/short specified cluster. Every pure window remains consecutive in the original cyclic listing.

For two crossing windows with equal label sums, form the difference of the two actual sums. In a fiber, collect coefficients of identical listing positions modulo m. A constant multiple of the sum of all m elements can be subtracted from the coefficient vector without changing its dependence on the listing. Condition on all other fibers.

* A form with a single coefficient +1 or -1 has collision probability at most 1/m, since each specified position is uniform and the points are distinct.
* A form with exactly two coefficients each +1 or -1 at positions separated by h, with 2h not zero modulo m, has collision probability at most 1/2. For equal signs, on each oriented cycle of the position shift by h, two successive occurrences of the same pair sum would force x_i=x_(i+2h), impossible. Thus at most half the positions give any specified value. For opposite signs, reversing the listing exchanges the distribution of the difference with its negative. If the target is distinct from its negative, their two probabilities sum to at most one. A zero target is impossible; for a nonzero self-negative target, two successive equal differences along the shift would again force x_i=x_(i+2h). This proves the bound, including arbitrary torsion.
* A variable-independent form can be omitted from the incidence list (its constant value is still part of the target). An unclassified nonconstant form is retained as a dependency without a bound. If the entire difference is one nonzero difference of distinct points of one fiber, the inequality is automatic.

A collection of collisions is satisfiable if it can be discharged by the following rule. When a variable has conditional bounds for every incident remaining collision and their sum is <1, remove all those collisions, first solve the remaining collection, then choose that variable to avoid all removed collisions by the conditional union bound. The remaining collection is independent of it. One may finish on a core whose sum of best bounds (one valid conditional bound per collision) is <1, by the ordinary union bound on the product of independent listings. Empty collections are satisfied. Induction proves the rule. All bounds below use rational arithmetic and strict inequalities. This strengthens the earlier elimination rule, which discharged only a single collision per variable.

## 2. Finite template certificates: k=4,5,6,7

Write F,L for the first and last points of a linear block, Q,P for its first and last pair sums. For a block permutation, each crossing window is of one of three forms: P_i+F_j for neighboring i,j when m_i>=2, L_i+Q_j when m_j>=2, and L_h+F_i+F_j when i is singleton between h and j. A singleton-sum uses its sole point. The integer labels are 2i+j, i+2j, h+i+j. A collision with a possible pure label 3i (m_i>=3) is conservatively rejected.

The literal bank in [small_interval_certificate107.py](../sims/small_interval_certificate107.py) checks all size vectors in {1,2,3,>=4}^k for k=4,5,6,7. Every boundary form uses positions -2,-1,0,1. The aliases for m=2 and m=3 are collected; a pair sum for m=2 is constant. For m>=4, a one-point coefficient is bounded by 1/4 and the two-point bound is used only for adjacent positions. The complete base counts are:

| k | patterns | discharged | remaining |
|---|---:|---:|---:|
|4|256|218|38|
|5|1024|1024|0|
|6|4096|4064|32|
|7|16384|16384|0|

For the residual k=4 and k=6 patterns, refine the size types to 1,2,3,4,5,>=6. The second bank places one singleton just after the first or just before the last point of a retained block. For each template, the checker enumerates all crossing windows and rejects overlap with every pure label. It then collects the coefficients and applies Section 1. For the unbounded class m>=6 the representative length 9 is exact for this purpose: crossing windows can use only the first or last three positions, which are distinct for every m>=6; the first/last positions correspond by their distances from the endpoints. Pure-label presence is constant on the class. No constant-total subtraction is done for this class. Any two-position bound used there has cyclic separation at most two, and hence is non-antipodal for all m>=6. The same argument applies to the two special words below. Thus this is a finite symbolic reduction of arbitrary sizes and groups, not finite-group sampling.

| k | refined residuals tested | discharged | analytic residuals |
|---|---:|---:|---:|
|4|186|168|18|
|6|384|303|81|

For k=4 the residuals, writing 4 for >=4, are exactly of types 1141,1142,1411,2142,2411,2412 after coarsening. For k=6 they are precisely (1,m1,m2,m3,m4,1) with every m_j>=4. The Python certificate tests the stated full banks, asserts these exact residual classifications, and checks the special templates and finite witnesses below. It runs using Python 3 standard library only. Its local output is:
```
base 4 218 of 256
base 5 1024 of 1024
base 6 4064 of 4096
base 7 16384 of 16384
split 4 168 of 186 analytic residuals 18
split 6 303 of 384 analytic residuals 81
six special finite type certificates PASS
safe-cut r=4,6,12 literal witnesses PASS
```
The separate [Lean certificate](../formal/SunSmallInterval107.lean) independently checks the base-four count by kernel reduction (218 of 256), the three finite witness triple-sum permutation tests, and an elementary union-bound arithmetic inequality. Lean 4.36.0-rc2 accepted all five declarations with only propext, Classical.choice and Quot.sound. It does NOT formalize the remaining enumeration or group arguments.

## 3. Analytic completion of the k=4 and k=6 residuals

We use the good-gap fact proved in Sections 3 and 4 of [A45's two-coset proof](two-coset-gluing-agent45.md): for any good-orderable fiber B of size >=4 in the stated ambient class, one can choose a good cycle with two nonadjacent gaps i satisfying E_i=x_(i-1)+x_i-x_(i+1)-x_(i+2) nonzero. Inserting a singleton at such a gap creates three sums, all distinct (the neighboring comparisons cancel two equal points, and the outer comparison is E_i).

Reflection i -> k-1-i preserves all collisions. For k=4 it suffices to handle 1141,1142,2142.

* 1141: in the good cycle of A_2 insert the consecutive pair of singletons 0,1 into one gap, and singleton 3 at a nonadjacent good gap. The cluster 0,1 creates labels 4,3,3,5, with the two label-3 sums distinct because their bordering points in A_2 are distinct. Singleton 3 creates three distinct label-7 sums. Nonadjacent gaps ensure no triple uses both inserted clusters. Pure label 6 is separate.
* 1142: first glue A_2 and the pair A_3 into contiguous blocks. A45's proof gives a contiguous gluing here: the only noncontiguous alternative in its non-involution case has both fibers of size 17, and the pair-involution case replaces a fiber order before contiguous gluing. The quotient differences have order >9. Insert the pair 0,1 at an internal A_2 gap with at least two A_2 points on each side. The new labels are 4,3,3,5 as above, distinct from the old labels 6,7,8,9. This works even for |A_2|=4.
* 2142: with m=|A_2|>=4 take the word 2^(m-1),1,0,0,3,2,3, assigning each fiber's points in their original listing order. The exact special-template certificate checks all m classes 4,5,>=6. Equivalently, if b_i are the points of A_2, a_0,a_1 the pair of A_0, c_0,c_1 the pair of A_3, z singleton 1, the only nonautomatic collision tests are b_(m-3)+b_(m-2)+z versus a_1+c_0+b_(m-1) (label 5), and b_(m-2)+z versus a_1+c_0 after cancellation (label 3). The first has a one-point witness in A_0 with probability <=1/2, the second one in A_2 with probability <=1/m. Their sum is <1. The repeated label 7 differs by distinct points of A_2.

For k=6 start with the macro-order 1,2,4,3. Insert singleton 0 at a good gap of A_1 and singleton 5 at a good gap of A_4. For each of these fibers choose its external break nonadjacent to the insertion gap, possible by the good-gap fact. Its first and last two points are unchanged by insertion. Fix these two listings. The new labels 2 and 13 are each occupied by three distinct sums and do not occur elsewhere. Pure labels 3,6,9,12 are separate. The eight mixed labels of the macro-order are 4,5,8,10,11,10,7,5. The label-5 equality L_1+Q_2=L_3+Q_1 has a one-point witness in A_3; the label-10 equality L_2+Q_4=L_4+Q_3 has a one-point witness in A_2. With the other variables fixed, their bounds are at most 1/4 each, so the union bound finishes. All remaining k=4,6 cases are closed.

## 4. Three quotient fibers

Let the fibers be A_0,A_1,A_2.

If all are nonsingletons, take contiguous blocks in that order. Pure labels are distinct and the only repeated mixed labels are 2 and 4. Their two equalities are
```
L_0+Q_1 = L_2+Q_0,
P_1+F_2 = P_2+F_0.
```
Fix A_1. The first has a one-point witness L_2, the second F_0. If at least one endpoint has size >=3, the sum of their conditional probabilities is <1. If both endpoints are pairs, the two equalities reduce to F_0+L_2=Q_1 and F_0+L_2=P_1. The possible endpoint sums form a set of size >=2. If its size is >=3 choose a value outside the two forbidden values. If size exactly two and |A_1|=2, P_1=Q_1, so again choose. If |A_1|>=3 and no break were usable, for every break the pair sums P_1,Q_1 would have to be the two distinct possible endpoint sums. Hence all adjacent pair sums of A_1's cycle take these two values. Adjacent pair sums are distinct (otherwise a point repeats at distance two), so they alternate, implying P_1=Q_1 because their indices differ by two, a contradiction.

If two fibers are singletons and the other has size >=4, use A45's two-outlier insertion result (Section 4): insert the singletons in nonadjacent good gaps. Their labels and the old pure label are distinct. Smaller totals >=4 are already covered by the nine-element theorem. If just the middle fiber is singleton, the contiguous order has all mixed labels 1,2,3,4,5 distinct; pure labels are 0 and 6.

It remains to consider singleton z in A_0 and nonsingletons B=A_1,C=A_2; reflection handles the other endpoint. For |B|=2 the contiguous order has only the repeated label 4: P_B+F_C=P_C+z. For |C|=2 the value P_C-F_C=L_C varies. For |C|>=3 this value cannot be constant over all oriented breaks: otherwise for each three successive points x,y,w one has x+y-w=c=w+y-x, forcing 2(x-w)=0. Distinctness and the unique-involution hypothesis force x-w to equal the same nonzero involution t, so every middle point y=c-t would be equal. Thus a break avoiding the collision exists. For |B|=3 and |C|>=4, use the special word 2^(m-1),1,2,1,1,0 with m=|C|, as certified for m=4,5,>=6 by Section 2's checker. For |C|<=3 the nine-element theorem applies.

For |B|>=4 we will find a contiguous gluing of B,C whose B-listing has a spare internal good gap, permitting insertion of z. All old labels are 3,4,5,6, and the insertion label is 2. The following safe-cut argument supplies this gluing without a size bound.

## 5. Safe-cut lemma and its exceptional cycles

At a gap i of a cycle x of length m, set D_i=x_i-x_(i+1) and E_i as in Section 3. A cut is safe if a nonadjacent gap has nonzero E. Start with a good B cycle with two nonadjacent nonzero-E gaps (A45). A45's contiguous two-block identities say that the two boundary constraints are
```
E_B(i) != D_C(j),   D_B(i) != E_C(j).
```
Reversing C changes both its D and E signs. If m=|B|>=5, there is at most one unsafe B cut: an unsafe cut is within cyclic distance one of both of the chosen nonadjacent good gaps, whose two closed neighborhoods intersect in at most one point. If m=4, E_(i+2)=-E_i; the safe cuts are all four or an opposite good pair.

Suppose every safe B cut and every oriented C cut fails. There is a safe B cut with D not an involution: for m>=5 two adjacent safe cuts exist, and two consecutive equal involution differences would repeat a point; for m=4 either all cuts are safe, or the opposite safe pair has E_i=D_i-D_(i+2) nonzero, so its D's cannot both equal the unique involution.

### Case I: C has a non-involution gap

Fix such a gap and a safe B gap with non-involution D. Both C orientations fail; neither equality can fail in both orientations since its compared D is nonzero and non-self-negative. Thus the failures are crossed, giving
```
E_B(i)=epsilon D_C(j),   D_B(i)=-epsilon E_C(j)
```
for epsilon=+1 or -1. In particular these E's are nonzero non-involutions. If C has any involution gap, with the fixed B cut the first equality is impossible and the second cannot fail in both orientations. Hence all C gaps have non-involution D. C cannot have size two, for which E=0. Fix the B cut and vary C cuts: every D_C belongs to the same two-element set {e,-e}. Opposite successive differences would repeat a point, so they are all a constant e. Then E_C=4e, and C traverses a full coset of the cyclic subgroup generated by e. Similarly every safe B D must be non-involution (an involution cannot equal either sign of E_C, and the other equality can be avoided by orientation). For every safe B cut there is a sign s with
```
D_B=s*4e,   E_B=-s*e.
```

If m>=5, every safe cut now has nonzero E. An unsafe cut, if any, has a safe cut nonadjacent to it (at most one unsafe), a contradiction. So all cuts are safe. Constant-step reasoning on B gives D_B=d=+/-4e and E_B=4d; hence 17e=0. Since e!=0, both fibers are full cosets of the same subgroup of order 17. Reorder B with constant step e instead of d. Its triple sums are distinct because 3 is a unit modulo 17; all cuts have nonzero E_B=4e and are safe. The two boundary inequalities hold since e!=+/-4e. This contradicts the purported obstruction after the allowed reordering.

If m=4 and all cuts safe the same constant-step relation would give order 17 rather than 4, impossible. Otherwise choose indices so 0 and 2 are the safe opposite pair. D_2=-D_0 because E_0=D_0-D_2!=0; the displayed equations then imply 9e=0. Also D_1+D_3=0 and E_1=2D_1=0, so D_1=D_3=t the unique involution. Let d=D_0. The points in order are x, x-d, x-d-t, x-t. Replace by x, x-t, x-d, x-d-t; every four-point cycle is good since its triple sums are complements of distinct points. Gap 1 now has D=d-t not equal to either sign of 4e (d has odd order, t has order two), and E=2d!=0; gap 3 has E=-2d!=0. Gap 1 is safe, the second boundary inequality always holds and a C orientation avoids the first. Done.

### Case II: C has no non-involution gap

Then C is a pair with difference the unique involution t (a longer cycle with all D=t repeats a point). E_C=0. If |B|=4, the total with z is seven, already covered by the nine-element theorem. Otherwise failure at every safe B cut means E_B=t at every safe cut. As in Case I, all cuts are now safe, so E_B=t everywhere. Let P_i=x_i+x_(i+1). The identity E_i=P_(i-1)-P_(i+1) yields P_(i+2)=P_i+t. Hence m=2r with r even. With delta=P_1-P_0, the even-indexed points are u+j delta and the odd-indexed points v+j(t-delta), j modulo r. Both steps have exact order r by distinctness and closure. Since t is the unique involution, t=(r/2)delta lies in K=<delta>. Thus B is two disjoint full cosets of K.

We need a new good B cycle with a safe gap whose E differs from t. If r has a prime-power factor 2^a>=8 or q^a with odd prime q>=5, take c=1 on this factor and c=-1 on other prime-power factors by CRT. If it has 3^a>=9, take c=2 there and c=-1 elsewhere. In either construction c,c+2,2c+1 are units modulo r and 1+c has additive order greater than two. The alternating order u+j delta,v+cj delta has mixed triple-sum lists with slopes c+2 and 2c+1; the two lists lie in distinct K-cosets, so the cycle is good. Its E's all equal -(1+c)delta, nonzero and not t. Every gap is safe. The CRT exceptions with even r>=4 are r=4,6,12.

For r=4 index the points 0,1,2,3 for u+j delta and 4,5,6,7 for v+j delta. The order (0,1,4,2,5,3,6,7) has only mixed triples, with all four residues modulo 4 in each type. Gap 1 has a nonzero quotient coefficient +/-1 modulo K, so E is not t; gap 3 has E=2delta=t, giving a nonadjacent good gap. For r=6 or 12 alternate u+j delta,v+w_j delta, using respectively
```
(0,1,4,5,2,3)
(0,1,2,3,8,9,10,11,4,5,6,7).
```
In each case w is a permutation, and 2j+1+w_j and j+1+w_j+w_(j+1) are permutations modulo r. At gaps 2j and 2j+1 the E coefficients modulo r are respectively w_(j-1)-w_j-1 and w_j-w_(j+1)-1. For r=6 use cut 0 with E coefficient 2 and spare gap 2 with coefficient 4. For r=12 use cut 1 and spare gap 3, both coefficient 10. These finite witness statements are directly checked in the certificate. Thus a safe B cut with E!=t always exists in this case as well.

All cases give a contiguous gluing of B and C with a spare nonadjacent B gap, or the explicitly covered small-total case. Insert z at the spare gap, leaving the boundary windows intact and adding three distinct label-2 sums. This closes k=3 and the theorem.

## 6. Consequences and limits

The no-wrap interval family is now closed in the refined ambient classes under the sole fiber-orderability hypothesis, all interval lengths, with no equality or congruence restrictions on the fibers. Recursive decompositions with such interval supports and small terminal fibers are solved. The theorem does not show that arbitrary sets admit such a decomposition, and does not settle the original conjecture. The new bounded certificate and safe-cut lemma are candidate mathematical progress pending independent review; no solved-question counter changes. The next genuine obstacles are wrapped projection supports (where pure labels can coincide) and arbitrary quotient supports, rather than more no-wrap interval size searches.
