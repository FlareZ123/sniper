# Arbitrary fractional-root counts with pathwidth two, and exact caterpillar asymptotics

Agent 70, 2026-12-10. This is a refinement of [the subcubic spine theorem](subcubic-spine-root-counts-agent70.md), not a new original-problem count.

## Results

1. For each integer \(m\ge0\), there is a rooted tree poset with at most two children at every vertex, whose undirected cover graph has pathwidth at most two, and whose weak order polynomial has exactly \(m\) distinct simple roots in \((0,1)\), with nonzero linear coefficient of sign \((-1)^m\). Degree three remains sharp for positive counts. No sharpness assertion is made for pathwidth.
2. There is a simple two-parameter family of rooted caterpillars of height \(L\) and size \(L+7+d\). For each fixed \(d\), for all sufficiently large \(L\), the fractional-root count is one if \(d=0\), two if \(d\) is odd, and three if \(d>0\) is even. All these roots are simple. For any fixed finite set of distinct \(d\)'s their interior roots are mutually disjoint at a common sufficiently large \(L\).
3. For rooted binary trees, the minimum number of vertices for a fractional root is seven (finite exact census in the companion checker). This minimum is specifically for the at-most-two-children class, not all degree-three cover graphs.

The first result eliminates the height-synchronizing padding stage from the earlier proof: all input trees are now caterpillars with the same height directly. The second gives root-location asymptotics at two different vanishing scales as well as a nonzero limiting root.

## 1. The caterpillar family and polynomial expansions

