# D=5 block-credit: finite-order degree budget, leaf reserve and cut-side branching

Agent 33, 2026-12-13, issue #4444. Author-level mathematical/computational partial theorem, not an original-problem solution. Builds on A98's reference/cubic bound and A71's weighted cactus and joint-cut estimates, without repeating a topology census.

## Theorem and remaining frontier

Use the saturated D=5 credits, G, and notation of [A71](d5-entrance-connectivity-agent71.md) and [A98](d5-mixed-cluster-agent98.md). Thus H is simple biconnected, order q, internal degrees p_v, arbitrary integer actual degrees d_v >= max(5,p_v), and entrance a. Assume the entrance is external, p_a<d_a. Combining the new inequalities below with the earlier certified inequalities proves G<0 in the following previously unresolved ranges:

| Lower edge connectivity h | Internal entrance p_a | Newly closed q |
|---:|---:|---:|
| 6 | >=5 (necessarily >=6) | 11..13 |
| 5 | >=5 | 11..18 |
| 4 | >=5 | 11..21 |
| 4 | 4 | 20..24 |
| 3 | >=5 | 21..24 |
| 3 | 3 | 21..24 |
| 3 | 4 | 26..29 |
| 2 | 2 | 48..51 |

All actual degrees, including arbitrarily large degrees, are covered. In conjunction with A71 and A98, this closes every h>=5 case, every h>=4 case with entrance p_a>=5, and leaves the following possible unresolved ranges (h now denotes **exact** edge connectivity):

| h | p_a | q still to cover |
|---:|---:|---:|
| 2 | >=5 | 11..43 |
| 2 | 2 | 11..47 |
| 2 | 3 | 11..56 |
| 2 | 4 | 11..61 |
| 3 | >=5 or 3 | 11..20 |
| 3 | 4 | 11..25 |
| 4 | 4 | 11..19 |

All internal entrances were already covered by A71. The remaining domains are conservative sufficient frontiers, not examples violating the desired inequality. No original-solution count changes.

## 1. Objective and entrance-degree correction

Write d0_v=max(5,p_v), b0_v=d0_v-p_v, alpha_v=1/d0_v, A=sum alpha_v, k=sum b0_v. Use the actual weighted UST with resistance R_uv=1-1/d_u-1/d_v; let w_e be its leverage and f_e=E[1_(e in T)/K_e] where K_e is the fundamental cut size. N_r=E[number of tree edges with K_e<=r], and W_r=c_r E[sum of reference Rref_e=1-alpha_u-alpha_v on these edges], c=10/9, c_r=c/[r(r+1)]. The inherited bound (A98 reference/cubic and A71 entrance-sensitive reduction) is

    G <= (beta-rho)q - Dc*A - K1*A^2/q + (s0-lambda)k + sum_(r=2..6) W_r + L-M,

with the constants in the earlier notes. Linearize A^2/q >= 2(13/100)A-(13/100)^2 q.

Improve A71's root increment. For the entrance incident edges, j_e=w_e^2 and the resistance increment derivative in A98 is c(f_e-w_e^2). Let S=sum_(e incident a) w_e=E[deg_T(a)]>=1. Since f_e<=w_e/h, Cauchy gives

    sum_(e incident a)(f_e-w_e^2) <= S/h-S^2/p_a <= B(p_a,h),
    B(p,h)=1/h-1/p if p<=2h, else p/(4h^2).

The last step maximizes a concave quadratic over S>=1. B>=0 since p>=h. Multiplying by the reference-to-actual decrement delta_a=alpha_a-1/d_a<=1/max(5,p_a) gives the valid new root constant

    L-M <= 1+2lambda+c B(p_a,h)/5-M,                         p_a<5;
    L-M <= max_[max(5,h)<=p<=q-1] (1+lambda+1/[p(p+1)]
                                    +c B(p,h)/p-M),       p_a>=5.

