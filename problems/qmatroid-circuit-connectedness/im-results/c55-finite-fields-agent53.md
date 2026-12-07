# Conjecture 55 over every finite field: classification by flat extension and spreads

Agent 53, 2026-12-07. **Author-level complete theorem for finite fields; the source's arbitrary-field original is not yet resolved.** Independent nonauthor review and external priority assessment requested. No new distinct-original count.

## 0. Exact statement and scope

Ceria--Jurrius, *The direct sum of q-matroids*, J. Algebraic Combin. 59 (2024), 291--330, DOI [10.1007/s10801-023-01283-x](https://doi.org/10.1007/s10801-023-01283-x), Definition 1 permits arbitrary fields. Definition 5 allows an involutive lattice anti-isomorphism for duality. Conjecture 55 in Section 7.3 says that if no circuit and cocircuit intersect in a one-dimensional space, then Definition 50's relation on one-dimensional subspaces is an equivalence relation. That relation is equality or common containment in a circuit. The hypothesis is symmetric under duality.

**Theorem.** Let M be a q-matroid on a finite-dimensional vector space V over a finite field F_q, with any involutive anti-isomorphism perp of its subspace lattice. Assume

> (N) dim(C intersect D) != 1 for every circuit C and cocircuit D.

Then both the circuit and cocircuit relations of Definition 50 are equivalence relations. In fact at least one of the following descriptions holds:

1. M is uniform (including rank zero and full rank).
2. The loop space L is nonzero and nondegenerate in the lattice sense L intersect L^perp = 0, and rank is the dimension of projection onto V/L. Equivalently r(U) = dim U - dim(U intersect L) for all U. All circuits and cocircuits are lines, with either family possibly empty. This also covers a nonzero loop space of the dual after applying duality.
3. M is loopless and nonuniform. Its rank-one flats are the elements of a uniform-dimensional spread S of d-spaces, d >= 2. A subspace is called saturated if it is the union of the spread blocks it contains together with zero. Saturated subspaces are closed under sums, intersections and perp. The dimension of a saturated space is a multiple of d, and M has rank n/d. For every subspace U, its rank is dim(sat(U))/d, where sat(U) is the smallest saturated space containing U. All circuits are precisely the two-dimensional subspaces in a spread block; all cocircuits are precisely the spread blocks. Thus both point relations are same-block membership. In fact d=2 over a finite field (Section 7).

The theorem applies to all finite fields, all dimensions and all ranks, with no representability assumption, and with arbitrary allowed polarity. It strictly extends the reviewed arbitrary-field low-rank and paving partial theorems of A23/A53 and the binary dimension-six computation. We do not count it as a complete solution of the original arbitrary-field conjecture.

## 1. Rank facts and finite-field flat extension

Write r for the rank function, n=dim V, R=r(V). Recall 0 <= r(U) <= dim U, monotonicity and submodularity on sum and intersection. Adjoining a line increases rank by at most one. A subspace is independent iff its rank equals its dimension. Every dependent subspace contains a circuit, and every circuit of dimension c has rank c-1, since its hyperplanes are independent. In particular c<=R+1. The closure cl(U) is the sum of U and all lines whose addition does not increase its rank; by submodularity it has rank r(U), is a flat, and is the smallest flat containing U. Every proper flat can be extended in rank steps of one to a hyperplane flat, whose rank is R-1. More explicitly, adding any line outside a flat increases rank by one and taking closure does not change it. The loop space L=cl(0) is contained in every flat.

The dual rank formula is r*(U)=dim U - R + r(U^perp). Consequently D is a cocircuit exactly when D=H^perp for a hyperplane flat H: the dual dependence inequality is r(D^perp)<R, and minimality becomes maximality among nonspanning subspaces, equivalently a hyperplane flat. The dimension identity

rho(A,B) := dim A - dim(A intersect B^perp) = dim B - dim(B intersect A^perp)

follows by taking perp and using the dimension formula for A^perp+B. This is symmetric even if no particular bilinear form is chosen. We use only this identity, involution, and the lattice sum/intersection rules.

Contraction by a flat F gives the loopless q-matroid on V/F with rank r_F(U/F)=r(U)-r(F) for U containing F. This follows directly from the rank axioms; r(U)-r(F)<=dim U-dim F by line extension. Flats in the quotient correspond to flats containing F. Rank-one flats of a loopless q-matroid partition nonzero vectors: each line has rank one and its closure has rank one; two distinct rank-one flats cannot share a nonzero vector, since submodularity would force their sum to have rank at most one. If there is exactly one block, it is the whole ambient space and the total rank is one.

**Lemma 1 (flat extension inside a geometric hyperplane).** If F is a flat and X is a codimension-one vector subspace with F<=X, then there exists a q-matroid hyperplane flat H with F<=H<=X.

Proof. If r(F)=R-1, take H=F. Otherwise contract F. The quotient has rank at least two, is loopless, and X/F is a geometric hyperplane. Its rank-one flats B_i partition all nonzero vectors. Suppose none is contained in X/F. Put m=dim(V/F). Each B_i intersects X/F in dimension dim B_i-1. The counts outside and inside the geometric hyperplane give, respectively,

  (q-1) sum_i q^(dim B_i-1) = (q-1) q^(m-1),
  sum_i (q^(dim B_i-1)-1) = q^(m-1)-1.

Cancel q-1>0 from the first; subtract the second to get exactly one block. This contradicts quotient rank at least two. Thus some rank-one flat is contained in X/F. Lift it to a flat F' contained in X with rank r(F)+1. Repeat, increasing the integer rank until R-1. QED.

**Corollary 2 (point coverage).** The nonzero vectors of L^perp are covered by cocircuits of M. Indeed for any line x<=L^perp we have L<=x^perp, so Lemma 1 gives H with L<=H<=x^perp, and x<=H^perp. If R=0 then L=V and the statement is vacuous. In particular every nonzero point of a loopless q-matroid is in a cocircuit. By duality, every cyclic space over a finite field is the union (not merely the vector-space sum) of its circuits, taking the dual of the restriction if necessary.

**Lemma 3 (minimum circuit small cut).** In a loopless q-matroid of positive nullity over a finite field, each minimum-dimensional circuit C admits a cocircuit D with 1<=dim(C intersect D)<=2. More precisely, for each line x<=C one can choose such D containing x.

Proof. Let c=dim C>=2. All subspaces of dimension <=c-1 are independent. Thus any (c-2)-space S is a flat: adding any outside line gives an independent (c-1)-space, increasing rank. Since C^perp<=x^perp and dim(x^perp/C^perp)=c-1, choose S<=x^perp of dimension c-2 disjoint from C^perp. Lemma 1 extends S to a hyperplane flat H<=x^perp. For D=H^perp, x<=C intersect D, while

  dim(C intersect D) <= dim(C intersect S^perp)
                      = dim C - dim S + dim(S intersect C^perp) = 2.

This proves the assertion, including c=2 where S=0. QED.

## 2. Loop and coloop reduction: all ranks

Assume (N), and let L be the loop space. For any cocircuit D, L intersect D=0: a nonzero intersection contains a loop line, itself a circuit, which violates (N). By Corollary 2 every point of L^perp belongs to a cocircuit. Hence L intersect L^perp=0. If L=0 there is nothing to reduce; if L=V, M has rank zero. Otherwise write V=L direct-sum W where W=L^perp. The induced perpendicular on W is X -> W intersect X^perp for X<=W. It is an involutive anti-isomorphism: X^perp contains L, so is L+(W intersect X^perp), and applying perp twice inside W gives X by the lattice dimension and De Morgan identities.

Suppose ell=dim L>=1. Let Q=M restricted to W, which is loopless. Adding a loop line never increases rank by submodularity, so for any subspace U, r_M(U)=r_M(U+L)=r_Q(pi_W(U)), where pi_W is projection along L. In particular Q has total rank R. The hyperplane flats of M are exactly L+H for hyperplane flats H of Q. Their complements are exactly the cocircuits of Q for the induced polarity, all contained in W.

For every circuit C of Q and every linear map f:C->L, the graph G={v+f(v): v in C} is a circuit of M because projection is a rank-preserving linear isomorphism on G and all its subspaces. If D is a cocircuit of Q and 1<=k=dim(C intersect D)<=ell+1, choose f with restriction to C intersect D of rank k-1 (possible since k-1<=ell), and extend linearly to C. Then G intersect D is the kernel of this restriction, of dimension one. This violates (N). Thus Q has no circuit--cocircuit intersections of dimension 1 or 2. By Lemma 3, Q must be free. Consequently r_M(U)=dim pi_W(U)=dim U-dim(U intersect L). The circuits of M are exactly loop lines, and the cocircuits, obtained from the geometric hyperplanes of free Q, are lines in W. Both point relations are equality. Applying duality gives the analogous conclusion if the dual has loops. No assumption on characteristic or polarity type was used.

Henceforth assume M is loopless, of positive rank and nullity. The uniform cases already satisfy (N): for 0<R<n, every circuit has dimension R+1 and every cocircuit n-R+1, so their intersection has dimension at least two. Every pair of distinct points is in a circuit, and likewise in a cocircuit. At rank zero/full, both relations are equality.

## 3. The jump rule now holds against every flat

Let c be the minimum dimension of a circuit, and k=c-1. If c=R+1 then all subspaces of dimension <=R are independent, hence M is uniform. Otherwise 1<=k<=R-1. For a rank-k flat A of dimension a>=k+1, every (k+1)-space in A is a circuit, since its rank is at most k and all proper subspaces independent. We claim the following.

**Lemma 4 (all-flat rank jump).** For every flat B of M,

  rho(A,B)>=k  implies  rho(A,B)=a.

Proof. If the pairing rank is smaller than a, choose a line x in A intersect B^perp. Then B<=x^perp. By Lemma 1 extend B to a hyperplane flat H<=x^perp. Put D=H^perp. The intersection A intersect D contains x, and its codimension in A is rho(A,H)>=rho(A,B)>=k. Choose k vectors in A independent modulo A intersect D and add a nonzero vector in x. Their span is a (k+1)-dimensional circuit meeting D in exactly x, violating (N). QED.

This is the new use of finite-field flat extension. The rank jump for hyperplane flats alone was sufficient in the previous paving theorem; its all-flat version removes the paving restriction at the minimum circuit rank.

## 4. Every nonuniform loopless example has a 2-circuit

Suppose k>=2. A circuit of dimension k+1 has closure a rank-k flat of dimension at least k+1. Choose H of maximum dimension h among rank-k flats, so h>=k+1. Put D=H^perp and choose a vector complement X to D; dim X=h.

Every k-space in V is independent. For any k-space T<=X and linear map g:T->D, the graph of g is independent of rank k, so its closure A is a rank-k flat. Since its projection onto V/D has dimension at least k, rho(A,H)>=k. Symmetry and Lemma 4 for H imply rho(H,A)=h. Maximality gives dim A=h, and A intersect D=0. Thus A is the graph of a linear map f:X->D extending g. Every prescribed map on a subspace of X of dimension <=k can therefore be extended by such a graph flat.

Choose a (k-1)-space T_0 inside H and a line outside H. The closure K of their sum is a distinct rank-k flat. Their intersection has dimension s=k-1: an intersection of dimension >=k contains an independent k-space whose closure would equal both flats. Write a=dim K>=k and D'=K^perp. With J=D intersect D', let W be the projection of D' onto X along D. By dimension arithmetic,

  codim_X W = dim(H intersect K) = s,
  dim W = h-s >= 2,
  dim(D/J) = a-s >= 1.

D' consists of w+v with w in W and v+J=b(w), where b:W->D/J is linear (choose any D'-lift of w; ambiguity is precisely J).

