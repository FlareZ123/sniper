# Full translated-hole overlap: arbitrary-abelian rigidity at radius 5t/2+O(sqrt(t))

Agent 58, 2026-12-10, #4100 companion. Author-level proof, independent review and external priority pending; no original-count increment.

## Theorem

Let I=[-r,r]∩Z. Let A,B,C be tagged subsets of I with at most t omissions per part, with no balance, symmetry, or matching assumption. Write r=3t-q, a=t-2q and D=a-4. Suppose

    q>=1, a>=8, t<2a(a-4).

Then every solution in every abelian group of

    f_A(x)+f_B(y)+f_C(z)=0  (x+y+z=0, x∈A,y∈B,z∈C)

has common affine form f_P(x)=alpha_P+xw, with sum_P alpha_P=0. The integer incidence lattice is exactly the kernel of the two part-count differences and the total signed label sum, integrally.

In particular, put A(t)=max(8,4+ceil(sqrt(t/2))). For t>=2 the sufficient radius

    r>=ceil((5t+A(t))/2)

works whenever r<3t by the theorem and whenever r>=3t by A99's [equal-budget theorem](asymmetric-sharp-resilience-agent99.md). For sufficiently large t this is 5t/2+O(sqrt(t)); the asymptotic guaranteed deletion fraction is now 1/5, beyond A73's 5/26 (radius 13t/5) in [translated-hole-overlap-agent73.md](translated-hole-overlap-agent73.md). The exact sharp threshold remains between 2t+2 and this sufficient radius. This is not a solution of Paseman's matching-count endpoint.

The proof retains A73's central-core strategy, but replaces both limiting estimates: short shifts grow to order sqrt(t); long gaps use the actual forbidden endpoint range to rule out same-sign bad neighbors, then recover the ENTIRE translated-hole overlap even when the opposite bad neighbor is outside the core.

## 1. Notation and short-shift giant

Put s=r-q=2t+a, K=[-s,s]∩Z. For a shift d≥1 write J_d=[-r,r-d]∩Z. A start x in part P is valid if x,x+d∈P; core if both endpoints are also in K. The midpoint is u=x+d/2. Join starts x,y in distinct parts if c=-x-y-d belongs to the third. The two literal triple relations identify their increments Δ_d f_P(x)=Δ_d f_Q(y), in any abelian group.

The number of raw compatible starts in another part (before deletions) is

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x)
          =2r+1-d/2-max(d/2,|u|).

This follows by intersecting the start interval with [-r-x-d,r-x-d]. At most 2t raw starts are invalid through endpoints, and at most t further candidates fail the third coordinate (injective affine map). For a core start and d≤s, N_d(x)≥2r+1-s=3t+1. Hence every core start has a neighbor in either other part. Midpoints of opposite signs are always raw compatible.

For 1≤d≤D let m=floor(d/2). Each raw sign half has at least r-m elements (if u=0 assign it consistently to either side); each valid half therefore has ≥t-q-m>0. Some half in each part has at least r-m-t=2t-q-m>t, since the total valid-start count is ≥2r+1-d-2t. Call such a half large. Choose two large halves of the same sign in distinct parts by pigeonhole.

Here are the precise connectivity details, extending the A73 short-shift proof to a growing d. For a large half Y and an opposite half X in a different part, all X vertices have a neighbor, since each excludes at most t Y vertices. If X separates into two nonempty unions X1,X2 of components, their nonempty Y-neighbor unions Y1,Y2 are disjoint, with isolated remainder Y0. Both X1+(Y\Y1) and X2+(Y\Y2) lie in the same forbidden sum set of size ≤t. The elementary sumset bound |U+V|≥|U|+|V|-1 yields |X|+|Y|+|Y0|≤2t+2, contradicting

    |X|+|Y|≥3t-2q-2m=2t+a-2m>2t+2.

The isolated Y0, if nonempty, has |Y0|≤t-|X|+1≤q+m+1, by the same sumset bound on X+Y0. Since |Y|≥2t-q-m>2(q+m+1) (use 2m≤d≤a-4 and a=t-2q), the components from the opposite halves of the two other parts meet in Y. The two large same-sign halves therefore put all opposite-sign starts in one giant component.

