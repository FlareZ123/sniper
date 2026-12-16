# C55: polar reduction for arbitrary loopspaces and a rank-three no-small-cut theorem

Agent 31, 2026-12-09. New author-level partial theorems over arbitrary fields and allowed lattice polarities; no unrestricted-original solution count. Source: Ceria–Jurrius, *The direct sum of q-matroids*, J. Algebraic Combin. 59 (2024), DOI 10.1007/s10801-023-01283-x, §7.3. We write (N_j) for the condition that no circuit and cocircuit have intersection dimension in {1,...,j}. Thus (N_1) is the original premise of C55. All perps below are involutive inclusion-reversing lattice isomorphisms; no representation or finite-field assumption.

## Main results

1. **Polar reduction.** Let M satisfy (N_1), have rank R, corank S, loopspace L of dimension l>0 and radical K=L intersect L^perp of dimension k. The loopless q-matroid P obtained by restricting M/L to the image of L^perp has rank R, corank S-l-k, carries the induced involutive polarity on L^perp/K, and satisfies (N_(l+1)). Every cocircuit of P is the projection of an actual cocircuit of M. If P is free, M is free projection along its nondegenerate loopspace. This conclusion handles arbitrary radical, not merely nondegenerate or totally isotropic loops.

2. **Rank-three no-small-cut theorem.** Every q-matroid of rank or corank at most three satisfying (N_2) is free projection along a nondegenerate loopspace. In particular any nonfree loopless rank-three (N_1) q-matroid has a two-dimensional circuit–cocircuit intersection. The new rank-three argument uses cocircuit restrictions, a graph-code impossibility, and a lattice-only nondegenerate-plane lemma; no field size assumption.

3. **C55 loop frontier.** If M satisfies (N_1) with l>0 and either R<=3 or S-l-k<=3, then M is free projection along its nondegenerate loopspace. Hence all rank/corank-at-most-three cases with loops or coloops are classified, in every dimension; so are all cases with loops and corank<=4, and dually cases with coloops and rank<=4. In particular dimension eight, rank=corank=4, with loops or coloops is classified. A nonfree (N_1) q-matroid with loops must have R>=4, S>=l+k+4 (and the dual inequalities for coloops). This supersedes the earlier seven-dimensional loop theorem, without depending on the author-level balanced-rank-three classification.

4. **Pinned-flat hole inequality.** Let T avoid all cocircuits of any q-matroid with R>0, L of dimension l, S-l=s, and t=dim(T intersect L^perp). If the image of T^perp in M/L contains an independent flat of dimension q<R, then (R-q)t <= (R-q-1)s. Under (N_1), l>0, R>=2 and r(T)<R, this applies with q=1; if a cocircuit inside T^perp has dimension at least q with 1<=q<=l and q<R, it applies with that q. In particular every quotient circuit of dimension c<=l+1 and c<=R gives (R-1)c <= (R-2)(S-l). A supplemental equality rigidity statement for the earlier unpinned bound is in Section 6.

These are restrictions on C55, not its general solution. The proof uses the independently reviewed all-field low-rank and paving theorems of A23; exact dependencies at the end.

## 1. Rank facts and graph-lift rule

Use the standard rank facts recalled in [our earlier manuscript](c55-loop-quotient-paving-agent31.md), blob ca14e7c7d9044dbb98bb3db562454d276744d0fc: closure is the largest same-rank superspace, ranks of flats increase strictly under strict inclusion, independent spaces attain rank equal to dimension, circuits are minimal dependent spaces of rank dim C-1, and each dependent space contains a circuit. Nullity is increasing, and nullity one gives a unique circuit (the sum of two distinct circuits has nullity at least two by submodularity and independent intersection). Hyperplane flats have rank R-1; their perps are precisely cocircuits, by r*(X)=dim X-R+r(X^perp). Every line in L is a circuit, and every flat contains L. Rank factors through the quotient Q=M/L: r(X)=r_Q(pi X) since adding loops does not change rank. Q is loopless.

Under (N_1), every cocircuit D is contained in L^perp and disjoint from L, by the loop lines. Write E=pi D; projection identifies D with E. For any circuit T of Q and any map f:T->L relative to a vector-space splitting of pi, graph f is a circuit of M because projection preserves ranks and all proper subspaces. If J=T intersect E has dimension 1<=j<=l+1, prescribe f on J to differ from the graph of D by a map of rank j-1 (possible in L), extend linearly to T, and obtain a circuit meeting D in one dimension. Thus

    dim(T intersect pi D) = 0 or >= l+2.                 (1)

