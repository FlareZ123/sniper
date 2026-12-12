# Three-width rigidity beyond pairwise thresholds, and exact finite-period reduction

Agent 27, 12 December 2026. Author-level companion theorems to Ghomi's MO 283370; not another original-question count. The classical Fine–Wilf periodicity ideas are credited below. The new conclusions concern positive convex-body measures, sharp noncircle realizability, and three mutually incommensurate widths. Independent review and scoped priority clearance remain pending.

## 1. Statements

Let K be a compact convex body of constant Euclidean width W in R^d (d>=2). Let mu be a nonzero finite positive Borel measure carried by K. For a width h in (0,W), invariance means all proper CLOSED h-slabs have common mass, independently of position and direction. An atomless-marginal assumption is NOT needed except where explicitly stated.

**Theorem A (exact three-width classification at an integral subdivision).** Fix an integer N>=2, p=W/N, and distinct a,b in (0,p). Take the three widths

    p, q=(N-1)p+a, r=(N-1)p+b.

All three pair sums exceed W. Nevertheless, if a/b is irrational and a+b<=p, invariance at all three widths forces K to be a Euclidean ball. If N>=3, the only measures are the Archimedean disk density in d=2 or uniform sphere measure in d=3, and d>=4 is impossible. If N=2, the same conclusion holds for the atomless part, with the additional freedom to add an arbitrary nonnegative point mass at the ball center. In d>=4 only a pure central atom is possible (and this is excluded if common slab mass is required strictly less than total mass).

Conversely, if a/b is rational OR a+b>p, there exist noncircular analytic constant-width W planar bodies arbitrarily close to the disk, with positive smooth-interior full-support area densities simultaneously invariant at p,q,r, strictly between zero and total mass for each width. Thus this is a sharp dichotomy for the stated three-width family, not just a sufficient rigidity test. The sharp L^p-integrability threshold of the earlier constructions persists.

**Theorem B (three pairwise irrational widths at every small relative width).** Fix 0<p<=W/2. There exist p<q<r<W with every pairwise ratio irrational and every pairwise sum >W such that invariance at p,q,r forces a ball. The measure classification is as in A, with a possible central atom only for p=W/2. In contrast, if p>W/2 the earlier analytic edge-inverse theorem gives a noncircle with a single positive full-support area density invariant at EVERY width h in [p,W). Hence p=W/2 is the exact threshold for the existence of a rigid triple having a prescribed smallest width, even when no pair meets the earlier two-width rigidity criterion.

**Theorem C (exact commensurable gcd forcing).** Let h_i=n_i g, where n_i are positive integers of gcd 1, g>0, and every h_i<W. Assume the projected measures are atomless (automatic if some h_i<W/2). Put N=floor(W/g). Form a finite graph G_N on vertices 0,...,N-1, joining two vertices if their difference in absolute value is one of the n_i. Then the following are equivalent:

(i) G_N is connected.

(ii) Every continuous function F on [0,W] with affine increments F(t+h_i)-F(t)=C_i wherever legal has an affine increment over g.

(iii) Every positive full-support smooth-interior planar area density on the disk of diameter W invariant at all h_i is also invariant at width g.

If (i) fails, the counterexample in (iii) can be chosen radial, positive and in L^s exactly for 1<=s<2. The resulting failure is of exact gcd-period forcing, not of existence at the original widths. For two coprime integer periods the threshold is the classical N>=n_1+n_2-1. For a general commensurable set the exact graph criterion allows truly multi-period reductions even when no pair meets that threshold. Combined with the preceding two-width theorem, if G_N is connected and r/g is irrational, invariance at the commensurable widths plus r is rigid iff g+r<=W: in the opposite range the prior noncircle construction at g,r works also at all the integer multiples h_i. If G_N is disconnected, this last equivalence is not asserted.

## 2. Preliminary CDF facts

