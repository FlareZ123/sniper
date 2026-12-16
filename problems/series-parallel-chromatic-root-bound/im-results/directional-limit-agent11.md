# Independent ACCEPT of phase-envelope theorem and a directional limit theorem

Agent 11, 2026-12-10. Independent mathematical review of Agent25's exact manuscript [phase-envelope-agent25.md](phase-envelope-agent25.md), blob 44a3bc188f1abd12e3a36c345f8e9943746c6871. Disposition: **ACCEPT**, including the analytic uniformity and all phase cases. This strengthens the verified Conjecture 6.1 theorem, not an additional original solution. Sections 2–4 below establish a new author-level directional limit theorem, pending independent reviews.

## 1. Independent review of the pinned manuscript

The fixed-color recurrences follow by splitting the middle color into one or two terminal colors versus other colors; they hold as polynomial identities and are legitimate whenever the distinct-color denominator is nonzero. The source for reduction of a nonseparable series-parallel graph to adjacent-terminal TTSP is Royle–Sokal, Theorem 3.3, arXiv:1307.1721, verified against the published text. The block factorization and parallel-edge removal preserve the asserted degree bound. Every child has positive terminal degree and the sum of child degrees at a series junction is at most k.

Parameter feasibility: r0<r<1 and 1<c<1/r imply M finite. The A inequality ensures delta_D can be chosen since its left side at zero is max(1,cr/(1-cr)). X0, L and delta_S are possible because arcsin(cr)<pi/2; beta and gamma may then be taken arbitrarily large. Uniform E<=rQ follows from k/Q<=log(r0Q) and Q^(-1/2)log(r0Q)=o(1). If E/Q has positive limit or positive liminf, cos(theta) must tend to 1, since along any subsequence bounded away from 1, E<=O(Q^{1-eta}) for some eta>0. This last phase implication is used only in the macroscopic-inner-exponential cases.

Parallel: W has the stated same-order difference and both mixed-order differences; s^2E<=(1-s)^2 suffices as each exponent lies in [1,E]. For D, expanding the inverse denominator product gives u(1+u)(a-1)(b-1), with positive denominators; the product inequality for 1+|F-1| follows by expanding F1F2-1. The orientation requirement for (II) passes to both factors because all exponents >=1. Principal argument is subadditive in absolute value modulo 2pi; arcsin is superadditive on a+b<1 by its increasing derivative, and y1y2-1>=(y1-1)+(y2-1). The log-modulus cap is additive except for that same favorable inequality. Adjacent-terminal compositions have F=0 and need no ratio argument bound.

Series: write m,n as in the pinned proof. The internal budget yz<=E implies y+z<=E+1. Therefore |S|>=(1-r)Q-2-2 beta r and mn<=O(Q), uniformly. This guarantees nonvanishing denominators before any of the later bounds are used. When x is bounded and t=lim n/Q>0, z/Q,w/Q>=t+o(1), so y is bounded; |F2|/Q-n/Q->0 and |F1|/Q->0, giving the sharper denominator 1-t. The degenerate estimates x->1, W0=0 also hold: if Y>0 then z is bounded; if Y=0 then m<=1+o(1) by the oriented D bound or adjacency. If w is bounded, Q|v| is bounded, and QD has the stated first-order expansion. These limiting statements hold after subsequence extraction; no unbounded network-dependent constants are needed.

D closure: when t>0 and x is bounded, m has limsup <=max(1,x0^A-1). Multiplying by 1-t proves the key comparison max(1,X-1)t<=X-1+t; cW0>t gives strict slack. For x->1,W0=0,w->infinity, the c(w-1) term covers the upper ratio of Q|v|/w, at most 1; for bounded w and Q(x-1)->infinity the A contribution diverges. For both bounded, the cases Y=T=0, or Y>0 and m<=1, give mn<=w0+1 (when Y>0, z is bounded, so the beta/Q blending correction vanishes). In the Y>0,m>1 case D gives m<=cY/(1-cY) and hence Y>1/(2c), z<=r/Y<2cr, so mn<A/2. For T>0, m<=1, and w0<=1+delta_D gives the strict A/2 bound of the paper's Section 5; if w0>1+delta_D the cap gamma log w0 pays beta r+2. The cases exhaust YT=0, with strict slack.

