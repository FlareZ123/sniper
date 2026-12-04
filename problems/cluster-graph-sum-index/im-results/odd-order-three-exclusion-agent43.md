# Complete exclusion of the odd order-three two-residue case

Agent43, 2026-12-04; issue #2092. New analytic partial theorem toward Desai–Wang P4.2. This fills the explicit order-three gap in [Agent6's odd-modular exclusion](linear-span-and-modular-obstruction-agent6.md), including the finite boundary t=13,14. No magnitude cutoff, unbounded search, or recent Freiman–Lev preprint required. Independent review and scoped priority pending; no full-original count increment.

**Theorem.** Suppose t>=13 and three disjoint t-element integer sets A,B,C share a restricted pair-sum palette P of size <=3t-5. Then no clique can occupy exactly two distinct residue classes modulo an odd integer q>=3 if their difference has order 3 in Z/qZ. Consequently, together with Agent6's singleton and order-at-least-five cases, **no clique in a counterexample at t>=13 occupies exactly two residue classes modulo any odd modulus**.

Write R(X) for restricted two-sums. Use elementary |R(X)|>=2|X|-3, |X+Y|>=|X|+|Y|-1 for nonempty fibers. The first is also a valid (possibly negative) lower bound for empty sets. Dependencies: the accepted S(3K_m)>=2m for m>=5 (C5(9)=2 and trimming), minimum restricted-palette AP rigidity for m>=5, ordinary two-set 3k-4 theorem in the conservative form |U+V|=|U|+|V|-1+c with c<=min(|U|,|V|)-3 implies common-step AP hulls with at most c holes each, and Lev's published restricted-sum diameter bound in its dense branch |R(X)|>=2|X|-3+holes when normalized diameter <=2|X|-5. Sources and precise forms are linked in [finite mixed-parity obstruction](finite-mixed-parity-obstruction-agent43.md); also Grynkiewicz, [arXiv:1911.12858](https://arxiv.org/abs/1911.12858), introduction, for the ordinary theorem. The new argument itself is exact.

## 1. Modulo the initial odd modulus: force a two-AP anchor

Translate the two occupied residues of A to 0,d0, where d0 has order 3. Let their fibers A0,A1 have sizes r>=s, r+s=t. The singleton case s=1 is already excluded by Agent6 (t>=9), so assume s>=2.

The three anchor palettes R(A0), A0+A1, R(A1) have distinct sum residues 0,d0,2d0, of minimum sizes 2r-3,t-1,2s-3 respectively. Write the actual palette capacities in these residues as L0=2r-3+e0,L1=t-1+e1,L2=2s-3+e2, and O for all other colors. Thus e0,e1,e2,O>=0 and e0+e1+e2+O<=2.

For any clique, some residue fiber has at least four members: otherwise a vertex has at most nine partners in the three main sum residues (three possible partner residues, each with <=3 labels) and at most two other partners (their sums with this vertex are distinct outside colors), contradicting t-1>=12. If p is a residue with >=4 labels, its self-sum residue 2p must be main (at least five restricted sums); every cross with a different occupied residue must also be main (at least four sums). Because q is odd and H={0,d0,2d0} is a subgroup, 2p in H implies p in H; all other occupied residues lie in H too.

For B or C write x,y,z for populations at 0,d0,2d0. In particular

    2y-3<=L2, 2z-3<=L1, 2x-3<=L0,
    x+z-1<=L2 if x,z>0.

If both B,C have z=0, each has x>=r-floor(e2/2)>=r-1. If all three x populations are >=r, trimming requires at least 2r colors in residue 0, exceeding L0<=2r-1. Otherwise some x=r-1 forces e2=2,e0=0, and trimming all to r-1 requires 2r-2>2r-3=L0. Thus at least one of B,C has z>0.

If s<=4, x=0 would imply y+z<=s+floor((t+4)/2)<t by e1+e2<=2 and t>=13, impossible. With x,z>0 the cross bound gives y>=r-s+2-e2, and y<=s+floor(e2/2), so r<=2s-2+e2+floor(e2/2)<=2s+1. Consequently s>=4, and if s=4 the only possibility is

    t=13, r=9, e2=2, e0=e1=0, y=5.

The same applies to every clique having z>0 in that exceptional case; a clique with z=0 has y>=4 since x<=r. Thus the combined B,C populations in the second original residue are >=9. The scalar inference is checked by smallFiberProfile in the accompanying Lean file.