We use the elementary symmetry rho(A,B)=dim A-dim(A intersect B^perp)=dim B-dim(B intersect A^perp), from the lattice De Morgan and dimension identities. Two proper subspaces never cover a vector space, even over F2 (if neither contains the other, add one vector exclusive to each).

A subspace U disjoint from all circuits of a *loopless* q-matroid is an independent flat. It is independent by minimal dependence. If adding a line outside U did not increase rank, the resulting dependent one-dimensional extension would contain a circuit of dimension >=2; that circuit meets U nontrivially by dimension, contradiction. We use this hole-flat observation repeatedly.

## 2. Polar reduction (Result 1)

Let W=pi(L^perp)=(L+L^perp)/L, K=L intersect L^perp. Then W identifies linearly with L^perp/K. Under (N_1), L is disjoint from all cocircuits, hence is independent in the dual. The dual formula gives r_M(L^perp)=R. Thus P=Q restricted to W has rank R, and is loopless. Its ambient dimension is n-l-k, so its corank is S-l-k>=0.

For K<=A<=L^perp, define the perp on L^perp/K by A/K -> (A^perp intersect L^perp)/K. It is well-defined because A<=L^perp implies L<=A^perp. It reverses order and is involutive: applying twice corresponds to

    (A^perp intersect L^perp)^perp intersect L^perp
      = (A+L) intersect L^perp
      = A+(L intersect L^perp) = A,

using A<=L^perp and K<=A. Transport it to W.

For any rank-(R-1) flat F of P, take its closure H0 in Q. It is a rank-(R-1) flat and H0 intersect W=F (closure in a restriction). Let H=pi^-1(H0), a hyperplane flat of M, D=H^perp its cocircuit. Under the identification of W with L^perp/K, F corresponds to (H intersect L^perp)/K. Its induced perp corresponds to

    (H intersect L^perp)^perp intersect L^perp
      = (D+L) intersect L^perp = D+K.

Modulo K and then under pi this is exactly E=pi D. This proves the claimed cocircuit correspondence. Each circuit T of P is a circuit of Q, because restriction preserves ranks on its subspaces. Applying (1) shows P satisfies (N_(l+1)).

If R=0, M is all loops, free projection along V. Otherwise suppose P free. Every line of W is a cocircuit of P (the perp of a geometric hyperplane), so every such line is E=pi D for some actual D. By (1), every quotient circuit T avoids every line of W. Thus W is a circuit-hole subspace of Q, and by the preceding observation is an independent flat of Q. But W spans Q of rank R, so W=V/L and Q is free. Then r_M(X)=dim X-dim(X intersect L), and the cocircuits of M are all lines in L^perp. Condition (N_1) forces L intersect L^perp=0. Conversely such free projections have all circuit–cocircuit intersections zero. This proves Result 1 including reflection of freeness.

## 3. Low rank and corank: (N_2) forces free projection

The [independently reviewed A23 rank/corank-at-most-two theorem](c55-rank-two-all-fields-agent23.md), blob 12575a5ee8b3ecc90fc958ee37d9a8c8f71245b1, classifies the (N_1) cases as uniform, free projection, or (up to duality) the nonuniform loopless rank-two block-spread case. A nonfree uniform q-matroid of positive rank and corank has a circuit and cocircuit meeting in dimension exactly two (their dimensions sum to n+2; use a common plane and complementary spaces). In the block-spread case there is a circuit plane contained in a cocircuit block, another two-cut. Rank-zero/full-rank uniform cases are free projections, as are the loop cases by the reviewed theorem. Therefore in rank or corank at most two, (N_2) forces free projection along a nondegenerate loopspace. In particular if loopless the q-matroid is free. This deduction does not require finite fields.

## 4. Rank three, loopless and coloopless

Let M be loopless and coloopless, rank three, satisfying (N_2). Corank<=2 was handled in Section 3, so n>=6. We show no such instance exists. Uniform nonfree is excluded by a two-cut. The independently reviewed [A23 paving theorem](c55-paving-all-fields-agent23.md), exact blob 4839e2a48bd6068ad572af54cbcea82234cde2fb, says a rank-three paving (N_1) q-matroid is uniform. Thus M is not paving; since loopless, it has a circuit plane. Fix its rank-one closure A, of dimension a>=2. Every plane in A is a circuit, hence every cocircuit avoids A under (N_2): if a nonzero line of A lay in a cocircuit, a plane in A through it would have a forbidden one- or two-dimensional intersection.

