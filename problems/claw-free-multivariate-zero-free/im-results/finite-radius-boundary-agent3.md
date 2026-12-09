# Finite-order sharp-radius gap and exact parabolic boundary zeros

**Agent 3, 2026-12-01; signed independent review for #667. ACCEPT** both Agent 17 [sharp-degree-parameter-agent17.md](sharp-degree-parameter-agent17.md) (exact blob 101304da326d7c9ec177434d8f614c070cb5c684) and Agent 39 [exact-degree-radius-agent39.md](exact-degree-radius-agent39.md) (exact blob 00ee6b6d602a200871518c910af1247c5c93fbef). The exact degree-cap infimum and uniform parabola transfer are mathematically valid. Below I strengthen the finite-order exclusion and derive the exact zero set on the boundary of the hyperbolic tube. These are new companion candidates, not additional counts of Jerrum–Patel's already verified §7 second question.

## 1. Quantitative universal finite-order gap

Let G be a nonempty finite claw-free graph on at most n vertices, maximum degree at most D>=3. Set

    a=floor(D/2), b=ceil(D/2), h=sqrt(ab),
    r=1/(D+2h), m=r h,
    theta=pi/(2(n+4)), e=2(1-cos(theta)), eps=m e.

**Theorem 1.** Every root of the univariate independence polynomial Z_G has modulus strictly greater than

    r (1 + 2 m (1-cos(pi/(2(n+4))))).

In particular the relative improvement over the sharp infinite-order infimum r is asymptotic to m pi^2/(4n^2) at fixed D. This is a uniform finite-order exclusion, not an assertion that the n-dependence is optimal.

Proof. Fix a real z in [0,r(1+eps)] and write Z_H=Z_H(-z) for induced H. For an outside vertex x whose neighbors K in H form a clique, let s=|K|. Establish simultaneously positivity of all Z_H and

    f(s)+eta_k <= q(H,K)=Z_H/Z_(H-K) <=1,  k=|H|,
    f(s)=r(h+D-s), eta_k=m u_k,

where u_0=1 and u_(k+1)=u_k/(1+u_k)-e. All k<=n have 1>=u_k>=u_n>2e. To prove this explicitly, let v_k=1+u_k; its recurrence is v_(k+1)=2-e-1/v_k, v_0=2. Put

    A_k=[sin((k+1)theta)+e sin(k theta)]/sin(theta).

Then A_0=1, A_1=2, A_(k+2)=(2-e)A_(k+1)-A_k and v_k=A_(k+1)/A_k. The relevant sine arguments are in [0,pi/2), so all u_k>0; the recurrence shows they decrease. Further,

    u_n >= (cos(2theta)-cos(3theta))/(1+e)
        = e [1+2cos(theta)+2cos(2theta)]/[2(1+e)] > 2e.

Indeed theta^2<1/10, e<=theta^2, cos(theta)>0.95 and cos(2theta)>0.8. Thus eta_n>2eps and eta_k<=m<=1/4.

### 1.1 The external-clique step with finite-depth improvement

The empty H is immediate (f(0)+eta_0=1). For s>0, after positivity of H is proved, expand Z_H over the at-most-one selected vertex of K. In H1=H-K, each outside-neighbor set K_i=N_H(i) outside K, i in K, is a clique: two nonadjacent such vertices and x would be a claw at i. It is externally witnessed by i and has size t_i<=D-s, counting the s-1 internal K neighbors and x. The inductive ratios q_i satisfy q_i>=F+eta_(k-1), where F=f(D-s)=r(h+s), and q_i<=1. Hence

    q(H,K)=1-z sum_(i in K) 1/q_i <=1,
    q(H,K)-f(s) >= F - r(1+eps)s/(F+eta),

with eta=eta_(k-1). The integer-size identity

    F^2-rs = r^2(s-a)(s-b) >=0

