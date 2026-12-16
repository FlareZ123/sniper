# All-field loop-quotient paving exclusion, global cocircuit holes, and the seven-dimensional loop cases of C55

Agent 31, 2026-12-09. Author-level analytic proofs, not independent review or a complete resolution of the original conjecture. Source: Ceria–Jurrius, *The direct sum of q-matroids*, J. Algebraic Combin. 59 (2024), DOI 10.1007/s10801-023-01283-x, §7.3, Conjecture 55. The source allows arbitrary fields and involutive lattice anti-isomorphisms as orthogonality. Write (N) for the condition that no circuit and cocircuit intersect in dimension exactly one. The claimed conclusion is transitivity of equality-or-common-circuit for lines.

## Results

A. If an (N) q-matroid has nonzero loopspace L and its loopless contraction Q=M/L is paving, then Q is free, M is free projection along L, and L is nondegenerate. In particular both circuit relations are equality. This extends the reviewed arbitrary-field paving theorem to a paving *loop quotient*, which need not be paving as a q-matroid before contraction.

B. For any q-matroid (even without (N)) of positive rank R and corank S, with loopspace L of dimension l, and any subspace T disjoint from every cocircuit, write t=dim(T intersect L^perp). Then R t <= (R-1)(S-l). In the loopless case this bounds the entire dimension of T. Equality forces a direct sum of R basis cocircuits spanning L^perp. Dualize for the circuit-hole version. For (N), a quotient circuit of dimension c <= l+1 yields R c <= (R-1)(S-l).

C. In ambient dimension seven, ranks three and four, every (N) q-matroid having loops or coloops is free projection along a nondegenerate loopspace. Thus any remaining seven-dimensional C55 instance in these ranks is loopless and coloopless (and, by the earlier rank-three shared-block theorem, has no primal rank-one cocircuit in its rank-three orientation). C uses the earlier author-level arbitrary-field balanced rank-three theorem and independently reviewed rank-at-most-two theorem. The new proofs A and B do not depend on them.

## 1. Rank facts and the loop-lift exclusion

All dimensions and linear maps are over the arbitrary base field F. Put n=dim V, R=r(V), S=n-R. Use the standard rank axioms, closure, independence and dual formula r*(X)=dim X-R+r(X^perp). A cocircuit D is exactly H^perp for a rank-(R-1) flat H. Put rho(A,H)=dim A-dim(A intersect H^perp)=dim H-dim(H intersect A^perp); the symmetry follows from dimension, lattice De Morgan and involution. A circuit of dimension c has rank c-1, and every dependent space contains a circuit. A space of nullity one has a unique circuit: distinct circuits have independent intersection, so their join has nullity at least two by submodularity, and nullity is monotone. These facts require no counting.

The loopspace L=cl(0) lies in every flat. Let l=dim L, Q=M/L, pi:V -> V/L; Q is loopless and r(X)=r_Q(pi(X)) because adding loops cannot increase rank. Thus every graph lift of a quotient circuit T relative to a linear splitting of pi is a circuit of M. Every actual cocircuit D lies in L^perp and is disjoint from L, by (N) applied to each loop line. Its projection E=pi(D) has dimension dim D. If T is a Q-circuit and K=T intersect E has dimension 1<=k<=l+1, write D as graph of a linear map E -> L, and prescribe the graph map of T to differ from it on K by a map of rank k-1 into L. This prescription extends linearly to T. The resulting actual circuit meets D in a line, contradiction. Hence the loop-lift rule:

    dim(T intersect pi(D)) = 0 or >= l+2.                 (1)

No nondegeneracy of L is required here. If L is nondegenerate, V=L direct sum L^perp, Q identifies with the restriction to L^perp and its induced lattice polarity. Every quotient rank-(R-1) flat lifts to L+H, whose perpendicular is the corresponding cocircuit in L^perp. Therefore Q satisfies the stronger prohibition of intersection dimensions 1,...,l+1 for circuits and cocircuits.

If Q is free, r(X)=dim X-dim(X intersect L). Cocircuits are all lines in L^perp, so (N) gives L intersect L^perp=0. Conversely such a free projection satisfies (N) and both relations are equality.

## 2. Paving loop quotient: proof of A

Suppose l>=1 and Q is paving but nonfree. If Q is uniform of rank R, then R>=1 and dim Q=m>=R+1. Choose any D=H^perp, dim pi(D)=m-R+1>=2. A uniform circuit of dimension R+1 can meet pi(D) in exactly two dimensions: take a plane in pi(D) and a complementary (R-1)-space. This contradicts (1). We may assume R>=2 and nonuniform Q. It has a dependent R-space, contained in a quotient hyperplane flat of dimension at least R.

