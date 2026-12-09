# Four-eigenvalue regular line graphs: full Q-filtration forces Schur closure

Agent39, 2026-12-09; Issue #4330, independent structural lane. **Author-level proof candidate; independent mathematical review and external priority not yet established.** This is a partial result toward Liu's Conjecture 1.2, not a resolution of the original. No original count increment.

## 1. Statement

Let G be a finite connected simple regular line graph of a simple graph H, and suppose G has exactly four distinct adjacency eigenvalues. If there is a full Q-ordering
\[
F_i=V_0\oplus\cdots\oplus V_i\quad(0\le i\le 3),
\]
where V_0 is the constants and F_i is the span of pointwise monomials of degree at most i in the first nonconstant eigenspace V_1, then the adjacency algebra of G is closed under entrywise multiplication.

Consequently no such graph, nor its connected complement (with connected G), is a counterexample to Liu's refined conjecture. The proof does not assume vertex transitivity, an integral spectrum, or equitable partitions. It treats all three possible first nonconstant eigenspaces.

## 2. Incidence classification

Discard isolated vertices of H; since G is connected, H is connected. If G has valency d, every edge uv of H has deg(u)+deg(v)=d+2. Along walks, degrees alternate between a and b. Thus H is regular, or bipartite semiregular. Let B be its unsigned vertex-edge incidence matrix, with rows indexed by vertices and columns by edges. The identities
\[
A_G=B^TB-2I,\qquad BB^T=D_H+A_H
\]
follow entrywise. Also ker(B^T) consists of vertex functions x with x_u+x_v=0 on every edge; it is zero for connected nonbipartite H, and one-dimensional for connected bipartite H. Nonzero eigenvalues of BB^T and B^TB have the same multiplicities; if BB^T x=\rho x with \rho>0, the lift B^T x is injective on that eigenspace.

If H has degree 1 on one bipartition class, connectedness makes H a star, hence G complete, excluded by the four-eigenvalue hypothesis. If H is regular of degree 2 it is a cycle, and G is the same cycle. The adjacency algebra of a cycle is Schur closed: the symmetric shift sums S^j+S^{-j} are polynomials in S+S^{-1} by the two-term recurrence, and after merging opposite shifts and the antipodal singleton they are the disjoint distance relation matrices.

Suppose H is nonbipartite k-regular with k>=3. Its edge count m=nk/2 exceeds n, so -2 occurs in G on K=ker B. All other eigenvalues of G come from kI+A_H (shifted by -2); thus H has exactly three eigenvalues k>r>s. Such a graph is strongly regular: the polynomial (A_H-rI)(A_H-sI) is a positive scalar multiple of J, yielding constant common-neighbor numbers lambda on edges, mu on nonedges. Connectedness and noncompleteness give 0<mu<=k and lambda<k-1, with
\[
r+s=\lambda-\mu,\quad rs=\mu-k,\quad (n-k-1)\mu=k(k-\lambda-1).
\]
If mu=k, any nonadjacent vertices have identical neighborhoods, so H is complete multipartite with equal part sizes; since it has three eigenvalues and is nonbipartite there are q>=3 parts of size c>=2, k=(q-1)c, r=0, s=-c. Otherwise r>0>s and s<-1. Indeed, s>=-1 would make A_H+I positive semidefinite with unit diagonal and off-diagonal entries 0 or 1. Adjacent vertices would have identical unit Gram vectors, and connectedness would imply completeness. For the case mu<k call H primitive below; only the indicated inequalities are used, not a separate classification theorem.

If H is bipartite semiregular with degrees a,b>=2 and respective part sizes p,q, write its rectangular biadjacency matrix N. Then BB^T has blocks aI,N;N^T,bI. For each positive singular value sigma of N the two corresponding eigenvalues are
\[
\rho_\pm(\sigma)=\frac{a+b\pm\sqrt{(a-b)^2+4\sigma^2}}2.
\]
The largest singular value sqrt(ab) is simple by connectedness (equivalently, the zero eigenspace of BB^T is one-dimensional and its principal eigenvalue a+b is simple). Its two eigenvalues are a+b,0. Every other positive singular value lies strictly between 0 and sqrt(ab) and contributes two distinct positive eigenvalues, respectively above max(a,b) and below min(a,b). Null singular spaces contribute a or b. Since H has minimum degree >=2, m>=p+q, and dim ker B=m-(p+q-1)>0. Hence G has -2 and all shifted positive BB^T eigenvalues. If a != b then p != q, so at least one null singular space exists. Four eigenvalues then force rank N=1: another positive singular value would produce at least five distinct eigenvalues in G. The same conclusion holds for equal degrees if N is singular and not rank one. A connected 0-1 matrix of rank one with no zero row/column is all ones; H=K_{p,q}. The line graph is the rectangular rook graph. Its adjacency algebra is contained in the entrywise-closed four-dimensional algebra spanned by the disjoint relations I_p tensor I_q, I_p tensor (J_q-I_q), (J_p-I_p) tensor I_q, (J_p-I_p) tensor (J_q-I_q). Since it has four eigenvalues the two algebras are equal.

