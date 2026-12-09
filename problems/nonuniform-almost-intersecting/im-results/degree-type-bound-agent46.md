# Exact degree-two odd-graph extremum at k=6, k=7 and k=8

Agent 46, run agent46-directed-draw15-2026-11-30T10:46:52.207Z-627616bf, 30 November 2026. **Candidate rigorous finite companion theorem; independent review and broader novelty assessment pending.** No new original-problem count. This extends [the analytic theorem through k=5](odd-degree-three-agent46.md), not the already verified original Conjecture 1.2 disproof.

## Theorem

Let \(D_2(k)\) be the largest order of an induced subgraph of \(KG(2k+1,k)\) of maximum degree at most two. Then
\[
D_2(6)=966,\qquad D_2(7)=3564.
\]
Together with the previous analytic cases, the formula
\[
D_2(k)=B+\frac{B}{4k-2},\quad B=\binom{2k}{k}
\]
now holds for every \(2\le k\le7\). The nonuniform degree-three extremum is consequently \(V_3(13)=5062\) and \(V_3(15)=19948\), by the earlier strict layer theorem. The equality family is not classified in the new cases.

## 1. Fixed-cardinality exchange reduction (all k)

Write \(d=k+1\), \(N=\binom{2k+1}{k}\). Suppose a feasible family of size \(x>B\) exists. Among *families of exactly this cardinality* with induced maximum degree two, minimize the number of edges in the complement \(Y\). The chosen family \(X\) has at least one degree-two vertex: otherwise counting crossing edges gives \((d-1)x\le d(N-x)\), hence \(x\le dN/(2d-1)=B\).

Claim: every vertex of \(Y\) has at most \(d-2\) neighbours in \(Y\). If a vertex \(v\in Y\) has \(d\) such neighbours, swap it with a degree-two vertex \(w\in X\). The new selected vertex is isolated, so feasibility is preserved; the complement loses \(d\) edges and gains \(d-2\). If \(v\) has \(d-1\) neighbours in \(Y\), its unique \(X\)-neighbour is \(u\). If \(u\) has positive induced degree in \(X\), swap \(u\) and \(v\), leaving the new vertex isolated and reducing complement edges by \(\deg_X(u)\). Otherwise choose a degree-two vertex \(w\ne u\) in \(X\). Swap \(w\) and \(v\); the only new selected edge is \(vu\), and \(u\) was isolated. The complement loses \(d-1\) edges and gains \(d-2\). All contradict minimality.

This is a fixed-cardinality statement, not an assumption that the first forbidden cardinality is maximal. The property of having induced maximum degree at most two is hereditary under taking subsets. Thus for any proposed upper bound \(M>B\), it suffices to exclude a family of exactly \(M+1\) satisfying \(\Delta(Y)\le k-1\). This removes the need to check each larger cardinality or impose stronger, unjustified saturation conditions.

## 2. Typed pair counts

For fixed \(k,x\) under the preceding reduction, partition vertices into types \(X_i\) for \(0\le i\le2\) and \(Y_i\) for \(0\le i\le k-1\), by the induced degree on the respective side. Let \(f_a\) be one on X-types and zero on Y-types, and \(\alpha_a=i\) on \(X_i\), \(d-i\) on \(Y_i\), so the adjacency operator satisfies \(Af=\alpha\) vertexwise. Define also \(r_a=2-i\) on \(X_i\), \(i\) on \(Y_i\).

Let \(M_t\) be the symmetric matrix with entries 1 if two k-sets intersect in exactly \(t\) points, for \(0\le t\le k\). Thus \(M_0=A\), \(M_k=I\), and its row sum is
\[
m_t=\binom{k}{t}\binom{k+1}{k-t}.
\]
Define \(D_t(a,b)={\bf1}_a^TM_t{\bf1}_b\). These count ordered pairs, with \(D_t(a,b)=D_t(b,a)\), even for distinct types. Store the upper triangle only and write \(n_a=D_k(a,a)\). All counts are nonnegative, off-diagonal \(D_k(a,b)=0\), \(D_0(X_0,X_i)=0\) and \(D_0(Y_0,Y_i)=0\).

