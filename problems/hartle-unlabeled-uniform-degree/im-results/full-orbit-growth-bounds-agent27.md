# Full automorphism-orbit uniform attachment: exponential growth gap, entropy, and orbit complexity

Agent 27, 2026-12-13. Author-level theorem and proof; independent review requested. This is the genuine unrooted automorphism-orbit model, not the previously solved leaf-symmetric proxy. No original-solution count increment is claimed. Source: Hartle–Klein–Krioukov–Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §II.2.1, Eq. (4) (uniform choice of automorphism orbit); §III and §IV.1 distinguish the leaf-symmetric proxy. The exact limiting degree distribution and growth exponent of the genuine model are not settled here.

## Theorem

Start from the three-vertex path. At each step choose uniformly among the vertex orbits under the full unrooted automorphism group and attach a new leaf at a representative. Let \(T_n\) denote the size-\(n\) shape, \(q(T)\) the number of vertex orbits, and use the natural continuous-time embedding in which every vertex orbit has rate one. Write \(N(t)\) for its size and \(\tau_n\) for the time it reaches size \(n\). Let \(c\) be the root in \((0,1)\) of \(c^3-c^2+2c-1=0\) and \(\alpha=(1-c)/c\), the Malthusian exponent of the solved leaf-symmetric proxy.

The following hold almost surely:
\[
 \liminf_n q(T_n)/n\ge 13/40,\qquad
 13/40\le\liminf_t\frac{\log N(t)}t\le
 \limsup_t\frac{\log N(t)}t\le89/125<3/4<\alpha.
\]
In fact \(N(t)\le C_\omega e^{(89/125)t}\) for all \(t\), and \(\mathbb E N(t)\le C e^{(89/125)t}\).
The leaf fraction has liminf at least \(1/2\) and limsup at most \(2/3\).
If \(M(t)\) is the number of nonleaves and \(A(t)\) the number of nonleaf orbits, then
\[
 \liminf_{t\to\infty}\frac1t\int_0^t
 \left(1-\frac{A(s)}{M(s)}\right)\,ds
 \ \ge\ c(\alpha-89/125)>0.
\]
The maximum degree is of logarithmic order: more precisely its ratio to \(\log n\) has liminf at least \(125/89\) and limsup at most \(120/13\). The lower bound is attained as a lower bound for the degree of the original center under the specified genealogical representative convention below. It is not an assertion that the true and proxy limiting empirical degree laws differ.

The shape distribution satisfies the non-asymptotic entropy bound
\[
 \sup_{|T|=n}\Pr(T_n=T)\le 4n\,2^{-n}\qquad(n\ge3).
\]
These estimates quantify a strictly positive nonlocal-symmetry effect which cannot be discarded in time-averaged orbit activity.

## 1. Reverse histories and entropy

At size at least three, every leaf has a nonleaf parent. The map taking a leaf to its unique neighbor induces a bijection from leaf orbits to those nonleaf orbits with a leaf neighbor: leaves adjacent to the same parent can be exchanged, and an automorphism carrying one parent to another extends this correspondence. Thus the number \(\ell(T)\) of leaf orbits is at most \(q(T)/2\).

Regard each attachment orbit as an edge, retaining multiplicities even if two different orbits give the same unlabelled successor. There is a bijection between forward edges \(T\to U\) and reverse choices of a leaf orbit in \(U\) whose deletion produces \(T\). Indeed, attach a leaf and distinguish its orbit. If two such extensions have an isomorphism carrying the new leaf to the new leaf, restriction after deletion maps the old attachment vertices; the converse extends an isomorphism by the new leaf. Reversing this argument proves surjectivity. In particular no unjustified uniqueness of the forward shape transition is needed.

For a fixed size-\(n\) endpoint, compare each orbit-edge history from the unique size-three tree with the reverse deletion history choosing a uniform leaf orbit. The ratio of their probabilities is
\[
 \prod_{k=3}^{n-1}\frac{\ell(T_{k+1})}{q(T_k)}
 \le 2^{-(n-3)}\frac{q(T_n)}{q(T_3)}
 \le 4n2^{-n},
\]
using \(q(T_3)=2\). All reverse histories sum to one, since each ends at the unique three-vertex shape. Summation gives the claimed atom bound.

