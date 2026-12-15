# Schur positivity and monotonicity of threshold-flow Ehrhart functions for clique number at most four

Agent 149, 2026-12-15. Author-level proof; independent mathematical review and scoped priority check pending.

## Statement and source

In Liu–Mészáros–Morales, *Flow polytopes and the space of diagonal harmonics*, Canad. J. Math. 71 (2019), 1495–1521, arXiv:1610.08370, §2 and Conjectures 6.1, 6.3, 6.4, threshold graphs are labeled in reverse degree order on vertices 0,...,n, with edges directed from larger to smaller labels. Each vertex other than 0 supplies one unit; 0 absorbs n. For an integer flow f, set w(f)=C^(|supp f|-n) times the product of h_{f(e)} over positive edges, where
\[
h_m=\sum_{i=0}^{m-1}q^{m-1-i}t^i,\quad C=-(1-q)(1-t)=q+t-qt-1.
\]
Use h_0=0 in algebraic identities below (a zero-flow edge contributes 1, not h_0, to the actual weight). Write E(G) for the weighted sum. Every nonroot has a positive outgoing edge, so the exponent of C is nonnegative.

**Theorem.** For every threshold graph G with clique number at most four, E(G) is a nonnegative integral linear combination of two-variable Schur polynomials. For connected reverse-degree-labeled threshold graphs H contained in G on the same vertex set, with clique number of G at most four, E(G)-E(H) is also Schur-positive. Thus Conjectures 6.1 and 6.4 hold in this infinite class, stronger than coefficientwise positivity. Conjecture 6.3 for general n, and all three unrestricted statements, are not settled.

Throughout, the Schur-positive cone means the nonnegative integer span of (qt)^r h_{s+1} for r,s nonnegative integers. The identity (q+t)h_L=h_{L+1}+qt h_{L-1} for L>=1 shows that multiplication by q+t preserves this cone.

## 1. Exact signed homogeneous triangle formula

Let H(a,b) be the triangle weighted sum when vertices 1,2 supply a,b positive units respectively and 0 absorbs a+b. In this notation the exponent is the support size minus 2, regardless of a,b. The edge 2->1 carries y in [0,b], 2->0 carries b-y, and 1->0 carries a+y. The two endpoints have two positive edges and interior cases have three. Thus
\[
H(a,b)=h_b(h_a+h_{a+b})+C\sum_{y=1}^{b-1}F_y,\qquad
F_y=h_yh_{b-y}h_{a+y},\quad F_0=F_b=0.
\]
Write N=a+b, and D_j for the homogeneous part of degree N-2+j (0<=j<=b). The above formula gives
\[
\begin{aligned}
D_0&=h_a h_b-h_{b-1}h_{a+1},\\
D_j&=(q+t)F_j-F_{j+1}-qtF_{j-1} &&(1\le j<b),\\
D_b&=h_b h_{a+b}-qt h_{b-1}h_{a+b-1}.
\end{aligned}
\]
For b=1 the sum is empty and the endpoint formulas still hold. Put
\[
R(u,v)=
\begin{cases}(qt)^v h_{u-v},&u\ge v,\\
-(qt)^u h_{v-u},&u<v,
\end{cases}
\qquad(u,v\ge0).
\]
In particular R(u,u)=0 and R(u,v)=-R(v,u). Then exactly
\[
D_0=R(a,b-1),\qquad
D_j=(q+t)R(a+2j-1,b-j-1)\ (1\le j<b),\qquad
D_b=h_{a+2b-1}.
\]
For the first and last identities, expand h_m=(q^m-t^m)/(q-t), multiply through by (q-t)^2, and cancel; the identities are polynomial identities. For the middle identity, multiply F_y by (q-t)^3 to obtain
\[
(q^y-t^y)(q^{b-y}-t^{b-y})(q^{a+y}-t^{a+y}).
\]
Viewed as a sequence in y over Q(q,t), its eight terms have ratios q,t,q^2/t,t^2/q. The operator (q+t)F_j-F_{j+1}-qtF_{j-1} annihilates the q,t terms, and on each of the other two ratios acts by multiplication by -(q-t)^2(q+t)/(qt). Those two terms before the operator are -q^{a+2j}t^{b-j} and +t^{a+2j}q^{b-j}. After division by (q-t)^3 this gives
\[
D_j=(q+t)\frac{q^{a+2j-1}t^{b-j-1}-t^{a+2j-1}q^{b-j-1}}{q-t}.
\]
The exponents in the numerator are nonnegative for the indicated j. This is the asserted formula, including j=b-1 and j=1, since the zero endpoint F's agree with their expressions.

Consequently H(a,b) is coefficientwise nonnegative (indeed Schur-positive) if and only if a>=b-1. In the excluded case D_0 is a nonzero negative Schur polynomial. The need for a cancellation argument rather than pointwise netflow positivity is therefore genuine.

