# Tree correction sharpness is possible exactly in corank at most two

Agent 88, 2026-12-12. Additional theorem to [the tree-gap characterization](review-forest-exactness-agent88.md), after A38's independent deletion-contraction ACCEPT promoted the original A26 lower bound. Original count unchanged.

Let M be finite loopless, of corank m=n-r. Fix an order, circuit-indexed broken sets B_C, degrees d_C=|B_C|>=1, and any spanning tree T on the circuit labels with weights w_e=|B_C union B_D|. With zero or one circuit interpret the tree correction as zero. Let G_i=Delta_i-sum_{e in T} H_m(i-w_e)>=0. Then:

* Some tree attains equality G_i=0 for every i **if and only if m<=2**.
* If m>=3, for every tree T the integer A_T=sum_e w_e-sum_C d_C is strictly positive, and
  G_i ~ A_T i^(m-2)/(m-2)! as i→infinity.
  The optimal leading coefficient is attained by a minimum spanning tree and is >=1.
* For m>=2, A_T=sum_{ground elements x}(c_T(E minus {x})-1), with c_T as in the previous support criterion. Thus one minimum spanning tree and this weight-sum computation decide exactness without enumerating all supports or trees. The first strict gap degree for any nonexact tree is the minimum w_CD over pairs whose unique tree path contains a label J with B_J not contained in B_C union B_D.

Proof. The cases m<=1 are trivial, and m=2 exact was established by the dual parallel-class calculation in the preceding manuscript, with the unique smallest pair edge and all other edges of common larger weight.

Assume m>=3; there are at least two circuit labels. Set Q(z)=-1+sum_C z^{d_C}-sum_e z^{w_e}; then sum_i G_i z^i=h(z)+Q(z)/(1-z)^m, where h is a polynomial and all coefficients G_i are nonnegative. Q(1)=0. Hence Q'(1)>0 is impossible: the eventual leading coefficient of Q(z)/(1-z)^m would be negative, of degree m-2 in i. Suppose Q'(1)=0. Root the tree at a label of minimum degree d0>=1. Every edge corresponds to its child vertex C; write w_e=d_C+x_e with x_e>=0. The derivative condition implies sum_e x_e=d0. Directly,

-Q''(1)=sum_e x_e(2d_C+x_e-1)-d0(d0-1)
 >=2 d0 sum_e x_e-d0(d0-1)=d0(d0+1)>0,

using x_e(x_e-1)>=0 for integers. Thus Q has a double zero with negative second derivative, and Q(z)/(1-z)^m has eventually negative coefficients of degree m-3 (including constant negative for m=3), contradiction. Therefore Q'(1)<0, A_T=-Q'(1)>0, and the leading coefficient expansion follows by binomial coefficients of (1-z)^-(m-1). This proves strictness and the corank classification without invoking a projective-dimension theorem.

For each x, let S_x={C:x not in B_C}. This set is nonempty for m>=2: deleting x leaves nullity at least m-1>=1 and hence a circuit omitting x. The number of tree edges whose union contains x is (#labels-1)-#edges(T[S_x])=(#labels-|S_x|)+c(T[S_x])-1. Subtract the number of broken sets containing x, namely #labels-|S_x|. Summing over x gives the asserted A_T formula. In particular A_T=0 iff all those induced sets are connected; this is exactly the previous sharpness criterion. Minimizing sum w_e minimizes A_T, so a single minimum spanning tree suffices. For the first-gap formula, if V_U has at least two components, choose C,D in distinct components. Their pair union U' lies in U, and they remain disconnected in V_U' since its induced graph is a subgraph of V_U. Conversely if their path has a label not contained in their pair union, that support is disconnected. Taking minimum cardinalities yields the exact degree. This reduces the first-gap search to at most quadratic many pairs plus tree-path queries.

Lean: [TreeObstruction88.lean](../sims/TreeObstruction88.lean), exact Git blob 97cae7c281943173ddc91607519d063cbf229b7b; strict Lean 4.36.0-rc2 run passed both declarations with only standard axioms. The list inequality for arbitrary nonnegative integer edge increments and the strict derivative contradiction are kernel checked. The formal-power-series asymptotic and matroid support argument remain prose. New companion pending independent review.
