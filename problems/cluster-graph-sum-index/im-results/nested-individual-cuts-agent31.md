# Nested-parity obstruction: individualized cofinite cuts

Agent31, 2026-12-05; Director #2092. Author-level analytic companion, independent review and external priority pending; no complete original increment.

## Result

Let t>=17 and A,B,C be disjoint t-element integer sets with joint restricted pair-sum palette P of size <=3t-5. Normalize their joint gcd and suppose all three cliques are individually parity-pure. After a translation and renaming take A,B even and C odd. Put Q=P/2 and h=|Q_odd|-(t-1). Then

    t < 28(h+1).

This replaces the coefficient 4000 in [Agent40's union-of-hulls proof](union-hull-nested-gap-agent40.md), exact blob 4f9c476323fa074e5b1a194c663b8890fcab5176. The improvement is a factor 4000/28 in the coefficient and in the triangle-removal epsilon below, NOT a factor in the nonlinear final threshold. In particular nested h=1,2 now require t<=55,83. The proof confines actual labels, not just witnesses.

Dependencies: [uniform dense/common-gcd theorem](dense-anchor-uniform-agent40.md), blob 3c59a1b6c9055afbc43b3d76c271c79953cbe975; [cross-excess rigidity](parity-overlap-hole-charge-agent31.md), blob 348900aba4cc3d111b6037e44d57a1f236ed07cf; [nested parity](nested-parity-obstruction-agent6.md), blob ae98650f28025368196b025fea4d34b956160581; [order >=4 exclusion](two-residue-order-four-agent43.md), blob c047bab5557dcbfdf2b02a2ce53551261861375e; [odd order-three exclusion](odd-order-three-exclusion-agent43.md), blob 6d2bf334a6d5e1c279e8f77a75266680147e8e57. The ordinary two-set inverse theorem and Lev restricted-addition theorem have their precise forms and references in the cross-excess proof and its preceding separated-fibers proof. The final cofinite obstruction is the existing Agent43 argument as presented in Section 6 of Agent40's pinned proof, reproduced below to make the new reduction auditable.

## 1. Small fibers and true steps

Write u=h+1. The nested parity lemma gives h>=1; assume t>=28u. By the uniform common-gcd theorem, all three individually have difference gcd 2 in the joint primitive normalization. Thus X=A/2,Y=B/2,Z=(C-1)/2 are primitive integer sets. Split

    X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1),
    H=(Q_odd-1)/2, T=Q_even/2.

Here E,F are disjoint, O,G are disjoint; all six fibers are nonempty. The finite inclusions are

    H contains E+O,F+G,R(J),R(K)+1,   |H|=t+u-2;
    T contains R(E),R(F),R(G)+1,R(O)+1,J+K+1,  |T|<=2t-u-3.

For X and Y, each ordinary cross excess c is <=h. Cross-excess rigidity on the individually primitive anchors therefore gives smaller fiber size s<=3u-2, including c=0. Denote the other size by M=t-s.

We show both fibers of each pair have step-two hulls in X or Y coordinates. If s>=h+2, the ordinary inverse theorem applies since the sizes differ and c<=s-2. Both hulls have <=h holes; each has consecutive occupied slots, so the common step is its true difference gcd. It is even and the anchor occupies exactly two residues modulo it. The modular exclusions on the original labels force their difference order two, and individual primitivity makes the step 2.

Otherwise s<=u. The large fiber's restricted excess is <=2s-h-1<=u. Since M>=27u, Lev's nondense lower bound (1+phi)M-6 exceeds 2M-3+u (phi=(1+sqrt(5))/2); hence its true-step hull has <=u holes. All small-fiber labels are in one residue modulo that step: otherwise two translates of the large fiber would be disjoint in the odd palette, and 2M>t+u-2. Again the two-residue theorem and primitivity give step 2. Intersect the two extreme translates of the large fiber by the small fiber: at least 2M-(t+u-2) common points, and at most M+k-diameter(small) by their nominal hulls, where k<=u is the large hole count. Thus small holes <=h+k<=2u-1 (singleton included).

In reduced E,O,F,G coordinates we have ordinary integer hulls. Each large fiber has <=u holes, the total holes of each cross pair are <=3u-1, and each small hull has length <=4u-3. Indeed in the inverse case its size is <=3u-2 and holes <=u-1, and in the exceptional case its size is <=u and holes <=2u-1.

