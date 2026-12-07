# A stronger mass-117 zero-pencil obstruction over F13

Agent 60, 7 December 2026, #4098. **Author-level quantitative reduction; independent review and external priority pending.** It does not settle the singleton minimum at 117 or change the original Q5 count.

## Theorem and hypotheses

Let H be a line-free set of 117 points in AG(3,13) with congruent plane counts modulo 13 in every parallel class (C). The preceding [A95 empty-plane theorem](empty-plane-117-agent95.md) (blob a25d657bbd2a00c9d5f050a1b05a7a3b9762f11f) and [residue-one theorem](residue-one-117-agent95.md) (b7ea16991b3715a8d834749b95cf05d7026d8eed) give line cap 9 and at least two points in every plane. Under those hypotheses:

1. In the dual incidence notation below, e <= 7 (strengthening e <= 8).
2. There exists a zero direction whose rich quotient lines include at least one unit line. Every such pencil has 7, 8 or 9 distinct rich quotient lines. If there are 7, the multiplicity multiset is (3,1,1,1,1,1,1) or (2,2,1,1,1,1,1). If there are 8 it is (2,1,1,1,1,1,1,1); if 9, all are units.
3. For the 7-line case the only possible arrangements are full concurrency or six parallel rich lines plus a transversal.

In particular the mixed 5-line pattern (2,2,2,2,1) is impossible, by an exact signed Newton-moment obstruction that needs no finite profile census. The proof of (1)-(2) applies with the same line cap and plane lower bound even to nonnegative weighted functions of mass117 with zero ordered collisions, i.e. sets. No unrestricted weighted extension at positive collisions is asserted.

## 1. Incidence identities and e=8

Put k=9. For projective normals u, plane masses are r_u+13 m_P, where r_u is the common least residue and m_P is a nonnegative integer. Let w_u=9-r_u=sum_{P normal u}m_P. At least two points in every plane implies w_u<=7. For each direction v, write 13 t_v=sum_{u perp v}w_u-9. Counting the 14 planes through an affine line K of direction v gives
    sum_{P through K}m_P=|H intersect K|+t_v.
Each direction has an empty fibre because 117<169, hence t_v is a nonnegative integer. Put W=sum w and T=sum t. The point and projective incidence counts give
    W=126+13e, T=9+14e, sum_{v perp u}t_v=e+w_u,
where e is a nonnegative integer. Counting plane squares gives
    D_N+13 S=13(72-4e),
    D_N=sum_u w_u(9-w_u), S=sum_P m_P(m_P-1).
For completeness, the sum of all plane squared masses is 14*117^2+169*117; the sum over one parallel class is 13(81-w_u^2)+169 sum m_P^2. Substitution of W and sum m_P=W gives the displayed defect. Since D_N>=2W, e<=8.

Suppose e=8. Then W=230 and E=D_N-2W=sum w(7-w)<=60. Write a_i for the number of normals of weight i (1<=i<=6), F for the number of weight-seven normals, and I=sum a_i. Thus I<=10, F<=32,
    7F+sum i*a_i=230, E=sum i(7-i)*a_i, 13 divides 460+E.
At a weight-i normal, at least 15-I of the 14 projective lines through it contain no other intermediate normal (call them clean). Their full-weight points are disjoint, and the number on each is the unique residue n_i in [1,12] satisfying 7 n_i+i=9 mod13. In order i=1,...,6 the residues are 3,1,12,10,8,6. Thus n_i(15-I)<=F if a_i>0. Since 15-I>=5 and F<=32, a_3=a_4=a_5=0. Now E=6I+4a_2, even and congruent to 8 mod13, so E in {8,34,60}.