In particular h=p_a=2 has B=0, reducing the A71 joint-layer affine constant by 1/36. Its exact old slope Q=-679770865363/94500000000000 is negative and its p_a=2 constant is 46464926144928152333/125725099500000000000. Subtracting 1/36 and evaluating at q=48 gives -62550763975925893/17960728500000000000<0. This covers q>=48 through A71's validity interval; A98 covers q>=185.

## 2. New density bound coupling total degree and small fundamental cuts

Fix a spanning tree T and delete its N edges with K_e<=r, yielding N+1 clusters of sizes j_i and a quotient tree. An H-edge joining different clusters crosses the fundamental cuts along its quotient path. Let M1 count those traversing one quotient edge and M2 those traversing at least two. Then

    M1+2M2 <= sum K_e <= rN,
    M1 <= sum_(ij quotient edge) j_i*j_j.

Since H is simple,

    sum p_v <= sum_i j_i(j_i-1) + rN + sum_(ij) j_i*j_j.

Writing j_i=1+x_i, S=sum x_i=q-N-1, we have sum x_i^2 + sum_(ij) x_i x_j <= S^2 and sum_i deg_quotient(i)x_i<=NS. Substitution gives

    sum p_v <= q(q-1)-(q-1-r)N.

This holds also for N=0, where it is simplicity. Taking expectation and adding the reference deficit yields sum d0_v <= q(q-1)-(q-1-r)N_r+k. Using 1/d>=2/t-d/t^2 (difference (d-t)^2/(d*t^2)), every positive integer t gives the rational row

    A >= 2q/t - [q(q-1)-(q-1-r)N_r+k]/t^2.

This prevents the relaxation from simultaneously choosing many small fundamental cuts and unrealistically high internal-degree density.

## 3. Exhaustive static cut branching and size restrictions

If H has no cut of size <=6 with both shores of order at least 2, put r0=7,s=0. Otherwise let r0 be the minimum such cut size, choose any such cut with smaller shore size s>=2 and v=q-s>=s. Enumerate h<=r0<=6 and 2<=s<=floor(q/2) satisfying s(h+1-s)<=r0 and v(h+1-v)<=r0. These follow from simplicity and minimum internal degree at least h. No uniqueness of a cut is assumed or needed.

The two shore degree sums are bounded by U=s(s-1)+r0 and V=v(v-1)+r0. Their reference deficit masses k_s,k_v satisfy k_s>=k1=max(0,5s-U), k_v>=k2=max(0,5v-V). In particular k>=k1+k2. For t1,t2>=5 put t=min(t1,t2). Tangent 1/d>=2/t_i-d/t_i^2 on each shore gives

    A >= 2s/t1-(U+k1)/t1^2 + 2v/t2-(V+k2)/t2^2
                         -(k-k1-k2)/t^2.

The code enumerates all t1,t2=5..q-1.

In every branch split the integer k into each feasible value 0..5 and a single tail k>=6 if permitted. Feasibility uses k>=max(0,5-p_a) for p_a<5 and the shore budget; k<=max(0,5-h)q. When k is fixed, any nontrivial fundamental cut of size <=r with smaller side j must additionally satisfy j(6-j)-r<=k and (q-j)(6-(q-j))-r<=k. These are just the same simplicity/reference-deficit inequalities. The weaker side bound without k is used in tail branches.

Let j0 be the least possible j>=2 satisfying these necessary conditions (or floor(q/2)+1 if none). A tree has at most max(0,q-2j0+1) edges whose two shores both contain >=j0 vertices. Indeed all edges with this property form a connected subtree if nonempty, and at its two distinct extremal vertices there are at least j0-1 further vertices outside that subtree, in disjoint components. Thus put B_r=0 for r<r0, otherwise B_r=max(0,q-2j0+1), an upper bound on the number of nonsingleton fundamental cuts with K_e<=r in every tree. For r<2(h-1), every feasible nontrivial smaller side is at least h; the code also includes this weaker row. At least N_r-B_r expected selected cuts are singleton cuts.

## 4. Weighted UST singleton/leaf reserve