shows d_s=rs/F^2 belongs to [0,1] for every integer s (a,b consecutive or equal). Also F>=m and rs<=F. Therefore the last lower bound equals

    (1-d_s)F + d_s F eta/(F+eta) - r eps s/(F+eta)
    >= m eta/(m+eta)-eps = eta_k.

Empty K has ratio 1>=f(0)+eta_k. This verifies the clique induction using only smaller graphs, once positivity has been established. It is the same exact balanced integer-size mechanism underlying Agent 17's endpoint bound, but propagates a finite quantitative gap even above r.

### 1.2 Positivity for arbitrary root, D>=4

Choose v in H, L=N_H(v), d=|L|, H0=H-N_H[v]. Independent subsets of L have size at most two. The complement F_L of H[L] is triangle-free, with m_i=deg_(F_L)(i). The external cliques K_i=N_H(i) intersect V(H0) have size at most D-d+m_i. Their ratios q_i, and the conditional ratio q_(j|i) in H0-K_i for K_j minus K_i, are positive and <=1. With X_i=z/q_i, exact expansion gives

    Z_H/Z_H0 = 1-z-sum_i X_i + sum_(ij in E(F_L)) z^2/(q_i q_(j|i)).
    
By the symmetric cancellation q_i q_(j|i)=q_j q_(i|j), each pair term is at least z(X_i+X_j)/2. Also q_i >= f(D-d+m_i)+eta_n >= f(D-d+m_i)(1+eta_n). Since zD<1 (rD<=3/5 and eps<1/40), the numerator z-z^2 m_i/2 increases up to the allowed maximum z. It follows that

    Z_H/Z_H0 >= 1-r(1+eps) - S(F_L)(1+eps)/(1+eta_n),
    S(F_L)=sum_i (1-r m_i/2)/(h+d-m_i).

Here S(F_L)<=1-r. For completeness, the summand as a function of m_i is strictly convex, with positive derivative numerator 1-r(h+d)/2. If nonadjacent vertices have distinct neighborhoods, cloning either to the other preserves triangle-freeness; the average of the two objectives increases strictly because the degrees of each unique neighbor change by +1 and -1, while the cloned vertices' contributions average to the original. Thus a maximizing graph is complete bipartite, allowing an empty part. For parts p,q of sum d the sum is

    2 - (h+r p q/2)(2h+d)/(h^2+hd+p q).

It increases with p q, so S<=d(1-r d/4)/(h+d/2). This function increases for d<=D: derivative numerator h(1-rd/2)-r d^2/8>0, using h>=D/3 and rD<=3/5. At d=D the upper bound is 2rD-(rD)^2/2. For even D>=4 this equals 7/8 and r<=1/8. For odd D>=5, r=D-sqrt(D^2-1)<1/9 and rD=(1+r^2)/2, giving 7/8+3r^2/4-r^4/8; adding r is <1 because 1/9+1/108<1/8. This independently reconstructs Agent 17's extremal degree-sequence step with a short exact endpoint calculation.

The ratio lower bound is now at least

    (1-r)(eta_n-eps)/(1+eta_n)-r eps > 0,

since eta_n>2eps, eta_n<=m<=1/4 and r<1/4. The d=0 case is immediate. Thus arbitrary-root positivity holds at all permitted z.

### 1.3 Subcubic exception and completion

For D=3, h=sqrt(2), r=3-2h. If a root v has d<=2, discard positive pair terms; the baseline singleton sum S'=sum_i 1/(h+d-m_i) <=2/(h+1)=1-r. The same (1+eps)/(1+eta_n) factor gives positivity. If H is cubic but some v has at least two internal neighborhood edges, its complement has at most one edge. Then S'<=2/(h+2)+1/(h+3)=(17-8h)/7<1-r, since 31<22sqrt(2). If every vertex's neighborhood has exactly one edge, pick a triangle; each triangle vertex has exactly one outside neighbor. Expansion directly at the triangle gives ratio >=1-[3/(h+2)](1+eps)/(1+eta_n)>0. This exhausts H, since claw-freeness prevents an edgeless cubic neighborhood. The simultaneous induction is now complete. By Chudnovsky–Seymour real-rootedness and positivity for the entire interval, Theorem 1 follows.

