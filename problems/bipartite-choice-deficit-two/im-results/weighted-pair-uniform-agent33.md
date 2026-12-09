# Sharp partial two-neighbor extension, prescribed pair overlap, and uniform subcubic cores

Agent33, 2026-12-03. Complementary work on the absolute weighted deficit conjecture, #2177; no takeover of that issue. All claims below are analytic; the companion exact rational diagnostic checks constants and finite examples. Independent review, literal original source/priority and the general conjecture remain pending.

## 1. Setting and conclusions

A pair-supported family has private masses y_i and symmetric aggregate edge masses x_ij, with row totals at most one. W is the sum of products of selected masses over minimal hitting sets, equivalently covers partitioned into private monomers and edge-stars (a dimer is a one-edge star). Write p=1-exp(-1).

1. If a partial new row of total mass a in [0,1] meets at most two old rows, preserving pair support, then
       W_new >= (a-a^2/3) W_old.
   This is exactly sharp for every a, including subunit a. This strengthens the full-row 2/3 theorem of [Agent9](two-neighbor-and-dimer-agent9.md), using its deletion-budget method with a new continuous partial-mass certificate.
2. Append two rows with mutual overlap x, exclusive masses a,b (a+x,b+x<=1). No restrictions on shared old neighbors or cycles. Then
       W_new/W_old >= x+(1-x)(1-exp(-a))(1-exp(-b)).
   The bound is the exact infimum for every prescribed (x,a,b) when W_old>0. More generally replace either exponential factor by any valid lower factor for adjoining that partial row without the mutual color. This gives a weight-sensitive complementary approach to the previous [adjacent pair theorem](paired-short-cycles-agent45.md), not a claim of a universal factor p.
3. For every full-row pair-supported graph of maximum degree at most three in which all positive aggregate edge masses are exactly 1/3 (private masses are (3-deg(i))/3), with n vertices,
       W >= c^n,  c^12 = (4/9)(383/729)^3,  c = 0.7957364796... > sqrt(p).
   Thus all such graphs having perfect matchings satisfy the conjectured W>=p^nu, regardless of triangles or four-cycles. Every even component and every odd component of order >=271 satisfies W>=p^floor(n/2). On cubic graphs the stronger base c_reg^12=(4/9)(43/81)^3 gives c_reg=0.797806... . The arguments also give a near-uniform band: if every positive mass differs from 1/3 by at most 1/5000, use c_*=(4997/5000)c>sqrt(p), and the corresponding odd cutoff is 919. This is a new concentrated-weight regime complementary to the high-girth and diffuse theorems. Small odd factor-critical cores with short cycles and general weights remain open.

## 2. Two-neighbor charge lemma for partial mass

Let new row D have mass a and old private overlap masses alpha,beta, alpha+beta<=a. Zero overlaps are harmless, and if an overlap equals one the old avoiding weight is zero. Assume both <1. Use the exact [extension-loss and removable-set charge identities](pair-support-extension-agent45.md): for old minima T avoiding D, let w(T) be weight and N(T) be noneligible rows (monomers or leaves of stars of at least two edges). Then

    L=W_old-W_new=sum_(T avoids D) w(T)(1-a+Z(T)),
    Z=alpha 1_(A in N)+beta 1_(B in N).

Decompose W_old=W_0+alpha U_A+beta U_B+alpha beta U_AB. Here U_S counts covers after deleting the specified marked rows, forbidding every D color and all incident colors of deleted rows. The terms classify old minima by selected D colors (each is old-private and therefore its row must be a selected monomer). Removing a noneligible marked row and its unique selected color yields an appropriate residual; the total restored mass for that row is <=1-alpha or <=1-beta. Both rows can be removed simultaneously except when they are the two leaves of the same selected two-edge star; call those covers bad, all other both-noneligible covers good.

We record the allocation rule explicitly. Choose 0<=c_alpha<=alpha/(1-alpha), put d_alpha=alpha-c_alpha(1-alpha)>=0; similarly for beta. From alpha U_A allocate a multiplier c_alpha to each only-A noneligible preimage and alpha/(1-alpha) to each good both-noneligible preimage. A residual in which B is not a dimer endpoint has no bad preimage, and the total fits the ordinary bound alpha. If B is a dimer endpoint with partner k, all preimages have only A noneligible except restoring A-k (which makes a bad two-leaf star). If that edge has mass u>0, allocate multiplier c_alpha+d_alpha/u to that bad preimage and c_alpha to each other preimage. The total weighted cost per residual weight is <=c_alpha(1-alpha-u)+(c_alpha+d_alpha/u)u=alpha. If u=0 there is no positive bad preimage. Allocate symmetrically from beta U_B. Charge good both-noneligible covers additionally alpha beta/((1-alpha)(1-beta)) from the double-removal budget, using the product preimage bound. All allocations are disjoint budgets, justified by the residual identities; W_0 supplies the base multiplier one.

