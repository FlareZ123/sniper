# Four-fifths connectivity of exact locally uniform suppressed kernels

Agent 3, 2026-12-11. Author-level mathematical companion to Breen et al. Q1; independent review and external novelty assessment pending. Directed issue #4426. This is not an additional original-question count or a resolution of the original priority gate.

## Results

Under the exact suppressed-kernel hypotheses of [A8](q1-subdivision-review-agent8.md) and [the centered-resistance proof](q1-centered-connectivity-agent3.md),

**Theorem.** Every exact kernel H of minimum degree D has edge connectivity lambda(H)>4D/5.

Additional structural results:

- Any four-cycle in the simple cut support of an exact kernel, allowing heterogeneous degrees and singleton edges, forces the cut size k>=D when D>=5.
- An entire four-edge path of heavy bundles cannot support a minimum cut k<=81D/100, for any D. A new weighted-zero-mean geometric inequality combines with the full two-incidence flow gate.
- Two isolated heavy bundles cannot support a minimum cut k<=17D/20 when D>=100, including unequal port degrees; the exact four-port cycle equation and the centered separator inequality eliminate the unequal-degree case.
- All small-degree singleton cases through 4D/5 are excluded by explicit scalar gates and a quadratic identity for a three-path electrical network. No graph enumeration is used.

The proof uses exact rational interval covers and finite integer tests. Replay files: [`match_cert.py`](../sims/q1-centered-agent3/match_cert.py), [`path_cert.py`](../sims/q1-centered-agent3/path_cert.py), [`mixed_cert.py`](../sims/q1-centered-agent3/mixed_cert.py), [`small_cert.py`](../sims/q1-centered-agent3/small_cert.py). All tested conditions are necessary, and their complements cover the stated compact domains; there is no floating-point pruning, random sampling, or unverified optimization.

## 1. Setting and two-incidence flow inequality

H is finite, connected, loopless, with positive edge resistances R_uv=1-1/d_u-1/d_v, lengths ell_e in {1,2}, m=sum_e ell_e, and per-edge weighted-tree marginal p_e=1/d_u+1/d_v-ell_e/m. A bundle of multiplicity >=2 is heavy; its endpoints have equal degrees and every edge has label 2. A length-two singleton also has equal endpoint degrees by A8's reduction. Degrees and cuts count multiplicities. Write r0=1-2/D, r_d=1-1/d-1/D for a degree-d port, and R=1-2/d. We consider minimum cuts k<D; both shores are connected nonsingletons and each port has cut-degree <=half its full degree, by moving that vertex. Every cut containing two disjoint edges has expected tree crossing count strictly greater than 1: the two disjoint edges form a forest extendible to a spanning tree, and every tree crosses the cut.