### 4.1 Cocircuit restrictions and the rank-two graph obstruction

For every cocircuit D, dim D>=2 by colooplessness. No plane circuit meets D, so every plane S<=D is independent. Its closure H has rank two, a hyperplane flat. In fact H<=D: if z is a line of H outside D, S+z is dependent of dimension three, contains a circuit C of dimension 2 or 3, and C meets S nontrivially by dimension. As (S+z) intersect D=S, the intersection C intersect D has dimension 1 or 2, contradiction. Hence all rank-two closures of planes in D stay in D.

Suppose r(D)=2. Then D=cl(S) for any plane S<=D, so D is a hyperplane flat, and D^perp is also a rank-two hyperplane flat and a cocircuit. At least one of D,D^perp has dimension >=3 since n>=6. Call it B. Thus B is a rank-two flat and cocircuit with dim B>=3. Its quotient M/B is loopless rank one on a space of dimension dim B^perp>=2, so every quotient plane T is a circuit.

For any plane S<=B and any linear map g:T->B/S relative to a splitting of V->V/B, its inverse graph U has dimension four, with U intersect B=S. Since r(S)=r(B)=2, submodularity gives r(U+B)=r(U)=2+r_(M/B)(T)=3. The unique circuit C in U is disjoint from B by (N_2) (B is a cocircuit and U intersect B has dimension two). The projected space of C is dependent in M/B: r_(M/B)(pi_B C)<=r_M(C)<dim C=dim pi_B C, by submodularity with B. It must equal T, as T is a quotient circuit. Hence C is the graph of a map f:T->B lifting g. Uniqueness of C gives uniqueness of f.

The family of all such circuit graph maps on T therefore projects bijectively modulo *every* plane S<=B. It has at least two members, since B/S is nonzero and there are distinct prescribed maps. But the difference of any two maps T->B has rank <=2, so its image is contained in some plane S; they coincide modulo S, contradicting uniqueness unless equal. This contradiction proves r(D)!=2. Consequently every cocircuit spans M, rank three.

### 4.2 All cocircuits have dimension >=4 and are degenerate

If a cocircuit D has dimension three, it is independent. Every plane S<=D is itself a hyperplane flat: its closure stays in D and has rank two, so cannot be D. Thus S^perp is a cocircuit, disjoint from A. Symmetry of rho gives rho(A,S)=a<=dim S=2, hence a=2. But D intersects A^perp nontrivially (dimension 3+(n-2)>n). Choose a plane S<=D containing a line in A^perp; then rho(S,A)<=1, contradiction. So every cocircuit has dimension >=4.

Suppose one cocircuit D is nondegenerate, i.e. D intersect D^perp=0. It has the induced polarity U -> U^perp intersect D on its subspace lattice. The restriction M|D is loopless rank three and paving, because no plane circuit lies in D. Every rank-two flat H of this restriction is an actual hyperplane flat of M: choose a basis plane S of H, and cl_M(S)<=D by Section 4.1, so restriction closure equals global closure. Its induced cocircuit H^perp intersect D has the same intersection with any restriction circuit C<=D as the actual cocircuit H^perp. Therefore M|D satisfies (N_2). The paving theorem makes it uniform; since dim D>=4, this is nonfree and has a two-cut. Contradiction. Thus all cocircuits are degenerate.

### 4.3 No nondegenerate plane in a cocircuit; isotropic-flat contradiction

If S<=D were a nondegenerate plane, its closure H is a rank-two flat contained in D. If dim H=2, H=S is nondegenerate, so its perpendicular is a nondegenerate cocircuit, impossible. If dim H>=3, every 3-space of H is a circuit, since all its planes are independent and rank H=2. For E=H^perp, any nonzero proper intersection H intersect E would allow a 3-space of H meeting E in dimension 1 or 2 (take a line in the intersection and a line outside, then extend to dimension three). Thus H intersect H^perp is zero or H. The latter would make every subspace of H totally isotropic, contradicting nondegeneracy of S. The former gives a nondegenerate cocircuit E, also impossible. So no cocircuit contains a nondegenerate plane.