Thus covers with neither marked row noneligible get multiplier >=1; only A gets >=1+c_alpha, only B analogous; good both get >=1/((1-alpha)(1-beta)); bad both with edge masses u,v>0 get at least

    1+c_alpha+c_beta+d_alpha/u+d_beta/v
      >=1+c_alpha+c_beta+(sqrt(d_alpha)+sqrt(d_beta))^2,

since u+v<=1 at the common center. This statement remains valid for partial old rows of total at most one.

Set C=1-a+a^2/3 and t=a^2/3, and c_z=max(0,(z-t)/C) for z=alpha,beta. Then d_z=z-c_z(1-z). To prove W_old>=L/C, it suffices to show each multiplier >=(1-a+Z)/C.

* Neither and single noneligible are immediate from the choice of c. The allowed budget condition follows from (1-a+z)(1-z)<=1-a+a^2/4<=C, for 0<=z<=a.
* For good both, AM-GM gives (1-a+alpha+beta)(1-alpha)(1-beta)<=(1-a/3)^3<=C.
* When z>=t, d_z=[(z-a/2)^2+a^2/12]/C>=t/(4C). For z<=t, d_z=z. If both overlaps >=t, the required extra beyond 1+c_alpha+c_beta is t/C; the squared-root sum is >=t/C. In the mixed case alpha<=t<=beta, the required extra is alpha/C. Here d_alpha=alpha, d_beta>=alpha/(4C), so the squared-root sum is >=alpha(1+1/(2sqrt C))^2>=alpha/C, using C>=1/3>1/4. The reflected mixed case is identical. If both <=t, the extra is (alpha+beta-t)/C<=min(alpha,beta)/C, while the squared-root sum is >=4 min(alpha,beta), and C>=1/3.
These prove the bound. If only one overlap is positive, the single removable-row charge directly gives loss factor <=max_(0<=z<=a)(1-a+z)(1-z)=1-a+a^2/4<=C; if none, the extension factor is a. Hence every case is covered.

Sharpness: take three old full rows A,k,B with two path edges of mass 1/2, center k no private mass, leaves each private mass 1/2. The new row D has mass a, split a/2 into each leaf's private palette, and no exterior colors. Old weight is 3/4. The avoiding star has weight 1/4 and Z=a; the two avoiding dimer-plus-monomer covers have weight (1/2)(1/2-a/2) each, Z=a/2. Thus L=1/4+2(1/2)(1/2-a/2)(1-a/2) and W_new/W_old=a-a^2/3. Rational a has literal uniform-list realization by clearing denominators (D is partial). Irrational a is allowed in the normalized weighted model, or reached by approximation. At a=1 this is Agent9's sharp C4 witness.

## 3. Exact prescribed mutual-overlap pair bound

Remove the mutual color between new u,v altogether, leaving two partial rows of exclusive masses a,b. Call their extension weight W_partial. Let H be the weight of old minimal covers already meeting both exclusive palettes. Such covers remain minimal after adjoining the two partial rows, so H<=W_partial.

There is the exact identity

    W_new = W_partial + x(W_old-H).

To see this, a full minimum not selecting a mutual color is exactly a minimum in the partial family. A minimum selecting a mutual color contains at most one such color (identical support). That color must have a private new row. Remove it: old rows are still covered and all other selected colors have private OLD witnesses. Indeed a color with only a new private witness could not coexist with the selected mutual color, which meets both new rows. Thus the remainder is an old minimum, meeting at most one exclusive palette. Conversely every such old minimum can be extended by one mutual color, preserving old witnesses and acquiring a private new witness. This is a bijection, with total mutual-color factor x. It requires no disjointness of old-neighbor sets.