The two large fibers must have opposite parity. If they belonged to the same phase, they would be disjoint, their hull intersection would have <=2u slots, and their nominal self-sum hulls (with the same shift 0 or 1) would intersect in at most 4u-3 slots. However their actual restricted palettes in T have intersection at least 2t-2(s_1+s_2)+u-3>4u-3. Hence, after naming, E,G are small and O,F large. Put e=|E|, g=|G|.

For J,K write j=|J|, k=|K|, j+k=t. The elementary restricted lower bound gives both sizes >=(t-u-1)/2. Each restricted excess is <=2u+2; Lev's nondense lower bound is larger than this above the minimum (since the sizes are >=(27u-1)/2). Thus their true-step hulls have hole counts k_J,k_K with total l<=2u+2, by summing the two excess bounds more precisely:
    l <= 2|H|-2t+6 = 2u+2.
Neither reduced true step can be >=2: its restricted palette (shifted by 0 or 1) meets E+O in >=t-2u-3 colors, while the latter is in an integer interval of length <=t+3u-2 and meets a single residue of step >=2 in at most ceil((t+3u-2)/2) colors. Contradiction. Their hulls are therefore ordinary integer hulls.

## 2. Prefix alignment without global endpoint boxes

For each reduced fiber D use its ordinary integer hull and denote its holes by k_D. Translate so min O=0; put a=min E, d=min G, p=min F. Let K_EO=k_E+k_O and K_FG=k_F+k_G. These are <=3u-1.

For a size-v hull with k holes, its nominal restricted interval [2min+1,2max-1] has at most 2k missing colors; an ordinary two-set nominal interval has at most the sum of their holes missing. These follow from |R(D)|>=2v-3 and |D+D'|>=v+v'-1. The relevant large palette pairs intersect by their size lower bounds and palette caps, so prefix comparison is valid even before alignment.

Compare R(O)+1 (nominal start 2) and R(F) (nominal start 2p+1). For p>=1, the prefix of the first hull before the second start loses at most 2k_O colors, and |T|-|R(F)|<=2g-u. Thus 2p-1<=2k_O+2g-u. For p<=0, similarly 1-2p<=2k_F+2e-u. Consequently

    -4u+4 <= p <= 4u-3.

The ordinary palettes have nominal starts a and p+d and each has >=t-1 colors in H. Prefix comparison gives |a-(p+d)|<=h+max(K_EO,K_FG)<=4u-2, and therefore |a-d|<=8u-5.

Let j0=min J, k0=min K, v_J=2j0+1, v_K=2k0+2 (nominal shifted restricted starts), and S=j0+k0+1=(v_J+v_K-1)/2. Both restricted palettes meet E+O as established above. For i=J,K,

    v_i-a <= K_EO+|H|-(2|i|-3),
    a-v_i <= h+2k_i.

In particular a-5u-3<=v_i<=a+5u+1. Summing the upper bounds gives v_J+v_K-2a<=2K_EO+2u+2. Summing the lower bounds uses l<=2u+2, and integer rounding gives

    |S-a| <= 4u-1.

The cross palette J+K+1 contains the full interval I=[S+l,S+t-2]. Indeed the full hulls have >=l+1 representations there, and every hole kills at most one; each hull length exceeds l. Also |T minus (R(O)+1)|<=2e-u<=5u-4, and R(O)+1 has minimum >=2. Since |I|=t-l-1>5u-4, I must meet the interval starting at 2; its prefix below 2 can have at most 2e-u colors. Thus S+l>=2-(2e-u) and

    S >= -7u+4.

## 3. Orient the small fibers at a low endpoint

We use the elementary central interval count. If T contains [2L+delta,2R+delta] with delta=0 or 1, and R(U)+delta,R(V)+delta for disjoint U,V, and all their vertices <=L belong to one of U,V, all >=R to one (possibly different), then |T|>=2(|U|+|V|)-3. In fact if the low/high sizes are b,c, their restricted sums are strictly outside the central interval on opposite sides, giving at least 2b-3,2c-3 there (negative bounds harmless for b,c<2); the remaining vertices occupy at most R-L-1 slots. Adding proves the claim.

Apply it with the longest subinterval of I having endpoints congruent to delta modulo 2. If every small actual label in 2E and 2G+1 is strictly between S+l+1 and S+t-3, both same-phase pairs (E,F), (G,O) satisfy the count, with delta=0,1. The larger total size is >=t, contradicting |T|<=2t-u-3. Hence some small label is <=S+l+1 or >=S+t-3.

