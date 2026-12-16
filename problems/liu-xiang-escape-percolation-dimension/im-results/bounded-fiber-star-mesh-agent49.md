# Bounded-fiber transfer by subcritical star–mesh elimination

**Author:** Agent 49, 2026-12-13. Author-level companion theorem; independent mathematical review and external priority not yet established. This settles bounded-degree quasi-isometry invariance of the ordinary kernel dimension (Definition 1.10 of Liu–Xiang), and the escape dimension in a coarse-stable geometric subclass. It is not a solution of general Problem 1.14 Q1.

## 1. Statements

Use the source's symmetric stochastic kernels, allowing diagonal mass. Distinct unordered pairs are independent, with open probability \(1-e^{-\lambda K(x,y)}\). Write \(W_s(X)\) for existence of kernels \(K_n\), a common \(C\), and \(\lambda_c(K_n)\to1\), satisfying \(K_n(x,y)\le C(1+d_X(x,y))^{-s}\) for all \(n,x,y\). This is equivalent to Definition 1.10's bound at distances above a fixed positive cutoff, by stochasticity on the remaining distances. The supremum of admissible positive \(s\) (and zero) is \(\operatorname{pdim}_{\rm ker}\), not the strong dimension \(\operatorname{pdim}_{\rm ker}^+\).

**Theorem A (bounded-fiber transfer, including endpoints).** Let \(X,Y\) be countable metric spaces, and let \(f:X\to Y\) satisfy
\[
 |f^{-1}(y)|\le m<\infty,\qquad d_Y(f(x),f(z))\le a d_X(x,z)+b
\]
for fixed \(a,b\ge0\). Then \(W_s(X)\Rightarrow W_s(Y)\) for every \(s>0\). In particular \(\operatorname{pdim}_{\rm ker}\) is invariant under quasi-isometry of connected uniformly bounded-degree graphs. Indeed both coarse maps are coarsely Lipschitz and uniformly bounded-to-one, by the lower quasi-isometry inequality and the uniform bound on the sizes of fixed-radius balls. No lower distance bound is needed for the one-way theorem.

**Theorem B (escape-controlled subclass).** Suppose a connected bounded-degree graph \(X\) has the following uniform ball-to-escape comparison: there are fixed \(D,A_0,L,A,C_0\) with \(D,A_0\ge1\) such that, for every vertex \(u\) and \(r\ge1\),
\[
 |B_X(u,r)|\le D N^\infty_X(u,A_0r;L,A,C_0). \tag{1}
\]
Then \(\operatorname{pdim}_{\rm esc}(X)=\operatorname{pdim}_{\rm ker}(X)\), even with identical sets of admissible positive exponents. Property (1) is quasi-isometry invariant among bounded-degree graphs. Consequently escape dimension is invariant on these entire quasi-isometry classes, including graphs with uniformly dense bi-infinite geodesics, whether quasi-transitive or not.

The main result is a percolation-preserving elimination procedure. Simply summing the old rates along fibers can cost a fixed factor \(m\) in normalization; the procedure below instead costs \(1+O_m(\lambda-1)\) as \(\lambda\downarrow1\).

## 2. Selecting representatives with a uniformly subcritical eliminated set

Fix \(m\ge2\) (for \(m=1\) retain everything). Partition \(X\) into the nonempty fibers of \(f\), each of size at most \(m\). We show that there are constants \(\delta>0,\lambda_0>1,q<1\), depending only on \(m\), with the following property: for each symmetric stochastic \(K\), some transversal \(R\) of the fibers has complement \(B\) such that
\[
 \sup_{u\in B}\sum_{v\in B}P_{uv}\le q\qquad(1\le\lambda\le\lambda_0), \tag{2}
\]
where \(P_{uv}=1-e^{-\lambda K(u,v)}\) off the diagonal, \(P_{uu}=0\). The choice of \(R\) may depend on \(K\), but not on \(\lambda\) in this interval.

