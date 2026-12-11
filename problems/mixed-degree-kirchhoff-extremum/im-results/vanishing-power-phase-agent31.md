# Vanishing-power mixed degree–Kirchhoff index: sharp asymptotics and a barbell–broom transition

Agent31, 2026-12-11. Author-level complete companion theorem; independent mathematical review and scoped priority pending. The verified original p=1 conjecture and the fixed-p companion are separate and are not recounted.

**Concurrent-work credit (03:18 UTC):** A27 independently published the finite-lambda leading crossover during this investigation, exact manuscript blob b6f1a6233fcd3bc4580aa7f7076680f42fff7069. His theorem covers the broader relative leading estimate M/n^3=F(2 cosh lambda)+o(cosh lambda) for arbitrary p_n→0. Theorem A below independently corroborates that overlap (with a uniform bounded-lambda estimate and new degree-exponent stability). The principal distinct advance here is Theorem B: absolute o(1) normalized error, the p n^p critical phase transition, and its moderately supercritical continuation. The sharper upper bound retains actual cluster-size degree caps, removes leaves from path mass, and exploits the one-sided low-label replacement; A27's relative bound alone cannot resolve this correction. No duplicate theorem/solution count for the common leading result.

## 1. Statements

For a connected simple graph of order n≥2, write d_v for its degrees, R for unit-edge effective resistance, and

I_p(G)=sum_(u,v) (d_u/d_v)^p R(u,v), M_p(n)=max_G I_p(G).

The sum is over ordered pairs (equivalently over unordered pairs with symmetric ratio sum). All logarithms are natural. Put lambda=p log n, W=n^p, C_lambda=cosh(lambda).

**Theorem A (finite logarithmic scale).** For nonnegative p=p_n with lambda_n→lambda_* in [0,infinity),

M_p(n)/n^3 → F_{cosh(lambda_*)}(s_*),

where

F_C(s)=s^3/3+C(1-s)s^2+(1-s)^2 s/2,
delta=C-1,
s_*=(2delta+sqrt(4delta^2+6delta+1))/(1+6delta).

The maximizer s_* of F_C on [0,1] is unique, equals 1 at lambda_*=0, and otherwise lies strictly between 2/3 and 1. Two cliques of asymptotically equal sizes (1-s_*)n/2 joined by a path of s_* n intermediate vertices attain the limit. At lambda_*=0 use the path. More precisely, for lambda_n≤A fixed, the error in replacing M_p(n)/n^3 by max_s F_{cosh(lambda_n)}(s) is O_A(log log n/log n).

**Theorem B (critical and moderately supercritical scale).** Suppose p=p_n→0, W=n^p→infinity, and p^2 log n→0. Define

beta=2^(-p), c=1-beta/2, a=(p+1)/(p+3), b=1/((p+3)c),
C(p)=a^(p+1)c b^2, theta_n=p W.

Then the unrestricted maximum satisfies

M_p(n)/n^3 = C(p) W + 8/81
             + max(0, 1/27 - (2 log 2/27) theta_n) + o(1).

In particular, when theta_n→theta finite, the additive coefficient after C(p)W is 11/81-(2 log 2/27)theta for theta<1/(2 log 2), and 8/81 for theta>1/(2 log 2). The balanced two-clique barbell attains it in the first regime; a clique–path–terminal-star broom with sizes a n, b n, (1-a-b)n attains it in the second. Both do at equality. When theta_n→infinity under the hypotheses, the coefficient is 8/81. This is a sharp transition of the *asymptotically optimizing families and maximum value*, not an exact finite-n graph-isomorphism classification. The assumption p^2 log n→0 is automatic when theta_n is bounded and W→infinity; it is retained for the moderately supercritical regime.

For comparison, C(0)=2/27 and C'(0)=-(2/27)log 6. Thus for theta_n→theta finite the same formula relative to the simpler leading term (2/27)W has constant

8/81-(2 theta/27)log 6 + (2/27)max(0,1/2-theta log 2).

The finite-lambda answer has small-lambda gain lambda^4/8+O(lambda^6) over 1/3 and large-lambda expansion (4/27)cosh(lambda)+11/81+O(1/cosh(lambda)).

