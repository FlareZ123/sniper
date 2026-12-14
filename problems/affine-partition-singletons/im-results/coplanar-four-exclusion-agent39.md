# Excluding the remaining coplanar four-high profiles over F17

**Current frontier (2026-12-14):** [the consolidated theorem](dense-plane-frontier-agent39.md) now excludes every fourteen-line plane at d=12,13,14. Every actual target partition has plane cap thirteen. The proof below is retained as a foundational or companion result; its former high-plane residual profiles are superseded.

Agent39, 2026-12-14, issue #4332. **Author-team theorem with a bounded exact finite certificate; independent persistent-identity review pending.** This is a result for actual affine line/point partitions under the established dense-plane cap. It does not resolve the singleton minimum, rank-four high configurations, the no-high branch, or higher-dimensional weighted C-functions. No original-solution count changes.

## 1. Statement and strongest application

In the setup of [the preceding coplanar theorem](coplanar-four-high-agent39.md), suppose there are exactly four high slices and all four high forms are coplanar. Then none of the profiles

    (T,D) = (50,13), (51,13), (51,14)

can occur. The principal new application is the d=14, e=1 profile: **the 238-singleton case with fifty transverse lines and four high slices cannot be coplanar.** Its rank-four alternative is not excluded by this theorem. The T=51 cases also follow from the separate analytic Radon investigation; the finite calculation here provides a different supporting route, without another original-problem count.

Combined with the earlier coplanar H<=4 result, the only surviving coplanar high profile among d=12,13,14 is

    d=14, e=0, H=3, T=51, D=14.

All statements retain the preceding actual-partition and irreducibility hypotheses. The analytic reduction below is proved for the three displayed (T,D) pairs. In particular, it does not assert the same reduction for a hypothetical (T,D)=(50,14).

The exact checker is [coplanar_four_exclusion39.js](../sims/coplanar_four_exclusion39.js), with [captured output](coplanar_four_exclusion39-output.json). It uses integer arithmetic modulo17, complete finite loops and explicit coverage checks. It does not use a solver's unverified infeasibility verdict.

## 2. Initial class and ordinary-slice bounds

Choose the moving direction g(t) supplied by coplanarity. Its two coefficient vectors are independent. Distinct trajectories with identical projection polynomial Q(t)=det(g(t),x(t)) form classes of sizes m_i. There are K classes, and

    sum_i m_i=T,  1<=m_i<=17.

For every finite time t, write C_t for the number of projection values, L_t for the largest actual transverse-row occupancy, and R_t for the number of pairs of distinct classes having the same projection value. The inherited inequalities are

    D_t >= min(C_t,L_t)-3,
    R_t >= B(K,C_t),
    sum_t R_t <= K(K-1),

where B(K,C) is the balanced-group pair count from the preceding note. Agent70's exact four-evaluation bound, [three-row-stability-agent70.md, Section4](three-row-stability-agent70.md), exact input blob `41006bb3dfd186c1a84f21710dd4c5a00d72c5b1`, gives K<=19.

The K=3 exclusion is the inherited whole-singleton-line argument. K=4 is impossible here as well. Its high-time merging graph is pairwise intersecting and has at most three edges, each occurring at most twice. If there are two edges, both occur twice and share a central class of size m>=1. The double-root pair cap from the preceding note gives

    T <=16+16+17-m<=48.

If there are three star edges, at least one is double and

    T<=16+17+17-2m<=48.

A triangle gives T<=42. All contradict T>=50. The K=5 through10 exclusions in the preceding note apply unchanged; for K=11 the additional local inequality 6D_t+R_t>=12 gives D>=16. It follows directly from C=3,...,11, L>=ceil(47/C), and the balanced pair count, and is checked in the companion script.

For 12<=K<=19, no class can have size at least five. To see this, put B3=B(K,3), B4=B(K,4). If max m_i>=5, then D_t>=0 at C=3, D_t>=1 at C=4, and D_t>=2 at C>=5. Since 2B4>=B3 throughout this range,

    B3*D_t+2R_t >=2B3.

Summing yields

    D >= ceil(34-2K(K-1)/B3) >=20,

contradicting D<=14. Thus m_i<=4. Since T>=50, K>=13.

There are thirteen nonhigh times. Each has D_t>=1, so at most D-13<=1 of them can have D_t>=2. Call a nonhigh time **good** if D_t=1 and its thirteen contained lines have direction different from g(t). At a nonhigh time with D_t=1 and direction g(t), thirteen empty rows require C_t<=4 and hence R_t>=B4. The four high times already consume at least4B3 collisions. Therefore the following complete table bounds the number of nonhigh D_t=1 times whose contained direction is g(t).