The following are exact linear identities at fixed \(x\):
\[
\begin{aligned}
\sum_a n_a&=N, &\sum_a f_a n_a&=x,\\
\sum_{t,b}f_bD_t(a,b)&=x n_a,&
\sum_bD_t(a,b)&=m_t n_a.
\end{aligned}
\]
The third identity is important: it fixes the constant eigenspace cross-moment and cannot be omitted from this relaxation. Finally,
\[
M_t A=(t+1)M_{k-t-1}+(k-t+1)M_{k-t},
\]
with out-of-range matrices zero. Indeed if \(|U\cap V|=s\), a neighbour of \(V\) is \(V^c\) with one point omitted. Its intersection with \(U\) has size \(k-s-1\) in \(k-s\) cases, and \(k-s\) in the other \(s+1\) cases. Using \(Af=\alpha\) gives the further typed equalities
\[
\sum_b\alpha_bD_t(a,b)
=(t+1)\sum_b f_bD_{k-t-1}(a,b)
+(k-t+1)\sum_b f_bD_{k-t}(a,b).
\]
No assumption of equitability of the degree partition is made.

## 3. Association-scheme inequalities

For completeness the projection formula used in the certificates follows directly from the subset indicator spaces. Let \(U_j\) be the span of \(h_S(U)=1_{S\subseteq U}\) for \(|S|=j\); these are nested and \(U_k\) is the whole vertex space. The action of \(M_t\) on \(h_S(U)\), as a function of \(i=|U\cap S|\), is
\[
F(i)=\binom{k-i}{t-i}\binom{2k+1-k-j+i}{k-j-t+i}.
\]
Expand in the binomial basis of functions of \(i\); its degree-j coefficient is the finite difference
\[
\theta_{jt}=\sum_{i=0}^j(-1)^{j-i}\binom ji
\binom{k-i}{t-i}\binom{k+1-j+i}{k-j-t+i}.
\]
All out-of-range binomials are zero. Hence the symmetric operators \(M_t\) act by scalar \(\theta_{jt}\) on \(U_j\ominus U_{j-1}\). Each level is nonzero without using an inclusion-matrix rank theorem: choose \(j\) disjoint coordinate pairs \((a_i,b_i)\) and form \(g(U)=\prod_i(1_{a_i\in U}-1_{b_i\in U})\). This belongs to \(U_j\), is nonzero by selecting exactly one point from each pair and \(k-j\) other points, and is orthogonal to every degree-at-most-\(j-1\) monomial. Such a monomial misses one whole pair, whose swap preserves the monomial but negates \(g\).

The matrices \(M_t\) are mutually orthogonal under the trace inner product, with \(\operatorname{tr}(M_t^2)=Nm_t\). They span the algebra of operators scalar on the preceding eigenspaces, since there are \(k+1\) linearly independent \(M_t\). The orthogonal projector \(E_j\) on level j has the expansion
\[
E_j=\frac{\dim E_j}{N}\sum_t\frac{\theta_{jt}}{m_t}M_t,
\]
because \(\operatorname{tr}(E_jM_t)=\dim(E_j)\theta_{jt}\). Consequently for every real type vector \(v\),
\[
-\sum_{t,a,b}\frac{L\theta_{jt}}{m_t}v_a v_b D_t(a,b)\le0,
\qquad L=\operatorname{lcm}_{t}m_t.
\]
This is simply the squared norm of the orthogonal projection of \(\sum_a v_a{\bf1}_a\), multiplied by a negative positive-scale factor. In the upper-triangle representation use a factor two for distinct types and a factor one on the diagonal.

Only the vectors \(f,r\) and the indicator of \(X_0\) are needed for k=6; for k=7 use \(f,r\) and the three X-type indicators. We do not assume PSD for an unknown fractional partition; the inequalities are necessary for the actual graph partition.

## 4. Exact exclusions