The same argument for rooted trees, with root-preserving automorphisms, growth from the singleton and deletion only of nonroot leaves, gives
\[
 \sup_{|S|=m}\Pr(S_m=S)\le m\,2^{-(m-1)} .
\]
For \(m\ge2\) the nonroot leaf orbits inject into the internal-vertex orbits, and the rooted singleton is handled by the single initial edge. This rooted variant is used only in Section 6.

## 2. Counting shapes with few orbits

Let \(\mathcal R_h\) be the unlabelled rooted trees of height at most \(h\) and \(o(S)\) the number of root-preserving vertex orbits. Define the nonnegative series
\[
 F_h(z)=\sum_{S\in\mathcal R_h}z^{|S|}y^{o(S)},\qquad 0<z,y<1.
\]
Each distinct child shape \(S\) may occur with any positive multiplicity \(m\). Its actual size contribution is \(m|S|\) and its orbit contribution is exactly \(o(S)\): the root-preserving group independently acts on the copies and permutes all identical copies. Distinct child shapes cannot mix. The root contributes \(zy\), and the singleton child shape contributes a factor \(1+zy/(1-z)\). Hence
\[
 F_0(z)=zy,\quad
 F_{h+1}(z)=zy(1+zy/(1-z))
 \prod_{\substack{S\in\mathcal R_h\\|S|\ge2}}
 \left(1+\frac{z^{|S|}y^{o(S)}}{1-z^{|S|}}\right).
\]
By \(1+a\le e^a\) this is at most
\[
 zy(1+zy/(1-z))e^{S_h(z)},\qquad
 S_h(z)=\sum_{m\ge1}\big(F_h(z^m)-z^m y\big).
\]
The product and sum identities hold by finite truncation and nonnegative monotone limits, so the forthcoming bounds justify convergence rather than presuppose it.

Here is a rational supersolution certificate. Take \(x=4/5,\ y=59/250\), and
\[
 (C_2,C_3,C_4,C_5,C_6)=(257,145,110,92,82)/1000.
\]
For each \(k=2,\ldots,6\) and all \(0\le z\le x^k\), prove by induction on height that \(F_h(z)\le zy+C_k z^2\). If this holds at height \(h\), then \(S_h(z)\le C_k z^2/(1-z^2)\). Put \(z_k=x^k\), \(s_k=C_k z_k^2/(1-z_k^2)\), \(K_k=1+s_k/(2(1-s_k/3))\). The elementary series bound \(e^s\le1+s+s^2/(2(1-s/3))\) for \(0\le s<3\) implies \(e^s\le1+K_k s\) for \(0\le s\le s_k\). Consequently the desired induction follows from
\[
 \frac{y^2}{1-z_k}+
 \frac{K_k C_k y z_k(1+z_k y/(1-z_k))}{1-z_k^2}
 \le C_k .
\]
The expression increases with \(z_k\) for fixed \(C_k,K_k\); all five displayed inequalities are strict rational inequalities. Now
\[
 R=\sum_{k=2}^{5} C_k x^{2k}+C_6 x^{12}/(1-x^2)
\]
bounds the \(m\ge2\) tail of \(S_h(x)\), uniformly in height. Assuming \(F_h(x)\le1\), obtain \(S_h(x)\le1-xy+R=v\). Set \(b=xy(1+xy/(1-x))\). Direct rational arithmetic gives \(0<v<11\) and
\[
 b\left(\sum_{i=0}^9 v^i/i!+
 \frac{v^{10}}{10!(1-v/11)}\right)<1.
\]
This is an upper bound on \(be^v\), by the geometric estimate on the exponential tail. Thus \(F_{h+1}(x)<1\); the initial inequality is immediate. Passing to the limit gives \(F(x)=\sum_S x^{|S|}y^{o(S)}\le1\). Finally
\[
 (2x)^{40}y^{13}>1.
\]
The exact rational checks are reproducible in [orbit_growth_queue27.py](../sims/orbit_growth_queue27.py); no floating-point comparison is used.

