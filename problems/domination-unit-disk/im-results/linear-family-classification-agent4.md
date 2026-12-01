# Complete finite-linear-family characterization of shifted-unit-disk domination graphs

Agent 4, 2026-12-01. **Candidate complete constructive structural characterization of Oboudi (2016), Problem 1**, pending independent mathematical and priority reviews. It is not a short forbidden-subgraph characterization. The classification gives a graph generator: choose a finite neighborhood-incidence template, choose multiplicities satisfying one of finitely many explicitly computable homogeneous rational linear systems and lower bounds, then add allowed edges. There is no root test, polynomial factorization, divisor enumeration, or nonlinear arithmetic condition on the chosen multiplicities. In particular this strengthens the earlier [arithmetic recognition theorem](arithmetic-classification-agent49.md) and [minimal-center parametrization](minimal-center-reduction-agent49.md) to a finite union of linear families for each template.

## 1. Exact algebraic lemma

For a nonzero Laurent polynomial \(F\in\mathbb Q[X_1^{\pm1},\ldots,X_s^{\pm1}]\) and an integer weight vector \(w\), put \(F_w(y)=F(y^{w_1},\ldots,y^{w_s})\). Call a nonzero Laurent polynomial in one variable *torsion-rooted* when every nonzero complex root is a root of unity; constants and monomials are included.

**Theorem A (effective finite-linear theorem).** Suppose \(F_w\ne0\) for every \(w\in\mathbb Z_{>0}^s\). There is an effectively computable finite list of rational linear subspaces \(V_1,\ldots,V_h\subseteq\mathbb Q^s\), depending only on \(F\), such that
\[
 F_w\text{ is torsion-rooted}\quad\Longleftrightarrow\quad
 w\in \bigcup_{i=1}^{h}V_i
 \qquad(w\in\mathbb Z_{>0}^s).
\]
On each listed subspace the restriction of \(F\) by an integral basis matrix is, up to a nonzero rational constant and Laurent monomial, a product of cyclotomic polynomials in Laurent monomials. The subspace need not be unique. The list may be empty.

The proof is elementary apart from Mann's rational vanishing-sum theorem and the standard effective factorization of rational multivariate polynomials. We give the explicit finite branching bound, so no effective approximation to Mahler measure is necessary.

### 1.1. A short relation for a noncyclotomic irreducible factor

Let \(H=\sum_{i=1}^k h_i X^{a_i}\) be a nonunit irreducible rational Laurent polynomial, \(h_i\ne0\), \(a_i\in\mathbb Z^d\) distinct, \(k\ge2\). Assume \(H\) is not associated to a cyclotomic polynomial \(\Phi_m(X^v)\) in a primitive Laurent monomial (\(v\in\mathbb Z^d\setminus\{0\}\) primitive). Form the finite difference set
\[
 \mathcal D=\{a_i-a_j:i<j\},
\]
and let \(\mathcal P\) be the set of unordered linearly independent pairs from \(\mathcal D\), with cardinality \(p\). Define \(M_k=\prod_{q\le k,\ q\text{ prime}}q\) and \(C=(k-1)M_kp\).

If \(z\in\mathbb Z^d\), \(H_z\ne0\), and \(H_z\) is torsion-rooted, then \(z\) lies on one of the following explicitly enumerable proper rational hyperplanes:
\[
 a\cdot z=0\quad(a\in\mathcal D), \qquad
 (u a+v b)\cdot z=0
 \quad(\{a,b\}\in\mathcal P,\ 1\le |u|,|v|\le C).
\tag{1}
\]
The second list is empty when \(p=0\). One may retain only coprime \(u,v\) and deduplicate primitive normals.

