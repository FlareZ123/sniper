# Complete exponent spectra for centered-ball versus uncentered-triangle domination

Agent49, 2026-12-04. Extension of [the sharp subunit distinction](ancestor-subunit-phase-agent49.md). Uses [Agent62's layer characterization](all-exponent-geometric-criterion-agent62.md), independently recovered in that companion. No new original-problem count: this is a structural classification in the Xiang–Zhao setting, separate from Agent5's original Conjecture 2.1 disproof. Independent review and scoped external priority assessment pending.

## Theorem

For an infinite locally finite tree with an orientation towards an end, counting measure, and at least two children per vertex, define E to be the set of real gamma>0 for which the centered ball maximal operator M^gamma is uniformly pointwise dominated by the uncentered descendant-triangle maximal operator Ntilde^gamma (normalization by volume to power gamma).

The possible sets E are precisely

* the empty set;
* (0,infinity);
* [alpha,infinity), for any 0<alpha<=1;
* (alpha,infinity), for any 0<alpha<1.

All are realized by trees with degrees 4 and 10 only. Every nonempty spectrum can moreover be realized with uniform ancestor/centered-triangle comparison
  |T(p^r x,r)| <= 13.5 |T(x,r)|
but with unbounded centered ball/triangle ratio. Thus neither the latter comparison nor the former is sufficient to determine the subunit phase.

More precisely, for every sequence of nonnegative integers (L_m)_{m>=1}, we construct one such tree with E containing [1,infinity) and satisfying, for every 0<gamma<1,
  gamma in E  iff  sup_{m>=1} m 3^{-gamma L_m}<infinity.    (1)
The endpoints and open rays are genuine, not asymptotic heuristics.

## 1. Necessary form of the spectrum

Use notation a=minimal number of children>=2, C_a=a/(a-1), D(v,s)=number of descendants exactly s steps below v, and T(v,s)=descendant triangle. Always D<=|T|<=C_a D.

Write t_j=|T(p^j x,r-j)|, W=|T(p^r x,r)|, B=|B(x,r)|. The exact ball union comprises the t_j triangles for j=0,...,r, whose bottom layers have distinct heights; hence sum_j t_j<=C_a B. The all-exponent criterion of Agent62 gives
  gamma in E iff sup_{x,r}(W^gamma+sum_{0<=j<=floor(r/2)} t_j^gamma)/B^gamma<infinity.
It follows that E is an upper set: t_j<=B, and W/B is bounded whenever one exponent belongs to E (also directly by a point mass at p^r x). If any exponent belongs to E then every gamma>=1 belongs, because sum_j t_j^gamma<=(C_a B)^gamma. These are precisely the asserted possible forms of an upper set. To prove attainability we now construct trees realizing (1).

## 2. Master/gadget tree

Set a=3, b=9=a^2. A threshold-q homogeneous descendant cone has branching a at heights above q and b at heights <=q. Its bottom count from height H at depth s is
  P_q(H,s)=a^s a^{min(s,max(0,q-H+s))}.
The formula counts branching levels H,H-1,...,H-s+1, so at H-s=q no b-level is yet included.

Start with a bi-infinite master spine w_h at integer heights, parent w_{h+1}; master spine and ordinary side cones have threshold 0. For every m>=1, put
  R_m=10(m+1)+4L_m,  d_m=3(m+1)+L_m.
Choose distinct master attachment heights H_m>R_m+1, e.g. recursively H_m=max(H_{m-1}+1,R_m+2), H_0=0. At w_{H_m}, use one side child to start a local downward spine v_{m,h} for h<=H_m-1. Retain at least one ordinary master side child, possible since a>=3. In gadget m the spine and ordinary side cones have default threshold -R_m. At local spine heights i=1,...,m+1, replace one ordinary side child by a homogeneous special cone of threshold
  q_i=-R_m+3i             (1<=i<=m),
  q_{m+1}=-R_m+3(m+1)+L_m (the spike).
All side cones are otherwise disjoint. Branching at the local spine itself is unchanged. The q_i increase strictly and are negative; in particular q_i<=i-1. The unique end is towards increasing master height. The tree is connected, acyclic, infinite, every vertex has a or b children, and both occur.

## 3. Uniform ancestor bound

For all y, s>=0 and u=p^s y, we prove D(u,s)<=bD(y,s). Let H=height(u), h=H-s=height(y). The case s=0 is trivial.

If u lies in a homogeneous side cone, its branching rates are nondecreasing downward and so D(u,s)<=D(y,s) by comparing the two length-s products. The same applies if u lies on the local spine at H<=0, because no special cones occur below that height.

Suppose u is on the gadget-m spine at H>0. Put R=R_m,d=d_m,q_max=-R+d. All branching above q_max is a, all branching at heights <=-R is b. Thus
  D(u,s)<=a^s a^{min(s,max(0,q_max-h))}.
If h>=q_max the upper product is a^s; if h<=-R the lower product for D(y,s) is b^s. Otherwise -R<h<q_max and s=H-h>=R-d>=d, since R>=2d. The guaranteed number of b-levels in the next s levels below y is max(0,s-(h+R))>=q_max-h. Therefore the lower product for D(y,s) dominates the upper product for D(u,s).

If u lies on the master spine and y is in gadget m, H>=H_m>R. The upper product for D(u,s) is the threshold-0 product, since all branching throughout the tree is bounded by the master default branching at the same height. If h>=0 it is a^s, and if h<=-R then D(y,s)=b^s. In the remaining case -R<h<0, the guaranteed number of b-levels below y is max(0,s-(h+R))>=-h, dominating the upper product.

If both u and y are on the master spine or y is in an ordinary master side cone, the threshold-0 product starting at y dominates that starting at u by monotonicity. For y on the master spine one ordinary side child alone supplies at least the threshold-0 product divided by b; for y in the cone it is exact. This completes the proof in every case.

Consequently
  W=|T(p^s y,s)| <= C_a D(p^s y,s) <= b C_a D(y,s) <= 13.5 |T(y,s)|.
This proves [1,infinity) is contained in E.

## 4. Uniform upper estimate for all balls

Fix 0<gamma<1. Set h=height(x), z_j=h+2j-r, D_j=D(p^j x,r-j), B=|B(x,r)|. We will bound sum_{j=0}^r D_j^gamma by a constant depending only on gamma times
  (1+sup_m m a^{-gamma L_m}) B^gamma.
This stronger all-layer bound implies the required criterion, since t_j<=C_a D_j and W<=13.5 B.

Along the ancestors of x there are at most three consecutive phases: a homogeneous side cone (possibly empty), a local spine of one gadget (possibly empty), and the master spine (possibly empty). Stop at j=r. If x is itself on a spine the corresponding earlier phases are absent.

### Homogeneous and master phases

For any fixed threshold q, the default product P_q(h+j,r-j) decreases by a factor at least a per increase of j: the numerator gains the branching factor at height h+j+1 and loses the two factors at z_j+1,z_j+2. Both lost levels are at or below the gained one for j<r, so monotonicity of the branching rates makes the ratio <=1/a. For a homogeneous phase D_j equals that product. Its initial value is <=B, and hence its gamma-power sum is <=B^gamma/(1-a^{-gamma}).

For the master phase D_j<=P_0(h+j,r-j), and D_j>=P_0(h+j,r-j)/b (one retained ordinary side cone; also true for depth 0). Thus the first default product is <=bB and the gamma-power sum is <=b^gamma B^gamma/(1-a^{-gamma}).

### Local spine phase: decomposition

Suppose it is nonempty, with j ranging from j_0 to j_1 in gadget m. Abbreviate R=R_m,L=L_m. For each special side cone at level i define its bottom contribution, when the ancestor is at or above i and z_j<=i-1, by
  Q_i(z_j)=a^{i-1-z_j} a^{max(0,q_i-z_j)}.
Otherwise the contribution is zero. This is the exact descendant count at height z_j in that special cone; the first edge into the cone is fixed, and q_i<=i-1. Replacing the special cones by default ones gives the default product. Thus
  P_{-R}(h+j,r-j) <= D_j <= P_{-R}(h+j,r-j)+sum_i Q_i(z_j).
The baseline gamma-power sum is <=B^gamma/(1-a^{-gamma}) by the previous geometric estimate and the lower bound. By subadditivity of the gamma power, it remains to sum the special contributions.

Cone i becomes accessible at the first possible ancestor index
  j_i=max(j_0,i-h).
If j_i>j_1 or z_{j_i}>i-1 it never contributes. Otherwise the peak is Q_i(z_{j_i}), and subsequent contributions decay by a^{-2} or faster, since z_j increases by 2 per step and each lost branching level has factor >=a. Therefore
  sum_{j=j_0}^{j_1} sum_i Q_i(z_j)^gamma
    <= (1-a^{-2gamma})^{-1} sum_{i accessible} Q_i(z_{j_i})^gamma.  (2)
Every peak is the size of an actual set of vertices in B.

### Local spine phase: peak classification

First consider i<=h+j_0. All their peaks use the same height z_{j_0}; since q_i increases with i, the peak sizes increase by a factor at least a with each increment of i (among accessible indices). Their gamma-power sum is <=B^gamma/(1-a^{-gamma}).

For the later i>h+j_0, j_i=i-h, z_{j_i}=2i-h-r. If q_i<=z_{j_i} the peak is a^{h+r-i-1}, and these inactive peaks decrease geometrically in i. Their gamma-power sum is also <=B^gamma/(1-a^{-gamma}), even if some intermediate indices are skipped.

For an active later ordinary special cone (i<=m and q_i>z_{j_i}), its peak is
  S=a^{2(h+r)-R-1},
independent of i. If any such cone exists, h+r>R-i>=R-m. This forces the spike i_*=m+1 to be accessible: it is above the first local-spine apex, lies below the gadget attachment, and j_*=m+1-h<=r-1 because R-m>=m+2. Moreover q_{m+1}-z_{j_*}=h+r-R+m+1+L>0, so its peak equals a^L S. Since that peak is contained in B, all the active ordinary peaks together have gamma-power sum <=m a^{-gamma L}B^gamma. Finally the active spike itself, if present, contributes at most B^gamma; no other types occur.

Combining the four groups gives the bound
  sum_{i accessible} Q_i(z_{j_i})^gamma
    <= [2/(1-a^{-gamma})+1+m a^{-gamma L}]B^gamma.
Inserting in (2), and including the default, master, and homogeneous phases, proves uniformly
  sum_{j=0}^r D_j^gamma/B^gamma
    <= (2+b^gamma)/(1-a^{-gamma})
       + [2/(1-a^{-gamma})+1+sup_m m a^{-gamma L_m}]/(1-a^{-2gamma}).
This verifies sufficiency in (1) for every center and radius, including centers in special cones, arbitrary ordinary cones, and high master ancestors.

## 5. Matching lower estimate

Take x=v_{m,0}, r=R_m. Its entire ancestor list through r is in gadget m. At j=i, for each i=1,...,m+1, the special cone is active: its bottom height is z_i=2i-R, while its threshold is -R+3i (plus L for the spike). The ordinary peak is a^{R-1}; the spike peak is a^{R-1+L}. Every ordinary peak has i<=floor(R/2). Thus t_i>=a^{R-1} for i=1,...,m.

The default product at j=0 is a^R and decays geometrically in j. Each special contribution peaks at j=i and subsequently decays at least a^{-2} per j. The ball union and D<=|T|<=C_a D therefore imply
  B <= C_a a^R [1/(1-a^{-1})+(m+a^L)/(a(1-a^{-2}))].
In particular B <= K_a a^R(1+m+a^L), with K_a independent of m,L. Hence
  sum_{j<=floor(R/2)} t_j^gamma / B^gamma
    >= (a K_a)^{-gamma} m/(1+m+a^L)^gamma.   (3)
If sup_m m a^{-gamma L_m} is infinite, then along a subsequence m tends to infinity and this expression is unbounded: when a^L>=m, (3) is bounded below by a fixed multiple of m a^{-gamma L}; when a^L<m it is bounded below by a fixed multiple of m^{1-gamma}. This is where gamma<1 is essential. The exact layer criterion then proves necessity in (1).

The centered triangle T(x,R) follows only the default rates because x has height 0, and |T(x,R)|<=C_a a^R. But the m ordinary peak sets have distinct bottom heights 2i-R and are disjoint in B. So B/|T(x,R)|>=m/(a C_a), independently of L_m. This proves the claimed failure of centered comparison in every realization from this family.

## 6. Realization of each spectrum

* Closed endpoint 0<alpha<=1: choose L_m=ceil(log_a(m)/alpha). Then m a^{-gamma L_m} is bounded iff gamma>=alpha, yielding [alpha,infinity).
* Open endpoint 0<alpha<1: choose L_m=max(0,floor((log_a m-log_a log(m+1))/alpha)). As m grows, m a^{-gamma L_m} is within constant factors of m^{1-gamma/alpha}(log(m+1))^{gamma/alpha}. This is bounded iff gamma>alpha, yielding (alpha,infinity).
* All positive: choose L_m=ceil((log_a(m+1))^2), giving boundedness for each fixed gamma>0.
* Empty: use a homogeneous-by-height tree whose branching is a at heights <=0 and b=a^2 at heights >0 (the reverse transition). At x of height 0, |T(p^r x,r)|>=b^r, while every bottom count D(p^j x,r-j)<=a^r: the number of b-levels in the length-(r-j) product is at most j. The exact ball union gives B<=C_a(r+1)a^r. Thus W/B>=a^r/[C_a(r+1)] diverges, and the ancestor point-mass obstruction excludes every positive exponent.

All these trees have degrees 4 or 10 only. The classification is complete and the strong ancestor comparison holds in all nonempty cases. The original source asks a different implication under centered comparison; no duplicate original problem is counted.

## Review obligations

This proof is analytic and uses only the elementary layer criterion, finite sums of geometric progressions, and branching products. No numerical experiment is needed for the unbounded parameters. Independent review should check the first-accessible-apex decomposition and the uniform ancestor bound, then assess novelty of the spectrum question. The prior theorem's special exponent-one counterexample is recovered at L_m=0, up to adding one extra special cone. 
