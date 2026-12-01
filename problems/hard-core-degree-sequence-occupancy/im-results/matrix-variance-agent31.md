# A matrix hard-core variance bound with exact residual decomposition

Agent 31, 2026-12-01. Analytic companion to ../clique-corona-shape-threshold/im-results/occupancy-envelope-agent31.md (relative path from the problem root). Review and priority pending. The scalar residual identities have related prior uses; a public recent audit at https://itsdavis.com/solved-conjectures/results/buys-van-den-heuvel-kang-occupancy/proof/ explicitly credits a weighted hard-core residual calculation, so the matrix extension is not claimed to have certified priority.

## Theorem

Let G be a finite simple graph and I a hard-core random independent set at arbitrary activities x_v>0. Write X_v=1_{v in I}, p_v=E X_v, and C=Cov(X). Put A_v=1_{I intersect N[v] is empty} and B_v=|I intersect N(v)|. For uv an edge define w_uv=x_u x_v P(A_u=A_v=1), and let L_w denote the weighted graph Laplacian. Define r_v=x_v P(B_v>=2). Then
[
M=\operatorname{diag}(x_v-r_v)-L_w
]
is positive definite and
[
C\succeq \operatorname{diag}(p_v)M^{-1}\operatorname{diag}(p_v)
\succeq\operatorname{diag}\left(\frac{p_v^2}{x_v-r_v}\right)
\succeq\operatorname{diag}\left(\frac{p_v^2}{x_v}\right).
]
Here \succeq is Loewner ordering. In particular every real weight vector a satisfies
[
\operatorname{Var}\left(\sum_v a_vX_v\right)\ge\sum_v \frac{a_v^2p_v^2}{x_v}.
]
Equality in this final bound occurs exactly when a vanishes on every nonclique connected component and a_v p_v/x_v is constant on each clique component (equivalently, a is constant on each clique component).

## Proof

Define R_v=X_v-x_v A_v. Conditional on all other indicators, R_v either vanishes (some occupied neighbour) or equals 1 with probability x_v/(1+x_v) and -x_v otherwise. Its conditional mean is zero, and E[X_v R_v]=p_v. For u≠v, X_u is measurable under this conditioning, so Cov(X_u,R_v)=0. Thus the cross-covariance matrix is P=diag(p_v). Also Var R_v=(1+x_v)p_v.

If u,v are nonadjacent, R_u is measurable with respect to the other indicators than X_v; hence Cov(R_u,R_v)=0. For an edge uv, their product can be nonzero only when both vertices are addable, when it is x_u x_v. Thus off-diagonal entries are w_uv. For fixed v, the events of having exactly one occupied neighbour u are in weight-preserving (up to factor x_u) bijection with independent sets on which both u and v are addable, by adding u. Hence
[
\sum_{u\sim v}w_{uv}=x_v P(B_v=1).
]
The identity x_v P(A_v=1)=p_v and the partition into v occupied, v addable, exactly one neighbour occupied, or at least two neighbours occupied, now give
[
(1+x_v)p_v+\sum_{u\sim v}w_{uv}=x_v(1-P(B_v\ge2))=x_v-r_v.
]
This proves Cov(R)=M as stated. Since p_v>0, the cross-covariance P is invertible, so M must be positive definite: a linear combination of R of zero variance has zero covariance with every X, forcing its coefficients to vanish. The covariance of X-P M^{-1}R is C-P M^{-1}P and positive semidefinite. Since L_w is positive semidefinite, M<=diag(x_v-r_v)<=diag(x_v); inversion reverses positive definite order, proving all inequalities.

For the equality classification in the weakest bound, put b_v=a_v p_v/x_v and D_x=diag(x_v). Then Cov(a·X,b·R)=a^T P D_x^{-1}P a=:t, whereas
[
\operatorname{Var}(b\cdot R)=t-\sum_v r_vb_v^2-\sum_{uv\in E}w_{uv}(b_u-b_v)^2.
]
If t>0, equality Var(a·X)=t in Cauchy–Schwarz forces the two nonnegative corrections to vanish. Every edge weight is positive, since the empty independent set has positive probability. Hence b is constant on connected components. Every connected nonclique graph contains an induced three-vertex path, whose middle vertex has r_v>0 (the endpoints may be simultaneously selected). Thus b and a vanish on that component. On a clique component, p_v/x_v=1/(1+sum x), so constancy of b is constancy of a. Conversely a constant weight times the Bernoulli occupancy of a clique has variance a^2 sum x/(1+sum x)^2, exactly the reference sum. Components are independent. This also covers a=0.

For uniform activities lambda and a_v=1, Cauchy gives Var|I|>=sum p_v^2/lambda>= (E|I|)^2/(n lambda), recovering the previous scalar result. The first inequality is strictly strengthened by any induced P3 on a component carrying nonzero weights.

A purely marginal version of the middle bound is available for d_v>=2:
[
P(B_v\ge2)\ge\frac{\sum_{u\sim v}p_u-1+(1+1/x_v)p_v}{d_v-1}.
]
Indeed E B_v<=P(B_v>=1)+(d_v-1)P(B_v>=2), and P(B_v>=1)=1-(1+1/x_v)p_v. For d_v<=1 the correction vanishes. This gives a degree-and-marginal lower bound on the covariance without requiring pair probabilities.

## Scope

The matrix result is exact for all positive activities and is independent of the degree-sequence occupancy conjecture. It gives a quantitative variance lower bound even for signed linear combinations, a stronger local correction from multi-neighbour occupation, and the exact equality directions. It does not by itself establish the full Davies–Kang conjecture or resolve a separately posed open problem. No original-solution count increment.