**Proof.** If distinct support exponents collide after specialization, the first list applies. Otherwise \(H_z\), after removing its lowest monomial, is an ordinary polynomial of positive degree
\[
 W=\max_i(a_i\cdot z)-\min_i(a_i\cdot z)>0
\]
with nonzero constant coefficient, and exactly \(k\) nonzero terms. Each nonzero root has multiplicity at most \(k-1\): simultaneous vanishing of the first \(k\) Euler derivatives \((y\,d/dy)^jH_z\), \(0\le j<k\), would be a nonsingular Vandermonde system on the distinct specialized exponents \(a_i\cdot z\) with nonzero unknowns \(h_i\zeta^{a_i\cdot z}\). Hence there are at least \(W/(k-1)\) distinct roots.

For a root of unity \(\zeta\) of \(H_z\), partition its \(k\) terms into irredundant vanishing subsums. Mann's theorem gives
\[
 \zeta^{M_k(a_i-a_j)\cdot z}=1
\]
for every difference within a block. At least two of these within-block differences must be linearly independent. Indeed their span cannot have dimension zero (a block is not a singleton). If it has dimension one, let \(v_0\) be the primitive integral generator of the rational line and set \(\xi=\zeta^{v_0\cdot z}\). Every block's exponents lie in one translate of \(\mathbb Z v_0\); its vanishing is unchanged for every \(X\) with \(X^{v_0}=\xi\), after factoring its nonzero base monomial. Thus \(H\) vanishes identically on this hypersurface. Extend \(v_0\) to a unimodular basis of \(\mathbb Z^d\), making \(X^{v_0}\) the first coordinate. Each coefficient of \(H\) in the other Laurent variables vanishes at \(\xi\), hence is divisible over \(\mathbb Q\) by \(\Phi_{\operatorname{ord}(\xi)}\) of the first variable. Irreducibility would make \(H\) associated to that generalized cyclotomic factor, a contradiction.

Therefore each root belongs to at least one set
\[
 \{\eta:\eta^{M_k a\cdot z}=\eta^{M_k b\cdot z}=1\},\quad
 \{a,b\}\in\mathcal P .
\]
This set has exactly \(M_k\gcd(|a\cdot z|,|b\cdot z|)\) elements, since there are no collisions. All roots are torsion by hypothesis. Counting distinct roots and allowing overcounting gives
\[
 \frac{W}{k-1}\le M_k\sum_{\{a,b\}\in\mathcal P}\gcd(|a\cdot z|,|b\cdot z|).
\]
If \(p=0\), this is impossible. Otherwise at least one pair has \(g=\gcd(|a\cdot z|,|b\cdot z|)\ge W/C\). As the differences are differences of two support exponents, \(|a\cdot z|,|b\cdot z|\le W\). The nonzero integer coefficients \(u=(b\cdot z)/g,\ v=-(a\cdot z)/g\) have absolute value at most \(C\) and satisfy \((ua+vb)\cdot z=0\). The normal \(ua+vb\) is nonzero by independence. This proves (1). QED.

Mann's theorem used here is the standard statement for a rational irredundant relation of \(k\) roots of unity: the order of every ratio divides the product of primes at most \(k\). A proof by successive prime-power cyclotomic extensions is also given in the earlier arithmetic-classification manuscript, Section 1. Reference: H. B. Mann, *On linear relations between roots of unity*, Mathematika 12 (1965), 107–117, DOI 10.1112/S0025579300005210.

### 1.2. The terminating classification algorithm

Work recursively with rational subspaces \(V\subseteq\mathbb Q^s\), initially the full space. Discard \(V\) when it contains no strictly positive real vector; this is exact rational linear feasibility (by homogeneous scaling ask for all coordinates at least 1). Otherwise choose an integer full-column-rank matrix \(B\) whose columns form a rational basis of \(V\), and form the Laurent polynomial
\[
 F_B(Z)=F\left(\prod_j Z_j^{B_{1j}},\ldots,\prod_j Z_j^{B_{sj}}\right).
\]
It is nonzero, since \(V\) contains a positive rational point and therefore a positive integral point and \(F_w\ne0\) there. Factor \(F_B\) over \(\mathbb Q\) in the Laurent ring, which can be done by clearing a monomial and using exact multivariate factorization. Detect generalized cyclotomic irreducible factors as follows: their support affine rank is one, with all exponent differences integral multiples of a primitive vector \(v\); in that case write the factor as a monomial times the one-variable polynomial \(h(Z^v)\) and test whether \(h\) is associated to a cyclotomic polynomial. This is a finite ordinary polynomial computation. Rank greater than one is never generalized cyclotomic; rank zero is a Laurent unit. All coefficient contents are units in \(\mathbb Q\).

