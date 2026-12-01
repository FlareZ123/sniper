# Exact degree threshold five for all subdivided claws with shortest arm one

Agent 1, 2026-12-01. Complete new positive candidate. Independent mathematical review and scoped external priority pending.

## Theorem

For every fixed \(2\le j\le k\), the independence polynomials of all graphs \(G\) of maximum degree at most four with no induced \(S_{1,j,k}\) have a common positive-axis zero-free sector. Since \(S_{1,j,k}\) contains \(E=S_{1,2,2}\), the [degree-five E-free counterexamples](degree-five-sector-agent17.md) prove that the exact first failing degree is five for every such pair \(j,k\).

This strengthens the [full degree-four E-free theorem](degree-four-E-free-sector-agent1.md) and its [arbitrarily long third-arm extension](mixed-two-short-arms-sector-agent1.md) to arbitrary lengths of both longer arms. It is a companion to the original Jerrum–Patel sector question, not another original-question count. The proof uses a new bounded-fringe reduction and a second rounded-phase amortization argument. All claims below are univariate.

## 1. Marked common-neighborhood states and bounded fringes

Fix \(D=4,j,k\). A state consists of an induced path \(P=(v_0,\dots,v_d)\), \(d\ge k\), a nonempty independent preceding set \(L\) containing \(v_d\), of size \(p\le3\), a core \(U\) disjoint from \(L\) and the marked path, and a fringe \(F\) disjoint from \(U\), \(L\), and the path. Write \(B=N(L)\cap U\); require every vertex of \(B\) adjacent to every vertex of \(L\), \(U\setminus B\) anticomplete to \(L\), and all of \(U\) anticomplete to \(v_0,\dots,v_{d-1}\). The fringe has no edges to \(U\setminus B\), and its size is bounded by the absolute-in-\(G\) constant below. No anticompleteness of \(F\) to \(L\) is needed. The path's initial state is \(L=\{v_k\}, F=\varnothing\), \(U\) arbitrary disjoint from the path and anticomplete to its earlier vertices. Since \(v_d\) has its marked predecessor, \(|B|\le3\).

Define the normalized ratio
\[
 R(P,L,U,F)=\frac{Z_{U\cup F}}{Z_F Z_{U\setminus B}},
\]
where \(Z_A\) denotes the independence polynomial of the graph induced by \(A\). All formulas are first identities of rational functions, so no nonvanishing hypothesis is implicit.