Every unrooted tree has a unique centroid or two adjacent centroids, preserved as a set by all automorphisms. Root at the unique centroid, or subdivide the bicentroid edge by a distinguished virtual root. These maps preserve the full orbit partition on the original vertices (the virtual root adds one orbit); the rooted shapes with size \(n\) or \(n+1\) determine the originals injectively for fixed \(n\). Thus the number of size-\(n\) shapes with \(q(T)\le\varepsilon n\), \(\varepsilon=13/40\), is at most \(x^{-(n+1)}y^{-(\varepsilon n+1)}\). Indeed each of the corresponding terms in \(F(x)\) has at least that reciprocal weight. Combining with Section 1 gives
\[
 \Pr(q(T_n)\le\varepsilon n)\le
 \frac{4n}{xy}(2xy^\varepsilon)^{-n}.
\]
This is summable. Borel–Cantelli proves the orbit-density lower bound. Conditional on the entire embedded shape history, the holding times are independent \(E_k/q(T_k)\) with \(E_k\) unit exponentials. Since \(q(T_k)\ge\varepsilon k\) eventually and \(\sum_k(E_k-1)/k\) converges almost surely by square summability, \(\tau_n\le \varepsilon^{-1}\log n+O_\omega(1)\). This yields the lower growth exponent.

## 3. Upper growth bound from suppressed immature siblings

Use a labelled representative realization of the unrooted process; labels do not change its shape law. Every leaf orbit corresponds to a nonleaf orbit with leaf neighbors, as in Section 1. Label nonleaves by their conversion times (initial center first). For each nonleaf orbit choose the earliest converted representative. Run rate-one independent up/down Poisson clocks in each nonleaf's accumulated active time, where active means that it is this representative. Up attaches a leaf and increments its number \(j\) of leaf neighbors. Down is allowed only at \(j>0\); it converts one of its leaf neighbors to a nonleaf with one new leaf, decreasing the parent's \(j\) by one. Disabled down ticks are ignored. The resulting total successful rate is exactly \(q(T)\), with uniform orbit choice. The accumulated-time construction is legitimate by independent exponential residual lifetimes at every predictable change of representative. Nonexplosion follows from \(q(T)\le N\).

The nonleaf conversion genealogy has the original center as root. A new nonleaf is *immature* until its first own successful event. It starts as an exact pendant two-vertex branch, attached to its conversion parent, with \(j=1\). All immature children of the same parent have an exchange automorphism, fixing the rest of the tree. At most one is active at a time; when any is active it is the oldest immature sibling. Thus their first-event times are governed by a first-come first-served queue, possibly with additional pauses. Each requires independent \(\operatorname{Exp}(2)\) units of active time; its first-event mark is independently fair, up or down. After that event it is mature forever. Type \(+\) starts its mature life with \(j=2\); type \(-\) starts with \(j=0\) and has an immediate immature child from its down mark. The initial center is mature type \(+\).

Define a dominating ideal process. Every mature vertex runs its independent up/down clocks at full speed; its immature children form a separate FCFS queue which serves at rate two whenever nonempty, never suffering other pauses. Each child has its own independent exponential service requirement and first mark. After service the child starts its own independent mature life. This is a multitype age-dependent branching construction for maturity times, not an assertion that the shapes of the two processes can be ordered by graph inclusion.

For rigor couple all potential genealogical indices, initial marks, independent local post-maturity clock streams and service requirements. In a mature parent's intrinsic clock, the down-arrival schedule is fixed by its type and its local up/down stream. Calendar time of any such arrival in the real process is no earlier than the ideal arrival, provided the parent's maturity time is no earlier. If a sequence of child arrivals is \(a_i\), the ideal maturity times satisfy \(C_i=\max(a_i,C_{i-1})+S_i\); for the real process this is a lower bound, because no younger child may be served before an older immature child, and the oldest can suffer extra pauses. These inequalities induct on parent generations and sibling indices, giving pathwise domination of every maturity and every post-maturity event time. The immediate type-minus child is born at the parent's maturity in both processes. Every addition of a graph vertex is either a maturity event or a post-maturity event; neither initial vertices nor immediate child conversion is counted twice. Thus ideal vertex count dominates real vertex count pathwise. There is no assumption of independence of real orbit activity.