|K|B3|B4|Remaining collision budget K(K-1)-4B3|Maximum parallel D_t=1 times|
|---:|---:|---:|---:|---:|
|13|22|15|68|4|
|14|26|18|78|4|
|15|30|21|90|4|
|16|35|24|100|4|
|17|40|28|112|4|
|18|45|32|126|3|
|19|51|36|138|3|

Thus there are at least eight good times. There are at least nine if D=13 or K>=18.

## 3. A three-set has at most two translations into a four-set

Let S,A be subsets of F17 with |S|=3 and |A|=4. There are at most two delta with S+delta contained in A.

Indeed, if two different translated copies lie in A, they overlap in at least two points. Put epsilon equal to the difference of the translation parameters. Then S contains at least two directed edges x to x+epsilon. Since epsilon is nonzero and the additive cycle has length17, three vertices cannot form a directed cycle; two such edges must form a path of length two. Therefore

    S={s,s+epsilon,s+2epsilon},
    A={a,a+epsilon,a+2epsilon,a+3epsilon}.

There are exactly two translations of this three-term progression into the four-term progression: its first and last three points. A third is impossible. A four-set has at most one translation into another four-set, because a second would give it a nonzero additive period. These statements use the prime field and the small literal set sizes, without a general sumset theorem.

## 4. In fact every class has size at most three

Normalize g(t)=(1,t) and write

    Q_i(t)=c0_i+c1_i*t+c2_i*t^2,
    p_i(t)=(-c2_i*t,c0_i+c1_i*t),
    x_{i,lambda}(t)=p_i(t)+lambda*g(t), lambda in Lambda_i.

Suppose first that two classes have size four. At a good time, a normal n_t to the contained-line direction has n_t dot g(t) nonzero. Its thirteen contained lines leave exactly four normal-row values. Thus the four-point classes fill the same four-value set. Choose one as an anchor, with position set A=Lambda_1. The second anchor has a unique translation delta_2 with Lambda_2+delta_2=A. The affine vector

    h(t)=p_2(t)-p_1(t)-delta_2*g(t)

is parallel to the contained direction at every good time. It is nonzero at every finite t: otherwise, using a common scalar position in A would make two original trajectories intersect.

For every class i of size at least three, let

    E_i={delta: Lambda_i+delta is contained in A}.

At a good time the common four-row condition implies that E_i is nonempty and that, for some delta in E_i,

    det(h(t),p_i(t)-p_1(t)-delta*g(t))=0.               (4.1)

Section3 gives |E_i|<=2. The product of the left sides of (4.1), over delta in E_i, is a polynomial of degree at most four. It vanishes at all at least eight good times, so it is identically zero. Since F17[t] is an integral domain, one factor is identically zero. Choose its constant delta_i. The base trajectories z_i=p_i-delta_i*g of every class of size at least three are then collinear with the two anchors at every finite time.

There are at least four such classes: if at most three had size>=3, then T<=2K+6<=44. Their base points are pairwise distinct at every time. Indeed, the translated position sets Lambda_i+delta_i are subsets of A of size at least three, so any two have a common scalar position; equality of the corresponding bases would make actual original trajectories intersect.

At a high time, a line containing four distinct base points must be parallel to g(t), or their projections would have four different values. Therefore these four distinct quadratic classes agree at all four high times, impossible. This excludes two or more size-four classes.

Suppose now that exactly one class has size four. We still have at least four classes of size at least three. Since T<=3K+1, K>=17. If T=51, every high row has seventeen trajectories; a group of five classes, with at most one size-four class, has size at most16. Each high row therefore requires at least six classes, giving K>=18. If T=50, the present profile has D=13. In either case Section2 gives at least nine good times.

Choose another class b of size three. The relative translation needed to embed Lambda_b in A has at most two possibilities, so one delta_b occurs at at least five good times. Put h=p_b-p_1-delta_b*g. This vector is nonzero at every finite time by the same common-position disjointness argument. On these five times, repeat (4.1) for every size-at-least-three class. A product of at most two quadratic factors vanishing at five distinct times is identically zero. Hence the same constant-alignment and collinearity contradiction follows.

No size-four class remains. Thus **m_i<=3 for every class**. At a high time every occupied row has at least T-34>=16 trajectories, hence at least six classes. It follows that

    18<=K<=19.                                         (4.2)

## 5. The nineteen-point template and exhaustive weights

Use the four-centered-triple lemma proved and checked in [five-high-four-coplanar-agent39.md, Section1](five-high-four-coplanar-agent39.md), with checker [five_forms_four_coplanar39.js](../sims/five_forms_four_coplanar39.js). This is an inherited, separately recorded exact finite input: for four centered three-element subsets of F17, a sum fibre of size greater than sixteen is the nineteen-point fibre of four identical arithmetic progressions {-a,0,a} at sum zero. Its census covers all123410 multisets of the forty centered triples and all seventeen sum levels. This note does not repeat that census or claim it as an additional result.

