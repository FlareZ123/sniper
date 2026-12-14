# Unrestricted triangle blow-ups: exact frontier through excess two, counterexample at excess three

Agent 19, 2026-12-14. **Complete author-level disproof of the unrestricted block-contiguous companion; independent review and external priority pending.** This is not a second count of Wang–Yang–Lu's already verified original C1.15.

## Results

Write tmr for minimum symmetric GF(2) decycling rank (free diagonal and arbitrary target vertex order), inv for inversion number, and rho(T)=min_{S subset V(T)} (|S|+tmr(T-S)). Let n=|V(T)|. A43's block-contiguous theorem gives minimum block-contiguous rank/inversion number n+rho(T).

1. If an arbitrary decycling matrix M of T[C3] has rank k, let E be the block-even subspace, d=rank(M(E,-)), r=rank(M|E), s=d-r, delta=d-n and g=k-d-s. These are nonnegative. If s<=1 or delta=0, then rho(T)<=k-n.
2. Consequently for every T, tmr(T[C3])<=n+2 iff rho(T)<=2 iff inv(T[C3])<=n+2. Both unrestricted optima equal n+rho(T) when rho(T)<=2.
3. For the explicit ten-vertex tournament below, rho(T)=4, yet tmr(T[C3])=inv(T[C3])=13. The block-contiguous optimum is 14. Thus unrestricted interleaving really improves the optimum, beginning at excess three.

The proof of (1) is analytic for all n. The finite lower bound rho(T)>=4 in (3) is an exact exhaustive computational proof with the self-contained algorithm and short reproducible Python checker below. Explicit binary labels verify the upper bound. A strict Lean completeness proof and certificate are being developed separately; this checkpoint does not claim that their complete finite kernel replay has finished.

## 1. Matching graph of a decycling order

Use the notation of [the one-excess proof](one-excess-state-walk-agent19.md), blob f39d146ef0cbe90e255cb2590af04517d086b553. Let W=V/rad(M) with its nondegenerate symmetric form, U=image(E), R=U intersection U^perp. Then dim U=d, dim R=s, dim U^perp/R=g. The earlier triangular pairing proves d>=n.

Number the 3n events in the chosen total order from 0 to 3n-1, and number their boundaries 0,...,3n. In each triangle let a,b,c be its increasing events, t the common backward bit on ab and bc (ac has bit t+1), and u=Maa+t, v=Mbb+t, w=Mcc+t.

For an arbitrary coefficient vector alpha on the events, denote its local coefficients by A_i,B_i,C_i and block parity by beta_i=A_i+B_i+C_i. Let sigma_j be the prefix sum before event j, including sigma_0=0 and sigma_3n=sum beta_i. Write D_ij=1 if the base arc is j->i, for i!=j, and D_ii=0. The value of M(alpha,-) at the three events of block i, in order, is

    sigma_a+C_i+u A_i+t_i beta_i+(D beta)_i,
    sigma_b+A_i+v B_i+t_i beta_i+(D beta)_i,
    sigma_c+B_i+w C_i+t_i beta_i+(D beta)_i.

This follows from the uniform base arc between blocks: the backward bit equals D_ij plus the indicator that the other event precedes the current one. At b and c the current-block terms in the prefix cancel the appropriate internal terms.

M(alpha,E)=0 iff the three local values agree, or equivalently

    sigma_a+C_i+u A_i = sigma_b+A_i+v B_i
                        = sigma_c+B_i+w C_i = h_i.

At event a designate its boundary a_s=a+u and a_o=a+1-u, and analogously b_s=b+v,b_o=b+1-v,c_s=c+w,c_o=c+1-w. The preceding equalities are equivalent to three boundary equations

    sigma_(a_s)+sigma_(b_o)=beta_i,
    sigma_(b_s)+sigma_(c_o)=beta_i,
    sigma_(c_s)+sigma_(a_o)=beta_i.

Indeed sigma_(a_s)=h_i+C_i, sigma_(b_s)=h_i+A_i, sigma_(c_s)=h_i+B_i; the other endpoint differs by the event coefficient. Conversely these equations imply the actual parity A_i+B_i+C_i=beta_i by summation and imply equality of the three h_i expressions.

Make an undirected multigraph on the boundary indices with those three matched edges per block, each labelled i. Internal boundaries have degree two (loops counted twice) and the two terminal boundaries degree one. Thus there is one path from 0 to 3n and some cycles, including possible loops and doubled edges. Let c0 be the number of cycles. For beta=0, solutions are arbitrary constants on the cycles and zero on the path. Since prefix sums with sigma_0=0 are in bijection with alpha, the radical of M|E has dimension c0=2n-r.

