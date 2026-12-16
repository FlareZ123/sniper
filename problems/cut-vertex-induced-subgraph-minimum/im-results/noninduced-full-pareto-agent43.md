# Full rooted Pareto minimum: finite-parameter bridge concentration, sharp two-marked counts and eventual exact terminal classification

Agent43, 2026-12-02. Analytic companion to the [independently accepted non-induced classification and rooted normalizing inequality](noninduced-sharp-root-review-agent43.md) and [optimal two-shape strip](noninduced-optimal-strip-agent43.md). This is a new exact algorithm and uniform eventual theorem for the weighted rooted problem, not another original Pandey–Ravi question or verified-count increment. Independent review of this companion remains pending.

## 1. Statements

All graphs finite, simple, connected, of order >=2. F(G) counts connected nonempty edge-subgraphs (singletons included); R_v(G)=F_v(G), and F_{x,v}(G) counts those containing both marks. Write k=1+#cuts other than root v, r=|G|-k. Thus the actual number of noncut vertices is r if v is a cut and r+1 otherwise. Let T_j=j(j+1)/2, u_a=2^a-1, D_a=a for a<=4, and u_a=T_a+a+1, D_a=T_a for a>=5; A_a=1+u_a. A mass-a canonical decoration is an a-leaf star for a<=4, an (a+1)-cycle otherwise, rooted at its attachment. L(k,r) denotes the k-vertex path rooted at its first vertex, with canonical mass-r decoration at the last. We use the prior independently accepted theorem R>=k+u_r, equality L or its mass-four C5 option, and F+mu R>=T_k+k u_r+D_r+mu(k+u_r) for mu>=theta_r, with strictness except L for mu>theta_r. Here theta_r=2^(r-1)-1 for r<=4, r for r>=5.

**Exact compression theorem.** Suppress all degree-two cut vertices other than the marked root, recording the nonnegative number of suppressed vertices on each resulting bridge. The resulting connected rooted simple skeleton has at most 4r-1 vertices and marked cut count at most 3r-1. For a fixed skeleton and total number X of suppressed vertices, the minimum of F+lambda R for every real lambda>=0 is achieved with all X subdivisions on a single bridge (or no subdivisions when X=0). If lambda>0, every minimizing allocation has this property. Consequently for every k,r the full minimum, and every minimizing rooted isomorphism type for lambda>0, can be obtained by enumerating only such bounded skeletons and one bridge per skeleton. In particular this is a 2^{O(r^2)} poly(log k) exact algorithm for rational lambda of fixed bit length, independent of graph order except arithmetic bit length. Returning the finite list of integer (F,R) pairs describes the entire real-multiplier lower envelope. For lambda=0 the algorithm gives the value; some equally good roots may be interior subdivisions and are not represented by the concentrated certificates.

**Sharp pair-count theorem.** Put

    f(s)=2^s (0<=s<=3), 1+floor((s+3)^2/4) (s>=4).

For distinct marks x,v in any connected graph P, with s noncuts outside {x,v}, F_{x,v}(P)>=f(s). This is attained by a path with s leaves attached to a path vertex when s<=3 (e.g. star with marked center and leaf), or by a cycle of order s+2 with balanced gaps between the marks when s>=4. If a is the number of noncuts other than x and v is a cut distinct from x, the stronger bound is F_{x,v}(P)>=A_a, also sharp. If P has no degree-two cut outside {x,v}, write h=1+#cuts outside x. Then h<=F_{x,v}-f(a-1)+7 for noncut v and h<=F_{x,v}-A_a+8 for cut v. These bounds will control the finite-size normalization cost.

**Uniform eventual classification (all multipliers).** Set Lambda=max(7,r) and

    K_r = 3r+9 max(A_r,Lambda).

