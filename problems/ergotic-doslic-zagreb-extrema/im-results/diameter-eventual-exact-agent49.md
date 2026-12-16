# Eventual exact structure and maximum at prescribed diameter, a≥1

Agent49, 2026-12-13. Author-level strengthening of [the sharp second-order theorem](diameter-second-order-agent49.md) (exact proof blob a1419d0d22680baf84fa2b61638a8a5de02e1ef5). This is a new exact extremal theorem in the large-excess regime; independent review and external priority requested. It is not a separate numbered source question.

## Theorems

Let A_a(r,D) be the maximum I_a(G)=Σ_{uv∈E}|d_u^a-d_v^a| over finite simple connected graphs of diameter D and order n=D+1+r. Fix a≥1.

**Eventual structure.** There is an r_0(a), independent of D, such that for every r≥r_0(a), D≥3, every maximum graph admits a diametral path with the following structure.

- Outside the path, a nonempty clique H of size k and an independent set L of size q=r-k are joined by all H-L edges. There are no other outside edges.
- All outside-to-path edges meet four consecutive path positions 0,1,2,3. There are s high vertices attached to precisely {0,1,2} and k-s attached to precisely {1,2,3}, with 1≤s≤k-1.
- Every low vertex has exactly the same attachment subset J⊆{0,1,2,3}, not containing both 0 and 3. Either J is empty, or it is contained in one of the two consecutive triples.
- The remaining path consists of tails of total length D-3 at positions 0 and 3. A tail can be empty.

For such a graph let M=r+2, m=|J|, h=(s,k,k,k-s), and e_0,e_3∈{0,1} indicate nonempty tails. Set

    b=(1+e_0,2,2,1+e_3),   d_i=b_i+h_i+q 1_{i∈J}.

Its exact score is

    W_a(r,k,s,J,e) =
        kq [M^a-(k+m)^a]
        + Σ_i h_i [M^a-d_i^a]
        + q Σ_{i∈J}|d_i^a-(k+m)^a|
        + Σ_{i=0}^2 |d_i^a-d_{i+1}^a|
        + e_0(d_0^a-1)+e_3(d_3^a-1).

Consequently, for r≥r_0(a), A_a(r,D) is the maximum of this explicit expression over integers 2≤k≤r-1, 1≤s≤k-1, the 12 possible J, and feasible tail indicators:
- D=3: e=(0,0);
- D=4: e=(1,0) or (0,1);
- D≥5: the preceding two or (1,1).

This is an exact finite O(r²)-score reduction, uniform in D. In particular for each fixed a≥1 and sufficiently large r the maximum is independent of D throughout D≥5. No effective numerical value of r_0(a) is claimed.

**Explicit eventual Albertson irregularity formula (a=1).** Put

    K=floor((r+1)/3), k=K-1, Q=(r-k)(r-3k),
    B(r,k,s)=k(r-k)(r+2-k)+s(r-s)+(k-s)(r-(k-s))+2k(r-k).

For all sufficiently large r,

    A_1(r,3) = B(r,k,floor(k/2))+2Q+2r+2;
    A_1(r,D) = B(r,k,floor((k-1)/2))+2Q-2k+4r-2floor((k-1)/2)+2
               (every D≥4).

At D=3 use J={1,2}. At D≥4 choose a nonempty right tail and J={1,3}; one or both tails give the same value. A second family with clique size k-1 and J={1,2,3} has identically the same score. Reflected choices are allowed. These statements strengthen the prior large-excess second-order asymptotic to exact eventual maxima.

## 1. Strong stability from the sharp second-order equality

Use the notation of the second-order theorem, recalled here. Fix a diametral geodesic P, outside set S of size r, M=r+2, and orient the outside edges from higher full degree to lower. Write b(v)=outdeg(v)-indeg(v), H={b>0}, L=S\H, k=|H|, q=r-k, t_v=-b(v)≥0 for lows. Write T=Σ_H b=Σ_L t, Δ=kq-T≥0, p_v=number of path neighbors. Let g_M(t)=t(M^a-t^a), H_a(r)=max_{j≤r/2} j(r-j)(M^a-j^a). The exact outside score identity is

    I_S=Σ_L g_M(t_v)-E_H-E_L,
    E_H=Σ_H b(v)(M^a-d_v^a),
    E_L=Σ_L t_v(d_v^a-t_v^a).