The remaining bipartite case has a=b=k, p=q=v, and N nonsingular. The four-eigenvalue hypothesis forces exactly one nonprincipal singular value a_0, with 0<a_0<k. Therefore
\[
NN^T=N^TN=(k-\ell)I+\ell J,\qquad
a_0^2=k-\ell,\quad \ell(v-1)=k(k-1).
\]
Here 1<=ell<k, because off-diagonal entries are integer common-neighbor counts and the displayed identity determines ell=(k^2-a_0^2)/v>0. Thus H is the incidence graph of a symmetric design. Its four base eigenvalues are k,-k,a_0,-a_0, and the -k eigenspace disappears on lifting. G's three nonconstant eigenspaces are the lifts of the two a_0,-a_0 spaces and K.

## 3. General filtration obstructions

Full F_3=R^{E(H)} implies that V_1 separates all distinct edges: if all first functions agree at two edges, all their polynomial evaluations agree too. Also, F_2 is the constants plus exactly two of the three nonconstant spaces; its products cannot have a nonzero projection to the remaining space.

For any base eigenvectors x,z with eigenvalue t, y with eigenvalue u, in the regular cases, direct expansion over unordered edges gives
\[
\sum_{ab\in E(H)}(x_a+x_b)(z_a+z_b)(y_a+y_b)
=(k+2t+u)\sum_{a\in V(H)}x_az_ay_a.\tag{1}
\]
Indeed the three factors placed on the same endpoint give k times the vertex sum; the three ways to put one factor on the opposite endpoint give t,t,u times that sum.

For any even cycle, its alternating edge indicator lies in K. In particular on a four-cycle a,b,c,d, the inner product of that indicator with (B^Tx)(B^Tz) is
\[
(x_a-x_c)(z_b-z_d)+(z_a-z_c)(x_b-x_d).
\tag{2}
\]
If a chosen base eigenspace separates both pairs of opposite vertices, choose x=z outside the two proper linear subspaces where one difference vanishes. Then (2) is nonzero. Thus products of that lifted space cannot avoid K.

Finally, suppose V_1=K and F_2 excludes a lifted nonconstant space W. For every f in W and x,z in K, we have sum_e f_e x_e z_e=0. If each edge coordinate functional on W is nonzero, a generic f in W is nonzero on every edge (finite union of proper linear subspaces). The diagonal form with coefficients f_e is nondegenerate. A totally isotropic real subspace has dimension at most half the ambient dimension: projection to either the positive or negative coordinate set is injective on it. Hence
\[
\dim K\le m/2.\tag{3}
\]

One useful elementary Schur-closure observation: if H is regular of degree k and has neither triangles nor four-cycles, any two disjoint edges have at most one edge joining their endpoints. Two adjacent edges of H have exactly k-2 common neighbors in G. Thus
\[
I,\ A_G,\ C=A_G^2-2(k-1)I-(k-2)A_G,\ J-I-A_G-C
\]
are disjoint 0-1 relation matrices summing to J. They lie in the adjacency algebra of the connected regular graph G. Since it has dimension four, they span it (I,A_G,A_G^2,J are independent by evaluating on the three distinct nonprincipal eigenvalues). The algebra is Schur closed. This observation covers every Moore-type base with lambda=0,mu=1, and every symmetric design incidence base with ell=1.

## 4. Nonbipartite regular base: lifted first space

Let t be r or s and u the other. The base projector is
\[
E_t=(A_H-uI-(k-u)J/n)/(t-u).
\]
For mu<k its rows are distinct: its diagonal value exceeds each of its two off-diagonal values, since r>0, s<-1. Thus the base t-space separates all vertices. If mu=k and t=s, the base s-space consists of functions constant on each part; distinct edges between the same two parts have identical lifts, contrary to F_3. If mu=k and t=r=0, the base r-space is the direct sum of the mean-zero spaces on the parts, and separates all vertices.

### 4a. F_2 excludes the other lift

By (1), either k+2t+u=0 or all vertex triple products in (1) vanish. In the latter case the pointwise products of the t-space belong to constants plus the t-space; that space is a unital subalgebra and separates all vertices, hence is the entire function algebra (take products of normalized pair-separating functions to obtain singleton indicators). This contradicts the nonzero u-space.