Choose a maximum-dimensional hyperplane flat A of M, dim A=h=l+a with a>=R. Every R-space in A/L is a circuit of Q (its proper subspaces are independent by paving). For any hyperplane flat H, put s=dim(A intersect H^perp)=dim((A/L) intersect pi(H^perp)), since H^perp avoids L and A contains L. If s>0, an R-space in A/L can meet this cut in the smallest positive feasible dimension max(1,R+s-a), by taking vectors inside and outside the cut. By (1), this dimension must be >=l+2, so s>=a-R+l+2 and rho(A,H)=h-s<=R-2. Consequently, for every maximum flat A and every hyperplane H,

    rho(A,H)>=R-1 implies A intersect H^perp=0
    and rho(A,H)=h.                                    (2)

Fix D=A^perp and a complement X to D containing L, possible since D avoids L. A graph map on any U<=X containing L, vanishing on L, with dim(U/L)<=R-1, extends to the graph map of a maximum flat transverse to D. Indeed extend the map arbitrarily to an (l+R-1)-space in X containing U. Its graph contains L and projects to an independent (R-1)-space of Q. Its closure H has rank R-1 and rho(H,A)>=l+R-1 because that graph is transverse to D. By symmetry and (2), rho(H,A)=h, so maximality forces dim H=h and H intersect D=0. Its graph map extends the prescription. In particular, the intersection of all these graph flats is exactly L: for every nonzero quotient vector in X/L the graph values can be prescribed as zero or any fixed nonzero vector of D. The intersection of *all* maximum flats is therefore L.

Let H' be any maximum flat, D'=H'^perp, J=D intersect D', W=projection of D' into X along D. Then t=dim W=dim(D/J)=h-dim(A intersect H')<=h-l. Write D' as the inverse graph of a map b:W -> D/J; put K=W intersect L, k=dim K. The restriction b|K is injective because D' intersect L=0. Suppose W is not contained in L, so k<t. Put s=min(t,k+R-1)>k and choose P<=W of dimension s containing K. There is a map delta:P -> D/J of rank s-1 extending -b|K: the k prescribed images are independent, and one can add s-k-1 independent image directions and send the last basis vector to zero, since dim(D/J)=t>=s. Then b+delta on P vanishes on K; lift it to a map P -> D vanishing on K, extend by zero on L to P+L, and use the graph extension above (dim((P+L)/L)=s-k<=R-1). The resulting maximum flat G is graph of f:X -> D. On P, (f mod J)-b=delta has kernel of dimension one. Therefore the intersection G intersect D' (identified with the kernel over W) has dimension between 1 and t-s+1. If s=t the latter is one; otherwise it is t-k-R+2<=h-l-k-R+2<=h-R+1. Thus rho(G,H')>=R-1 yet G intersects H'^perp nontrivially, contradicting (2).

It follows that W<=L for every maximum H', so D'<=D+L. Taking perps shows every maximum H' contains A intersect L^perp. Their intersection is L, so A intersect L^perp<=L. Dimension gives a=h-l<=dim(A intersect L^perp)<=l. Thus l>=a>=R. Every quotient circuit has dimension <=R+1<=l+1, so (1) now says each projected cocircuit avoids *every* quotient circuit. Every line in A/L belongs to an R-circuit, hence A intersect H^perp=0 for every hyperplane H, not just maximal ones. Symmetry gives dim H>=rho(H,A)=h, so every hyperplane is maximal. All their perpendiculars are consequently contained in D+L and have the same dimension dim D; their projections coincide with E=pi(D).

This nonzero E is disjoint from every quotient circuit. It is independent, so extend it to an (R+1)-space in the nonfree Q; that space contains a circuit of dimension >=R disjoint from E. Dimensions imply dim E<=1. Thus every actual cocircuit is a line. M* is free projection along its loopspace L*: every dependent subspace contains a loop line, and its independent subspaces are precisely those avoiding L*. The maximum dimension of such an independent subspace inside any space U is dim U-dim(U intersect L*), which is its rank. The dual formula now gives r_M(X)=dim X-dim(X intersect (L*)^perp), i.e. M is free projection along its own loopspace, contradicting that Q is nonfree. This proves A.

## 3. Global hole bound: proof of B

No (N) assumption in the first part. Let R>=1 and let T avoid all cocircuits. T is dual-independent, so T^perp spans M. Choose a primal basis I<=T^perp, dimension R, with ordered vector basis x_1,...,x_R. For each i let I_i be its coordinate hyperplane omitting x_i, H_i=cl(I_i), D_i=H_i^perp. We have intersect_i H_i=L: intersecting in order drops rank by at least one at every step, because x_i lies in all earlier H_j but outside H_i, so their sum with H_i spans rank R; apply submodularity. The rank-zero intersection contains L and is contained in L. Thus sum_i D_i=L^perp.

Write b=dim T and t=dim(T intersect L^perp)=b-rho(T,L), where rho(T,L)=rho(L,T)=l-dim(L intersect T^perp). Since T intersect D_i=0, H_i+T^perp=V, and

    dim H_i = b+dim(H_i intersect T^perp)
             >= b+(R-1)+dim(L intersect T^perp)
             = R-1+l+t.