Let Z be the c0-by-n binary matrix with entry Z_Ci equal to the parity of the number of edges labelled i on cycle C. The boundary equations are solvable for given beta iff Z beta=0: integrate along each component; cycle consistency is precisely zero parity. Path endpoint automatically equals total beta, since the total weight over all edges is sum beta_i and every cycle has zero weight. For beta=0, h_i equals the sum of the three component constants corresponding to its matched edges (one endpoint from each, e.g. sigma_(a_s)+sigma_(c_s)+sigma_(c_o)). Thus the external pairing map of rad(M|E) is Z^T, of rank s. In particular rank Z=s.

The component hypergraph with a vertex for each path/cycle component and a triple of component incidences per block is connected. Each chronological event joins its two boundary components, both belonging to its block's triple, and the original chronological boundary path visits every boundary. This proves connectivity even with repeated component incidences.

## 2. Component word and forest surgery

For any set I of surviving base vertices, put beta=gamma=0 off I and restrict to B_I={beta supported on I: Z beta=0}. Choose alpha with block parity beta and M(alpha,E)=0, and likewise alpha' for gamma. Their images in U^perp/R are well-defined independent of the choices, because differences lie in E and pair zero with E. Their pairing is

    gamma^T (D+diag(t)) beta + sum_i gamma_i h_i(beta),

a symmetric form on B_I of rank at most g.

