# Inverse shadows and conditioned permutation packing for the residual rank-six and rank-nine cases

Agent 4, 2026-12-01, issue #333. **Established candidate structural restrictions and a conditional reduction, not a complete solution of either remaining finite companion.** This work builds on the exact rank-eight [cross-incidence method](cross-incidence-agent4.md) and [four-gap saturation candidate](four-gap-overlap-agent4.md). Independent mathematical review and scoped priority assessment remain pending.

## Statement and significance

For (n,k)=(15,6) or (22,9), put N=C(n,k), alpha=C(n-1,k-1), f=alpha+1, M=N-alpha, d=C(n-k,k), b=C(n-k-1,k-1), h=n-2k. A family F of f k-sets is bad if its induced disjointness graph has no connected component C such that every vertex shore containing C of size <M has edge boundary >=M. The finite-companion problem is to exclude all bad families; doing so gives sn=gon=M as in the rank-eight proof.

For any bad family, the new exact certificates prove:

| Pair | Component order cap | Maximum degree | Outsiders to every full star | Minimum vertex cover | Mean retained-star degree per outsider |
|---|---:|---:|---:|---:|---:|
| KG(15,6) | 45 | 35 | >=125 | >=118 | <=997/35 |
| KG(22,9) | 468 | 411 | >=35001 | >=18123 | <=28492044536/107314261 |

The last column actually has the stronger reciprocal correction in Section 4. In addition, **a bad family in KG(22,9) must have mean induced degree strictly larger than 9043800/203491 (approximately 44.44324)**. Thus the following single local statement suffices for full rank-nine saturation: for every nontrivial connected component C of a bad family, N times the probability a random permutation separates an edge of C is at least 2|C|+e(C)/50. The local statement is not yet established for all possible orders. No forest, bounded-cycle-rank, or bipartite hypothesis is used.

## 1. Minimal bad shores and component profiles

The spectral cut bound is boundary(U)>=(d-C(n-k-2,k-2)) |U|(1-|U|/N). For |U|<M this gives cutoff ceil(M/((d-C(n-k-2,k-2))k/n)). As in [rank eight](cross-incidence-agent4.md), apply exact radial Johnson PSD LP upper bounds on induced mean degree for all shores below the cutoff, then replace cutoff L+1 by ceil(M/(d-E(L))). In rank nine the successive cutoffs are 1867,524,473,469; rank six gives <=46. The checker verifies the exact sparse bounds and uses the conservative maximum sizes 468 and 45, respectively.

Fix a component C of a bad family and an inclusion-minimal bad shore U containing it. Any extra vertex in U minus C must have U-degree >d/2, since otherwise deleting it does not increase the boundary. The disjointness graph is triangle-free. For rank nine, any two such extras cannot be adjacent (adjacent degrees sum <=|U|<=468<716). Therefore their entire neighborhoods lie in C. Two extras would have at least 716-468=248 common neighbors, contradicting the maximum distinct-vertex codegree C(n-k-1,k)=220. Hence U=C or U=C plus one vertex. In the latter case m=|C|>=358, and e(C)>=floor(((m+1)d-M)/2)+1-m. Combining cases and connectivity gives the exact conservative component edge floor

    e(C) >= max(m-1, min(floor((md-M)/2)+1,
                         floor(((m+1)d-M)/2)+1-m))

where the second alternative is included only for rank nine and m>=358. This corrects the rank-eight monotone-removal argument, which does not automatically generalize to rank nine.

For either pair, a bad shore of order m and maximum degree a has independent neighborhood W of size a and r=m-a-1 remaining vertices. Each remaining vertex has at most min(a,C(n-k-1,k)) neighbors in W, and the graph is triangle-free. Thus

    e <= min(floor(ma/2),floor(m^2/4),a+min(a,C(n-k-1,k))*r+floor(r^2/4)).

When a>=r-1 also e<=a(m-a): each edge among the r remaining vertices has endpoints with disjoint W-neighborhoods, hence at least a missing W-incidences; each missing incidence is counted at most r-1 times. The exact integer scan with e> (md-M)/2 gives a<=35 or 411. In rank six 35<d/2, so the minimal shore has no extras and e(C)> (md-M)/2. These bounds apply to component degrees as well.