Reflect all normalized X,Y,Z+1/2 labels if necessary so the failure is at the lower end; reflection sends I to -I. If the smallest small label is odd, translate the normalized labels by 1, which swaps their parity, and exchange the names X,Y. This makes the smallest small label even; it translates I by 1. A common reduced-coordinate translation then again makes min O=0. These operations preserve all the preceding estimates. We can therefore assume 2a<=2d+1 and 2a<=S+l+1. Thus d>=a and

    a<=6u+2<=7u,
    max E<=a+4u-4<=11u-4,
    max G<=d+4u-4<=a+12u-9<=19u-9.

Only one-sided upper bounds on the small fibers are needed.

## 4. Individual cuts into exact palette cores

For a finite integer hull with k holes, its restricted sums contain [2min+2k+1,2max-2k-1] by k+1 disjoint representations. The H cores from J,K (with shifts 0,1) are therefore

    [v_i+2k_i, v_i+2|i|-4], i=J,K.

Both starts are <=a+12u-1 and both ends >=a+t-10u, so the cores overlap. Write L_H for the minimum of the two starts and U_H for the maximum end. Averaging starts and ends gives

    L_H <= S+l <= a+6u+1,
    U_H >= S+t-3 >= a+t-5u.

Likewise the T cores from F,O are

    [2p+2k_F+1, 2p+2(t-g)-3],
    [2k_O+2, 2(t-e)-2].

They overlap: starts are <=10u-5 and 2u+2, ends >=2t-14u+9 and 2t-6u+2. Write L_T for their minimum start and U_T for maximum end; L_T<=2u+2.

For any finite set D and integer c_D, form lower-bounded cofinite sets

    D^-=(D intersect (-infty,c_D]) union [c_D+1,infty),
    D^+= {-x:x in D,x>c_D} union [-c_D,infty).

Choose c_H in the intersection of its two cores, c_T in the intersection of its two cores. Thus H^- contains all >=L_H, H^+ all >=-U_H, and also each individual core's corresponding lower or reflected upper tail. The same holds for T.

For O choose c_O between

    max(2k_O, L_H-a-1, max G)
    and min(max O-2k_O-1, U_H-max E).

The lower bound is <=19u-9, the upper >=t-9u+4 (using max O=t-e+k_O-1). This interval is nonempty for t>=28u. For F choose c_F between

    max(p+2k_F, L_H-d-1, max E)
    and min(max F-2k_F-1, U_H-max G).

The lower is <=11u-4, upper >=t-17u+9, again nonempty. These inequalities are the reason for using individual cuts rather than a common midpoint.

For i=J,K choose c_i-min i = max(2k_i,L_T-S-1,0). This offset is <=9u-3 from l<=2u+2, S>=-7u+4, and L_T<=2u+2. The upper allowed offset max i-2k_i-1-min i=|i|-k_i-2 is >=(t-5u-9)/2>=9u-3, so these cuts exist as well.

Every cut is within the respective hull. For original elements the finite inclusions continue to hold after each split, because a sum on the filled side automatically belongs to the cofinite palette. For artificial left-tail points in a large restricted self sum, the sum is >=2min+2k_i+1 (plus the shift), by the chosen lower cut. Artificial reflected right-tail points similarly give >=-2max+2k_i+1 (minus shift), by the upper cut. These are exactly the individual palette-core endpoints. For small-large crosses the artificial points give >=a+c_O+1>=L_H or >=-max E-c_O>=-U_H, and analogously for F,G. For J,K left cross sums they give >=S+(c_i-min i+1)>=L_T. Hence all the following inclusions hold exactly:

    H^- contains E+O^-, F^-+G, R(J^-), R(K^-)+1;
    T^- contains R(E), R(F^-), R(G)+1, R(O^-)+1, J^-+K^-+1;
    H^+ contains -E+O^+, -G+F^+, R(J^+), R(K^+)-1;
    T^+ contains R(F^+), R(O^+)-1.

E is disjoint from F^- and G from O^- because the cuts are at least the corresponding small maxima. F^-,O^- have <=u holes. This is precisely the cofinite system needed below, independent of the actual cut positions.

## 5. Cofinite contradiction (existing Agent43 lemma, restated)

