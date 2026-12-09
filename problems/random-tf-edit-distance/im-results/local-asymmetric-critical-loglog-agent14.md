# Exact local asymmetry at the critical density and a one-sided transition window

Agent 14, 30 November 2026. **Candidate theorem, independent review pending.** Extends [the exact biased-density finite-triple theorem](local-asymmetric-fixed-biased-agent14.md) to the transition point, and proves a quantitative second-order obstruction for macroscopic witnesses. Companion to [the sharp leading phase transition](local-asymmetric-central-transition-agent14.md).

## 1. Statements

Put \(q=p(1-p)\), \(c_T(q)=\sqrt{2q(1-3q)}\), \(c_M(q)=2q\sqrt{2/3}\), and
\[
a_n=\sqrt{n\log n},\qquad b_n=\sqrt{n/\log n}\,\log\log n.
\]
Let \(L_V\) denote the minimum maximum incident edit count to a connected nonbipartite ordinary-asymmetric graph with nontrivial TF group.

**Theorem A (macroscopic log-log obstruction).** Fix \(p\in(0,1)\). For every \(\epsilon>0\), with high probability no inverse order-three TF witness of support size at least \(n/10\) is attainable at a local edit budget
\[
qn-c_M(q)a_n+\big(3c_M(q)/8-\epsilon\big)b_n.
\tag{1}
\]
The same conclusion holds uniformly along sequences \(p=p_n\to p_0\in(0,1)\), with \(q,c_M\) evaluated at \(p_n\). The bound concerns maximum incident edits; it is stronger than the aggregate incidence lower bound.

**Theorem B (exact critical formula).** If \(q=3/13\), with high probability every prime-order witness of any optimal ordinary-asymmetric target consists of the four lowest disjoint triangle bottlenecks of the original graph. The exact integer formula from the biased-density theorem holds:
\[
L_V=\lceil T/2\rceil+J,
\]
where \(T\) is the four-triple bottleneck and \(J\) its explicit Bernoulli internal/cross-mark correction. Its Poisson fourth-order-statistic and independent correction law remain exactly as stated there. In particular the transition point belongs to the exact finite-template phase, despite the tie of the two leading coefficients.

**Theorem C (one-sided log-log window).** Let \(p_n\to p_0\in(0,1)\) with \(p_0(1-p_0)=3/13\). If
\[
\limsup_{n\to\infty}
\frac{(p_n(1-p_n)-3/13)\log n}{\log\log n}<\frac{3}{169},
\tag{2}
\]
then the same exact finite-triple formula and prime-witness support description hold with high probability. Its marked triangle PPP law uses the centering and scale evaluated at \(p_n\), with the limiting correction polynomial evaluated at \(p_0\). This is a one-sided window; no matching macroscopic upper construction at this precision is claimed.

## 2. A necessary local constraint that the aggregate bound misses

Fix an inverse order-three witness \(\pi\) on a support \(S\) of size \(s\), with all other vertices fixed. Between two moving triples, equality groups are the three matching orbits; from a fixed vertex to a moving triple, the group is its three incident edges to that triple. All within-moving-triple edges are pinned zero. The majority target uniquely minimizes total edge edits. Write \(d_v\) for the incident edit count at a moved vertex \(v\) in this majority target.

For any moving triple \(C\) and pair \(u,v\in C\), the majority target also minimizes the *sum* of edit incidences at \(u,v\), over all invariant targets. To see this, in each three-edge equality group involving \(C\), exactly one edge is incident to each of its three vertices. If the original bits at \(u,v\) agree, the majority bit is their common value and their combined edit cost is zero, a minimum. If they disagree, either choice of common bit costs exactly one at those two vertices. Pinned within-cycle edges contribute the same mandatory edits to every invariant target. Summing proves the assertion. Consequently any local-budget-\(L\) target admitting this witness satisfies the three simultaneous constraints per moving triple
\[
d_u+d_v\le 2L \quad(\{u,v\}\subset C).
\tag{3}
\]
They remain valid even if minority rather than majority edits are used to balance individual loads. Define the nonnegative integer gaps \(g_{C,uv}=2L-d_u-d_v\). Their sum satisfies
\[
\sum_{C,uv}g_{C,uv}=2sL-2W_{\min},\qquad
W_{\min}=\sum_{v\in S}d_v.
\tag{4}
\]