Use the seven-vertex binary tree \(B_4\) and its polynomial \(p\) from §4 of the earlier proof:
\[
p(t)=\frac{t(t+1)(t+2)(t+3)(48t^3+125t^2+45t-8)}{5040}.
\]
It has a single simple positive root \(\rho\in(1/8,1/7)\), satisfies \(p'(\rho)>0,\ p(\rho-1)\ne0\), and direct substitution gives
\[
p(-4)=-6,\qquad p'(0)=p'(-1)=-1/105.
\tag{1}
\]
Its other relevant zeros are \(0,-1,-2,-3\).

For integers \(d\ge0,\ L\ge d+5\), take a spine \(x_1<\cdots<x_L\), attach \(B_4\) as one child subtree of \(x_1\), and attach a single leaf as an extra child at each of \(x_2,\ldots,x_{d+1}\). Call this tree \(C_{d,L}\). Its underlying graph is a caterpillar: take the backbone path through the seed's long branch, \(x_1\), and the main spine; all remaining vertices are leaves adjoining that path. Its height is \(L\), size \(L+7+d\), and every vertex has at most two children.

Write \(\Omega_{C_{d,L}}(t)=\binom{t+L-1}{L}R_{d,L}(t)\). The nested spine identity of the earlier proof gives
\[
R_{d,L}=T_L(pS_{d,L}),\quad
S_{d,L}=T_{L-1}\big(t T_{L-2}(t\cdots T_{L-d}t)\big),
\tag{2}
\]
where \(S_{0,L}=1\), and the expression contains exactly \(d\) multiplications by \(t\). Recall the Newton-diagonal operator \(T_\ell=(I+D/\ell)^{-1}\), where \(Df(t)=(t-1)(f(t)-f(t-1))\). On any fixed degree space, as \(L\to\infty\), for every fixed \(j\),
\[
T_{L-j}=I-L^{-1}D+O(L^{-2}).
\]
Here and throughout the polynomial remainder estimates are coefficientwise, hence hold uniformly with any fixed number of derivatives on compact real intervals. All constants may depend on fixed \(d\).

Expansion of (2) gives
\[
\begin{aligned}
S_{d,L}(t)&=t^d+L^{-1}F_d(t)+O(L^{-2}),\\
F_0&=0,\qquad F_j=tF_{j-1}-D(t^j),\\
R_{d,L}(t)&=p(t)t^d+L^{-1}G_d(t)+O(L^{-2}),\\
G_d&=p F_d-D(pt^d).
\end{aligned}
\tag{3}
\]
Indeed the recursion follows by induction from the operator expansion; all shifts \(j\) in the finitely many operators are fixed. For \(d\ge1\),
\[
F_d(0)=(-1)^{d+1},\qquad G_d(0)=0,\qquad
G_d'(0)=2(-1)^d/105.
\tag{4}
\]
The first follows immediately by evaluating its recursion at zero. For the last, \(q=pt^d\) has \(q(0)=q(-1)=q'(0)=0\), so \((Dq)'(0)=q'(-1)=(-1)^d p'(-1)\); insert (1).

## 2. Boundary value and small roots

The exact recurrence
\[
(L+t-1)R_{d,L}(t)-(t-1)R_{d,L}(t-1)=L p(t)S_{d,L}(t)
\]
iterated at \(t=0,-1,-2,-3\) yields
\[
R_{d,L}(0)=\frac{24R_{d,L}(-4)}{(L-1)(L-2)(L-3)(L-4)}
=144(-1)^{d+1}4^d L^{-4}(1+O(L^{-1})),
\tag{5}
\]
using (1) and (3). In particular the linear-coefficient sign of \(\Omega_{C_{d,L}}\) is \((-1)^{d+1}\), since the prefactor has derivative \(1/L\) at zero. For even \(L\) this equals \((-1)^{|C_{d,L}|}\).

Let \(q_d=pt^d\). For \(d\ge1\), choose a sufficiently small fixed \(\delta>0\), less than \(\rho\), so that on \([0,\delta]\)
\[
-c_2t^d\le q_d'(t)\le-c_1t^d,\qquad c_2\ge c_1>0,
\tag{6}
\]
which follows from \(q_d'(t)=(d+1)p'(0)t^d+O(t^{d+1})\). Shrink \(\delta\) so \(G_d'\) has the sign of (4) and is bounded away from zero there.

**Odd \(d\).** By (3), (4), (6), the derivative of \(R_{d,L}\) is strictly negative on \([0,\delta]\) for large \(L\); more precisely it is at most \(-c/L\) for some \(c>0\). Its value at zero is positive by (5), and its value at \(\delta\) is negative by convergence. There is exactly one small root, simple. Its location is
\[
\tau_{d,L}=7560\,4^d L^{-3}(1+o(1)).
\tag{7}
\]
Indeed monotonicity and the derivative bound give \(\tau_{d,L}=O(L^{-3})\). On this scale \(q_d'=O(L^{-3d})=o(L^{-1})\) and \(G_d'(t)=G_d'(0)+o(1)\). The mean-value theorem applied between zero and the root, using (4) and (5), gives (7).

**Positive even \(d\).** Now \(G_d'\) is positive near zero, and (5) is negative. By (3) and (6), \(R'_{d,L}>0\) on \([0,a L^{-1/d}]\) and \(R'_{d,L}<0\) on \([b L^{-1/d},\delta]\), for any sufficiently small fixed \(a>0\), sufficiently large fixed \(b\), and large \(L\). To control the interval between these two scales, define
\[
W_L(u)=L^{1+1/d}R_{d,L}(u L^{-1/d}).
\]
On every compact \(u\)-interval, \(W_L\to W\) in \(C^2\), where
\[
W(u)=-\frac{u^{d+1}}{105}+\frac{2u}{105}.
\tag{8}
\]
For the constant term use the exact bound (5); for the nonconstant terms use (3), Taylor expansion at zero, and (4). In particular the coefficientwise \(O(L^{-2})\) remainder after subtracting its constant term contributes \(O(L^{-1})\) on the scaled interval, with the same bounds after up to two \(u\)-derivatives. (Even the unsubtracted constant remainder is \(o(1)\) after scaling, since \(d\ge2\).)

On \([a,b]\), \(W''(u)=-d(d+1)u^{d-1}/105<0\), so for large \(L\) the scaled derivative is strictly decreasing there. Together with the derivative signs outside that interval, \(R_{d,L}\) has exactly one critical point on \([0,\delta]\), a strict maximum. Choose \(a\) also so \(W(a)>0\). Then \(R_{d,L}(a L^{-1/d})>0\), whereas its values at zero and \(\delta\) are negative. There are exactly two simple small roots. The first is (7), with the same proof: its value becomes positive already at a sufficiently large constant multiple of \(L^{-3}\) by (3)–(5) and the uniform derivative asymptotic on that scale. The second is
\[
\eta_{d,L}=2^{1/d}L^{-1/d}(1+o(1)),
\tag{9}
\]
by (8) and the unique nonzero positive simple zero of \(W\).

For \(d=0\), the single-branch case of the previous spine stability lemma excludes small roots and gives the negative sign at zero.

## 3. The root near the seed and separation

Outside the small interval \([0,\delta]\), the limiting quotient \(pt^d\) has exactly one simple root in \([\delta,1]\), namely \(\rho\). Uniform \(C^1\) convergence gives exactly one simple root \(\rho_{d,L}\) near \(\rho\), and no other roots there, since \(p(1)=1\) and the complement of a small isolating neighborhood is compact and root-free. The chain prefactor is positive on \((0,1)\). This proves the claimed total counts.

The first-order displacement follows from (3) and the simple-root condition:
\[
\rho_{d,L}=\rho-
\frac{(\rho-1)p(\rho-1)}{p'(\rho)}
\left(\frac{\rho-1}{\rho}\right)^d L^{-1}
+O(L^{-2}).
\tag{10}
\]
Indeed \(G_d(\rho)=(\rho-1)^{d+1}p(\rho-1)\); the derivative of \(pt^d\) at \(\rho\) is \(p'(\rho)\rho^d\). The implicit simple-root expansion, or Taylor's theorem and (3), yields (10).

For any fixed finite set of distinct \(d\)'s, the leading displacement constants in (10) are all distinct, since \(p(\rho-1)\ne0\) and \(|(\rho-1)/\rho|>1\). The constants \(7560\,4^d\) in (7) are likewise distinct; the exponents \(1/d\) in (9) are different for distinct positive even \(d\)'s. Roots of different scales cannot coincide for large \(L\). Thus every root in the finite family is mutually disjoint for all sufficiently large common \(L\), which may be chosen even. This establishes Result 2.

## 4. Pathwidth at most two

For \(m>0\), write \(m=2b+e\) with \(e\in\{0,1\}\). Choose the \(b\) caterpillars with distinct odd parameters \(d=1,3,\ldots,2b-1\), and, if \(e=1\), also the caterpillar with \(d=0\). Use a common sufficiently large even \(L\) so that they have the stated root counts, simple and mutually disjoint roots, and linear signs equal to their size parities. They all have the same even height \(L\). Apply the nested-spine stability lemma of the earlier proof, attaching each caterpillar root at a separate vertex of a further sufficiently long even spine. This gives exactly \(m\) simple roots, with sign \((-1)^e=(-1)^m\), and binary branching. A chain works for \(m=0\).

For clarity, pathwidth of a graph is the least possible largest bag size minus one in a path decomposition: each edge belongs to a bag and the bags containing any vertex form a nonempty interval. Each caterpillar admits a width-one decomposition by traversing its backbone in order, inserting its pendant-edge bags at each backbone vertex. For the final tree, traverse the new spine, inserting at attachment vertex \(x_i\) the decomposition of its caterpillar branch with \(x_i\) added to every bag. The attachment edge is covered because the branch root occurs in a bag. Use spine-edge bags between these subsequences. The vertex-interval property is preserved: \(x_i\) occurs throughout its inserted sequence, and the branch vertices occur only in that sequence. Every bag has size at most three. Hence pathwidth is at most two. This proves Result 1.

## 5. Exact diagnostics and a small extremal observation

The companion checker \`../sims/caterpillar_roots70.py\` imports the exact rational spine diagnostics and:
- checks (1), the first-order coefficient identities (4), and exact identity (5) before asymptotics;
- isolates all 21 simple roots for \(0\le d\le8\) at common height \(10^{12}\), certifies all isolating intervals disjoint, and checks tiny-root leading constants within a one-percent rational bound;
- checks 210 literal weak-map evaluations on small caterpillars independently of the quotient transform;
- exhausts all unlabelled rooted binary trees through size seven. The counts by size are \(1,1,2,3,6,11,23\), and the numbers having a fractional root are \(0,0,0,0,0,0,6\). Exhaustion uses the disjoint recursive cases of a leaf, one child, or an unordered pair of smaller trees, ordered by size and then tuple order for equal sizes; weak-map interpolation and exact Bernstein-Descartes isolation certify every count. Thus seven is minimal in the binary-child class.

The asymptotic proofs, not a finite test, establish the all-\(m\) and all-fixed-\(d\) claims. This is an author proof and independently reviewable companion; external novelty assessment and independent review remain pending. The earlier theorem's degree-three sharpness is unchanged, and the original §8.6 record is not incremented. Whether arbitrary counts occur already on caterpillars (pathwidth one) remains open in this work.