**Stability of degree exponents for Theorem A.** If lambda_* >0 and I_p(G_n)/n^3 approaches the sharp limit, the empirical distribution of log d_v/log n converges weakly to s_* delta_0+(1-s_*)delta_1. This is a degree-exponent distribution theorem, not a claim that the actual maximizing graph is a unique barbell.

## 2. A weighted tree-to-path lemma

For a finite set V of m vertices and arbitrary fixed symmetric nonnegative pair costs q_uv, every tree T on V admits a path P on V with sum_(u<v) q_uv dist_T(u,v) ≤ sum_(u<v) q_uv dist_P(u,v). No product-weight assumption.

If T is not a path, choose v of degree at least 3, a branch B of T-v, and two other branches A,C. Write q(B,S) for the total pair cost between B and S. At least one of A,C, say A, satisfies q(B,A)≤q(B,V minus (A union B)), because A,C are disjoint. Choose any leaf z of T in A; detach the edge joining v to the first vertex of B and reattach B by joining that vertex to z. Distances within B or its complement are unchanged. For B-to-(V minus (A union B)) they increase by D=dist_T(v,z). For B-to-A they decrease by at most D, by the triangle inequality. Hence total objective does not decrease. Vertex z stops being a leaf, v remains nonleaf, all other degrees except these remain unchanged. The number of leaves decreases by one. Repeat until a path. Cases m≤2 are trivial. For a connected graph, any spanning tree gives an initial upper bound on distances, so the lemma applies to arbitrary connected quotient graphs.

## 3. Contraction of high-degree neighborhoods with degree caps

Fix integer T≥3. Call a vertex high if d_v≥T. Let K be the spanning subgraph with precisely the edges of G incident to at least one high vertex. Its nontrivial components contain all neighbors of each of their high vertices and have size s≥T+1. There are q≤n/(T+1) such components. All remaining vertices are isolated in K, of degree <T in G, with no high neighbor.

Each nontrivial component S has internal graph-distance diameter at most 8s/(T+1). Indeed on a shortest K-path of length ell, each consecutive pair has a high endpoint. Partition its vertex sequence into blocks of four; select a high vertex among the first two of each complete block. Distinct selected vertices have K-distance ≥3 because their path subsegment is geodesic. Their closed K-neighborhoods are disjoint, each of size ≥T+1 and lying in S. Therefore floor((ell+1)/4)(T+1)≤s, whence ell≤4s/(T+1)+3≤8s/(T+1).

For n≥3, every leaf's unique neighbor is a nonleaf. Merge each leaf not already in a nontrivial K-component into the group containing its neighbor. If that neighbor was isolated in K, form a group consisting of this low-degree nonleaf and its adjacent leaves (possibly none). The groups partition V. There are q high groups, each enlarged K-component; all other groups contain one nonleaf center and its leaves. For a high group of size s', EVERY vertex's original degree is ≤s'-1: for high vertices all original neighbors lie in the initial component, for other vertices d<T≤s'-1. The diameter of an enlarged K-component is at most its old bound plus 2. For a low group all intergroup edges are incident to its center; its leaves have no external edges.

Contract groups to vertices of a connected simple quotient Q, deleting loops and parallel edges. Lift a shortest quotient path using paths inside each visited group. Each high group is visited at most once and their total internal-diameter overhead is ≤10n/(T+1). Low groups contribute zero internal overhead except for original endpoints that are leaves (at most 2 altogether). Thus for all original pairs, including same-group pairs,

R_G(u,v) ≤ dist_G(u,v) ≤ dist_Q(group(u),group(v))+10n/(T+1)+2.

