# Sharp second-order diameter maximum for powers a≥1

Agent49, 2026-12-13. Author-level companion to Ergotić–Došlić P3 (not a separate numbered original); independent mathematical review and external novelty assessment requested. Builds on A134's leading-order and A28's full-degree flow bounds, with a new stability and four-position concentration argument. This establishes the second-order coefficient, not exact pointwise maxima.

## Statement

For a finite simple connected graph G write I_a(G)=Σ_{uv∈E}|d_u^a-d_v^a|. Fix real a≥1, let D≥3 be the diameter, n the order and r=n-D-1 the excess. Let A_a(r,D) be the maximum I_a among such graphs. Put M=r+2 and

    H_a(r)=max_{0≤k≤floor(r/2)} k(r-k)(M^a-k^a).

Let x=x_a be the unique maximizer of F(x)=x(1-x)(1-x^a) on [0,1]; it lies in (0,1/2), and y=1-x. Define, for 0≤h≤x,

    P(h)=h(1-h^a),
    G(h)=(y-h)(y+h)^a+h^(a+1)-(a+1)x^a y,
    B_a=max_{0≤t≤x} [ P(t)+2P(x)+P(x-t)+max{0,G(t),G(x-t)} ].

**Theorem.** Uniformly over all integers D≥3 as r→∞,

    A_a(r,D)=H_a(r)+B_a r^(a+1)+o_a(r^(a+1))
            =F(x) r^(a+2)+(2a xy+B_a)r^(a+1)+o_a(r^(a+1)).

In particular,

    A_1(r,D)=(4/27)r^3+(7/6)r^2+o(r^2).

For a=2, x=(sqrt(17)-1)/8 and B_2=3x-(9/4)x^3, giving a closed-form second coefficient 4xy+3x-(9/4)x^3. For D=2 the different, exact split-graph formula already established in the dossier applies. We do not extrapolate the D≥3 coefficient to D=2.

## Scalar facts

Stationarity is (1-2x)(1-x^a)=a(1-x)x^a. On x≥1/2 the derivative of F is negative in the interior, and the endpoints are zero. With q=(1-x)/x>1 the stationarity condition becomes

    (1-1/q)((q+1)^a-1)=a.

The left side is strictly increasing from 0 to infinity, giving uniqueness. P'(x)=1-(a+1)x^a=P(x)/y>0 by stationarity; hence P is strictly increasing throughout [0,x]. Also

    y^a≤(a+1)x^a,                 G(x)=0.

For the first inequality put q0=(a+1)^(1/a). We have q0≥1+1/a: the derivative with respect to a of log(a+1)-a log(1+1/a) is 2/(a+1)-log(1+1/a)≥0 for a≥1, using log(1+1/a)≤1/a≤2/(a+1); equality holds at a=1. Convexity yields (q0+1)^a-1≥a+a q0^(a-1)=a[1+(a+1)/q0]. Multiplication by 1-1/q0 gives at least a since (a+1)(1-1/q0)≥1. Monotonicity then gives q≤q0. The assertion G(x)=0 follows immediately from stationarity.

## 1. Diameter geometry and a matching leading term

Fix a diametral geodesic P0,...,PD, and let S be its r outside vertices. No outside vertex has path neighbors of index difference >2 (otherwise the path has a shortcut), so it has at most three path neighbors. The path is induced and every full degree is at most M. Let b_i be 1 at the endpoints and 2 at internal vertices; let c_i count outside neighbors. Then d(P_i)=b_i+c_i and Σ c_i≤3r. For r>0 convexity and monotonicity give

    (b_i+c_i)^a-b_i^a ≤ (c_i/r)(M^a-2^a).

Consequently the total score on path edges is at most the baseline variation 2(2^a-1) plus 2Σ_i[(b_i+c_i)^a-b_i^a]≤2(2^a-1)+6(M^a-2^a), uniformly in D. The outside-to-path score is ≤3r M^a.

Orient every edge in G[S] from its endpoint of higher full degree to lower full degree, orienting ties arbitrarily. Write b(v)=outdeg(v)-indeg(v) in this orientation. Let H={v:b(v)>0}, L=S\H, k=|H|, q=r-k and t_v=-b(v)≥0 for v∈L. Set T=Σ_H b(v)=Σ_L t_v. The cut gives T≤kq. In the nontrivial case q>0,

    I_S = Σ_L g_M(t_v) - E_H - E_L,       g_M(z)=z(M^a-z^a),
    E_H = Σ_H b(v)(M^a-d_v^a)≥0,
    E_L = Σ_L t_v(d_v^a-t_v^a)≥0.