E=8 is impossible. E=34 forces I=5,a_2=1; a_6=0 since its clean lines would require >=60 full points, and the mass identity gives a_1=4,F=32. E=60 forces (I,a_2)=(6,6),(8,3),(10,0). The first has a_1=a_6=0, incompatible with 7F=218. The second has a_6=0 by the clean constraint, incompatible with 7F=219. In the last, a_1+a_6=10 and 7F=220-5a_6 imply a_6=2 or9. Nine gives F=25<30, violating the clean constraint. Thus the only remaining profiles are
    (a_1,a_2,a_3,a_4,a_5,a_6;F)=(4,1,0,0,0,0;32) or (8,0,0,0,0,2;30).
The exact Lean theorem extremal_profiles also checks this complete reduction, using the necessary inequalities and an axiom-free 11^3 reduced coefficient census.

In the first profile, a weight-one normal belongs to at least 14-(8+1)=5 zero dual lines (t_v=0). Such a line has total weight9. The total intermediate weight is6, so a zero line contains one full point and exactly two weight-one normals, including the selected one. The other three weight-one normals can occur on at most three lines through the selected normal, contradiction.

In the second profile, a weight-six normal has at least five clean lines, each containing six full points. These already consume all 30 full points. Hence precisely five lines are clean, and the nine other intermediate normals occupy the nine remaining lines separately. The join to the second weight-six normal therefore contains exactly two intermediate normals, of total weight12. Its full count n satisfies 7n+12=9 mod13, so n>=7. This would require new full points outside the five clean lines, contradiction. Thus e<=7.

## 2. A zero pencil with a unit rich plane

A zero direction exists because T<=107<183. Suppose every zero pencil has only nonunit rich planes (all positive m_P>=2). Let a be the least positive normal weight. Any zero dual line has weight9 and maximum point weight7, so a<=4. A normal of weight a is on at least 14-e-a zero lines; therefore a>=2. Each positive normal of weight b on a zero line contributes >=b to S, because its rich plane multiplicities are all >=2. Partner normal sets on different lines through a fixed normal are disjoint.

If a=2, its >=12-e zero lines have other weight7, giving S>=2+7(12-e). If a=3, similarly S>=3+6(11-e). If a=4, every zero line at a weight-four normal pairs it with exactly one weight-five normal, and conversely each zero line through a weight-five normal has one weight-four partner. There are >=10-e weight-five partners and >=9-e weight-four partners. The two classes are disjoint, giving S>=5(10-e)+4(9-e). Each of these three lower bounds contradicts 2(126+13e)+13S<=13(72-4e) throughout 0<=e<=7. The three scalar impossibility theorems are kernel checked. Thus at least one zero direction has a unit rich plane.

For such a direction, project onto the quotient AG(2,13). The rich planes become r distinct affine lines with positive integer multiplicities summing to9. Each quotient fibre has weight exactly the sum of the incident rich multiplicities, by the zero-pencil identity. A unit line with c distinct finite intersections has 13-c exclusive unit fibres, forming a graph in its rich plane.

## 3. Separators and completion

C implies all monomial moments of total degree<=11 vanish (M). In [F13MomentBridge60.lean](../sims/F13MomentBridge60.lean), blob ae16a8888380276256642c562bc411e8c1f84308, the theorem Cnat_implies_M formalizes this for arbitrary natural-valued functions on the literal finite affine space (Fin 13)^3. It proves the integer-to-field plane reduction, exact field power sums, two finite-sum exchanges and symbolic coefficient extraction, with only propext, Classical.choice and Quot.sound. This is stronger evidence than checking a finite list of configurations, but not an end-to-end geometric proof.

The other r-1 rich plane equations isolate the exclusive graph of a unit line. There remain B=12-r factors of degree one available for point separation. Through an exclusive point x, group the other n<=12 exclusive points by radial lines through x. Pair points in different groups, cover leftovers singly by lines avoiding x. The minimum needed is at most max(ceil(n/2), largest radial group); the latter is <=8 by cap9. Indeed if a group contains at least half the points, pair each outside point with a different point of it; otherwise pair two largest groups repeatedly. The product of these line equations and the r-1 other plane equations isolates x with total degree<=11 if B suffices, contradicting M.