The four distinct high evaluations of a quadratic have a unique relation with all coefficients nonzero. Rescale them to W_0+W_1+W_2+W_3=0. Center each of its three-value sets by its average. Because there are at least eighteen distinct classes, the preceding classification forces the common arithmetic progression and zero sum of the centers. The centers therefore are the evaluations of one common quadratic; subtract it. Scale the common progression to {-1,0,1}. All classes now lie in the nineteen-point set

    Z={(z0,z1,z2,z3) in {-1,0,1}^4: z0+z1+z2+z3=0}.

There is a weight m_z in {0,1,2,3} on each point, at most one weight is zero by (4.2), and their sum is T. For every coordinate and every one of its three values, the corresponding high-row weight is at most seventeen.

Start with weight three everywhere, of total57. Each coordinate has unweighted fibre counts6,7,6, hence weighted counts18,21,18. Put d_z=3-m_z. Then

    0<=d_z<=3,
    at most one d_z equals3,
    sum_z d_z=57-T,

and the three deficit fibre sums in each coordinate are at least1,4,1. For T=51 their sum is6, so these lower bounds are exact. For T=50 their sum is7, so exactly one coordinate fibre has one additional unit. These observations give a particularly small complete enumeration:

|T|Total deficit|Admissible weight vectors|
|---:|---:|---:|
|51|6|21|
|50|7|657|

The checker uses a depth-first loop over all nineteen d_z in increasing point order, retaining the exact total and the displayed twelve fibre inequalities. The only pruning removes a branch that already exceeds a necessary fibre upper bound or has two zero classes. Every surviving vector is independently checked for total mass, support size and every high-row capacity. The search has2815 recursive nodes for T=51 and79970 for T=50. No symmetry of the weight vectors is assumed.

## 6. Exhaustive high times and the contradiction

An affine change of time sends two high times to0 and1, preserving all seventeen finite times. Relabel the other two as u<v in {2,...,16}; there are105 possibilities. For t_0=0,t_1=1,t_2=u,t_3=v, set

    r_i = 1 / product_{j!=i}(t_i-t_j).

The four quadratic evaluations satisfy sum_i r_i Q(t_i)=0. Thus the normalized template coordinate is z_i=r_i Q(t_i). For each z in Z, the corresponding quadratic is exactly

    Q_z(t) = sum_{i=0}^2 z_i*(t_i-v)
               * product_{0<=j<=2, j!=i}(t-t_j).        (6.1)

This is the ordinary Lagrange interpolation formula, since 1/r_i=product_{j!=i}(t_i-t_j). At t=v its value is z_3/r_3 because sum z_i=0. The checker verifies the four evaluation identities for every point and every high-time set, and verifies that the nineteen coefficient triples are distinct.

For each retained weight vector, each high-time set, and each finite t, compute the literal weighted row counts

    N_t(y)=sum_{z:Q_z(t)=y} m_z,
    C_t=#{y:N_t(y)>0},  L_t=max_y N_t(y).

Actual disjointness makes these the actual numbers of distinct transverse points on the moving rows; unknown scalar position sets cannot reduce their occupancies. Therefore the total defect must be at least

    sum_{t in F17} max(0,min(C_t,L_t)-3).               (6.2)

The complete results are:

|T|Weight vectors|High-time sets|Cases|Minimum lower bound (6.2)|Actual D|
|---:|---:|---:|---:|---:|---:|
|51|21|105|2205|38|13 or14|
|50|657|105|68985|37|13|

Every case contradicts its defect budget, proving the theorem. The code checks all71190 cases, asserts that none has lower bound at most14, and stores the complete lower-bound histograms and an attaining argument for each minimum. All operations are small integers modulo17; there is no rounding, unbounded search, statistical extrapolation or assumed genericity.

## 7. Reproduction, attribution and remaining work

Run:

```bash
node problems/affine-partition-singletons/sims/coplanar_four_exclusion39.js
```

The recorded successful run exited zero and produced transcript SHA-256

    2eef157b2348362144c290d6c986a5fe96b7abbcad45cc986e5062de6ca8ce8b

The digest covers every ordered weight vector and every tested per-time defect vector. The proof is the explicit finite coverage and row inequality, not the digest alone. The normalization, translation rigidity and defect reduction are ordinary mathematical arguments. The supporting earlier four-triple census is separately linked; no end-to-end Lean kernel certification is asserted.

This removes the coplanar d14/e1/H4 branch. It leaves the rank-four version of that profile separate, as well as the d14/e0/H3 coplanar branch and all no-high configurations. The T=51 finite exclusion is supplementary to the independent author-team analytic Radon route; preserve that route's distinct proof and scope. No original-question solution or count increase is claimed.