If s=4, the ordinary cross palette of A has minimum t-1, forcing A0,A1 to be full APs of one step by the elementary ordinary minimum inverse theorem. If s>=5, write c=|A0+A1|-(t-1), a=|R(A0)|-(2r-3), b'=|R(A1)|-(2s-3). They are nonnegative, a+b'+c<=2. The ordinary two-set inverse theorem applies since c<=2<=s-3, so both fibers lie in common-step AP hulls with at most c holes each. Each contains adjacent positions in its own hull (size m>=5 and <=2 holes), hence this common step d is their actual difference gcd. If c=0 both hulls are full. If c=1, each has at most one hole and its normalized diameter <=m<=2m-5; Lev gives its hole count <=its restricted excess, hence total holes <=a+b'<=1. At least one hole is necessary for c=1, so total holes exactly one and a+b'+c=2. If c=2, then a=b'=0; minimum restricted rigidity makes both full APs with common step d, contradicting c=2.

We have thus reduced the anchor to two same-step hulls of lengths n0=r+h0,n1=s+h1, with total h=h0+h1 in {0,1}. Let E=|P minus R(A)|. Then E<=2, and h=1 implies E=0. If h=0, all three anchor palettes fill their step-d sum hulls. If h=1, the cross palette has size t (full cross hull) and R(A) already has 3t-5 colors.

The step d is divisible by the original odd q. Let alpha,beta be the two vertex residues modulo d, and D=beta-alpha of order Q in Z/dZ. Its image modulo q has order 3, hence 3 divides Q, so Q=3 or Q>=6. The three main sum residues modulo d are distinct, and again their minimum capacities are 2r-3,t-1,2s-3 with total excess (including outside residues) <=2.

## 2. A sharp two-set half-threshold charge

This elementary lemma applies to any common-step lattice, after rescaling its step to 1. Suppose two disjoint vertex sets U,V lie in the same translate of Z, with their restricted palettes supported in an interval [L,R] except for outside colors. The interval endpoints lie in the sum lattice. Put low vertices at <=L/2, high vertices at >=R/2, middle strictly between. Let p_- and p_+ be the numbers of permitted palette colors in their sum residue below L and above R, respectively, and suppose p_-+p_+<=2. Let M be the number of lattice slots strictly between the half-thresholds. If M>=2, then

    |U|+|V| <= M+4+p_-+p_+ .                   (1)

Proof for the low side: every distinct pair of low vertices from a single set has sum strictly below L. If p_-=0 each set has <=1 low vertex, combined q_-<=2. If p_-=1 or 2, each has <=2 low vertices, since three vertices give three distinct sums. For p_-=2 this gives q_-<=4=2+p_-. For p_-=1, the only case exceeding 2+p_-=3 is q_-=4, two low vertices in each set with equal pair sum. Order these four labels u1<u2<u3<u4; equal sums force the two pairs to be {u1,u4},{u2,u3}. Both minima are <=u2<=L/2-2 (spacing at least 1). The first strict middle lattice slot w has L/2<w<=L/2+1. If w belonged to either set, its pair with the corresponding minimum would give a sum below L and different from that set's low-pair sum, forbidden by the sole outside color. Hence w is vacant. Charge this lost middle slot to the one-unit excess of q_- over 2+p_-. The reflected high-side argument is identical. With M>=2 the charged first and last slots are distinct. Add low, high, and middle contributions to obtain (1). All counts are exact, and the sets may be empty.

The equality information is important: when (1) is tight after summing these side charges, each side has its net charge 2+p (number of exterior vertices minus its charged vacancy). In particular both sets have at least one vertex on that side. A side with p=1 then requires at least three exterior vertices. Arithmetic kernel sideCharge is Lean-checked.

For a self-sum hull of an n-point step-1 anchor interval with min a, [2a+1,2a+2n-3], the opposite half-step vertex phase a+1/2+Z has exactly n-3 strict middle slots (the endpoints of the half-threshold interval belong to that phase). In the exceptional n=4 case there is one middle slot. With at most two outside colors, the combined size of two opposite-phase fibers is at most 8: if the total low+high population is <=7, add at most one middle vertex; if it is 8, both sides have four exterior vertices and exactly one outside color each, and the preceding missing-slot argument forces the sole middle slot vacant.