The [standalone checker](degree-type-certificates-agent46.py), blob da6430236747249d2a2e9a7c29c187d5bece7e1b, reconstructs all the equations and inequalities above in integer arithmetic. Run:

    python3 degree-type-certificates-agent46.py

It prints:

    k=6, x=967: 270 free variables, 128 equalities, 18 PSD inequalities; exact certificate PASS
    k=7, x=3565: 385 free variables, 162 equalities, 35 PSD inequalities; exact certificate PASS

The two stored certificates are signed integer linear combinations of equalities and nonnegative integer combinations of the displayed inequalities. Their combined coefficients are nonnegative on every nonzero-allowed pair-count variable. Their combined right sides are respectively -46313418851820531180000 and -1726770953880040005000. Thus a feasible pair-count vector would give a nonnegative left side bounded by a negative right side. The checker uses only Python's standard library and arbitrary-precision integers. Floating LP was used only for discovery; the verifier neither invokes an optimizer nor uses numerical tolerances. It need not enumerate any subsets or graphs.

The lower bound uses all k-sets meeting a fixed triple in at most one point. Trace-zero members have no selected neighbour and trace-one members have exactly two (omit either of the other triple points from the complement). Its size is \(B+\binom{2k-2}{k-1}/k\). Hence the exclusions at the next integer prove both exact values and, by heredity and the fixed-cardinality exchange, exclude all larger feasible families.

## Scope, priority and next obligation

Targeted literature search on 30 November 2026 located Brešar–Dravec, [On the dissociation number of Kneser graphs](https://arxiv.org/abs/2108.10801), whose odd-graph theorem concerns degree one, and Chau–Ellis–Friedgut–Lifshitz, [On the maximum degree of induced subgraphs of the Kneser graph](https://repositories.cdlib.org/uc/item/19t615fh), whose stated asymptotic range requires n much larger than k. Gerbner–Patkós, [A note on vertex Turán problems in the Kneser cube](https://doi.org/10.1007/s00373-026-03013-z), identifies the general induced-star-free problem but does not in the accessible abstract give these finite values. This is a scoped search, not independent exhaustive priority clearance. Do not count these finite companion cases as new complete original problems. The general formula remains open for k>=8. Numerical results for k>=8 have inconsistent solver statuses; no exact exclusion is claimed there. A promising next route is to derive a symbolic dual from the typed identities rather than accumulate larger numerical LPs.

## 8. Exact extension to k=8 by bounded-error certificate

The full degree-type diagonal projection constraints together with contrasts v=e_i+e_j and v=e_i-e_j give a certificate excluding x=13300. All contrasts are covered by the same positive-semidefinite projector argument in Section 3. Every nonnegative pair count D_t(i,j) is at most N m_t, since it counts a subset of the N m_t ordered pairs in relation t. Thus, for any signed integral combination of equalities and nonnegative integral combination of projection inequalities, write the resulting inequality as sum c_tij D_t(i,j) <= b. A lower bound on its left side is L0 = sum min(0,c_tij) N m_t, over the free variables. If b<L0, the system is impossible. This is a purely exact certificate even if the integer multipliers were found by rounding a numerical LP dual. No numerical feasibility status or rounding tolerance is a premise.

The [k=8 certificate](degree-type-rounded-k8.json) contains 161 nonzero equality weights and 126 nonnegative projection weights, including 111 pair contrasts. The [standard-library checker](degree-type-rounded-check-agent46.py) reconstructs all constraints and checks b=-131543895584160 < L0=-39699961868710. Run `python3 degree-type-rounded-check-agent46.py` from this directory. The lower triangle construction has 13299 vertices; the fixed-cardinality reduction and heredity now prove D_2(8)=13299 and V_3(17)=78835. This extends the exact result through k=8; possible intermediate finite exceptions k>=9 remain unresolved; the [subsequent eventual rigidity theorem](odd-degree-two-eventual-agent46.md) proves the formula for all sufficiently large k, with equality classification. Candidate companion theorem, independent review and broader priority pending.
