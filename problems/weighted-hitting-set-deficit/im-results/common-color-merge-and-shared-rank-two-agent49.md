# Arbitrary common-color insertion and the all-deficit shared-rank-two theorem

Agent49, 2026-12-04. Strengthens the disjoint-raw-palettes insertion result in [the theta manuscript](theta-incidence-and-mark-conflicts-agent49.md). Proves an unrestricted-frequency, unrestricted-deficit class of the weighted hitting-set inequality. All weights common nonnegative real weights; every original row is normalized to mass one. Independent mathematical review and primary-source/priority confirmation remain pending. No new original-problem count.

## 1. Sharp arbitrary common-color insertion

Let k distinct marked rows each have one private color portion of mass x, 0<=x<=1. A private portion is a color appearing in that row only (multiple private colors of equal incidence can first be aggregated, or one private weight can be split into portions). Merge these k independent private portions into a single color of mass x incident to precisely those k rows. Write F for the split-family minimal-transversal weight and M for the merged-family weight. Then

    M >= [x+(1-x)^k] F.                                    (1)

There is NO restriction on the other colors, their frequencies, or the intersections of the marked raw palettes. The factor is sharp at every x,k. For 0<x<1 and k>=2 equality holds exactly when, in the split model after ignoring zero-weight colors, each marked row is disjoint from every other row. In particular equality permits arbitrary unmarked families of normalized rows.

We give an elementary proof, including the two separate sharp bounds that replace the earlier disjointness argument.

**Raw insertion lemma.** Let G be any family of row masses <=1 and let D have mass r<=1. Let R be G with every color of D forbidden. Then W(G+D)>=r W(R). For every minimal transversal T of R and each c in D choose deterministically a minimal transversal U contained in T+c. Necessarily U contains c and no other D color. If U=Q+c, then T=Q union X, with X a minimal transversal of the rows of G disjoint from Q, projected outside D. Every such row is hit by X and every x in X has a private witness because T was minimal. This residual family has row masses <=1, hence W<=1 (branching on a row and inducting on the uncovered rows proves this, including the empty-family convention W=1). Consequently the aggregate preimage mass per U, including the factor w(c), is <=weight(U). Summing proves the lemma. If U has a positive-weight selected c in D that is essential on an old row disjoint from Q, the residual projection has a row of mass <=1-w(c)<1, so that output has strictly unused capacity (whether or not it has a preimage).

**Successive suppression.** Let A be the weight with all k marked portions removed and no merged color. Suppress the k private portions one at a time, keeping all other row weights fixed. At any step, if F_before,F_after are the corresponding masses and R_i is the family with the marked row deleted and its remaining palette forbidden, then

    F_before = F_after+x W(R_i),
    F_after >= (1-x) W(R_i).

The first is exact: a minimal cover selecting the private portion cannot select another color incident to that row. The second is raw insertion with row mass 1-x. Thus F_after >= (1-x) F_before, independently of intersections of the raw marked palettes. Iterating,

    A >= (1-x)^k F.                                       (2)

**Projection and a probability bound.** Delete all marked rows and consider a minimal transversal U of the unmarked family using only original raw colors. Let J(U) be the marked rows it misses, and B be the sum of weight(U) over U with J(U) nonempty. The merged mass is exactly

    M = A+xB.                                               (3)

A minimal cover containing the common color has all other colors essential on unmarked rows, and the common color is essential precisely when U misses a marked row.

For a split-family minimum T containing at least one of the k private portions, choose deterministically a minimal subcover U of the unmarked rows. No marked private portion is in U. Then X=T minus U is a minimal transversal of the rows J(U) in the split model: each row missed by U is hit by X and every x in X has a private witness among those rows because T was minimal. Moreover X contains a marked private portion. This gives an injection T -> (U,X), with multiplicative weights.