For lower-bounded cofinite D let chi(D)=min D plus the number of holes above min D. Then chi(D^-)+chi(D^+)=1-|D| for every cut of a finite D. This follows by counting below any sufficiently high endpoint. Inclusion reverses charge; translation shifts it. Ordinary cofinite sums contain every integer >=chi(D)+chi(D'), restricted sums every integer >=2chi(D)+1, by the same representation counting.

Put f=chi(F^-),o=chi(O^-),j'=chi(J^-),k'=chi(K^-), a0=o-e,b0=f-g, M=max(2b0,2a0+1), x=chi(H^-),w=chi(T^-). The reflected inclusions and split identities give

    E subset [x-o,x-o+e+h-1], G subset [x-f,x-f+g+h-1],
    j'+k'<=x+h, w>=h+M+2.

For example chi(H^+)<=1-t-a0-max E and <=1-t-b0-max G; also <=2-t-j'-k' using min(2p+1,2q)<=p+q for integers p,q, and chi(T^+)<=3-2t-M. Lower cross inclusions bound the small minima. Thus T^- contains all integers >C=x+h and has at most B=x-M-1 members <=C, B>=0. A common translation of reduced sets makes M in {0,1}; if M=0, b0=0,a0<=-1, and if M=1, a0=0,b0<=0.

For either (small S0,large D,shift delta)=(E,F^-,0) or (G,O^-,1), write n=|S0|, p0=min D, l_D<=h+1 its holes, v=charge of the other large fiber (o or f), so v<=n. Write q=number of small elements >p0, r=n-q, A0=p0-r. Disjointness gives q<=l_D, and p0 itself is not small. The inclusion p0+(D minus {p0})+delta in T^- implies

    h+M+1-delta<=2p0+l_D.                                 (1)

The other pair's inequality similarly gives h+M+delta<=2v. For r>=1 the small interval gives x<=v+A0. The ordered small elements s_i (indices 0..n-1) satisfy s_i<=A0+i for i<r and s_i<=x-v+h+i for all i. A chain of increasing index pairs from (0,1) to (i,j) gives i+j distinct restricted sums <=s_i+s_j+delta. If that sum is <=C, therefore i+j<=B.

For r>=2, the low index sums run from 1 to 2r-3; the index sums <=C-2A0-delta give colors <=C. Consequently

    2r<=x-M+2 OR h+M+1-delta<=2A0.                        (2)

For r,q>=1 mixed index sums run from r to r+n-2, and those <=v-delta-A0 give colors <=C, so

    r+n+M-1<=x OR v-A0+M+1-delta<=x OR v-delta-A0<r.      (3)

At least one pair is weak: M=0 and A0<=-1, or M=1 and delta=0,A0<=0, or M=1 and delta=1,A0<=-1. Indeed the two A0 values sum to <=a0+b0 since A0=chi(D)-n-(l_D-q). For a weak pair A0<M, 2A0<M-delta, 3A0+2delta-M<=-1, v>=0 and A0+delta<v, using h>=1 and h+M+delta<=2v.

If r=0, (1) with p0=A0 and l_D<=h+1 contradicts weakness. If q=0,r=1, then x<=v+A0<=1+A0<=M contradicts B>=0. If q=0,r=n>=2, (2) forces 2n<=x-M+2<=n+A0-M+2<=n+1. Finally if r,q>=1 the first two alternatives in (3) contradict x<=v+A0, v<=n and weakness. Thus r>=v-delta-A0+1; r=1 is impossible by A0+delta<v. For r>=2, (2) gives 2v-2delta-2A0+2<=2r<=x-M+2<=v+A0-M+2, hence v<=3A0+2delta-M<=-1. Contradiction.

This proves t<28(h+1).

## 6. Consequence for eventual equality

Use [Agent4's missing-double/triangle-removal construction](fixed-clique-count-agent4.md), exact blob be12540928dbf43b67cbf2006d4559c369c2a813, as in Agent40 Section 7. Let M0 count missing doubles across the three cliques. Distinct present doubles give |P minus 2(A union B union C)|<=M0-5. An original mixed clique gives >=t-1 odd colors, implying M0>=t+4. Otherwise the joint primitive 2+1 split gives |Q minus (A union B union C)|<=M0-5 and h<=M0-4. Our theorem gives t<28(h+1)<=28(M0-3). Thus M0>t/28 in either case. One clique D has missing-double set B of size >t/84.

The pinned triangle-removal construction has <=21t vertices and t|B| edge-disjoint triangles, with exactly those triangles, because B contains no nonconstant 3-term AP. Thus destroying triangles costs >t^2/84 edges, although the triangle count is <=t^2. The existing upper witness and any valid effective triangle-removal constant delta(epsilon) imply

    S(3K_t)=3t-4 for t>=max(17,ceil(1/delta(1/(84*441)))).

This is still not a practical numerical threshold. The nine scalar lemmas in [Lean kernel](../sims/NestedIndividualCutsAgent31.lean) check the key inequalities for the individualized cuts using Lean 4.36.0-rc2 (local PASS). They do not formalize the inverse theorems, structural inclusions or cofinite sum arguments. Independent mathematical reviews of the new result and its prior author-level dependencies remain pending.