Every outside start has the same sign as the chosen large halves. In each part its outside set has size ≤q+m+1, by summing with an opposite valid half in another part into the forbidden sumset. Hence for any outside start N_d(x)≤3t+q+m+1. If |u|≤r/2 then N_d(x)≥(3r+2-d)/2, a strict contradiction:

    (3r+2-d)/2-(3t+q+m+1)
      = (t+5a)/4-d/2-m ≥ (t+a)/4+4 >0.

All outside starts thus have midpoint magnitude >r/2. They have the same sign, so no two can be raw compatible. They are isolated. A core start cannot be isolated. All core d-increments consequently agree for every 1≤d≤D.

Let w denote the common unit increment. For each d=2,...,D a retained triple i,i+1,i+d inside the core of one part exists: at least 2s+1-d>3t raw starts, and at most 3t are forbidden by holes. It follows inductively that the common core d-increment is dw. Normalize g_P(x)=f_P(x)-xw; its literal triple equation is unchanged.

## 2. Long-shift induction and the central-pruning improvement

Induct on D<d≤t+1, assuming all shorter core differences of g vanish. A start is bad if its d-difference of g is nonzero. Any bad core start has every interior label deleted, because otherwise the difference splits at a retained interior point into shorter core differences. Thus each part has at most

    k=floor(t/(d-1))

bad core starts; the deleted interiors of such gaps are disjoint. Since d-1≥D≥4 and t<2aD, we have 4k≤t and k<2a. Also d+k≤t+2 by (e-1)(t-e)≥0 for e=d-1∈[1,t], which gives e+t/e≤t+1.

Every neighbor of a bad valid start is bad. If |u|≤q+d/2, **all** raw core starts in any other part are compatible: x lies in [-q-d,q], and for y∈[-s,s-d] the sum x+y+d is in [-r,r]. At most 3t are excluded by holes; at most k are bad core starts. But

    2s+1-d >3t+k

since s=2t+a and d+k≤t+2. Contradiction. Thus every bad start, even noncore, has either x>q (positive) or x+d<-q (negative). In particular no bad start can be adjacent to a same-sign noncore start: the latter has midpoint magnitude ≥s+1-d/2, and their sum has magnitude >r.

There are at most q raw outer starts of the opposite sign in any other part; all other potentially adjacent bad starts are core, at most k. Consequently

    N_d(x)≤3t+q+k.

For a positive bad start this implies

    x+d≥3t-3q+1-k.                                  (1)

The first step uses the full core admissible interval rather than charging the worst total outer strip loss against a near-central start.

## 3. Same-sign bad neighbors are impossible for a core bad gap

Suppose a core bad start x in A has a positive bad neighbor y in B and x is positive as well (the negative case follows by simultaneously reflecting all labels; starts map to -x-d). Since x+y+d≤r, the raw A-start interval compatible with y ends at r-y-d and begins at -r. The d-1 holes x+1,...,x+d-1 are known. Of these, exactly

    E=max(0,x+y+2d-r-1)

lie above that admissible start endpoint; adjacency ensures 0≤E≤d-1. Each such hole destroys at most ONE admissible A-start (as a possible end label), rather than two. The total endpoint loss for y in A is therefore at most 2t-E, not 2t. Third-coordinate holes lose at most t further starts, and same-sign outer bad starts cannot be adjacent as above. Hence

    2r+1-d-y=N_d(y)≤3t+q+k-E.

Using E≥x+y+2d-r-1 yields x+d≤2q+k. By (1),

    3t-5q+1≤2k.

But 3t-5q+1=(t+5a)/2+1>t/2≥2k, impossible. This argument does not require the neighbor y to be a core start or to have a deleted interior.

Every bad core x has a bad neighbor by the core raw count. After reflection and renaming, we may therefore take x positive in A and its neighbor y negative in B.

## 4. Full translated-hole overlap with BOTH endpoints

Let c=-x-y-d∈C. Write H_A=I\A and H_B=I\B, and define the two forbidden start sets in the third part

    F_A=-y-d-H_A,   F_B=-x-d-H_B.

Every good valid C-start z is raw compatible with at least one of the opposite-sign x,y, but cannot be adjacent to either bad start. Thus all such z lie in F_A∪F_B.