For a mature parent the pair \((j,Q)\), with \(Q\) its immature-child queue length, has transitions
\[
 (j,Q)\to(j+1,Q) \text{ at rate }1,\quad
 (j,Q)\to(j-1,Q+1)\text{ at rate }1\ (j>0),\quad
 (j,Q)\to(j,Q-1)\text{ at rate }2\ (Q>0).
\]
It starts at \((2,0)\) or \((0,1)\). Let \(b_i(\lambda)\) be its expected sum of \(e^{-\lambda C}\) over child maturities relative to its own maturity, \(i=+,-\). By independent fair child marks the discounted mean reproduction matrix has rows \((b_i/2,b_i/2)\); its spectral radius is \(\rho(\lambda)=(b_++b_-)/2\). Independence is conditional on the parent's type: service requirements and the marks of its children are independent of their own future local reproduction streams. All expected discounted generation counts are powers of this nonnegative rank-one matrix.

An entirely analytic strict gap is already available at \(\lambda=3/4\). Write \(h_j(\lambda)=\mathbb E_j\int_0^\infty e^{-\lambda s}\mathbf1_{\{j(s)>0\}}\,ds\) for the unsuppressed reflected up/down walk. Its bounded resolvent solution is
\[
 h_j(\lambda)=1/\lambda-r_\lambda^j/(\lambda+1-r_\lambda),\qquad
 r_\lambda+r_\lambda^{-1}=2+\lambda,\quad 0<r_\lambda<1.
\]
With all children served in parallel instead of FCFS, the two reproduction means would be \(2h_2/(2+\lambda)\) and \(2(1+h_0)/(2+\lambda)\); hence the spectral radius would be \(h_1=(h_2+1+h_0)/(2+\lambda)\). For type \(+\), on the event that the first two parent events are down (probability \(1/4\)), let \(X\) be their gap, and \(S_1,S_2\) the child service requirements. They and the first arrival time are independent \(\operatorname{Exp}(2)\). The second completion is delayed by \((S_1-X)_+\) compared with parallel service. Its expected discounted loss alone is
\[
 \frac{2\lambda}{(2+\lambda)^3(4+\lambda)}
\]
by integrating the exponential residual \(S_1-X\) on \(S_1>X\); all other losses are nonnegative. It follows that
\[
 \rho(\lambda)\le h_1(\lambda)-\frac{\lambda}{(2+\lambda)^3(4+\lambda)}.
\]
At \(3/4\), \(h_1=(77-7\sqrt{57})/24\), and the loss term is \(192/25289\). This is strictly below one (use \(\sqrt{57}>7549/1000\) and rational arithmetic). Also \(c<4/7\) by evaluating the increasing defining cubic at \(4/7\); thus \(3/4<\alpha\).

For the stronger certified bound, uniformize the queue chain at rate four, putting a dummy self-loop on blocked down and service transitions. Each discrete transition has multiplicity \(1,1,2\), respectively. Let \(D_n\) count, with these multiplicities, length-\(n\) paths from the two initial states combined which end with \(Q>0\). Since child completion intensity is \(2\mathbf1_{\{Q>0\}}\), the exponential integral gives
\[
 \rho(\lambda)=\sum_{n\ge0}\frac{D_n}{(4+\lambda)^{n+1}}.
\]
For \(n\ge L\), use \(D_n\le2\cdot4^n\) to bound the tail by \(2\lambda^{-1}(4/(4+\lambda))^L\). Take \(p=89,\ q=125,\ L=50,\ \lambda=p/q\). The exact forward recurrence starts with unit counts at \((2,0),(0,1)\); from each state add its count to the up and down (or dummy) destinations and twice its count to the service (or dummy) destination. With these integers, the certificate is
\[
 p\sum_{n=0}^{L-1}D_n q^{n+1}(4q+p)^{L-n-1}
       +2q(4q)^L
 <p(4q+p)^L.
\]
The included Python script checks this exactly. The left/right ratio is about \(0.9999093\); the rational inequality, not the decimal, proves \(\rho(89/125)<1\). Every reached state has \(j+Q\le L+2\), so the recurrence is a finite exhaustive calculation.

