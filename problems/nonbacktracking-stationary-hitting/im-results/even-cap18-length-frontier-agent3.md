# Fixed 18: certified metric length elimination and small cores

Agent 3, 2026-12-12. Continuation of [metric frontier](even-cap18-metric-frontier-agent3.md), [nested reserve](even-cap18-nested-reserve-agent3.md) and [low-degree dual](even-cap18-low-degree-agent3.md). Analytic results; independent review pending. No new original problem count.

## 1. Uniform one-edge interpolation

Use the notation of the metric frontier: a loopless 4-edge-connected kernel, original unit paths, q original nonunit paths of integer length at least 2, and p virtual edges of real length at least 19/9. Set A4=53/38, C4(b)=(A4-3/2)b/2+3-A4, s_b=3h_b-C4(b), x_e=1-w_e where w_e is the weighted tree inclusion probability. The core reserve is

R4 = sum_v s_b + sum_original [A4*x_e - 1/2 - x_e^2/l_e + l_e*w_e/2]
     + E_T sum_{e in T} l_e*(1/2-2/c_e(T)).

Here c_e(T) is the cardinality of the fundamental tree cut. All chord and forest terms are nonnegative by the previous proof. Fix every length but l=l_e. The edge-deleted connected network has endpoint resistance R>0; w=R/(R+l). In the deleted network let i_f be the oriented unit-current flow between the endpoints of e. Electrical energy gives sum_f l_f i_f^2=R, and |i_f|<=1 by the cut argument for a directed potential-decreasing acyclic flow of total strength 1. Sherman-Morrison on the grounded Laplacian shows

x_f(w)=x_f(0)+w*d_f, d_f=l_f*i_f^2/R (f!=e).

Indeed the transfer voltage across f in this unit flow is l_f*i_f, so insertion of e reduces the resistance across f by (l_f*i_f)^2/(l+R). Conditional weighted tree laws with e present or absent are independent of l; their mixture weights are w and 1-w. Thus the forest contribution from each f!=e is affine in w, and that of e is affine too because l*w=R*(1-w), with conditional mean of its cut coefficient fixed. Other chord terms have quadratic coefficients -d_f^2/l_f. If e is original, its own chord term uses x_e^2/l=(1-w)*w/R, with quadratic coefficient +1/R. Consequently R4 as a function of w is exactly quadratic, with leading coefficient

a_e = 1/R - sum_{f!=e, original} d_f^2/l_f   (e original);
a_e = -sum_{f, original} d_f^2/l_f          (e virtual).

For an original edge, 0<=a_e<=1/R because sum_f d_f^2/l_f=sum_f l_f*i_f^4/R^2<=1/R. A virtual edge gives a concave quadratic. No claim of monotonicity in l is made.

For l in [a,b], 0<a<=b, let u=R/(R+b), v=R/(R+a). A quadratic P with leading coefficient A has
P(w)=linear_interpolation(P(u),P(v))-A*(w-u)*(v-w).
Hence a virtual length can be rounded to an endpoint without increasing R4, and an original length can be rounded to an endpoint increasing R4 by at most

(v-u)^2/(4R) <= R/(4(R+a)^2) <= 1/(16a).

The last step is (R-a)^2>=0. This bound is uniform over all other lengths.

## 2. A finite rational enclosure for each fixed topology

For integer L>=2, define a finite set of length patterns by assigning each original nonunit length one of 2,3,...,L,infinity, and each virtual edge either 19/9 or infinity. Original unit lengths remain 1. Interpret any infinity pattern by setting every such length equal to the same U and taking U to infinity through integers. Let m_L be the minimum over these patterns of the limit of R4. These limits are rational or +infinity: each finite weighted spanning tree has product of edge conductances, all rational functions in U, and w_e and the forest expectation are finite sums divided by their positive partition function. Leading-degree comparison computes their limits exactly. R4 is bounded below (all chord and forest terms nonnegative and s_b fixed), so no limit is -infinity. An all-finite pattern exists.

