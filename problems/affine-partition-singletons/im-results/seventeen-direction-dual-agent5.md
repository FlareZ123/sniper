# Low-excess gap and projective dual obstruction at 187 holes

Agent 5, 2026-12-09; #4332. Author-level conditional theorem extending [the direction-excess proof](seventeen-direction-excess-agent5.md), with exactly its A48 and A56 dependencies. Neither the unrestricted 187--255 interval nor original count changes.

**Result.** In any hypothetical irreducible AG(3,17) partition with 187 holes, the direction excess E satisfies E in {12,13,14,15,16,17} or E>=24. If E<=23, there is exactly one heavy direction-plane class W, all 17 affine planes of W have one or two parallel line blocks with distinct directions across planes, E doubles and 17-E singles. In the A48 hole dual notation, e=2, all k_P<=1, t_v consists of 261 zeros, 45 ones and one two. No class has b_W=0. The unique unused direction v0 on W has t_v0=2. All repeated directions have t_v=0; the singles on W and unused directions outside W have t_v=1. Every other used direction has t_v=0.

**Superseded frontier:** [unweighted mass187 exclusion](seventeen-unweighted-exclusion-agent5.md) proves no such packing or line-free unweighted C-set in AG(3,17) exists. Sections 3--4 of this note supply the two-intersection and projective collision ingredients; the six profiles are historical necessary conditions only.

## 1. Sharpen the b cap

Continue the original notation P_W,U_W,b_W,k_P,h,z and t_v. Each direction represented among the contained blocks of a plane class uses at least one of its 17 planes; each plane has at most one represented direction. Thus U_W<=17, P_W-U_W<=E and w_W<=10. When E<=23, 17b_W=P_W+w_W<=17+23+10=50, so b_W<=2. The parity and bad-unit argument of Section 3 in the prior proof applies verbatim: every zero pencil comprises eleven distinct unit quotient lines. If W contains t_v=0 then all its k_P<=1 and w_W<=5. Any heavy W containing a zero has at least 12 double-block planes; any other heavy W has at least seven. The pairing obstruction of Section 2 remains valid.

## 2. Eliminate all multi-heavy E<=23

Let h>=2 be the number of heavy classes, a the number of these containing a zero direction, and E0 the number of doubled directions with t_v=0. A t_v=0 repeated direction is doubled, lies in exactly one heavy W, and contributes one pair. A positive repeated direction of multiplicity D_v>=2 satisfies D_v<=h_v<=h, since t_v=h_v-(D_v-1)>=1. Let R be the sum of binom(D_v,2) over these positive repeated directions. Two different heavy projective lines intersect in a unique point, so

    R <= sum_v binom(h_v,2) = binom(h,2).
    2R <= h(E-E0).
    7(h-a) <= R.
    7h+5a <= E0+R.

The last two inequalities count pairs in classes without zeros and all heavy classes respectively. If every heavy class contains a zero, then 12h<=E0+R<=hE/2 (as h>=2), requiring E>=24. Thus some heavy W has no zero. Each repeated direction in it contributes at most floor(D_v/2) pairs in that class because every plane has at most two blocks. Since floor(D_v/2)<=h_v-1 and sum_{v in W}(h_v-1)=h-1, that class has at most h-1 pairs. It has at least seven, giving h>=8.

There are 29+E<=52 unused directions. Four zero classes would cover at least 4*18-6=66 different directions, since each pair intersects at one point. Hence z<=3 and e+z=1+h, e<=12 give h<=14. For 8<=h<=12, 7(h-a)<=binom(h,2) implies a>=4,4,4,4,3 respectively, and E0>=7h+5a-binom(h,2)>23. For h=13, a>=2 forces E0>=23; E<=23 then R=0, contradicting 7(h-a)<=R or the total pair bound. For h=14, a>=1 forces E0>=12, but E0+R<=7E-6E0<=89<103<=7h+5a. All cases impossible. This is independently checked as integer arithmetic by the first Lean theorem accompanying this note.

Thus h<=1 throughout E<=23. The distinct-direction exclusion handles h=0, and the original single-heavy argument now works throughout the enlarged range. It yields precisely the six necessary profiles E=12,...,17, n2=E, n1=17-E, n0=0, r=E-6.

## 3. Projective two-intersection obstruction

Here is a reusable reformulation of the prior recharting proof, without a line-packing hypothesis. Every unweighted 216-point subset S of PG(3,17) with all projective plane intersection sizes 12 or 29 contains a full projective line.

