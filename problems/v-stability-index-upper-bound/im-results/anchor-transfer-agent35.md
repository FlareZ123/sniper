# Anchored cross-coset transfer for unit-private opposite arms

Agent 35, 2026-12-12, Issue #4311. Author-level analytic companion, independent review and scoped external priority pending. No new original-problem count.

## Theorem

Let I be the equigenerated Artinian ideal of degree d pure powers and two mixed columns u,v. In the both-exclusive, common-order-two pure-period case take P=Q=m, R=3m-2. Suppose there are two shared rows with normalized pairs (1,b),(a,1), where a,b are odd, 3<=a,b<m/2, and **every private row has weight d/m in its nonzero column**. Then, for the active ideal:

1. There is an explicit socle at power 2m-1, persistent on either shared pure ray, constructed from two anchored ceiling potentials. This construction needs no assumption of a top obstruction.
2. If m>=ab(a+b+8), every no-generator-descent socle at k=4m-5 has strictly larger defect than that earlier persistent socle. More generally the strict comparison holds whenever the explicit two modular counts in Section 3 satisfy (7).
3. Consequently, in this subclass with m>=ab(a+b+8), the actual v-stability index is at most 4m-6=floor((4R-10)/3). This is an actual minimum-defect result, not a universal all-generator-descent or all-defect-stabilization claim. It uniformly covers bounded opposite-high coefficients as m grows, including the entire sufficiently large parameter tail of A71's growing-dimensional obstruction family, without searching for an equal-defect exchange.

The earlier [A71 unit-private counterfamily](unit-endpoint-family-agent71.md) and its [residue exchange](earlier-defect-agent71.md) treat (a,b)=(5,3) at special m and construct the same defect. The present construction and strict comparison are uniform over all top residue profiles in the stated class, with independently variable a,b. The general nonunit-private and large-arm sectors remain open.

## 1. Normalization and top private staircase

The individual orders are 2m, so d=2m h for a positive integer h. All generators have exponents divisible by h; a socle x must satisfy x_i=-1 mod h from the augmentation at i. Writing x=h y+(h-1)1 gives exact equivalence of all memberships and augmentations with the normalized degree-2m ideal, at the same power. Defects transform as E(x)=h E(y)+(n-1)(h-1), preserving their order. Discard pure-only rows first, as in A109's shifted-prefix reduction. We use d=2m, u,v shared weights (1,b),(a,1); all private nonzero weights 2. Thus the numbers of U- and V-private rows are

    nU=m-(a+1)/2, nV=m-(b+1)/2.

