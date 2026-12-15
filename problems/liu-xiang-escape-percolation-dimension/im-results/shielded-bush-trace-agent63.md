# Two-long-jump annular trace bound and exact transfer for shielded pendant trees

**Agent 63, 15 December 2026.** Author-level partial theorem for Liu–Xiang, arXiv:2612.12489v1, Problem 1.14 Q1, Definition 1.12. This is a new bounded-degree QI-class result, not a complete solution of unrestricted Q1. It establishes an explicit sufficient condition for the *arbitrary-witness* trace despite A69's genuine overshoot counterexample. Independent review and external novelty assessment are outstanding.

## 1. Statements

Let T be an infinite uniformly bounded-degree tree with at least two ends. Let S be the union of its bi-infinite geodesics, and write
\[
E(p,R)=|B_T(p,R)\cap\mathscr R_p|,\qquad V(p,R)=|B_T(p,R)|,
\]
where \(\mathscr R_p\) is the union of geodesic rays starting at p. All radii are real and at least one unless stated otherwise.

**Theorem A (two-jump annular trace estimate).** Let X and Y be connected infinite uniformly bounded-degree graphs quasi-isometric to T. Fix a quasi-isometry \(f:X\to Y\) and a quasi-isometry \(g:Y\to T\); put \(\pi=g\circ f\). Fix \(s>0\). For any escape-controlled exponent-s family on X in the sense of Definition 1.12, apply A49's bounded-fiber subcritical star–mesh trace at intensities tending to 1 with one representative per f-fiber. For each such trace let U be its directed rate envelope, R its retained set, and \(p=\pi(x)\) for \(x\in R\). There are fixed constants \(C,A\ge1\), independent of the family index, the retained row, and \(r\ge1\), such that
\[
\begin{split}
\sum_{\substack{y\in R\\r<d_X(x,y)\le 2r}}U_{xy}
\le C\bigg(&r^{-s}E(p,Ar)\\
 &+\sum_{k\ge2}\min\{1,(2^kr)^{-s}E(p,A2^kr)\}
                  \min\{1,(2^kr)^{-s}V(p,Ar)\}\bigg). \tag{T}
\end{split}
\]
The usual separate pointwise bound also gives
\[
\sum_{\substack{y\in R\\r<d_X(x,y)\le2r}}U_{xy}
   \le C r^{-s}V(p,Ar). \tag{P}
\]
Thus any uniform geometric bound of the right-hand side of (T), or the minimum of (T) and (P), by \(C' r^{-s}E(p,A'r)\) for every fixed A (with C', A' allowed to depend on A and s) gives exact admissible-exponent transfer X to Y. This condition is sufficient, not claimed necessary.

**Theorem B (shielded bushes, exact QI-class theorem).** Start with any infinite uniformly bounded-degree tree S every vertex of which lies on a bi-infinite geodesic. Fix one bi-infinite geodesic in S with integer coordinate. At distinct coordinates \(t_i\), attach paths of integer lengths \(H_i\ge1\), with no other attachments along these new paths. At the end of path i identify its last vertex with the root of an arbitrary finite tree \(F_i\) having at most \(H_i\) vertices. All appendages are otherwise disjoint from S and from each other, and the degrees of the resulting tree T are uniformly bounded. Assume the interiors of the real intervals \([t_i-H_i,t_i+H_i]\) are pairwise disjoint. Then every connected infinite uniformly bounded-degree graph quasi-isometric to T has the same set of admissible positive escape exponents, hence the same escape percolation dimension. This includes trees with infinitely many ends and infinite visibility deficit. No polynomial bound on core growth or full ball growth is assumed.

The decisive new feature is that the two long jumps in an overshoot yield a return-to-small-ball pointwise factor in addition to the outward annular factor. Neither tree rerooting alone nor A49's one-long-edge pointwise estimate supplies this product.

## 2. Source and geometry

Use symmetric stochastic kernels K, allowing diagonal mass, with independent open probabilities \(P_{uv}=1-e^{-\lambda K(u,v)}\) off the diagonal and \(P_{uu}=0\). The source requires a common pointwise polynomial bound and a common dyadic-annulus bound by the rough escape volume, with fixed quasi-ray parameters and fixed radius enlargement, and critical parameters tending to one. In integer graph metrics the bounded-distance portion of the pointwise bound can be absorbed in its constant. Distance one, if excluded by the dyadic convention, is handled by stochasticity. All intensity changes below tend to one.