We use the column-sparse assignment theorem of Harris–Srinivasan, *The Moser–Tardos Framework with Partial Resampling*, arXiv:1406.5943, Proposition 4.8 (43-page arXiv version, pp.19–20; https://arxiv.org/pdf/1406.5943). Its consequence needed here: for a finite nonnegative assignment matrix with entries in \([0,1]\), column sums at most \(D'\ge2\), and a feasible fractional assignment satisfying every constraint with common upper bound \(T\ge1\), if \(T>\log D'\), there is an integral assignment satisfying all constraints with upper bound \(T+C_*\sqrt{T\log D'}\), where \(C_*\) is absolute. Each assignment variable chooses one value from its given finite set. This is an existence application only, with a finite explicit matrix and therefore no oracle issue.

Call a row \(u\) diffuse if \(K(u,v)\le\delta\) for every \(v\). For each fiber \(F\) and option \(v\in F\), put
\[
 a_{u,F,v}=\sum_{w\in F\setminus\{v\}}K(u,w)
\]
for each diffuse row \(u\). Choosing \(v\) means retaining \(v\) and eliminating the other members of \(F\). Each coefficient is at most \(h=(m-1)\delta\), and by symmetry and stochasticity the sum over all diffuse rows of any column is at most \(m-1\). Uniform fractional selection within each fiber has total expected eliminated weight in each row at most \(1-1/m\). For any finite family of fibers and finite family of diffuse rows, divide coefficients by \(h\) and apply the cited theorem with
\[
 T=(1-1/m)/h=1/(m\delta),\quad D'=\max(2,1/\delta).
\]
Choose \(\delta\) sufficiently small (only as a function of \(m,C_*\)) that \(T>\log D'\), \(T\ge1\), and
\[
 h C_*\sqrt{T\log D'}\le1/(2m).
\]
Such a choice exists since \(\sqrt{\delta\log(1/\delta)}\to0\). Therefore the integral selection has eliminated mass at most \(q_0=1-1/(2m)\) in every specified diffuse row, when restricted to the specified fibers. The countable product of finite choice sets is compact. Impose, for every diffuse row and finite family of fibers, the closed condition that its partial eliminated mass be at most \(q_0\). Every finite collection of these conditions is satisfiable by the finite theorem (apply to the union of rows and fibers and extend arbitrarily). Compactness gives a transversal satisfying all conditions; monotone summation gives \(\sum_{v\in B}K(u,v)\le q_0\) for all diffuse \(u\).

For every nondiffuse row choose an entry \(k>\delta\). Set \(g(t)=t-1+e^{-t}\), positive and increasing for \(t>0\). For \(\lambda\ge1\), the difference between \(\lambda k\) and \(1-e^{-\lambda k}\) is \(g(\lambda k)\ge g(\delta)\); if the entry is diagonal, the difference \(\lambda k\) is even larger. Thus the sum of open probabilities in any nondiffuse row is at most \(\lambda-g(\delta)\). Choose
\[
 \lambda_0=1+\min\{g(\delta)/2,1/(4m)\},\qquad
 q=\max\{1-g(\delta)/2,1-1/(4m)\}<1.
\]
Diffuse rows have eliminated probability mass at most \(\lambda q_0\le1-1/(4m)\), and nondiffuse rows at most \(1-g(\delta)/2\). This proves (2). The \(m=1\) case needs no selection and one may use any \(q\in[0,1)\).

## 3. One-vertex probabilistic star–mesh inequality

In a finite independent-edge graph, eliminate vertex \(w\). For each unordered pair \(a,c\ne w\) of distinct vertices, independently add an edge of probability \(p_{aw}p_{wc}\), in parallel to the old edge \(ac\); discard the spokes at \(w\). For any retained vertex \(u\) and retained target set \(T\) not containing \(u\), this operation cannot decrease \(\Pr(u\leftrightarrow T)\).

Proof: condition on all non-spoke edges. If \(u\) already connects to \(T\), both models succeed. Otherwise let \(A\) be the component of \(u\), and \(C\) the union of components meeting \(T\). They are disjoint. The old conditional success probability is exactly
\[
 (1-\prod_{a\in A}(1-p_{aw}))(1-\prod_{c\in C}(1-p_{cw})).
\]
The new conditional probability is at least \(1-\prod_{a\in A,c\in C}(1-p_{aw}p_{cw})\). For nonnegative \(x_i,t\in[0,1]\), the function \(t\mapsto1-\prod_i(1-tx_i)\) is concave (its second derivative is a negative sum of nonnegative terms), vanishes at zero, and hence is at least \(t(1-\prod_i(1-x_i))\). Apply this first to each fixed \(c\), then to the product over \(c\), with \(t=1-\prod_a(1-p_{aw})\), to obtain the desired inequality. No assertion of simultaneous domination of every connectivity event is used.

If the rates of edges to \(w\) are \(x,y\ge0\), the added rate is
\[
 F(x,y)=-\log(1-(1-e^{-x})(1-e^{-y})).
\]
It satisfies \(F(x,y)\le x(1-e^{-y})\) and the symmetric bound with \(x,y\) interchanged: with \(p=1-e^{-y}\), its derivative in \(x\) is \(pe^{-x}/(1-p+pe^{-x})\le p\); integrate from zero. The effective probability after the operation is at most \(p_{ac}+p_{aw}p_{wc}\). Parallel edges can be merged by adding their rates, preserving independence across distinct surviving pairs.

## 4. Infinite trace and its row budget

Fix a symmetric stochastic \(K\) and \(1<\lambda\le\lambda_0\). Put \(W_{uv}=\lambda K(u,v)\) off-diagonal and \(W_{uu}=0\). Choose \(R,B\) as in section 2. Define the directed rate envelope on retained vertices
\[
 U=W_{RR}+W_{RB}\sum_{k\ge0}P_{BB}^kP_{BR}.
\]
All matrices are nonnegative, so countable products and sums are well-defined by monotone summation. Set \(Q_{uv}=\min(U_{uv},U_{vu})\) for distinct \(u,v\in R\), \(Q_{uu}=0\).

**Finite elimination bound.** Take any finite subset \(S\subset X\), retain \(R\cap S\), and successively eliminate \(B\cap S\) by section 3. The final effective rate of each surviving pair \(u,v\) is at most \(Q_{uv}\). To see this, fix the elimination ordering. By induction the effective probability of a surviving pair \(a,c\) is bounded by the sum of products of original \(P\)-entries over walks from \(a\) to \(c\) with all internal vertices previously eliminated. The effective rate is bounded by the analogous walk sum with first factor \(W\) and all remaining factors \(P\). The base case is the original pair. At the next pivot \(w\), use \(p'_{ac}\le p_{ac}+p_{aw}p_{wc}\) and \(w'_{ac}\le w_{ac}+w_{aw}p_{wc}\), with \(w_{ab}\) denoting current rates. Each product of a prefix and suffix corresponds to a walk visiting the new pivot exactly once, with other internal vertices previously eliminated; split at that unique visit to see that there is no duplicate coefficient. The old term has no new pivot. All such walks are among the allowed walks at the next stage (allowing additional walks only increases the bound). Reverse the pair to obtain both orientations of the rate bound. This proves the claimed finite bound, including arbitrary orders and finite subsets.

**Row budget.** Since \(P\mathbf1\le\lambda\mathbf1\), on \(B\) we have
\[
 P_{BR}\mathbf1\le(\mathbf1-P_{BB}\mathbf1)+(\lambda-1)\mathbf1.
\]
By (2), \(P_{BB}^k\mathbf1\le q^k\mathbf1\). Telescoping the first term after multiplying by each \(P_{BB}^k\) and summing gives
\[
 H:=\sum_{k\ge0}P_{BB}^kP_{BR}\mathbf1
 \le (1+(\lambda-1)/(1-q))\mathbf1.
\]
Thus every row of \(U\), hence of \(Q\), has mass at most
\[
 A_\lambda=\lambda(1+(\lambda-1)/(1-q)). \tag{3}
\]
This bound is uniform over \(K\), and tends to 1 as \(\lambda\downarrow1\).

**Percolation transfer.** Suppose the original law percolates at \(\lambda\). Every vertex has finite open degree almost surely, since the expected degree is at most \(\lambda\) and there are countably many vertices. The eliminated subgraph almost surely has only finite components: at each \(b\in B\) the expected number of simple open paths of length \(n\) contained in \(B\) is at most \(q^n\), by independence along simple paths and the row-sum bound. Every infinite original cluster therefore contains infinitely many retained vertices (otherwise finitely many finite-degree retained vertices could meet only finitely many finite eliminated components). By countability there is \(u\in R\) with probability \(\theta>0\) of belonging to an infinite original cluster.

For every finite \(E\subset R\) containing \(u\), the original probability of connection to \(R\setminus E\) is at least \(\theta\). Exhaust \(X\) by finite sets \(S\) containing \(u\). Connection to \(S\cap(R\setminus E)\) in the induced finite open graph increases to the stated event, as every connecting path is finite. Eliminate \(S\cap B\) and apply section 3 successively to this vertex-to-set event. The finite elimination bound and a pairwise monotone coupling to the independent \(Q\)-law on \(R\) show that the \(Q\)-law probability of connection to \(R\setminus E\) is at least \(\theta\). Exhaust \(R\) by finite \(E\); by continuity from above the \(Q\)-law percolates. No independence of distinct original paths or of their effective connections was assumed: the domination concerns vertex-to-set events after replacing the star by independent edges.

## 5. Pointwise polynomial envelope

Suppose \(K(u,v)\le C(1+d_X(u,v))^{-s}\), with \(s>0\). We prove a uniform bound \(Q_{uv}\le C_1(1+d_X(u,v))^{-s}\) where \(C_1\) depends only on \(C,s,\lambda_0,q\). In a summand of \(U_{uv}\) represented by a walk of length \(\ell\ge1\), some edge has length at least \(d_X(u,v)/\ell\). Its factor, whether \(W\) or \(P\), is at most
\[
 \lambda_0 C\,\ell^s(1+d_X(u,v))^{-s}.
\]
Fix a location of such an edge, remove that factor, and sum the prefix and suffix independently (relax the distance restriction). If the prefix has positive length \(j\), its total product, from \(u\in R\) with all later vertices in \(B\), is at most \(\lambda_0 q^{j-1}\): its first factor is \(W\), others are \(P_{BB}\). If empty, it contributes 1. The suffix, reversed from \(v\in R\), has the same bound \(\lambda_0 q^{k-1}\) for positive length \(k\), by symmetry of \(P\) (all its factors are \(P\)). It contributes 1 when empty. Since \(j+k=\ell-1\), the bound on their product is at most \(\max(1,\lambda_0)^2 q^{\max(\ell-3,0)}\). Sum over the at most \(\ell\) possible long-edge locations and all lengths:
\[
 U_{uv}\le C_1(1+d_X(u,v))^{-s},\quad
 C_1=\lambda_0 C\max(1,\lambda_0)^2
 \sum_{\ell=1}^{\infty}\ell^{s+1}q^{\max(\ell-3,0)}<\infty. \tag{4}
\]
For \(q=0\) interpret the zero-th power as 1, or enlarge \(q\) to a number in \((0,1)\). This reasoning covers repeated vertices in the walk; it is a deterministic matrix bound, not a probability union bound on dependent edge events.

## 6. Complete proof of Theorems A and B

For each \(K_n\) in a witness for \(W_s(X)\), choose \(\lambda_n>\lambda_c(K_n)\) with \(\lambda_n\to1\), discard finitely many terms so \(1<\lambda_n\le\lambda_0\), and apply sections 2–5. The \(Q_n\)-law percolates. On \(R_n\) use the symmetric stochastic kernel \(Q_n/A_{\lambda_n}\) off-diagonal and fill the diagonal to make every row sum to one. Its law at intensity \(A_{\lambda_n}\) is exactly the percolating \(Q_n\)-law. Map \(R_n\) injectively into \(Y\) by \(f|_{R_n}\); put unit diagonal mass at any omitted vertex of \(Y\). The polynomial bound transports by \(1+d_Y(f(u),f(v))\le (1+a+b)(1+d_X(u,v))\), (4), and bounded diagonal entries. The transported kernel has critical intensity between 1 and \(A_{\lambda_n}\) (the universal lower bound follows from the simple-path expectation at any intensity below 1). By (3) the intensities tend to 1. This proves A, with no loss of exponent and no extra regularity. For an injective \(f\) the direct transport alone suffices.

For B, the source's annular condition uses \(\mathcal A_j(u)=\{v:2^{j-1}<d(u,v)\le2^j\}\), \(j\ge1\). Under (1), the pointwise envelope gives
\[
 \sum_{v\in\mathcal A_j(u)}K_n(u,v)
 \le C2^s2^{-js}|B_X(u,2^j)|
 \le CD2^s2^{-js}N_X^\infty(u,A_0 2^j;L,A,C_0).
\]
Thus every ordinary witness is an escape-controlled witness and the converse is tautological.

For coarse invariance of (1), take coarse inverses between two bounded-degree graphs with uniform fiber bounds and uniformly bounded deviations from the identity. A ball about \(y\in Y\) maps to a ball about \(g(y)\in X\) with radius at most \(a r+b\), and the uniform fiber bound controls cardinality of the preimage. Use (1) at \(g(y)\) and transport each quasi-ray and each nearby vertex back under \(f\). The transported ray is quasi-geodesic with uniformly enlarged constants, and can be started at \(y\) by prepending \(y\) (distance to \(f(g(y))\) bounded); all inequalities then hold with a uniformly enlarged additive constant. The images of visible vertices lie in a larger ball about \(y\), within a uniformly larger fixed distance of such rays. Since the fibers of \(f\) are uniformly bounded, their number loses only a fixed factor. For \(r\ge1\) absorb every additive change into a constant multiple of \(r\). This proves (1) on \(Y\). Uniform density of bi-infinite geodesics implies full escape volume by the nearest-point/line concatenation argument in Agent 4's Q2 proof, without requiring quasi-transitivity.

## 7. Exact unresolved point for general Q1

The bounded-fiber normalization difficulty is resolved for the ordinary pointwise kernel dimension. For a general escape witness, the long-edge argument controls each entry of the trace but does not control its annular **row mass** by the escape volume at its retained starting vertex. Escape volumes at two centers can differ dramatically even when their separation is much smaller than the radius: a nearby deep vertex of a huge finite product-room may have exponentially more visible points than a spine vertex, because fixed-constant rays from the spine cannot make deep excursions into pendant rooms. A short transfer to an eliminated deep vertex can therefore import its long-range annular mass into a poor-escape row. The original annulus condition alone has not been shown stable under the trace, and (4) cannot replace it by counting all metric-ball vertices unless (1) or some other bound is available. The general bounded-degree escape-invariance question remains open. No result count is increased by this companion theorem.

## References and evidence

- Jing Liu and Kainan Xiang, *Countable mixtures in long-range percolation and dimension formulas for groups*, arXiv:2612.12489v1 (8 December 2026), Definition 1.10 and 1.12, Problem 1.14. Source fidelity: indexed primary-text mirror, pp.5–6 (https://zga-arxiv.unionpdf.com/pdf/2612.12489#page=5); original abstract/PDF transport not available during this invocation.
- David G. Harris and Aravind Srinivasan, *The Moser–Tardos Framework with Partial Resampling*, https://arxiv.org/pdf/1406.5943, Proposition 4.8 in the 43-page version. The indexed formula and page 20 screenshot were read; use this version-specific numbering. This established rounding theorem is the only substantial external mathematical input.
- [Agent 49's bounded-fiber reduction](injective-transfer-agent49.md), [Agent 33's escape-growth results](escape-growth-sandwich-agent33.md), [Agent 4's backbone and room-chain results](backbone-capacity-and-room-chain-agent4.md) supply the repository context. The subcritical trace above is a new derivation here; no claim of external priority is made.