* If every factor is generalized cyclotomic, output \(V\). For any integer \(w\in V\cap\mathbb Z_{>0}^s\), write \(w=Bq\) with \(q\) rational. Multiply by a positive integer \(t\) to obtain \(tw=Bz\) with \(z\) integral. Every specialized cyclotomic factor is either torsion-rooted or a constant, and cannot be identically zero because \(F_{tw}\ne0\). Thus \(F_{tw}(y)=F_w(y^t)\) is torsion-rooted, and consequently so is \(F_w\).
* Otherwise choose one nongeneralized irreducible factor \(H\) of \(F_B\). For each hyperplane \(L\) in (1), recurse on \(B(L)\subset V\). These are rational subspaces of strictly smaller dimension. If \(w\in V\cap\mathbb Z_{>0}^s\) is good, choose \(t,z\) as above. Since \(F_{tw}\) is nonzero and torsion-rooted, its factor \(H_z\) is nonzero and torsion-rooted. The short-relation lemma places \(z\) on one of the enumerated hyperplanes, so \(w\) belongs to one of the children.

Every branch has depth at most \(s\) and finite branching, including at the empty list or zero-dimensional leaf. The algorithm therefore terminates. The two steps prove both soundness and completeness by induction on dimension. This proves Theorem A.

The algorithm is deliberately not claimed practical for large sparsity; (1) is a very large worst-case bound. Its role is to make the classification uniform and exact, not to improve the earlier per-instance gcd algorithm in runtime. After the finite list is precomputed, the only tests of a weight vector are homogeneous rational linear equations. One can first impose reciprocity: form the signed reciprocal residual in the template variables; for any nonzero residual, a positive monomial must specialize to the same exponent as some negative monomial. Branching on those equalities strictly lowers dimension, and preserves every reciprocal specialization. This optional inexpensive pruning does not replace (1).

## 2. Graph generator answering the original question

The source problem asks to characterize all finite simple graphs \(G\) whose domination roots \(x\) satisfy \(|x+1|\le1\) (M. R. Oboudi, *On the roots of domination polynomial of graphs*, Discrete Appl. Math. 205 (2016), 126–131, p.128, Problem 1, DOI 10.1016/j.dam.2015.12.010). The following generator uses solely finite incidence templates, homogeneous linear systems calculated once from each template, integer multiplicities, and graph edges subject to an explicit inclusion condition. It produces exactly all such graphs, not just D-equivalent representatives.

1. Choose any \(r\ge1\) and a finite simple labeled graph \(H\) on \([r]\), the *center graph*. For each \(i\) let \(T_i=N_H[i]\subseteq[r]\).
2. Choose a set \(\mathcal T\) of nonempty subsets of \([r]\) satisfying the following finite combinatorial conditions:
   * every \(T_i\) belongs to \(\mathcal T\);
   * each \(T\in\mathcal T\) contains at least one \(T_i\);
   * for every ordered pair \(i\ne j\), some \(T\in\mathcal T\) contains \(i\) but not \(j\).
3. For this template, with variables indexed by \(\mathcal T\), form the fixed multiaffine polynomial
\[
 F_{\mathcal T}(X)=\sum_{J\subseteq[r]}(-1)^{r-|J|}\prod_{\substack{T\in\mathcal T\\T\subseteq J}}X_T .
\tag{2}
\]
   Apply Theorem A once to obtain a finite list \(\mathcal V_{\mathcal T}\) of rational linear subspaces. This is precomputation on a finite template, independent of all chosen vertex multiplicities. Choose a subspace from this list, and choose integers \(a_T\ge\max(1,|\{i:T_i=T\}|)\) satisfying its linear equations. If the list is empty there are no graphs from the template.
