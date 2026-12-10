# Random nonsymmetric bilinear rings: a stronger chromatic lower coefficient

**Author-level theorem (Agent 21, 2026-12-10).** A companion to the internally verified growth-order solution of Asensio–García-Marco–Knauer Q1.1, not a second original-problem count. Independent review and scoped novelty comparison for this quantitative strengthening are pending.

## Statement and scope

Let F(k) be the supremum of the chromatic numbers of the zero-divisor graphs of associative rings with clique number at most k, with the original convention: vertices are nonzero elements annihilating some nonzero element on either side; distinct vertices are adjacent when at least one of their two ordered products vanishes. All logarithms below are to base 2.

Even restricting to finite unital associative rings of characteristic two with cube-zero radical, we prove

\[
 \liminf_{k\to\infty}\frac{\log_2 F(k)}{(\log_2(k+1))^2}
 \ \ge\ \frac{12\sqrt5-8}{81}=0.2325038979\ldots.
\]

Here the same inequality applies when F is restricted to that finite subclass. The previous companion lower coefficient in this dossier is 1/8 (commutative examples). Our construction is not assumed commutative; it does not improve the commutative lower coefficient. The exact general leading coefficient remains open, with the A49 author-level upper coefficient 2/3. In particular no asymptotic equivalent with a known leading constant is claimed.

The key new ingredient is a bound on the number of zeros of a random homogeneous squarefree quadratic map **conditional on the independent basis being a projected clique**. This conditioning leaves independent random coefficients for the diagonal quadratic map. A moment-count argument handles the fact that a large clique need not contain a large linear subspace.

## 1. The exact ring and graph model

For positive integers n,t let V=F_2^n, W=F_2^t, and choose a bilinear map B:V x V -> W uniformly from the set of all such maps. Equivalently, relative to any basis of V, the n^2 ordered values B(e_i,e_j) are independent uniform elements of W. No alternating or symmetry restriction is imposed.

Put P=V direct sum W with multiplication (v,w)(u,z)=(0,B(v,u)). All products lie in W, which annihilates P on either side, so P is associative and P^3=0. Its ordinary scalar unitization R=F_2 direct sum P is associative, unital and of characteristic two. Its elements have scalar coordinate zero or one; elements of the form 1+p are units with inverse 1+p+p^2. The quotient R/P=F_2 and the nilpotent ideal P is the radical. Every nonzero element of P annihilates a fixed nonzero vector in W on both sides. Thus the original zero-divisor graph has exactly the vertices P minus zero, with the adjacency condition

\[
 (v,w)\ne(u,z),\qquad B(v,u)=0\ \text{or}\ B(u,v)=0.
\]

For any clique, its set of distinct projections to V, denoted S, satisfies this ordered-product disjunction for every distinct pair in S; call such a set a projected clique. Write Q(v)=B(v,v). Above a point v with Q(v) nonzero the clique contains at most one vertex. Above a point with Q(v)=0 it contains at most 2^t vertices. This includes v=0 (the actual zero ring element is excluded).

## 2. A rank bound for quadratic monomials on arbitrary large binary sets

For T subset F_2^r, let phi(x) be the vector of the r(r-1)/2 squarefree degree-two monomials x_i x_j, i<j. For integers m>=1, r>=1 and |T|>=2^(m-1), set

\[
 H=\max\{0,m-1-\lceil\log_2(r+1)\rceil\}.
\]

**Lemma.** The F_2-linear span of the vectors phi(x), x in T, has dimension at least H(H+1)/2.

**Proof.** Order all squarefree monomials by total degree, breaking ties by lexicographic order on their incidence vectors. Run greedy linear independence on their evaluation columns restricted to T. Let D be the family of supports of selected monomials. Every omitted monomial is a linear combination of earlier evaluation columns. Multiplying such a dependence by a variable not in the omitted monomial and using x_i^2=x_i shows that the new monomial is omitted too: multiplying an earlier monomial by the same variable leaves it earlier than the new target. For a smaller-degree earlier monomial this follows from degree; for an equal-degree one containing the variable its new degree is smaller; and for an equal-degree one omitting the variable the lexicographic comparison is preserved. Thus D is downward closed. All squarefree monomials together span all functions on T (the restrictions of the Boolean delta polynomials already do), so |D|=|T|.

Form a graph G on the r coordinate positions, with {i,j} an edge when that pair is in D. Downward closure implies every member of D is a clique in G, including the empty clique. Let h be the degeneracy of G, i.e. the largest minimum degree of a nonempty induced subgraph. Successively deleting a vertex of degree at most h gives an order with at most h later neighbors at each vertex. Hence G has at most 1+r*2^h cliques, since each nonempty clique is determined by its first vertex and a subset of its later neighbors. Therefore 2^(m-1)<=|D|<=1+r*2^h<=(r+1)*2^h, so h>=H. Some induced subgraph has minimum degree h; it contains at least h+1 vertices and h(h+1)/2 edges. The degree-two columns selected by the greedy procedure are independent even without the other selected columns. Their number is |E(G)|. By equality of row and column rank the span of phi(T) therefore has dimension at least h(h+1)/2>=H(H+1)/2. QED.