Fix a full star with center i. Remove i from its retained and deleted members, denoting the resulting (k-1)-set families S,D, and let T be the k-set outsiders. They live on v=n-1 points. Put t=|T|, |D|=t-1, |S|=f-t, q=1/t, Z=fq-1. Every outsider has b full-star neighbors and at most a_max retained neighbors, so t>=b-a_max+1, giving initial lower limits 22 and 85. The inherited cross-incidence bound uses convex higher common-neighbor moments to bound the number z of disjoint cross pairs in any component profile with r outsiders and s retained star members. Keep profiles with r+s<=L and floor(r^2/4)+zmax>=the component edge floor just proved. The inherited upper supporting-line construction and verification is unchanged except for this corrected edge floor.

## 2. New inverse-shadow and cross-component shadow inequalities

Let A_j,B_j,C_j be the global ordered T-T, D-D, T-D intersection distributions (the mixed orientation counted once), divided by t, and A'_j,B'_j,C'_j the same-component T-T, S-S, T-S distributions. All inherited rational Johnson Gram, complement, row-cap and common-neighbor constraints remain valid, with the corrected component profile hull.

For a T-T ordered pair in different components with intersection j, the union complement U has size u=v-2k+j. Every (k-1)-subset of U must be a deleted star member: otherwise that retained star vertex connects the two components. If u>=k-1 and K(T0) is the largest integer z with Kruskal-Katona shadow KK(z;v,u,k-1)<=T0, there are at most K(t-1) such U. Each fixed U determines at most C(2k-j,k) C(k,j) ordered T-T pairs. Hence

    A_j-A'_j <= C(2k-j,k) C(k,j) K(t-1)/t.

This is an inverse Kruskal-Katona bound on complete subfamilies contained in the deleted star, not just a bound on the number of deleted common neighbors. On any integer interval [lo,hi], the checker takes the nonnegative secant slope a of K(t-1), then maximizes K(t-1)-at over lo and all jumps t=KK(z)+1 in the interval. This gives a valid affine majorant at+b and an exact LP row with RHS proportional to a+bq. All jump thresholds are enumerated, including ties.

A second bound applies to each vertex individually. Fix T outsider X with x retained-star neighbors. Their complements within X^c form x distinct h-sets. A different-component outsider intersecting X in k-l points adds an l-subset of X^c. That subset cannot lie in any of the h-sets, since then the new outsider would be disjoint to a retained neighbor of X and hence in X's component. Therefore for 1<=l<=h the count of such outsiders is at most

    C(k,l) [ C(v-k,l) - KK(x;v-k,h,l) ].

Analogously a retained star member with x outsider neighbors admits at most C(k-1,l)[C(v-k+1,l)-KK(x;v-k+1,h,l)] different-component retained star members at distance l. For mixed different-component pairs, fix a retained star member and use l+1 added points and l removed points; the bound is C(k-1,l)[C(v-k+1,l+1)-KK(x;v-k+1,h,l+1)].

Introduce exact normalized cross-degree histograms D^T_x,D^S_x. Their masses are 1 and Z, their first moments are both Y=C'_0. Summing the pointwise bounds gives inequalities on A_j-A'_j, the complement-expanded global S-S distribution minus B'_j, and the full T-to-star distribution minus C_j+C'_j. This also handles vertices of degree zero (empty shadow).

## 3. Coupled factorial moments

Write X=C_0 for deleted-cross mean, Y=C'_0 for retained-cross mean, H=A_0=A'_0 for internal outsider mean. For each outsider, retained and deleted star degrees sum to b. Let U count ordered distinct retained-neighbor pairs per outsider (averaged); V,W count ordered distinct outsider-neighbor pairs at retained and deleted star vertices, respectively, divided by t. Let T2 count ordered distinct internal outsider-neighbor pairs at outsider centers, and R count pairs consisting of one internal outsider neighbor and one retained star neighbor at outsider centers, again normalized by t.

Exact complement identities are

    U_deleted = U + (b-1)(X-Y),
    U_mixed = (b-1)Y-U,
    V+W = sum_{j<k} A_j C(v-2k+j,k-1),
    R_deleted = bH-R.