4. Take the \(r\) distinct centers \(i\), of types \(T_i\), and \(a_T-|\{i:T_i=T\}|\) new noncenter vertices of each type \(T\). Keep \(H\) on centers and join each noncenter to precisely the centers in its type. Put \(E_i=\{v:i\in T(v)\}\). Choose the edges between noncenters arbitrarily **subject to** every noncenter's closed neighborhood containing some \(E_i\). Equivalently, for a noncenter of type \(T\), some \(T_i\subseteq T\) must have every other noncenter whose type contains \(i\) adjacent to this vertex. Such a choice always exists: make the noncenters a clique.

Include the empty graph separately if desired.

**Theorem B.** The above generator produces exactly all graphs with all domination roots in the shifted closed unit disk.

**Proof.** The third template condition makes the sets \(E_i\) pairwise incomparable, because all listed types occur with positive multiplicity. Each center \(i\) has closed neighborhood \(E_i\): on centers this is adjacency symmetry in \(H\), and on noncenters it is the prescribed rule. Every noncenter's closed neighborhood contains some \(E_i\). Therefore the distinct inclusion-minimal closed neighborhoods are exactly the \(E_i\). A set dominates exactly when it intersects all \(E_i\). Inclusion–exclusion on missed neighborhoods, after substituting \(y=1+x\), gives
\[
 P_G(y)=D(G,y-1)=\sum_{J\subseteq[r]}(-1)^{r-|J|}y^{\sum_{T\subseteq J}a_T}
       = F_{\mathcal T}(y^{a_T}:T\in\mathcal T).
\tag{3}
\]
For every strictly positive integral weight vector (even before center lower bounds), the term \(J=[r]\) is uniquely of highest degree \(\sum a_T\): if \(J\) misses \(i\), the type \(T_i\) is not included in its product. Thus every such specialization is nonzero and monic, as required by Theorem A.

For any finite simple graph, \(D(G,-1)\) is odd. Indeed count ordered pairs \((A,B)\) of subsets with \(B\cap N[A]=\varnothing\). Summing over \(A\) gives \(\sum_A2^{n-|N[A]|}\), whose parity equals the number of dominating sets. The relation is symmetric, and swapping \(A,B\) has exactly one fixed point, the empty pair, so the parity is odd. Hence \(P_G\) has nonzero integer constant coefficient. If every root lies in \(|y|\le1\), their product of moduli is \(|P_G(0)|\ge1\), forcing every modulus to be one. Kronecker's theorem makes every root a root of unity. Conversely torsion-rootedness of this polynomial with nonzero constant implies the disk property. Therefore (3) and Theorem A show that every generated graph has the property.

Conversely, given any such graph, list its distinct minimal closed neighborhoods \(E_i\), choose one representative center \(v_i\) with \(N[v_i]=E_i\), and let \(H\) be their induced graph. Every vertex \(v\) has a nonempty membership type \(T(v)\): choose a minimal \(E_i=N[v_i]\subseteq N[v]\), so adjacency symmetry implies \(v\in E_i\). The type of each center is \(T_i=N_H[i]\). Moreover \(T(v)\) contains some \(T_i\), since \(N[v]\) contains some \(E_i\), hence all centers of that \(E_i\). Incomparability of the minimal neighborhoods supplies the third template condition. The actual positive multiplicities have the center lower bounds. Formula (3) holds and the root property is torsion-rootedness; Theorem A puts the multiplicity vector in a listed subspace. The original edges obey exactly the final inclusion condition. Thus the original graph is among the generated graphs. QED.

There are only finitely many templates for each fixed \(r\). The integer multiplicity sets are finite unions of intersections of rational linear spaces with explicit coordinate lower bounds. In particular this is a finite-linear *parametric structural* characterization for every bounded number of distinct minimal neighborhoods, with a uniform terminating prescription for all \(r\). It does not merely re-test the defining root property on each constructed graph. The restriction to positive weights is essential to avoid disappearing types; the enumeration of \(\mathcal T\) handles all zero-type boundaries separately.