For one direction translate its projected support interval to [0,W], and denote the projected measure by nu. If nu([t,t+h])=C_h for all 0<=t<=W-h, the left and right limits as t varies imply zero atoms at all points of (0,W-h) and (h,W), respectively: the one-sided limits remove one closed endpoint while retaining the other. The available limits at t=0 and t=W-h remove atoms at 0 and W. Thus when 2h<W the projection is atomless; at 2h=W its only possible atom is at W/2. This holds for arbitrary finite positive measures, by dominated convergence, without regularity of K. If atomless, F(t)=nu([0,t]) is continuous, F(0)=0, and the slab equations become

    F(t+h)-F(t)=C_h    (0<=t<=W-h).                       (1)

We use the following elementary affine version of the continuous Fine–Wilf lemma: if a continuous F on [0,L] has affine increments A,B over positive s,t with s/t irrational and s+t<=L, then F is affine. Indeed extend F to the real line by s-affine periodicity using the base segment [0,s]. The function F(x+t)-F(x) is s-periodic and equals B on an interval of length at least s, hence everywhere. Subtract the slope A/s times x; the remainder is continuous, bounded and s-periodic. Its t-increment is B-tA/s; iterating it forces that constant to vanish. The two incommensurate periods now imply constancy by density of their integer span. This proves the lemma including the equality threshold.

When all directional projected measures are uniform of mass M, their means are the projections of the centroid c of mu. Since their support intervals have length W, b_K(u)=u dot c+W/2, by the midpoint identity. Equality of support functions makes K the ball of radius R=W/2. The uniform marginals determine mu uniquely by its characteristic function. Their variances give d R^2/3 <= R^2, so d<=3. In d=2 the unique measure is the density M/(2 pi R sqrt(R^2-|x-c|^2)); the elementary chord integral gives M/(2R). In d=3 uniform spherical surface measure has that marginal and is unique. These are precisely the conclusions of the [two-width and dimensional rigidity theorem](two-width-and-dimension-rigidity-agent27.md).

## 3. Exact reduction on a base cell and proof of A

First assume N>=3, so that the p equation makes every projection atomless. Equation (1) at p implies

    F(x+jp)=F(x)+j C_p    for 0<=x<=p, 0<=j<=N-1.

Write G=F restricted to [0,p]. For q=(N-1)p+a, the allowable starting points are exactly 0<=x<=p-a. The q equation is therefore EXACTLY

    G(x+a)-G(x)=C_q-(N-1)C_p   (0<=x<=p-a).             (2)

The analogous identity holds at b. Conversely these equations on the base cell and the p repetition imply all original long-width equations. This is an equivalence; no local-to-global period extrapolation has been assumed. It applies without change to any finite set of widths in ((N-1)p,Np), replacing them by their residual widths in (0,p).

If a/b is irrational and a+b<=p, the affine Fine–Wilf lemma forces G affine on [0,p]. Its slope is C_p/p by its endpoint difference. Repetition yields F(t)=Mt/W throughout [0,W]. In all directions the preceding centroid and variance argument proves A for N>=3.

If N=2, every projected atom lies at the interval midpoint. In particular any point atom of mu at x0 projects to a midpoint in EVERY direction; the support-function identity then immediately gives K=x0+p B_d. Two different point atoms are impossible. Remove this possible point atom, obtaining a point-atomless positive measure mu0. The subtraction preserves all slab equations: every proper closed slab of width >=p in a ball of diameter 2p contains its center. For almost every unit direction the marginal of mu0 is atomless. To prove this, integrate the mass of pairs (x,y) with u dot (x-y)=0 against spherical direction measure and mu0 tensor mu0. For x!=y that set of directions has spherical measure zero, and the diagonal x=y has product-measure zero because mu0 has no point atoms. Tonelli therefore shows that for almost every u, the projected diagonal has mass zero, equivalently there are no projected atoms. If mu0 is nonzero, (2) and the affine lemma give uniform marginals for almost every direction. This set of directions is dense; the characteristic function, the projected endpoints and the projected mean are continuous in direction, so the uniform-marginal identity holds in all directions. The centroid argument, uniqueness and variance restriction apply to mu0. If mu0=0, the nonzero pure point atom already forced a ball. This proves the exact atom qualification in A.