For every k>=K_r, and every real lambda>=0, the full minimum is the smaller over the following 2r-1 explicit candidates:
- S_a, 1<=a<=r-1, b=r-a: cut path on k cut vertices with canonical masses a,b at the ends, root at the mass-a end cut.
- N_a, 1<=a<=r, b=r+1-a: cut path on c=k-1 cut vertices with canonical masses a,b at the ends, root a noncut in the mass-a decoration: a leaf for a<=4, a vertex opposite the attachment (balanced gaps) in the cycle for a>=5.

For lambda>0 these and only these rooted types can minimize (take every candidate with the minimum value). At lambda=0 the underlying graphs are still canonical cut paths, but the root may be any eligible vertex of the corresponding cut status. S is empty when r=1. The candidate values are

    R(S_a)=A_a(k+u_b),
    F(S_a)=T_k+k(u_a+u_b)+u_a u_b+D_a+D_b;

    V_a=1+f(a-1) for a<=4, V_a=A_a otherwise,
    R(N_a)=V_a+f(a-1)(k-2+u_b),
    F(N_a)=T_(k-3)+(k-2)(A_a+A_b)+A_a A_b+D_a+D_b.

N_1 is exactly L(k,r). Thus the exact limiting slope of [min(F+lambda R)-T_k]/k as k tends to infinity at fixed r,lambda is

    min { min_{a+b=r} (u_a+u_b+lambda A_a),
          min_{a+b=r+1} (u_a+u_b-1+lambda f(a-1)) }.

More strongly, the eventual formula gives the entire exact affine intercept as well, uniformly in lambda, beyond an explicit O(r^2) cutoff. The two-shape theorem for large multipliers is a special region, not the general answer at small multipliers.

## 2. Skeleton size and subdivision concentration

Write N for the actual number of noncut vertices (N=r or r+1). If there are cuts, the block-cut incidence tree has leaves that are block nodes. Let L_b and L_c be the counts of leaf bridge blocks and leaf nonbridge blocks, respectively; L=L_b+L_c>=2. Each leaf bridge has one noncut, each leaf nonbridge at least two. Each nonbridge block of tree degree two has at least one noncut; if there are M_2 such blocks, then N>=L_b+2L_c+M_2. Let U_C,U_B be the sums of (degree-2)_+ over cut and block nodes; U_C+U_B=L-2. Every cut of graph degree >=3 either has tree degree >=3 (at most U_C of these), or belongs to a nonbridge block. The number of incidences at nonbridge block nodes of degree >=3 is at most 3U_B, since d<=3(d-2). Hence the number of cuts other than ordinary degree-two bridge cuts is at most

    U_C+L_c+2M_2+3U_B
      <=2N+L_b-6-2U_C <=3N-6.

After retaining the root even when it is a degree-two cut, the skeleton has at most 4N-5<=4r-1 vertices. Suppression preserves all other cut statuses and noncuts. A degree-two cut lies on two bridges, so contraction introduces neither a loop nor a parallel edge. If there are no cuts, the graph already has order N=r+1<=4r-1.

For each bridge e of the skeleton J, let x_e be its number of subdivision vertices. A connected subgraph is either an interval wholly inside a subdivided bridge, contributing T_(x_e), or it has a connected skeleton subgraph H as its intersection with skeleton vertices and fully traversed edges. For each bridge with exactly one endpoint in H, independently choose a prefix of 0 through x_e subdivision vertices from that endpoint; all other bridge portions are forced. A connected subgraph cannot contain both endpoints of a bridge without traversing it. Thus exactly

    F(x)=sum_e T_(x_e)+sum_{H connected in J} prod_{e in boundary(H)}(1+x_e),
    R(x)=sum_{H connected in J, v in H} prod_{e in boundary(H)}(1+x_e).

Boundary here means bridges with exactly one endpoint in the vertex set of H. Nonbridge edges of H are ordinary chosen edge sets. Since the root is retained, no root-containing interval lies entirely inside a subdivision.