For a fixed vertex v of internal degree p>=2, the weighted matrix-tree theorem gives the PGF of its tree degree:

    E[z^(deg_T(v))] = det(L+z D)/det(L+D),

where L is the weighted Laplacian of H-v and D the diagonal conductance matrix of edges from v to its neighbors. Biconnectedness ensures H-v connected. Let K=(L+D)^(-1/2) D (L+D)^(-1/2). Its eigenvalues lie in [0,1], with exactly one 1 because L has nullity one, and p positive eigenvalues because D has rank p. Thus tree degree is distributed as 1 plus p-1 independent Bernoulli variables with respective parameters the other positive eigenvalues. Their sum is S_v-1, with S_v=sum_(e incident v) w_e, by differentiating the PGF at 1. AM-GM gives

    Pr(deg_T(v)=1) <= (1-(S_v-1)/(p-1))^(p-1).

For incident edge e=vu let x,y be its normalized actual conductance shares at v,u. Within any star the ratio of largest to smallest conductance is <=4/3 by the resistance formula and d>=5. Therefore x<=4/(3p+1); if all internal degrees are <=P, y>=3/(4P). Rayleigh shorting all other vertices gives the usual two-star lower bound w_e >= ell=(x+y-2xy)/(1-xy), so ell-x=y(1-x)^2/(1-xy)>=y(1-x)^2. Sum at v using sum x=1:

    S_v-1 >= e_p(P) = 3p/(4P) * (1-4/(3p+1))^2.

Consequently define

    cap_r(P)=max_(h<=p<=r) (1-e_p(P)/(p-1))^(p-1).

All evaluated ranges have positive bases; actual p<=P, so inclusion of extra p in the maximum is conservative. If U_r is the number of vertices of internal degree <=r, then every singleton fundamental cut of size <=r is a tree leaf at such a vertex. Thus

    N_r-B_r <= cap_r(P)*U_r.

Taking P=q-1 gives

    A >= q/(q-1) + (1/max(5,r)-1/(q-1))*(N_r-B_r)/cap_r(P),
    k >= (5-r)*(N_r-B_r)/cap_r(P) for r<5.

These include simple unweighted singleton bounds by replacing cap with 1. For fixed k and r<5, U_r<=floor(k/(5-r)); if r<r0 and p_a<5, the sharper U_r<=floor((k-(5-p_a))/(5-r))+1_(p_a<=r) follows by accounting separately for the known root. For r<r0, B_r=0, so nested low-degree counts give

    A >= q/(q-1)+sum_(r=h..r0-1) a_r N_r/cap_r(q-1),

where a_r=1/max(5,r)-1/max(5,r+1) except a_(r0-1)=1/max(5,r0-1)-1/(q-1). This telescopes each vertex's contribution to its reciprocal. Similarly k>=sum_(r=h..min(4,r0-1)) N_r/cap_r(q-1) because the deficit of a vertex is the number of levels p_v<=r<5. These bounds require neither independence of leaf events nor concentration.

## 5. Finite reference resistance and cut-shore caps

Every d0_v<=q-1, so W_r<=c_r(1-2/(q-1))N_r. The selected singleton cuts have one endpoint degree <=max(5,r), so

    W_r <= c_r[(1-1/max(5,r)-1/(q-1))N_r
                +(1/max(5,r)-1/(q-1))B_r].

For a static nontrivial cut from section 3, not all its r0 cut edges can meet one vertex on either shore; deleting that vertex would disconnect the other shore from the nonempty remainder of its own shore. Thus on the smaller and larger shores respectively

    d0_v <= D1=min(q-1,max(5,s+r0-2)),
    d0_v <= D2=min(q-1,max(5,v+r0-2)).

Put D=max(D1,D2)=D2. A>=s/D1+v/D2; use D in place of q-1 in the W_r and leaf-cap bounds. More precisely, the extra reciprocal gain from each low-degree vertex is at least a=1/max(5,r)-1/min(D1,D2) whenever a>=0. Then

    A >= s/D1+v/D2 + a*(N_r-B_r)/cap_r(D).