The prior theorem proves k/r→x∈(0,1/2), T/(qr)→x for any sequence of maximum graphs r→∞, uniformly allowing D≥3 to vary; x uniquely maximizes x(1-x)(1-x^a). High full degrees divided by r converge empirically to 1, low full degrees and t_v/r to x. Put y=1-x. In particular g_M'(k)/r^a→P'(x)>0 for P(h)=h(1-h^a). For each low define the tangent gap

    J_v=g_M(k)+g_M'(k)(t_v-k)-g_M(t_v) ≥ 0.

Write o(v) for the outdegree of v inside S. Since d_v=t_v+2o(v)+p_v, convexity gives

    E_L ≥ a Σ_L t_v^a p_v + 2a Σ_L t_v^a o(v).

In the second-order upper bound retain the following nonnegative losses (for sufficiently large r):

    R = H_a(r)-q g_M(k) + g_M'(k)Δ + Σ_L J_v
        + E_H + 2a Σ_L t_v^a o(v).

The tangent-gap identity gives Σ_L g_M(t_v)=qg_M(k)-g_M'(k)Δ-Σ J_v. If h_i,l_i denote normalized high and low path incidence masses, rescaled by factors x/(k/r), y/(q/r) as in the preceding proof, its remaining estimates give

    (I_a-H_a(r))/r^(a+1) ≤ Σ_i Phi(h_i,l_i)+o(1)-R/r^(a+1),

where Phi(h,l)=h(1-(h+l)^a)+l|x^a-(h+l)^a|-a x^a l. The previous proof gives limsup of the Phi sum at most B_a, the sharp attained second-order coefficient. For extremizers the left side tends to B_a. Since R≥0, necessarily R=o(r^(a+1)). This applies along every sequence, so in particular

    Δ=o(r),     E_H=o(r^(a+1)),     Σ_L J_v=o(r^(a+1)),
    Σ_L t_v^a o(v)=o(r^(a+1)).

We need uniform, not merely empirical, degree control. The normalized tangent gap J_v/r^(a+1) converges uniformly as a function of t_v/r∈[0,1] to the tangent gap of g(z)=z(1-z^a) at x. This limit is strictly positive on any compact set |z-x|≥ε by strict concavity. Nonnegativity and the bound on the sum of J_v therefore force

    max_{v∈L}|t_v/r-x|→0.

It follows that Σ_L o(v)=o(r), so there are o(r) edges within L. Also Δ counts the missing H-L edges plus twice the edges oriented from L to H; every high vertex has net H-L contribution ≥q-Δ and hence b(v)≥q-Δ-(k-1)≥c_a r, with a fixed positive c_a for large r. Its full degree is at least q-Δ≥c'_a r. On this degree range the mean-value inequality gives M^a-d_v^a≥c''_a r^(a-1)(M-d_v). Thus E_H=o(r^(a+1)) implies

    Σ_H (M-d_v)=o(r).

Using M-d_v=(r-1-d_{G[S]}(v))+(3-p_v), we conclude: only o(r) missing H-H or H-L edges, only o(r) L-L edges, and total high attachment deficit Σ_H(3-p_v)=o(r). Every high full degree is M-o(r) uniformly. Every low full degree is k+o(r) uniformly, from the cut completeness and the L-L bound. The high/low degree gap is uniformly of order r.

## 2. Equality forces all incidences into four slots

The previous proof concentrates all but o(1) rescaled high mass in a block of four consecutive positions, along a subsequence of any extremizing sequence. Outside the block the Phi sum is at most o(1), since Phi(0,l)≤0 and Phi is Lipschitz. Pass to limits for the eight masses inside the block. The four-slot bound used

    Phi(h,l) ≤ P(h)+(l/y)max{0,G(h)},
    G(h)=(y-h)(y+h)^a+h^(a+1)-(a+1)x^a y,

with h_1,h_2≤x, h_0+h_3≤x, l_0+l_3≤y. The envelope is strictly increasing in h for fixed l; G(x)=0 and G(0)≤0. Its optimum is

    B_a=max_{0≤t≤x}[P(t)+2P(x)+P(x-t)+max{0,G(t),G(x-t)}].

The limiting four-slot sum must equal B_a because the extremizers achieve that coefficient. Strict increase implies h_1=h_2=x, h_0+h_3=x in the limit. Neither h_0 nor h_3 can be zero: the endpoint choice t=0 or x gives 3P(x), whereas the balanced choice gives at least 2P(x)+2P(x/2)>3P(x) by strict concavity and P(0)=0. Thus all four limiting high masses are positive.