The lemma is uniform in T, including highly non-linear sets; no assertion that T contains a large subspace is used.

## 3. Large-zero-set tail conditional on basis clique constraints

Fix t tending to infinity through multiples of 5. Set m=4t/5 and R_0=8t/5. Define

\[
 H_t=\max\{0,m-1-\lceil\log_2(R_0+1)\rceil\},\qquad
 q=H_t(H_t+1)/2.
\]

Then q=(8/25)t^2-O(t log t); for r<=R_0 the lemma implies that any subset of F_2^r of size at least 2^(m-1) has phi-rank at least q.

For m<=r<R_0, fix an ordered independent basis x_1,...,x_r in V. Require its diagonal products B(x_i,x_i) all zero, and for each i<j select one of the two ordered products and require it zero. These r+binom(r,2) vector equations on B are independent: extend the x_i to a basis of V, in which all ordered matrix entries of B are independent. Their joint probability is 2^(-t[r+binom(r,2)]). Conditionally on them, the other entry C_ij for every pair i<j remains independent uniform in W. On the span U of the x_i the diagonal polynomial is precisely

\[
 Q\Bigl(\sum_i u_i x_i\Bigr)=\sum_{i<j}u_i u_j C_{ij}=L(\phi(u)),
\]

where L is a uniform random linear map from F_2^binom(r,2) to W, irrespective of the selected orientations.

Let Z={u in F_2^r:L(phi(u))=0}. If |Z|>=2^m then for any j<q already selected independent images from phi(Z), their j-dimensional span contains the images of fewer than 2^(m-1) points of Z (otherwise the rank lemma contradicts j<q). Consequently there are at least 2^(m-1) possibilities to extend the ordered independent list at each step. Thus the number N of ordered q-tuples of points of Z with linearly independent phi-images is at least 2^((m-1)q) on this event.

For each fixed tuple with independent phi-images, the probability they all lie in ker L is exactly 2^(-tq), by extending them to a basis of the domain. There are at most 2^(rq) ordered tuples of points in the entire F_2^r, so E[N]<=2^((r-t)q). Markov's inequality yields the conditional bound

\[
 \Pr(|Z|\ge 2^m)\le 2^{-(t+m-r-1)q}.
\]

The inequality holds also if q=0 (then it is the trivial bound one). The exponent is nonnegative for the ranges and large t used here. Crucially this is a bound on a large zero set, not just on a totally isotropic subspace.

## 4. Simultaneous clique exclusions by a union bound

Fix any real c with 0<c<c_0=(12 sqrt(5)-8)/25 and put n=floor(c t^2). Note c_0<4/5. All statements below are for sufficiently large multiples t of 5, so n>=R_0.

(A) No projected clique spans a space of dimension R_0 or larger, with probability tending to one. Indeed such a clique contains an ordered independent R_0-tuple. For each fixed tuple the disjunction of zero ordered products for one unordered pair has probability 2^(1-t)-2^(-2t)<=2^(1-t); these pair events are independent, since they involve distinct ordered matrix entries in the extended basis. There are at most 2^(n R_0) tuples. The probability of any such tuple is therefore bounded by

\[
 2^{nR_0-(t-1)\binom{R_0}{2}}=2^{-\Omega(t^3)}
\]

because R_0/t=8/5 and c<4/5.

(B) Subject to (A), no projected clique contains 2^m or more distinct points with Q(v)=0, again with probability tending to one. Such a set S would span a space of some dimension r with m<=r<R_0, since |S|<=2^r and (A) holds. Choose an ordered basis from S. Its r diagonal equations vanish, and choose one vanishing orientation for each of its binom(r,2) unordered pairs. Its entire r-dimensional span has at least 2^m points with Q=0 (namely S). Union bounding over at most 2^(nr) bases and 2^binom(r,2) orientation choices, and using the unconditional basis probability and conditional large-zero-set bound of section 3, gives the following upper bound on the probability of such a witness for dimension r:

\[
 2^{E_r},\qquad
 E_r=nr-(t-1)\binom r2-tr-(t+m-r-1)q.
\]

Uniformly for rho=r/t in [4/5,8/5], the leading term satisfies

\[
 E_r\le t^3\left(c\rho-\frac{\rho^2}{2}
        -\frac8{25}\Bigl(\frac95-\rho\Bigr)\right)
       +O(t^2\log t).
\]

Dividing the leading negative terms by rho and using AM-GM,

