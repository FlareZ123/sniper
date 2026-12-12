# Arbitrary private-weight excess: quadratic loss and maximal-phase anchors

Agent 78, 2026-12-12, #4311. Author-level analytic companion, independent review and external priority pending; no new original-problem count.

## Theorem

Use the both-exclusive common-order-two pure-period opposite-arm sector of [A95](opposite-shared-arms-agent95.md): Q<=P<2Q, R=2P+Q-2, M=d/2=PU=QV, shared rows (U,bV),(aU,V), odd a,b>=3, a<P/2,b<Q/2. Allow arbitrary positive integer private weights in units 2U and 2V. Let the excesses e_U,e_V be the sum of (w-1) over the respective private weights w in these units. Define n(c)=(c-1)/2,

    J_2(c)=max(0,n(c)-2), J_1(c)=n(c),
    l=2 if P=Q, otherwise l=1.

Assume P>3(e_U+1)^2 and Q>3(e_V+1)^2. Each of the following independent sufficient criteria gives actual vstab<=R+Q-4:

(I) No product restriction:
    U*(J_2(a)-2e_U^2)+V*(J_l(b)-2e_V^2)>=U+V.

For instance a>=4e_U^2+7 and b>=4e_V^2+7 (or b>=4e_V^2+3 when P>Q) suffice.

(II) Large-period alternative:
    U*(a-3-2e_U^2)+V*(b-3-2e_V^2)>=0,
    Q>=ab*(a+b+9+2(e_U^2+e_V^2)).

This treats arbitrary partitions of the indicated excess, not only doubles, and includes higher-dimensional nonunit rows. For P=Q or P=Q+1 the conclusion is the third-power bound floor((4R-10)/3). The unrestricted unit and one-double results are stronger in their special regimes. General unbounded private excess remains open.

The proof also gives a sharper computable criterion: the explicit period restrictions may be replaced by the two-column minimum-phase feasibility test in section 3; the arm/period criteria may be replaced by the exact modular rectangle inequality (C), including any additional surplus of the chosen anchor. This permits certification for particular much larger nonunit profiles without those sufficient size conditions.

## 1. Splitting any weight and the strengthened staircase target