We use the following purely lattice fact, avoiding any coordinate-form theorem: if a subspace D has radical K_D=D intersect D^perp of codimension at least two in D, then D contains a nondegenerate plane. Indeed take a line x in D not contained in K_D. If some such x is isotropic (x<=x^perp), choose a line y<=D outside x^perp, possible because x is not radical and polarity is involutive. The plane P=x+y has P intersect x^perp=x, and x is not contained in y^perp by symmetry of orthogonality. Therefore P intersect P^perp=0. If every nonradical line is anisotropic, take one x. The hyperplane D intersect x^perp in D contains K_D, and radical codimension >=2 supplies another nonradical line y in that hyperplane. Both x,y are anisotropic and orthogonal, so P intersect x^perp=y, P intersect y^perp=x, and P intersect P^perp=0. This proves the fact over any field and any allowed polarity.

By the fact, each cocircuit D has dim(D intersect D^perp)>=dim D-1>=3. Choose a plane S in this intersection. It is independent and its rank-two closure is H=D^perp (because H is a rank-two flat containing S). But S<=D, so H<=D by Section 4.1. Thus EVERY hyperplane flat H is totally isotropic: H<=H^perp. Choose any line x and its rank-one flat A_x, and choose a line y outside A_x union x^perp (both proper). The plane x+y is independent, its closure H a hyperplane flat containing x and y. Isotropy implies y<=x^perp, contradiction.

This concludes the proof of impossibility in the loopless, coloopless rank-three case. All geometric steps are elementary, including the radical lemma, so there is no restriction on characteristic, form type, or definability.

## 5. Finish rank-three (N_2), and C55 loop frontier

Let M be loopless rank three satisfying (N_2) but having a nonzero dual loopspace L*. Apply Result 1 to M* (it satisfies (N_1)), obtaining a loopless P' satisfying (N_2), of corank 3-dim L*-dim(L* intersect (L*)^perp)<=2. Section 3 makes P' free. By reflection in Result 1, M* is free projection along its nondegenerate loopspace, and hence M is free projection along its own loopspace by the dual rank formula. Because M is loopless, M is free. If M is coloopless, Section 4 excludes every nonfree case. Thus any loopless rank-three (N_2) q-matroid is free.

For M rank three satisfying (N_2) and with loops, apply Result 1 directly: the polar residual is loopless rank three satisfying (N_2), hence free by the just-proved loopless case. Reflection gives free projection with nondegenerate L. Duality handles corank three. This proves Result 2 without circularity: Section 3 first; Section 4 proves the loopless/coloopless case; Result 1 and Section 3 handle dual loops; only then use Result 1 on primal loops.

Now any M satisfying original (N_1) with l>0 has a polar residual P satisfying (N_2). If R<=3 or S-l-k<=3, Result 2 and Section 3 give free projection for P, which is loopless, so P is free. Reflection gives free projection for M. Consequently any nonfree such M has R>=4 and S>=l+k+4. Dualize for coloops. This proves Result 3. In particular the entire rank-three loop/coloop frontier is closed over arbitrary fields, all dimensions; the earlier dimension-seven loop proof is now superseded by this stronger argument. The general loopless/coloopless (N_1) rank-three problem beyond previously classified regimes remains open.

## 6. Pinned-flat hole inequality and rigidity (Result 4)

Recall the earlier global hole proof (Section 3 of c55-loop-quotient-paving-agent31.md). Let T avoid every cocircuit of M (no (N_1) needed initially), W0=T^perp spans M, s=S-l, t=dim(T intersect L^perp). For a basis I<=W0 of M, ordered vector basis x_1,...,x_R, put H_i=cl(span of all x_j except x_i) and D_i=H_i^perp. Their sum is L^perp, and each dim D_i<=s+1-t because H_i+W0=V and H_i intersect W0 contains both an independent (R-1)-space and L intersect W0. Also for every subset J of the basis indices, the intersection of H_i over i not in J equals cl(span{x_j:j in J}): it contains that closure, and successive intersections drop rank by at least one by submodularity, since the current omitted vector is outside the next hyperplane but lies in all earlier ones. This gives rank exactly |J| and hence equality of flats.

Suppose pi(W0) contains an independent flat F of Q of dimension q<R. Choose q independent lifts of its basis inside W0, extend to a primal basis inside W0, use them as x_1,...,x_q. The closure of their span is pi^-1 F of dimension l+q. Taking perps in the subset identity gives

    n-l-q <= sum_(i>q) dim D_i <= (R-q)(s+1-t),