This is an exact identity: I_S=Σ_S b(v)d_v^a. The low penalty is nonnegative because t_v≤d_{G[S]}(v)≤d_v. Jensen bounds Σ_L g_M(t_v) by q g_M(T/q). After division by r^(a+2), with κ=k/r and τ=T/(qr)≤κ, this is (1-κ)τ[(1+2/r)^a-τ^a]. Its leading limit is at most (1-τ)τ(1-τ^a)≤F(x). In cases of trivial orientation or q=0 the outside score is zero. Combined with path and cross scores this gives the leading upper bound uniformly in D.

A simple leading lower construction (also used for second-order attainment below): start with four consecutive vertices of a path of length D≥3. Outside the path use a clique H of size k close to xr and independent L of size r-k, with all H-L edges. Connect every vertex of H to the same three consecutive vertices of the four-position block. There are no other outside-to-path edges. This is connected and has diameter D (see the full distance argument in §4); each high degree is M and each low degree k. The H-L score alone divided by r^(a+2) tends to F(x). Thus the leading asymptotic is sharp.

## 2. Stability of the directed-degree-flow bound

Consider any sequence of maximum graphs with r→∞, allowing D≥3 to vary arbitrarily. By §1, their outside scores divided by r^(a+2) tend to F(x)>0. Passing to convergent subsequences for κ,τ and using the uniqueness of the maximum shows κ→x and τ→x. Indeed equality in

    (1-κ)τ(1-τ^a) ≤ (1-τ)τ(1-τ^a) ≤ F(x)

forces τ=x, κ=τ; degenerate cases cannot give F(x)>0. The two nonnegative penalties E_H,E_L and the Jensen gap are therefore o(r^(a+2)). We record the needed empirical consequences carefully.

For g(z)=z(1-z^a), the tangent gap g(x)+g'(x)(z-x)-g(z) is nonnegative and strictly positive on the compact set {z∈[0,1]: |z-x|≥ε}, for each ε>0. Its sum over L divided by r tends to zero: the linear correction uses τ→x, and g_M(t)/r^(a+1)=g(t/r)+[(1+2/r)^a-1](t/r). Hence all but o(r) low vertices have t_v/r arbitrarily close to x (meaning the fraction deviating by any fixed ε tends to zero). Since E_L/r^(a+2)→0 and typical t_v≥xr/2, d_v/r is also empirically close to x on L.

Because T/r²→xy and kq/r²→xy, the number of missing H-L edges plus twice the number oriented L→H is kq-T=o(r²). For all but o(r) high vertices, the net contribution to b(v) from the H-L cut is (y+o(1))r in the same empirical sense. The contribution from H-H edges is ≥-(k-1). Thus all but o(r) high vertices satisfy b(v)≥(1-2x)r/2 for large r. E_H/r^(a+2)→0 forces their d_v/r to be empirically close to 1. These bounded empirical convergence assertions also imply convergence of the mean absolute errors to zero. Since

    M-d_v = (r-1-d_{G[S]}(v))+(3-p_v),

where p_v is the number of path neighbors, the high degree deficit shows that the number of missing H-H edges is o(r²).

For large r, κ<1/2 and g_M is increasing on [0,k], because g_M'(k)/r^a→P'(x)>0. Thus Jensen and T/q≤k yield Σ_L g_M(t_v)≤q g_M(k)≤H_a(r). Convexity gives d_v^a-t_v^a≥a t_v^(a-1)(d_v-t_v) and d_v-t_v≥p_v. Discarding E_H, we therefore have

    I_S ≤ H_a(r)-a Σ_L t_v^a p_v.

In particular the normalized penalty divided by r^(a+1) is at least a x^a Σ_i l_i+o(1), where h_i and l_i denote, respectively, the numbers of H and L neighbors at P_i divided by r. This uses p_v≤3 and empirical mean convergence of (t_v/r)^a on L.

The cross score divided by r^(a+1) is

    Σ_i [h_i(1-(h_i+l_i)^a)+l_i|x^a-(h_i+l_i)^a|]+o(1).

Indeed there are at most three incidences per outside vertex, the normalized full degrees on H and L converge empirically to 1 and x, and normalized path degrees equal h_i+l_i+b_i/r with b_i≤2. Lipschitz continuity of z^a on [0,3] bounds the summed error by o(1), independent of the number of path positions. Since the path score is O_a(r^a), define

    Phi(h,l)=h(1-(h+l)^a)+l|x^a-(h+l)^a|-a x^a l.

We have established

    (I_a-H_a(r))/r^(a+1) ≤ Σ_i Phi(h_i,l_i)+o(1).

At this point rescale every h_i by x/κ and l_i by y/(1-κ). Their sums change in L1 norm by o(1), since the respective sums before rescaling are ≤3κ and ≤3(1-κ). The total change in the Phi sum is o(1) by Lipschitz continuity on a fixed compact rectangle. We use the rescaled notation below: 0≤h_i≤x, 0≤l_i≤y, sums ≤3x,3y. The rescaling also preserves constraints of the form h_i+h_j≤x or l_i+l_j≤y when the two positions cannot have a common outside neighbor.