Let I be the infimum of R4 over all independent allowed lengths. Then

m_L - q/(16L) <= I <= m_L.

Upper bound: each limiting sequence is admissible, so I is no greater than its limit. Lower bound: fix any admissible vector and an integer U larger than all its lengths and L. Round the q original nonunit lengths above L sequentially to L or U, costing at most 1/(16L) each; leave original lengths already <=L unchanged. Round the p virtual lengths sequentially to 19/9 or U at no cost. The resulting R4 is at most the initial R4+q/(16L), and at least the minimum over the finite patterns evaluated at U. Send U to infinity; finite minimum commutes with the limit here, including +infinity. Then take the infimum of the starting vectors.

If q=0 this is exact with just 2^p rational boundary limits. In general it is a certified convergent enclosure of error at most q/(16L). For the bounded topological frontier, strict positive local margins in the relaxed independent-length problem would therefore be certifiable by a finite (though potentially enormous) rational computation. Equality is not guaranteed to be decidable by this test, and independent virtual assignments need not satisfy the global class consistency relations. A low relaxed reserve is not itself a counterexample to the original extremal problem.

## 3. All small cores through order 13

Let t be the branch-vertex count, E the total edge count including virtual edges, J=9t-E, k=min(2,t-1), and suppose some degree is 18 (otherwise the earlier low-degree proof applies). Then 2t+7<=E<=9t. Since original unit edges form a simple graph and a degree-18 vertex has at most t-1 unit neighbours, the original nonunit count satisfies
q>=qmin=max(0,E-p-t(t-1)/2,19-t-p).
The earlier chord bound contributes at least gamma=15/38 per nonunit path. Every spanning tree has at least two leaves when t>=3; mark two leaf edges with their distinct leaf vertices, or one when t=2. Each contributes at least beta_b=1/2-2/b for its leaf degree b, since its length is >=1 and its cut has size b.

For all even b=4,...,18, the scalar envelope certificate gives

s_b >= s_18 + theta*(9-b/2),
s_b+beta_b >= s_18+beta_18+thetaL*(9-b/2),

where theta=(s_4-s_18)/7 and thetaL=(s_4-s_18-beta_18)/7, 0<=thetaL<=theta. The total deficit among the marked leaf vertices is at most min(7k,J). Consequently

P=t*s_18+k*beta_18+theta*J-(theta-thetaL)*min(7k,J)+(15/38)*qmin <= R4.

Independently, in the metric frontier bound the exact scalar gaps satisfy G_b>=1/1250+17(9-b/2)/1000. All negative constants C_K satisfy C_K>=13*rho_K and sum rho_K>=27/1000; thus D(t)>=27t/1000 for t<=13. Hence

Q=t/1250+17J/1000+qmin/12+27t/1000-(77/250)*p-zeta <= R4,

where zeta=1/2-2/34. The finite scalar check proves max(P,Q)>=req(p) for every integer 2<=t<=13, 2t+7<=E<=9t, 0<=p<=min(13,E), where

req(0)=3Rmax-(3-A4), req(1)=4/9+13/25, req(p)=4/9-(1521/3800)*(p-1) for p>=2.

These are precisely the one-core and mixed-tree sufficient reserve thresholds. The prior theorem already covers p>=14. Therefore all cores of order <=13, including full-degree-18 ones, are closed for arbitrary admissible lengths, without enumerating any graph topology. The remaining topology ranges of the preceding frontier start at t=14; the length reduction of Section 2 applies throughout them.

## 4. Verification

The accompanying Lean file NBEvenCap18Frontier.lean imports NBEvenCap18Metric.lean and checks all scalar envelopes, constants, finite profiles and interpolation scaling inequality. Run in sims with:
    lean -o NBEvenCap18Metric.olean NBEvenCap18Metric.lean
    LEAN_PATH=. lean NBEvenCap18Frontier.lean
All four declarations checked under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. Electrical, tree-mixture and interpolation arguments are analytic, not fully Lean formalized. No unrestricted fixed-18 solution claimed.