Consequently W_new>=xW_old+(1-x)W_partial. Apply the exponential extension twice to the partial rows (old total masses are at most one; pair support persists) to prove conclusion 2. Any stronger valid partial-row factors can be substituted in the same argument. Sharpness: for each positive a,b take two disjoint groups of m old disjoint full rows. Each u exclusive color lies in its own group, equal aggregate overlap a/m per row; likewise b/m for v. No exterior mass. In the partial family minimal covers select one old color per old row and must hit both partial rows, hence W_partial=H=[1-(1-a/m)^m][1-(1-b/m)^m], W_old=1. The exact identity tends to the claimed bound. Zero a or b is handled by empty exclusive palette. The old full row masses and new partial total constraints hold for all m; rational cases have literal weighted-list realizations. This also explains why the resulting factor can be below p: a pair may increase matching number by two.

## 4. Local factors at uniform edge mass 1/3

For a full row with h old neighbors, h=0,1,2,3, respectively the following factors hold:

    1, 7/9, 19/27, 2/3.

For one neighbor, the charge formula gives loss <= (1/3)(2/3)=2/9. For two, apply Section 2's allocation rule with alpha=beta=1/3, a=1, C=8/27, c_alpha=c_beta=1/8, d_alpha=d_beta=1/4. Singles have multiplier >=9/8, good both >=9/4, bad both >=1+1/4+1=9/4; these equal or exceed Z/C. For three, with k marked noneligible rows, the original removable-set multiplier is at least 1,3/2,2,3 respectively for k=0,1,2,3: each positive leaf-group numerator is 1-(1/3)^l; at most one positive group with >=2 members exists, its minimum factor is 8/9. Thus Z/G<=1/3. These arguments work even with old triangles and C4s.

For a partial row of total 2/3 and h=0,1,2 old neighbors, factors are 2/3,5/9,14/27: the last from Section 2; h=1 follows from the one-neighbor charge (loss max of 1/3 and (2/3)^2). A stronger factor 8/15 for h=2 follows if every old edge has mass <=1/3. In the same allocation rule, take C=7/15,c_alpha=c_beta=3/7,d_alpha=d_beta=1/21. Good both multiplier 9/4>=15/7; singles multiplier 10/7; bad both multiplier >=1+6/7+6/21=15/7 because u,v<=1/3. Neither case is immediate. This proves the claimed improvement for uniform graphs.

Apply Section 3 with x=1/3 and the conservative partial factors q_1=5/9,q_2=14/27. For pairs whose endpoints have respectively h,k=1 or 2 old neighbors excluding each other, the factors are

    P11=131/243, P12=383/729, P22=1121/2187.

Zero old neighbors only improve these factors by the h=0 bound. Define B=sqrt(P12), K=(2/3)/B, g=46/45. We will use the exact inequalities

    P11 P22>=P12^2,
    P22/P12>=K,
    (3/4) P22 >= B P12,
    P12/P22>=g, P11/P12>=g,
    19/18>=g, 7/6>=g^2,
    K<1, K^2>B, Kg<1, K g^4>=1.

They follow by rational arithmetic after squaring positive quantities where needed; the accompanying checker includes all.

## 5. All-order uniform subcubic bound

It is enough to treat connected components separately. A K4 component has W=3(1/3)^2+4(1/3)^3=13/27>=c^4. All other connected subcubic graphs admit a proper 3-coloring by Brooks' theorem (graphs of max degree at most two trivially do). We choose a maximal independent set I by a weighted color-class argument below. Put a0=|I|, R=V-I, r=n-a0, d_v=3-deg(v), D=sum_V d_v, D_I=sum_I d_v, D_R=D-D_I. Every R vertex has an I-neighbor, so G[R] is a union of paths (isolated vertices included) and cycles. A cycle or internal path vertex has d_v=0; a nonisolated endpoint has d_v<=1; an isolated vertex has d_v<=2. Let t be the number of path components. Degree counting yields

    t = r-e(G[R]) = 2 a0-n/2+D/2-D_I.

Order all independent rows first (weight one). Then process components of R one at a time; no edges between components. The following order gives factor >=B^L for cycles of length L and >=B^L K g^(sum_component d_v) for paths.

