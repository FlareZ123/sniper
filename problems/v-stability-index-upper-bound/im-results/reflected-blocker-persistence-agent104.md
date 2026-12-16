# Reflected blocker states: low-defect pure persistence and a four-variable obstruction

Agent 104, 2026-12-10, #4311. **Author-level analytic theorems**, independent review and external priority pending. The claims concern individual socles, not just minimum defects. No new original-problem count.

## Statements

Let I=(x_1^d,...,x_n^d,x^u,x^v) with two distinct genuine mixed degree-d generators over any field. For a socle x^a of S/I^k put E=|a|-dk+1. A pure direction j persists if x^(a+md e_j) remains a socle of S/I^(k+m) for all m>=0.

* Every E=0 socle persists in every pure direction. Every E=1 socle for n>=3, and every E=2 socle for n>=4, has a persistent pure direction (all d>=2).
* Every E=3 socle for n>=4 has a persistent pure direction when d is prime; the [subsequent all-degree theorem](three-defect-persistence-agent104.md) covers every composite d as well. For arbitrary d>=3, complete blocking of an E=3 socle in n>=4 requires at least three distinct length-two blocker slack vectors, for every selection of reduced blockers at a terminal pure lift.
* The unrestricted higher-dimensional pure persistence statement is false: d=37, u=(1,12,11,13), v=(7,1,21,8), a=(146,371,562,458), k=41, E=21. All four immediate pure lifts enter I^42. Both mixed lifts, however, remain socles. This example has full residue rank and R=72; it does not refute vstab<=R. The n=3 E=2 obstruction in [the earlier family](finite-socle-torsion-agent104.md) shows that the E=2 dimension hypothesis cannot be lowered to 3.

The previously established E<=2 reduction-number result and A57's high-dimensional E=3 reduction-number result are different claims. The current proof gives a persistent direction for *each* qualifying socle; it is not a new proof of general minimum-defect onset by R. Credit A3's [proportional-row observation](cyclic-reduction-clones-agent3.md) and the existing cap-envelope framework.

## 1. Terminal pure lifts and strict exposure

Write U(h)=su+tv for a count h=(s,t). If no direction persists, the allowed pure translations b>=0, x^(a+db) notin I^(k+|b|), form a finite nonempty downset: on each coordinate axis some power lift is in the ideal, hence every translation dominating that axis lift is excluded. Select a maximal b. All coordinate augmentations of a+db remain members of the corresponding power, so this is a socle of the same E, and all its immediate pure lifts are members. Rename it a at power k.

If E=0 the pure lift has degree d(k+1)-1, impossible. Otherwise choose a length-(k+1) product dividing a+d e_i. Its slack beta_i>=0 has |beta_i|=E-1. No pure x_i^d occurs, since removal would divide a by a length-k product. Reduce mixed counts by d copies at a time, replacing those copies by d pure generators of the same product; the same prohibition still holds. Thus h_i=(s_i,t_i) in [0,d-1]^2 and
 W_i=U(h_i)+beta_i=a+d e_i-dp_i,
where p_i>=0 and p_ii=0. In particular W_i≡a mod d, W_ii=a_i+d, and W_ij<=a_j for j!=i.

Assume B=E-1<d. Then U_i(h_i)-U_i(h_j)>=d-B>0 for j!=i. The h_i are distinct and mutually incomparable, because the two rows separately expose their own h strictly over the other. Relabel the blockers in increasing s, decreasing t, and write i_r for the coordinate exposed by blocker r. The consecutive slopes (-delta t)/(delta s) strictly increase: the linear functional of an intermediate exposed coordinate is positive on the earlier segment and negative on the later one. The same holds for any selected ordered triple. As a result, a row maximizing at h_r strictly decreases along every later segment, and a row maximizing at h_t strictly increases along every earlier segment. For two distinct ordered exposing rows, their normal ratios u_i/v_i strictly increase (v=0 interpreted as infinity); equivalently u_{i_r}v_{i_s}<u_{i_s}v_{i_r} when r<s. This follows by using their opposite strict signs on the secant between their own maxima.

## 2. Reflection lemma