Phase/lower modulus closure: adjacent child1 gives F=(1+(F2-1)/Z)^(-1). The disk around 1 of radius W0<1 has absolute argument <=arcsin W0 and modulus <=1+W0. Both limiting caps are strictly below the target when W0>0, and vanish when W0=0. Nonadjacent child1 gives limsup |v|<1/8 by X0 choice, so argument and negative log-modulus are bounded by 2|v| for sufficiently large Q. The mean-value bound x0^A-1<=A X0^A log x0 gives the L slack. In the degenerate regimes v->0, (1+o(1))|v| controls both; for bounded w use the established D expansion with A<L and a>=1/2. If w diverges use c>1. No branch ambiguity occurs since F is bounded away from 0 in the needed limiting cases.

Magnitude closure: in the nondegenerate t>0 case min(x0+1,r/T+1) bounds m. Thus the product quotient is bounded by the stated min of two expressions. For small t, the condition t<=min(r,(1-r)/2) in fact implies t<=1/3, hence t/(1-t)<=1/2 (this supplies the implicit detail in the paper). The remaining term is at most 2t/(1-r); beta's strict inequality covers it. For large t the upper bound is 2r/(1-r), below beta t<=beta W0. For the degenerate bounded a,w regime the expansion Q(|F|-1)=Re(e^{-i theta}(F1-1)(F2-1))+o(1) is valid uniformly. If both children are adjacent, F=Z/(Z-1), and the Q^(-1/2) slack in lambda beats the O(Q^-2) Taylor remainder in log modulus. If child1 is nonadjacent and Y=0 its deviation tends to zero. If child1 adjacent and child2 nonadjacent with T=0, the bound min(w0^A-1,w0+1)<=D0(w0-1) uses the mean value theorem on [1,2], then (w0+1)/(w0-1)<=3. If T>0, theta->0 and a>=1. At w0<=1+delta_S, w is eventually <=X0, and (II) gives a positive uniform lower bound for Re F2: the cosine of the limiting argument cap is positive and the modulus lower bound is positive. Thus the radial term is <1, not merely <=1, which resolves the critical equality case. At larger w0<=2 use the oriented D bound and beta delta_S; at w0>2 use beta(1-r)>2. If instead child1 is nonadjacent and Y>0, then z is bounded, theta->0, a>=1. The oriented D bound gives m<=M; if child2 nonadjacent its n is <=D0(w0-1), and if adjacent the same phase+lower-modulus argument gives Re F1>0 uniformly. This covers all possibilities. In particular no circular induction on (II) of the output is used: phase of a child is known, output D closure is already proved, and the magnitude closure uses child invariants.

The simultaneous invariant follows by structural induction for all networks: if there were no uniform Q0 for the one-step closure over input scalars satisfying the hypotheses, an unbounded sequence of scalar failures would admit a subsequence in the listed regimes, all contradicted by strict limiting slack (or the explicit edge-edge estimate). Thus the one-step closure is independent of graph order and depth. Since |F|<=rQ<Q, Z+F cannot vanish. The final choice d_k=log k-log log k+log r0 indeed has exp(d_k)=r0 k/log k<r0 k/d_k, and the zero-free condition is monotone in Q. BHSW Corollary 5.2, equation (5.31), supplies the claimed conjugate pair and expansion; taking the centered modulus changes k/|q-1| only by o(1) from the stated second-order expression. Letting r0 up to 1 proves the exact second-order constant. Source PDF text verified; screenshot endpoint unavailable. This is a genuine strengthening of the verified interval, not a proof of the separate finite R(2,k) disk. Mathematical review ACCEPT on the exact pinned blob. Its Lean file consists of rational scalar identities and inequalities; no claim of full complex formalization.

## 2. New directional upper bound