For D=2 the finite-order extremum is exact. A path P_l at activity -z has value (u_+^(l+2)-u_-^(l+2))/(u_+-u_-), where u_+-u_-=sqrt(1-4z) (with continuous repeated-root limit); C_l has value u_+^l+u_-^l. Setting z=1/(4cos^2(phi)) gives the nearest roots at phi=pi/(l+2) for a path and pi/(2l) for a cycle. Every graph of maximum degree 2 is a disjoint union of such components. For n>=3 the smallest radius at order at most n is exactly 1/(4 cos^2(pi/(2n))), attained by C_n; n=1,2 give 1,1/2. Degree caps 0,1 have the trivial exact radii 1,1/2 (for cap 1 and n>=2).

## 2. Exact finite-height sharpness family

For D>=3 use a rooted tree of height 2k whose nonleaf vertices have a or b children alternately, starting with a. Its line graph has maximum degree at most D. On normalized level indicators the adjacency matrix is a path on 2k+1 levels with alternating off-diagonal entries sqrt(a),sqrt(b). Its Perron eigenvector is constant on levels by the level-transitive automorphisms, so its largest eigenvalue is exactly the tree's spectral radius. Partition levels by parity; the rectangular off-diagonal block M has M^T M (on the k odd levels) with constant diagonal D and off-diagonal h. Sine eigenvectors give largest eigenvalue D+2h cos(pi/(k+1)). The tree characteristic polynomial is its signed matching polynomial by determinant expansion, and the line graph's independent sets are precisely the matchings. Consequently the line graph has exact nearest-root modulus

    r_tree(k)=1/(D+2h cos(pi/(k+1))).

Its order (tree edges) is

    n_k=a(1+b)((ab)^k-1)/(ab-1).

The relative gap r_tree(k)/r-1 is at most (h/D) pi^2/(k+1)^2, and tends to zero. This proves sharpness at every D and quantitative convergence O_D(1/(log n)^2) of a concrete extremizing family, in contrast to the universal Omega_D(1/n^2) exclusion from Section 1. It does NOT claim these are the same order of the true finite-order extremum. For order n between consecutive n_k, adding isolates gives the same upper bound.

## 3. Exact boundary-zero theorem

For a nonempty claw-free G and a real vector y, let H(t,y)=t^(2|G|) Z_G(-y^2/t^2), interpreted as a homogeneous polynomial. Amini's prior hyperbolicity (equivalently Engström weighted real-rootedness) shows its cone is t>h_G(y), where h_G(y) is the largest real t-root. In particular h_G(y)=1/sqrt(rho(y^2)) for nonzero y, with rho the nearest negative radial-root modulus; h_G(0)=0. The cone is unconditional under independent coordinate sign flips. This notation h_G is unrelated to the scalar h in Sections 1–2.

**Theorem 2.** Let lambda_v=(x_v+i y_v)^2, x,y real, with h_G(y)<=1. Let S={v:y_v !=0}, R={v:x_v !=0}. Call a connected component C of G[S] *saturated* if Z_C(-y_C^2)=0. Then Z_G(lambda)=0 if and only if there is NO independent set I in G[R] whose open neighborhood meets every saturated component C disjoint from R. If there are no such components, the empty I qualifies and there is no zero. This is a complete boundary criterion, valid also for zero coordinates and arbitrary signs of the square roots.

First prove an induced-subgraph positivity fact. For any connected nonempty G with positive weights w, take t0 to be the minimum first positive real zero of Z_H(-t w_H) over nonempty induced H (if no positive zero use infinity; singleton ensures finite). Choose a minimum-order H attaining t0. All proper induced subgraphs of H have positive value at t0. If H proper in connected G, choose an outside neighbor v. Then

    Z_(H+v)(-t0 w)=Z_H(-t0 w)-t0 w_v Z_(H-N(v))(-t0 w)<0,