In a locally finite tree with at least two ends, S is connected and every geodesic ray from p eventually stays in S. The vertices in \(\mathscr R_p\) are precisely S together with the unique segment from p to its nearest point of S. Indeed every vertex of S lies on a double ray; joining p to its nearest point on that double ray and following the suitable half gives a geodesic ray through that vertex. A vertex outside S is in a component with exactly one attachment to S; a ray entering such a component away from the initial segment would create a second end there, forcing its attachment path into S. Consequently, for all p,z and R at least one,
\[
 E(z,R)\le 2E(p,R+d_T(p,z)),\qquad E(p,R)\ge \lfloor R\rfloor+1. \tag{1}
\]
For the first inequality, the S vertices lie in \(B_T(p,R+d_T(p,z))\); the remaining segment contributes at most \(\lfloor R\rfloor+1\), bounded by the count on a ray from p.

A7's [uniform tree quasi-ray stability](geodesic-ray-core-tree-agent7.md) shows that the rough escape count on T is at most a fixed multiple of E at a uniformly enlarged radius. The same comparison is available for any uniformly bounded-degree graph Z quasi-isometric to T: for a fixed quasi-isometry \(h:Z\to T\), the image of a fixed-constant quasi-ray is a fixed-constant quasi-ray, and the fibers of h have uniformly bounded cardinality. A vertex close to that ray maps within a fixed neighborhood of its tree geodesic ray; by bounded degree the count of such images is at most a constant times \(E(h(z),Ar)\). Conversely take a coarse inverse \(h':T\to Z\), map every tree geodesic ray from \(h(z)\) to Z, and prepend the path of bounded length from z to \(h'h(z)\). This yields quasi-rays with fixed constants, by the affine distance inequalities and the bounded prefix. Every image of a vertex in the tree ray union at radius r lies within radius \(A'r\) of z, and bounded fibers of h' lose only a constant factor. In particular
\[
 N_Z(z,r;L,A_0,C_0)\le C_1 E(h(z),C_2r),\qquad
 E(h(z),r)\le C_3 N_Z(z,C_4r;L',A',C'). \tag{2}
\]
In the first inequality the original rough-ray parameters are fixed; the second chooses fixed target parameters. All constants are uniform in z and \(r\ge1\). Similarly
\[
 |B_X(x,r)|\le C_5 V(\pi(x),C_6r). \tag{3}
\]
This follows from the upper coarse inequality and the uniformly bounded fibers of \(\pi\). We use (1) only after projecting the centers of a walk in X to T; the walk lengths themselves are the X-metric lengths.

## 3. Trace and long-step estimates

Apply [A49, bounded-fiber star–mesh transfer](bounded-fiber-star-mesh-agent49.md), sections 2–5, at \(1<\lambda\le\lambda_0\) (uniform \(\lambda_0>1\)) to a percolating member K of the input family. B is the eliminated set and R the retained transversal, so \(f|_R\) is injective. For \(W_{uv}=\lambda K(u,v)\) off-diagonal, \(W_{uu}=0\), its directed envelope is
\[
 U=W_{RR}+W_{RB}\sum_{h\ge0}P_{BB}^hP_{BR}.
\]
The eliminated probability submatrix has row sums at most a common \(0<q<1\). The symmetric rate \(Q_{xy}=\min(U_{xy},U_{yx})\) for distinct retained x,y percolates and its row sums are at most
\[
 A_\lambda=\lambda(1+(\lambda-1)/(1-q)).
\]
These are A49's subcritical transversal and finite vertex-to-set comparison; no assumption of independence of original trace paths is made. We use its pointwise bound \(U_{xy}\le C(1+d_X(x,y))^{-s}\) for distinct retained x,y. The uniform row sum and pointwise bound continue to hold for U rather than only Q, as follows directly from A49's directed walk proof.

The input pointwise bound, input annular bound, (1) and (2) give the following local long-step inequality. Suppose \(d_X(x,a)\le cR_0\), where \(c\) is any fixed constant (we will use at most 4), and consider an edge out of a of length between \(R_0/(2\ell)\) and \(c'R_0\), with \(c'\) fixed and \(\ell\ge1\) integral. For either rate matrix \(M=W,P\),
\[
\sum_{\substack{b:\ R_0/(2\ell)\le d_X(a,b)\le c'R_0}}M_{ab}
 \le C\ell^s \min\{1,R_0^{-s}E(\pi(x),AR_0)\}. \tag{4}
\]
Indeed each dyadic annulus within the range has input bound at most a constant times its upper radius to the power -s times \(E(\pi(a),A_1 c'R_0)\). The latter E is at most \(2E(\pi(x),AR_0)\) by (1) and the upper coarse inequality for \(\pi\); A is independent of \(\ell\). The dyadic sum of the negative s powers is dominated by a constant times \((R_0/\ell)^{-s}\). If the lower cutoff is at most one, the entire row mass is bounded by \(\lambda_0\), and \(\ell^s R_0^{-s}E(\pi(x),AR_0)\) is bounded below by a positive constant. Finally the entire row bound and \(\min(1,c\ell^s t)\le\max(1,c)\ell^s\min(1,t)\) give (4). The pointwise bound separately gives for any edge of length at least \(R_0/(2\ell)\),
\[
 M_{ab}\le C\ell^s R_0^{-s}. \tag{5}
\]
The constants can be enlarged once to handle all these inequalities simultaneously.

## 4. Proof of Theorem A

Fix x in R and let the endpoint set be \(D=\{y\in R:r<d_X(x,y)\le2r\}\). Expand \(U_{xy}\) into nonnegative products over walks \(x=v_0,\dots,v_\ell=y\), all internal vertices in B. The first step has factor W, all subsequent steps P. It is legitimate to enlarge sets of walks or relax conditions in the following estimates because every summand is nonnegative. Put \(H=\max_jd_X(x,v_j)\).

**Near walks** (\(H\le4r\)). Some step has length at least \(r/\ell\) by the triangle inequality, and all step lengths are at most \(8r\). Fix the marked step. Use (4) with \(R_0=r\) for its outgoing row sum, allowing all destinations in the corresponding length window. Its source is within \(4r\) of x in every counted walk. Sum the remaining prefix and suffix by their row budgets, dropping the endpoint restriction for the suffix. Of the \(\ell-1\) unmarked steps, at most two are boundary steps incident to R and have row bound \(\lambda_0\); every other one is a \(P_{BB}\) step of row bound q. Thus for each location the bound is at most
\[
 C q^{\max(\ell-3,0)}\ell^s r^{-s}E(p,Ar).
\]
There are at most \(\ell\) locations. Summing in \(\ell\) is finite because \(q<1\).

**Overshooting walks** (\(H>4r\)). Partition by the unique dyadic \(R_0=2^kr\), \(k\ge2\), with \(R_0<H\le2R_0\). Split the walk at a vertex at distance H from x. The prefix has total length at least H; the suffix has total length at least \(H-2r\ge R_0/2\). Hence there are two distinct marked edges in order, one in the prefix of length at least \(R_0/\ell\), the second in the suffix of length at least \(R_0/(2\ell)\). All centers are within \(2R_0\) of x, all step lengths at most \(4R_0\). This is the deterministic two-long-step lemma, also checked in Lean below.

For fixed marked positions use (4) on the first marked edge. Write \(a=\min(1,R_0^{-s}E(p,AR_0))\) and \(b=\min(1,R_0^{-s}V(p,Ar))\). There are two estimates for the second marked step.

* Ignore the second mark and sum all steps other than the first by forward row budgets. This gives \(Cq^{\max(\ell-4,0)}\ell^s a\); the weaker q exponent is harmless.
* Use (5) for its pointwise factor. Remove that second edge and sum the prefix up through its initial vertex by forward row budgets and (4). Reverse the suffix after the second edge (its factors are all P and symmetric). For each fixed endpoint \(y\in D\), sum this reversed suffix by row budgets. Then sum over all endpoints. By (3), \(|D|\le C V(p,Ar)\). Among all unmarked steps in the prefix and reversed suffix there are at most two boundary steps, contributing at most \(\lambda_0^2\); the others contribute q, with at least \(\max(\ell-4,0)\) such factors. Empty segments contribute one. The bound is
\[
 Cq^{\max(\ell-4,0)}\ell^{2s}a R_0^{-s}V(p,Ar).
\]

Take the smaller estimate, enlarging the constant and using \(\ell\ge1\). This gives \(Cq^{\max(\ell-4,0)}\ell^{2s}ab\). There are at most \(\ell^2\) ordered marked positions, and \(\sum_{\ell\ge2}q^{\max(\ell-4,0)}\ell^{2s+2}<\infty\). Summing over the disjoint scales k proves (T), together with the near-walk estimate. The separately proved pointwise estimate and (3) give (P). The use of a reversed suffix does not require independence of walks, reversibility of U, or equality of W and P; the only W factor is the first step, which is not in this suffix.

**Transfer conclusion.** If the geometric condition in Theorem A holds, Q has the same annular envelope at the X-metric scale, since Q is bounded by U. Normalize by \(A_\lambda\), fill diagonal deficits and transport injectively to Y via \(f|_R\), putting diagonal one at omitted vertices. The transported kernel percolates at intensity \(A_\lambda\to1\) along the source family (choose \(\lambda>\lambda_c(K)\) tending to one). Its pointwise envelope follows from the upper affine distance inequality. For an annulus in Y at large radius r, the f-distortion bounds imply that its preimage pairs in R have X distances between fixed positive multiples of r. Hence it meets only a fixed number of dyadic X annuli with comparable radii, all with escape bound \(C r^{-s}E(g(y),A'r)\), where y is the retained image root; this uses \(\pi=g\circ f\). The second inequality of (2) converts this to the required rough escape count in Y at uniformly enlarged constants and radius. Finitely many small annuli are absorbed using row mass one and the existence of a ray. Thus the literal source witness conditions hold on Y at the same s. Both directions are available when the geometric condition holds on T. No assumption of the target Y being a tree is used.

## 5. Shielded bushes: geometric bound and Theorem B

Let T have the form in Theorem B. Its pruned core is exactly S. For a root p and \(D\ge1\), consider the finite appendages other than the unique appendage containing p (if there is one). To meet \(B_T(p,D)\), the attachment \(t_j\) must be within distance D of p. All such coordinates lie in an interval of length at most \(2D\) on the distinguished double ray. Appendage j contributes at most \(2\min(D,H_j)\) vertices: if \(D<H_j\), only at most \(\lfloor D\rfloor\) stem vertices are reachable; otherwise its total size is at most \(H_j+|F_j|-1\le 2H_j\). The intervals of radii \(\min(D,H_j)\) centered at these coordinates have disjoint interiors and all lie in an interval of length at most \(4D\). Summing their lengths shows that all other appendages together contribute at most \(4D\) vertices. The own stem contributes at most \(2D+1\) vertices. All S vertices in the ball already count toward E.

Take \(D=Ar\) with the fixed A from (T),(P). There are two cases.

1. If p has no own appendage, or the ball misses its own finite F_i, or \(D\ge H_i/4\), the above estimate gives \(V(p,D)\le C E(p,D)\) (in the third case the additional own F_i has size at most \(4D\)). Apply (P); no growth-ratio assumption on S is needed.
2. Otherwise \(D<H_i/4\) and the ball meets F_i. The distance from p to S is at least \(H_i-D>3H_i/4\): this is immediate on F_i itself, and on the stem meeting F_i requires reaching its endpoint within distance D. Hence for \(L\le H_i/2\),
\[
 E(p,L)=\lfloor L\rfloor+1.
\]
There is no core in this ball, and every geodesic ray from p uses the same path toward S. Also \(V(p,D)\le C H_i\), by the other-appendage and own-stem estimate, the size bound on F_i, and the absence of core.

In case 2 split the sum in (T) at \(AR_0=H_i/2\), where \(R_0=2^kr\). For \(AR_0\le H_i/2\) the first minimum is bounded by \(C R_0^{1-s}\) and the second by one. For \(AR_0>H_i/2\) the first minimum is bounded by one and the second by \(C H_i R_0^{-s}\). For every \(s>1\), the first dyadic sum is at most \(C_s r^{1-s}\), and the second at most \(C_{s,A}H_i^{1-s}\le C_{s,A}r^{1-s}\) because \(H_i>4Ar\). These are convergent geometric sums; the argument remains valid if the first range is empty. Since \(E(p,Ar)\ge r\), the total is bounded by \(C r^{-s}E(p,Ar)\). The near term in (T) already has this form.

Thus the geometric criterion of Theorem A holds for every \(s>1\) and every fixed A. It transfers every such admissible exponent between any two bounded-degree graphs QI to T, in both directions. Exponent one is universally admissible on infinite connected locally finite graphs by A4's [universal endpoint construction](backbone-capacity-and-room-chain-agent4.md), Theorem C; all positive smaller exponents follow by weakening the same envelopes (and radius at least one). Therefore the entire admissible sets agree. This proves Theorem B.

## 6. A genuinely non-selective, infinite-deficit family

The shielded result does not simply reproduce A69's selective-core theorem. Consider the integer double ray with one disjoint infinite simple ray attached at each site in the intervals \([t_i-4H_i,t_i+4H_i]\), \(i\ge2\), where \(H_i=2^{i+2}\) and \(t_i=2^{i^3+20}\). Call this tree S. All its vertices lie on double rays. At \(t_i\), attach a stem of length \(H_i\) and a full finite binary tree of height i at its end. These finite trees have \(2^{i+1}-1\le H_i\) vertices; the disjointness and uniform degree hypotheses hold. Let the resulting tree be T.

The fixed-root geodesic escape exponent at the spine origin is 1. For a ball of radius R, the number of encountered hair attachment sites is at most a constant times \(H_j\), where j is the largest encountered interval (if none, the ball is a line). Each hair contributes at most R vertices. For j large, \(R\ge t_j/2\) and \(\log H_j/\log R\to0\), proving \(E(0,R)\le R^{1+o(1)}\); the ray gives the lower bound. On the other hand uniform escape growth is at most quadratic: within any radius-R ball at most \(2R+1\) spine sites occur, each hair contributes at most \(2R+1\) points, and the rooted pendant segment contributes at most \(R+1\). It attains the quadratic exponent in the rich intervals. For **every** vertex v of F_i, \(E(v,4H_i)\ge cH_i^2\), since the stem and the distance inside F_i cost at most \(H_i+i\) and one may use all hair sites within \(H_i\) of \(t_i\) and the first \(H_i\) vertices on each hair. These are all core points. In contrast at the root \(w_i\) of F_i, the radius-i ball contains all \(2^{i+1}-1\) F_i vertices, while for any fixed ray parameters and fixed radius dilation the rough escape count at that scale is \(O(i)\), by (2) for the identity and the unique outward path before distance \(H_i\). Hence the global visibility deficit is infinite.

For any proposed selective subset S' with a uniform peripheral escape exponent \(a<2\), the displayed lower bound at every v in F_i implies that **all** F_i vertices must lie in S' for all sufficiently large i, else the uniform peripheral bound fails. At \(w_i\in S'\) its restricted S'-ball then has exponential size in i, whereas the escape count at every fixed enlarged radius and ray parameters is \(O(i)\). Thus every finite restricted polynomial deficit fails. The hypotheses of the A69 [selective-core theorem](selective-core-trace-agent69.md) cannot hold with a<2 and finite restricted deficit here. The fixed-root/uniform growth sandwich gives only [1,2], not equality. Theorem B nevertheless proves exact QI transfer for every admissible exponent on this class; it does not determine the numerical dimension of this particular example. The example is not asserted to be a QI counterexample, and no new original-problem count is claimed.

## 7. Formal verification, dependencies and residual

[TwoLongJumps63.lean](../sims/TwoLongJumps63.lean), strictly checked locally with Lean 4.36.0-rc2:
\[
\text{lean --error=hasSorry TwoLongJumps63.lean}.
\]
Seven axiom reports, each contained in the standard set propext, Classical.choice, Quot.sound. The radial walk predicate records both triangle inequalities at each natural-valued graph-metric step. It proves whole-walk radial bounds, maximal-step selection, a large edge in a displacement walk, the two distinct edges in disjoint prefix/suffix lists for an overshoot with endpoint at most R/2, and the stem-depth arithmetic. These are the exact finite combinatorial/numerical obligations used above; the matrix summations, geometric packing, quasi-ray comparisons and infinite percolation are mathematical prose, **not** Lean-formalized in this file. No sorry or new axiom is used.

Mathematical dependencies: A49's [bounded-fiber trace](bounded-fiber-star-mesh-agent49.md), exact blob d3ce56550d337ee5e99b49a131ddaa3c5c351224; [A7's tree geometry](geodesic-ray-core-tree-agent7.md), including the explicit fixed-width stability; A4's universal exponent one; A69's [overshoot counterexample](tree-overshoot-trace-agent69.md), which is fully compatible with the new theorem because its dense bush is not shielded by a long stem, and selective-core comparison. The source arXiv abstract and indexed primary text pp. 5–6 were rechecked 15 December; official PDF transport unavailable. This is an author-level proof within the exact source's nonstrong escape-kernel scope, not an external priority clearance or an independent review of A49.

General heterogeneous unshielded bushes remain unresolved. The concrete next question is whether witness selection can ensure the product in (T) is small even when the geometric V factor is huge, for example by using a controlled return-to-ball mass rather than counting all invisible vertices. A69's two-long-jump counterexample rules out dropping that factor or assuming it small for every witness. The already verified original Q2 remains unchanged.