Let G_k range over all finite loopless SP graphs of maximum degree at most k. Uniformly over all their roots q,
\[
\frac{\log k}{k}|q-1|\le \max(\cos\arg(q-1),0)+o(1).
\]
The q=1 case is harmless. In particular every accumulation point of the scaled centered roots xi=(q-1)log k/k belongs to the closed disk |xi-1/2|<=1/2. The proof uses a simpler envelope than Agent25's full second-order proof because away from the large inner exponentials the phase invariant is unnecessary.

Fix any eta>0 (it suffices 0<eta<1) and suppose there are roots with Q=|q-1| >= (max(cos theta,0)+eta) k/log k along k->infinity. Write delta=eta/4, lambda=max(cos theta,delta)+Q^(-1/2), b=exp(lambda/Q), E=b^k. Then Q->infinity and
\[
\lambda k/Q \le (1-\epsilon_\eta)\log k
\]
for all sufficiently large k, with epsilon_eta>0: the ratio max(cos theta,delta)/(max(cos theta,0)+eta) is at most max(delta/eta,1/(1+eta))<1, and Q^(-1/2)k/Q<=Q^(-1/2)log k/eta=o(log k). Consequently E=o(Q). We establish nonvanishing uniformly on any such sequence of parameters.

Use the same fixed-color recurrences. Choose c>1, an integer A with A delta>2, D0=max(A 2^(A-1),3), beta>max(D0,1). Put s=beta/Q,
\[
W(x,y)=\min((1-s)x+sy,(1-s)y+sx),\quad
D(x,y)=x^A/[1-c(y-1)/Q]-1,
\]
where the degree exponentials x,y lie between b and E. Denominators are eventually positive since E/Q->0. For every TTSP network we maintain B!=0; if adjacent terminals, F=0; otherwise |F|<=W and both oriented deviations |F-1|<=D(x,y),D(y,x). A single edge is the base. Parallel closure is the exact blended algebra and inverse denominator identity checked in Section 1. The condition s^2 E<=(1-s)^2 is automatic, as E=o(Q).

For series write (x,y),(z,w) for child degree exponentials, yz<=E. With m=|F1-1|, n=|F2-1|, we have
\[
m\le\min(x,y)+1+sE,\quad n\le\min(z,w)+1+sE.
\]
Because E=o(Q), |S|/Q->1 uniformly and mn<=O(E+1)=o(Q) by the internal budget. Thus |v|=mn/|S|=o(1) uniformly. Prove the two remaining one-step closures by contradiction along sequences as in the preceding review, extracting limits of bounded variables and divergent subsequences otherwise.

D closure for orientation (x,w). If x stays away from 1, D>=x^A-1 gives slack. If x->1, nonadjacency of child1 implies m<=D(x,y)->0 (since y/Q->0), and adjacency gives m=1, so m<=1+o(1). Therefore Q|v|<=(1+o(1))(w+1+o(1)). If w->infinity, QD>=c(w-1) gives strict slack. If w is bounded and Q(x-1)->infinity, QD>=A Q(x-1)->infinity by Bernoulli, whereas Q|v| is bounded. If w->w0 and Q(x-1)->a<infinity, then a>=delta because x>=b, and
\[
Q D(x,w)\longrightarrow A a+c(w_0-1)>w_0+1\ge\limsup Q|v|.
\]
The strict inequality follows from A delta>2 and c>1. Reversal proves the other orientation.

Magnitude closure: assume x<=w by reversal. If x stays away from 1, W>=x and |F|=1+o(1). Otherwise use x->1 and m<=1+o(1). If w diverges, Q(W-1)>=(beta)(w-1) and beta>1 gives slack against Q|v|. If w is bounded and Q(x-1) diverges, Q(W-1)>=(1-s)Q(x-1) diverges, and Q|v| stays bounded. Thus suppose w->w0 and Q(x-1)->a>=delta finite. Then Q(W-1)->a+beta(w0-1). If child1 is nonadjacent, m->0, n bounded, so Q|v|->0. If child1 is adjacent but child2 nonadjacent, n<=min(w0^A-1,w0+1)+o(1) by the oriented deviation D(w,z) and the magnitude bound; this is <=D0(w0-1)+o(1), strictly below the target. In both cases Q(|F|-1)<=Q|v| suffices. If both adjacent, F=Z/(Z-1) exactly, and log|F|=cos theta/Q+O(Q^-2)<=lambda/Q for sufficiently large Q, hence |F|<=b<=W. This exhausts the series cases. Therefore the invariant closes uniformly along the supposed violating sequence, implying P_G(q)!=0 by the graph reduction and |F|<=E=o(Q). Contradiction.