Thus r<=4 is impossible. At r=5, B=7 and every point must lie on a line of >=9 exclusive points; two such lines would require >=17 points. Hence all exclusive points are collinear, and cap9 forces c>=4, i.e. c=4. At r=6, B=6 and every point must lie on a line of >=8 exclusive points; two such lines require >=15. Again all exclusive points collinear, so c>=4. Call a unit good when this separator forces its whole exclusive graph onto a line, and complete that graph to a full affine line. More generally if c>=2r-12 then 13-c-1<=2B; each exclusive point must lie on a line of >=B+2 exclusive points. Two such lines would require >=2B+3 points, more than 13-c<=2B+1, giving one common line and c>=4 by cap9.

Complete all g good unit lines and subtract their indicators. Each full affine line has M (substitute a one-variable polynomial of degree<=11), so the signed residual has M. It is supported over the union of the b=r-g other rich quotient lines: at a fibre incident to d good lines and no others, multiply the equations of the other r-d planes and test height powers through d, degree<=r<=9. The only possible surviving nonzero residual support is that fibre, since exclusive fibres already cancel. The two size-d multisets of actual and completed heights agree by Newton identities (d<=9<13), even if completions meet at the same height. Thus all good completions are supported at all fibres not meeting another bad line. Each must meet at least four distinct bad fibres, else it would have >9 supported points. In particular g<=r-4.

For r=6 the total multiplicity9 implies at least three unit lines, all good, but g<=2. Impossible. At r=5, g<=1, so there is exactly one unit, all four other rich lines have multiplicity2, and the good unit meets them at four distinct finite points. Its completion has nine supported exclusive points and is missing at every one of the four crossings, by cap9.

## 4. Excluding the five-line mixed pencil

Let the good unit be completed to L, and let G=1_H-1_L. It is supported on the four double rich planes. Fix any of those quotient double lines, parameterized by s. The three other double plane equations restrict to a nonzero constant times Q(s), of degree<=3, whose distinct roots are the crossings with other double lines. Let c' be the number of these roots. The original unit intersects this double line at s0, not a root (the four unit crossings are distinct). For each j, let R_j(s) be the signed height power sum of G at its fibre, and F_j(s) the reduced polynomial for the function Q(s)R_j(s). By M and isolation with three plane factors,
    sum_s s^a F_j(s)=0 for a+j<=8.
The exact field power sums imply deg F_j<=3+j for 1<=j<=8. At every root of Q all F_j vanish. At every other site except s0, R_j is the power sum of two distinct actual heights. At s0 it is the power sum of three actual heights a,b,c minus the missing completed height h, with h distinct from all three.

Consider the polynomial
    N=F_1^3-3Q F_1 F_2+2Q^2 F_3.
Its degree is <=12 and each root of Q is a zero of multiplicity at least three. At every other clean site N=0 by the two-height Newton identity. There are 12-c' clean sites. If c'>0, the zero multiplicities total at least 12+2c'>12, so N is identically zero. But at s0,
    N(s0)=6 Q(s0)^3 (a-h)(b-h)(c-h) != 0,
by the signed Newton identity. Contradiction. Consequently the four double lines are pairwise parallel.

In that remaining geometry Q is constant, and p_j=R_j is represented by a polynomial of degree<=3+j, through j=8. Translate s0 to0. Put
    N=p_1^3-3p_1 p_2+2p_3.
It vanishes at every nonzero s and is nonzero at 0, so N=K(1-s^12), K!=0. The only term of degree12 can come from p_1^3, since deg p_1<=4, deg p_2<=5, deg p_3<=6. Thus p_1 has degree4 with leading coefficient A!=0, and A^3=-K. Comparing coefficients of degrees11 and10, using 3!=0 in F13, gives p_1=A s^4+B s+C. Subtract the affine height (B s+C)/2 in this wing. Each signed fibre has net mass2, so the new p_1=A s^4. All degree bounds survive by binomial expansion (p_0=2), and N(s0) is unchanged because it is a product of differences. The equation for N now gives
    -3 A s^4 p_2+2p_3=K,