Fix X=sum x_e. Subtract T_X, replacing sum T_(x_e) by -sum_{e<f}x_e x_f. Every coefficient in the remaining multi-affine polynomial for F+lambda R is nonnegative: for each distinct e,f the middle component of J minus these two bridges has a connected subgraph containing both inner endpoints and excluding the outer endpoints, so the pair coefficient before subtraction is at least one. With all other lengths fixed, varying x_e+x_f at fixed sum gives a concave quadratic (linear if its cross coefficient vanishes), whose minimum is at an endpoint. Repeatedly move all length from one of any two occupied bridges onto the other; this proves existence of a concentrated allocation.

For strictness when lambda>0, if the middle component has only one connected subgraph containing both inner endpoints, it is exactly a path with those endpoints at its ends (including singleton if they coincide). Otherwise add a vertex or edge to a shortest path to get a second subgraph. Every vertex of such a middle path is a degree-two cut of J, so the suppressed skeleton permits only the singleton marked root. In that case the weighted pair coefficient is at least 1+lambda. In all other cases it is at least two. After subtraction the coefficient is therefore strictly positive for lambda>0, even before evaluating other variables. Any allocation with two positive lengths is strictly worse than one endpoint. This proves the full compression claim.

## 3. Sharp pair counts and cut-count stability

The elementary inequalities we need are

    f(p) f(q)>=f(p+q), A_c>=f(c), A_c f(d)>=A_(c+d) (c>=1,d>=0).

Moreover f(p)f(q)-f(p+q)>=3 for p,q>=1,p+q>=4; A_c>f(c) for c>=4; and A_c f(d)>A_(c+d) for c>=1,d>0,c+d>=5. For completeness, f(s+1)<=2 f(s), with a gap at least 3 in 2f(s)-f(s+1) for s>=3: at 3 the gap is 3, at s>=4 the increment is ceil((s+3)/2). This proves the product gap for one part <=3 (the pair 2,2 directly). If both parts >=4, f(p)f(q)>=((p+3)(q+3))^2/16 >=(p+q+4)^2/4>f(p+q)+3. The A>=f comparison follows from the quadratic formulas for c>=5 and direct small cases. The sequence A is log-concave: ratios 2 through A_4, then 22/16, and for j>=5 the quadratic polynomial gives A_j^2-A_(j-1)A_(j+1)=j(j+3)/2>0 (the polynomial also agrees at j=4). Hence A_(c+d)/A_c<=A_(d+1)/2. For d<=3 the latter equals f(d)=2^d, while the actual ratio A_(c+d)/A_c is strictly smaller than 2^d when its ratio product crosses the transition past mass 4. For d>=4, A_(d+1)/2=(d^2+5d+8)/4<(d+3)^2/4<=f(d). This proves all assertions, including strictness for total mass >=5.

Follow the unique sequence of blocks between marks x and v in the block-cut tree. Each path block has distinct entry/exit marks. All off-path branches attached at a connecting or endpoint mark multiply the pair count by their rooted count. An off-path branch attached at an internal vertex of a path block instead contributes a weight for inclusion of that vertex. These factors exhaust every noncut outside the two marks, counted as follows.

For a path block B of order m=s0+t+2, let s0 be its unmarked noncuts and t its internal off-path cut attachments. For attached child i, mass a_i>=1, marked cut count k_i, weight d_i=R_i-1>=T_ai+(k_i-1) by the prior rooted count bound. Let p=s0+t, Z=sum(a_i-1), local extra noncut mass s_B=p+Z. If B is a bridge, p=Z=0 and the pair factor is 1. Otherwise m>=3, its unweighted two-marked coefficient is at least

    f_cyc(p)=1+floor((p+3)^2/4).

Indeed the st-order gap deletion count is 1+T_floor(p/2)+T_ceil(p/2), plus the m distinct spanning trees. The bound is strict for a noncycle by the extra spanning-tree argument in the earlier review; a cycle attains it precisely when the two complementary gaps are balanced. For t=0 this is at least f(p), strictly for p=1,2,3.

For t>=1 every nonempty attachment coefficient in the pair polynomial is at least m+1=p+3 (spanning trees and the full block). With b_i=a_i-1, retain the singleton and pair terms. Their weight sum is at least

    sum d_i + sum_{i<j} d_i d_j
      >= t+3Z/2+Z^2/2 + sum(k_i-1).