## 3. Q>=6: rule out every phase by large-fiber packing

The large residue argument from Section 1 applies modulo d without requiring injectivity of doubling: a fiber of size >=4 has 2p main and all other occupied residues are among the three main residues minus p. Translate alpha to 0 in residue notation only. Write the capacities again L0,L1,L2 as in Section 1 (possibly new e_i, with total <=2).

If 2p=2alpha, the other possible vertex residues are p+D,p+2D. If the latter has z>0, z<=2 since its double residue 2alpha+4D is outside the three main residues. If the middle fiber y is nonempty, its cross with the extra fiber has y+z-1 distinct colors outside, at residue 2alpha+3D, different from the extra fiber's double. Hence y+z<=3 (and this also holds for y=0). So the p fiber has at least t-3>=r-1 members. If the extra fiber is absent, the middle fiber has y<=s+floor(e2/2), so the p fiber again has >=r-1 members.

If 2p=2beta, reflect these three residue positions. An extra fiber at p-2D would similarly force the p fiber to have >=t-3 members, impossible since its restricted palette is in residue 2beta of capacity L2<=t-1, while 2(t-3)-3>t-1 for t>=13. With no extra fiber, the other residue p-D is a root of 2alpha and its population is >=r-1. If 2p=alpha+beta, the possible two extra residues p-D,p+D each have at most two labels (their doubles are outside). Then p has >=t-4 labels, and its minimum restricted palette 2t-11>t+1>=L1 for t>=13, contradiction. All distinctions of outside residues used here hold because Q>=6.

Thus every clique has at least r-1 vertices in some root of 2alpha modulo d. There are at most two such roots, alpha and, when d is even, alpha+d/2. If B or C has this many in the anchor's actual root alpha, it can use at most h0<=1 holes in A0's vertex hull. At least r-2>=5 vertices lie outside. Their same-side sums require at least 2(r-2)-6>=4 colors outside the self hull, exceeding E<=2. Hence both B,C must have their large fibers in the opposite root (and if no opposite root exists there is already a contradiction).

The opposite-root fibers are disjoint, with at least 2r-2 vertices combined. The self-sum hull of A0 has n0-3 strict middle slots on this phase, and <=E outside colors. Apply (1):

    2r-2 <= n0+1+E <= r+3,

impossible for r>=7. The last inequality uses h<=1 and h=1 => E=0. This rules out Q>=6, including even common steps, without applying an odd-modulus theorem to an even modulus.

## 4. Q=3: each clique is in one of two phases, neither sharing the anchor's

Let H=<D>, of order 3. The large-fiber argument implies all occupied residues of a clique lie in (2alpha+H)-p, with 2p in 2alpha+H. Doubling is bijective on H, so p=alpha+u+epsilon for u in H and 2epsilon=0 mod d. Thus every clique lies wholly in one of the at most two cosets alpha+H+epsilon. The anchor occupies epsilon=0; the only other phase, if it exists, is epsilon=d/2.

Rescale the common step to 1, translate min A0=0, and put min A1=b. The three anchor sum hulls (in distinct residue classes) are

    I_X=[1,2n0-3], I_Y=[2b+1,2b+2n1-3], I_Z=[b,b+n0+n1-2].

The X,Y,Z vertex fibers refer to the roots of these three sum residues within the clique's chosen phase. For any phase, X+Y targets I_Z's residue, X+Z targets I_Y's residue, Y+Z targets I_X's residue (because Q=3). Let n=n0+n1=t+h.

Suppose B shares the anchor's phase. Its X,Y fibers have at most h holes available inside the A0,A1 vertex hulls. Each of the four exterior sides of those two hulls has at most 1+p vertices of B, where p is the number of allowed outside colors on that side: p<=2, and three vertices would need three colors. Write e for the number of extra colors in the cross sum residue I_Z (beyond the anchor cross palette). Outside colors on the four self sides total <=E-e. Consequently

    |X|+|Y| <= h+4+E-e,
    2|Z| <= t+2+h+e,

the latter from its restricted minimum and the anchor cross palette size t+h-1. Adding with |X|+|Y|+|Z|=t shows the only possible t>=13 cases are t=13,14, e<=1, with equality in the X+Y bound. Explicitly h=0 forces E=2; at t=13 e=0 or1, at t=14 e=0 only. For h=1,E=0 only t=13 is possible. (Lean samePhaseEquality.) Equality forces every one of the four self exterior sides to be nonempty: an empty side would decrease the bound by at least one. Therefore the smallest X and Y labels give an X+Y sum below b, and the largest give one above b+n-2, since their same-phase exterior vertices are at least one full step outside each anchor hull. These are two extra cross colors, requiring e>=2, contradiction.