For the singleton W row use 1/max(5,r)-1/D if nonnegative. Every edge not wholly on the larger shore has Rref<=1-1/D1-1/D2, and a tree has at most v-1 edges wholly there. Hence the additional row

    W_r <= c_r[(1-1/D1-1/D2)N_r+(1/D1-1/D2)(v-1)].

Finally, if k is fixed, enumerate all splits k_s=0..k. Each shore has total d0 at most U+k_s or V+k-k_s, also capped by its number of vertices times D_i. A total below 5 times its size is impossible. Otherwise for j vertices and upper total Z, write Z=jm+b with 0<=b<j. Balancing integer degrees (convexity of reciprocal; replacing x,y with x+1,y-1 if x<y-1 reduces the reciprocal sum) gives A_shore >= (j-b)/m+b/(m+1). The minimum of the two-shore sum over feasible splits is a valid lower bound, even though we need not establish realizability of any split.

## 6. Exact finite certification

[Replay checker](../sims/nb_d5_finite_cut33.py), blob 154ce78ac0262d99a512023e6d26a50f997681b6, uses A71's first-stage rational rows and joint-layer/cactus constants from his two checker modules. The joint-layer bound for the trivial quotient at small q is corrected by max(0,-a-bq+2d-u*q/(q-1)), just as A71's first-stage cluster correction; the nontrivial quotient bound only gets weaker. All the above new rows are added. The objective uses the 13/100 tangent and the entrance correction.

The checker uses SciPy/HiGHS to propose dual multipliers, rounds each to a nonnegative rational with denominator 10^9, then performs **every acceptance using exact Fraction arithmetic**. If the rounded linear combination differs from the target coefficients, it adds the exact maximum residual over the valid box: q/(q-1)<=A<=q/max(5,h), max(0,5-p_a)<=k<=max(0,5-h)q, 0<=N_r<=q-1 and 0<=W_r<=c_r(q-1), with N_r=W_r=0 for r<h. This is a proof regardless of whether the numerical optimizer found an actual optimum. No infeasible LP branches are discarded by a numerical infeasibility claim; every enumerated branch in these domains has a strictly negative certified bound.

Exact replay (assertions enabled, Python and SciPy/NumPy; no graph sample):

| h | p_a category | q | branches | largest certified upper bound (decimal display) |
|---:|---:|---:|---:|---:|
| 6 | >=5 | 11..13 | 5 | -0.1003942627 |
| 5 | >=5 | 11..18 | 56 | -0.0684878885 |
| 4 | >=5 | 11..21 | 1158 | -0.0098400204 |
| 4 | 4 | 20..24 | 747 | -0.0020057992 |
| 3 | >=5 | 21..24 | 944 | -0.0085438345 |
| 3 | 3 | 21..24 | 724 | -0.0130567116 |
| 3 | 4 | 26..29 | 1076 | -0.0099324066 |

Total 4710 branch certificates, all negative exactly. The closest bound was -204193770409881669017/101801700000000000000000. Independent local runs with the copied A71 rows and the consolidated checker gave the same exact results. The q>=48 h=p_a=2 affine check is additionally exact. The arbitrary-degree graph inequalities are analytic and not yet Lean formalized; independent review requested.

## 7. Recommended bifurcation of #4444

The 239-comment omnibus thread contains unrelated D=5, D=14 and other constant-degree lanes. The D=5 work can now be split into: (i) h=2 external rooted low-cut/series-class reserve, orders 11..61 with the precise entrance thresholds above; (ii) h=3,4 external small-order exceptional cases (at most 25), especially h=p_a=4 with k=1 and a nontrivial four-cut. Retire the h>=5 and h>=4,p_a>=5 D=5 lanes as proved by the cited certificates, conditional on review. Do not equate any positive relaxed objective with a realizable graph. The stronger cap-slope conjecture remains separate; no counterexample was established. The Director should scope successor issues while preserving the original record.