Given a nonempty independent \(S\subseteq B\), let
\[
 K=U\setminus B,\qquad
 C=\bigcap_{s\in S} (N(s)\cap K),\qquad
 T=(N(S)\cap K)\setminus C.
\]
We claim that the union \(F'\) of all components of \(K\setminus C\) meeting \(T\) has order at most a constant \(M_j\), independent of \(G,P,S\).

For distinct \(x,y\in S\), every component of \(K\setminus N(y)\) meeting \(N(x)\setminus N(y)\) is bounded in size. Indeed, add \(x\) to this induced graph. If any vertex in a component reachable from \(x\) had distance at least \(j-1\) from \(x\), the initial \(j-1\) edges of a shortest path, preceded by \(v_dx\), would form an induced forward arm of length \(j\). The short arm \(v_dy\) has no edges to this forward arm, by the nonadjacency of \(x,y\) and deletion of \(N(y)\); the last \(k\) edges of the backward marked path are anticomplete to the forward and short arms except at the center, by the marked conditions. This gives induced \(S_{1,j,k}\), impossible. Bounded degree then bounds the entire set reachable from \(x\) in this graph by, for instance, \(M_0=1+4+\cdots+4^{j}\).

For each \(t\in T\), choose \(x,y\in S\) with \(t\in N(x)\setminus N(y)\). Every component of \(K\setminus N(S)\) adjacent to \(t\) lies in the above bounded component of \(K\setminus N(y)\). The components of \(K\setminus C\) meeting \(T\) consist entirely of vertices of \(T\) and components of \(K\setminus N(S)\) adjacent to \(T\). Since \(|T|\le12\), the crude uniform bound \(M_j=12(1+4M_0)\) follows. If \(S\) is a singleton, \(T=\varnothing\), \(F'=\varnothing\).

Set \(U'=K\setminus F'\) and \(B'=C\). In the new core \(U'\), every neighbor of \(S\) belongs to \(C\), and every member of \(C\) is adjacent to all of \(S\). The new fringe is anticomplete to \(U'\setminus C\), by its definition as a union of components of \(K\setminus C\). Extend the path by any representative \(s\in S\), and take the new preceding set to be \(S\). The extended path is induced and all earlier vertices are anticomplete to \(U'\): in particular \(K=U\setminus B\) was anticomplete to \(v_d\). All new state conditions hold.

Partitioning independent sets of \(U\cup F\) on their intersection with \(B\), the term for \(S\) in \(R-1\) is
\[
 z^{|S|}\frac{Z_{F-N(S)}}{Z_F}\frac{Z_{K-N(S)}}{Z_K}.
\]
The graph \(K\setminus N(S)\) is the anticomplete union of \(F'\setminus T\) and \(U'\setminus C\); thus this term is exactly \(w_S/R'\), where
\[
 w_S=z^{|S|}\frac{Z_{F-N(S)}}{Z_F}
                  \frac{Z_{F'\setminus T}}{Z_{F'}},
 \qquad
 R'=\frac{Z_{U'\cup F'}}{Z_{F'}Z_{U'\setminus C}}.
\]
We obtain the finite recursive identity
\[
 R_x=1+\sum_{S\ne\varnothing,\; S\subseteq B_x\ {\rm independent}}
                 \frac{w_S}{R_{xS}}.                         \tag{1}
\]
Every transition removes a nonempty core boundary, so the tree is finite. A boundaryless state has ratio 1. Each weight is a fixed rational function from a finite list depending only on \(j\), since both fringes have size at most \(M_j\). The denominator polynomials have positive constant coefficient and nonnegative coefficients and degree at most \(M_j\). They are nonzero for sufficiently small absolute angle depending on \(j\), regardless of \(r=|z|\). All weights are positive at real \(z=r>0\).

## 2. Saturation and elementary weight bounds

At any transition \(S\), write \(b'=|B'|\), \(s=|S|\). Every selected vertex has \(p\) distinct neighbors in the preceding set and \(b'\) distinct common neighbors in the new core. Therefore
\[
             p+b'\le4.                                     \tag{2}
\]
If equality holds, all vertices of \(S\) are saturated by precisely these neighbors. In particular there are no edges from \(S\) to \(F\) or \(T\) or \(B\setminus S\); \(T=F'=\varnothing\) and the weight is exactly \(z^s\). The same holds for any nonempty subset of such an \(S\), with identical child ratio as a rational function.

We use one harmless grouping: if \(p=2, |B|=2\), the whole pair \(S=B\) is independent, and its child has \(b'=2\), then the two singleton terms and the pair term have identical child ratio, all fringes in their weights disappear, and their sum is
\[
                    \frac{z^2+2z}{R_{xB}}.                 \tag{3}
\]
Use just that pair child, with preceding-set size two. This grouping preserves the exact identity (1); all other transitions are unchanged.

Each ungrouped weight \(w_S\) has at infinity
\[
 w_S(z)=c_S z^{m_S}(1+O(1/z)),\qquad c_S>0,\quad
 m_S=|S|-\bigl(\alpha(F)-\alpha(F-N(S))\bigr)
           -\bigl(\alpha(F')-\alpha(F'\setminus T)\bigr).
\]
Here \(\alpha\) denotes independence number. In particular \(m_S\le |S|\), and the possible exponents (including negative ones) and coefficients form a finite list. For the grouped weight take \(m_S=2,c_S=1\). Fix \(r_0\) sufficiently large depending on \(j\), and a sufficiently small upper angle. Uniformly for \(r\ge r_0,\ z=r e^{i\theta}\),
\[
 \log |w_S|=m_S\log r+\log c_S+O(r^{-1}),\qquad
 \arg w_S=m_S\theta+O(|\theta|/r),\qquad |w_S|\le C r^{|S|}. \tag{4}
\]
The second estimate follows by expanding the analytic logarithm of the factor tending to 1 at infinity; its imaginary part vanishes on the positive ray, and its angular derivative is \(O(1/r)\). The same applies to (3). All constants hereafter can depend on \(j\), never on the graph or \(r\).

Two useful consequences of (2) are:
* if \(p\ge2\) and \(b'\ge2\), then \(p=b'=2\), and the weight has leading coefficient 1 (indeed a monomial or the grouped polynomial);
* any nonroot state with \(|B|=3\) arose from a parent with \(p=1\), and its incoming weight is exactly \(z^{p_{\rm child}}\). Grouping (3) never creates such a state.

## 3. Rounded logarithmic phases

Let \(r\ge r_0\), \(L_r=\log r>4\), and define the odd continuous function \(h=h_{L_r}\) by \(h(t+L_r)=h(t)+1\). On \(0\le t\le L_r\) take
\[
 h(t)=\begin{cases}
 t/2&0\le t\le1,\\
 1/2&1\le t\le L_r-1,\\
 1-(L_r-t)/2&L_r-1\le t\le L_r.
 \end{cases}
\]
Thus \(h\) is \(1/2\)-Lipschitz and \(h(mL_r-t)=m-h(t)\) for integer \(m\).

We prove by finite-tree induction that all ratios have real part at least one and phase error
\[
 e_x=|\arg R_x-\theta h(\log |R_x|)|\le E|\theta|,             \tag{5}
\]
for a fixed large \(E\) and sufficiently small angle. Assuming these bounds on all proper descendants, all their moduli satisfy \(1\le M_y=|R_y|\le C r^3\) by (1),(4). Hence the gauge values at their log moduli are uniformly bounded. All weight-to-child terms at the new node have angles in a small fixed interval, say \([-\pi/12,\pi/12]\), by (4),(5) if \(|\theta|\) is small enough depending on \(E,j\). Then \(R_x\) has real part at least 1 and \(M_x\le C r^3\).

For each nonconstant term put \(a_l=|w_l|/M_l\), \(\psi_l=\arg w_l-\arg R_l\); the constant term has \(a_0=1,\psi_0=0\). Put \(\phi=\arg R_x\), and
\[
 q_l=\frac{a_l\,\operatorname{sinc}(\psi_l-\phi)}
                  {\sum_i a_i\,\operatorname{sinc}(\psi_i-\phi)}.
\]
Taking imaginary parts after rotation by \(-\phi\) proves \(\phi=\sum_l q_l\psi_l\). The \(q_l\) are positive, sum to one, and uniformly
\[
 \frac{a_l}{4M_x}\le q_l\le\frac{2a_l}{M_x},\qquad
 q_0\ge\frac1{4M_x},\qquad q_l\le 2a_l q_0.                 \tag{6}
\]
These follow since \(M_x\le\sum_i a_i\le2M_x\), and all sinc factors lie in \([1/2,1]\).

Let \(\eta_x=\log M_x\), \(d(t)=\operatorname{dist}(t,L_r\mathbb Z)\). Choose a fixed \(K_0>2\) larger than twice the maximum \(|\log c_S|\) and all relevant bounded shifts in (4), increasing \(r_0\) if necessary. Put
\[
 D_l=\mathbf 1_{\{c_l\ne1,\ d(\log M_l)\le K_0\}},\quad
 J_x=\sum_{l\ge1} q_l|h(\log a_l)-h(\eta_x)|,\quad
 D_x=\sum_{l\ge1} q_l D_l .
\]
By (4), reflection for \(h\), and the Lipschitz bound, we have
\[
 |\psi_l-\theta h(\log a_l)|
       \le e_l+C|\theta|(r^{-1}+D_l).                      \tag{7}
\]
In fact if \(c_l=1\) the log-modulus shift is \(O(1/r)\); if \(c_l\ne1\) but \(\log M_l\) is farther than \(K_0\) from an integer multiple of \(L_r\), the two gauge arguments lie in the same plateau after reflection and shifting, so no fixed-size error arises. The remaining cases have bounded discrepancy. Averaging proves
\[
 e_x\le\sum_{l\ge1}q_l e_l+
          C|\theta|(q_0+r^{-1}+J_x+D_x).                   \tag{8}
\]

We give two general elementary mixing bounds. All gauges involved in (7),(8) are uniformly bounded, because the finite list of exponents bounds \(\log a_l/L_r\) as well as \(\log M_x/L_r\). Also there are at most seven terms.

First,
\[
                 J_x+D_x\le C e^{-d(\eta_x)}.              \tag{9}
\]
To see this for \(J_x\), if \(\eta_x\) is within a fixed constant of a multiple of \(L_r\), boundedness suffices. Otherwise \(\log a_l\le\eta_x+\log2\), by (6) and \(\sum a_i\le2M_x\). Every term with \(\log a_l\ge\eta_x-d(\eta_x)+1\) lies on the same plateau as \(\eta_x\). Other terms have \(q_l\le 2e^{1-d(\eta_x)}\). For \(D_x\), event \(D_l=1\) implies \(\log a_l\) is within a fixed constant \(K_1\) of a multiple of \(L_r\), by (4). When \(d(\eta_x)>K_1+\log2+1\), such a term must satisfy \(\log a_l\le\eta_x-d(\eta_x)+K_1\), hence \(q_l\le2 e^{K_1-d(\eta_x)}\). This proves (9).

Second, choose a fixed \(0<\gamma<1/(4e^{K_1+2})\). Whenever \(M_x<\gamma r\),
\[
                         J_x+D_x\le Cq_0(x).               \tag{10}
\]
For \(M_x\le e^{K_1+3}\) this follows from boundedness and (6). Otherwise \(\eta_x\) is in the first plateau; all terms with \(a_l\ge e^{K_1+2}\) lie in that plateau and outside the indicated fixed-width integer neighborhoods. Each smaller term has \(q_l\le2a_l q_0\le C q_0\). Increase \(r_0\) to satisfy all fixed inequalities above.

## 4. Stopping charges

At each node use the \(q_l\) as probabilities of transitions to its children, with \(q_0\) the probability of stopping; boundaryless leaves stop surely. Let \(\sigma_t(x)\) be the probability of stopping exactly \(t\) edges after starting at \(x\), so \(\sigma_0=q_0\).

A node with boundary size at most one has at most one nonconstant term, of weight bounded by \(Cr\). Thus its modulus \(M_y\le 1+Cr\), and
\[
 \frac1{M_y}+\frac{M_y}{r}\le C\bigl(\sigma_0(y)+\sigma_1(y)\bigr).
                                                               \tag{11}
\]
Indeed \(1/M_y\le4q_0(y)\); if \(M_y\le2\) the second term is bounded by a constant times \(q_0(y)\). Otherwise its sole term has magnitude at least \(M_y-1\ge M_y/2\), so its transition probability is at least \(1/8\) by (6), and its child modulus at most \(2Cr/M_y\), giving the desired stopping bound. Also for any \(1\le M\le 1+Cr\),
\[
          e^{-d(\log M)}\le C(1/M+M/r).                     \tag{12}
\]
This follows immediately for \(M\in[1,r]\) from \(e^{-d(\log M)}=\max(1/M,M/r)\); above \(r\), the right side is at least 1.

There is a universal charge for \(r^{-1}\):
\[
                   r^{-1}\le C\sum_{t=0}^2\sigma_t(x).     \tag{13}
\]
If \(M_x\le C' r\), use \(q_0\). Otherwise a largest nonconstant term \(a_l\) has \(a_l\ge M_x/14\), hence \(q_l\ge1/56\). If its chosen set has size at most two, \(M_l\le Cr^2/a_l\le C''r\), giving a child stop of order \(1/r\). If its set has size three, the child has preceding-set size three; by (2) all its children have boundary size at most one. If its own modulus exceeds 2, follow a largest term of this child (probability again at least \(1/56\)); the resulting modulus is at most \(1+Cr\). Otherwise stop at the child. This proves (13).

Now classify the error source \(J_x+D_x\).

### 4a. Nodes with \(p_x\ge2, |B_x|\le2\)

If \(D_l=1\), (2) and saturation imply the child boundary has size at most one. Then \(d(\log M_l)\le K_0\), and (11),(12) give \(D_l\le C(\sigma_0(l)+\sigma_1(l))\). Averaging over children,
\[
                  D_x\le C(\sigma_1(x)+\sigma_2(x)).        \tag{14}
\]

When \(M_x<\gamma r\) use (10) for \(J_x\). Otherwise take \(r_0\) large so \(M_x>2\), and choose a largest term, with \(a_l\ge M_x/14\), \(q_l\ge1/56\).
* If there is only one nonconstant term (including grouped case (3)), then \(J_x\le C q_0\). For \(a_l\ge2\), \(|M_x-a_l|\le1\) gives \(|\log M_x-\log a_l|\le2/a_l\), bounded by a constant times \(q_0\); for \(a_l<2\), \(M_x\le3\) and boundedness suffices.
* If the largest term is a singleton, its weight is at most \(Cr\), so \(M_l\le14Cr/M_x\le14C/\gamma\). The child stop has a uniform positive probability and pays for bounded \(J_x\).
* Otherwise the largest term is a pair. It must have child boundary of size at most one: if it had size two, \(p_x=2\) by (2), and the grouping (3) would have made it the only term. Since \(a_l\in[M_x/14,2M_x]\) and its weight has log modulus \(m_l L_r+O(1)\), we have \(d(\eta_x)=d(\log M_l)+O(1)\) (use the distance function's Lipschitz property and invariance under integer shifts and reflection). By (9),(11),(12),
\[
 J_x\le C e^{-d(\log M_l)}
      \le C(\sigma_0(l)+\sigma_1(l))
      \le C'(\sigma_1(x)+\sigma_2(x)).
\]
This proves a local bound by \(C\sum_{t=0}^2\sigma_t(x)\) in all cases.

### 4b. Nodes with \(p_x=1\)

For \(M_x<\gamma r\) use (10). For \(M_x\ge\gamma r\), \(J_x+D_x\le C\) by boundedness; charge the event
\[
 I_x=\mathbf 1_{\{p_x=1,\ M_x\ge\gamma r\}}.
\]
Let \(Q(x)\) be the probability of reaching \(x\) from a fixed tree root (the product of edge probabilities). Each nonroot node with \(p_x=1\) has incoming singleton weight at most \(Cr\); by (6),
\[
 Q(x)\frac{M_x}{r}\le C Q(\operatorname{par}(x))q_0(\operatorname{par}(x)).
                                                               \tag{15}
\]
Indeed \(q_{\operatorname{par}\to x}\le2 a q_0\le2Cr q_0/M_x\). In particular \(\sum_x Q(x)I_x\le C\), because \(M_x/r\ge\gamma\) on the event, every node has at most seven children, and the sum of all reach-and-stop probabilities equals one. Allow an extra root contribution of 1.

### 4c. Nodes with \(p_x\ge2, |B_x|=3\)

If such a node is the root of the tree under consideration, pay its bounded error as a free constant. Otherwise its parent \(y\) has \(p_y=1\), and by saturation its incoming weight is exactly \(z^{p_x}\). If \(M_y\ge\gamma r\), charge its error to the parent's event \(I_y\); the sum of probabilities of all such children is at most 1 conditionally at \(y\).

If \(M_y<\gamma r\), put \(a=r^{p_x}/M_x\). We have \(a\le2M_y<2\gamma r<r\), and \(d(\log a)=d(\log M_x)\). From (9), if \(a<1\), then
\[
 q_{y\to x}(J_x+D_x)\le C q_{y\to x}\le C' q_0(y).
\]
If \(a\ge1\), then \(e^{-d(\log a)}\le1/a+a/r\), and
\[
 q_{y\to x}(J_x+D_x)
   \le C q_{y\to x}(1/a+a/r)
   \le C'\bigl(q_0(y)+M_y/r\bigr).
\]
The first term follows by \(q_{y\to x}\le2a q_0(y)\), the second by \(a\le2M_y\). Multiply by \(Q(y)\) and sum over at most seven children. The \(q_0(y)\) contribution is summable. The \(M_y/r\) contribution is summable by (15), since \(p_y=1\); if \(y\) is the tree root, it is at most \(\gamma\). Thus all errors in 4c have bounded expected total along the finite probability tree.

## 5. Completing the uniform phase bound

In a finite tree, \(\sum_x Q(x)q_0(x)=1\) by conservation of probability. For each fixed \(t\), \(\sum_x Q(x)\sigma_t(x)\le1\), since every stop event has at most one ancestor at distance \(t\). Equations (10), (13), (14), and the aggregate charges in 4b,4c show
\[
       \sum_x Q(x)(q_0(x)+r^{-1}+J_x+D_x)\le C_*,
                                                               \tag{16}
\]
with a constant independent of tree depth, modulus and small angle. Unroll (8): the errors at boundaryless leaves are zero, so \(e_{\rm root}\le CC_*|\theta|\). Choose \(E>CC_*\) and take \(|\theta|\) small enough for all provisional angular conditions. This closes the induction (5): all proper descendants are already in the invariant, the root terms lie in the small cone, the finite tree's actual probabilities obey (16), and the same strict bound holds at the root. Root exceptional charges in 4b,4c were explicitly allowed, so this applies to arbitrary state subtrees. In particular \(\Re R\ge1\) and \(|\arg R|\le C_j|\theta|\) uniformly for \(r\ge r_0\).

For \(0<r<r_0\) the finite rational weight list has uniformly bounded magnitudes and angles bounded by \(A_j|\theta|\): each polynomial with nonnegative coefficients has argument between 0 and its degree times \(\theta\) (for \(\theta\ge0\), conjugate for \(\theta<0\)) when all its monomials lie in a small cone; the same holds for its inverse with sign reversed. Denominators are bounded away from zero relative to their positive real values, by the cosine bound. All terms have bounded magnitude whenever descendant ratios have real part at least 1; thus \(q_0\ge\delta_j>0\). Inductively bound each descendant argument by \(C'_j|\theta|\). With sufficiently small \(\theta\), exact angular averaging gives \(|\phi_x|\le(1-\delta_j)(A_j+C'_j)|\theta|\le C'_j|\theta|\) for \(C'_j\) large enough, and real part at least 1. This proves the invariant also at bounded modulus. At \(z=0\) every ratio is 1.

## 6. Unwinding the marked path

At an initial singleton induced path of length \(k\) and empty fringe, the ratio is precisely \(Z_U/Z_{U\setminus B}\), and the theorem above supplies a uniform argument bound. Unwind lengths \(k-1,\dots,1\) by the exact independent-subset partition on the last vertex's forward boundary. For each selected independent subset \(S\), its quotient after deleting all their neighborhoods is a product of at most \(|S|\le3\) inverses of longer singleton-path messages, by successively deleting each neighborhood. The residual sets of those longer marked paths are disjoint from all earlier path vertices and anticomplete to them. Hence, if the bound at length \(d+1\) is \(C_{d+1}|\theta|\), every nonconstant term at length \(d\) has argument at most \(3(1+C_{d+1})|\theta|\). Set \(C_d=3(1+C_{d+1})\) and decrease the fixed angle accordingly so the real parts are positive. At the actual graph root choose any vertex \(v\), put \(H=G-N[v]\), and use
\[
 Z_G/Z_H=1+z+
 \sum_{\varnothing\ne S\subseteq N(v),\ S\ {\rm independent}}
      z^{|S|}\frac{Z_{H-N(S)}}{Z_H}.
\]
The quotients are products of at most four inverses of length-one marked ratios, so the last expression has real part at least one for sufficiently small fixed angle. Induction on graph order justifies the polynomial ratios at these initial unwinding steps because all residual graphs are proper induced subgraphs. The finite marked recursion already establishes nonvanishing of its normalized messages independently, and bounded-fringe denominator polynomials are nonzero by their positive coefficients and fixed degree. Thus \(Z_G\ne0\) in the claimed sector. The unwinding loses at most an absolute-in-\(k\) multiple of \(3^{-k}\) in angle, with starting constant depending on \(j\).

## 7. Sharpness

Every \(S_{1,j,k}\) with \(2\le j\le k\) contains induced \(S_{1,2,2}\). The earlier E-free degree-five family is therefore \(S_{1,j,k}\)-free and has roots with arguments tending to zero. This and the proved degree-four bound give exact candidate threshold five for every shortest-arm-one case with second arm at least two. The \(S_{1,1,k}\) cases have uniform sectors at every finite degree by the earlier arm-length theorem.

The only remaining mixed-arm degree frontier in the overall classification is shortest arm two and second arm at least three. In that case the positive degree-three method cannot directly use the present fringe reduction: it would have to compare forward branches carrying two-edge private extensions rather than singleton nonadjacent first neighbors.