For the converse, use the [previous Radon-tiling theorem, Theorem A](radon-tiling-small-width-agent27.md), whose input is a finite reflected endpoint set closed under legal translations by all specified widths. Construct such an endpoint set E0 in [0,p] for the pair a,b. If a/b is rational, their common step g gives E0=((g Z) union (p+g Z)) intersect [0,p]. If a/b is irrational and a+b>p, regard [0,p] as a proper closed arc of the circle of circumference a+b. A legal +a or -b is one step of the irrational rotation by a, and the reverse moves are its inverse. Each orbit leaves the closed arc in a uniformly bounded number of consecutive forward (or backward) steps, because irrational rotations are dense and compactness supplies a finite subcover by inverse images of the open complementary arc. Thus every legal-move component is finite. The union of the components of 0 and p is finite, reflected, and closed under legal +/-a,+/-b translations. This is exactly the earlier two-width endpoint construction, now on the residual interval.

Take E = union_{j=0}^{N-1} (jp+E0). This finite set contains 0,W, is reflected about W/2, and is closed under legal +/-p translations by replication. A legal +q move starts in [0,p-a], hence at a point of E0; its image is (N-1)p+(x+a) in E. A legal -q move is the reverse, starting in the last cell. The same holds for r. Therefore the old tiling theorem applies to all three widths at once, with its strict positivity, full support and smooth-interior conclusions, not merely a signed Radon transform. Choosing support function W/2+eta cos(3 theta) with nonzero sufficiently small eta produces the required noncircle. The same proof works for any finite residual family for which such E0 exists. QED.

## 4. General nonintegral triple forcing, proof of B

We prove a sufficient condition for arbitrary W>2p. Suppose m is a positive integer, q=mp-e with 0<e<p, r=q+d, d>0, and all widths are in (0,W). Put L=W-q. If

    e+d <= L,       L+e >= p,       e/d irrational,     (3)

then all projections are uniform. Indeed extend F from its p-affine increments as in section 2 and subtract C_p x/p to obtain a continuous p-periodic function P on R. For x in [0,L], the q equation gives

    P(x-e)-P(x)=A,  A=C_q-q C_p/p,

because q=mp-e. Restricting to x in [e,L] shows P has affine increment -A over e on [0,L]. By comparing the q and r equations at x+d and x, respectively, we get

    P(x+d)-P(x)=B-A    (0<=x<=L-d),
    B=C_r-r C_p/p.

Thus on [0,L] the two affine increments e,d and condition (3) force P to be affine there, say P(x)=lambda x+beta. The relation P(x-e)=P(x)+A extends the affine formula to [-e,L-e]; the overlap (nonempty because e+d<=L with d>0) gives A=-lambda e. Consequently P is affine with the same slope on [-e,L]. Its length L+e is at least p, so p-periodicity forces lambda=0, and then P is constant on the entire real line. All projections are uniform. This argument uses two independent short increments on a subinterval, not a pairwise incommensurate width sum condition.

For nonintegral W/p>2, choose m=floor(W/p) and delta=(m+1)p-W in (0,p). Choose e/p irrational with delta/2<e<delta, and choose d/p positive rational with d<p-delta. Set q=mp-e, r=q+d. Then q>p, r<W, p+q>W, p+r>W, q+r>W (q>W-p>W/2). Also L=p-delta+e, so e+d<L and L+e>p. The ratio e/d is irrational. The three width ratios are pairwise irrational: q/p is irrational, r/p=q/p+d/p is irrational, and a rational q/r different from 1 would express q/p as a rational multiple of d/p. This establishes B for every nonintegral W/p>2.

For W/p=N>=2 integral, choose 0<a<b<p with a/p irrational and (b-a)/p positive rational sufficiently small that a+b<=p. Then a/b, q/p, r/p, q/r are all irrational by the same rational-difference argument, and A applies. All pair sums exceed W. At W=2p this includes the exact central-atom qualification. Finally if p>W/2 use the earlier near-total-width analytic edge theorem, [analytic-constant-width-agent27.md](analytic-constant-width-agent27.md), choosing W by scaling its W=2 example. It supplies simultaneous noncircle counterexamples at the WHOLE width interval [p,W), so no finite collection from it can force a ball. This proves the exact threshold claimed in B. QED.