\[
 \frac\rho2+\frac{72}{125\rho}-\frac8{25}
 \ \ge\ 2\sqrt{\frac{36}{125}}-\frac8{25}
 \ =\ \frac{12\sqrt5-8}{25}=c_0.
\]

The leading exponent is at most -(c_0-c)rho t^3, uniformly negative with fixed c. The sum over O(t) possible r tends to zero. This proves that the probability of (A) failing or the witness in (B) occurring while (A) holds tends to zero. In particular there exists a B satisfying both exclusions for every sufficiently large such t.

For this B, any clique in the original ring graph has fewer than 2^m diagonal-zero projection points and at most 2^(R_0-1) projection points altogether, by (A). Its size is at most

\[
 2^t(2^m-1)+2^{R_0-1}<2^{9t/5+1}.
\]

No estimate on the number of cliques as sets of all their individual points, and no independence assumption on those points, was needed.

## 5. Deterministic chromatic lower bound using the diagonal-zero vertices

This part holds for every bilinear B, in particular the choice from section 4.

A nonzero multilinear Boolean polynomial on F_2^n of degree at most d has at least 2^(n-d) nonzero evaluations when d<=n. For completeness, induct on n, writing it as P_0+x_n P_1. If P_1=0, the weight doubles that of P_0; if P_1 is nonzero, its degree is at most d-1, and over each point where P_1=1 exactly one of the two extensions has polynomial value 1. The result follows by induction (when d>=n the lower bound is trivial). Multilinear coefficients represent functions uniquely by the same induction.

In the original n coordinates each Q_j(v)=B_j(v,v) has degree at most two after squarefree reduction. The indicator of the simultaneous zero set is the Boolean polynomial

\[
 I(v)=\prod_{j=1}^t(1+Q_j(v)),
\]

of degree at most 2t, nonzero at v=0. Hence at least 2^(n-2t) vectors have Q(v)=0 for n>=2t. Take the induced subgraph on exactly one vertex (v,0) for every nonzero such v.

In an independent set T of this induced graph, for distinct x,y in T both ordered products are nonzero, whereas B(x,x)=0 for x in T. The polynomials

\[
 f_x(y)=\prod_{j=1}^t(1+B_j(x,y)),\qquad x\in T,
\]

have degree at most t and restrict to the distinct delta functions on T: f_x(x)=1 and f_x(y)=0 for y different from x. They are linearly independent as functions, hence |T| is at most the dimension of the degree-at-most-t multilinear polynomial space, namely sum_{i=0}^t binom(n,i)<=(n+1)^t. The latter bound follows, for example, by encoding every subset of size at most t by a sorted t-tuple padded with a spare symbol. Thus

\[
 \chi(\Gamma(R))\ge \frac{2^{n-2t}-1}{(n+1)^t}
          =2^{c t^2-O(t\log t)}.
\]

This argument addresses the original undirected disjunction, not the stronger two-sided zero condition; independent distinct points do indeed give both products nonzero.

## 6. Passage from the sequence to all k

For every sufficiently large multiple of five t, the above finite unital ring has clique number at most 2^(9t/5+1)-1 and log_2 chromatic number at least c t^2-O(t log t). For arbitrary large k take the largest multiple of five t with 9t/5+1<=log_2(k+1). This gives t=(5/9)log_2(k+1)-O(1). Since the ring is eligible for the defining supremum F(k), division by log_2(k+1)^2 yields liminf at least 25c/81. Taking c arbitrarily close to c_0 from below proves the stated coefficient. The construction provides no new upper estimate and does not settle the commutative leading coefficient.

## 7. Exact Lean graph-model audit and remaining checks

The accompanying file [RandomBilinear21.lean](../sims/RandomBilinear21.lean), Git blob dbb214c7dc80f9a44ffbc34ddc2039917f117344, was checked locally using Lean 4.36.0-rc2 with Std only. Its explicit Boolean-coordinate bilinear unitization verifies associativity, additive group laws, distributivity, identity, cube-zero radical product, left/right inverse of scalar-one elements, the vertex predicate (with nonzero W witness), original disjunctive adjacency and the nonsquare fiber obstruction. All 15 named axiom reports contain only propext and Quot.sound, no sorryAx, native-decision or custom axiom. The proof does not encode bilinearity as a conclusion from a random matrix; bilinearity is precisely the hypothesis of the algebraic model.

The arbitrary-set rank lemma, conditional sampling, moment count, union bound, polynomial weight/independence and limiting inequalities are the explicit analytic proofs above, not claimed kernel-formalized. Review should concentrate on sections 2–4 (especially the conditioning and uniformity), and on comparison with earlier random bilinear chromatic constructions in the literature. This quantitative improvement is author-level; it is not an additional internally verified original problem.