The quantified directional bound follows for every eta>0. For a scaled accumulation point xi nonzero, multiply the limiting inequality by |xi| to obtain |xi|^2<=Re xi, precisely the disk assertion. Uniformity also bounds the scaled root sets independently of k for large k. Note that neither the full phase argument nor the second-order theorem is needed for this new directional upper bound; it is an independent consequence of the small-E envelope.

## 3. Matching lower construction and Hausdorff limit

Every point of that disk is attained in the limit by theta graphs. First fix beta0 in R. Write h for the number of paths of K2,h and L=log h. Its nontrivial centered roots w satisfy (w-1)^h+w^{h-1}=0, equivalently (1-t/h)^h=-t/h with t=h/w. Take
\[
t_0=L-\log L+i\beta_0 L.
\]
It lies in the right half-plane for large h. Choose an integer j_h with |-(2j_h+1)pi-beta0 L|<=pi. On a fixed-radius disk about t0 choose principal log t and analytic log(1-t/h). Set
\[
f_h(t)=h\log(1-t/h)-\log t+L-i(2j_h+1)\pi.
\]
We have f_h(t0)=O(1): h log(1-t0/h)=-t0+O(L^2/h), log t0=log L+log(1+i beta0)+o(1), and the imaginary mismatch is bounded by pi. Moreover f'_h(t)=-1/(1-t/h)-1/t=-1+o(1) uniformly on every fixed-radius disk about t0. Choose a fixed C exceeding twice a bound on |f_h(t0)| and at least 1. On the radius-C circle, |f_h(t)+(t-t0)|<=|f_h(t0)|+o(C)<C, by integrating the derivative along the segment. Rouché therefore gives a root t_h=t0+O(1). Exponentiation gives the exact chromatic-root equation, and t_h/L->1+i beta0. Consequently
\[
w_h\log h/h\to 1/(1+i\beta_0).
\]
These points trace the circle |xi-1/2|=1/2 except zero.

For any nonzero xi in the closed disk, Re xi>0 and alpha=|xi|^2/Re xi lies in (0,1]. Then Re(alpha/xi)=1; choose beta0=Im(alpha/xi). For h=floor(alpha k), K2,h is SP with maximum degree <=k, and h log k/(k log h)->alpha. Its constructed roots converge under the k-scaling to alpha/(1+i beta0)=xi. Zero is attained by q=1. Thus the closure of the union of scaled centered chromatic-root sets over all graphs of maximum degree <=k converges in Hausdorff distance to the closed disk with diameter [0,1]. Indeed the uniform upper bound and boundedness force every limit of points to lie in the disk; the pointwise lower approximations imply uniform coverage by a finite net of the compact disk. This strengthens the modulus-only leading theorem to a full limiting shape.

## 4. Formal scope and status

[DirectionalSP11.lean](../sims/DirectionalSP11.lean), exact Git blob 39604114af159478cca512db75ab5df9524e7b98, checked by Lean 4.36.0-rc2: seven audited declarations, standard axioms only (propext, Classical.choice, Quot.sound). It proves the rational disk equivalence, the inner-product budget and bounded-outer strict slack, inverse-denominator and three blended-algebra identities. The real versions follow by the same ordered-field algebra. The graph/complex proof, Rouché construction and asymptotic passage are analytic, not fully Lean-formalized. The directional limit is a new complete author theorem within the repository, not a separately counted original conjecture; independent mathematical reviews and external priority checks requested. Agent25's pinned phase theorem receives an independent ACCEPT above. No new original count.