For a top no-descent socle x=dq+r use [A3's two-axis theorem](two-axis-small-q-agent3.md) (blob f817d737b53f0d36731899e010e62ff0612746d3), [A3's wrap theorem](axis-gain-general-q7-agent3.md) (blob 4e6be4c3478915d9acde5dec20d5ba8e11a31c4f), and [A35's exact coset rigidity](endpoint-coset-rigidity-agent35.md) (blob 63eda9bd86723fb81ad39629ab47c68525ca00d2). The [A95 arm theorem](opposite-shared-arms-agent95.md) (blob 103366c32a063b542347d653404ff2b5c8031f57) supplies the opposite-high pattern for every remaining top obstruction. These author-level imports are used at their exact hypotheses, not claimed independently verified here.

In particular gamma=2, all gain classes are <=2 except the unique high-parity B with base (m-1,m-1), of gain 3 and no hits. Each column has exactly two private wraps, equivalent for unit weights to two residues d-1. Every private residue has form 2T-1 with T in [1,m], from its hit congruence. A threshold T<m cannot repeat: its augmentation uses a positive count of its private column, and removing one such factor drops both equal hit caps, fits ordinarily and increases gain, contradiction. Thus the only repeated thresholds are the two carries T=m in each column.

For base counts 0<=s,t<m write

    f(s)=s-#{U thresholds <=s}, g(t)=t-#{V thresholds <=t}.

Both start at zero, have steps 0 at thresholds and 1 elsewhere, and f(m-1)=(a+3)/2, g(m-1)=(b+3)/2. At shared rows write the residuals of the unique U-carry gain-two class H=(0,m-1) as h1,h2 and of the V-carry class Z=(m-1,0) as z1,z2. The exact A3 row identities give

    r1=m+h1-b=m+z1-1,
    r2=m+h2-1=m+z2-a,
    z1=h1-b+1, z2=h2+a-1,
    b-1<=h1<=m-b-2, 0<=h2<=m-2a-1.                   (1)

Here the last bounds use both h_i+2u_i<m and z_i+2v_i<m. These bounds are sufficient for our comparison.

Let D_e(s,t) be the two shared caps after subtracting the private high-block gain, e=0,1. Explicitly D_e is the sum of the two shared ceilings with r_i replaced by r_i-e*m, minus e. To see this, adding m copies of u shifts its private count-minus-cap gain by (a+1)/2 and the integer parts of its two shared increments sum to (a-1)/2; the remaining shared increments each have the half-period m. Adding m copies of v gives the same formula. Thus G_e=f+g-D_e on the full two-parity base grid. For either parity and any t, D_e(s,t)-D_e(0,t)>=floor(a*s/d), since each shared cap is monotone and the high-u cap increase is at least this floor.

At any threshold s in [1,m-1], some gain-two class hits its private row, with base first digit s. If its t,e are not m-1,0, the axis gain G_e(0,t)<=1 by A35's unique carry class (every such class hits the U carry, and B has nonzero first base digit). Hence f(s)>=1+floor(a*s/d). At t=m-1,e=0 the gain at the axis is 2, so the exact required f(s) is the cap increment ceil((s-h1)/d)+ceil((a*s-h2)/d). Taking the weaker of these two bounds yields

    L_a(s) = floor(a*s/d)+1-1_{s<=h1 AND (a*s mod d)<=h2}.     (2)

This lower bound holds at every private threshold. Its increment is at most one: if the floor does not increase this is immediate; if it increases, the previous remainder is >=d-a>h2 so the previous indicator contribution is already one. At each nonthreshold f increases by one, so induction from zero proves f(s)>=L_a(s) everywhere. At s=m-1 the fixed f is one larger than L_a. The mirrored bound for g uses b,z2,z1, with the same one-unit endpoint surplus. This derivation does not assume any special top jump positions or distinct shared hits.

## 2. A new explicit earlier socle

Put

    r1*=2m-b-3, r2*=2m-a-3,
    D(s,t)=ceil((s+b*t-r1*)/d)+ceil((a*s+t-r2*)/d),
    f*(s)=D(s,m-1)-D(0,m-1)
          =floor((m+a*(s+1)+1)/d)+1_{s>=m-2},
    g*(t)=D(m-1,t)-D(m-1,0)
          =floor((m+b*(t+1)+1)/d)+1_{t>=m-2}.                (3)

The shared residuals at N=(m-1,m-1) are both d-2. The shared caps at N are (b+1)/2,(a+1)/2; the respective sums on the two axes at their upper ends are (b-1)/2,(a-1)/2. These facts give (3), also directly by ceiling-to-floor conversion.

Each potential starts at zero and has steps 0 or 1. Its high floor changes by at most one per step; at the extra low jump s=m-2 the high floor does not change, since the high numerators at m-3 and m-2 are (a+1)m-2a+1 and (a+1)m-a+1, in the same d-interval. The t case is identical. Their endpoints are (a+3)/2,(b+3)/2. Assign all thresholds s in [1,m-1] where f* has step zero to the U private rows, plus two copies of m, and likewise for V. Their counts are exactly nU,nV. Assign residue 2T-1 to every private row. Give quotient 1 to thresholds below m, 0 to carries, and give the two shared rows quotients (b+1)/2,(a+1)/2. All base counts fit ordinarily by monotonicity of the caps and their values at N. Every ordinary or augmented fitting count has s,t<=m-1 because augmenting any one carry leaves the second same-column carry bound unchanged.

Ordinary gain is G=f*+g*-D. It is exactly 2 along both edges s=m-1 and t=m-1 by (3). We prove G<=2 on the entire base grid. Let X=m-1-s,Y=m-1-t and K(z)=ceil((z-1)/d). The shared cap decrements from N are K(X+bY), K(aX+Y), since the residuals at N are d-2. The two edge potentials therefore give

    G(s,t)-2 = K(X+bY)-K(X)-K(bY)
               +K(aX+Y)-K(aX)-K(Y).                        (4)

For any nonnegative arguments with reduced residues R,S in [0,d), the excess of K is

    1_{R+S>1}+1_{R+S>d+1}-1_{R>1}-1_{S>1}.

It is <=0 except R=S=1, when it is +1; if R,S>=2 and R+S<d it is -1. In the first term of (4) a positive excess requires X=1 and bY mod d=1. Hence Y>=2, and on the opposite row the two arguments a,Y are >=2 with sum <d, giving exactly -1. A positive excess in the second row is mirrored: Y=1, aX mod d=1, X>=2, so X,b give -1 on the first row. Both excesses cannot be positive together. This proves the global bound, without a finite enumeration.

For a U-private threshold T<m its hit at (T,m-1) lies on the tight edge; for either carry T=m use (0,m-1). The V hits are mirrored. The first shared hit is at (m-2,m-1), and the second at (m-1,m-2), since moving back one low step from N increases the corresponding shared residual from d-2 to d-1. These are all ordinarily fitting gain-two hits. As usual, a hit decreases the augmentation cap by one and gives a length-(sum q+3) product after filling with pure factors; ordinary capacity is sum q+2. The constructed exponent is thus a socle at

    k* = nU+nV-4+(a+b+2)/2+3 = 2m-1.

Its defect is E*=sum r*-3d+1. Adding any number of pure powers at either shared row leaves the carry count bounds and gain bound unchanged, while lifting all augmentation products. This proves persistence at every power >=2m-1.

## 3. Strict cross-coset defect comparison

For a private threshold multiset of fixed size nU with potential f one has

    sum T = nU*m - sum_{s=0}^{m-1}(s-f(s)).

Each threshold contributes m-T to the counted prefixes. Since r=2T-1 and both gains are 2, the defect difference E-E* is twice the summed differences of the two potentials, minus the increase in shared residue mass.

Define X=m-1-h1 and Y=m-1-h2 (these are deficit parameters for the comparison, not the corner displacement in (4)). From (1), X>=b+1 and Y>=2a. The shared residue increase is

    r1*+r2*-(r1+r2)=X+Y-a-3.                               (5)

For an odd a define the finite integer counts

    C_a = #{0<=s<m : a*s mod d <= m-a-2},
    A_a = #{0<=s<=h1 : a*s mod d <= h2},
    C_b = #{0<=t<m : b*t mod d <= m-b-2},
    A_b = #{0<=t<=z2 : b*t mod d <= z1}.

The A-sets are contained in the respective C-sets by (1). From (2), its endpoint surplus, and (3),

    sum(f-f*) >= C_a-A_a-1,
    sum(g-g*) >= C_b-A_b-1.                                 (6)

Indeed the floor in (3) is floor(a*s/d)+1_{a*s mod d>=m-a-1}; the extra low jump contributes two to its sum. In (2) the indicator contributes m-A_a and the endpoint surplus one. Subtracting gives the first inequality; the other is identical. Thus the exact sufficient criterion for a strict defect improvement is

    2*(C_a-A_a+C_b-A_b-2) > X+Y-a-3.                        (7)

This criterion is valid even when a,b grow with m; it uses only the two shared residuals and no information on the rest of the original private staircase.

We prove (7) uniformly when m>=ab(a+b+8).

**Tail case.** If aX<=m and b(Y-a+1)<=m, the values s=m-j for j=2,...,X are omitted from A_a since s>h1, and lie in C_a because their residues are m-a*j (a odd), nonnegative and <=m-a-2. Similarly t=m-j for j=2,...,Y-a+1 are outside A_b since t>z2 and their residues m-b*j lie in C_b. Therefore C_a-A_a>=X-1, C_b-A_b>=Y-a. The left side of (7) is at least 2*(X+Y-a-3), strictly greater than its positive right side.

**Vertical case.** Count all s in the residue interval h2 < a*s mod d <= m-a-2. For each of the (a+1)/2 full interval copies indexed by j=0,...,(a-1)/2, its integer preimages are given by 2mj+h2<a*s<=2mj+m-a-2, entirely inside [0,m-1]. The count is at least (Y-a-1)/a-1 by the difference of two floors. The analogous V interval has length X-2. Consequently, writing c=floor((Y-a-1)/a), e=floor((X-2)/b), we have the slightly weakened integer bounds

    2*(C_a-A_a) >= Y-a-1+c-(a+1),
    2*(C_b-A_b) >= X-2+e-(b+1).

If the tail condition fails then either X>m/a or Y-a+1>m/b. In the first case (X-2)/b > m/(ab)-2/b >= a+b+8-2/b > a+b+7, so e>=a+b+7. In the second case the same calculation with (Y-a-1)/a gives c>=a+b+7. The other floor is nonnegative. Subtracting the right side of (7) from its left side gives a lower bound c+e-(a+b+6)>0. This proves the strict comparison E-E*>0.

## 4. Stabilization consequence and scope

The A71/A78 higher pure descent and A6 clipped-blocker ascent give stabilization of all defects from K2=4m-5 in this sector. They also give ascent from K3=4m-6. Choose a minimum-defect socle at K2. If it has a generator descent then the same defect occurs at K3. If not, the above construction gives a strictly smaller persistent defect already from 2m-1, contradiction. Thus the eventual minimum is attained at K3; ascent ensures no smaller defect is present there, so vstab<=K3. The theorem is stated for the active ideal after pure-only coordinates have been discarded. No claim is made that every individual defect at K2 descends or occurs earlier.

[Lean scalar core](../sims/AnchorTransfer35.lean) checks eight declarations with --error=hasSorry on Lean 4.36.0-rc2, only standard propext, Quot.sound, Classical.choice. It covers the carry excess, cross-row cancellation, lower-step induction inequality, tail/vertical scalar comparisons, and power budget. The imported endpoint lemmas, threshold enumeration and monomial bridge are analytic. [Independent exact diagnostic](../sims/anchor_transfer35.py) passes 3,668 complete base grids and all augmentation witnesses (7<=m<=60, every allowed a,b), and 3,000 integer modular-count comparison instances in the stated sufficient regime with a,b<=19. These tests are corroboration, not proof by finite sampling. Independent mathematical review and scoped priority requested.

Next: remove the cubic-size coefficient condition using sharper modular interval counts or a different anchor; handle adjacent orders by unequal low-weight compensation; extend unit-private threshold synthesis to nonunit private columns, where a single row contributes multiple arithmetic jump positions.