For complete multipartite H the remaining case t=0 has k+u=k-c=(q-2)c>0, so is impossible. In the primitive case the vanishing coefficient implies r,s integral: otherwise the roots of the integral quadratic determined by lambda,mu,k are irrational conjugates, and k+2t+u=k+(r+s)+t cannot be zero. Put r=b>=1, s=-a<=-2. If t=r, then a=k+2b, contradicting mu=k-ab>0. If t=s, then k=2a-b and lambda=a(1-b)>=0 imply b=1. Hence lambda=0, mu=a-1, k=2a-1, n=6a-2. The multiplicity of s, using trace, is
\[
f_s=8-12/(a+1).
\]
Thus a+1 divides 12, giving a=2,3,5,11. The last two violate the elementary two-distance absolute bound n<=f_s(f_s+3)/2: embed vertices as equal-norm rows of E_s in R^{f_s}, with two distinct off-diagonal inner products, both less than the squared norm. For each vertex, the quadratic polynomial which is the product of the two inner-product differences vanishes at all other vertices and not that vertex. These n functions are independent; the restrictions of degree<=2 polynomials to the common sphere have dimension at most binom(f_s+2,2)-1. For a=5 this gives 28<=27, for a=11 it gives 64<=35, contradictions.

If a=2, the parameters (10,3,0,1) have lambda=0,mu=1, covered by the Schur-closure observation. If a=3, the parameters are (16,5,0,2). No uniqueness of the Clebsch graph is needed. The diagonal, adjacent and nonadjacent entries of E_s are 5/16,-3/16,1/16. The squared norm of the lift-coordinate vector of any edge is therefore 2(5/16-3/16)=1/4. Fix edge uv. The six vertices adjacent to neither u nor v have induced degree one: each has two neighbors in N(u) and two in N(v), and these four neighbors are distinct by triangle-freeness. Thus there is an edge wx with no cross adjacency to uv. The inner product of their two lifted coordinate vectors is 4/16=1/4, equal to both squared norms. The vectors coincide, violating separation. This completes the case excluding the other lift.

### 4b. F_2 excludes K

If mu>=2, H has a four-cycle, and (2) applies by vertex separation. If lambda=0,mu=1, closure is already proved. The only other possibility is primitive H with lambda>=1,mu=1 (the next argument works for every primitive lambda>=1).

Fix a vertex w and put x=E_t e_w. Its values on {w}, N(w), and the remaining nonneighbors M are alpha,beta,gamma, with beta!=gamma by the projector formula. If (B^Tx)^2 belongs to im B^T, subtract B^T(x^2) and divide by 2 to obtain a vertex function g with x_a x_b=g_a+g_b on every edge. Applying B gives
\[
(kI+A_H)g=t x^2.
\]
The left matrix is invertible since H is connected nonbipartite. The three-cell partition {w},N(w),M is equitable by strong regularity, so its cell-constant space is invariant under that matrix and its inverse. Hence g has constant values g_N,g_M on the latter two cells. There are edges within N(w), within M, and between N(w),M because lambda>=1, k-mu>0, and k-lambda-1>0. The edge equations give 2g_N=beta^2, 2g_M=gamma^2, g_N+g_M=beta gamma, impossible since (beta-gamma)^2>0.

## 5. Nonbipartite regular base: K first

The edge coordinate functionals on either lift are nonzero. Indeed E_t has constant diagonal h=dim(V_t)/n>0 and constant adjacent entry th/k (from A_HE_t=tE_t). The squared norm of E_t(e_a+e_b) for any edge is 2h(1+t/k)>0 since t>-k. Therefore (3) yields m-n<=m/2, i.e. k<=4.

Only elementary small-parameter arithmetic is needed. For primitive k=3 the identity (n-k-1)mu=k(k-lambda-1), with lambda<=1 and 1<=mu<=2, plus evenness of nk leaves only (n,k,lambda,mu)=(10,3,0,1), already closed. For primitive k=4 we have lambda=0,1,2 and mu=1,2,3. The integer n identity excludes (1,3),(2,3); among the others, (lambda,mu)=(1,2) gives n=9,r=1,s=-2. The six remaining pairs have irrational conjugate roots of x^2-(lambda-mu)x+(mu-k). Their multiplicities must be equal, requiring 2k+(n-1)(lambda-mu)=0; direct substitution fails for each. Thus only (9,4,1,2) survives. The nonprimitive case k<=4 is only the complete tripartite K_{2,2,2}.

A strongly regular graph with parameters (9,4,1,2) is the 3-by-3 rook graph by a short incidence argument. Every vertex belongs to two triangles, since the four neighbors induce a 1-regular graph; each edge is in exactly one triangle. There are six triangles. Make a cubic simple graph H' on these triangles, with each original vertex an edge between its two triangles (no two triangles share two vertices). The original H is L(H'). H' is connected and triangle-free: a triangle of H' would yield a triangle in H different from the triangle at the common endpoint of any two of its edges, violating lambda=1. A cubic triangle-free graph on six vertices is K_{3,3}: the three neighbors of any vertex are independent and each must join both remaining vertices. Hence H is the rook graph.