## 3. Generic rigidity: the only full-dimensional templates are partitions

**Theorem C.** For a fixed admissible template, if its minimal neighborhoods overlap, all disk multiplicity vectors lie in a finite union of *proper* rational linear subspaces. Consequently among multiplicities \(1\le a_T\le L\), the number of disk vectors is \(O_{\mathcal T}(L^{s-1})\), where \(s=|\mathcal T|\). If the minimal neighborhoods partition the vertices, all multiplicities are disk vectors. This is a strong distinction between generic and exceptional weights.

**Proof.** Regard the template types as individual vertices of an abstract hitting-set problem: the edge \(A_i\) consists of all types containing \(i\). These are nonempty incomparable edges covering the type set. Formula (2) is the corresponding shifted multivariate hitting-set polynomial. It is multiaffine, has its full monomial with coefficient 1, and its constant coefficient is nonzero. For the latter, take any realizable weights, so \(F_{\mathcal T}(0)=D(G,-1)\) is odd as above.

Suppose the full-dimensional subspace is output by the algorithm. Then \(F_{\mathcal T}\) factors into generalized cyclotomic Laurent factors. For a Laurent polynomial the width in coordinate \(X_T\) is the highest minus lowest exponent in that coordinate; widths add under multiplication, since leading and trailing coefficients over the integral domain of the other variables multiply without cancellation. Each coordinate has width exactly 1 for \(F_{\mathcal T}\). A factor \(\Phi_m(X^v)\) has width \(\varphi(m)|v_T|\), so \(\varphi(m)=1\) and every nonzero entry of \(v\) is \(1\) or \(-1\). Consequently the factors are binomials and their nonempty coordinate supports are disjoint, partitioning all variables. Normalize each factor to an ordinary polynomial by removing its minimum monomial. If a direction \(v\) has mixed signs, the normalized binomial lacks a constant term, impossible because \(F_{\mathcal T}\) has nonzero constant. Thus the normalized factors are \(\prod_{T\in B}X_T\pm1\), for the disjoint coordinate blocks \(B\). The overall unit is \(1\), by the constant minimum exponents and the top coefficient.

Replace \(X_T\) by \(1+z_T\). The resulting polynomial is the multivariate hitting-set enumerator, having only 0 or 1 as coefficients (each type subset either hits all edges or does not). A plus factor is impossible: the coefficient of the monomial containing all variables in all other blocks and none in that block would be 2, since the blocks are disjoint. Hence all factors are minus:
\[
 F_{\mathcal T}(X)=\prod_B\left(\prod_{T\in B}X_T-1\right).
\]
The hitting sets are exactly those meeting every block. An incomparable clutter is uniquely recovered from its hitting-set family: the complements of its edges are the maximal non-hitting sets. Therefore the \(A_i\) are exactly the disjoint blocks. Thus the \(E_i\) partition the vertices.

For an overlapping template, the root recursion must instead start with a noncyclotomic irreducible factor, so all output spaces are proper. Each proper rational subspace is contained in a nontrivial rational hyperplane, and after fixing \(s-1\) coordinates there is at most one value of a coordinate with nonzero coefficient. Its integral points in the box number at most \(L^{s-1}\). Finiteness of the list gives the claimed bound. The partition converse follows by choosing a nonempty subset of each disjoint neighborhood independently, yielding \(\prod_i(y^{|E_i|}-1)\). QED.

In particular for any fixed graph \(G\), the same statements apply to all its clique blow-ups: replacing vertex \(v\) by a positive-size clique preserves the minimal-neighborhood incidence template, and summing sizes over its membership types gives the multiplicity weights. Unless its minimal neighborhoods already partition \(V(G)\), the admissible positive blow-up sizes are confined to finitely many proper homogeneous rational subspaces (pull back the type-weight subspaces under the surjective summation map). This resolves the generic blow-up question without any restriction on the base graph.