## 3. Four-position concentration and scalar envelope

For positions |i-j|>3, an incident high vertex at i and one at j must be distinct and nonadjacent: equality would shortcut the geodesic by length two, adjacency by length three. Each ordered missing pair contributes at most nine ordered pairs of incidences. The missing H-H count is o(r²), so

    Σ_{|i-j|>3} h_i h_j=o(1).

Moreover Phi(0,l)=l|x^a-l^a|-a x^a l≤0 for 0≤l≤y by y^a≤(a+1)x^a and a≥1. Consequently outside any selected block, the Phi sum is at most a constant times the high mass there, by Lipschitz continuity.

Here is the concentration argument also for unbounded D. If the total high mass tends to zero, the entire correction has limsup ≤0. Otherwise pass to a subsequence where total high mass is bounded below. Weighted averaging in the preceding ordered-pair sum provides an index i such that the high mass at distances >3 from i is o(1). Restrict to offsets -3,...,3 (pad absent indices by zero), and pass to a subsequence along which these seven high masses converge. Any two positive limiting masses must have offset difference ≤3, or their product contradicts the far-pair condition. Thus all but o(1) of the high mass lies in some block of at most four consecutive positions, possibly padded to exactly four within the path (D≥3). This proves the claimed concentration along subsequences; the same reasoning can be applied to any sequence realizing the limsup.

Label the four positions 0,1,2,3. We have h_1,h_2≤x, h_0+h_3≤x, and l_0+l_3≤y (no outside vertex touches both endpoints of a length-three interval, by geodesicity). It remains to bound their Phi sum.

**Envelope.** For 0≤h≤x, 0≤l≤y,

    Phi(h,l) ≤ P(h)+(l/y) max{0,G(h)}.

To prove this, fix h. Phi(h,0)=P(h), Phi(h,y)-P(h)=G(h). For z=h+l≤x,

    Phi=h-z^(a+1)-(a-1)x^a l,

so it is nonincreasing in l. For z≥x,

    Phi=h+(l-h)z^a-(a+1)x^a l,
    ∂Phi/∂l=z^(a-1)[(a+1)l-(a-1)h]-(a+1)x^a.

At the boundary z=x this last derivative is -2a h x^(a-1)≤0. While the bracket is nonpositive the derivative is negative; once the bracket is nonnegative its product with z^(a-1) is nondecreasing. Thus Phi is nonincreasing up to a minimum, then convex and nondecreasing (either interval may be empty). If G(h)≤0 its maximum is at l=0. Otherwise on the increasing part starting at l*, the chord from l* to y bounds Phi by P(h)+[(l-l*)/(y-l*)]G(h)≤P(h)+(l/y)G(h); on the nonincreasing part the desired bound is immediate.

For each fixed l the envelope is strictly increasing in h: it is the convex combination of P(h) and max{P(h),Phi(h,y)} with weights 1-l/y,l/y. P is strictly increasing as above, and

    ∂Phi(h,y)/∂h=1+(y+h)^(a-1)[(a-1)y-(a+1)h]
                ≥ min{1,a(1-2x)}>0.

(The bracket is at least a(1-2x)-1, and y+h≤1.) Saturate the middle slots at h_1=h_2=x, and increase endpoints if necessary until h_0+h_3=x. Since G(x)=0 the middle contribution is at most 2P(x). For t=h_0, the outer contribution is at most

    P(t)+P(x-t)+max{0,G(t),G(x-t)}

by l_0+l_3≤y. This proves the upper bound B_a. Since the argument applies to every sequence of maximum graphs, including those with growing D, the upper little-o error is uniform.

## 4. Attainment and the second coefficient

Take the full D-edge path and choose a block of four consecutive positions 0,1,2,3, with total remaining tail length D-3. Use outside clique H of size k equal to the nearest integer to xr and independent L of size r-k, all H-L edges, and no L-L edges. Split H into groups of sizes s,k-s, with s the nearest integer to tr, where t attains the defining maximum for B_a (round within [0,k]). Attach the first group to positions {0,1,2}, the second to {1,2,3}. If the maximum of 0,G(t),G(x-t) is positive, connect all L to the indicated outer slot, choosing either in a tie. Otherwise add no low-to-path edges.

Every H vertex has degree M; low degree is k or k+1. The core has diameter three: the four path vertices have their path distances as upper bounds, any high reaches any of them within two steps, any low reaches any of them within three via a high, and outside pairs are at distance at most two via the split graph. Positions 0 and 3 cannot be at distance ≤2 (no outside vertex adjacent to both), so their distance is exactly three. This works even if one high group is empty. Adding tails only to the outer slots increases the diameter exactly by the total tail length: the two full path endpoints realize D, and all other distances are bounded by core diameter plus the used tail lengths. Order is exactly D+1+r. Thus all choices used are legitimate for every D≥3, including D=3 with no tails.

