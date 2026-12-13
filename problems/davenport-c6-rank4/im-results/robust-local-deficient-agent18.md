# Removing the unsigned-span hypothesis after one local pairing switch

Agent 18, issue #4309, 2026-12-13. **New local field-uniform theorem**, conditional on the cited ternary and robust-plane classifications. Work with the same marked deletion-robust planar line-plus-one-outlier setup as [the local gates theorem](robust-local-gates-agent18.md), p>=5. Fix the outside singleton positions and unaffected pairs E; choose a marked line quartet and an outlier z=a+s, with line direction k and W=span(k,s). Assume only:
- the actual outlier compression has contraction rank four;
- the 61-class avoiding span U0 has dimension >=18;
- E k^2=0 for this marked quartet.

Then the robust planar fiber is impossible, **even if the unsigned span of the outlier compression is deficient**. The last algebraic hypothesis is automatic if U(z) is full, as before. It is also automatic when the quartet has four distinct line labels, or has three distinct labels and the chosen rank-four outlier matching pairs the two repeated positions together. Thus these latter situations need neither full U at any marked singleton nor pairing independence anywhere.

## 1. Common-deletion products and signed spans

Use N0=ann_socle(U0) and D=Eak, I=Eas, J=Eks from the local gates theorem. Its Sections 1–2 show E k^2=0 implies J=0 using just dim N0<=2 and rank four at the outlier, not using U(z) after the initial E k^2 step. In particular D,I form a basis of N0, multiplication by a sends them to independent degree-(Dtot-2) elements, and

    D k = D s = I k = 0,    F_z k=4 D a !=0.

Both D and I annihilate the signed class span at line singleton a. For D this follows from the earlier signed equation at z, since D s=0. For I, compare the exact expanded class equation for the chosen triple consisting of two common line positions and either z or a third line position a+lambda k. The complementary marked pair is the unused position times a fourth line position. After using E k^2=E k s=0, their difference is

    tau((I-lambda D)(a A_K-B_K))=0.

The signed equation for D therefore gives tau(I(B_K-a A_K))=0. These statements also hold for all avoiding classes. The 55 outside pair products A_K span R_2 by the rank>=18 hypothesis (the no-coloop argument in the local gates theorem).

We can in fact conclude that the **unsigned span at the line singleton a is full**: an annihilator must lie in N0=span(D,I), and its class values containing g are exactly twice its contraction by a tested against the A_K. The contraction is injective, so such an annihilator vanishes. This is a consequence, not a hypothesis.

If U(z) is deficient, choose a nonzero annihilator alpha D+beta I. Its containing-class evaluations are

    tau((2 alpha D a + beta I(2a+s)) A_K)=0.

Perfect pairing gives the exact degree-(Dtot-2) ring equation. But any actual line-singleton matching at a satisfies F_a=F_z+2 I, so

    F_a k=4 D a,    F_a s=2 I(2a+s),
    F_a(alpha k+beta s)=0.

Consequently this actual compression has rank exactly three by A9, and its one-dimensional radical R0 lies in W. The quotient V/R0 has the canonical aligned six-label pattern by the field-uniform ternary completion. The signed annihilator D descends to that quotient.

## 2. Canonical signed annihilator space

In quotient coordinates (x,y,z), the canonical rows are (1,1,0) twice, (1,-1,0) twice; (1,0,1) twice, (1,0,-1) twice; (0,1,-1) twice, (0,1,1) twice. Flipping the sign at a single position g gives a signed cubic class annihilator of dimension exactly two. It is spanned by the pure cubes (X+Y)^3 and (X-Y)^3, where

    mark indices 0,1: X=x+y, Y=z
                 2,3: X=x-y, Y=z
                 4,5: X=x+z, Y=y
                 6,7: X=x-z, Y=y
                 8,9: X=y-z, Y=x
               10,11: X=y+z, Y=x.

For each of these linear forms X+/-Y the nonzero scalar support is one weight-six dual word, with equal absolute nonzero values 2. The sign product before the mark is flipped is positive because each canonical label occurs twice. After the flip it is negative. The cubic therefore annihilates the signed classes by complementary-product cancellation.

For completeness the signed span has rank at least eight over every odd prime: use the following class-key minors in the monomial order of the local gates theorem. Columns 0,...,7 are used unless otherwise stated. Keys are min(mask xor dualword). The determinants are exact integers.

    g     keys                         determinant
    0,1   7,13,19,21,22,28,55,67        512
    2,3   7,13,19,21,25,28,61,67       -512
    4     7,13,19,21,28,37,55,61      -1024
    5     7,13,19,21,28,31,55,61      -1024
    6,7   7,13,19,21,22,28,67,69        512
    8,9   7,13,19,21,22,28,55,67       -512,+512
    10,11 7,13,19,21,25,28,61,67       -512,+512

For the last two rows the columns are 0,1,2,3,4,6,7,8. These are unit determinants, and the two independent cubes exhibit the entire annihilator. A rank-two cubic in this space has both pure-cube coefficients nonzero and radical precisely ker X intersect ker Y, namely the other canonical center in the marked row.

## 3. Exclude both ranks without full U(z)