The desired increase f_cyc(p+Z)-f_cyc(p) is at most Z(p+3)/2+Z^2/4+1. Multiplying the retained weights by p+3 pays this increase with surplus at least t+sum(k_i-1)=sum k_i, since p>=1. Therefore this local factor is at least f(s_B)+sum k_i. This pays all off-path cuts in these attached branches, including their attachment marks. At a path mark with off-path group of mass c and marked count k', its separate factor R'>=A_c+k'-1>=f(c)+k'-1 pays all cuts in that group except the path mark itself.

Let l be the number of positive-mass factors, their masses summing to s, and O the total cuts paid by their separate surpluses. Multiplying factors of size >=1 adds at least the sum of these surpluses. The product of baseline f values exceeds f(s) by at least 2l-6: sequentially merge positive parts, with at least l-3 merges of combined mass >=4 if l>=3, each paying at least 3. If l<3 the bound is vacuous. In particular the unweighted product lower bound is f(s). This proves the first pair inequality.

When no degree-two cut outside {x,v} remains, each internal path mark is adjacent to a nonbridge path block or has an off-path group; otherwise it is a degree-two cut. Each nonbridge path block has positive local mass and contributes at most two such incidences; each off-path group at a path mark has positive mass and pays at most one such incidence. There are thus at most 2l internal path cuts. If v is a noncut, all cuts outside x are these or the O paid off-path cuts, so

    h<=1+2l+O<=F_{x,v}-f(s)+7, s=a-1.