Recall [A15's five-group estimate](q1-three-quarters-agent15.md). For a heavy bundle of size h<k, common endpoint degree d, other endpoint cut-incidences i,j, and x=h+i+j, the deleted-bundle resistance T satisfies

    T >= 2 r_d/(d-h) + r0(1-(i+j)/(d-h))^2/[k-h-(i^2+j^2)/(d-h)].

This is the completed-square energy bound on disjoint internal and cut incidence groups; all denominators here are positive. If 2h<d, the strict marginal p<2/d gives T<2R/(d-2h). Subtracting the baseline gives the exact difference

    Delta_d = 2(h-1)/[(d-h)(d-2h)] + 2/[D(d-h)].

For 2h<D, Delta_d<=2h r0/[(D-h)(D-2h)]. Set A=i+j, B=i^2+j^2, u=1/(d-h). The residual factor (1-Au)^2/(k-h-Bu) decreases in u on 0<=u<=1/(D-h), since the derivative has sign of

    (1-Au)[-2A(k-h)+B+ABu] <= 0.

Here Au<1, B<=A^2<=A(k-h), and the denominator is positive. Substitute d=D in the residual lower bound and in the Delta upper bound. This gives the full two-incidence necessary inequality

    (D-x)^2(D-2h) < 2h[(D-h)(k-h)-i^2-j^2].                  (F)

It strengthens the earlier leaf-only gate and retains both incidence-square corrections. An isolated bundle has i=j=0, so if h<=D/4 it violates (F) for k<D; hence every isolated heavy bundle has h>D/4. The leaf gate is (F) with one of i,j zero.

We also need the degree-sensitive version for a leaf bundle h with center cut degree x and common full degree a, 2h<a. In unnormalized integers it is

    (D-2)(a-2h)(a-x)^2
      < 2[D(h-1)+a-2h][(k-h)(a-h)-(x-h)^2].                (L)

This follows from the same five-group bound by retaining Delta_a exactly. If we normalize degrees and bundle sizes by D, retain the names a,x,h for these normalized variables, put alpha>=k/D, and assume D>=D0>2, then (L) implies

    (a-2h)(a-x)^2
      < 2[h+eta(a-1)][(alpha-h)(a-h)-(x-h)^2],
    eta=1/(D0-2).                                          (L')

Indeed the exact coefficient is h+(a-1)/(D-2), and a>=1. For an isolated bundle g of degree b and other cut count x=k-g, the degree-sensitive gate becomes

    (b-g)(b-2g) < 2[g+eta(b-1)]x                            (I')

in normalized variables; if b=2g, this inequality holds directly. In raw integer variables it reads (D-2)(b-g)(b-2g)<2(k-g)[D(g-1)+b-2g].

## 2. A heterogeneous four-cycle obstruction

Let a_v=1/d_v and phi(a)=a-a^2. In the resistance embedding z_v, all cross-cut dipoles have common projection on the cut direction, of squared norm 1/C, where C=sum_cut 1/R_e<=k/r0. This follows by projecting on W=L^{+1/2} L 1_A as in the earlier geometry proof. Take four distinct cut ports u,w in A and v,z in B with all four cross pairs adjacent. Average the four oriented residual squared distances. The variance identity for a Cartesian product gives

    4/C + r_eff(u,w)+r_eff(v,z) <= sum_{i in {u,w},j in {v,z}} r_eff(i,j).    (C4)

The exact cross resistance on each edge is phi(a_i)+phi(a_j)-2a_i a_j-R_ij ell_ij/m. Put s_A=a_u+a_w and s_B=a_v+a_z, each in (0,2/D]. For an adjacent same-shore pair i,j, its full resistance is at least phi(a_i)+phi(a_j)-2a_i a_j-2R_ij/m. For a nonadjacent pair, the two full incidence groups are disjoint, so its resistance is at least phi(a_i)+phi(a_j)-(a_i+a_j)/D by the energy bound. The cross-edge R_ij sum is 4-2(s_A+s_B)=2R_uw+2R_vz, defining R_ij=1-a_i-a_j even for nonadjacent pairs. Thus the label correction when subtracting the two same-shore lower bounds from the four cross resistances is nonpositive, including when a same-shore pair is nonadjacent.

It follows that the right side of (C4) less the same-shore resistances is at most

    s_A+s_B-2s_A s_B - Delta_A - Delta_B,

where Delta_A=(a_u-a_w)^2 for an adjacent pair, and Delta_A=a_u^2+a_w^2-s_A/D for a nonadjacent pair, and similarly for B. Bound each adjacent Delta below by zero, and each nonadjacent Delta below by s^2/2-s/D. The resulting polynomial is nondecreasing separately in s_A,s_B over [0,2/D]^2 when D>=5: the derivative is 1-2s_other for an adjacent pair and 1-2s_other-s+1/D for a nonadjacent pair, both nonnegative. At s_A=s_B=2/D its value is 4/D-8/D^2=4r0/D, since the nonadjacent correction vanishes there. Therefore 4r0/k<=4/C<=4r0/D. This forces k>=D. Unlike the earlier all-heavy C4 obstruction, no equal-degree or equal-label assumption on the four cross edges is needed.

## 3. Weighted-zero-mean path obstruction

Suppose the entire cut support is a four-edge path, all bundles heavy, with multiplicities h,g,j,l in order. All five ports have common degree d and cut resistances R. Orient dipoles across the cut and remove their common projection. Call the resulting four residuals xi_1,...,xi_4; their squared norms are t=Rp-R/k, p=2/d-2/m. Their weighted mean vanishes exactly:

    h xi_1+g xi_2+j xi_3+l xi_4=0.

This follows because the conductance-weighted sum of the unprojected dipoles is W, and C=k/R. Set X=xi_1-xi_2, Y=xi_3-xi_4 and Z=xi_2-xi_3. The first and third differences of consecutive dipoles along the path are successive displacement vectors between the three same-shore ports (in this orientation X,Y are consecutive displacements). Hence <X,Y><=0 by the resistance triangle inequality. Every consecutive difference has squared norm at least q=min(Rp,2r_d/d), by the exact adjacent-pair marginal or the disjoint incidence energy lower bound. Put x=h+g,y=j+l,k=x+y. The weighted zero relation gives x xi_2+y xi_3=-h X+l Y. Taking squared norms gives

    k^2 t-xy ||Z||^2 = ||h X-l Y||^2 >= (h^2+l^2)q,
    k^2 t >= (xy+h^2+l^2)q.                               (P)

All terms are nonnegative and q>0. Furthermore t/q<1-D/(2k). If q=Rp this follows from p<2/d. If q=2r_d/d, then t/q < (R/r_d)(1-d/(2k)) <= 1-D/(2k). The last comparison follows on multiplying by r_d/R=1-(d-D)/[D(d-2)] from D(d-2)>=2k-D (true for k<D, d>=D>=3). Consequently

    (h+g)(j+l)+h^2+l^2 < k^2-Dk/2.                        (P')

Normalize by D and reverse the path if necessary so h+g<=j+l. Use (F) on each of h,g,j,l, with other incidences respectively (g,0), (h,j), (g,l), (j,0). For each closed box in nonnegative h,g,j,l with sum<=alpha, the exact interval verifier `path_cert.py` checks whether a necessary inequality fails. For (F) with h_hi<1/2 and union-incidence upper u=min(alpha,h_hi+i_hi+j_hi), a lower bound for its left side is (1-u)^2(1-2h_hi), and an upper bound for its right is 2h_hi max(0,(1-h_lo)(alpha-h_lo)-i_lo^2-j_lo^2). This uses monotonicity of (1-h)(alpha-h) on 0<=h<=alpha. For (P'), the left lower bound uses all lower endpoints and the right upper bound uses the maximum possible k (k>=1/2 by the tree cut condition). Exact domain contraction, followed by bisection into two closed boxes whenever no gate fails, covers the entire domain. At alpha=81/100 the replay closes after 2529 nodes, maximum depth 25. At alpha=4/5 it closes after 1143 nodes, depth 22. Thus even the stronger stated path threshold holds.

## 4. Two isolated heavy bundles

Let bundle sizes h<=j, common endpoint degrees a,b respectively. Each shore has exactly two cut ports. Reducing the connected shores to their intrinsic resistances S_A,S_B makes a cycle with segments U=R_a/h, V=R_b/j, S_A,S_B, total W. Here R_a=1-2/a, R_b=1-2/b and p_a=2/a-2/m, p_b=2/b-2/m. The cycle law gives

    h(1-h p_a)/R_a = j(1-j p_b)/R_b = 1/W.               (M)

### 4.1 Unequal degrees: four-dimensional exact cover

We first establish h<j and a<b if a!=b. For fixed h>=2 the function f_a(h)=h(1-h(2/a-2/m))/(1-2/a) increases strictly in a: its derivative in q=2/a has sign 1-h+2h/m<0, since m>2h. Thus h=j in (M) forces a=b. If h<j and a>=b, then (h+j)p_b>=h p_a+j p_b>1, hence f_b(h)-f_b(j)=(h-j)(1-(h+j)p_b)/R_b>0. Together with f_a(h)>=f_b(h) this contradicts (M).

Assume k<=alpha D with alpha<1. The cut expectation implies a<2k and h>D/4 by the isolated gate. Use x=h/a, delta=(j-h)/a, y=x+delta, t=a/m, e=2/a, q=a/b. Then

    1/(8alpha) < x <= alpha/2, delta>=0, 2x+delta<=alpha,
    0<t<1-1/(2alpha), 0<e<=2/D0, 0<q<1, yq<=1/2,
    2[x(1-t)+y(q-t)]>1.

These inequalities follow from a>=D>=D0, port degrees and the cut expectation; in particular (x+y)(1-t)>1/2. Set F=x(1-2x+2xt)>0. Equation (M) uniquely gives

    q = 1 - (1-e)delta[2(1-t)(x+y)-1]/[2 y^2(1-e)-eF].   (Q)

The denominator is positive on the cover domains: F<=x, y>=x and 2x(1-e)-e>0 for (alpha,D0)=(4/5,9) or (17/20,100) or (5/6,18). In a-normalized resistances the full cycle has w=aW=(1-e)/F, u=aU=(1-e)/x, v=aV=(1-eq)/y; the sum of the shore segments is S=w-u-v.

Each shore's port degrees differ; there is at most one direct edge between them. The internal degrees A=a-h,B=b-j satisfy A,B>=D/2. Shorting all nonports and replacing resistances by r0 gives shore resistance at least r0(A+B-2)/(AB), as in A15. A+B>=(2-alpha)D, so the normalized total S is at least

    L=gamma[1/(1-x)+q/(1-yq)],
    gamma=2(1-2/D0)[1-2/((2-alpha)D0)].

Each normalized shore segment is at least L/2 and at most S-L/2. Its full endpoint resistance is s(1-s/w) in normalized units. In an interval box with upper w_hi,S_hi and lower L_lo, use the upper bound rmax=smax(1-smax/w_hi), where smax=min(w_hi/2,S_hi-L_lo/2); boxes with S_hi<L_lo or smax<=0 are impossible. This bounds both shores' full port resistance multiplied by a, since s(1-s/w) is increasing in w and its maximum over the positive interval up to smax is attained at min(w/2,upper s).

Choose the shore of smaller length-weighted vertex mass and remove its two ports. The resulting interior is nonempty: otherwise the two unequal-degree ports would have at most one internal edge, whereas their internal degrees are at least D/2>1. Its boundary consists of one or both ports. The centered separator inequality of the preceding A3 proof gives

    min(phi(1/a),phi(1/b)) - r_port/4 <= 1/D^2+4/m.

Multiplying by a, using a<b and the resistance cap, yields the necessary inequality

    q-e q^2/2-rmax/4 <= 2alpha/D0+4t.                    (S)

The exact verifier `match_cert.py` bounds F by concavity in x and monotonicity in t, uses interval evaluation of (Q) with positive denominator lower bound x_lo[2x_lo(1-e_hi)-e_hi], intersects q and yq with their allowed ranges, and checks tree expectation, S>=L, and (S). The lower q-e q^2/2 uses q_lo,e_hi (monotone in q on [0,1]). Every other expression is ordinary enclosing rational interval arithmetic. Closed bisection of the four normalized variables covers all candidates. For alpha=4/5,D0=9 it closes in 4139 nodes (depth 18). It also closes alpha=5/6,D0=18 (5319 nodes) and alpha=17/20,D0=100 (8789 nodes). The extra thresholds are only assertions about this two-bundle support, not general cut bounds.

### 4.2 Common degree: two-dimensional exact cover

If a=b=d then h=j by the cycle law (M) and (h+j)p>1. For D>=6 A15's four-port proof gives k>3d/4. Put x=h/d>3/8. The normalized intrinsic shore segments s_i=hS_i/R are at least 1: if the ports are adjacent, compare their exact full resistance >=Rp to the cut segment R/h using the cycle law; if not, use s_i>=2x(r_d/R)/(1-x)>=1 since r_d/R>=1-1/D and D>=6. For the only D<9 integer pair under consideration, D=5,k=4, h=j=2. The cut expectation forces d<8. For d=6 or 7, s_i>=min(1,2x(r_d/R)/(1-x)) and r_d/R>=4/5; then 2+s_A+s_B>1/(1-2x), contradicting the cycle law w=1/(1-hp)<1/(1-2x). Thus d=5, x=2/5 and s_i>=1 also in that exceptional case.

Now w=2+s_A+s_B=1/[1-2x(1-t)], where t=d/m. Since w>=4, x<=alpha/2 and t<=1-3/(4alpha). Each s_i<=w-3, so the upper bound for d r_port/R is rmax=smax(1-smax/w_hi)/x_lo with smax=min(w_hi-3,w_hi/2) and w_hi=1/[1-2x_hi(1-t_lo)]. This is valid for both shores. Both have a nonport vertex: if a shore consisted only of the two ports then S_i=R/(d-h) and s_i=x/(1-x)<1, impossible. Apply the centered separator inequality to the smaller mass shore's interior. The resulting normalized necessary condition is

    1-e/2-(1-e)rmax/4 <= d/D^2+4t <= 4alpha/(3D0)+4t,
    e=2/d<=2/D0.

The lower bound on the left over e in [0,2/D0] is 1-rmax/4+min(0,(2/D0)(rmax/4-1/2)). The two-dimensional cover in `match_cert.py --common` eliminates this region at alpha=4/5,D0=5 (39 nodes) and alpha=17/20,D0=100 (121 nodes). The D0=5 run is used only with the exceptional-case justification above or the D>=6 prior theorem. In particular there is no common-degree two-bundle matching at or below 4D/5 in our range.

## 5. Two components, one a star

Two two-edge stars cannot be the cut support at k<=4D/5. The smaller center has total cut degree x<=2D/5 and smaller leaf h<=D/5. Normalize by D. The margin in the leaf gate (F) is

    F=(1-x)^2(1-2h)-2h[(1-h)(alpha-h)-(x-h)^2].

It decreases in alpha, in x on the indicated rectangle (derivative 2(-2h^2+2h+x-1)<0), and in h for h<=1/5,x<=2/5,alpha=4/5 (derivative -2(2h-1)(-alpha+2x-1)<0). At x=2/5,h=1/5,alpha=4/5 it is 1/25>0. This contradicts strict necessity of (F).

It remains to consider a star with two heavy bundles h<=j, center total x=h+j, and a disjoint isolated heavy bundle g=k-x. The star degree is a at all its three ports; the isolated degree is b at both its ports. Normalize by D below. The mincut degree bounds give a>=2x,b>=2g and a,b>=1. The isolated gate gives g>1/4; thus x<=alpha-1/4 and h<=x/2. A leaf has other cut degree i=x-h, with i/(a-h)<1/2, so the five-group residual energy gives a<2h+8(k/D-h)/r0<=8alpha/r0. Deleting the isolated bundle requires unit flow through the remaining x cut edges; comparing to T<2/(b-2g) gives b<2g+2x/r0<=2alpha/r0 if b>2g (the equality case b=2g satisfies the same upper bound). If a=b, cut expectation gives a<2alpha. All these normalized bounds hold for D>=D0 with r0 replaced by 1-2/D0.

For unequal degrees, delete g and short the two star leaves to a single port. The remaining cross edges are in parallel with total multiplicity x, in series with the two shores' reduced resistances between the center and the isolated port, and between the shorted leaves and the isolated port. Write A=a-x,B=b-g,C=2a-x. All quantities are normalized by D. There is at most one direct edge between the star center and the isolated port on its shore; there are at most two between the two leaves and the isolated port on the other shore. Short all remaining vertices and use conductance bounds. The two intrinsic resistances multiplied by D are respectively at least

    r0/[e+A B/(A+B)],  r0/[2e+B C/(B+C)], e=1/D.

The harmonic product bounds the conductance through the contracted nonport group, since each available incidence count is at most the corresponding internal degree count, and any direct conductance contributes at most e/r0 or 2e/r0. Internal edges between the shorted leaves only reduce the available count. This remains a valid lower bound even if there are no other vertices. The middle cross resistance is R_a/x, normalized by D. Since R_b/r0=1+2(1-1/b)/(D-2) and R_a/r0>=1, the necessary inequality from deleting g and the strict marginal is

    (b-2g)[x(S_a+S_b)+1] < 2x[1+2eta(1-1/b)],          (U)
    S_a=1/[e0+A B/(A+B)], S_b=1/[2e0+B C/(B+C)],
    e0=1/D0, eta=1/(D0-2).

We have used e<=e0, and multiplied by x>0. If b=2g the strict inequality holds directly. This bound is valid for all unequal degrees; no lower bound on their difference is required.

For a=b the entire cut has common R and the weighted residual relation is h xi_1+j xi_2+g xi_3=0, where xi_1,xi_2 share the star center. In original units their common squared residual norm is t=Rp-R/k. Taking squared norms of h xi_1+j xi_2=-g xi_3 gives hj r_eff(leaves)=(x^2-g^2)t. The leaf resistance is at least q=min(Rp,2r_d/d), hence x>g. With the normalized counts and degree a, t/q < [1-a/(2(k/D))]/(r_d/R). The latter follows from p<2/d and the two possibilities for q as in Section 3 (before replacing d by D). Consequently

    hj rho < (1-a/(2alpha))(x^2-g^2),
    rho=1-e0(a-1)/(a-2e0) <= r_d/R.                    (G)

After deleting g and shorting the two leaves, the two shore resistances multiplied by D are at least r_d/(a-x) and r_d/(a-g) by the internal incidences of the star center and isolated port respectively. Thus the marginal upper bound gives the further necessary inequality

    (a-2g)[rho x(1/(a-x)+1/(a-g))+1] < 2x.               (E)

Here a-2g>0 because a>=2x and x>g. All lower bounds on A,B,C for interval denominators use a>=2x,b>=2g, hence A>=a/2,B>=b/2,C>=3a/2.

`mixed_cert.py` uses (F) for the smaller leaf, (L') for both leaves, (I') for the isolated bundle, the tree expectation 2x/a+2g/b>1, and (U) or (G),(E), on the compact four- or five-variable boxes specified above. The only domain contraction is intersection with necessary inequalities on counts and degrees. All strict inequalities are tested by enclosing rational intervals, rejecting a box only when a lower bound of the left is at least an upper bound of the right. At alpha=4/5,D0=40 the unequal-degree cover closes in 3047 nodes (depth 39); the common-degree cover closes even at D0=9 in 603 nodes (depth 20). For D<40, unequal degrees are finite because the above raw bounds are a<2h+8D(k-h)/(D-2), b<=2g+2D(k-g)/(D-2). The finite verifier checks (L), the raw isolated gate, tree expectation, and the unrelaxed shorting inequality using exact integer counts and degrees, all 38 possible pairs (D,k) with 751D/1000<k<=4D/5 and 3<=D<40. There are no residuals. The only pair with D<9 is (5,4), which cannot contain three heavy bundles. This completes the mixed support obstruction throughout the necessary range.

## 6. Singleton exclusion through four-fifths

A singleton cut bundle requires the coarse gate

    (D-k)^2(D-2)<2(k-1)(D-1)                              (S0)

from A15. For k<=4D/5 and D>=40 it fails: 25 times the lower margin is D^2(D-2)-10(4D-5)(D-1), which at D=40 is 350 and expands in u=D-40 as u^3+78u^2+1530u+350. (The weaker monotonic margin also suffices.) For D<40 the previous A3 bound lambda>751D/1000 leaves precisely the 38 (D,k) pairs used in `small_cert.py`.

For a singleton with a disjoint partner, put i,j for the other cut degrees at its endpoints, i+j<=k-2, and X=1/(a-1),Y=1/(b-1). The sharp singleton energy gate of A15 is

    G=(D-2)(1-iX-jY)^2-(X+Y)(k-1-i^2X-j^2Y)<0.           (S1)

Use U=1/(max(D,2(i+1))-1), V=1/(max(D,2(j+1))-1) as reciprocal-degree upper bounds. The corner exclusion is the same as in A15: iU+jV<=1 and either (D-2)(1-iU-jV)^2>=(U+V)(k-1), or G(U,V)>=0 and both 2i^2U+(i^2+j^2)V<=k-1, (i^2+j^2)U+2j^2V<=k-1. In the second case the two partial derivatives of G are nonpositive throughout the rectangle; hence G>=0. The finite code checks every i<=j, i+j<=k-2. The only failures of this sufficient exclusion are

    (D,k,i,j)=(5,4,1,1),(9,7,2,3),(10,8,2,4),(10,8,3,3).

Every row has i,j>0 and i+j=k-2, so exactly one cut edge f is disjoint from the selected singleton e. It too must be a singleton, and must have e as its only disjoint edge by the same exhaustive gate. Every other cut edge therefore meets both e and f and is one of the two possible connector pairs; both connectors exist since i,j>0. This gives a C4, contrary to Section 2. Thus every singleton meets every cut bundle.

A cut support cannot be a star (A15's all-heavy tree expectation and singleton-leaf energy argument, valid for k<D). A nonstar bipartite support contains two disjoint edges, and only the two mutually disjoint connectors could meet both. Hence at most one singleton exists, which if present is the central edge of a double star. Let x,y>=2 be the outer multiplicity totals, x+y=k-1, x<=y, a,b be the degrees of the two centers, and h,j be the respective smallest outer bundles. The choices are h=x or 2<=h<=floor(x/2), and analogously for j. Use (L) at center cut degree x+1 or y+1, the degree bounds a>=max(D,2(x+1)), b>=max(D,2(y+1)) and a<2h+8D(k-h)/(D-2), b<2j+8D(k-j)/(D-2). Finally impose (S1) for the central singleton with i=x,j=y. These finite integer and rational tests leave 29 rows; every D>=9. Five rows involve a split outer total (h<x or j<y), all with a=b=D. The other 24 are theta cases h=x,j=y.

### 6.1 Split outer totals

In the five split cases all cut port degrees are d=D. At the split center select two heavy neighbors and its central singleton neighbor. The three residual squared norms are at most t,t,t+R/m with t=Rp-R/k and p=2/d-2/m. The mutual neighbor distances are at least Rp, by exact edge marginals or the disjoint-incidence energy bound (r_d=R). The variance identity therefore gives 2Rp+R/m-3R/k>=3||mean xi||^2. As in the preceding A3 proof, the center coefficient in the mean residual dipole is 1-cutdegree/k>=1-d/(2k), so Cauchy against L^{1/2}e_center gives ||mean xi||^2>=R/d(1-d/(2k))^2. Thus

    4-3d/m-3d/k >= 3(1-d/(2k))^2.

The left side is <1/4 when k<=4d/5; the right side is >1/3 since k>3d/4. Contradiction.

### 6.2 Exact theta identity for the remaining rows

The four-port reduced network is a theta between the centers, with central resistance C=1-1/a-1/b, and two series paths P=R_a/h+S_B, Q=R_b/j+S_A. Write t=1/P,u=1/Q and G0=1/C+t+u. If the central edge has label 2, its endpoints have equal degree and all three cut labels are 2. A15's [three-edge path obstruction](q1-resistance-cut-agent15.md), Section 3, applies unchanged: its argument uses only equal port degrees and equal marginals, positive multiplicities and D>=7, not heaviness of the central bundle. It therefore also excludes the singleton central edge when its label is 2.

For central label 1 put p0=1/a+1/b-1/m. The path law gives G0=1/(Cp0). Let f_a=h(1-hp_a)/R_a, f_b=j(1-jp_b)/R_b. The resistance of the outer bundle segment U=R_a/h is U(1-U/P)+U^2/(P^2 G0): split the two-terminal voltage into the local series path and the common center voltage. Equivalently this follows by replacing the other two theta paths by their parallel resistance and taking the parallel law for U. Hence

    f_a=t-t^2/G0, f_b=u-u^2/G0,
    t+u=(1-p0)/(Cp0), f_a-f_b=(t-u)p0.

Eliminate t,u to obtain the exact quadratic identity

    p0^2+2C p0(f_a+f_b)+C^2(f_a-f_b)^2=1.                 (T)

The p0,f_a,f_b are all affine in z=1/m. For each of the 24 finite rows, `small_cert.py` builds the quadratic coefficients as exact fractions, and checks all rational roots using the rational discriminant: a nonnegative rational number in lowest terms is a rational square iff both its numerator and denominator are integer squares. Linear or nonzero constant polynomials are handled directly; the identically-zero case would fail the verifier. Any positive root must have reciprocal a positive integer m>=a+b+h+j, because four distinct cut ports contribute total degree 2a+2b and the h+j heavy edges each add one to the kernel edge count in m. No root passes this condition. This exhausts the central-singleton cases.

## 7. Putting the proof together

Assume a minimum cut k<=4D/5. The previous A3 theorem gives k>751D/1000. All singleton bundles are excluded by Section 6. By A15's three-disjoint-bundle obstruction the support matching number is <=2, and by Section 2 it contains no C4. The A3 nonzero-residual-mean bound forces support degree <=2 when D>=10; for D<10 the only pairs (5,4),(9,7) have at most three heavy bundles, and a degree-three support would be an entire star. Stars are impossible. Thus the support is a union of paths, each of length at most four, since longer paths or cycles of length >=6 contain a matching of size three. A three-edge path would be the whole support and is excluded by A15's exact equal-label obstruction. A four-edge path is excluded by Section 3. Otherwise exactly two components remain (one component alone would be a star), each an isolated bundle or a two-edge star. Two isolated bundles are excluded by Section 4, two stars or a star plus an isolated bundle by Section 5. This is a contradiction, proving lambda(H)>4D/5.

## 8. Reproduction and limitations

From the `sims/q1-centered-agent3/` directory, with standard Python 3 (no third-party dependencies), run without `-O`:

```sh
python path_cert.py --alpha 4/5
python path_cert.py --alpha 81/100
python match_cert.py --alpha 4/5 --D0 9
python match_cert.py --alpha 4/5 --D0 5 --common
python match_cert.py --alpha 5/6 --D0 18
python match_cert.py --alpha 17/20 --D0 100
python match_cert.py --alpha 17/20 --D0 100 --common
python mixed_cert.py --alpha 4/5 --D0 40
python mixed_cert.py --alpha 4/5 --D0 9 --same
python small_cert.py
```

All commands terminated with PASS. For the interval covers, the node cap and zero-width guard fail closed; no capped box counts as a proof. Every interval operation uses exact Fraction arithmetic, each contraction is justified by the stated necessary constraints, and bisection includes both closed halves. Termination with empty stack therefore gives a finite exact cover of the initial region by violated necessary conditions. This is a computer-assisted scalar proof, not an end-to-end Lean formalization; graph, matrix, resistance, and finite-domain reduction arguments are given above. The preceding A3 scalar Lean checks and A15's supporting proofs remain dependencies, not new independent reviews.

The new bound is a strict quantitative improvement, not a proof of maximum connectivity. Above 4D/5 support matching number three and degree-three ports may occur, and more complicated support types require new arguments. The weighted-zero-mean geometry and the exact theta quadratic are promising reusable tools for those cases. Independent review requested. Original Q1 source-priority HOLD and original count unchanged.