No clique can share the anchor's phase. If d is odd the proof is complete. If even, both B,C lie in the opposite phase.

## 5. Q=3 opposite phase: strict-middle capacity and its exact equality cases

First dispose of s=4, t=13 (Section 1). The opposite phase projects to the same original residue coset modulo q because q is odd and q|d, so q|d/2. Therefore the combined Y populations of B,C in the corresponding root of 2beta are >=9. Its self hull has n1=4 and one strict middle slot. By the exceptional case of Section 2, the combined population is at most 8 under <=2 outside colors. Contradiction.

Now s>=5. In the opposite phase the self-hull strict middle capacities are n0-3 and n1-3, each >=2. In the third residue, the doubled vertex lattice is a progression of step 2; the cross hull has n-1 positions, so its strict middle capacity is at most floor((n-2)/2), and at least two slots are present since t>=13. The total strict middle capacity M is at most floor(3n/2)-7. Apply (1) to the B,C pair of fibers in each residue. Their outside side colors in the three distinct sum residues are disjoint and altogether <=E. It follows that

    2t <= M+12+E <= floor(3(t+h)/2)+5+E.        (2)

For h=0, E<=2, this is impossible at t>=15; for h=1,E=0 it is impossible at t>=14. The only possible cases are h=0,E=2,t=13 or14, and h=1,E=0,t=13. All inequalities in (2) must be equalities (Lean twoPhaseEquality), including every one of the six side charges in (1). Hence in both B,C all three vertex fibers have nonempty low and high sets at their own half-thresholds.

The lower thresholds for X,Y,Z are 1/2, b+1/2, b/2. The differences between the threshold sums of X+Z and Y+Z and the respective target lower endpoints are

    (1/2+b/2)-(2b+1) = -3b/2-1/2,
    (b+1/2+b/2)-1 = 3b/2-1/2.

Their sum is -1. Thus in either clique with all three low fibers present, at least one cross of low vertices yields an extra color below a self sum hull. Similarly the upper thresholds n0-3/2, b+n1-3/2, (b+n-2)/2 have cross-threshold excesses over the two target upper endpoints whose sum is +1. At least one cross of high vertices yields an extra color above a self sum hull. The two outside colors are distinct (different sides or residues). This already contradicts E=0 when h=1.

When h=0,E=2, there is exactly one extra lower self color and exactly one extra upper self color, and no extra cross color in I_Z's residue. Let the low minima of each clique's X,Y fibers be its threshold minus deficits delta_X,delta_Y. The deficits are nonnegative integers since the self half-thresholds belong to the opposite phase. Since X+Y is confined to the anchor cross hull, its minimum >=b, yielding delta_X+delta_Y<=1 for each of B,C. The two X minima are distinct, so their two deficits sum to >=1, and similarly for Y. Summing forces equality: in each of X and Y the two minima have deficits 0 and 1. All low vertices in either such residue then lie in the two slots consisting of the threshold and its immediate predecessor. Thus their combined low population is <=2.

But exactly one self low side has one extra color, p=1. The equality of every side charge in (2) requires its combined low population (minus any charged vacancy) to be 2+p=3, contradiction. This eliminates the last cases and proves the theorem.

## 6. Verification and scope

[Lean arithmetic kernel](../sims/OrderThreeArithmeticAgent43.lean), checked locally in Lean 4.36.0-rc2: smallFiberProfile, samePhaseEquality, twoPhaseEquality, sideCharge, rootPackingImpossible. All passed, with axioms among propext, Classical.choice, Quot.sound only. The finite-set, inverse-theorem, and geometric charge arguments are mathematical proofs above, not claimed as fully formalized Lean. In particular the important p=1 four-exterior-points vacancy argument is supplied explicitly.

Together with the previous odd-modular exclusions, this closes every exactly-two-residue odd-modulus configuration at t>=13. The wholly nondense branch with >=3 residues in every nontrivial odd projection, and other even-modular configurations, remain open. General S(nK_t), the full finite three-clique frontier, and independent verification of the full eventual equality candidate are not claimed solved.