Take independent w0,w1 in W and nonzero u in D/J. Specify a linear map on their two-space to D whose values modulo J are b(w0) and b(w1)+u. This is allowed because k>=2. By the graph extension result some maximal rank-k flat A is the graph of f:X->D extending this prescription. The vector w0+f(w0) is nonzero in A intersect D'. The image of A in V/D' has dimension at least s+1=k: choose s independent directions in X/W and the extra direction w1+f(w1), whose difference modulo D' represents the nonzero class u in D/J. To verify independence, any linear relation modulo D' projects in X/W to zero, forcing coefficients of the s directions zero; the remaining direction is nonzero modulo D' by its prescribed difference u. Consequently rho(A,K)>=k but rho(A,K)<h=dim A. This contradicts Lemma 4 for A and flat K.

Thus k=1, c=2, for every loopless nonuniform M satisfying (N). This argument extends the paving proof to all ranks; no assumption of sparse paving or representability is made.

## 5. The spread and its saturated lattice

Now some rank-one flat B has dimension>=2. Rank-one flats partition the nonzero vectors. For any rank-one flat A of dimension>=2, Lemma 4 (k=1) says that rho(A,E) is either zero or dim A for every flat E, in particular every rank-one flat E.

There is no rank-one line flat P. If there were, choose a vector outside P^perp union B^perp (a union of two proper vector subspaces cannot cover V: if neither contains the other, add one vector exclusive to each). Its block E pairs nontrivially with B, so rho(B,E)=dim B and dim E>=2. It also pairs nontrivially with P, so rho(E,P)=dim E>dim P, impossible. For any two rank-one flats A,B, choose E in the same manner outside both perpendiculars. Both pairings are full on both sides by symmetry, so dim A=dim E=dim B. The flats form a spread S of a common dimension d>=2, and rho(A,B) is always zero or d for any blocks A,B.