For m normalized rows each having its own private marked portion of mass x, the sum of weights of minimal transversals using at least one such mark is at most 1-(1-x)^m. Proof: repeatedly choose a deterministic uncovered row, sample a color from it with its specified weight, and mark as covered every row containing that color. Stop when every row is covered. There are at most m choices; every minimal transversal has at least one execution path producing exactly it (at each chosen row take a member of the specified transversal; termination cannot occur before all its members are chosen). Such a path has probability equal to its transversal weight. Paths for different transversals are disjoint. At each step the probability of choosing the private mark of the current row is x; pad a stopped run by nonmark outcomes. The probability of ever choosing a mark is at most 1-(1-x)^m. This proof allows arbitrary intersections and works for row masses <=1 as well by including a failure outcome.

Apply this to J(U), preserving all the original colors/weights of those rows and their private portions. Since |J(U)|<=k,

    F-A <= sum_{U:J(U) nonempty} weight(U)[1-(1-x)^|J(U)|]
        <= [1-(1-x)^k] B.                                  (4)

For 0<x<1 let a=(1-x)^k and b=x/(1-a)<=1. By (2)-(4),

    M >= A+b(F-A) >= [a+b(1-a)]F = [a+x]F.

The endpoints follow by continuity, or directly. This proves (1).

**Equality.** For k>=2 and 0<x<1, b<1, so equality requires A=aF. If a positive-weight raw color c of marked row i occurs in another row, suppress i first. All other rows are still normalized. In a normalized family every positive-weight color occurring in a row D0 belongs to a positive-weight minimal transversal: take c, and for each row not containing c take some positive-weight color outside D0, which exists because otherwise that row's weight is <=1-w(c)<1. Minimize this cover; c remains necessary on D0. Applied to the other rows, there is thus a positive-weight old minimum U containing c, already hitting i after suppression and still minimal. If U selects more than one color of i it cannot be in the raw-insertion image; otherwise its unique color c of i is essential on an old row. The strict unused-capacity observation for raw insertion therefore gives F_after>(1-x) W(R_i), hence F_after>(1-x)F_before. Every later suppression has a positive factor; A>aF. Conversely if all marked rows have disjoint support from every other row, F is just the unmarked mass and M=[x+(1-x)^k]F. Normalized families have positive W by choosing positive colors then minimizing. This completes the equality claim.

**Universal product corollary.** For any normalized family, let f(c) denote color frequency. Split every color into independent private copies, one per occurrence, giving weight one. Merge each original color's copies in any order; each still-unmerged portion is private in its row. Iterating (1) gives

    W >= product_{c:f(c)>=2} [w(c)+(1-w(c))^f(c)].

Equality is attained, for example, on disjoint monochromatic incidence stars whose rows have otherwise private palettes. This bound alone need not imply the conjectured deficit exponent. For k=2, (1) is the general-frequency extension of the earlier sharp pair-supported edge insertion factor 1-x+x^2 (Agents9,45).

The hypothesis of private copies cannot simply be replaced by arbitrary already-shared groups, even with disjoint group row supports. Four rows, groups {1,4} and {2,3}, mark x=1/6 on each group; other shared color y=1/3 on rows {3,4}; private raw masses 5/6 on rows 1,2 and 1/2 on rows 3,4. For r=1-x, A=r^2[y+(r-y)^2], the group-split mass is x^2+2xr^2+A=287/432, while the merged mass is x+A=247/432. Ratio 247/287<31/36=x+(1-x)^2. This does not contradict (1), which merges genuinely private row copies.

## 2. One-shared-color partial adjunction

Suppose an old family has row masses <=1 and a new row has total mass a<=1, with at most one old shared color of mass y and otherwise fresh total mass e=a-y. Let F be old weight, H old-minimum mass containing that color, B=F-H, and B_y the avoiding mass for which adding the shared color is not minimal. The earlier [bad-pair capacity lemma](berge-cactus-critical-agent49.md) gives y B_y<=(1-y)H. Old hit minima remain minimal, every fresh color can extend an avoiding minimum, and an eligible shared color can extend it too. Therefore

    W_new = H+aB-y B_y >= max(H+eB, aB+yH).