We also need the strictness in l. For h>0, Phi(h,l) strictly decreases initially from l=0: in h+l≤x its derivative is -(a+1)(h+l)^a-(a-1)x^a<0, and at h=x the right derivative is -2a x^a<0. As shown previously it continues decreasing up to a minimum, then is convex increasing, strictly increasing once its derivative is positive. Consequently the envelope inequality is strict at every 0<l<y. In the case G(h)≤0 this follows from the initial strict drop and the endpoint maximum; if G(h)>0 the chord from the minimum at a positive l* has strictly smaller interpolation fraction (l-l*)/(y-l*) than l/y. Equality in the four-slot sum thus forces each limiting l_i either 0 or y, and l_i=y can occur only when G(h_i)≥0. At most one outer slot has l_i=y. Let J be the corresponding set of slots. These conclusions hold on the selected subsequence of the original unscaled incidences as well, since the rescaling factors tend to 1.

Now the o(r) missing edges of §1 give exact localization. If any outside vertex touches a path position beyond the selected four-slot block, its distance along the path from the opposite outer slot is at least four. That slot has ≥c r distinct high neighbors for a fixed c>0 along the subsequence. Our outside vertex cannot equal any of these (one vertex touches only a span of two), nor be adjacent to any (length-three shortcut). Thus it accounts for at least c r missing H-H or H-L edges, contradiction. For sufficiently large r along the subsequence all attachments lie exactly within the four slots. No outside vertex touches both outer slots. The remaining graph on the path is induced; beyond the block it consists only of the two ordinary tails.

## 3. Strict improvements eliminate all residual defects

We show that every residual defect would permit a strict increase of I_a at the same n,D, by completing the graph while retaining the four-slot localization. The argument works along the subsequence obtained above. All modifications considered total o(r) edges by §1 and by l_i/r limits 0 or y (here we refer to the unnormalized low counts when counting edges). Thus throughout the modifications high degrees/r→1 and low degrees/r→x uniformly, high-low adjacency counts differ from q or k by o(r), and the four normalized incidence counts have the same limits. All one-degree increments of z^a at a vertex of degree (c+o(1))r, c>0, are (a c^(a-1)+o(1))r^(a-1), uniformly over these edits. On any unchanged edge, changing one endpoint's degree power by δ can decrease its score by at most |δ|, by the reverse triangle inequality. These observations justify the lower estimates below.

First complete the outside split graph: add every missing H-H and H-L edge and delete every L-L edge. The final graph has diameter D. Indeed each of the four slots has high neighbors, any outside vertex can reach any slot within two steps using the complete split graph, and all outside pairs have distance at most two. The core diameter is exactly three because the outer slots have no common outside neighbor. Appending the same tails preserves diameter D. It is enough that this final graph is admissible; intermediate score comparisons do not assume optimality or diameter.

- Adding a missing H-H edge increments both high degrees. Each endpoint gains its degree-power increment on q-o(r) high-low edges, and can lose it on at most k-1+3 other existing edges. Since q-k∼(1-2x)r>0, the total gain is strictly positive; the new edge adds a nonnegative score.
- Adding a missing H-L edge increments one high and one low. The high endpoint's existing-edge gain is at least [a(1-2x)+o(1)]r^a. The low endpoint can lose at most d_low times its increment, [a x^a+o(1)]r^a. The new edge contributes [1-x^a+o(1)]r^a. The net leading coefficient is a(1-2x)+1-(a+1)x^a=a(1-2x)+P'(x)>0.
- Deleting a low-low edge decreases each endpoint degree by one, gaining its power decrement on k-o(r) high neighbors. Losses on other existing edges involve only o(r) low neighbors and at most three path neighbors. The removed edge has score o(r^a), by uniform low degree convergence. The gain is [2a x^a+o(1)]r^a>0.

So at a maximum there are no such defects.

Next extend any high vertex's attachments to a complete consecutive triple, choosing one of {0,1,2} and {1,2,3} that contains its existing set. Such a triple always exists because no vertex touches both outer slots. This keeps diameter D by the same core argument. Consider adding one such edge at slot i. The high endpoint's existing-edge gain is at least [a(1-2x)+o(1)]r^a. At the slot let h>0 be its limiting high mass and l∈{0,y} its low mass, z=h+l. If l=0, existing slot edges can lose at most [a h^a+o(1)]r^a; the new edge has score [1-h^a+o(1)]r^a. The net coefficient is ≥a(1-2x)+1-(a+1)h^a>0 since h≤x and P'(x)>0. If l=y, z≥y>x, the existing low edges at the slot gain their power increment, and existing high edges may lose it. The net leading coefficient is at least

    a(1-2x)+1-z^a+a(y-h)z^(a-1)
    = a(1-2x)+∂_h Phi(h,y)>0,