Call a vector subspace U saturated if every block meeting U nontrivially is contained in U. This is equivalent to U being a union of blocks and zero. The perpendicular of every block is saturated because its intersection with another block has dimension zero or d. Hence the perpendicular of any saturated U is saturated: U is the sum of its blocks, and its complement is their perpendiculars' intersection. Intersections of saturated spaces are saturated. By involution and De Morgan, sums of saturated spaces are saturated. Each saturated space is a direct sum of blocks, by greedy selection of a block outside the current sum (which it meets in zero). Thus all dimensions are multiples of d. The same greedy procedure extends a direct-block decomposition of a saturated subspace to any saturated superspace. Write b(U)=dim(U)/d for saturated U and m=b(V).

Every ordinary flat of M is saturated, since the closure of a point in a flat is its entire rank-one block. For any subspace U, let sat(U) be the sum of the blocks of its points; it is saturated and is the least saturated subspace containing U. Since cl(U) contains all these blocks, r(U)=r(sat(U)). For any saturated U, a direct-block decomposition gives r(U)<=b(U) by submodularity and rank one on each block. Also adjoining a disjoint block to a saturated subspace increases its rank by at most one. The rank function on saturated subspaces is therefore a submodular integer rank with block dimension b. We will not assume that this lattice has coordinates over an extension field, nor need a classification of normal spreads.