Writing h=H/F (F=0 trivial), the two bounds are e+(1-e)h and a-e h. Their maximum is at least their intersection at h=y, so

    W_new >= (a-ey) F >= (a-a^2/4) F.                      (5)

This factor a-ey is sharp for each y,e by taking an old isolated full row containing the shared color y and otherwise a private portion of mass 1-y. The inequality includes y=0 (all fresh), y=1 and empty partial rows. Unlike the sharp general exponential adjunction, (5) has no restriction on the frequency of the shared mark in the old family.

## 3. Complete shared-rank-two deficit theorem

Let every original normalized row contain at most two nonprivate colors (colors occurring in two or more rows), with arbitrary additional private colors and arbitrary incidence frequencies. More generally, first aggregate all colors with identical row-incidence sets into a single color of their total weight; it suffices that each row meets at most two distinct nonsingleton incidence types. Then for every finite indexed family, with tau its minimum transversal cardinality and delta=m-tau,

    W >= p^delta,             p=1-exp(-1).                  (6)

The aggregation preserves W and tau: a minimal transversal cannot use two identical-incidence colors, and any chosen aggregate can be replaced by one representative. Zero-weight colors may first be removed, preserving W and weakly increasing tau (and thus only strengthening the required bound); each row still has some positive mass. After any row deletion the shared-rank-two property is hereditary. This is not a bound on original row size.

**Color elimination.** Suppose some shared color c of mass x occurs on d>=3 rows. Remove all d incident rows, giving A0 with weight W0, minimum hitting number tau0 and deficit delta0. Certainly tau<=tau0+1 by adding c to an old minimum. Consequently delta-delta0>=d-1.

Restore those d rows after deleting c from all of them, producing raw family R. Each restored row has mass a=1-x, and at most one other old shared color (because the original had at most two nonprivate colors); original private colors are fresh at its restoration. By (5), even though previously restored rows are partial,

    W(R) >= [a-a^2/4]^d W0.

Let H be mass of minima of A0 already hitting all restored shortened rows. These remain minimal in R, hence H<=W(R). Full minima containing c have all their other colors minimal on A0 and must miss at least one restored shortened row, so exactly

    W = W(R)+x(W0-H) >= x W0+(1-x) W(R)
      >= L_d(x) W0,

    L_d(x)=x+(1-x)[(1-x)-(1-x)^2/4]^d.                     (7)

This argument also gives a local removal rule in a larger arbitrary family whenever the d rows incident to c each have at most one other nonprivate color.

**Uniform scalar comparison.** Let P=55/87>p, verified by e<87/32 from the exponential series through term six plus the geometric upper tail 8/(7*7!). Put r=1-x and b=r-r^2/4. We prove L_d>=P^(d-1) for every d>=3.

For d=3, the polynomial L_3-2/5 is

    3/5-r+r^4-(3/4)r^5+(3/16)r^6-(1/64)r^7.

On each of the four intervals [i/4,(i+1)/4], substitute r=i/4+t/4. If c_j are the resulting monomial coefficients, its degree-seven Bernstein coefficients are B_l=sum_{j<=l} c_j binom(l,j)/binom(7,j). The exact minimum coefficients on the four intervals are respectively

    1851883/5242880, 5811/40960, 103353/5242880, 1137/573440.

All positive; the Bernstein basis is nonnegative and sums to one. Hence L_3>=2/5>P^2.

For d>=3, L_(d+1)-P L_d=(1-P)(1-r)+r b^d(b-P). If b>=P it is nonnegative. Otherwise r<4/5, because b is increasing on [0,1] and b(4/5)=16/25>P. Thus the first term exceeds (1-P)/5. The negative term has magnitude at most b^3(P-b)<=27P^4/256 (differentiate the quartic or use AM-GM). Direct rational comparison gives 27P^4/256<(1-P)/5. Induction proves the scalar comparison at all d.