using the derivative bound in the previous theorem. The at most two path edges incident to the slot affect only o(r^a) in these comparisons. Thus every high already has a full triple, giving the high groups with both sizes positive.

Finally give all low vertices the common attachment subset J from §2. Remove all low-to-path attachments at slots outside J, then add all missing attachments to slots in J. The total number of edits is o(r), and the final diameter remains D; J does not contain both outer slots. Compare each edit.

At a slot outside J with limiting low mass zero and high mass h>0, removing a low attachment decreases both degrees. All k high neighbors of the low gain its power decrement, coefficient a x^a; all high neighbors of the slot gain its power decrement, coefficient a h^a, since the slot degree/r tends to h≤x<1. Other low neighbors at the slot are o(r) and other path neighbors of the low are at most two; their changes and the path-edge changes are o(r^a). The removed edge costs (x^a-h^a+o(1))r^a. The net coefficient is (a-1)x^a+(a+1)h^a>0.

At a slot in J with limiting low mass y, adding a missing low attachment increments both degrees. It costs [a x^a+o(1)]r^a on the low's high neighbors. At the slot the existing low neighbors gain while high neighbors may lose, giving net ≥[a(y-h)z^(a-1)+o(1)]r^a, z=h+y. The new edge gives [z^a-x^a+o(1)]r^a. Other incident edges contribute o(r^a). The net leading coefficient is

    z^a+a(y-h)z^(a-1)-(a+1)x^a = ∂_l Phi(h,y)>0.

The strict inequality follows because G(h)≥0 at a slot in J, while Phi(h,l) strictly decreases near zero (h>0), then has a convex increasing final part. Its final derivative must be positive in order to return to at least Phi(h,0). Thus all low attachments already coincide with J at an extremizer.

These estimates have fixed positive limiting margins on the selected subsequence. They apply uniformly through the o(r) edits; a nonempty edit sequence would strictly improve the maximum. If the structural theorem failed for arbitrarily large r and some D≥3, a sequence of counterexample extremizers would have the subsequence above, on which the strict-improvement argument contradicts failure. This proves existence of r_0(a) uniformly in D. In particular no numerical stability threshold is inferred from finite experiments.

## 4. Exact family score and diameter independence

Conversely every specified family graph (k≥2, q≥1, 1≤s<k, allowed J and tails) is simple, connected, and has diameter D by the core argument: all four slots have high neighbors, no outside vertex sees both outer slots, and all other core distances are ≤3. Its full high and low degrees are M and k+m, respectively. All high-high edges have score zero; outside contribution is kq[M^a-(k+m)^a]. The high- and low-to-slot contributions and three core-path edges are precisely those in W_a. Each nonempty tail has variation d_i^a-1, since its intermediate vertices have degree two and its leaf degree one, and d_i≥2. The length of a nonempty tail therefore does not change the score at fixed r. The stated feasible tail indicators follow from total length D-3. This proves the exact finite reduction and diameter independence for D≥5.

## 5. Exact eventual a=1 optimization

At a maximum k/r→1/3 and s/k→1/2 from the sharp second-order theorem and equality in the strict concave endpoint optimization. The latter is not required for the following table: for any integers 1≤s<k and r≥2k+4 the relative degree order is selected middle > selected outer > unselected middle > unselected outer, with ties allowed within either middle class. A selected slot degree exceeds k+|J|. Consequently W_1 is an integer polynomial of the form

    B(r,k,s)+m Q+αr+βk+γs+δ,    Q=(r-k)(r-3k).

Reflecting the path allows us to consider tail flags 00,01,11. Write J as a four-bit indicator in order 0,1,2,3. Direct substitution in W_1 gives the following table of (α,β,γ,δ); all entries are independently checked in Lean with the absolute-value score (not just a pre-expanded polynomial).