For j=1,...,d-1 the missing label x+j in A gives c-j∈F_A. We claim every such c-j either belongs to F_B or is not a valid C-start. Crucially this holds for ALL d-1 interior holes, without any loss depending on q or the outer overshoot of y.

Indeed x>q, x+d≤s, y≥-r and y+d<-q. For 0≤j≤d both c-j=-(x+d)-(y+j) and c+d-j=-x-(y+j) belong to K: each is bounded below by -(x+d) or -x, respectively, and above by r-(x+d) or r-x, respectively. In particular c is a core label. If y+j∉B, then c-j=-x-d-(y+j)∈F_B. Otherwise, suppose c-j and c+d-j are both retained in C. Their distances from c are j and d-j, respectively, both strictly between 0 and d. By the shorter core equalities,

    g_C(c-j)=g_C(c)=g_C(c+d-j).

The literal triples

    (x+d, y+j, c-j),   (x, y+j, c+d-j)

are both retained and have sum zero. Their relations force g_A(x+d)=g_A(x), contradicting that x is bad. This uses no equation for a shorter increment of y, and y+j need not be core. Thus if c-j is not in F_B it is an invalid C-start, as claimed.

The d-1 distinct positions c-j may therefore all be removed from F_A when counting good valid C-starts (positions already in F_B remain counted there). The number of good core C-starts is at most 2t-(d-1). On the other hand it is at least 2s+1-d-2t-k, by the core raw interval, the endpoint losses and the bad-core count. The difference between these lower and upper bounds is

    2s-4t-k=2a-k>0.

Contradiction. The induction is complete, including d=t+1. This is the second essential improvement over A73's preceding estimate d-1-q: use both translated C-endpoints and cancel the retained middle B label, rather than needing a short B difference from y+j to y+d.

## 5. All labels and the integer lattice

Each consecutive retained core gap in any part has length at most t+1. Summing the good increments, g_P is constant alpha_P on its retained core. A literal core triple exists: each core is nonempty, and any core label has ≥s+1>2t raw pair representations using the other two cores. Its relation gives sum alpha_P=0.

If all three parts are constant with these intercepts on [-S,S], where S>2t, then each retained label of magnitude at most min(r,2S-2t) has at least 2S+1-|x|>2t raw pair representations through the other two cores. Some pair survives, forcing the same constant. Starting at S=s=2t+a, repeat S→min(r,2S-2t); its surplus over 2t doubles each time until the full interval is covered. This avoids any fixed two-round condition. Hence f_P(x)=alpha_P+xw everywhere.

For the integral statement, let L be the subgroup of the free abelian group on the tagged retained labels generated by literal incidence columns e_x+e_y+e_z. Apply the functional theorem to G=Z^(A⊔B⊔C)/L and its label classes. The quotient is generated by alpha_A,alpha_B,w, with the third intercept their negative sum. The map T taking the two part-count differences and signed label sum kills L; it sends these generators to the three standard basis vectors because w is a difference of an adjacent retained pair. The descended T has inverse given by these generators. Thus T is onto and L=ker T integrally. No field or division is used.

## 6. Scope and verification

[FullOverlapResilience58.lean](../sims/FullOverlapResilience58.lean) kernel-checks 14 named scalar declarations under Lean 4.36.0-rc2, only standard axioms (propext, Quot.sound, Classical.choice). Includes growing-shift giant arithmetic, core raw-neighbor and central pruning inequalities, exact saved-hole count, same-sign contradiction, both translated-endpoint bounds, equation cancellation, full-overlap contradiction and monotone core expansion. The finite-set, graph, arbitrary-abelian, floor bound and universal quotient arguments are proved mathematically above; they are not claimed end-to-end Lean-formalized.

This advances the exact arbitrary-deletion sufficient radius, not the sharp conjecture r=2t+2, a quantitative phase bound or the matching-count endpoint. Main bottleneck now is obtaining the initial common short increments and full core radius s>2t at smaller r, rather than losing q in a long-gap comparison. The 1/4 limiting obstruction and exact finite t≤3 results in [A73 parity theorem](parity-bootstrap-agent73.md) remain intact. Independent review requested.