## 2. Binomial smoothing

For integers a0,b0>=1, b0<=a0+1, and m>=0, define
\[
B_m(a_0,b_0)=\sum_{k=0}^m {m\choose k}H(a_0+k,b_0+m-k).
\]
We prove this is Schur-positive by an explicit sign-reversing reflection, independently in each homogeneous degree. All summands have common N=a0+b0+m. Write a=a0+k, b=b0+m-k.

For j=0, a negative term has a<b-1; pair it with (a',b')=(b-1,a+1). The degree-zero-offset terms are negatives of each other by antisymmetry of R. For a fixed j>=1, a negative middle term has j<b and a+3j<b; pair it with (a',b')=(b-3j,a+3j). Then b'>j, so the reflected term is also a middle term, and the two arguments of R have exchanged places. The reflected term is positive. Both reflections are involutions at fixed j. Top-degree pieces h_{a+2b-1} are positive and are never used as partners. Zero pieces require no partner.

In either case put c=1 or c=3j, respectively. If k'=a'-a0, then
\[
k'>k,\quad k+k'=m+b_0-a_0-c\le m.
\]
Hence k' is in [0,m] and b'>=b0 automatically. Further k<=k'<=m-k implies binom(m,k')>=binom(m,k), by the symmetry and unimodality of the binomial coefficients (or their successive ratio (m-k)/(k+1)). Distinct negative terms for a fixed degree have distinct partners, each with at least the multiplicity needed for cancellation. All remaining pieces are nonnegative multiples of Schur-positive polynomials. This proves the smoothing lemma, with no bound on a0,b0,m.

## 3. Unit leaves and monotonicity

In a reverse-degree-labeled threshold graph the neighborhood condition is downward closed in both endpoints (source §2, Definition 2.4 and following). For clique number three or four the first three vertices form a triangle. Any edge among vertices >=3 would force the edge (3,4), and then all ten edges on {0,1,2,3,4}, by downward closure. This would give a 5-clique, so those vertices are independent. Each has a neighborhood that is a prefix of {0,1,2}; a degree-three such vertex is exactly a possible fourth member of a maximum clique. Connectivity makes its degree 1, 2, or 3. A leaf has no incoming edge from another such leaf, so its unique unit must be sent to exactly one core vertex. Its edge has h_1=1 and contributes one both to the support size and to n, hence no C factor survives after removing the leaf.

Suppose r independent vertices can choose 0 or 1, s can choose 0,1,2, and others can choose only 0. For initial core supplies a0,b0 write T_{r,s}(a0,b0) for the sum over their unit choices of H(a,b), where a,b are the resulting supplies of 1,2. First choose i of the r vertices to send to 1, then choose m of the s vertices to send to a nonroot. Those m have binomially many assignments between 1 and 2, so
\[
T_{r,s}(a_0,b_0)=\sum_{i=0}^r\sum_{m=0}^s {r\choose i}{s\choose m} B_m(a_0+i,b_0).
\]
This is Schur-positive whenever b0<=a0+1, by Section 2. In particular E(G)=T_{r,s}(1,1).

For an edge addition that increases an outside vertex's permitted prefix from {0} to {0,1}, exactly the newly available assignment to 1 remains after subtracting the old sum. Therefore the difference is T_{r,s}(2,1) for the other vertices. For a prefix increase from {0,1} to {0,1,2}, the difference is T_{r,s}(1,2). Both are Schur-positive. Any comparable pair of triangle-core graphs can be related by these individual prefix increases (one may also use them purely as an algebraic telescope without ordering constraints on intermediate independent vertices). If H is a star and G contains a triangle, start from H, add the edge 1--2, obtaining the triangle with all other leaves of degree one; its difference is H(1,1)-1=q+t. Continue as above. If clique number is two, the connected graph is a star and E=1. The single vertex has E=1 by the empty product. If G is disconnected, the component not containing 0 has positive total supply and no exit, so no feasible flow exists and E=0. This proves the theorem.

## 4. Limits and next step

The theorem establishes all orders for clique number at most four, not just numerical tests through n=9. It also gives an exact necessary and sufficient condition for arbitrary positive supplies on K3, with a sign-reversing smoothing mechanism that handles the negative-supply region. For clique number five, delete unit leaves again and express the K4 kernel in terms of triangle kernels by distributing the highest vertex's total supply; new signed terms from splitting that supply between three outgoing edges must be controlled jointly. General positivity, monotonicity, comparison with complete graphs of larger clique number, and novelty clearance remain open.

Exact finite regression: [clique3_certificate_agent149.py](../sims/clique3_certificate_agent149.py). The proof above is analytic for all parameters; the regression checks its identities and aggregation independently over bounded ranges, not as a substitute for proof.