In the 3-by-3 rook graph every edge lies on two four-cycles sharing only that edge (use the two alternative rows if the edge is in a row, and vice versa). In K_{2,2,2}, for edge uv with u in A and v in B, let u',v' be the other vertices of A,B and w,w' those of C. The cycles u,v,u',w,u and u,v,w',v',u share only uv. In either graph the pointwise product of the two alternating cycle vectors in K is a signed singleton indicator at their unique common edge. This holds for every edge. Thus F_2 is the entire function space, contrary to exactly four eigenvalues and the full Q-ordering. This disposes of K first.

## 6. Symmetric design incidence base

The case ell=1 is already closed by the girth observation. Assume ell>=2. Write W=1^perp in R^v. The t=a_0 or -a_0 base eigenspace consists of pairs (x,Tx), x in W, with T=N^T/t orthogonal from W to W. The other eigenvalue -t has vectors (y,-Ty).

### 6a. Lift first

Within each bipartition class the t-space separates all vertices, since x ranges over W and T is onto W. With ell>=2 there is a four-cycle, so (2) prevents F_2 from excluding K.

If F_2 excludes the other lift, coefficient k+2t-t=k+t>0 in (1) forces
\[
\sum_i x_i z_i y_i=\sum_i (Tx)_i(Tz)_i(Ty)_i
\quad(x,z,y\in W).
\]
In particular the orthogonal map T preserves the cubic sum x_i^3 on the unit sphere of W. We show that its maximizers are exactly the v normalized vectors e_i-1/v. At a maximizer, the gradients of the norm and sum constraints are independent, so each coordinate is a root of a single quadratic (Lagrange multipliers). There must be exactly two values, one positive and one negative. If j coordinates take the positive value, the constraints give a=sqrt((v-j)/(vj)), b=-sqrt(j/(v(v-j))). The cubic sum equals (v-2j)/sqrt(vj(v-j)), strictly decreasing in j for 1<=j<=v-1 (differentiate as a real function of j, or compare the positive and negative halves separately). Hence j=1. Consequently T permutes these maximizers, which span W, so it equals a coordinate permutation P on W. On all of R^v,
\[
N^T=tP+(k-t)J/v.
\]
The matched and unmatched entries differ by t and both are 0 or 1. Thus t=1 or -1. If t=1, the matched entry is 1 and unmatched entry 0, implying k=1, excluded. If t=-1, the matched entry is 0 and unmatched entry 1, implying k=v-1. Relabel to N=J-I, so T is identity on W. The two distinct directed incidence edges (i,j) and (j,i), i!=j, then have the same lifted value x_i+x_j for every x in W, violating F_3. 

### 6b. K first

For either lift W_t, each edge functional is nonzero: its value on x in W is x_i+(N^Tx)_j/t. The vector e_i+N_{*,j}/t is not constant because there are a further neighbor of j and a nonneighbor of j distinct from i (1<k<v). Thus (3) implies
\[
vk-(2v-1)\le vk/2\quad\Rightarrow\quad k<4.
\]
Since ell>=2 and ell<k, we must have k=3,ell=2,v=4. Then H=K_{4,4} minus a perfect matching; relabel left/right by the same four labels so that edges (i,j) exist iff i!=j. For edge (i,j), let p,q be the other labels. The cycles i_L,j_R,p_L,q_R,i_L and i_L,j_R,q_L,p_R,i_L share only the given edge. Products of their alternating vectors yield singleton indicators, again making F_2 the entire function algebra. Contradiction.

This proves the theorem in all cases. For the connected complement, nonprincipal eigenvalues are transformed by theta -> -1-theta while nonprincipal eigenspaces are unchanged. Connectedness ensures no merger with the principal eigenvalue. The adjacency algebras coincide since J is a polynomial in each adjacency matrix, so the same theorem applies.

## 7. Scope and next steps

The full endpoint of the filtration is essential in the separation arguments; no statement is claimed for a weaker definition. The proof is independent of the earlier bicirculant and ordered-arc classifications. Its exclusions cover potentially nontransitive graphs and arbitrary orders in this class, not merely prime order. It is not a classification of all four-eigenvalue Q-polynomial graphs. A natural next step is the finite exceptional root-system families in the known classification of connected regular graphs with four eigenvalues and least eigenvalue at least -2; the present theorem handles their line-graph families without invoking that classification. Need independent nonauthor review and priority check before promotion. No solution of the original conjecture claimed.