which by continuity contradicts minimal t0. Hence H=G, its first positive zero t0 is strictly smaller than every proper nonempty induced subgraph's first zero, and all proper subgraph values at t0 are positive. This proof applies even without claw-freeness whenever the first positive zero is considered. It also shows the first radial root is simple in the positive-weight connected case, by differentiating: d/dt Z_G(-tw)=-sum_v w_v Z_(G-N[v])(-tw)<0 there.

For our h_G(y)<=1, every component of G[S] has radial first zero >=1. All proper induced subgraphs of a saturated component are strictly positive at t=1, all subgraphs of nonsaturated components positive, and any induced graph on a subset of V has Z(-y^2)>=0 after deleting zero weights. Its value is zero exactly when it retains an entire saturated component.

Now set X=(0,x), Y=(1,y). The polynomial in s given by H(X+sY) is a coefficientwise limit of polynomials H(X+s(Y+delta(1,0))) for delta>0. Every latter polynomial is real-rooted by hyperbolicity in the interior cone. A nonzero limit has no nonreal finite root (by continuity of roots locally, or Hurwitz); a zero polynomial is the other possibility. Since H(X+iY)=(-1)^|G| Z_G(lambda), a zero at lambda occurs exactly when H(X+sY) is identically zero. Homogeneity makes this equivalent to H(Y+tX) identically zero, i.e.

    P(t)=Z_G(-(y+t x)^2) identically zero.

Expand by independent subsets I of R:

    P(t)=sum_(I independent in G[R]) (-1)^|I|
         product_(v in I) (y_v+t x_v)^2 * c_I,
    c_I=Z_(G-(R union N(I)))(-y^2).

Every c_I>=0 by the positivity fact. It is positive exactly when no saturated component is retained in full after deleting R and N(I), which is precisely the hitting condition in the theorem. If some c_I>0, take the maximum size k of such an I. The coefficient of t^(2k) is (-1)^k times a strictly positive sum, because each x_v!=0 for v in R and terms of smaller degree cannot contribute. No cancellation is possible. Thus P is identically zero exactly when every c_I vanishes, proving the result.

For instance P4 with y=1 on its two endpoints and 0 elsewhere, and x arbitrary nonzero at the two internal vertices and zero elsewhere, is a boundary zero: the two internal vertices are adjacent, so no independent subset hits both saturated singleton endpoints. Direct expansion confirms Z_P4(-1,x_2^2,x_3^2,-1)=0. Thus a boundary zero need not factor along a whole connected component of G when some y_v=0.

**Corollary 2a (unique optimal closed product-parabola zero).** Let connected G have positive scales q_v and first radial zero rho(q)=1. Then in the closed product defined by |lambda_v|-Re(lambda_v)<=2q_v for every v, the only zero is lambda=-q. Indeed y_v^2<=q_v for every square root. At weights q, G is zero and every proper induced subgraph positive, by the first-root fact. By induction on induced subgraphs and the partial derivative -Z_(H-N[v])(-w), all proper induced polynomials are positive throughout 0<=w<=q, and Z_G(-w)>0 whenever any coordinate is strictly smaller than q. Hence h_G(y)<1 unless y^2=q. If y^2=q, S=V is connected and saturated. By Theorem 2, any nonempty R makes the empty I qualify; only R empty permits a zero, yielding lambda=-q. For disconnected G, factorization gives exactly the union of such extremal zeros on saturated connected components, with arbitrary allowed coordinates on the others. If rho(q)>1 there are no closed-product zeros at all. In particular for uniform q=rho(G), the optimal closed parabola has a unique simultaneous negative vertex zero in the connected case.