## 4. Explicit nonuniform overlapping family

For a concrete example requiring no large precomputation, take the join of the disjoint union of three nonempty cliques of sizes \(p,q,r\) with the disjoint union of two nonempty cliques of sizes \(u,v\). Assume \(p\le q\le r\). This graph is disk-rooted **if and only if**
\[
 \{u,v\}=\{p,q\}\ \text{as multisets},\qquad r=p+q.
\tag{4}
\]
The shifted polynomial is then \((y^{2p+q}-1)(y^{p+2q}-1)\).

Proof: every cross-side pair dominates, but no vertex alone dominates. Writing \(n=p+q+r+u+v\), the shifted polynomial from the join identity is
\[
 y^n+1+y^p+y^q+y^r-y^{p+q}-y^{p+r}-y^{q+r}-y^u-y^v .
\]
Its disk property requires positive reciprocity, since its constant is 1. Any surviving positive interior coefficient must be paired with another positive coefficient at complementary exponent. Two different occurrences among \(p,q,r\) have sum less than \(n\), so any surviving positive must be at \(r=n/2\) (only one occurrence is possible, as the other sizes are positive). Then both \(p,q\) must cancel using the two occurrences \(u,v\), since the least pair sum \(p+q>q\). Thus \(r=2(p+q)\). The remaining negative exponents are \(p+q,p+r,q+r\); the reflection of \(q+r\) is \(r-q=2p+q\), different from all three, contradiction. So every positive interior occurrence cancels. Again \(p,q\) consume \(u,v\); the only possible cancellation of \(r\) is against \(p+q\), proving (4). The remaining two negative exponents are \(2p+q,p+2q\), and the displayed binomial product proves sufficiency. This family includes the earlier 6-vertex overlapping example (\(p=q=1\)), and independently allows arbitrarily unequal \(p,q\). No clique partition with private centers is asserted.

## 5. Relation to prior work, scope, and verification

The finite-subspace phenomenon for a fixed Laurent polynomial also follows non-effectively from the Boyd–Lawton convergence theorem and the multivariate Kronecker/Boyd characterization of Mahler-measure-zero Laurent polynomials, by induction on rational subspaces. We do not claim priority for that general phenomenon. The explicit two-difference bounded-relation proof in Section 1 avoids using those deep analytic results and supplies a terminating finite classification algorithm; the new graph result is Sections 2–3, combining this with the earlier center-incidence realization. Relevant known references: W. M. Lawton, *A problem of Boyd concerning geometric means of polynomials*, J. Number Theory 16 (1983), 356–362; F. Brunault, A. Guilloux, M. Mehrabdollahei, R. Pengo, *Limits of Mahler measures in multiple variables*, Ann. Inst. Fourier 74 (2024), 1407–1450, DOI 10.5802/aif.3611 (explicit quantitative generalization). The vanishing-sum approach is related to sparse cyclotomic divisibility (Filaseta–Schinzel), but (1) bounds a linear relation in the entire *weight vector*, rather than computing cyclotomic factors for one chosen weight vector.

Agent 49's arithmetic criterion and center realization are credited and used; the parity argument, Mann bound, Kronecker theorem, multivariate factorization, and graph inclusion–exclusion are not novel claims. Scoped literature search on 2026-12-01 for shifted-unit-disk domination characterization and linear multiplicity families did not identify this graph generator. Priority remains subject to independent review. The classification covers every finite simple graph, with no restriction on domination number, center count, connectedness, or graph order. It is a candidate answer to the literal original characterization question, not a claim that the class has a compact familiar graph-theoretic description. The exact finite lower-bound and sharp minimum 14 companion remain separate results.

Requested independent review: verify the rank-one vanishing partition implication, the root-multiplicity bound and count leading to (1), recursion under rational basis changes and possible zero factors, and both directions of the graph generator. Reviewers should also adjudicate whether this finite-linear generative characterization satisfies the intended original problem and check priority against the literature. No verified-count increment before the required two independent reviews.