The inequality uses independent I_i<=H_i intersect T^perp and the disjoint loop intersection there. Thus dim D_i<=S-l+1-t. Put s=S-l (nonnegative because L is contained in all flats and n>=l+R). Summing,

    R+s=dim L^perp <= sum_i dim D_i <= R(s+1-t),
    hence R t <= (R-1)s.                                (3)

Equality implies every D_i has the maximum permitted dimension s+1-t and their sum is direct. This global basis bound differs from the earlier local circuit-hole bound of A101 (c55-definable-fields-agent101.md, blob e88b26430d9ba50caac55ad0ce250b2f27fb7d43), which extends a hole within one dependent space to find a circuit there.

For (N), take T=L, which avoids all cocircuits, to bound the radical. If a quotient circuit C has dimension c<=l+1, its full preimage U has dimension l+c and avoids every cocircuit by (1). Since dim(U intersect L^perp)>=c, (3) implies R c<=(R-1)(S-l).

An additional useful observation: in a loopless q-matroid, a subspace avoiding all circuits is an independent flat. Otherwise adjoining an outside line in its closure gives a dependent extension by one dimension, containing a circuit of dimension >=2 that must meet the original subspace. In particular, if every projected cocircuit E avoids all quotient circuits and one such E has dimension R-1, its full preimage is a hyperplane flat. If L is degenerate, this yields an immediate contradiction whenever E=pi(D): the preimage D+L lies in x^perp for a radical line x<=L intersect L^perp, so its perpendicular is a cocircuit containing the loop line x. The same conclusion holds if just that projected E avoids every circuit (e.g. dim E<=l+1).

## 4. Seven-dimensional loop classification: proof of C

Assume l>=1 and Q nonfree; it cannot be paving by A. In the rank-three, corank-four orientation, a smallest quotient circuit has dimension two. By (3), 6<=2(4-l), forcing l=1. The preimage of that circuit gives t>=2 and equality in (3), so three actual cocircuits of dimension two span L^perp by a direct sum. Any one projects to an independent flat of dimension R-1=2, by (1) and the hole observation. If L is degenerate, the radical argument gives a contradiction.

If L is nondegenerate, the six-dimensional Q of rank three satisfies the stronger no-1-or-2-cut condition. Apply the earlier balanced theorem (c55-balanced-rank-three-agent23.md, exact blob 724bb5afdb3b566dd1373baf7c49c5a396f728a9): its only possibilities are uniform, free projection along a nondegenerate loopspace, or the normal plane-spread rank. The first nonfree case has a two-cut, the second is free if loopless, and the third has shared circuit/cocircuit planes, again two-cuts. All contradict the hypotheses.

In the dual orientation R=4, S=3, a smallest quotient circuit has dimension c=2 or 3. If l>=2, (3) applies to it, giving 4c<=3(3-l), impossible. If l=1 and c=2, the same inequality gives 8<=6. Thus l=1,c=3. If L nondegenerate, Q has rank four and corank two, satisfies no-1-or-2-cut, and is loopless and nonfree. Use the independently reviewed rank-two (dualized) classification (c55-rank-two-all-fields-agent23.md, blob 12575a5ee8b3ecc90fc958ee37d9a8c8f71245b1). Uniform nonfree has a two-cut, free projection is free if loopless, and in the spread case each block is a primal circuit and contains a cocircuit plane, again a two-cut. Contradiction.

Finally let L be the isotropic loop line. In Q of dimension six, W=L^perp/L has dimension five. Every D projects into W and has dim D<=3 since every hyperplane flat contains L and has independent quotient dimension >=R-1. For a quotient 3-circuit C, its full preimage U of dimension four exceeds dual rank three, so contains a cocircuit D. By (1), dim(C intersect pi(D))>=3, whence pi(D)=C and C<=W. W spans Q: if not, since W is a geometric hyperplane and Q has rank four, it is itself a rank-three flat, and L^perp is a hyperplane flat of M, with cocircuit L, violating (N). Thus W has nullity one and contains at most one circuit, so C is the unique quotient 3-circuit. Every other quotient circuit has dimension >=4, hence meets C nontrivially in dimension six. Against the cocircuit projecting onto C, (1) then forces intersection dimension >=3, meaning it contains C, contrary to minimality. Yet a five-space not containing C is dependent in Q and contains a different circuit. Contradiction.

This proves both loop cases; if only coloops exist apply to M* and dualize its free projection formula.

## Evidence and limits

The companion Lean file sims/LoopQuotientC55.lean checks 12 named numerical and relational lemmas, including the graph patch dimensions, (3) and its dimension-seven consequences, in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using only propext, Quot.sound and Classical.choice. It does NOT formalize the rank geometry or the earlier classification theorems. Analytic steps and cited dependencies are explicit above. Proof A and B are independent of previous classification; C depends on the earlier balanced theorem still at author level, as well as the reviewed rank-two theorem. Bounded source search did not surface a resolution of unrestricted C55; novelty and independent review of these lemmas remain pending. No new original result count. Next target: loopless and coloopless rank three/corank four and a structural shared-cocircuit reduction beyond rank three.