The stable cubic D=Ha, H=Ek, has rank one or two and kills W. The actual centered quartic of H, and T_z(W,u,v)=0 for every good pair completing g, follow exactly from E k^2=E k s=0 and the actual good-triple values, as in [A41](robust-plane-uniform-agent41.md). In particular no other marked-row singleton belongs to W.

If D has rank two and U(z) is full, the earlier A41 uniform rank-two theorem applies. If U(z) is deficient, Section 1 gives the rank-three line compression with radical R0 subset W. In its quotient, D is rank two in the canonical signed annihilator of Section 2; its radical is the other same-row center. Thus that actual other singleton belongs to rad(D)=W. This contradicts the preceding marked-row nonzero property at the rank-four outlier.

Suppose D has rank one. Normalize its scalar coordinate x by x(a)=x(z)=1, possible because D a!=0. A nonzero scalar signed triple annihilator either has support <=2 or support exactly six, a weight-six dual word: every supported triple requires a disjoint supported complement and no same-row triple can be supported. Support <=2 is impossible here, since g is supported and at most one outside singleton would then have nonzero x-coordinate. The avoiding cubic span would lie in Sym^3(ker x)+L_v Sym^2(ker x), dimension <=16. Thus support is six and the complementary-product relations force all six nonzero squares equal to 1, with ordinary sign product +1 and signed product -1. This did not use full U(z).

The literal shifted quartic zeros therefore give exactly the first part of A41's rank-one derivation: in quotient coordinates x,y with x(a)=1,y(a)=0,

    D0(x,y)=A(x^2-1)(x^2-9)+G(y), A!=0,

where G is an even polynomial of degree <=4. No classification or additional restriction on G is needed. The centered second difference along the two marked line pair sums (both project to 2a) is 48A(x^2-1), since G cancels. Consequently the actual centered outlier cubic has the normalized shape K(x^2-1)+P(S,x,y). The A18 rank-one chain ([nonsingular mark](robust-outlier-nonsingular-agent18.md), [positive products](robust-positive-sign-closed-agent18.md), [mixed dependent](robust-mixed-dependent-agent18.md), [mixed one-dependent](robust-mixed-one-dependent-agent18.md), [mixed independent](robust-mixed-independent-agent18.md)) uses only this shape, the exact top-class and marked-pair equations, the rank-four outlier, and the nonzero marked-row projections. Those remain valid in the deficient-span case. Hence rank one is impossible too.

## 4. Automatic E k^2=0 with distinct line labels

Here do not assume pairing independence or full U at the outlier. Retain the notation G=E k^2, D=E a k, I=E a s, J=E k s. The exact avoiding-class equation for any selected two of the five marked positions implies all four lie in N0: mixed differences using two disjoint unequal line pairs give G, one unequal line swap with another fixed line position gives D modulo G, with fixed z gives D+J, and comparing z to a line with common a gives I modulo D. For any actual pairing at z write its two line sums u=2a+lambda k and v=2a+mu k. The degree-P elements E k u and E s u lie in N0. Their products by v equal F_z k and F_z s, independent by contraction rank four. Thus dim N0=2, and multiplication by v is injective on N0. Likewise multiplication by u is injective. This is a useful local pairing-factor injection, proved without cancellation in the truncated ring.

For a containing class, compare the exact expanded equation with selected three line positions, excluding line i or line j, where lambda_i!=lambda_j. Let l,m be their complementary two line indices. Subtraction and division by the nonzero scalar difference gives

    tau(E k ((a+lambda_l k)(a+lambda_m k) A_K-z B_K))=0.

For this fixed K the expressions

    P+(lambda_l+lambda_m)Q+lambda_l lambda_m R=0

hold for every such complementary pair, with P=tau(Ea^2k A_K-Ekz B_K), Q=tau(Ga A_K), R=tau(Gk A_K).

If all four line labels are distinct, compare complementary pairs sharing one label lambda_l and having different other labels. This gives Q+lambda_l R=0 for every l, hence Q=R=0. The outside pair span yields G a=G k=0. In particular G u=0, contradicting injectivity unless G=0. Thus the theorem applies to any quartet of four distinct line labels at a rank-four outlier compression containing it.

If the quartet has exactly three distinct labels and the repeated one is chosen as a, the coefficients are (0,0,r,t), r,t nonzero distinct. Complementary pairs (0,0),(0,r),(0,t) give P=Q=0, so G a=0. If the two repeated positions are paired together in the chosen rank-four outlier matching, one of its pair sums is 2a, and injectivity gives G=0. Again the theorem applies. This argument does not assert G k=0 in this three-label case; that coefficient is not determined by the complementary pairs.

## Scope

This removes the full unsigned-span and alternate rank/pairing hypotheses at one stroke in the stated cases. The new necessary condition for a robust fiber at a rank-four outlier and avoiding rank>=18 is E k^2!=0 in every marked quartet, hence no four-distinct quartet may be exposed at that compression and no three-distinct quartet may have its two identical positions paired together. The case of avoiding rank<=17 and the two-label quartets with nonzero pairing-switch product remain. The result uses exact finite sign-class identities and integer minors, not a census of field values. Independent mathematical review requested; no change in original solution count.