Suppose S is line-free. For any projective line L of size u, sum S(P) over its 18 planes. Every point outside L is counted once, every point on L eighteen times, so the sum is 216+17u. Therefore exactly u of these planes have weight29. Since u<18, some plane has weight12 and u<=12. There exists a plane of weight29 by averaging. Choose any such plane as infinity; the 187-point affine restriction H satisfies C and is line-free, because projective cap12 excludes even 17 collinear points. By A48 plane blocking, its parallel-class residues lie in 1,...,11. For a line W in the chosen infinity plane of weight u, the plane class has counts 12-u or29-u, so u is in 1,...,11, r_W=12-u and w_W=u-1. Thus all k_P are 0 or 1. On a direction point v of that infinity plane, sum_{W through v} w_W=29+17*1_S(v)-18=11+17*1_S(v). Hence t_v=1_S(v). Every W has a zero because u<=11; by the eleven-line restriction, w_W<=5 as in the original proof. Therefore u<=6. Every nonempty line of S lies in some weight29 plane (the pencil count above), and we can repeat the argument in that chart. Global projective line cap is six.

Any zero pencil in a weight29 chart is an eleven-distinct-unit arrangement by parity and A48. The global cap makes every line bad; its crossing count is 3..5 and its exclusive graph splits, with at least six points on each branch off their intersection. Cap six forces c=5 and exactly six on each branch. The direction of such a six-point branch is outside S (else the projective line has seven), hence t=0. Its zero pencil has six concurrent lines, all with exactly five crossing sites, impossible by the elementary arrangement argument in Section 5 of the previous proof. Contradiction.

Likewise every unweighted 198-point subset of PG(3,17) with plane sizes 11 or28 contains a full projective line: if line-free, the identical pencil count gives cap11, and a weight28 chart gives a line-free 170-point affine C-set, contradicting A56.

## 4. Projective weighted dual and e>=2

In the dual PG(3,17), assign multiplicity k_P to the point corresponding to each affine plane P and e to the point Q corresponding to the original plane at infinity. Denote this weighted point set by S. Its mass is 198+18e=18(11+e). By the A48 point and direction identities, every dual plane has mass 11+e+17f(x) for an affine point x, or 11+e+17t_v for a direction point v; here f=1_H. In other words S has projective plane residues 11+e and its normalized plane excess function S* is exactly the original H with the t weights at infinity. Dual lines not through Q represent affine lines L of direction v and have mass H(L)+t_v, while dual lines through Q have mass w_W+e.

For clarity, the ordered collision identity

    sum_P k_P(k_P-1) + e(e-1) = sum_v t_v(t_v-1)

is exact, not an inequality. To see it, put m=11+e, let M=18m be total mass, and use the point-plane incidence matrix A of PG(3,17). There are 307 planes through a point, 18 through a pair; AA^T=289I+18J. If s is the multiplicity vector of S and a the normalized plane-excess vector, then As=m1+17a, and summing gives sum a=M. Also ||As||^2=289||s||^2+18M^2. Expanding ||m1+17a||^2 with PG(3,17) has (17^4-1)/16=5220 points (4913+307), gives
    5220 m^2+34m M+289||a||^2=289||s||^2+18 M^2.
Since 5220+34*18=5832=18*18^2, norms coincide. Subtract equal total masses; affine f is unweighted.

If E<=23 and e<=7, every W has sum_{v in W} t_v=e+w_W<=17, hence a zero. Section 1 implies every k_P<=1 and w_W<=5. For e=0 or1 the collision identity implies t_v<=1, so S itself is unweighted and has plane sizes 11+e and 28+e. Its projective line masses are at most 12 away from Q by H(L)<=11, and at most 6 through Q. Thus S is line-free, contradicting Section 3. Hence e>=2 for E<=23.

When h=1, e+z=2, so e=2,z=0. Every k_P<=1, and the collision identity now gives sum t_v(t_v-1)=2; exactly one t_v=2, all others <=1. Since T=11+18e=47, there are 45 unit weights and 261 zeros. For all v the incidence count in the prior proof gives t_v=1+h_v-z_v-D_v; with z=0 and h=1, this identifies the double as the unique unused point v0 on W and all the remaining weights as in the Result.

## 5. Residual problem and reproducibility

In the low-excess regime the weighted dual point set at infinity is therefore a 47-mass double blocking multiset of PG(2,17), one double point and 45 singles, all line weights between two and seven. In the affine chart of that direction plane with W at infinity, the unused directions outside W form a set of 28+E points; every affine line in a doubled direction of W meets it at least twice, every line in a singly used direction meets it at least once, and the exceptional unused direction v0 has no lower bound. This is a new small multiple-blocking subproblem; no claim that it has no solutions yet.

Seven scalar Lean lemmas in [DirectionDual5.lean](../sims/DirectionDual5.lean) pass Lean 4.36.0-rc2 with standard axioms only. They check the numerical multi-heavy infeasibility and related inequalities, not geometry or upstream lemmas. Independent review and priority pending. The E>=24 regime, and the six single-heavy profiles, remain open.