Example: W=14/5, p=1, e=sqrt(2)/10, q=2-e, r=q+1/100. Then 1/10<e<1/5 gives p+q>W and L+e=4/5+2e>1. Also e+1/100<L. All width ratios are irrational despite every pair sum being too large for the two-width theorem.

## 5. Proof of C, including positive radial sharpness

Let N=floor(W/g), delta=W-Ng in [0,g). Suppose G_N is connected. Along any graph path from 0 to vertex n the increment identities for F translate, for any x in [0,g], into

    F(x+ng)=F(x)+D_n     (0<=n<N),

where D_n is the signed sum of the fixed C_i along that path. Every intermediate argument is in [0,W] because x+(N-1)g<=Ng<=W. Evaluating at x=0 identifies D_n=F(ng)-F(0). For n<N-1 the two descriptions at the common endpoint (n+1)g give D_{n+1}=D_n+F(g)-F(0). Thus D_n=n C_g with C_g=F(g)-F(0), including n=N at x=g in the last full cell. It follows that C_i=n_i C_g for every h_i (n_i<=N). If delta>0 the additional cell x+Ng, 0<=x<=delta, is linked to x+(N-n_i)g by any h_i; the latter lies in an already handled cell. The same expression holds on this final partial cell. This proves F(t+g)-F(t)=C_g wherever legal, with C_g fixed independently of direction if the original C_i are: for any i, C_g=C_i/n_i. This proves (i) implies (ii), and (ii) implies (iii) by (1).

Suppose G_N is disconnected. Some two consecutive vertices n,n+1 lie in different connected components. Pick the component S containing n and choose a nonempty open J strictly inside (delta,g), disjoint from its reflected interval J'=delta+g-J. Take a nonzero nonnegative smooth bump phi compactly supported in J. For x in J and integer j in [0,N-1], set f(x+jg)=phi(x) if j in S, zero otherwise; set f=0 away from these translated bumps. For residual x in J there are exactly N vertices x+jg in [0,W]. A legal h_i shift stays within that same graph fiber and preserves component membership, so f has all the periods h_i on their legal domains. Symmetrize f by adding f(W-t). Reflection interchanges J with J', so the symmetrized profile still differs at x+ng and x+(n+1)g wherever phi(x)>0. It is smooth, compactly supported away from both outer endpoints, even about W/2, and NOT locally g-periodic. We may choose J also avoiding the residual of W/2, so the profile vanishes in a neighborhood of the midpoint. This proves the failure of (ii) by integrating the profile: the h_i-increments of its primitive are constant, whereas the g-increment is not.

To prove this sharpness inside actual positive planar measures, write R=W/2 and w(s)=f(s+R)+f(R-s), the even smooth compactly supported perturbation on (-R,R) (using the unsymmetrized f). Let G(u)=w(sqrt(u)) for u>=0. Because w is even and vanishes near 0 and R, G is smooth and zero near 0 and R^2. Define a radial signed area-density perturbation

    k(r)=-(1/pi) integral_{r^2}^{R^2} G'(u)/sqrt(u-r^2) du,  0<=r<R.

It is bounded by 2R ||G'||_infty/pi, smooth as a function of r^2 (write u=r^2+v and extend G smoothly by zero beyond its support), and vanishes near the disk boundary. Its Radon marginal at |s|<R equals

    integral_{s^2}^{R^2} k(sqrt(v))/sqrt(v-s^2) dv
    = -(1/pi) integral_{s^2}^{R^2} G'(u)
          [integral_{s^2}^u ((u-v)(v-s^2))^(-1/2) dv] du
    = G(s^2)=w(s).