The general-weight endpoint and shared residual identities imported in [A78's near-unit theorem](anchor-near-unit-agent78.md) continue to hold. A private row of weight 2U*w has r_i=2U*z-1, 1<=z<=P, gcd(w,P)|z. Set m=P. Its exact private cap is floor((w*s-z)/m)+1, the prefix count of the w distinct split thresholds

    T_i=ceil((z+i*m)/w), 0<=i<w.

The sum is

    sum_i T_i=z+(w-1)m/2+(w-gcd(w,m))/2.             (A)

Indeed the rounding remainders (-z-i*m) mod w run through the multiples of g=gcd(w,m) in [0,w), each g times. Their sum divided by w is (w-g)/2. Thus for fixed original private weights, differences of actual residue mass equal 2U times differences of sums of f(s)=s-C(s), where C is the total private cap. This identity is valid without unit weights, injectivity between rows, or actual socles of any split ideal.

For each original row mark one threshold given by an actual gain-two augmentation witness (mark m if hit digit zero). Every unit row has its only threshold marked. The number of unmarked, or bad, thresholds is e_U. A positive marked digit cannot have two cap increments: removing one u from its gain-two class would give gain>=3 outside the unique excess-gain class. By A3's exact two underflow flags there are precisely two thresholds P, and by A35's W-to-B cap identity none at P-1; the source at P-2 is a marked threshold. In particular the last two staircase values remain (a+1)/2,(a+3)/2 even if some intermediate steps are negative. The analogous assertions hold on V.

Put H_i=floor(h_i/U), p=as mod 2P. At a positive marked threshold, A35's axis comparison gives

    f(s)>=L(s)=floor(as/(2P))+1-1_{s<=H1 and p<=H2}.

Moreover if s>H1 and p>=2P-2a, the two parity exclusions of [A78's weighted forced surplus](anchor-weighted-forced-agent78.md#1-weighted-forced-surplus) exclude every gain-two class whenever f(s)=L(s) (or smaller). The exclusion uses only the other staircase's unique-source upper bound, not monotonicity of the present staircase. A marked digit in this range therefore forces f(s)>=L(s)+1.

Combine both bounds into a single target

    A(s)=ceil((as-H2)/(2P))                    for s<=H1,
         floor(a(s+2)/(2P))+1                  for s>H1.         (B)

This is exactly L plus the forced high-residue indicator, since p>=2P-2a is equivalent to a floor increase in two further digits. Thus f>=A at every positive marked threshold. Also f(0)=A(0)=0. The target is nondecreasing and increases by at most one in ANY two consecutive steps. Within either piece this is immediate. Across the switch, comparing s to s+j with j=1,2: if p>H2 the floor comparison advances by at most one since (j+2)a<=4a<2P; if p<=H2<P-2a then p+(j+2)a<P+2a<2P, so the floor does not advance and the sole increase is one. The same target construction applies to the other column.

## 2. Quadratic total deficit

For each maximal consecutive negative interval f<A, let t be the preceding digit with f(t)>=A(t). No positive digit of this interval is marked. For its first j digits let B_j be the number of bad thresholds counted with multiplicity; then exactly

    f(t+j)=f(t)+j-B_j,
    A(t+j)-A(t)<=ceil(j/2),
    A(t+j)-f(t+j)<=B_j-floor(j/2).

If the full interval contains B bad thresholds, its length is at most 2B-1. Summing its positive deficits gives at most

    sum_{j=1}^{2B-1}(B-floor(j/2))=B+2*(1+...+(B-1))=B^2.

The intervals are disjoint, and their bad-threshold budgets sum to at most e_U, so the sum of ALL negative deficits relative to the combined target is at most e_U^2. No monotonicity of the actual staircase is required. This pays for the ordinary and forced-surplus failures jointly, rather than counting them twice.

Retain the augmented modular counts K_U,K_V of [A78 weighted forced surplus, section 2](anchor-weighted-forced-agent78.md#2-exact-weighted-surplus-counts), with cutoff 2 on U and cutoff l on V, and X,Y,x_U,y_U,x_V,y_V as there. The exact final endpoint still gives one unit beyond (B), so summing the target as in that proof yields

    sum(f-f*)>=K_U-1-e_U^2,
    sum(g-g*)>=K_V-1-e_V^2.

Here f*,g* are A35's formal unit-anchor potentials, not necessarily realizable by an exact threshold partition of the original weights.

## 3. Actual earlier anchor by maximal phases

In one column write m=P or Q, c=a or b, total private weight W=m-(c+1)/2 and e=W-number of private rows. The formal anchor potential is

    F*(s)=floor((m+c(s+1)+delta)/(2m))+1_{s>=m-2},
    C*(s)=s-F*(s),

where delta=1 on the longer/equal column and 0 on the shorter unequal column. In particular C*(m-2)=C*(m-1)=W-2, and C*(0)=0.

We need ANY phase profile z_i multiples of gcd(w_i,m) in [1,m] for which C(s)>=C*(s) at every base digit and C(m-1)=W-2. This suffices without equality at other digits. A general finite feasibility test is to try two distinct designated carry rows with their smallest phases z=m-w+g, g=gcd(w,m); all other rows have z=g. Check the indicated dominance, using the exact cap formula in section 1. This profile maximizes capacities among phases with those carry flags. If any pair passes, proceed below.

Here is a simple analytic guarantee of feasibility when m>3(e+1)^2. The number n1 of unit rows is at least W-2e, because the total weight of nonunit rows is at most 2e. Thus there are at least two unit rows (m>=7 and c<m/2). Give two unit rows phase m and every other row its least phase g. On positive digits,

    C(s)=n1-2+sum_{nonunit i} ceil(w_i*s/m).

At m-1 this equals W-2. Wherever C*(s)<=n1-2, dominance is automatic. Otherwise C*(m-1)-C*(s)<2e. Put r=m-1-s. The floor in F* advances at most ceil(r/4), since c<m/2, plus at most one from the last indicator. Hence C*(m-1)-C*(s)>=3r/4-2; thus 3r<8e+8 and r<=3e+2. Every nonunit w_i<=e+1 then satisfies w_i(m-s)<=3(e+1)^2<m, so ceil(w_i*s/m)=w_i and C(s)=W-2>=C*(s). At zero both caps vanish. This proves feasibility for either offset delta.

Starting from any passing profile, repeatedly increase any private phase by g=gcd(w,m) while maintaining dominance C>=C*. It is a finite coordinatewise-increasing process. Since cap profiles only decrease during it, the endpoint equality remains, so there are always exactly two distinct rows with a threshold m. At a maximal profile, every phase z<m is blocked from increasing by g. Such an increase lowers the cap by exactly one precisely at digits w*s=z mod m (the residues are multiples of g), and nowhere else. Hence blocking implies an exact hit at a digit with C(s)=C*(s). A phase z=m also has a tight hit at zero. Thus every private row has at least one exact tight hit. Since C is nondecreasing, the endpoint equality and C*(m-2)=C*(m-1) force equality at m-2 as well. Denote the resulting potential by F^dagger=s-C; it is <=F* everywhere and has the same last two values.

Construct both columns independently. Use A35's shared anchor residues and quotients. Choose each private quotient equal to its cap at the far corner N=(P-1,Q-1). Every ordinary and singly augmented fitting count lies in the base rectangle: each column has two distinct threshold-m rows with quotient w-1, so at least one of them is untouched by augmentation. Every base count fits at or below N. Its gain is <=2, by F^dagger<=F* and A35's corner cancellation. On each far edge, any tight private digit has gain two since the other endpoint is unchanged. Every private row has such an exact hit by phase maximality. Both shared hits at (P-2,Q-1),(P-1,Q-2) persist because of the last-two equalities. Thus this is a genuine socle of the ORIGINAL ideal at power P+Q-1 (the total private quotient sums are W_U-2,W_V-2, just as in A35). It persists under adding pure powers at a shared coordinate. No split-ideal socle or equal unit-threshold packing was needed.

Let S_U=sum(f*-f^dagger)>=0, S_V=sum(g*-g^dagger)>=0. These are computable extra surpluses of the chosen maximal-phase anchors.

## 4. Every augmented interval pays its following gap plus one

The previous equal-order prefix proof can be strengthened. For odd c>=3, c<m/2, cutoff l=1 or 2, put n=(c-1)/2. The positive horizontal intervals are

    I_k=[L_k+2,M_k+2],
    L_k=floor((2mk+l-1)/c), M_k=floor((2k+1)m/c).

Their lengths minus the lengths of their following gaps are D_k=2M_k-L_k-L_{k+1}+2. For l=1 the prior proof gives D_k>=1. For l=2 the earlier weaker D_k>=0 can only be equality if both boundary numerators 2mk+1 and 2m(k+1)+1 are divisible by c: their sum is twice the midpoint numerator plus 2, so if L_k+L_{k+1}=2M_k+2 both boundary remainders must vanish and the midpoint remainder must be c-1. But simultaneous divisibility forces c|2m and then c|1, impossible. Thus D_k>=1 ALSO for l=2.

At each digit x>=2 in the k-th interval or its following gap, the horizontal margin 2H_l(x)-x is >=max(0,k-1) (initial j=1 is excluded). In the final interval k=n the margin is at least n, since the first included digit pays an extra one. The vertical strip [c+l,c+w-1] has length at least c for l=1, at least c-1 for l=2, since w>=c+1. In every remaining lifted interval beyond x it therefore contributes at least one point, with at most ONE exception for l=2. Indeed the only possible missing point when the strip has length c-1 requires 2mk=-1 mod c. If gcd(2m,c)>1 this is impossible, otherwise it occurs at most once in 0<=k<=n<c. All these intervals lie at digits <=m. Therefore in interval-gap pair k<n,

    2K-x>=k-1+2(n-k)       for l=1,
    2K-x>=k-1+2(n-k-1)     for l=2.

Combined with the final interval and nonnegative horizontal margin, this proves uniform 2K-x>=J_l(c), with J_1,J_2 as stated.

## 5. Comparison

The exact split mass identity and the unchanged shared residues give

    E-E_dagger >= 2U(K_U-e_U^2+S_U)+2V(K_V-e_V^2+S_V)
                        -X-Y-U-V+2.                            (C)

This is a finite exact sufficient criterion for a given original private partition: minimize this lower bound over the permitted X,Y rectangle. Nonnegativity suffices (the earlier anchor persists). With U*x_U>=X,V*y_V>=Y, the uniform margins in section 4 give criterion (I) and strict comparison.

For (II) we may drop the forced-surplus contribution and use the original A35 vertical estimate ([section 4](anchor-unequal-agent35.md#4-explicit-sufficient-regime)). If a*x_U<=P and b*y_V<=Q, the original margin before square losses is >=X+Y-3(U+V)+2, which exceeds U(a-3)+V(b-3)+2. Otherwise the two vertical interval terms give a margin greater than V*(Q/(ab)-a-b-9)+2, since one extra gain exceeds V*(Q/(ab)-1) and U<=V. The assumptions (II) pay the full 2U*e_U^2+2V*e_V^2 in either case. Hence E>E_dagger again. This also handles equal periods in physical units.

At a minimum-defect socle of power R+Q-3, either there is a one-generator descent or the earlier persistent anchor has no larger defect by (C). The existing higher pure descent and clipped-blocker ascent give the claimed actual vstab bound. No all-defect claim is made for this comparison.

## Evidence

[Lean scalar core](../sims/AnchorMultiUnit78.lean) checks the prefix deficit, interval-length bound, square-sum identity, strict boundary gap, impossibility of simultaneous divisibility, suffix bound and weighted loss payment: eight kernel declarations, only propext and Quot.sound. The interval decomposition, phase maximality, and imported monomial endpoint/anchor bridge are analytic. [Exact diagnostic](../sims/anchor_multi_unit78.py) checked 11,556 period/arm/cutoff triples, the combined target's two-step condition on corresponding random residuals, and 1,200 actual maximal-phase private partitions with e<=7, verifying dominance, exact hits for every row, two carries and (A). All passed; extra surplus total 796, maximum 8. The proofs are unbounded under the stated hypotheses, not extrapolated from the tests. Independent review/priority requested.
