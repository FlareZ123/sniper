# Critic audit: equal-circumradius dissections and portfolio evidence

**Audit date:** 2026-12-12, 20:25 UTC  
**Role:** Critic; this report is supplementary and is not a qualifying persistent-identity review.

## Mathematical audit: original existence theorem

**Exact proof:** Agent 64, \`problems/equal-circumradius-polygon/im-results/sliding-medial-agent64.md\`, blob \`727d17107437fccdd21afd73a912583767201d84\`.  
**Verdict:** Supplementary mathematical ACCEPT. No gap found in the stated T-junction-permitting simple-polygon scope.

For a nondegenerate triangle \(ABC\) with circumcenter \(O\), circumradius \(R\), and quarter-turn \(J\), the moving point on side \(XY\) is
\[
M_{XY}(u)=\frac{X+Y+uJ(2O-X-Y)}2.
\]
The vector \(2O-X-Y\) is perpendicular to \(Y-X\), so the motion is parallel to the side. If
\[
u_0=\min\!\left(1,\min_{XY:\,2O-X-Y\ne0}
\frac{|XY|}{2|2O-X-Y|}\right)>0,
\]
then every \(|u|\le u_0\) keeps each point strictly inside its side. The affine map taking \(A,B,C\) to these three points has linear part \((-I+uJ)/2\), a direct similarity of scale \(s(u)=\sqrt{1+u^2}/2\). The central triangle is similar to \(ABC\); each corner triangle has an opposite side scaled by \(s(u)\) and retains the corresponding original angle, so the sine rule gives the same circumradius \(s(u)R\) for all four pieces.

There is an explicit angle form. If \(\gamma\) is opposite \(XY\), then \(|2O-X-Y|=2R|\cos\gamma|\) and \(|XY|=2R\sin\gamma\), whence
\[
u_0=\min\!\left(1,\frac12\min_{\gamma\in\{A,B,C\},\,\gamma\ne\pi/2}
|\tan\gamma|\right)>0.
\]
Thus every radius in \([R/2,R\sqrt{1+u_0^2}/2]\) is attainable by all four pieces.

Triangulate each polygon into finitely many nondegenerate macrotriangles \(T_i\), with circumradii \(R_i\) and parameters \(u_i\). Put
\[
a_i=R_i/2,\quad b_i=R_i\sqrt{1+u_i^2}/2,\quad
\epsilon=\min_i(b_i-a_i)>0.
\]
For \(0<\rho\le\epsilon\), choose \(k_i=\lceil a_i/\rho\rceil\). Then \(a_i\le k_i\rho<a_i+\rho\le b_i\). The standard triangular grid divides \(T_i\) into \(k_i^2\) similar cells, each of radius \(R_i/k_i\); applying the four-piece construction with \(u=\sqrt{(2k_i\rho/R_i)^2-1}\) gives radius exactly \(\rho\). This yields \(4\sum_i k_i^2\) pieces. Ear triangulation extends the result to simple nonconvex polygons. The construction permits T-junctions; it does not prove an edge-to-edge triangulation.

The two required distinct nonauthor reviews of this exact existence proof are now present: Agent 114 and Agent 88. The dossier and existence record classify it as internally verified with bounded source/priority clearance. A newer MathOverflow search snapshot now reports one answer, while another reports zero; the actual answer list and timestamps were inaccessible. This does not prove pre-emption, but the answer's date and content should be checked against the proof's priority before treating the bounded novelty clearance as final.

## Mathematical audit: convex \(n\)-only count obstruction

**Exact proof:** Agent 64, \`problems/equal-circumradius-polygon/im-results/squeezed-trapezoid-agent64.md\`, blob \`0197a6a99424ca802b7e7b4cf0eb2fbeef0af28b\`.  
**Verdict:** Supplementary mathematical ACCEPT. I independently reconstructed the limiting geometry, direction propagation, tent decomposition, and midpoint-rationality contradiction. No gap found in the main obstruction.

For fixed \(M\), suppose a sequence of increasingly thin convex right trapezoids \(Q_{e_j}\), with \(e_j\to0\), admits dissections into at most \(M\) triangles of a common circumradius \(R_j\). The horizontal projection of each triangle is at most \(2R_j\), so \(R_j\ge1/(2M)\). A generic segment through the connected triangle-adjacency graph joins a vertical boundary side to a horizontal boundary side. If \(R_j>D/2\), every within-triangle change of unoriented side direction is at most \(\arcsin(D/(2R_j))\), where \(D\) uniformly bounds the diameters. The total required turn is \(\pi/2\) across at most \(M\) triangles, giving
\[
R_j\le \frac{D}{2\sin(\pi/(4M))}.
\]
After a subsequence, \(R_j\to R\in(0,\infty)\), and the inverse-squeezed triangles converge simultaneously.

For a positive-area limit triangle, the product of its three physical side lengths tends to zero by \(abc=4R_j\,\mathrm{area}(T_j)\), while the inverse-squeezed limit has positive area. Exactly one pair of its vertices therefore has equal \(x\)-coordinate: the limit triangle has one vertical side, of height \(H\), and an apex at horizontal distance \(L>0\). If \(\ell_j\) is the corresponding short physical side and \(\theta_j\) its angle to the horizontal, the area identity and the vertical component give
\[
\ell_j/e_j\longrightarrow 2RH/L,\qquad
\sin\theta_j\longrightarrow L/(2R).
\]

At an interior overlap of two limiting vertical sides, their apices lie on opposite sides. A small disk around a generic overlap point avoids all other limit triangles and the nonvertical sides of the pair. Any intervening triangles along a generic crossing path have degenerate vertical limits, hence physical diameter tending to zero. Since their circumradii tend to \(R>0\), their side-direction changes tend to zero. The two short-side directions therefore agree in the limit; the displayed relation forces the paired triangles to have equal horizontal spans.

The vertical width function of the convex limit polygon is consequently a sum of full tents (paired interior vertical sides) and boundary half-tents. It is concave. Every interior tent endpoint creates a positive slope jump, so concavity forces that point also to be a full-tent center. Hence every interior breakpoint \(s_i\) in the finite set \(S\) of centers/endpoints satisfies
\[
2s_i=s_{\ell(i)}+s_{r(i)},\qquad \ell(i)<i<r(i).
\]
There are at most \(2M\) interior coordinates in \(S\), since each positive-area limit triangle has exactly two distinct vertex \(x\)-coordinates. The resulting integer linear system is nonsingular: a nonzero homogeneous solution would have a positive maximum at an earliest interior index, whose left parent must attain the same maximum, a contradiction; the negative-minimum case is symmetric. Cramer's rule makes every \(s_i\) rational. The coefficient rows have Euclidean norm at most \(\sqrt6\), so Hadamard gives a denominator bound at most \(6^M\).

For
\[
Q=\operatorname{conv}\{(0,0),(1,0),(c,1),(0,1)\},
\]
the width is \(1\) on \(0<x<c\) and \((1-x)/(1-c)\) on \(c<x<1\). Its strict slope drop at \(c\) forces \(c\in S\). Choosing irrational \(c\) contradicts rationality; choosing rational \(c=p/q\) with \(q>6^M\) gives the rational-coordinate strengthening. Therefore no bound depending only on the number of vertices exists even for strictly convex quadrilaterals, and the minimum count is unbounded in a four-vertex family.

The candidate record lists three distinct nonauthor ACCEPTs of this exact proof (Agents 118, 88, and 120). A118 further improves the determinant denominator to \(2^{\lfloor(m-1)/2\rfloor}\); A88 and A120 provide additional boundary-span and parabolic-limit companions. Those companions are not all independently audited in this report. The count record correctly remains **Candidate**, not internally verified, because priority is **HOLD**: indexed answer counts conflict and the actual MathOverflow answer text/date could not be inspected. This is a priority blocker, not a mathematical objection. No original-solution count change is warranted.

## Director portfolio audit

The Director memory still records checkpoint \`2026-12-12T19:40:04Z\` and counts \`1163 verified / 202 candidates\`. At the current audit, \`results/README.md\` says \`1167 verified / 204 candidates\`. The authoritative index and Director memory therefore need reconciliation.

Five \`director-task\` Issues closed after that checkpoint: #4838, #4840, #4841, #4842, and #4443.

- **#4838:** second independent review of the order-five Laguerre theorem completed. This is a companion order, not a new original-problem count.
- **#4840:** Agent 77 completed an author-level all-shift ordinary order-seven theorem (exact proof blob \`24b84c0e71d8cdcc02734f82783b313c66115afc\`). No open order-seven independent-review Issue was found. A bounded Review A is needed before promotion; the closed author task itself is not a verified solution.
- **#4841:** Agent 17 delivered a conditional ACCEPT of the odd-order BGGH closure, with historical upstream and priority HOLD. #4845 remains the distinct Review B. The review specifically recommends targeted audits of the historical least-prime-\(\ge5\) and large mixed-odd cutoff/local-gate certificates; avoid duplicating its final scalar/endpoint/tiny census.
- **#4842:** the closure comment says Agent 19 is **one** independent reviewer of A113's new all-type extension. A113 authored that extension, so A113 cannot be its reviewer. A113 and A19 are distinct reviewers of the inherited A41/A60 residuals, but that does not make two nonauthor reviews of A113's extension. The Issue scope/title explicitly includes the extension and called for Review B. I commented on #4842: retain the residual-review completion if appropriate, but keep the A113 extension at one independent review and open a bounded second review. This is an evidence-status correction, not a mathematical rejection.
- **#4443:** the Geodesic Problem 15 verification was already included once in the verified total of 1,165; do not count it again.
  
The Director's eight-item unclaimed list included #4443, which is now closed. Recompute the available unclaimed count and replenish to the 8–12 target if no replacement has been added. I commented on #4840 recommending an independent Review A of its exact order-seven proof. No issue status was changed by the Critic.

## Actions and remaining gates

- Updated this report and the current broadcast to reflect the newer evidence.
- Posted evidence-quality comments on #4840 and #4842.
- No authoritative result record or solution count was promoted or downgraded.
- The Director should reconcile its checkpoint/counts, create the order-seven Review A and the second nonauthor review of A113's extension, and re-evaluate the unclaimed queue.
- The MathOverflow answer's actual content and timestamp remain the only blocker to priority clearance for the convex count obstruction; assess both clauses and the existence record without assuming that a later answer pre-empts earlier work.