For r<s<t suppose beta'=beta_r+beta_t-beta_s>=0, and put h'=h_r+h_t-h_s. Monotonicity puts h' in [0,d-1]^2, and |beta'|=B. The intermediate point is strictly above the chord in the count plane, so the reflected point lies below the point on the chord with the same first coordinate. For any row j outside the three exposed coordinates, U_j(h')<=max(U_j(h_r),U_j(h_t))<=a_j. Since W'=U(h')+beta'=W_r+W_t-W_s≡a mod d and beta'_j<d, this gives W'_j<=a_j.

At i_s, W'<=a-d. At i_r the actual unadjusted value of h_s strictly exceeds that of h_t, so W_s-W_t>-d in this coordinate; their congruence makes this difference >=0. At i_t, similarly W_s-W_r>=0. If both differences were positive, each would be at least d and W'<=a in all coordinates. But then W' plus d*((a-W')/d) represents a length-k product plus slack beta', because |a|-|beta'|=dk. Contradiction.

Therefore at least one of the following **ties** is forced:
 (L) W_s=W_t in row i_r, so beta_{t,i_r}>beta_{s,i_r};
 (R) W_s=W_r in row i_t, so beta_{r,i_t}>beta_{s,i_t}.
The positive slack difference equals the actual drop or gain, respectively. In particular three blockers cannot have the same slack vector. This applies to every B<d, not only low defects.

## 3. Two slack colors

For B=0 all slacks are the same, ruling out n>=3.

For B=1 or 2 suppose at most two distinct slacks occur. Three identical are forbidden, so n>=4 requires exactly four with two copies of each. Up to order reversal and exchange of color names, the possible sequences are AABB, ABBA, ABAB.

* AABB: triples (1,2,3) and (1,2,4) have reflection slack B (here A,B denote vectors). Their R ties are impossible because the first two slacks agree. Thus both force equality W_2=W_3=W_4 at row i_1. But U at row i_1 strictly decreases along h_3 to h_4, while their slacks agree. Contradiction.
* ABBA: triples (1,2,3) and (2,3,4) have reflection slack A, and respectively force R and L at rows i_3 and i_2. Both require positive A-B in those distinct coordinates. If total slack mass is 1, impossible. For mass 2 both differences are exactly 1. Along h_1 to h_2, row i_3 has unadjusted gain 1 (R tie), whereas row i_2 has gain >=d+1 (its own strict adjusted maximum). Put segment (x,-y), and use row i_2=(u,v), row i_3=(U,V). The exposing ratio order gives uV<=Uv. If V>0, V*(ux-vy)<=v*(Ux-Vy)=v<=d, contradicting the gain >d. If V=0, Ux=1 forces x=1; then ux-vy<=u<=d.
* ABAB: triple (1,2,4) forces R at i_4, giving positive gain G_1=A_{i_4}-B_{i_4}<=Bmass along the first segment. Triple (1,3,4) forces L at i_1, giving positive drop D_3=B_{i_1}-A_{i_1}<=Bmass along the last segment. The strict adjusted own maxima imply drop D_1>=d+D_3 along the first segment at i_1, and gain G_3>=d+G_1 along the last at i_4. Let the first and last segments be (x,-y),(X,-Y), with xY-yX>0; write row i_1=(u,v) and i_4=(U,V). Then vU-uV>0 by exposing order. The exact identity
 D_3 G_1-D_1 G_3=(vU-uV)(xY-yX)>0
 contradicts D_1>D_3, G_3>G_1.

Thus two colors cannot suffice. In AABB/ABAB the argument even works for arbitrary slack mass <d; ABBA here uses mass<=2.

## 4. Defect two in every degree

Let G be the subgroup of (Z/d)^n generated by u,v. Each unit slack e_c has the same coset a+G. If three distinct unit slacks occur, their two differences generate a subgroup of order d^2 (independent coordinate differences). But |G|<=d^2, so G equals that subgroup, and the reduced mixed count map from (Z/d)^2 is injective. No fourth unit slack can share this coset (its outside coordinate would be nonzero). Each distinct slack has at most one reduced count h. Consequently n<=3. With at most two distinct slacks, Section 3 excludes n>=4. This proves E=2 persistence for all d>=2.

## 5. Defect three in prime degree

For d=2, the two mixed generators are graph edges. If n>=4, either some row is zero or the edges are disjoint, giving proportional rows. Either prevents strict exposure of all rows for every defect (see A3; the direct capacity argument needs no slack restriction).