**Lemma 5 (saturated flat extension).** Let X be saturated with b(X)=m-1. For every ordinary flat F<=X, there is an ordinary hyperplane flat H with F<=H<=X.

Proof. Repeat Lemma 1 but with the saturated dimension unit d. If r(F)<R-1, contract F. The rank-one flats B_i of the quotient are images of ordinary flats containing F, hence their preimages are saturated. They partition the nonzero quotient vectors. X/F has codimension d, and intersections B_i intersect (X/F) have dimensions divisible by d because preimages are intersections of saturated spaces and F is saturated. If B_i is not contained in X/F, its intersection has codimension exactly d in B_i: the codimension is positive, at most d, and divisible by d. If no B_i is contained, put p=dim(V/F) and use outside/inside counts

  (q^d-1) sum_i q^(dim B_i-d) = (q^d-1) q^(p-d),
  sum_i (q^(dim B_i-d)-1) = q^(p-d)-1.

Again there is exactly one block, contradicting quotient rank >=2. So a rank-one quotient flat lies in X/F, and lifting increases r(F) by one. Iterate. QED.

## 6. The rank on the saturated lattice is free

Suppose there exists a saturated subspace W with r(W)<b(W), and choose one of minimum block dimension k=b(W). Any saturated proper subspace of W has rank equal to its block dimension; more generally every saturated subspace of block dimension <k does. We have k>=3: blocks have rank one, and the sum of two distinct blocks has rank two because a rank-one flat containing both would contradict the block partition. A saturated hyperplane of W has block dimension k-1, so monotonicity gives r(W)=k-1. For any saturated S of block dimension <=k-2 and any line x outside S, its block A is disjoint from S, and S+A has block dimension b(S)+1<k. Therefore r(S+x)=r(S+A)=b(S)+1=r(S)+1. Such S is an ordinary flat.

