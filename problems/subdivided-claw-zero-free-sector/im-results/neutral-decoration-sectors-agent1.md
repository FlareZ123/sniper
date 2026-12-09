# Robust sectors under neutral bounded decorations of the sharp positive classes

Agent 1, 2026-12-01. New proved companions, independent review pending. These results strengthen the [all shortest-arm-one positive theorem](all-shortest-arm-one-sector-agent1.md) and [subcubic symmetric-two-short-arms theorem](mixed-two-short-arms-sector-agent1.md), using their rounded-phase proof mechanisms rather than a separate classification of decorated graphs.

## Theorem

Let \(\mathcal W\) be a finite list of functions of the form
\[
 w(z)=z\frac{P(z)}{Q(z)}
\]
where \(P,Q\) are nonzero real polynomials with nonnegative coefficients and positive constant terms. Assume each \(w\) has at infinity
\[
 w(z)=c z^m(1+O(1/z)),\quad c>0,\quad m\in\mathbb Z,\quad m\le1,
 \qquad m=1\ \Longrightarrow\ c=1.                          \tag{1}
\]
Assign arbitrary functions \(w_v\in\mathcal W\) to the vertices of a core graph \(G\). For each fixed pair of relevant arm lengths the weighted independence polynomial
\[
 Z_G(\mathbf w(z))=\sum_{I\ {\rm independent}}\prod_{v\in I}w_v(z)
\]
has a common positive-axis zero-free sector in each of these two settings:

1. \(G\) has maximum degree at most four and excludes induced \(S_{1,j,k}\), \(2\le j\le k\).
2. \(G\) has maximum degree at most three and excludes induced \(S_{2,2,k}\), \(k\ge2\).

The angle depends on the finite list and the fixed arm lengths, not on the number of vertices or the assignment of the functions.

**Decoration consequence.** At each vertex \(v\) attach an arbitrary disjoint graph \(F_v\) of at most \(s\) vertices by edges from \(v\) to some subset \(A_v\subseteq V(F_v)\). There are no other decoration-to-core or inter-decoration edges. Suppose each decoration satisfies at least one of:
* \(\alpha(F_v-A_v)<\alpha(F_v)\);
* every maximum independent set of \(F_v\) avoids \(A_v\).

Then the resulting graph has a uniform univariate zero-free sector when its core satisfies either setting of the theorem. The decorated graph itself need not satisfy the core degree or exclusion hypotheses. In particular arbitrary bounded numbers of pendant leaves are allowed. The second condition permits attachments to vertices never used by a maximum independent set of the decoration.

The neutral condition in (1) is material: arbitrary unequal leading linear coefficients are not covered. The proof does not claim multivariate nonvanishing for independent choices of complex activities over an unbounded product sector.

## 1. General estimates used in both settings

For sufficiently small fixed \(|\theta|\), every \(w_v(re^{i\theta})\) is nonzero for \(r>0\), has argument of magnitude at most \(C|\theta|\) uniformly for \(r\) in bounded intervals, and is bounded in modulus on bounded intervals. These follow from the positive coefficients of \(P,Q\) and their positive constant terms. Uniformly at large \(r\), (1) gives
\[
 \log |w_v|=m\log r+\log c+O(1/r),\qquad
 \arg w_v=m\theta+O(|\theta|/r),\qquad |w_v|\le Cr.          \tag{2}
\]
The angular expansion follows by differentiating the analytic logarithm of the factor tending to one at infinity, whose argument vanishes for real \(r\).