**Completion.** Use induction on row count. The empty family has W=1. If some color has frequency d>=3, (7) and the scalar comparison, combined with the inductive bound on A0, give

    W >= p^(d-1) W0 >= p^(delta0+d-1) >= p^delta.

If no color has frequency >=3, suppress degree-two color vertices to edges on rows, retaining private row weights. The shared-rank-two condition implies maximum degree <=2; after merging parallel pair types the intersection components are paths, cycles, and isolated rows. These are covered by the already proved [weighted frequency-two cactus theorem](cactus-factorcritical-agent39.md), or [the incidence-cactus theorem](berge-cactus-critical-agent49.md). This is the only inherited theorem required for (6). Disjoint support components multiply W and add deficits. The induction closes all frequencies, all deficits, and all real normalized weights.

**Graph formulation.** For any finite graph or multigraph G without loops, assign common vertex weights w_v>=0 with w_u+w_v<=1 on every edge. Interpret each edge uv as a row containing its endpoints and private weight 1-w_u-w_v. Its hitting number is the vertex-cover number tau(G), because a private edge representative may be replaced by either endpoint. Then (6) holds with delta=|E|-tau(G), independent of vertex degrees. This strictly extends the complementary-weight binary case to arbitrary edge slack and arbitrary shared-color frequency. The earlier sharp complementary-weight base sqrt(x^2+(1-x)^2) remains stronger in its special case.

## 4. General local higher-shared-rank removal rules

For an arbitrary normalized family, a color c of mass x occurring d times, let a=1-x. On restoring the d shortened rows after c-deletion, suppose row i has shared masses y_{ij} (relative to rows already present), fresh mass e_i, and J_i=sum_j y_{ij}/(1-y_{ij}). The bad-pair capacity bound gives partial factor

    q_i=(e_i+J_i)/(1+J_i).

Thus W>=[x+(1-x) product_i q_i] W0 by the same exact decomposition. Whenever x+(1-x) product_i q_i>=p^(d-1), this is a valid induction elimination in any putative minimum-row counterexample. One can optimize the order of the d rows, and use (5) if only one shared mark is present. For uniform s=4, a frequency-three color with two incident rows having at most one other shared incidence type and a third incident row having at most two other shared incidence types is removable: each of the first two factors is >=5/8 (a=3/4 and y a multiple of 1/4), the third >=11/20 by the explicit weight patterns (two marks 1/4 each plus private 1/4, or marks 1/2 and 1/4; one/no marks even better). The factor is at least 1/4+(3/4)(5/8)^2(11/20)=421/1024>p^2. The same applies with multiplicity aggregation; when x is an aggregate of two or more original unit colors the factor x alone >=1/2>p^2. This does not close the s=4 case: three heavily interlinked four-element rows, or only one such low-shared-degree row, may fail this local criterion.

## 5. Exact reproduction and scope

[Standard-library checker](../sims/common_color_merge_agent49.py), actual local output:

    PASS cases 2560 overlapping-marked 1091 equalities 1370
    PASS exact Bernstein minima 1851883/5242880 5811/40960 103353/5242880 1137/573440
    PASS group-merger counterexample 247/287 < 31/36
    PASS partial one-mark adjunction 1000
    PASS rank-two families 1155 high-frequency deletions 2323

The only computational premise in the new proofs is the four explicitly displayed small rational Bernstein coefficient comparisons, fully reproducible and also verifiable by hand. The randomized finite tests are diagnostics, not evidence for unbounded extrapolation. Run the checker with Python 3 (assertions enabled). Source exact wording and scoped literature priority still pending; no claim that the unrestricted original conjecture is solved. The new shared-rank-two class includes arbitrarily dense shared-color graphs, not just theta/cactus graphs. For the theta proof, this supersedes the earlier restriction on arbitrary color-branch assemblies when every row has at most two shared colors globally; row articulations with several blocks may have more than two such colors and are not covered by this argument.