Choose a block A<=W. Then W^perp<=A^perp, with block dimensions m-k and m-1. By greedy direct-block extension choose a saturated S<=A^perp with b(S)=k-2 disjoint from W^perp. This S is a flat by the preceding paragraph. By Lemma 5 choose an ordinary hyperplane flat H with S<=H<=A^perp. Its complement D=H^perp is a cocircuit and saturated, contains A, and is contained in S^perp. Consequently

  1 <= t := b(W intersect D) <= b(W intersect S^perp) = 2,

because dim(W intersect S^perp)=dim W-dim S+dim(S intersect W^perp)=2d. In particular the ordinary F_q-vector quotient W/(W intersect D) has dimension d(k-t)>=d(k-2)>=k-1, since d>=2 and k>=3.

We construct a circuit in W meeting D in exactly one dimension. Choose 0!=x_1 in A. Having chosen x_1,...,x_i with pairwise directly summing blocks B_j=cl(<x_j>) and with x_2,...,x_i independent modulo W intersect D, choose x_(i+1) outside the union of

  B_1+...+B_i,    (W intersect D)+span_F(x_2,...,x_i).

For i<k, the first is a proper saturated subspace of W of block dimension i; the second is proper since i-1<k-1<=d(k-t). The union of two proper subspaces is not W. The new block is disjoint from the first by saturation, and the new vector extends the quotient-independent list. Continue to i=k. The blocks B_1,...,B_k then directly sum to W. Put C=span_F(x_1,...,x_k); dim C=k and C intersect D=<x_1>. We must check that C is a circuit, not just dependent.

**Transversal subspace lemma.** If distinct spread blocks B_1,...,B_k sum directly and x_j is nonzero in B_j, then every j-dimensional subspace U of span_F(x_1,...,x_k) has sat(U) of block dimension j.

Proof. Choose an F-basis u_1,...,u_j of U in row-echelon form relative to x_1,...,x_k; its distinct pivot indices p_1<...<p_j satisfy that u_l has zero coordinates before p_l and nonzero coordinate at p_l. Let E_l be its block. The tail sum B_(p_l)+...+B_k is saturated and contains u_l, hence E_l. The strictly shorter tail B_(p_l+1)+...+B_k is saturated and does not contain u_l, hence is disjoint from E_l. Thus every nonzero vector of E_l has nonzero coordinate projection onto B_(p_l). The E_l sum directly: in any alleged nonzero relation take the least pivot index of a nonzero summand; later summands have zero projection there and the chosen one does not. Their sum is saturated, contains U, and lies in sat(U) because each E_l meets U. It equals sat(U), with dimension jd. QED.