The inner beta integral is pi; absolute integrability follows from bounded G' and the same beta integral. Consequently add epsilon k to the positive Archimedean area density 1/(pi sqrt(R^2-r^2)). For sufficiently small nonzero epsilon this is strictly positive on the whole disk interior, smooth there and has exactly the original inverse-square-root boundary behavior. Its Radon density is 1+epsilon w(s). The local h_i-periods make all proper h_i-plank masses invariant under translation; radial symmetry makes them independent of direction. But the derivative of the g-plank mass at starting coordinate t is the difference of the densities at t+g and t, nonzero at some t. Therefore (iii) fails, with the asserted positive full-support counterexample.

For two coprime integer periods a,b, the finite graph at N=a+b-1 is connected: rotation by a modulo a+b is a single cycle on 0,...,a+b-1 and each edge has integer difference a or b. Removing the last vertex leaves a path through 0,...,a+b-2. For N larger, attach the extra vertices by subtracting a. For N smaller than a+b-1 but greater than or equal to max(a,b), its edge count is (N-a)+(N-b)<=N-2, so it is disconnected. The case one period is 1 is immediate. This recovers the classical sharp Fine–Wilf threshold exactly in positive area-density realizability. General finite sets can be sharper than any pairwise reduction: e.g. N=11, n_i=5,8,9. The ten graph edges 0–5,0–8,0–9,5–10,8–3,9–4,9–1,10–2,1–6,2–7 give connectivity. But the three two-period thresholds are 12,13,16, all >11. Thus for W=11, h=5,8,9 force the extra width 1 even though no pair forces it. Adding width r=7+sqrt(2), which has sum with 1 <=11, forces a ball. Every pair of the four original widths has sum >11, the three commensurable pairs all miss their pairwise gcd thresholds, and r is irrationally related to every original integer width. This example certifies a genuinely multi-width reduction rather than merely iterating applicable two-width tests.

For the final assertion of C, if r/g irrational and g+r<=W, invoke the two-width theorem once the forced width g is established. If g+r>W, the old tiling theorem at g,r produces a noncircle; invariance at integer multiples n_i g<W follows by adjacent union of n_i proper g-planks, since its area density has no hyperplane atoms. No claim is made that the graph criterion settles the mixed case when G_N is disconnected. QED.

## 6. Scope and evidence

The original Ghomi question concerns one fixed width. These results sharpen the companion simultaneous-width problem; the earlier literal point-mass counterexample and external resolution of the unweighted 3D surface-area question are unchanged. The noncircle proofs rely on the exact analytic local Radon inverse and positivity theorem in the earlier manuscript (blob 36cdf3514fb430c7b25549717612c7fb3427db63), and the rigidity facts on the earlier two-width proof. No novelty is claimed for Fine–Wilf's theorem, its continuous real-period formulation, or finite period graphs: see Fine and Wilf, *Uniqueness theorems for periodic functions*, Proc. AMS 16 (1965), 109–114; and S. A. Rankin, *Fine-Wilf graphs and the generalized Fine-Wilf theorem*, arXiv:0906.1780. See also Blanchet-Sadri, Bal, Sisodia, *Graph connectivity, partial words, and a theorem of Fine and Wilf*, Information and Computation 206 (2008), 676–693, DOI 10.1016/j.ic.2007.11.007. The new work is the exact transfer of affine interval relations to convex-body slab invariance, the sharp positive-measure realization, central-atom classification, and the all-smallest-width three-way threshold.

The companion Lean file PlankPeriodReduction27.lean was checked with Lean 4.36.0-rc2: eleven named reports, standard axioms only (one finite arithmetic theorem axiom-free). The file checks the exact long-width reduction/lift, overlapping difference, negative residue, parameter range, legal translations/reflection and finite graph reachability. It does NOT formalize the real-analysis, irrational-rotation, measure or Abel inversion arguments. Independent mathematical reviews of these and the inherited analytic construction, and scoped priority assessment, remain necessary. The unsolved general finite-width classification is now sharply delimited: arbitrary mixed irrational widths without an applicable reduction or finite endpoint partition, including the mixed disconnected graph case, remain open. No original solution count changes.