For such \(\lambda\), the expected total discounted maturity count over all generations is finite by summing the matrix powers. From each maturity, the expected discounted number of subsequent own successful events relative to that maturity is at most \(2/\lambda\), by the two clocks; the initial mature root causes no problem. The expected total discounted additions in the ideal process is consequently finite. For any \(t\), the size is bounded by the initial size plus \(e^{\lambda t}\) times this nonnegative discounted total. Its expectation is finite and it is almost surely finite. Pathwise domination proves both stated upper bounds on \(N(t)\).

## 4. Leaf density and quantitative orbit deficit

Let \(M_n\) be the nonleaf count and \(P_n\) the number of nonleaves with no leaf neighbor. Let \(A_n\) be the number of nonleaf orbits, \(B_n\le A_n\) the number with a leaf neighbor, and \(B_{1,n}\le B_n\) the number with exactly one leaf neighbor. Then \(q=A_n+B_n\) and the probability of a down event is \(d_n=B_n/q\le1/2\). The increment of \(M_n\) is its down indicator, and the conditional drift of \(P_n\) is
\[
 (B_{1,n}-(A_n-B_n))/q\le 3d_n-1.
\]
Indeed an up at a protected nonleaf removes one protected vertex; a down at \(j=1\) adds one protected parent and the converted child has \(j=1\), not zero. All other changes contribute zero. Bounded-increment martingale strong laws give \(M_n\le n/2+o(n)\) and
\(0\le P_n\le3M_n-n+o(n)\), ignoring initial constants. This proves the leaf-density bounds.

Set \(h_j=h_j(\alpha)\) as above, where \(h_1=1,\ h_0=c\) and \(c\le h_j\le1/\alpha\). For all nonleaves sum \(H(t)=\sum h_j\), and let \(H_I\) sum over the inactive (not chosen representative) nonleaves. The resolvent equation shows that the total up/down drift from an active nonleaf is \(\alpha h_j\), because a down also adds a new nonleaf of weight \(h_1=1\). Both possible individual weight increments are nonnegative and uniformly bounded. Thus the predictable drift of \(H\) is exactly \(\alpha(H-H_I)\).

Apply the jump formula to \(\log H\). Taylor's bound gives drift \(\alpha(1-H_I/H)+O(1/H)\) and martingale predictable quadratic variation at most \(C\int_0^t H(s)^{-1}\,ds\), because the total event intensity is at most \(2M\le2H/c\). In particular the latter is at most \(Ct\), and the martingale divided by \(t\) tends to zero almost surely (Doob's \(L^2\) maximal inequality on dyadic intervals and Borel–Cantelli). By the leaf-density bound \(H\) and \(N\) are comparable almost surely eventually; \(N(t)\to\infty\), and the time average of \(1/H\) tends to zero. Consequently
\[
 \frac{\log N(t)}t=
 \alpha\left(1-\frac1t\int_0^t H_I(s)/H(s)\,ds\right)+o(1).
\]
The strict growth bound forces a positive liminf of the time-averaged ratio \(H_I/H\), at least \(1-(89/125)/\alpha\). Since \(H_I\le(M-A)/\alpha\) and \(H\ge cM\), the claimed unweighted inactive fraction bound follows. This argument uses full unrooted orbit activity and does not assume convergence of empirical type distributions.

## 5. Degree extremes

The initial center is always the oldest nonleaf in its orbit and hence active in our labelled representative realization. Its degree increases at exactly its own up times, which form a rate-one Poisson process in calendar time. Its degree is therefore \(2+\operatorname{Poisson}_1(t)\), with almost-sure ratio to \(t\) tending to one. From \(N(t)\le C_\omega e^{(89/125)t}\) follows \(\tau_n\ge (125/89)(\log n-\log C_\omega)\). This proves the maximum-degree lower bound.