If v is a cut distinct from x, split off all its blocks away from the x-v path as one group H of mass c>=1 and marked count k_H. The remaining P' has v noncut, mass outside x,v equal to d=a-c; C'=F_{x,v}(P')>=f(d), and R_H>=A_c+k_H-1. The original pair count C=R_H C'>=A_c f(d)>=A_a. Also if compressed as above, h=h'+k_H<=C'-f(d)+7+(R_H-A_c)+1<=C-A_a+8. This proves both stability estimates. For coincident marks x=v (which will mean cut root after an external bridge is attached), C=R_x>=h+u_a=A_a+h-1, so h<=C-A_a+1.

The equality descriptions needed below follow from the strict gaps just proved:
- Noncut v, a>=5: s=a-1>=4. Equality C=f(s) requires exactly one positive-mass factor, since the final merge of two positive parts of total mass >=4 is strict. An off-path group cannot attain f(s) when s>=4; an internally attached group in a path block gives strict surplus. Thus P is a single cycle of order a+1, with bridge tails (possibly length zero) from two distinct opposite marks of the cycle to x,v. The cycle marks have balanced gaps.
- Noncut v, a<=4: equality C=f(a-1)=2^(a-1) forbids all nonbridge path blocks and all internal off-path cuts (all positive masses <=3 and small cycles have strict gap). Off-path groups must have k'=1 and be canonical stars by the rooted equality theorem. Thus P is the x-v path with a-1 extra leaves attached to path vertices other than the noncut endpoint v.
- Cut v distinct from x, a>=5: equality C=A_a forces d=0 by the strict A_c f(d) comparison, H of marked count one canonical cycle, and P' exactly a path (pair count one implies this by shortest-path extension). Thus P is L(h,a), with v its far attachment.
- Cut v distinct from x, a<=4: d<=3. Equality forces H a canonical star and the remaining x-v path with extra leaves, giving a caterpillar with a leaves off that path, at least one at v. Sole additional option is a=c=4,d=0,H=C5, so P is the mass-four C5 alternative L with v its attachment. Coincident x=v equality C=A_a forces h=1 and a canonical decoration, with the same C5 option.

## 4. Exact normalization of a long bridge

Suppose a minimizing compressed skeleton has k_s<=3r-1 and k>=K_r. There are X=k-k_s>=9 max(A_r,Lambda)+1 subdivisions, all on one bridge for lambda>0; for lambda=0 we may choose such an allocation. Removing that skeleton bridge leaves components P,Q, endpoints x in P,y in Q, with v in P. For P write F_P,U=F_x(P),R_v(P),C=F_{x,v}(P) (C=U if x=v); for Q write F_Q,V=F_y(Q). Exact interval counting gives

    F=F_P+F_Q+T_X+X(U+V)+UV,
    R=R_v(P)+C(X+V).

If a side is a singleton, its endpoint is a terminal leaf after gluing; assign that side marked count 0, noncut mass 1. Otherwise use h=1+#cuts outside the endpoint and a=|side|-h>=1. The endpoint becomes a cut of the full graph when its side is nontrivial, irrespective of its status within the side. All other cut statuses are unchanged. Thus the side masses add to r when v is a cut, and to r+1 when v is noncut. In either case each side mass <=r. Replacing a side by the same-size same-marked-count canonical chain preserves these parameters.

For lambda>Lambda the previous uniform multiplier theorem already gives unique L. Assume 0<=lambda<=Lambda. Q sees effective multiplier X+U+lambda C>theta_b, where b is its mass. Hence if nontrivial it strictly normalizes to its canonical L; a singleton is unchanged.

For P the relevant objective is

    F_P + M U + lambda(R_v(P)+M C), M=X+V.

If P nontrivial, compare to canonical L(h,a) rooted at x, placing the marked v at the far attachment if it was a cut of the full graph, or at a far decoration leaf/antipodal cycle vertex if it was noncut. Denote target quantities F_0,U_0,R_0,C_0. Then U>=U_0=h+u_a, F_P+M U>=F_0+M U_0 by the prior rooted theorem; C>=C_0=A_a for a cut root (including x=v), C>=C_0=f(a-1) otherwise, by Section 3. Also R_0<=h A_a. P inherits the suppressed condition outside x,v, since deleting the bridge changes only endpoint degrees. If delta_C=C-C_0>=1, the stability bounds give h<=delta_C+8<=9 delta_C. Consequently

    R_v(P)+M C - R_0-M C_0 >= M delta_C-h A_a>0,

as M>9 A_r. This is a strict improvement for lambda>0; for lambda=0 the ordinary rooted comparison suffices.

It remains to pay possible R deficits at equality delta_C=0.
- If a>=5 and v cut, equality already forces the target L and root position, as above (or h=1 when x=v).
- If a>=5 and v noncut, equality P is a cycle of order a+1 with tail lengths p,q at opposite marks leading to x,v. Here h=p+q+1, C=f(a-1). Its exact counts satisfy U=p+A_a+qC, R_v=q+A_a+pC. The target moves the entire q-tail length onto the x-tail, leaving v inside the cycle. Therefore U-U_0=q(C-1)=R_0-R_v and F_P-F_0=pq(C-1)>=0, by the two-tail interval count F_cycle+A_a(p+q)+T_p+T_q+pqC. The joint difference is q(C-1)(p+M-lambda)>=0, strict unless q=0 since M>Lambda.
- If a<=4, equality descriptions give a path with leaves, or the dominated C5 alternative at mass four and cut root. For cut v, consider path x to v on h vertices with a extra leaves; for each of the h-1 proper prefixes let p_i count its leaves. U-U_0=sum(2^p_i-1) and R_0-R_v=sum(2^a-2^(a-p_i))<=2^(a-1)(U-U_0). The target puts all leaves at v. For noncut v, the path has h+1 vertices and a-1 extra leaves, none at v. The two final prefixes contain all a-1 leaves; for the earlier h-1 prefixes the same calculation with a-1 instead of a gives R_0-R_v<=8(U-U_0) (zero if there are no extra leaves). Target puts all extra leaves at the penultimate path vertex. For either small-mass case use the rooted inequality at theta_a to obtain

    F_P+M U-F_0-M U_0 >= (M-theta_a)(U-U_0).

Since M>9Lambda>=theta_a+8lambda, this pays the R deficit strictly if U>U_0. If U=U_0 all prefixes have zero leaves, exactly the target. For the mass-four C5 alternative with cut v, U and C and R_v agree with the star replacement, but F is larger by 6, hence strict.

These comparisons normalize P for every lambda in the claimed interval; singleton P is already the root leaf. Combining normalized components along the long bridge gives exactly the decorated cut path S_a or N_a. If lambda>0 every nonconcentrated allocation or noncanonical side was strictly worse, and the equality positions are exactly those specified. For lambda=0 the value is still attained by a concentrated canonical choice; all underlying equality graphs are the original global classification at the two possible actual cut counts k or k-1 (both positive here), with arbitrary eligible marked root. This proves the eventual theorem.

The displayed S,N formulas follow by interval counting along the cut path. For N_a, the chosen noncut root has local rooted count V_a and pair count f(a-1) with its attachment. The rest of the cut path has rooted count c+u_b at that attachment, so R=V_a+f(a-1)(c-1+u_b). For S_a the root count is A_a(k+u_b). The slope formula follows by subtracting T_k and taking the coefficient of k in each finite candidate.

## 5. Exact algorithm and lower-multiplier witness

[Reference exact optimizer](../sims/noninduced_pareto_exact_agent43.py) enumerates all rooted skeletons on at most 4r-1 vertices (complete graph atlas when order<=7, labeled enumeration otherwise), retaining precisely those with required mass and no unmarked degree-two cut. Each bridge candidate is evaluated by the two component count formula, without constructing its possibly enormous subdivided graph. For k>=K_r the optimizer uses the explicit 2r-1 endpoint list instead. The elementary connected spanning-edge-subgraph recurrence on a vertex set S is

    c(S)=2^{e(S)}-sum_{T proper subset S, min(S) in T} c(T) 2^{e(S\T)}.

This is exact by decomposing the component of the least vertex; summing c(S) over sets containing the desired marks gives F,R,C. It takes O(3^m) integer operations for a component of order m. Skeleton enumeration dominates at 2^{O(r^2)}, and all counts have polynomial bit length in r and log k; evaluation at a rational lambda is exact. The finite list itself is an exact piecewise-linear envelope representation for arbitrary real lambda>=0. This is a reference FPT algorithm, not claimed practical for large r below the cutoff.

There is a concrete witness showing why the sharp two-shape strip cannot be extrapolated merely by adding more cut-root splits. At r=18, k=2000, lambda=1, K_18=1773, so the exact eventual formula applies. The unique minimizing endpoint type is N_7 with masses 7 and 12, root opposite the attachment in C8, c=1999 actual cuts:

    F=2256255, R=43906, F+R=2300161.
    Best S_a is a=5: F=2255311, R=46310, F+R=2301621.
    L objective=2383361.

Thus a noncut root inside a terminal cycle is genuinely necessary in the full problem. The same strict restricted-family comparison already occurs at k=1000,r=18, but the eventual theorem is not needed/claimed at that smaller k.

## 6. Reproducible evidence

[Independent diagnostics](../sims/noninduced_pareto_agent43.py) reuse the partition-Mobius exact counter from the independent A review, rather than the optimizer's component recurrence. All 39692 ordered distinct-mark atlas inequalities, 800 seeded random pair tests, 43 sampled compressed skeletons with 621 exact allocation tests, 250500 product checks, and 46472 marked stability/equality checks PASS. The separate exact optimizer agrees with independent complete atlas minima for all 21 parameter pairs of order<=7 at seven rational multipliers each (147 comparisons). Direct CLI witness above and small compressed cases PASS. These diagnostics are not premises of the unbounded proof. No claim of full Lean graph formalization.

**Status:** exact all-multiplier finite-parameter algorithm and O(r^2)-cutoff closed-form classification proved analytically. A simple formula covering the finite window k<K_r, or lowering K_r, remains a worthwhile refinement; no unbounded minimization gap remains in the algorithm. External priority of this weighted companion and independent review remain open; the separate original classification has A/B mathematical ACCEPTs and its source/priority gate remains unchanged.