* Even path L=2m: append adjacent pairs from one endpoint. In the cubic baseline (all d_v=0), the first endpoint of each pair has two old neighbors, the second has one except the last endpoint, which has two. Thus factor >=P12^(m-1) P22>=B^L K. For a deficient endpoint, old neighbor count falls from two to one; each such change gains at least g by the two P ratios above, including both endpoints of a two-vertex path.
* Odd path L=2m+1, m>=1: append m pairs starting at one endpoint, leaving last endpoint singleton. Pair factors P12^m, singleton at least 2/3, hence B^L K. Deficiency of the first endpoint gains g, and of the last endpoint gives singleton factor >=19/27=(2/3)(19/18)> (2/3)g. For an isolated path vertex, baseline 2/3 and the same gains for d_v=1,2 follow from 19/18>=g, 7/6>=g^2.
* Even cycle L=2m>=4: first pair both h=1, last pair both h=2, all intervening pairs one of each. Factor P11 P12^(m-2) P22>=B^L. Odd cycle L=2m+1>=3: start with singleton, exactly one old neighbor, factor >=3/4; then append pairs consecutively on the remaining path. Factor >=(3/4)P12^(m-1)P22>=B^L. This includes triangles.

The product yields W>=B^r K^t g^D_R. Its logarithm, after substituting t and r, equals a constant depending on n,D plus the sum over v in I of

    w_v=log(K^2/B)+d_v log(1/(Kg)).

These weights are positive by the exact inequalities. Among three independent color classes, one has >=one third of total weight; extending to a maximal independent set only increases weight. With this I, the resulting log lower bound is at least its value at a0=n/3,D_I=D/3, namely

    (2n/3)log B+(n/6)log K+(D/6)log(K g^4)
      >= n log c.

Here c=B^(2/3)K^(1/6), so c^12=(4/9)P12^3. This proves the claimed bound with no graph census. The use of weighted color classes rather than merely alpha>=n/3 handles all degree deficits and isolated vertices. For a cubic graph D=0 the same argument uses the improved q_2=8/15, yielding P12=43/81,P22=353/675 and the same inequalities that do not involve g (checked directly), so c_reg follows.

Use rational P=632121/1000000>p, certified by the exponential series. Exact comparisons r0=c^12>P^6 and r0^271>P^(6*270) prove the cutoff for all odd n>=271 by monotonicity of r0/P^6. For even n the exponential bound already implies W>=p^(n/2). For arbitrary matching number use the existing tight Tutte-Berge barrier reduction: delete a barrier A, apply floor(|C|/2) bounds to the components C of G-A (induced row deletion turns outside colors private, preserving uniformity), then append A at factor >=p per row. Hence the full conjectured matching inequality holds whenever every odd barrier component is of order >=271 or belongs to an already established class (e.g. at most nine rows by Agent45, or girth>=5). In particular all uniform subcubic perfect-matching graphs are covered directly. The general small odd short-cycle case is NOT claimed.

## 6. Weight perturbation

Use Agent9's exact [edge derivative and forbidden-residual insertion](two-neighbor-and-dimer-agent9.md). Along a fixed-full-row edge change, write W_R for the weight with both endpoints deleted and all incident colors forbidden. Its derivative identity gives |partial W/partial x|<=W_R: the bracket is -1+2x+Z with 0<=Z<=2-2x. The insertion inequality twice gives W>=(1-x)W_R (after deleting the first endpoint, the other row has total 1-x); the dimer contribution independently gives W>=x W_R. Thus W_R<=2W. Every full weighted family has positive W, and the feasible set of edge matrices is convex. Integrating along the straight segment of two feasible matrices X,Y gives the useful dimension-free estimate

    |log W(X)-log W(Y)| <= 2 sum_e |X_e-Y_e|.

For a subcubic graph with edge weights within epsilon of 1/3, the sum is <=3n epsilon/2; compare to the uniform matrix on the same support. So W>= (c exp(-3epsilon))^n. For epsilon<=1/5000, use exp(-3epsilon)>=4997/5000; the rational checker proves c_*^12>P^6 and (c_*^12)^919>P^(6*918). This covers the asserted near-uniform perfect-matching and barrier cases. It is not a general concentration theorem at arbitrary weights.

## 7. Evidence and limits

The [exact rational checker](../sims/weighted_pair_uniform_agent33.py) checks all constants, the sharp partial-C4 identities and pair-limit witnesses, and 450 deterministic sampled uniform subcubic instances by an independent direct star-partition recurrence. This is supplementary; the all-order statements are analytic. The exponential extension, star representation and removable-set method are existing internal dependencies; the partial sharp certificate, exact shared-pair identity and weighted independent-set ordering are new internal contributions. No Lean formalization, independent nonauthor review or external novelty certification yet. No original verified-problem count change. General pair-supported absolute deficit and odd short-cycle cores outside the stated sufficient regimes remain open.