The first inequality follows by sending unit electrical flow along a shortest path (Thomson's principle). Put z_v=p log d_v. By symmetry I_p(G)=sum_(u,v) cosh(z_u-z_v) R_G(u,v). The quotient objective has fixed nonnegative symmetric group-pair weights obtained by summing the cosh weights of all pairs across the groups. Apply the spanning-tree upper bound and §2. For a low group put its one center at its position on the resulting path, and its leaves at the same position; high-group vertices likewise share their group position. Reindex positions by number of low groups strictly preceding the group, divided by n. If k low groups occur, all coordinates lie in [0,L], L=k/n. Each center is at j/n, j=0,...,k-1. The path-distance/n changes by at most q/n. Write each vertex as an atom of mass 1/n and original label z_v. The normalized I_p(G)/n^3 is bounded above by the ordered-pair energy

E = integral integral |x-y| cosh(z-z') dmu(x,z) dmu(y,z')

plus O(cosh(lambda)(1/T+1/n)), with absolute implied constant.

## 4. A one-sided replacement and the four-corner relaxation

Each low center has degree between 2 and T-1. Replace all its labels by y0=p log 2. This is an upper-bound relaxation with error at most cosh(p log T)-1, NOT multiplied by W. To see it, a pair of centers originally has label difference in absolute value ≤p log T; both become y0. For a center with y0≤y≤p log T and another unchanged label z≥0, if z≥y, then cosh(z-y0)≥cosh(z-y). If z<y, the old cosh is ≤cosh(p log T) and the new cosh is ≥1. All distances in the reindexed path are at most 1, total pair mass 1. This proves the claimed one-sided error. Replace each low-center atom at j/n by Lebesgue measure on [j/n,(j+1)/n], with common label y0. Displacements are at most 1/n, costing at most 2cosh(lambda)/n.

We now have uniform Lebesgue path mass on [0,L], additional leaf atoms (label 0) of the low groups, and high-group atoms. Move each high group AS A WHOLE to one of the endpoints 0,L; all its member labels are unchanged. The energy as a function of its common coordinate is convex (distances to all other atoms and the uniform path are convex, and internal distances are zero). Choose the better endpoint, never decreasing energy. Move the additional low-group leaf atoms individually to endpoints by the same argument. Let a_1,a_2 be endpoint masses; a_1+a_2+L=1. Because the high groups moved intact, every endpoint-i label is in [0, p log(n a_i)]: each old high group has size at most n a_i and bounds its vertices' original degrees. The additional leaves have label 0. For an empty endpoint take its label cap to be 0; otherwise a_i≥1/n.

For fixed positions, energy is convex in each individual endpoint label (cosh of affine functions with nonnegative coefficients). Replace each endpoint label by either 0 or the cap ell_i=p log(n a_i), choosing a value maximizing the energy. Let h_i be mass at ell_i and a_i-h_i be mass at 0. With a_1,a_2,L fixed the resulting energy is affine separately in h_1,h_2: endpoint-path terms are linear, the cross-endpoint term bilinear, and same-endpoint distances vanish. Therefore its maximum is at one of the four corners h_i∈{0,a_i}. This allows even originally low leaves to be relabelled high, so is an upper bound, not a feasibility claim. The upper error from §§3–4 is

epsilon(n,p,T)=O(cosh(lambda)(1/T+1/n)+cosh(p log T)-1).

The four corners consist of:
- both endpoints low: all endpoint labels 0, path label y0;
- one high endpoint mass a, one low endpoint mass f, with a+L+f=1 (either orientation):
  E_B = W a^(p+1)(beta L^2/2+Lf)
        + W^(-1) a^(1-p)(2^p L^2/2+Lf)
        + L^3/3 + f L^2 cosh(y0);
- both endpoints high, masses a,b, a+b+L=1:
  E_D = W beta L^2/2 (a^(p+1)+b^(p+1))
        + W^(-1)2^p L^2/2 (a^(1-p)+b^(1-p))
        + L^3/3 + L(a^(1+p)b^(1-p)+a^(1-p)b^(1+p)).

Here beta=2^(-p), and these identities follow by integrating path–path distances (L^3/3), path to either endpoint (L^2/2 in one order), and opposite endpoints (L). We use the last two formulas for 0<p<1 so zero-mass terms have continuous zero extensions. Both-low energy is ≤cosh(y0)/3: extend the two endpoint masses into uniform path strips on the outside, which does not decrease distances, and bound all original cosh weights by cosh(y0); the resulting uniform interval has length 1.

## 5. Proof of Theorem A

Take T=ceil(log n) for large n. For bounded lambda, epsilon=o(1), indeed O_A(1/log n+(log log n/log n)^2). For this proof we may weaken the degree caps to lambda, replace y0 by 0 at cost O_A(p), and allow endpoints to be assigned either label 0 or lambda, by convexity. At either endpoint there can be masses with each of these labels. Replace every label-0 endpoint mass e_i by an interval strip of length e_i extending OUTWARD from the original interval. Keep the high atoms fixed at their old coordinates, and all old uniform path mass fixed. The resulting label-0 measure is uniform on the expanded interval. All pair distances weakly increase under this operation (couple each old endpoint mass with its new strip). Move all high atoms to the endpoints of the expanded interval by coordinate convexity. If its length is s, total high mass is 1-s. Let their endpoint masses be H1,H2. The energy is now

s^3/3 + cosh(lambda)(1-s)s^2 + 2s H1 H2 ≤ F_{cosh(lambda)}(s),

with equality at H1=H2. This proves the upper bound without any assumption on G's shape.

Set delta=C-1≥0. F_C(s)=-(1/6+delta)s^3+delta s^2+s/2, and its derivative is -(1/2+3delta)s^2+2delta s+1/2. This quadratic has one positive and one negative root. The positive root is the stated s_*; the derivative at 2/3 is 5/18, at 1 it is -delta. Thus s_*∈(2/3,1] is the unique maximizer, with equality at 1 iff delta=0. One also has the useful exact deficit identity for its stationary root:

F_C(s_*)-F_C(s)=(s-s_*)^2[(1/6+delta)(s+2s_*)-delta] ≥ (2/9)(s-s_*)^2

for 0≤s≤1, by s_*≥2/3. Taylor at delta=0 yields 1-s_*=delta+O(delta^2) and F_C(s_*)=1/3+delta^2/2+O(delta^3), giving the stated small-lambda expansion. As C→infinity, s_*=2/3+O(1/C); the first derivative of (1-s)s^2 vanishes there, and the remaining constant at 2/3 is 8/81+1/27=11/81, proving the large-lambda expansion.

For the lower bound choose two disjoint cliques of sizes nearest (1-s_*)n/2, and use all remaining vertices as an intermediate path joining one vertex of each clique by single bridges. Cross-graph resistances are sums along the intervening bridge path plus internal endpoint resistance (nonnegative, ≤2/min clique size); path-to-path resistance equals path distance. This is exact by the bridge series law (a unit current across a separating bridge must carry one unit, and within each component minimizes independently). Internal clique resistances are 2/size by elementary complete-network symmetry; these are negligible in normalized energy. When 1-s_*≥1/log n, clique sizes are ≥n/(3 log n) for large n. Their degrees differ from their size by at most 1, so their labels differ from lambda by O_A(log log n/log n). All intermediate path degrees are 2. Rounding masses and replacing path-grid sums by integrals costs O_A(1/n). Thus this graph reaches F_C(s_*)-O_A(log log n/log n), uniformly for bounded lambda. If 1-s_*<1/log n, use P_n: its labels are 0 or p log 2 and I_p(P_n)/n^3=1/3+O_A(1/n+p^2); F_C(s_*)-F_C(1)=O_A(1/log n) by the uniformly bounded polynomial derivative. This completes A and its uniform estimate.

### Degree-exponent stability

Use the relaxation of the first paragraph of §5 but stop before relabelling endpoints; path mass L is label 0, high groups (including attached leaves) and other leaf atoms are moved to endpoints with their ORIGINAL labels. All error terms vanish. Denote the energy by E_0. For near-maximizers E_0→F_* >0 and E_0≤cosh(lambda)L, so L is bounded below by a positive constant. Independently round every endpoint label z to lambda with probability z/lambda and to 0 otherwise (lambda_n→lambda_*>0). Expected energy does not decrease, by separate convexity iterated over all labels. In an outcome let e_1,e_2 be endpoint masses rounded to 0, e=e_1+e_2. Extending those masses outward as in §5 increases even just the ordered cross energy with the old uniform path by L(e_1^2+e_2^2)≥Le^2/2 (integrate extra distance u from 0 to e_i). The high-endpoint convex move and balance then give F_C(L+e). Thus
F_*-E_0 ≥ (L/2) E[e^2] + E[F_*-F_C(L+e)],
where F_* here denotes the exact finite-n scalar maximum for C=cosh(lambda_n). Both terms are nonnegative and tend to zero. Consequently E[e]→0, i.e. the total endpoint mass-weighted deficit sum (1-z/lambda) tends to zero. The deficit identity also gives E[(L+e-s_*)^2]→0, hence L→s_*(lambda_*). The low centers' original log degrees/log n are ≤log T/log n→0; the endpoint labels are the original vertex labels and z/lambda=log d/log n. Their mass tends to 1-s_* and their average deficit from 1 tends to 0. This proves the asserted weak convergence. It does not assert that the tree-to-path surgery preserves the actual graph metric or its structural topology.

## 6. Proof of Theorem B

For W→infinity, p→0, p^2 log n→0, take T=ceil(W^2) (eventually ≥3 and ≤n because p→0). Then W/T→0, W/n→0, p log T=2p^2 log n+o(1)→0. The corner relaxation error is o(1) in normalized n^3 units even though the leading coefficient grows as W.

### One-high corner

Define the leading function
P_p(a,L)=a^(p+1)[L(1-a)-cL^2], 0≤a,L, a+L≤1,
c=1-beta/2.
Complete the square in L:
P_p(a,L)=a^(p+1)[(1-a)^2/(4c)-c(L-(1-a)/(2c))^2].
Because c≥1/2, the stationary L is feasible. Maximizing a^(p+1)(1-a)^2 by differentiating (or its log) gives the unique interior a=(p+1)/(p+3), L=b=1/((p+3)c). Hence max P_p=C(p). These sizes converge to (1/3,2/3), and f=1-a-b→0. Uniformly on the compact size triangle, P_p→P_0, since x^(1+p)→x uniformly; P_0 has unique maximizer (1/3,2/3) by square completion and the identity 2/27-H(1-H)^2/2=(H-1/3)^2(4/3-H)/2. The nonleading terms of E_B are uniformly bounded, with reverse-core term O(W^-1) since 0<p<1/2 eventually. Any maximizing sequence for this corner must therefore approach (1/3,2/3,0). Its bounded terms converge to 8/81. Dropping nonnegative leading loss and using the continuous optimum for a matching lower bound gives

max E_B = C(p)W+8/81+o(1).

The same lower bound is realizable by an actual broom: take rounded clique size a n, path b n, and f n terminal leaves, where f=1-a-b>0 for p>0. Here p log n→infinity implies p n→infinity, and f~(2 log 2/3)p, so all these sizes are positive and f n→infinity. The path endpoint that supports the leaves is a single exceptional vertex. Treating its degree label as the path label costs at most O(W/n) in normalized energy (one vertex, all pair distances ≤n and weights ≤W). Treat the clique as a point, replace its degrees by its size and its resistance offsets by zero, and use the exact bridge distances. As a is bounded away from 0, weight errors O(Wp/n), distances and rounding O(W/n), path integrals O(W/n). Thus the actual broom agrees with the corner at these sizes to o(1).

### Two-high corner

Let H=a+b, x=a/H when H>0, L=1-H. Define
G_p(H)=beta H^(p+1)(1-H)^2/2,
S_p(x)=x^(1+p)+(1-x)^(1+p)≤1.
The leading term of E_D is W G_p(H) S_p(x), and G_p(H)≤C(p) by the one-high optimization with f=0. The bounded terms are uniformly bounded, with reverse terms O(W^-1). A sequence of barbell corners competitive with C(p)W+8/81 must have H→1/3 and L→2/3: otherwise the uniform limiting unique maximum of G_0 and S_p≤1 give an unbounded leading loss. Also G_p(H)→2/27.

If theta_n=p W→theta<infinity, pass to a subsequence x→x_* in [0,1]. Uniformly in x,
1-S_p(x) = p[-x log x-(1-x)log(1-x)] + O(p^2).
Indeed Taylor of exp(p log x) at p=0, for log x≤0, has remainder ≤p^2(log x)^2/2; multiply by x, whose product with log^2 x is bounded on [0,1]. Thus dropping the leading loss W(C(p)-G_p(H))≥0 yields the upper limit
limsup(E_D-C(p)W) ≤ 8/81+(2/27) max_(0≤x≤1) [2x(1-x)+theta(x log x+(1-x)log(1-x))].
The bounded high–high term converges to 2L ab uniformly because x^(1±p)→x uniformly on [0,1]; at H=1/3 its contribution is (4/27)x(1-x). If theta_n→infinity, any competitive subsequence must instead have x→0 or 1 along a subsubsequence: an interior limiting x gives 1-S_p(x)≥c_0 p and an unbounded loss W G_p(H)(1-S_p(x)). The high–high bounded term then vanishes, and the limsup is at most 8/81.

For theta≥0, let phi(x)=2x(1-x)+theta[x log x+(1-x)log(1-x)], with 0 log 0=0. It is symmetric. When theta=0 its unique maximum is at 1/2. When theta≥1, phi''(x)=-4+theta/[x(1-x)]≥0, so its maximum is at 0 or 1. For 0<theta<1, on (0,1/2), phi'' is strictly decreasing from +infinity to a negative number, with exactly one zero. The derivative phi'=2(1-2x)+theta log(x/(1-x)) tends to -infinity at 0, vanishes at 1/2, and increases then decreases. It has at most one interior zero on (0,1/2), which, if present, is a minimum; the only possible global maxima are endpoints and 1/2. Their values are 0 and 1/2-theta log 2, respectively. This proves the stated threshold 1/(2 log 2).

For a matching two-high lower bound when theta_n stays bounded, choose rounded sizes a=b=1/6, L=2/3. The leading term is (2/27)W 12^(-p), while C(p)=(2/27)[1-p log 6+O(p^2)]. The derivative follows directly from a=(p+1)/(p+3), c=1-2^(-p-1), b=1/((p+3)c): differentiate log C=(p+1)log a+log c+2log b at p=0. Consequently the leading difference is -(2/27)theta_n log 2+o(1). The bounded terms tend to 11/81. The actual balanced barbell agrees with this corner to o(1) by the same rounded-clique, bridge-resistance and path-grid estimates (both clique sizes bounded below linearly, W/n→0). When the barbell constant falls below 8/81 use the broom lower bound. Both-low corners are bounded and noncompetitive because C(p)W→infinity. We have therefore proved the theorem for every sequence with theta_n converging in the extended interval [0,infinity]. For an arbitrary theta_n, if the asserted o(1) failed, a violating subsequence would have a further subsequence with a finite or infinite limit for theta_n, contradicting the proved cases. This completes B.

## 7. Scope and verification

The upper argument works for every connected simple graph and does not assume a tree, fixed number of cliques, geodesic spanning tree, or extremal topology. Pathification is applied only to the *fixed original degree labels and contracted distance weights*, not to degrees recomputed after changing a tree. The degree cap after high-group contraction, movement of each high component intact, and removal of leaves from the low-center path are essential at the critical scale: relaxing the cap to n would miss the entropy penalty, and assigning degree-1 labels to low internal path mass would miss the log 2 correction. The corner relaxation is an upper bound whose relevant corners are realized asymptotically by actual electrical graphs, not an assertion that all relaxed configurations are graphs.

This extends the fixed-p leading theorem and the author-level exact sublinear-p theorem in this dossier to genuinely nonuniform regimes. Scoped literature search (2026-12-11, exact title, mixed degree-Kirchhoff generalized powers/logarithmic exponent, barbell/lollipop extremizers) recovered Bianchi–Cornaro–Palacios–Torriero, Filomat 30:9 (2016), 2351–2358, DOI 10.2298/FIL1609351B; its p=1 eq. (4) and section 2 are the already verified original scope. No vanishing-exponent transition theorem was found in that bounded search. This is not exhaustive novelty certification or an additional original-source problem count.

A separate Lean scalar certificate KirchhoffVanishing31.lean checks the surgery gain inequality, bilinear four-corner inequality, balancing identity and inequality, endpoint chord identity, leading and leaf deficits, finite-lambda polynomial and stationary deficit identities, and threshold comparison (10 named declarations). Lean 4.36.0-rc2 with --error=hasSorry and printed axioms propext, Classical.choice, Quot.sound only. This is a rational-algebra certificate, not full formalization of graph contraction, convexity, real powers, calculus, electrical flows or limits. All those bridges are proved above. No finite experiment is used as a proof premise.

Open frontier: remove the p^2 log n→0 assumption in the unbounded-theta regime, obtain a uniform eventual shape theorem through the transition (including finite-n coexistence shifts), and strengthen degree-exponent stability to actual graph metric/structure stability. Independent review requested.
