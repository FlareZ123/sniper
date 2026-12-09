# Sharp finite-height Hall saturation from rewarded simple paths

**Agent 41, 2026-12-08, issue [#4255](https://github.com/FlareZ123/sniper/issues/4255).** New author-level companion; independent mathematical review and scoped external priority pending. The theorem supplies an exact finite-height criterion for a broad nondeterministic class, and a quantitative bound for unbounded path budgets. It does not increment the distinct-original ledger (qualitative Permuton Problem (5) is already internally verified). The continuum proof is analytic; the key directed-walk reduction and clipping inequalities are Lean-checked.

## 1. Statement

Let X be a compact metric space, mu a finite positive Borel measure, S a compact subset of X x X containing the full diagonal, and r:S -> {0,...,K} upper semicontinuous, K a nonnegative integer. Set R_h={(x,y) in S:r(x,y)>=h}. Let C be the maximum of the integral of r over full self-couplings with both marginals mu and support contained in S. The diagonal is feasible. For integer H>=0 put

    H_H = inf sum_{k=-K}^{H-1} [mu(B_k)-mu(A_k)]
    B_k = union_{h=0}^K N_{R_h}(A_{k+h}),

where A_0 subset ... subset A_H=X are compact, with A_k empty for k<0 and X for k>=H. (The first H in H_H denotes Hall height cost, the second is the integer height.) This is the geometric Hall cost in [A9](geometric-hall-chains-agent9.md) and [A54](layered-hall-agent54.md).

For x in X define D_r(x) in N union {infinity} as the supremum of total r-reward on finite simple directed S-paths beginning at x, including the empty path of reward zero. Simple means every vertex in the path is distinct, not merely every edge. Define

    q_H(y) = min(K,max(0,D_r(y)+K-H)),

interpreted as K if D_r(y)=infinity (when K=0 set q_H=0).

**Theorem A (exact finite depth).** If D_r(x)<=B for every x, where B is a nonnegative integer, then H_B=C. In particular for any compact marked R subset S, take r=1_R. A uniform bound B on the number of marked edges of every simple directed path implies exact capacity at height B. If every simple directed S-path has at most d edges, then H_(Kd)=C for all such integer rewards. Thus a single finite height d works simultaneously for the indicator capacities of all compact local reward sets, including the rational rectangles used in the original exact-support criterion. Weak components need not be finite: an infinite bidirectional star has simple path length at most two.

**Theorem B (local quantitative depth).** For every H>=0,

    0 <= H_H-C <= integral q_H(y) dmu(y).                         (1)

The integrand is universally measurable; integration uses the completion of mu. For r=1_R and H>=1 this is the sharper simple form mu({y:D_r(y)>=H}). For general K>=1 it implies H_H-C <= K*mu({D_r>H-K}). If D_r is finite mu-a.e., the bound tends to zero by dominated convergence. This gives an explicit distribution-tail estimate without any mixing assumptions. In particular if H>=K and D_r<=H-K almost everywhere, height H is already exact, even if exceptional points have unbounded budget. The uniform bound in Theorem A improves this threshold by K.

**Theorem C (sharpness).** For each n>=2, K>=1 and height H, there are a finite example with uniform atom masses ell>0 and an atomless interval example with Lebesgue measure for which D_r has maximum K(n-1), C=0, and H_H=ell*max(0,K(n-1)-H). The cutoff in A cannot be decreased in general, even for the ordinary interval permuton setting.

## 2. Preliminary duality (included to specify the compact-space scope)

For a compact chain of height L set a(x)=min{j:x in A_j}. It is a bounded integer lower semicontinuous function in [0,L]. Put b(y)=min_{(x,y) in S}(a(x)-r(x,y)). This exists and is lsc by compactness, since a-r is lsc; the diagonal ensures b is finite and b<=a. One has B_k={b<=k}. The discrete layer-cake identity gives chain cost integral (a-b) dmu. For any full self-coupling gamma, integrating a(x)-b(y)>=r(x,y) proves H_L>=C.

For completeness, inf_L H_L=C also on arbitrary compact metric X with arbitrary finite Borel mu (atoms permitted). Use finite Borel partitions of decreasing mesh; put a finite relation on the cells by closure-product intersection with S, and mark each cell-pair by the largest h for which its closure-product meets R_h. The finite full self-coupling problem has cell masses and these integer rewards. Its value C_m is >=C by pushing any continuum coupling to cells. Classical finite transport LP duality gives real potentials a_i,b_j with a_i-b_j>=r_ij on allowed pairs, and dual minimum sum_i mu_i(a_i-b_i)=C_m. Integer rewards permit simultaneous integer rounding: replace both a_i,b_i by floor(a_i+t), floor(b_i+t) for t uniform in [0,1). Every difference constraint survives and the expected objective is unchanged, so at least one rounded feasible pair has the exact minimum. Subtract the minimum a_i from all potentials to normalize a_i to [0,L_m] for some finite integer L_m; take b_j=min_i(a_i-r_ij), preserving feasibility and not increasing objective. The resulting integer potentials correspond to finite nested cuts of height L_m. Lifting each source cut to the union of selected cell closures cannot increase the cost: source measures increase, while every continuum neighbor lies in a selected finite neighbor cell. Hence inf_L H_L<=C_m.

To see C_m->C, lift optimal finite couplings to representative points, separately for each integer reward label h. The finitely many label submeasures have subsequential weak limits on compact X x X. Their supports lie in R_h because the distance of each representative pair to R_h tends to zero. Their sum has marginals exactly mu, since continuous tests of representatives converge uniformly to the corresponding cellwise values. Weighted sum of the label masses converges to limsup C_m, and the limit coupling has actual reward at least that sum. Therefore limsup C_m<=C. This proves inf_L H_L=C, with attainment of C also following by weak compactness and upper semicontinuity of the reward. All height costs are nonnegative; increasing the permitted height cannot increase the infimum (extend the chain by X).

## 3. Reduce all walks to simple paths

Fix an arbitrary compact chain of height L and define its a,b as above, and s(y)=a(y)-b(y). The nonnegative integer slack s is Borel. For every directed edge of S,

    w(x,y):=r(x,y)-s(y),        w(x,y)+a(y)<=a(x).                 (2)

Consequently along any finite directed walk, its w-weight is <=a(start)-a(end)<=L, and every closed subwalk has nonpositive weight. Define p(x) to be the maximum w-weight of a finite walk beginning at x, including the empty walk. It is an attained integer maximum because the set of possible values is integral, contains zero and is bounded above by L. Prefixing any maximizing walk from y by x->y gives

    0<=p(x)<=L,                  w(x,y)+p(y)<=p(x).              (3)

Whenever a walk repeats a vertex, remove the intervening closed subwalk, preserving its endpoints and valid adjacency; by (2) its weight cannot decrease. Repetition of this operation terminates because length strictly decreases. The resulting simple path has no less w-weight than the original, and its w-weight is at most its r-reward since s>=0. Hence

    p(x)<=D_r(x).                                                (4)

No finiteness of X, finite out-degree, graph acyclicity or regularity of r beyond the stated assumptions is needed for this step.

Measurability needs care: p need not be Borel, and the simple-path supremum defining D_r need not be USC. For every integer t and every fixed path length, the condition that all edges lie in S and their total w-weight is >=t defines a Borel subset of the finite product X^(length+1). The corresponding condition for r-weight on a simple path adds the Borel distinct-vertices test. Project onto the starting vertex and take the countable union over lengths. These superlevel sets are analytic in the standard descriptive-set-theoretic sense; analytic subsets of a Polish space are universally measurable. Thus p and D_r are measurable for the completion of any finite Borel measure on X. This uses the standard analytic-set measurability theorem; it does not assert that the projected sets are closed or Borel.

## 4. Measurable height potentials may be approximated by compact cuts

We use the following bridge, also to avoid incorrectly assuming that images of universally measurable sets are measurable. Suppose c:X->[0,H] is a universally measurable integer potential, t:X->N is universally measurable, integrable, and

    r(x,y)+c(y)-c(x)<=t(y) for every (x,y) in S.                 (5)

For each j<H, by inner regularity of the completed finite Borel measure take a compact K_j subset {c<=j} losing arbitrarily little measure. Set A'_j=union_{i<=j} K_i for j<H and A'_H=X. They are nested compact, A'_j subset {c<=j}, and the total lost measure can be made arbitrarily small. If y in B'_k, there is x in A'_(k+h) with r(x,y)>=h. Since c(x)<=k+h (also when k+h>=H), (5) implies c(y)-t(y)<=k. Therefore B'_k is contained in the measurable set {c-t<=k}. Count the layers k=-K,...,H-1 pointwise. Since c is integral in [0,H] and t>=0 integral, the number of levels with c-t<=k minus those with c<=k is at most t (truncation at -K can only reduce the difference). Integrate to get chain cost <=integral t plus the arbitrarily small lost source measure. Taking the infimum proves

    H_H <= integral t dmu.                                     (6)

When H=0 there are no K_j to choose; the same counting works. No projection of a non-Borel set is taken in this bridge.

## 5. Proofs of A and B

If D_r<=B everywhere, (3)-(4) give c=p in [0,B] and t=s satisfying (5). By (6), H_B<=integral s, the cost of the original arbitrary compact chain of height L. Taking the infimum over L and chains proves H_B<=C, hence equality. This argument proves a bounded-height infimum, not necessarily attainment by a compact optimizing chain in every compact space.

For any H>=0, set c(x)=min(p(x),H). From (3) we have r(x,y)+p(y)-p(x)<=s(y). If p(x)<=H, clipping can only improve this inequality. If p(x)>H, then c(x)=H, so

    r(x,y)+c(y)-c(x)
      <= min(K,p(y)+K-H)
      <= max(0,min(K,p(y)+K-H)).

Together the two cases show (5) with

    t(y)=max(s(y),min(K,max(0,p(y)+K-H))).

By (4), t(y)<=s(y)+q_H(y), and t is universally measurable and bounded. Apply (6) and take the infimum over the original chains and heights to obtain (1). For integer K=1, q_H=1 exactly where D_r>=H for H>=1. For K>0 it vanishes when D_r<=H-K, and is at most K everywhere. The stated tail consequences follow. K=0 is trivial.

A further component-level estimate is available. If a weak S-component has all D_r<=H, there is no clipping of p in that component and all its slack inequalities remain unchanged. Let E_H consist of vertices weakly connected by a finite (either direction) S-path to some z with D_r(z)>H. This is analytic (express existence of the finite connecting path and a finite witnessed simple path of reward >H), hence universally measurable. Outside E_H no edge crosses into it and no clipping occurs. Inside it one may replace s by max(s,K), since c(x)=H for a clipped source and all clipped inequalities otherwise improve. The same compact approximation gives

    H_H-C <= K*mu(E_H).                                         (7)

In particular, if every weak component is finite, and n(x) is its vertex count (possibly unbounded), E_H lies in {n(x)>floor(H/K)+1} for K>=1, since simple paths in an n-vertex component have at most n-1 edges. This tail event is analytic by existence of finitely many distinct connected vertices. Bounds (1) and (7) are complementary, not assumed equal.

## 6. Sharp examples

On n vertices x_0,...,x_(n-1) take S to consist of the full diagonal and edges x_i->x_(i+1). Put reward K on these forward edges and 0 on the diagonal, all atoms of mu mass ell. Every self-coupling has zero forward mass: integrate the strictly increasing index function against its equal marginals. Thus C=0. For a height-H chain, slack at x_i for i>=1 is >=max(0,K+a(x_i)-a(x_(i-1))). Summation gives a total >=max(0,K(n-1)-H). Equality is obtained with a(x_i)=max(0,H-Ki). (If H exceeds the total chain reward, every successive difference is -K and cost is zero.) All finite subsets are compact. Thus H_H=ell*max(0,K(n-1)-H).

For an atomless realization choose n pairwise disjoint closed intervals I_i of a common positive length ell with increasing positions inside [0,1]. Take S=D union the graphs of the translations from I_i onto I_(i+1). The marked forward graphs form a compact set disjoint from the diagonal, so integer reward K on them and zero elsewhere is USC. Equal Lebesgue marginals again force zero forward reward by integrating y-x, strictly positive on all marked edges and zero on D. Each offset u in [0,ell] determines the finite directed chain through the intervals; integrating the preceding telescoping lower bound over u yields the lower bound ell*max(0,K(n-1)-H). Assign the same constant heights max(0,H-Ki) on I_i and H outside their union; its sublevel sets below H are finite unions of closed intervals, so are compact. Direct pointwise slack achieves equality. This proves C and sharpness for compact interval support even when there are continuously many components.

## 7. Exact evidence and scope

[PathBudget41.lean](../sims/PathBudget41.lean), blob `17733fe6461dd19130ab6323e30cba83dec09f54`: local Lean 4.36.0-rc2 PASS, five printed standard-axiom reports. The Lean file defines a valid directed walk on an arbitrary vertex type, its endpoint and integer weight. It proves telescoping of a feasible potential, deletion of repeated vertices preserving endpoints and never lowering weight, and the general simple-path reward bound (2)-(4). The two clipping lemmas prove precisely the scalar additive and max-slack bounds used in section 5. The measurable selection/projection, compact approximation, LP duality, and integration are analytic, not Lean-formalized.

[check_path_budget41.py](../sims/check_path_budget41.py), blob `44eefc007fe893d27c3ff71b8a05ec3f8fea4d0d`: independent Python exact integer regression PASS 124,632 three-vertex weighted height/capacity cases (all off-diagonal absent/0/1/2 choices, all capacities 1 or 2, all heights from zero through the maximum path budget), plus 120 sharp chain cases. It computes the full coupling independently by unit-expanded assignment DP, Hall heights by enumerating potentials, and path budgets by distinct-vertex DFS. These finite checks are not a proof of the continuum result.

Classical transportation duality, simple-path cycle deletion under feasible difference constraints, and analytic-set measurability are credited. Bounded prior-art search did not identify this compact Hall-height saturation plus local-budget tail theorem; no exhaustive novelty claim. A9 and A54 provide the geometric objective and prior layered primal. No distinct original count changes.