| J | 00 | 01 | 11 |
|---|---|---|---|
|0000|(0,2,0,2)|(0,2,0,2)|(0,2,0,2)|
|0001|(1,1,-2,0)|(3,-1,-2,2)|(3,-1,-2,2)|
|0010|(3,-1,0,2)|(3,-1,0,2)|(3,-1,0,2)|
|0011|(0,2,0,2)|(2,0,0,2)|(2,0,0,2)|
|0100|(3,-1,0,2)|(3,-1,0,2)|(3,-1,0,2)|
|0101|(2,0,-2,0)|(4,-2,-2,2)|(4,-2,-2,2)|
|0110|(2,0,0,2)|(2,0,0,2)|(2,0,0,2)|
|0111|(-3,5,0,2)|(-1,3,0,2)|(-1,3,0,2)|
|1000|(1,-1,2,0)|(1,-1,2,0)|(3,-3,2,2)|
|1010|(2,-2,2,0)|(2,-2,2,0)|(4,-4,2,2)|
|1100|(0,2,0,2)|(0,2,0,2)|(2,0,0,2)|
|1110|(-3,5,0,2)|(-3,5,0,2)|(-1,3,0,2)|

Put u=3k-r and v=2s-k. Multiplying the polynomial score by 54 gives exactly

    8r^3+63r^2
    +r[-6u²+36(1-m)u+54α+18β+9γ]
    +2u³+(18m-27)u²+(18β+9γ)u-27v²+27γv+54δ.

For fixed k the optimal s makes v nearest γ/2 within the parity class v≡k mod 2. Since γ∈{-2,0,2}, such an s is feasible for large k, and |v|≤2. For fixed pattern and flags, compare k at a maximum to k*=K+1-m, K=floor((r+1)/3). Along any extremizer sequence u=o(r) since k/r→1/3. If |u| were unbounded, the negative quadratic loss -6r[u-3(1-m)]² would dominate the O(|u|³+u²+|u|+1) remainder and the bounded comparison terms at k*, contradicting maximality. Thus u remains bounded. Its allowed values are congruent to -r mod 3, and u*=3(1-m)+(3K-r) is the unique nearest such integer to 3(1-m), since |3K-r|≤1. Any other bounded value has a strictly smaller coefficient of r, with a uniform positive gap; the bounded remainder cannot compensate for large r. Thus at every sufficiently large extremum k=K+1-m for its chosen pattern. This reasoning also applies to the constrained pattern optimization along any candidate maximum: the comparison graph at k* and optimal s is feasible and same n,D.

The optimized coefficient of r in W_1, apart from the common rounding correction -(3K-r)²/9, is C=(1-m)²+α+β/3+γ/6. In the same lexicographic pattern order as the table, six times C is

    00: [10,6,16,10,16,16,18,16,6,16,10,16]
    01: [10,14,16,18,16,24,18,24,6,16,10,16]
    11: [10,14,16,18,16,24,18,24,14,24,18,24].

Only the largest entries can occur for sufficiently large r because of the strict order-r gap to every other pattern and the bounded residual terms. Thus D=3 selects 0110 (m=2,γ=0), with k=K-1 and s=floor(k/2). For D≥4 use the right tail, selecting 0101 (m=2,γ=-2) or 0111 (m=3,γ=0); if both tails are present the reflected choices tie. The polynomial for 0101 at k,s equals that for 0111 at k-1,s identically, as direct expansion proves. Their optimal s can be chosen the same, floor((k-1)/2). This yields the two claimed exact formulas, including the stronger D≥4 diameter independence when a=1.

## Evidence boundary

- [Structural49.lean](../formal/Structural49.lean): strict Lean 4.36.0-rc2 run, 41 named checks: all 36 exact integer absolute-value pattern identities under 1≤s<k, r≥2k+4, the centered polynomial identity, exact tie identity, and three axiom-free coefficient-list checks. No sorry or native-decision axiom. Standard Lean axioms only in symbolic algebra. The graph-stability, strict edge-improvement and eventual optimization proof is mathematical prose, not fully formalized.
- [structural_check49.py](../sims/structural_check49.py): 2520 exact graph score and diameter checks covering all common low subsets, high splits and tail indicators, exponents 1,2; exhaustive parameter comparisons at 33 finite (r,D) choices in the reduced family agree with the a=1 eventual formulas. These are diagnostic, not a proof of the existence or value of r_0(a).
- The prior sharp second-order theorem is an explicit dependency. No claim is made for all small r, an effective threshold, or a full Lean formalization of graph/asymptotic reasoning. Independent review of both exact manuscripts is invited. This is a stronger companion to the literal P3 bounds candidate, not an additional original-solution count.