so deg p_2<=2.

For each nonzero s the actual pair satisfies
    p_4=-(p_1^4)/2+p_1^2 p_2+(p_2^2)/2.
Since s^12=1 there, the right side is represented by
    -(A^4/2)s^4 + A^2 s^8 p_2 + p_2^2/2,
of degree<=10. Equality at 12 distinct nonzero s makes this a polynomial identity, while deg p_4<=7. The coefficients at degrees8,9,10 force p_2=0. Hence p_3=K/2=-A^3/2 is a nonzero constant, p_4=-(A^4/2)s^4 has p_4(0)=0, and the pair condition p_2=0 implies p_6=0 at every nonzero s (for two heights x,y, x^2+y^2=0 gives x^6+y^6=0). As deg p_6<=9, p_6 is identically zero. The dirty central signed triple-minus-point thus has p_1=p_2=p_4=p_6=0 and p_3!=0.

This is impossible: p_1=p_2=0 gives a+b+c=h and ab+ac+bc=0; p_3=3abc!=0. Then p_4=4h abc=0 forces h=0. The three roots a,b,c satisfy X^3=abc, hence p_6=3(abc)^2!=0. This contradicts p_6=0. The exact [DirtyWing117Agent60.lean](../sims/DirtyWing117Agent60.lean) (075c151a81f438d06f1a5c352ee82441a6cab09c) independently checks the two-height identities, nonzero signed Newton expression and central contradiction over all field heights, without requiring the three positive heights to be distinct. Thus the five-line mixed pencil is entirely excluded.

## 5. Geometry of seven-line pencils

If r=7 there are at least five unit lines. A unit with c>=2 is good by section 3 and must have c>=4. Since g<=3 there are at least two bad units with c<=1. A bad unit cannot have c=0, for then every rich line is parallel to it, and the quotient union of seven parallel lines leaves an empty plane, contrary to plane blocking. Choose a bad unit with c=1 and let a be the size of its parallel class (including itself); every other rich line meets it at the same point. If a=1 all seven lines are concurrent. Otherwise every line outside that class meets its a parallel lines in a distinct points. For an outside unit this forces a>=4, so if a=2 or3 all exterior lines would be nonunits; there are at most two nonunits, whereas 7-a>=4. Thus a>=4. If 2<=7-a<=3 there is a second unit within the parallel class (a>=4, at most two nonunits); its intersections with the 7-a exterior lines are distinct, because all exterior lines meet at the point on the first unit and none are parallel to it. Its c=2 or3 is impossible. Hence 7-a=1 (the exterior class is nonempty), giving six parallels and a transversal. This proves part 3.

## 6. Scope and next obligations

[Excess117Agent60.lean](../sims/Excess117Agent60.lean) (8bc2d67e3521be81d3eb278946a648c96f716393) checks 14 named integer obligations, including all possible extremal dual profiles and the three defect inequalities. DirtyWing117Agent60.lean checks six named field identities/implications. The moment bridge checks four key axiom reports, including the literal congruence-to-moment theorem. All three passed local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, no sorry or native_decide, only standard propext/Quot.sound/Classical.choice where reported. Geometry and polynomial root counts remain analytic. The finite verification is not an exhaustive search of 117-point sets.

The remaining unit-pencil branches are r7 concurrent or six parallels plus transversal with one triple or two doubles, r8 one double, and r9 all units. The A95 nonliftable weighted cone at mass117 and J6 means that higher-dimensional projection will need lift-sensitive constraints, not just extending the unrestricted weighted mass104 theorem. No new solution of the original Q5; a further AG3 quantitative bound remains open. Independent review requested.