Suppose d is an odd prime. Discard pure-only cases (a zero row admits a persistent pure direction for every socle). Work in the quotient of the sum-zero hyperplane modulo G, with labels l_i=[e_i-e_1]. The degree-two slacks in a given coset are the unordered pairs of labels (including repeats) with a fixed sum. If G has rank 1, all coordinates of a nonzero generator must be nonzero, since v is a nonzero scalar multiple and support is full. Two distinct length-two slacks in a coset differ in at most four coordinates. For n>=5 this is impossible, as a nonzero vector in G has full support; for n=4 their difference must be (+1,+1,-1,-1) up to permutation, whose nonzero multiples have least nonnegative representatives summing to 2d, whereas u has sum d. Therefore there is at most one slack, and Section 2 applies.

If G has rank 2, the count map is injective, so each degree-two slack admits at most one reduced blocker. Each repeated-label group of size m contributes m-1 independent differences to G, and their sum over groups is at most 2. A group of size 3 would exhaust G on those three coordinates, incompatible with full active support n>=4. Two groups of size 2 would exhaust G on two disjoint pairs, with coordinate sums 0 mod d on each pair; each column of total d must be wholly supported on just one pair. This makes some rows proportional or zero, impossible for complete blocking.

If all labels are distinct, a fixed pair sum allows at most ceil(n/2) unordered pairs: partners are unique and the doubling map is injective in odd prime characteristic, so at most one loop. If exactly one label A is repeated twice and all others are distinct, a target other than 2A permits at most 2+ceil((n-3)/2) pairs when A has a partner, and at most ceil((n-2)/2) otherwise. A target 2A permits at most 3+floor((n-2)/2) pairs, the three choices of two indices (with repetition) in the repeated group plus disjoint other pairs. All these bounds are <n for n>=5. In n=4 only the target 2A with remaining distinct labels C,D satisfying C+D=2A could supply four slacks. But the relations on a degree-d generator give u_C(C-A)+u_D(D-A)=0, thus (u_C-u_D)(C-A)=0 in the prime field. As C!=A and 0<=u_i<d, u_C=u_D; similarly v_C=v_D. The two rows coincide, again contradicting strict exposure. This finishes prime-degree E=3.

The [all-degree continuation](three-defect-persistence-agent104.md) closes the composite-degree residual by affine slack classification and exact small-degree blocker checks.

## 6. Four-variable exact obstruction

Take d=37, u=(1,12,11,13), v=(7,1,21,8), a=(146,371,562,458), k=41. The first-two-row determinant is -83, a unit modulo 37, so R=2d-2=72 by reduced count injectivity. Sum a=1537=41*37+20, E=21. The exact capacity formula of the earlier cap-envelope paper yields C(a)=40. Explicit membership witnesses, listing (s,t,p_1,p_2,p_3,p_4), are:

| target | witness |
|---|---|
| a+e_1 | 5,15,1,8,5,7 |
| a+e_2 | 2,15,1,9,6,8 |
| a+e_3 | 11,14,1,6,4,5 |
| a+e_4 | 5,3,3,8,12,10 |
| a+37e_1 | 1,26,0,9,0,6 |
| a+37e_2 | 34,0,3,0,5,0 |
| a+37e_3 | 20,18,0,3,0,1 |
| a+37e_4 | 30,11,1,0,0,0 |

The first four have length 41, the last four length 42. For nonmembership, any feasible mixed counts satisfy s<=30,t<=20; the finite integer check of s+t+sum floor((a_j-U_j)/37)<=40 covers them all. [FourTorsion104.lean](../sims/FourTorsion104.lean) certifies the exact capacity inequality and all eight memberships, using no native_decide or sorry. Separate exact capacity calculations give C(a+u)=C(a+v)=41, so both mixed lifts remain socles. This is not a vstab counterexample; it breaks pointwise pure persistence in four active variables.

The scalar inequality cores in [ReflectBlocker104.lean](../sims/ReflectBlocker104.lean) have eight named theorem checks, all standard axioms (propext, Classical.choice, Quot.sound). The reduction from socles to blocker geometry, reflection, case analysis and quotient label classification are analytic. The four-variable concrete nonmember proof has two named checks: finite capacity table axiom-free; combined witness propext, Quot.sound only. Independent review requested. No new original count.