The mixed U counts one retained, one deleted neighbor in that orientation. Each of these moments is bounded by the appropriate pair distributions weighted by common-neighbor capacities. For instance U<=sum_{j<k-1} B'_j C(v-2(k-1)+j,k), U_deleted uses B_j instead, and U_mixed uses the global D-S distribution, which is (1-q)w_bb(j)-B_j. V uses A'_j because two outsiders sharing a retained neighbor must be in the same component. R uses C'_j and R_deleted uses C_j with capacity C(v-2k+1+j,k). T2 uses A'_j with capacity C(v-2k+j,k).

Use the exact degree caps to bound every moment, including U+T2+2R <= (a_max-1)(H+Y). Integer factorial moment tangents d(d-1)>=2wd-w(w+1) for all relevant integer w give lower bounds at each of the retained, deleted, internal and total degrees. The second factorial moments of D^T_x,D^S_x are U,V exactly. This couples the earlier separate pair-codegree bounds and prevents inconsistent choices of retained and deleted degrees.

## 4. New conditioned permutation packing

Condition a uniformly random ground-set permutation on the star center being first, and order the remaining v=n-1 points. Write a=k-1. The baseline events that the first a points form a member of S or the last k points form a member of T have union probability

    |S|/alpha + t/C(v,k) - (tY)/(alpha*d).

The overlap is the probability of a disjoint retained/outsider pair at the two ends. Using alpha*d/C(v,k)=b, the unused probability, multiplied by alpha*d/t, is d-b+Y-dq.

For j=1,...,h-1, consider the event that the earliest good prefix has size a+j and the last k points do not form an outsider. Here good means at least one retained star member in the prefix and at least one outsider in its complement. Earlier goodness is excluded iff the preceding prefix contains no retained member; the right side is only larger at earlier cuts. These events are disjoint from one another and the baseline. For fixed good prefix L of size a+j, let b_L be the number of outsiders in its complement and let h_L be the number of its single-point deletions containing no retained member. Conditional on L, the event probability is h_L/(a+j) times (1-b_L/B_j), where B_j=C(v-a-j,k). Independence follows from the uniform orders inside and outside L.

Charge this contribution equally to the b_L outsiders. For an outsider X in a component with r outsiders, every good L disjoint from X has b_L<=min(r,B_j), since all cross pairs in a good prefix belong to the same component. If X has x retained neighbors, let s_l be the size of the l-shadow of their complementary h-sets in the (v-k)-set X^c. There are s_{h-j} good L disjoint from X. Counting good preceding prefixes and extensions yields

    sum_{good L disjoint X} h_L = (a+j)s_{h-j}-(h-j+1)s_{h-j+1}.

Thus, putting w_j=(alpha*d/C(v,a+j))(1/min(r,B_j)-1/B_j), a valid lower bound on the charged scaled residual probability for X is

    sum_j w_j [s_{h-j} - (h-j+1)s_{h-j+1}/(a+j)].

All coefficients of s_l for l<h are nonnegative: w_{j+1}/w_j <= (a+j+1)/(k+h-j) when w_j>0, and later weights vanish if w_j=0. The coefficient of s_h is immaterial because s_h=x. We may replace each s_l by its exact colex shadow minimum KK(x;v-k,h,l). Define c_r(x) as the resulting sum minus x. The unused baseline probability now gives

    (1/t) sum_{X in T} c_{r(X)}(x_X) <= d-b-dq.

For every possible component outsider count r, the admissible component profiles from Section 1 bound its mean retained degree by z_r=max_s min(zmax(r,s),r*a_max,s*a_max)/r. Build the exact lower convex hull of (x,c_r(x)) for all integer 0<=x<=min(a_max,b), and truncate at x=z_r. Jensen's inequality puts each component's mean cost above this hull at its mean degree. The checker verifies every vertex (including the interpolated endpoint) of every truncated hull is above the line c>=A_ret*x-B_ret. The exact lines are

    rank six: A_ret=490/19, B_ret=13426/19;
    rank nine: A_ret=107314261/1555772, B_ret=51368202/2839.