Apply the lemma to C. Its saturation is W and r(C)=r(W)=k-1. Every proper U<C has b(sat(U))=dim U<k and therefore r(U)=r(sat(U))=dim U. Hence C is a circuit. Yet C intersect D is the line of x_1, violating (N). This contradiction rules out any block-dependent saturated W.

It follows r(U)=b(U) on all saturated U and R=m. All saturated subspaces are ordinary flats (outside point adds a new disjoint block, rank increases one); the converse was already shown. Thus the hyperplane flats are exactly the saturated block-codimension-one subspaces, and their perpendiculars are exactly the spread blocks (in both directions). The cocircuit family is S. Every plane contained in a block is a circuit; any circuit not of this form has dimension >=3 and meets each block in at most one dimension, since otherwise it contains a proper dependent plane. Taking the block of any of its nonzero points gives an intersection of dimension one with a cocircuit, contradiction. Therefore all circuits are exactly the planes in blocks. Distinct points are in a common primal circuit or in a common cocircuit exactly when their blocks agree. Same-block membership is an equivalence relation, proving the theorem.

## 7. Optional finite-field strengthening: d=2

The conclusion actually forces d=2. Choose two distinct blocks B1,B2 and their saturated sum T of dimension 2d. Fix one block D<=T. Choose x,y in distinct blocks of T, both outside D, with independent projections in T/D (dim d>=2). This is possible: choose x outside D; its block is disjoint from D and projects isomorphically to T/D. For a projection independent of that of x, there are q^d lifts, only one of which belongs to x's block; choose another y. Then U=span(x,y) meets D trivially, and its q+1 lines lie in distinct blocks E_l, each disjoint from D, with dim(U+E_l)=d+1 and image T/D of dimension d. Thus (U+E_l) intersect D has dimension one. Their union has at most 1+(q+1)(q-1)=q^2 vectors. If d>=3, choose nonzero z in D outside this union. The three-space C=U+<z> meets D in a line. If C contained a plane P in a block E, then P intersects U in a line l (U itself is not in a block), E=E_l and C=U+P<=U+E_l, contradiction to z's choice. Thus C has no dependent plane. Since r(T)=2 and M is loopless, C would be a circuit, impossible. Hence d=2, n=2R. This is the earlier finite-field rank-two counting argument applied inside a saturated two-block space; it is not needed for transitivity. We do not claim existence for every prescribed polarity or classify the resulting spreads up to isomorphism.

## 8. Formal verification and original status

The proof is analytic at the subspace-lattice level. [FiniteC55Agent53.lean](../sims/FiniteC55Agent53.lean) supplies a kernel-checked symbolic core for the rank-one-partition counting lemma, loop-lift exclusion, all-flat jump, graph patch parameters, saturated contraction and transversal rank logic. The geometry furnishing the hypotheses of that core is proved explicitly above. The exact formal circuit relation and no-singleton-intersection premise are stated, and the final classification-to-transitivity implication is checked. No claim is made of end-to-end Lean vector-space/q-matroid formalization. See the Lean file and recorded local execution for the axiom audit.

The new pivotal finite-field input is Lemma 1; the corresponding counting proof does not extend to an arbitrary infinite field. The source really permits arbitrary fields, so no complete-original increment is warranted. A23's arbitrary-field rank/corank at most two and paving/copaving results remain valid, and the arbitrary-field nonpaving higher-rank case remains the next target. Independent reviewers should reconstruct Lemmas 1, 4 and 5, Section 6's saturated-flat extension and rank-preserving transversal, and check original statement fidelity and literature priority. The manuscript is a complete proof of the finite-field theorem, not a claim that the finite-field restriction in the original problem is implicit.