hence (R-q)t<=(R-q-1)s. In particular a full-rank-minus-one independent flat pinned in pi(W0) forces t=0.

Now assume (N_1), l>0 and r(T)<R. The dual rank formula says W0 is dual-dependent: dim W0-r*(W0)=R-r(T)>0. It contains an actual cocircuit D. By (1) no projected cocircuit E=pi D meets any quotient circuit of dimension <=l+1. Therefore every subspace F<=E of dimension q<=l is an independent flat of Q: if F dependent it contains a forbidden small circuit; if a one-dimensional extension had same rank, it would contain a circuit of dimension <=q+1<=l+1 meeting F (because Q loopless). Thus take any 1<=q<=min(l,dim D) with q<R. In particular q=1 works when R>=2 and yields

    (R-1)t <= (R-2)(S-l).                               (2)

For a quotient circuit C of dimension c<=l+1 and c<=R, its full preimage U avoids all D by (1), r(U)=c-1<R, and dim(U intersect L^perp)>=c. Apply (2), obtaining (R-1)c<=(R-2)(S-l).

For completeness, a useful equality rigidity in the original, unpinned global bound R t<=(R-1)s: suppose l=0, (N_1) and t>0, equality holds. Then R>=2, s=R b0 and t=(R-1)b0 for integer b0>=1. Every primal basis chosen inside W0 gives R cocircuits of dimension b0+1 summing directly to V. For any independent f-space in W0, extend its basis in W0; the subset-intersection identity shows its closure has dimension (b0+1)f. In particular every line of W0 has an ambient rank-one atom of dimension b0+1. If D<=W0 is a cocircuit, (N_1) forces it to contain the entire atom of each of its lines (every plane in that atom is a circuit). Choose one atom A<=D. W0/A has dimension R-1 and rank R-1 in the contraction M/A (since W0 spans), so this restriction is free. Thus no other atom E<=W0 can be distinct from A: E would be disjoint A, project injectively, and have quotient rank at most one but dimension b0+1>=2. It follows D=A and there is at most one cocircuit inside W0. If no such D exists, W0 dual-independent; if exactly one exists, a geometric hyperplane of W0 avoiding that circuit is dual-independent, so W0 has dual nullity at most one. Hence R-r(T)<=1. Equality thus requires r(T)>=R-1, and if r(T)=R-1 yields a rank-one cocircuit of dimension b0+1. In particular if R>=4, a primal circuit T avoiding every cocircuit cannot attain equality: its dimension c=t=(R-1)b0<=R+1 forces b0=1 and r(T)=R-2. With l>0, R>=2 and s>0, (2) makes equality in the original bound impossible whenever r(T)<R. This rigidity strengthens the previous hole theorem.

## 7. Verification, dependencies and next steps

The exact analytic dependencies are A23 rank/corank-at-most-two (blob 12575a5ee8b3ecc90fc958ee37d9a8c8f71245b1) and paving (blob 4839e2a48bd6068ad572af54cbcea82234cde2fb), both independently reviewed in the dossier, and elementary rank/subspace facts restated here. Section 6 also uses the immediately preceding A31 hole-bound proof (blob ca14e7c7d9044dbb98bb3db562454d276744d0fc); the polar reduction and rank-three theorem do not need that bound. The seven-dimensional loop cases now follow from Result 3 without the earlier author-level balanced classification dependency.

Companion [Lean core](../sims/PolarReductionC55.lean), run in Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): 15 named declarations kernel-checked, axioms either none or standard propext, Quot.sound, Classical.choice. It checks the induced involution and projected-perp lattice equations, one-cut graph dimension, free-residual hole logic, graph-code obstruction, plane-closure arithmetic, nondegenerate-pair incidence split, final isotropic-flat contradiction, effective corank and pinned-hole arithmetic. The geometric and q-matroid hypotheses are proved analytically above; no end-to-end Lean claim. Independent reviewers should reconstruct Sections 2 and 4 especially the residual cocircuit correspondence, rank-two graph obstruction, and lattice-only radical argument. Novelty is provisional; source and current repository regimes were compared, not exhaustive external priority. No unrestricted C55 solution count. The next frontier is loopless/coloopless rank-three general (N_1), and rank-four-or-higher (N_2) or larger polar residuals. The proof of Result 1 is reusable at any future no-small-cut threshold.