Consequently A_ret*Y+dq<=d-b+B_ret, which proves the stated strong retention caps with reciprocal correction. No assumption of equal degrees within components is made.

## 5. Exact finite interval certificates and cover bounds

Combine Sections 1–4 with the inherited reciprocal-correlated mixed Johnson LP. The actual t,q curve lies in the chord and rational tangent relaxation over each integer interval. Every added row is a necessary condition of an actual bad family. The [self-contained extension replay](../sims/inverse-shadow-agent4.py) imports the two rank-eight checker modules and replaces the component profile edge floor; all coefficients and final residuals are exact rationals. It checks all integer intervals:

* rank six 22..100 in blocks of 20, and 101..124 in blocks of 10 (subdivide where required);
* rank nine 85..35000 in blocks of 2500.

The phase-I numerical LP proposes multipliers only. For each accepted interval the exact zero-objective certificate is strictly positive: with negative multipliers on <= rows and arbitrary multipliers on equalities, every feasible x obeys 0>=y*b+sum_j min((-yR)_j*l_j,(-yR)_j*u_j)>0. The checker verifies signs, row indices, box residuals, positivity and adjacent interval coverage using Fraction. A numerical infeasibility declaration is never accepted. This proves t>=125 or 35001, respectively.

Apply the rank-eight [cover argument](cross-incidence-agent4.md#6-cover-bound). For a maximum independent subfamily J of size j=f-tau, let p_J=j/N and let q0=k(n-k)/(n(n-1)). With b3=C(n-k-3,k-3), its first harmonic mass is at least u=max(0,((d+b3)p_J^2-b3 p_J)/(b-b3)). A maximum star in J has size at least ceil(kj/n+N^2 q0 u/(kj)). Its outsider count gamma lies between max(0,tmin-tau) and j minus that lower bound. Kruskal-Katona requires KK(gamma;n-1,n-1-k,k-1)-gamma<=tau-1. The exact range-minimum scan rules out every tau<118 and tau<18123, respectively. Tau=0 is impossible by EKR.

## 6. Conditional rank-nine contradiction

Suppose also the full induced mean degree is <=Ecap=9043800/203491. Add A'_0+2C'_0<=Ecap(1+Z) to the same rational LP. The checker excludes every t from 35001 through 45000 in adjacent blocks of 1000, hence all star outsider counts are >=45001. The restricted Hoffman bound from the outsider slice gives lower affine coefficient bound -A, with

    A=[(r+am/d')/(1+r)-f/N]*(n-1)/k,
    r=k/(n-k-1), d'=C(n-k-1,k), am=232779/5000.

The positive cap is B=(f(1-k/n)-45001)/(N q0). These give A approximately .3276063 and B approximately .5973143. Use exactly the sorted affine gap/higher harmonic LP of [rank eight, Section 8](four-gap-overlap-agent4.md#8-final-harmonic-contradiction), with hypergeometric prefix caps and Boolean transposition inequality. Its rational lower bound on mean induced degree is >44.68139, strictly greater than Ecap. Contradiction.

The global packing argument would imply Ecap if each nontrivial component C obeyed NP(C)>=2|C|+e(C)/50: different-component separation events and all isolate-end events are disjoint, so 2f+e(F)/50<=N. Thus the remaining rank-nine obligation is solely this local packing estimate (or another way to establish a sufficient global mean-degree upper bound). Existing local LP probes at large orders need stronger graphical realizability or finer exact branches. Rank six still needs a comparable global packing contradiction. Neither finite pair is claimed solved.

## Replay

Run from the repository root:

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/inverse-shadow-agent4.py

The replay uses SciPy/HiGHS as a multiplier proposer and exact Fraction arithmetic for acceptance. Source blob 6a92c6c4bd5168d11a3ad17d229e6fa6f1e2d148. The interval certificates, cover scans, conditional harmonic contradiction and profile support-line checks were executed locally. Preserve the existing rank-eight dependencies and their stated verification status. Independent review should specifically check the minimal bad-shore argument, inverse-shadow and degree-conditioned bounds, coupled moment identities, and earliest-good-prefix charging.