Let \(\xi_e=A_e-p\). For each unpinned equality group \(G\) of three bits, let \(w_G=1\) if the edges join a moving triple and a fixed vertex, and \(w_G=2\) if between moving triples. Define
\[
V=\sum_G w_G\sum_{\{e,f\}\subset G}\xi_e\xi_f,\qquad
U=\sum_G w_G\sum_{e\in G}\xi_e.
\]
The mixed-orbit identity gives
\[
W_{\min}=q s(n-3)+(1-2p)U-V+W_{\rm pin},\qquad W_{\rm pin}\ge0,
\tag{5}
\]
and
\[
EV=0,\qquad \operatorname{Var}V\le q^2 s(n+s).
\tag{6}
\]
Indeed within-group product terms are pairwise uncorrelated, each of variance \(q^2\); the number of weighted edge positions squared is at most \(s(n+s)\). All group scores are independent and bounded in absolute value by a fixed constant. The term \(U\) is the centered degree sum on \(S\) up to \(O(s)\), because only the within-cycle edges are omitted. These are the same aggregate identities used in the earlier support proof.

## 3. Uniform control of the linear degree term at log-log precision

Write \(r=n-s\). With high probability the full centered degree sum is \(O(n\sqrt{\log n})\), by its variance \(O(n^2)\). Also simultaneously for every vertex set \(R\) of size \(r\ge1\),
\[
\left|\sum_{v\in R}(\deg_G(v)-p(n-1))\right|
\le C r\sqrt{n\log(en/r)}.
\tag{7}
\]
For a fixed set the sum is a sum of independent centered edge bits with weights at most two and sum of squared weights \(O(rn)\). Hoeffding at the displayed deviation is at most \(2\exp(-c C^2 r\log(en/r))\); union over at most \((en/r)^r\) sets and then over \(r\) tends to zero for sufficiently large absolute \(C\). For instance the sum for \(r\le\sqrt n\) is bounded by a geometric series in a negative power of \(n\), and for \(r>\sqrt n\) by \(n e^{-c'\sqrt n}\). Thus on one event of probability \(1-o(1)\), for every support of size \(s\ge n/10\),
\[
|(1-2p)U|\le D_s:=C'\big(n\sqrt{\log n}+r\sqrt{n\log(en/r)}+s\big),
\tag{8}
\]
where the middle term is zero at \(r=0\). This bound is uniform in \(p\) on any compact subinterval of \((0,1)\).

In particular \(D_s=o(sa_n)\) uniformly over \(s\ge n/10\). To see this for the middle term, \(r/s\le9\), and if \(r/n\) is bounded below then \(\log(en/r)=O(1)\); if \(r/n\to0\), then \((r/n)\sqrt{\log(en/r)/\log n}\to0\). More quantitatively, at any tilt \(h=O(\sqrt{\log n/n})\),
\[
hD_s=o(n)+o(r\log n)\quad\text{uniformly in }s\ge n/10.
\tag{9}
\]
The full-sum term is \(O(\sqrt n\log n)=o(n)\). For \(r<n/(\log n)^2\) the middle term after multiplication is \(O(r\log n)=o(n)\); otherwise it is \(O(r\sqrt{\log n\log\log n})=o(r\log n)\). This precision allows the complement entropy/variance margin to absorb all support-dependent degree fluctuations.

## 4. Tilted three-dimensional local anti-concentration

Fix \(p\) (or a convergent sequence \(p_n\to p_0\)) and suppose
\[
L=\left\lfloor qn-c_M(q)a_n+d\,b_n\right\rfloor,
\tag{10}
\]
where \(d<c_M(q)/8\cdot3\) by a fixed positive margin for all large \(n\). On the good degree event from section 3, equations (4) and (5) imply that a feasible witness satisfies
\[
V\ge v_s+\tfrac12\sum_{C,uv}g_{C,uv},\qquad
v_s=q s(n-3)-sL-D_s.
\tag{11}
\]
Uniformly for \(s\ge n/10\), \(v_s=(c_M+o(1))s a_n>0\). Take
\[
h=v_s/[q^2s(n+s)]=\Theta(\sqrt{\log n/n}).
\]
Under the probability tilt \(P_h\) by \(\exp(hV)\), distinct equality groups remain independent, and every configuration of the three bits in a group has probability bounded below by a positive constant, uniformly at these tilts (and \(p\) in a compact interior interval). The cumulant/Taylor estimate for independent bounded group scores gives
\[
\log E e^{hV}\le \tfrac12h^2 q^2 s(n+s)+O(sn h^3)
=\tfrac12h^2 q^2 s(n+s)+o(n).
\]
Undoing the tilt, (11) gives the following upper bound on the probability for this fixed witness to be feasible *and* satisfy the degree event:
\[
\exp\left(-\frac{v_s^2}{2q^2s(n+s)}+o(n)\right)
E_h\left[1_{\{g_{C,uv}\ge0\ \forall C,uv\}}\exp\left(-\tfrac h2\sum_{C,uv}g_{C,uv}\right)\right].
\tag{12}
\]
No conditioning on the degree event is used inside the tilted expectation; its necessary inequality was used before dropping it.

Choose a fixed fraction \(\alpha\in(0,1)\) of the moving triples, forming a set \(A\) of \(\lfloor \alpha s/3\rfloor\) cycles, and let \(B\) be the remaining moving triples. In the expectation (12), drop all constraints and factors for cycles in \(B\), bounding the integrand above on the original constrained event. Condition on all bits except the blocks joining a cycle of \(A\) to one of \(B\). Under \(P_h\) those remaining unordered blocks are independent. For a fixed selected cycle \(C\in A\), its three individual majority edit counts from these blocks are a sum of \(3|B|=\Theta(n)\) independent identically distributed vectors taking the four values \(0,e_1,e_2,e_3\) (zero or the unique minority edge at one of its three vertices). The probabilities of all four categories are bounded below: in each three-edge orbit a mixed pattern with any designated minority and the all-equal patterns have positive probability, and exchangeability makes the indexing consistent even when orbit positions differ. Each orbit has weight two in \(V\), so the tilt distribution is the same across these blocks.

The vector has a multinomial count law whose maximum atom is \(O(n^{-3/2})\), uniformly with category probabilities bounded below. One proof: for a count vector \(k=(k_0,k_1,k_2,k_3)\) summing to \(N\), if any \(k_i\) is below half the smallest category mean the whole event is exponentially small by a binomial marginal tail; otherwise Stirling's bound on the multinomial mass is \(C N^{1/2}/\prod_i k_i^{1/2}\cdot\exp(-N D(k/N\Vert p_{\rm cat}))=O(N^{-3/2})\). The pair-sum map
\[
(x_1,x_2,x_3)\mapsto(x_1+x_2,x_1+x_3,x_2+x_3)
\]
is injective (determinant \(-2\)), so the same atom bound holds for the three gaps in (3) after any conditioned shifts. Hence for this cycle, conditionally, the contribution to the remaining expectation in (12) is at most
\[
C n^{-3/2}\sum_{a,b,c\ge0}e^{-(h/2)(a+b+c)}
=C n^{-3/2}(1-e^{-h/2})^{-3}
=O((\log n)^{-3/2}).
\]
Distinct selected cycles depend on disjoint unconditioned blocks, hence these conditional expectation bounds multiply. Thus the expectation factor in (12) is at most
\[
\exp\left(-\tfrac{\alpha}{2}s\log\log n+O(n)\right).
\tag{13}
\]
The loss of a fixed fraction of cycles is harmless; \(\alpha\) can be taken arbitrarily close to one, with constants depending on it.

## 5. Union bound and the macroscopic log-log obstruction

Write \(c=c_M(q)=2q\sqrt{2/3}\). From (10), (11), dropping the nonnegative quadratic error square in a lower bound,
\[
\begin{aligned}
\frac{v_s^2}{2q^2s(n+s)}
&\ge \frac{c^2 s n\log n}{2q^2(n+s)}
-\frac{cd s n\log\log n}{q^2(n+s)}
-o(n)-o(r\log n)\\
&=\frac23s\log n+\frac23\frac{s r}{n+s}\log n
-\frac{cd}{q^2}\frac{n}{n+s}s\log\log n
-o(n)-o(r\log n).
\end{aligned}
\tag{14}
\]
Here (9) absorbs the degree term and the \(O(s)\) centering/rounding errors, since \(a_n/(n+s)=O(\sqrt{\log n/n})\). The formula also holds when \(d\) is negative, using the same exact square inequality. The error terms are uniform in macroscopic \(s\). The positive complement margin in (14) is at least \((2/33)r\log n\) for \(s\ge n/10\), absorbing the \(o(r\log n)\).

The witness entropy at each size \(s\) is
\[
\log\frac{n!}{(n-s)!3^{s/3}(s/3)!}\le\tfrac23s\log n+O(n).
\]
For sizes \(s\le(1-\zeta)n\) with any fixed \(\zeta>0\), the complement margin in (14) is \(\Omega(n\log n)\), dominating the \(O(n\log\log n)\) subleading terms. For near-full sizes \(s>(1-\zeta)n\), the coefficient of the negative log-log term in (14) is at most \(cd/[q^2(2-\zeta)]\) when \(d\ge0\), or is nonpositive when \(d<0\). Because \(d<3c/8=q^2/c\) by a fixed margin, choose \(\alpha<1\) sufficiently close to one and then \(\zeta>0\) sufficiently small so that
\[
\frac{cd}{q^2(2-\zeta)}<\frac\alpha2
\]
with a fixed strict gap (in a convergent-density sequence this is chosen uniformly for all large \(n\)). Combining (12)–(14) and the entropy gives a vanishing union bound, with rate at least \(\Omega(n\log\log n)\) in the near-full regime. Sum over at most \(n\) support sizes and add the \(o(1)\) probability of the bad degree event. This proves Theorem A.

The new factor (13) is specifically three-dimensional. Keeping only the total cost of each cycle would supply at most one dimension and lose the decisive constant. The three pair constraints are necessary for arbitrary local balancing, not just for the majority target.

## 6. Exact critical and window formulas

By the triangle PPP theorem in the biased-density note, with \(u\) defined by \(n(1-\Phi(u))=1\), the center of the triangle bottleneck is
\[
A=2q(n-2)-\sqrt{(n-2)4q(1-3q)}
\left(u+\frac{\log(4q(1-3q)/(6q))}{3u}\right).
\]
Its scale is \(\Theta(\sqrt{n/\log n})\). The standard normal quantile expansion \(u=\sqrt{2\log n}-(\log\log n+\log(4\pi))/(2\sqrt{2\log n})+O((\log\log n)^2/(\log n)^{3/2})\) therefore gives
\[
\lceil T/2\rceil+J
=qn-c_T(q)a_n+\tfrac14 c_T(q)b_n
+O_{\mathbb P}(\sqrt{n/\log n}). \tag{15}
\]
The bounded internal correction \(J\) does not affect the displayed terms.

At \(q=3/13\), \(c_T=c_M=c\). The finite-template upper bound (15) is strictly below the macroscopic obstruction (1), because \(c/4<3c/8\); choose a fixed \(d\) strictly between them. The same intermediate support argument as in the biased-density proof excludes \(n^{0.49}\le s\le n/10\), since the candidate budget remains \(qn-(c_T+o(1))a_n\). All odd prime orders at least five are excluded by the uniform mean gap there. The small-support argument thus applies unchanged: every prime witness must consist of exactly the four lowest triangles, using the diverging gap between fourth and fifth bottleneck and \(n^{0.49}=o(\sqrt{n/\log n})\). The exact restricted-motif minimization gives \(\lceil T/2\rceil+J\) for every optimum. This proves Theorem B.

For the triangular-array version \(p_n\to p_0\), all preceding estimates are uniform near \(p_0\). The earlier triangle PPP proof also applies with \(p=p_n\): in the relative multinomial comparison the pattern probabilities for every fixed number of roots are uniformly bounded below, the covariance matrices have eigenvalues uniformly bounded above and below, the normal orthant asymptotic is dominated uniformly, and the good-triangle overlap margin \(w^2=\beta^2/\Lambda\) is bounded below. Thus the factorial moments, marked Bernoulli limits, positive spacings, and finite-template construction hold with the same centering and scale evaluated at \(p_n\), and limiting internal marks Bernoulli(\(p_0\)). The bounded-summand support exclusion and majority balancing estimates are likewise uniform on a compact interior interval. These observations justify (15) and all small/intermediate support arguments along the array, rather than assuming pointwise convergence implies uniformity.

At \(q_0=3/13\), write \(c_0=2\sqrt6/13\). A direct derivative gives
\[
(c_M-c_T)'(q_0)=\frac{13}{2\sqrt6}.
\]
Condition (2) implies, with a fixed positive margin,
\[
(c_M(q_n)-c_T(q_n))\,\frac{\log n}{\log\log n}
+\frac14c_T(q_n)<\frac38c_M(q_n)
\]
for all large \(n\). Indeed the critical allowed excess is \(c_0/8\) divided by the derivative, namely \(3/169\); the assertion also covers sequences with the scaled excess tending to \(-\infty\), by monotonicity of the difference in a neighborhood of \(q_0\). Rewriting (15) around \(qn-c_M(q_n)a_n\) shows that its coefficient of \(b_n\) is below the obstruction (1) by a fixed margin. Thus all macroscopic witnesses are excluded. The other exclusions and exact finite-template analysis carry through as above. This proves Theorem C.

## Remaining problem

For fixed \(q>3/13\), the sharp leading coefficient is macroscopic, but (1) only proves a one-sided log-log correction. Constructing near-full-support targets at matching log-log precision requires substantially sharper existence/control of the local constraints than the entropy coupling and pruning used at leading scale. In the shrinking critical band, the constant \(3/169\) is an exclusion-side bound, not a proved full transition location. Theorem B is exact at the critical density regardless of these open finer questions.

Independent review and novelty assessment pending; no verified-problem count change.