Whenever we take a partition polynomial of a bounded induced vertex set, with weights from \(\mathcal W\), the resulting rational function lies in a fixed finite list. On a sufficiently small sector it is nonzero: every independent-set monomial has argument at most \(C'|\theta|\) at bounded \(r\), by the first estimate above, and at large \(r\) by (2). The number of factors per term is bounded. The positive real values on the ray ensure each such rational function has a positive leading coefficient and an integer degree at infinity. A deletion quotient \(Z_{F-D}/Z_F\) has degree at infinity at most zero, since it is in \((0,1]\) on the positive ray.

We use the rounded logarithmic phase gauge \(h=h_{\log r}\) of the linked proofs: odd, \(h(t+\log r)=h(t)+1\), slope \(1/2\) near integer multiples of \(\log r\), constant \(b+1/2\) on each \([b\log r+1,(b+1)\log r-1]\). For any finite recursive message
\[
 R_x=1+\sum_l W_l/R_l,
\]
write \(M_x=|R_x|\), \(a_l=|W_l|/M_l\), \(\psi_l=\arg W_l-\arg R_l\), \(a_0=1,\psi_0=0\). Under the provisional uniform small-angle induction of the original proofs, all term arguments lie in \([-\pi/12,\pi/12]\); hence \(\Re R_x\ge1\). The exact angular averaging probabilities are
\[
 q_l=\frac{a_l\operatorname{sinc}(\psi_l-\arg R_x)}
 {\sum_i a_i\operatorname{sinc}(\psi_i-\arg R_x)},\qquad
 \arg R_x=\sum_l q_l\psi_l,
\]
with \(q_0\ge1/(4M_x)\), \(a_l/(4M_x)\le q_l\le2a_l/M_x\), and \(q_l\le2a_lq_0\).

For effective weights \(W_l\) from a fixed finite list with \(W_l(z)=c_l z^{m_l}(1+O(1/z))\), define \(e_x=|\arg R_x-\theta h(\log M_x)|\),
\[
 d(t)=\operatorname{dist}(t,(\log r)\mathbb Z),\qquad
 D_l=\mathbf1_{\{c_l\ne1,\ d(\log M_l)\le K\}},\quad
 J_x=\sum_{l\ge1}q_l|h(\log a_l)-h(\log M_x)|.
\]
For a sufficiently large fixed \(K\), reflection and Lipschitz continuity of \(h\) give exactly as in the original bounded-fringe proof
\[
 e_x\le\sum_l q_l e_l+
    C|\theta|\left(q_0+r^{-1}+J_x+\sum_l q_lD_l\right).      \tag{3}
\]
We will use its two elementary plateau estimates
\[
 J_x+\sum_lq_lD_l\le C e^{-d(\log M_x)},                     \tag{4}
\]
and, for some sufficiently small fixed \(\gamma>0\), this source is at most \(Cq_0\) whenever \(M_x<\gamma r\). For completeness, if the log modulus is farther than a fixed constant from an integer boundary, terms within a constant-factor exponential distance of it lie on the same plateau and do not have the nonmonic boundary event. All other terms have \(a_l/M_x\le C\exp(-d(\log M_x))\). When the distance is bounded, all gauge values are bounded and the estimate follows. For \(M_x<\gamma r\), the only potentially contributing terms have bounded \(a_l\), so use \(q_l\le2a_lq_0\). These arguments are uniform since the number of summands and the exponents and coefficients are bounded.

Two additional general observations will simplify the proof.
* Any term with \(m_l\le1\) and \(D_l=1\) can be charged to the current or child stop: if \(M_l\le e^K\), use \(q_lD_l\le4e^K q_lq_0(l)\); otherwise the integer-boundary event implies \(M_l\ge e^{-K}r\) for large \(r\), whence \(a_l\le Ce^K\), and \(q_lD_l\le C q_0(x)\).
* If a largest nonconstant term has \(m_l\le1\) and \(M_x>2\), then \(M_x\le Cr\), \(M_l\le Cr/M_x\), and \(q_l\) is bounded below (the number of terms is bounded). Thus
\[
 e^{-d(\log M_x)}\le C(1/M_x+M_x/r)
                \le C'(q_0(x)+q_lq_0(l)).                 \tag{5}
\]
The first inequality holds on \(1\le M_x\le Cr\) directly by the definition of distance to the lattice. If \(M_x\le2\), the source in (4) is already paid by \(q_0\).

## 2. Maximum degree four and all shortest-arm-one exclusions

Use precisely the marked common-neighborhood states, bounded fringe \(F\), and new fringe \(F'\) of the [all shortest-arm-one theorem](all-shortest-arm-one-sector-agent1.md), Section 1. Those are combinatorial and independent of the activities. The ratio is now formed with weighted induced-subgraph partition functions, and its transition weight becomes
\[
 W_S=\left(\prod_{s\in S}w_s\right)
       \frac{Z_{F-N(S)}}{Z_F}
       \frac{Z_{F'\setminus T}}{Z_{F'}} .
\]
This is a finite rational list with degree at infinity at most \(|S|\), by Section 1 of the present note. The saturation constraint \(p+b'\le4\) and all boundary/fringe assertions are unchanged. At equality the two deletion factors disappear, so \(W_S=\prod_{s\in S} w_s\). In the saturated pair grouping with \(p=2, |B|=2, b'=2\), the identical child ratios combine into
\[
 W=w_a+w_b+w_aw_b.
\]
If both \(w_a,w_b\) have degree one at infinity, this has degree two and leading coefficient one. Otherwise its degree is at most one. More generally, any saturated ungrouped weight with degree \(|S|\) has leading coefficient one by (1).

We apply the complete probability-tree argument of the linked theorem, with the following explicit changes (these cover all its uses of monomial saturation).

* The bound for \(r^{-1}\) is unchanged because \(|W_S|\le Cr^{|S|}\), and a child of a size-three selection has preceding-set size three, so each of its children has boundary at most one. A boundary of size one has only a weight bounded by \(Cr\).
* At a node with \(p\ge2, |B|\le2\), any nonmonic term whose child has boundary at least two must be saturated and have degree at infinity at most one (for a pair this follows from the grouping statement above; for a singleton it is immediate). Its \(D_l\) contribution is paid by the first observation of Section 1. All other nonmonic terms with boundary at most one are paid by the original estimate \(e^{-d(\log M_l)}\le C(1/M_l+M_l/r)\le C'(\sigma_0(l)+\sigma_1(l))\), since that child has at most one term of modulus-weight \(Cr\). For \(J_x\), a singleton or other degree-at-most-one dominant term is paid by (5); a pair with child boundary at most one is paid exactly as before using (4) and the bounded log-modulus shift between parent and child. If the pair has child boundary two, it was grouped into the sole nonconstant term, where \(J_x\le Cq_0\) by Lipschitz continuity and \(|M_x-a_l|\le1\).
* At \(p=1\) the aggregate incoming singleton bound is unchanged, since its weight has modulus at most \(Cr\). Thus \(\sum Q(x)\mathbf1_{\{p=1,M_x\ge\gamma r\}}\le C\), and the other such states use the small-modulus estimate following (4).
* At \(p\ge2, |B|=3\), the parent has \(p=1\) and the incoming weight is a saturated product, not necessarily a pure monomial. It has \(\log|W|=m\log r+O(1)\). Hence for incoming term magnitude \(a=|W|/M_x\), \(d(\log M_x)=d(\log a)+O(1)\). This bounded shift only changes the constant in the original aggregate estimate. Explicitly if \(M_{\rm par}<\gamma r\), then \(a\le2M_{\rm par}<r\). For \(a<1\), multiply the bounded source by its transition probability and use \(q_l\le2a q_0({\rm par})\). For \(a\ge1\), (4) bounds the source by \(C(1/a+a/r)\), whose probability-weighted value is at most \(C'(q_0({\rm par})+M_{\rm par}/r)\). The latter term is summable using the parent's incoming singleton. If the parent has \(M_{\rm par}\ge\gamma r\), charge the parent event just handled.

All constants are uniform. The original conservation identity \(\sum_x Q(x)\sigma_t(x)\le1\) for fixed stop-distance \(t\), and the incoming singleton charge, bound the sum of the sources in (3) by an absolute-in-graph constant. Its finite-tree induction closes after choosing the angle small enough. At bounded \(r\) use the positive uniform stop probability and exact angular averaging, since all effective weights have bounded magnitude and argument \(O(|\theta|)\) (Section 1). The finite initial path unwinding uses products of the vertex weights instead of \(z^{|S|}\); they still have angle at most \(C|S||\theta|\). Ordinary induction over graph size finishes the weighted nonvanishing theorem in setting 1.

## 3. Subcubic S22k-free cores

Here use the [two-vertex selected-layer lemma and extra-boundary reset](subcubic-S222-full-sector-agent1.md) with the length-\(k\) backward path as in the mixed-arm extension. All these assertions remain purely combinatorial. The marked recursion has at most six terms, indexed by independent \(S\) of size one or two, with weight \(W_S=\prod_{v\in S}w_v\). By (1), every term of degree two at infinity has leading coefficient one. Consequently every event \(D_l=1\) has \(m_l\le1\); the first observation of Section 1 pays all these sources by \(C(\sigma_0+\sigma_1)\). Also \(r^{-1}\) is chargeable within one step exactly as before, since a dominant weight is at most \(Cr^2\).

We show \(J_x\) has a uniform stopping charge. At \(M_x\le2\) or a dominant term of degree at most one, use (4),(5). Otherwise follow largest terms for up to four transitions, until either \(M\le2\) or a largest weight of degree at most one is encountered. Every traversed dominant term has probability bounded below and its log magnitude differs from the parent's log modulus by a bounded amount. By (2) and the reflection symmetry of the distance \(d\), the distances to the exponent lattice at successive nodes differ by at most a fixed constant. Hence if a reset is encountered within four steps (including at the last node), (4),(5) pay the initial \(J_x\) by a constant times \(\sum_{t=0}^5 \sigma_t(x)\).

In the remaining case four consecutive dominant choices have degree two, hence are pairs of degree-one neutral vertex weights. The exact extra-boundary lemma forces the first three boundaries to be exactly the selected independent pairs. The original nested-corridor structural proof gives the following possibilities. At the first pair \(\{a,b\}\), either one vertex has no forward neighbor (a singleton terminal choice); or their next independent pair \(\{c,d\}\) has \(a\) adjacent only to \(c\), \(b\) adjacent to both \(c,d\). Both seeing the full pair would saturate two predecessors of both next vertices and prevent the third pair, as in the original argument.

If one vertex \(a\) has no future, then its singleton term has weight \(w_a\sim z\), because the chosen pair was of degree two. Thus \(q_{\{a\}}\ge cr/M_x\) and the child stops surely. In this case \(J_x\le C r/M_x\): for \(M_x\le Cr\) this is trivial by boundedness, for \(Cr<M_x<r^2/e\) all terms of magnitude at least \(er\) are on the same plateau whenever \(M_x\ge er\) (choose the fixed constant \(C\ge e\)); other terms have total probability \(O(r/M_x)\). If \(M_x\ge r^2/(2e)\), a dominant child has bounded modulus because the weight is \(O(r^2)\), and instead charge that constant stop. The overlapping cases cover the full range.

In the nested case, write \(y\) for the first pair child and \(u\) for the next pair child. The original rational identities, now with weighted partition functions, are
\[
 R_{xb}=R_y,\qquad R_{yd}=R_u,\qquad
 R_y/R_{xa}=1+w_d/R_u.
\]
They follow by partition at \(d\) in the residual graph with \(c\) deleted; the same residual sets and neighborhoods as in the original proof occur. Hence the total modulus \(B\) of the two singleton terms at \(x\) satisfies
\[
 B\le \frac{Cr}{M_y}+\frac{Cr^2}{M_y M_u}.
\]
The pair term \(A=|w_a w_b|/M_y\) satisfies \(A\asymp r^2/M_y\). The next pair term at \(y\) has modulus \(|w_cw_d|/M_u\asymp r^2/M_u\), so positivity of its real part in the small cone implies \(M_y\ge c r^2/M_u\). Consequently \(B\le C(A/r+1)\). This is the same pollution bound as the original proof, with a different constant. Since \(A\asymp M_x\) by dominance, the inequality \(|M_x-A|\le1+B\), gauge Lipschitz continuity, and \(q_l\le2a_l/M_x\) yield \(J_x\le C(q_0+r^{-1})\) (if \(A\) is bounded use \(q_0\); otherwise the log-modulus perturbation is \(O(1/A+1/r)\)). Thus every source in (3) is paid by a bounded-distance stopping charge.

Unrolling the finite probability tree gives a uniform phase bound, closes the small-angle induction, and proves marked nonvanishing. Bounded activities and the finitely many initial levels unwind as in Section 2. This proves setting 2.

## 4. Decorations

For the stated disjoint attachment construction the exact partition identity is
\[
 Z_{\rm decorated}(z)=
  \left(\prod_v Z_{F_v}(z)\right)
  Z_G\left(\left(z\,\frac{Z_{F_v-A_v}(z)}{Z_{F_v}(z)}\right)_{v\in V(G)}\right).
\]
Each prefactor is nonzero in a fixed sector because its degree is at most \(s\) and coefficients nonnegative. The finite list of possible ratios has degree at infinity at most one. If the deletion reduces independence number, that degree is at most zero. If all maximum independent sets avoid the deleted vertices, then both maximum degree and leading coefficient are identical in the two polynomials, giving degree one and leading coefficient one. Thus (1) holds, and the theorem applies.

The construction permits, for example, any number up to a fixed bound of leaves per core vertex, since deleting their set strictly decreases the decoration's independence number whenever nonempty. The result is a robust extension of the sharp positive sector classes, not an unrestricted claim for all bounded decorations or arbitrary complex multivariate activities.