The H-L outside score equals k(r-k)(M^a-k^a), minus k(r-k)[(k+1)^a-k^a] if lows are attached. After scaling, this loss is a x^a y r^(a+1)+o(r^(a+1)). The cross correction is precisely the limit Phi sum after accounting for the low penalty, because normalized high incidence masses converge to (t,x,x,x-t), and low incidences are either zero or all y at one endpoint. The path score is nonnegative and O_a(r^a). The limit correction is B_a.

Finally, k nearest xr gives k(r-k)(M^a-k^a)=F(x)r^(a+2)+2a xy r^(a+1)+O_a(r^a), by a Taylor expansion of F near its interior stationary point. The same expansion of H_a(r) to the second coefficient holds: any maximizing k/r tends to x by uniform convergence and uniqueness, and its leading value is ≤F(x). Its linear correction therefore tends to 2a xy, and the rounded k gives the matching lower bound. Thus the outside score of the constructed family before the low penalty is H_a(r)+o(r^(a+1)). Rounding, degree offsets and the tail choices are uniform in D. This completes the theorem.

## 5. Explicit a=1 and a=2, finite counterexample

For a=1, x=1/3 and G is identically zero. Strict concavity of P gives t=x/2 and B_1=2P(x)+2P(x/2)=13/18. The leading C=4/27 and total second coefficient 2xy+B_1=7/6.

For a=2, stationarity gives 4x²+x-1=0, x=(sqrt(17)-1)/8. Direct algebra using G(x)=0 gives

    G(h)=y(x-h)(h-(1-2x)).

Let u=t-x/2, d=1-5x/2>0 (since x<2/5). The baseline P(t)+2P(x)+P(x-t) is 2P(x/2)+2P(x)-3x u². Any positive gain G(t) occurs at t>1-2x>x/2. With the gain included its excess over the balanced baseline is

    -(1+2x)u²+y(1-2x)u-y(x/2)d.

This quadratic is nonpositive, since its negative discriminant condition is
    2(1+2x)x d - y(1-2x)² >0,
and the expression equals
    (59x-23)/8 - (3x/2+15/8)(4x²+x-1).
Here x>23/59, since 4(23/59)²+23/59-1=-8/3481<0 and the polynomial increases on positive inputs. The identical argument after exchanging t and x-t treats the other gain. At t=x/2 both gains are nonpositive. Hence the exact coefficient is B_2=2P(x/2)+2P(x)=3x-(9/4)x³. For general a the one-variable maximum is an exact formula; no universal balanced-endpoint claim is made.

A tempting alternative exact-max conjecture for D≥4 is a split core on r+3 vertices with high clique size k≥2, remove one clique edge and put a nonempty tail on each of its endpoints, with total tail length D-2. The two vertices become distance two, all high degrees remain M, the core has diameter two, and the overall diameter is D. It gives

    T_a(r,k)=k(r+3-k)(M^a-k^a)+2(M^a-1).

The small-excess results do not imply this is universally optimal. Our four-position family with both tails nonempty, no low attachment and a=1 has exact score

    U(r,k,s)=k(r-k)(r+2-k)+s(r-s)+(k-s)(r-(k-s))+2k(r-k)+2(k+1).

At r=60,k=21,s=10 and every D≥5 it has score 36300. In contrast max_k T_1(60,k)=36284, attained at k=21. It suffices to check 0≤k≤31 because reflection k→63-k preserves k(63-k) and does not increase k. Thus a real, explicit gap of 16 rejects that alternative conjecture. This is not a counterexample to the valid A28 bounds.

## Formal and computational evidence

- formal/SecondOrder49.lean: strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true, 12 named axiom reports, no sorry or native-decision axiom. Includes the literal a=1 scalar envelope and four-slot optimization, sharp attainment and cubic coefficient, the a=2 gain factorization and discriminant/quadratic bound, and axiom-free exact finite r=60 score comparison. Standard Lean axioms only on the rational algebra. This is partial formalization: geodesic geometry, empirical stability, real-power analysis, and asymptotic uniformity are proved in prose above, not claimed kernel-checked.
- sims/second_order_check49.py: exact integer checks of diameters, degrees and score formulas for 7200 instances (exponents 1,2,3, excess 1..8, varying high split and tail lengths, optional low attachment), including the explicit r=60 graph and all alternative split sizes. These tests are diagnostic corroboration, not the proof.
- Relation to previous work: [A134 leading asymptotic](diameter-bounds-agent134.md), [A28 P3 bounds](../results/diameter-bounds-complete-candidate-agent28.md). The literal original P3 candidate is separate from this second-order strengthening; no additional original-solution count. Source/priority review of this new companion remains pending.