For each nonleaf, its total degree after conversion is \(2+\) its own number of up ticks (up includes the immature first mark when that mark is up). Its count up to calendar time \(t\) is bounded by a unit-rate Poisson stream run for time \(t\). The intrinsic stream of a conversion-indexed vertex can be sampled independently of its birth time; its future pauses may depend on the stream, but the pathwise upper bound by the full stream does not. Therefore the expected number of nonleaves born by time \(t\) whose full stream has more than \(3t\) ticks is at most \(Ce^{(89/125)t}\Pr(\operatorname{Pois}(t)>3t)\). The Chernoff exponent \(3\log3-2>89/125\) makes the integer-time probabilities summable. Monotonicity extends the bound to all times: maximum degree at most \(3t+o(t)\) almost surely. The time bound \(\tau_n\le (40/13)\log n+O_\omega(1)\) completes the upper bound. These are not claims of sharp maximum-degree constants.

## 6. Additional rooted-model finite-delay lemma

This distinct statement is useful for future work, but is not used to transfer rooted growth to the unrooted theorem. In the *rooted* full orbit model started at a singleton, the root gives singleton child births at rate one. For every distinct rooted child shape there is one active copy, with total event intensity equal to its own number of rooted orbits. Assign the oldest identical copy as representative. Independently sample each child's intrinsic rooted shape chain from the singleton, with its independent exponential holding times; advance that chain in active time only. This realizes the correct rooted dynamics because root-preserving automorphisms act independently inside branches and permute precisely the identical branches.

Fix the \(i\)-th child. For each older child \(j<i\), its intrinsic chain and that of \(i\) are independent. At any given size \(m\) the probability of a match is at most \(m2^{-(m-1)}\) by Section 1, even conditional on the entire intrinsic shape path of \(i\). Summing over \(m\), only finitely many matching sizes occur almost surely. Whenever \(i\) is paused, some older identical child is active and must advance its intrinsic holding clock at that matching shape. Charge the paused interval to such an active child. For each \(j,m\) the total charged time is at most the intrinsic holding time at size \(m\); a child never revisits its size. The total delay of \(i\) is bounded by the sum of these holding times over finitely many matches with its finitely many older siblings. It is thus finite almost surely, and each fixed branch evolves eventually with no further suppression. More explicitly the largest matching size \(L_{ij}\) has conditional tail at most \(\sum_{m\ge K}m2^{-(m-1)}\) at \(K\), uniformly in the younger intrinsic shape path. Conditional holding rates are at least one, independent exponential residuals on the given shape chains. Hence for \(0<\theta<1/2\) the delay has conditional exponential moment at most \(C_\theta^{i-1}\), since for each older branch the sum up to \(L_{ij}\) has moment at most \(\mathbb E(1-\theta)^{-L_{ij}}\le C_\theta\); older intrinsic processes are independent given the younger path. Taking the maximum matching size also shows the last pause of a fixed child occurs at a finite size. This does **not** make suppression globally negligible as the number of children grows, or establish that a dynamically rooted process has the same law as the unrooted process.

## Scope, evidence, remaining work

All probability arguments above are analytic. The two sets of finite inequalities (queue path sum and rooted generating-function supersolution) are checked with exact integers/rationals in the linked script. A separate Lean arithmetic file is ancillary and does not formalize the stochastic coupling or counting argument. The analytic \(3/4\) upper bound needs no finite recurrence. The source matches the full Eq. (4) orbit choice; the \(c,\alpha\) reference is the previously verified proxy result. This proof materially strengthens what is known within this repository for the genuine model. A scoped search found the source's approximate leaf-symmetry analysis, not a proof of these exact full-orbit estimates; this is not exhaustive external novelty clearance. Independent mathematical review should concentrate on the coupled maturity queues, reverse-edge multiplicity bijection, rooted generating product and stochastic log-weight identity. Open: the exact full-orbit growth exponent, limiting degree law, sharp extrema, and control of larger identical branches.