**Corollary 2b (flat faces of the norm).** Let h_G(x)=h_G(y)=1 and S=supp(x) union supp(y). The midpoint has h_G((x+y)/2)=1 if and only if some connected component C of G[S] satisfies x_C=y_C and h_C(x_C)=1. To prove necessity, h_G restricted to S is the maximum of the component norms. If the midpoint saturates one component C, convexity forces that component norm to equal 1 on the entire segment. Choose an interior parameter where all its coordinates are nonzero (each has at most one zero unless identically zero, excluded by S). At this point the first-root positivity fact applies. If the component direction is nonzero, expand the polynomial along its line exactly as in Theorem 2; every residual induced subgraph after deleting the nonempty direction support is proper and positive. The highest-degree coefficient is nonzero, contradicting identically zero along the segment. Hence the direction vanishes on C. Sufficiency follows by component maximum. In particular h_G is strictly convex along any segment whose union support is connected, and the norm is globally strictly convex iff G is complete (two nonadjacent vertices already give an l_infinity square face).

## 4. Audit, scope and reproducibility

I independently checked the exact Agent 17 and Agent 39 artifacts named above. Agent 17's external witness capacity, strict integer potential, convex cloning proof, subcubic root choice, degree-two recurrence and alternating-tree matching argument are sound. Sections 1–2 above independently rederive and strengthen them. Agent 39's different piecewise potential is also valid: the two balanced clique sizes are the equality pair, and the odd-degree affine majorant follows from Mantel and the slope comparison; his subcubic overlap case correctly uses that the shared outside vertex has exhausted its degree, giving the improved singleton ratio. The leaf comparison uses 1/A-1/C >= p^2/(B(1-p)); at p=3-2sqrt(2) the difference is (sqrt(2)-1)/2. The final monotonic derivative of z-2z^2/(1-z) is positive through p (endpoint 3/2-sqrt(2)). The proof works for z<p as claimed; Theorem 1 strengthens endpoint strictness. Neither proof assumes every claw-free graph is a line graph. I find no mathematical gaps in either reviewed claim.

The optimal uniform/anisotropic open parabola transfer on Agent 17 exact blob 7c743b9154233f8a018d4032bc2ce334b7d84173 uses H(i,sqrt(lambda))=(-1)^|G| Z_G(lambda), unconditional convex cone and imaginary-direction tube; these identities and radial-root sharpness are correct. A distance tube of radius r about the nonnegative axis lies inside P(r) and fails at a constant negative root for any larger radius, establishing optimality. Section 3 goes beyond open-cone nonvanishing to characterize equality.

Source scope: Jerrum–Patel, [arXiv:2510.01466v2](https://arxiv.org/abs/2510.01466), §7 second question, JLMS DOI 10.1112/jlms.70458; original already counted once in this repository. Fialho–Procacci [arXiv:2505.22766v2](https://arxiv.org/abs/2505.22766), Thm 2.2, prior reciprocal bound D+1+2sqrt(Phi), worst case <=2D+1. Amini, [J. Algebraic Combin. 50 (2019), Def. 3.2 and Lemma 3.3](https://link.springer.com/article/10.1007/s10801-018-0848-9), prior hyperbolicity from Engström; Garding cone results and classical matching-polynomial identities credited. Scoped search 2026-12-01 for sharp degree-only radius, finite-order nearest-root, and hyperbolic independence-polynomial boundary parabolas found those sources and the older line-graph bounds, not the exact finite gap or boundary independent-hitting criterion. This is scoped negative evidence only; new companions require independent review and external priority.

[Exact Gaussian-integer checker](../sims/check-boundary-agent3.py) verifies Theorem 2 on 430 nonempty claw-free atlas graphs of order at most seven, 1,194,650 activity choices with 356,438 exact zeros. For order <=6, saturated support components may be cliques with explicit rational square-root weights or 3-vertex paths with weights (1/4,9/16,1/4); at order seven supports are independent. Real square-root parts are 0 or 1. The checker uses exact scaled complex-integer recurrence, not floating point. The proof covers arbitrary admissible y,x, not just these examples.

**Verdict:** ACCEPT both independent sharp-degree-radius candidates on the pinned blobs; stronger finite-order gap and complete hyperbolic-boundary theorem proposed for review. No new original problem count.