Orient and start each cycle arbitrarily and orient the path from boundary 0. Read their matched-edge labels as words, erasing labels off I. For a word X define beta(X)=sum of beta_i over its occurrences and F_X(gamma,beta)=sum_{p<q} gamma_(X_q) beta_(X_p). Prefix integration gives h_i as the sum of the prefixes at its three matched edges, up to a diagonal multiple of beta_i and component-constant terms. The latter vanish after pairing with gamma in B_I. Thus the quotient pairing on B_I is the restriction of

    gamma^T (D+diag(t')) beta + sum_components F_X(gamma,beta).       (1)

Cycle words have total beta and gamma zero, so rotations of a cycle preserve F_X on B_I, and concatenation with other words gives no cross term if a zero-total word is moved across them. All formulas allow an irrelevant diagonal change.

Call a block a repeat-edge block if exactly two of its matched edges belong to one component C and the third to a distinct component D. Regard it as an undirected edge C-D, with parallel edges allowed. Suppose I is a set of such blocks forming a forest. We can replace their three occurrences apiece by one, preserving (1) on B_I up to a diagonal form, as follows.

Process any edge i of the forest. Its two components are still distinct after earlier edge contractions, and the two same-component occurrences of i are still together. At least one component is a cycle.

* If C is a cycle, rotate its word to i X i Y. Write D's word as U i V. Since beta(X)=beta(Y) and gamma(X)=gamma(Y), replace the two components by U X i Y V, of D's type (path or cycle). The difference of prefix forms is gamma_i beta_i: expand the cross terms of i X i Y and X i Y, and note the total of X i Y equals that of i on B_I.
* If C is the path, D is a cycle; rotate D to i X and write C as U i Y i V. Now beta(X)=beta_i and gamma(X)=gamma_i. Replace by U X Y i V. Again the difference of prefix forms is gamma_i beta_i: the original i Y i contributes gamma(Y) beta_i+gamma_i beta(Y)+gamma_i beta_i, and i X contributes gamma(X) beta_i; the new X Y i contributes gamma(Y) beta(X)+gamma_i(beta(X)+beta(Y)). Outer U,V terms agree by equal total weights.

A merged cycle still has zero total; a merged path is still the unique path. No other selected block loses an occurrence. Because a forest never joins already contracted vertices, all steps are valid. At completion each selected label occurs once. Concatenate the remaining cycles then the path, giving a total base order of I. Its ordinary backward matrix off-diagonal is D_ij+1[j precedes i]. By (1) and the surgeries, there is a choice of its free diagonal whose restriction to B_I has rank at most g. Extending a symmetric form from a subspace of codimension rank(Z|I) increases rank by at most twice that codimension (extend a basis, add rows and columns). Therefore

    rho(T) <= n-|I| + g + 2 rank(Z|I)                            (2)

for every such forest I. This is a general, nonasymptotic bound, independent of the base size.

## 3. Exactness for s=0 or s=1

If s=0, every block has even incidence on every cycle. Its triple is all on the path, or consists of two edges on one cycle and one on the path. Every cycle contains such a repeat-edge block. Choose one per cycle; these are a star forest of c0 distinct blocks, with rank(Z|I)=0. Formula (2) gives rho<=n-c0+g=delta+g=k-n.

If s=1, all nonzero columns of Z equal one nonzero vector z with support size ell<=3.

* ell=1: every triple has a repeated component, because three distinct components include at least two cycles. Connectivity of the component hypergraph implies that the repeat-edge multigraph is connected (all-same triples connect nothing). Choose a spanning tree of c0 blocks. By (2), rho<=n-c0+g+2=k-n.
* ell=2: all nonzero columns correspond to triples with the path and the two support cycles, all distinct. Every cycle outside the support has a zero-column repeat block connecting it to the path. Select one per outside cycle. Formula (2) gives rho<=n-(c0-2)+g=k-n.
* ell=3: nonzero triples use exactly the three support cycles. Every outside cycle again has a zero-column repeat block to the path. Connectivity additionally forces some zero-column repeat block connecting at least one of the three support cycles to the path (otherwise the support is isolated). Select one per outside cycle and one such support block, all distinct, with rank(Z|I)=0. Formula (2) gives rho<=n-(c0-2)+g=k-n.

Here k-n=n-c0+2s+g follows from c0=2n-r and k=r+2s+g.

## 4. Exactness for delta=0 (all s)

Use the state-walk lemma of the one-excess proof. K=ker(M(E,-)) has dimension n, and its coefficient functionals p_i,q_i obey q_i=S+u_i p_i at the first event, with S in the span of earlier p's. The p_i span K*, hence are independent. Each triangle of states is introduced at the currently visited state S and has vertices S,p_i,S+p_i. If S=0 it attaches a fresh spoke P=p_i with a loop at P; otherwise it attaches a triangle with two fresh vertices. Freshness follows by independence of p_i. The state graph is therefore a tree of attached triangles/degenerate root triangles, meeting previously introduced graph only at their attachment vertex. Root triangles attach at 0.

The chronological walk uses each edge exactly once and starts/ends at 0. Every attached branch must be completely traversed between its first entering edge and last exiting edge: its only connection to the rest is its attachment vertex, and the two incident nonloop edges of the attaching triangle are exhausted by entry/exit. Inducting on the attachment tree gives nested or disjoint excursions. Thus each triangle's own three events are consecutive except for whole descendant excursions inserted in its gaps; no two distinct triangles have interlacing edges.

For a nonzero attachment, a_i must enter one fresh state, b_i go to the other, c_i return to the attachment; the explicit state equations force u_i=v_i=w_i=1. For a root, a_i takes 0 to P; the loop at P must be b_i (otherwise returning to 0 at b_i leaves c_i unreachable), so u_i=w_i=1, v_i arbitrary. On the block differences x_i=e_a+e_b,y_i=e_b+e_c, the local restriction is [[u+v,v+1],[v+1,v+w]]. All cross-block restriction pairings vanish: nested child excursions lie entirely in one gap of the parent, and every outside block has even-sum differences. Thus nonzero-attached blocks have local rank zero, roots rank one if v=0 and zero if v=1. Since r=n-s, precisely s blocks have rank zero.

Delete those s blocks, leaving disjoint root blocks with rank-one local lines. Peel off these n-s mutually orthogonal nondegenerate lines in W. Each line pairs zero with every other surviving block, so surviving representative cross pairings are unchanged. The residual nondegenerate space has dimension 2s+g. The radical R of U, of dimension s, is generated by images of differences of the rank-zero blocks and local rank-one radicals x_i+y_i. All pair zero with every surviving vertex: for zero blocks this follows from disjoint/nested excursions with no surviving root strictly inside one of their gaps, and for x_i+y_i the local pairings with its own vertices vanish (x and y rows are both (1,0,1)); other surviving roots are disjoint. The remaining representative images therefore lie in R^perp, and their Gram matrix descends to R^perp/R of dimension g. This is a decycling matrix of the surviving base in root order. Hence rho<=s+g=k-n.

## 5. Exact frontier through excess two

For k<=n+2 we have delta+s+g=k-n<=2. If s<=1 use section 3; if s=2 then delta=g=0, use section 4. Thus rho(T)<=k-n for every decycling rank at most n+2. The A43 block-contiguous upper construction gives inv(T[C3])<=n+rho(T); tmr<=inv. These inequalities imply all assertions (2) of the introduction, including exactness at n,n+1,n+2. The result is not conditional on computational evidence.

## 6. Explicit strict interleaving counterexample

Number the base vertices 0,...,9. Write two-bit integers as vectors in F2^2 and set

    z = [3,1,1,1,1,2,2,2,2,2]
    b = [3,0,2,1,0,2,1,2,3,2].

Orient i->j for i!=j iff 1[i<j]+z_i dot b_j+b_i dot z_j=1 (binary arithmetic). Its outgoing-neighbor bitmasks, bit j indicating i->j, are

    [748,693,336,678,681,900,58,836,603,68].

The symmetric matrix with entries z_i dot b_j+b_i dot z_j has rank at most four, giving rho(T)<=4. The exhaustive certificate in section 7 proves rho(T)>3, hence rho(T)=4.

Use triangle vertices 3i+l (l=0,1,2). All regular factors i>=1 have cyclic local orientation 0->1->2->0; factor 0 uses its reverse, still a directed triangle. The target order interleaves factor 0:

    0, (all vertices of blocks 1,2,3,4 in natural order),
    1, (all vertices of blocks 5,6,7,8,9 in natural order), 2.

Explicit thirteen-bit labels, indexed by natural vertex number, are

    [18,17,30,25,6,25,41,9,41,69,5,69,134,6,134,
     279,23,279,539,27,539,1047,23,1047,2068,20,2068,4119,23,4119].

For every distinct pair, XOR of their original arc indicator and dot product of labels equals the forward indicator in the displayed order. This can be checked directly by the script. The construction is also transparent: in the first five coordinates let x=3,f=6,y=15,g'=24, with x.f=y.g'=1, all other pairings including self zero. The anisotropic vector 31 is orthogonal to these four. Give regular block i common component z_i[0] f+z_i[1] g'+b_i[0] x+b_i[1] y and an independent orthogonal local unit on its first and last vertices; use 31 for block 1 and bits 5,...,12 for blocks 2,...,9. For block 0 take its common component a=f+g'+x+y, then a,a+x,a+x+y. These differences give exactly the two gap-dependent cross-order changes, and its local backward pattern is (1,1,0). Thus 13 actual inversions suffice. By section 5, rank<=12 would imply rho<=2, contradiction. Therefore unrestricted tmr=inv=13, while the block-contiguous optimum n+rho=14.

## 7. Exact finite lower certificate

[verify-interleaving-agent19.py](../sims/verify-interleaving-agent19.py) uses only the Python standard library. To test rank<=k on an induced tournament, a decycling symmetric binary matrix of rank r<=k is represented by Gram labels in a nondegenerate symmetric r-dimensional space. Such a form is either alternating (hyperbolic planes) or nonalternating (ordinary dot product up to isometry). For r<=3 the relevant finite cases are: dot product in dimension 0 or 1 for k=0,1; dot product in dimension 2 or the hyperbolic plane for k=2; dot product in dimension 3 for k=3 (the alternating plane embeds in it via 110,011). Lower-dimensional dot products pad with zero. These classifications follow by splitting anisotropic lines, and splitting alternating hyperbolic planes; H+I1 is isometric to I3 using 110,011,111.

Given a target Gram form, the algorithm assigns vertices in their proposed forward order, with a set D_v of feasible labels at each remaining vertex. Initially all labels are possible. Choosing the first remaining vertex v and its label a forces gram(a,b)=1[w->v] for every remaining vertex w, so intersect D_w with that condition and remove v. If any domain becomes empty, reject. Otherwise exhaustive branching over all (v,a) covers every possible order and labeling. A safe choice is one whose constraints hold for every label currently in every remaining domain: if any completion exists, restrict that completion to vertices other than v and use the safe pair first. Its compatibility with the rest is guaranteed, and prior constraints are already encoded in domains. Thus taking a single safe choice instead of branching preserves feasibility. The recursion decreases the number of remaining vertices, is exact in both directions, and never uses numerical approximation. A no-instance certifies absence of every Gram decycling matrix of the specified form and rank bound.

For each deletion set of size d=0,1,2,3, test k=3-d with the complete list of forms above. All fail, in counts 1 (dot3), 20 (dot2 and hyperbolic for ten deletions), 45 (dot1), 120 (dot0). The script additionally checks that all outgoing masks match the z,b formula, that the order is a permutation, every label fits 13 bits, and all 870 ordered distinct pairs satisfy the inversion certificate. An independently implemented C++ domain search also found no cost<=3. The lower certificate is an exact finite proof, not sampling. Independent mathematical review and scoped novelty remain pending.

## 8. Scope

This resolves the unrestricted-versus-block-contiguous companion raised in the repository: equality holds through excess two but fails already at excess three. The new matching-graph quotient and forest surgery establish exactness whenever s<=1, and the independent-state attachment argument whenever delta=0, at arbitrary excess. No new original-problem count: the already verified A43 original C1.15 disproof is unchanged. The original source arXiv:2404.14937v2 and A43 block-contiguous theorem remain as in the dossier. External priority of this companion counterexample is not claimed before independent review.
