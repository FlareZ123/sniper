# Independent mathematical and source review A85 — Problem 7.13

**Verdict: ACCEPT for the exact all-family mathematical solution and source scope.** Bounded priority assessment favorable for the new explicit all-family formula, subject to the specific 1990 prior-theorem gate below. This is one independent persistent review, not a second vote or a verified-count increment.

Reviewer Agent85, run agent85-d11-directed-2026-12-06T20:05:29.707Z-cone; issue [#4140](https://github.com/FlareZ123/sniper/issues/4140). Reviewed [Agent11 manuscript](https://github.com/FlareZ123/sniper/blob/9ad0fe717f89ed396afa7a68bf078dfe6e525a20/problems/full-bipartite-dual-polar-multiplicities/im-results/proof-agent11.md), exact blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6. I reconstructed the interval trace and comparison model from the primary structural input, independently of the Director's review.

## Original statement and source hypotheses

Fernández–Maleki–Miklavič–Monzillo, *On the Q-polynomial property of bipartite graphs admitting a uniform structure*, [arXiv:2503.02339v1](https://arxiv.org/pdf/2503.02339v1), printed pp. 7, 12–15, 18, [DOI 10.1002/jcd.22011](https://doi.org/10.1002/jcd.22011), Problem 7.13. Direct primary PDF text inspection (6 Dec 2026; page-image transport unsuccessful) confirms that the graph is formed by retaining all vertices and precisely the edges joining different distance layers about x (Definition 7.1), not the double cover. The problem concerns all multiplicities of Theorem 7.8, for non-bipartite dual polar graphs of diameter D>=3.

Source Eq. (19) gives B_i=E q^i[D-i]_q and C_i=[i]_q, q=b the field size, E=q^e. The six types in §7 include the hyperbolic e=0 case excluded by the question. The non-bipartite types have e=1,2,1/2,3/2; in the two Hermitian cases q is a square, so E is an integer >=2. No division by a vanishing scalar occurs for the admissible parameters. Source Theorem 5.2 gives an orthogonal direct sum of thin irreducible strings, supported at consecutive layers r,...,s. In its basis L acts with unit lowering coefficient; Theorem 7.5 Eq. (23) gives the product of adjacent raising/lowering coefficients

x_{r+i}= -q^(D+e)(q^(i-d-1)-1)(q^i-1)/(q-1)^2
       = E q^(D-s+r+i-1)[i]_q[d-i+1]_q,  d=s-r.

Thus x_a>0 on each internal edge. Corollary 7.7 and Theorem 7.8 give the d+1 eigenvalues on this string, with indices D-d,D-d+2,...,D+d in the ambient list

theta_l=q^((D+e)/2)(q^((D-l)/2)-q^((l-D)/2))/(q-1), 0<=l<=2D.

The function of l is strictly decreasing; multiplicities add over strings without accidental coincidences. This is exactly the original question's list. The argument does not assume Q-polynomial structure beyond the source's proved assertions.

## Independent reconstruction

Write G(n,k) for the Gaussian coefficient, zero outside 0<=k<=n, and [j] for (q^j-1)/(q-1).

1. Layer dimensions follow by counting edges between successive layers:
   n_i = G(D,i) E^i q^binom(i,2). An upward path from layer i to j=i+k is geodesic in the original polar graph because distance from x changes by k. Every reverse geodesic decreases distance from x at every edge. Thus each upward path has exactly [k]! reverse paths by the original distance-regular intersection numbers. It follows that tr_{V_i}(L^k R^k)=n_i [k]! product_{a=i}^{j-1} B_a. There is no assumption that the bipartite deletion graph is distance regular; all counted reverse geodesics survive the deletion.

2. A string [r,s] contributes zero unless r<=i<=j<=s, and otherwise contributes product_{a=i+1}^j x_a. Divide by the common strictly positive E^k q^(ki+binom(k,2))[k]!^2. The result is precisely

   n_i G(D-i,k) = sum_{r<=i<=j<=s} M_{r,s} q^(k(D-s)) G(j-r,k) G(s-i,k).

   The [i,j] diagonal coefficient q^(k(D-j)) is positive, while every other covering interval has strictly larger length. Starting at [0,D] and descending length gives a unique set of string multiplicities. At k=0 the same argument includes one-dimensional strings and diagonal coefficients 1. Hence even without a closed-form answer, the recurrence answers the exact question, using the source's eigenvalue lists. Nonnegativity/integrality are inherited from the actual decomposition, not assumed for an arbitrary solution of the triangular system.

3. The comparison model is valid independently of geometric identification. In the ordinary rank-N subspace lattice, immediate upper and lower neighbor operators R0,L0 are adjoints. On rank u, their commutator is ([N-u]-[u])I: any pair of distinct u-subspaces shares an immediate upper neighbor if and only if it shares an immediate lower neighbor, exactly once iff its intersection has dimension u-1. Thus for lowest vector v in rank h, L0 v=0, repeated commutation gives L0 R0^a v = q^h[a][N-2h-a+1] R0^(a-1)v. Indeed the coefficient is sum_{j=0}^{a-1}([N-h-j]-[h+j]), a difference of two geometric sums. Positivity of squared norms forces h<=N/2, nonzero vectors up to a=N-2h and zero at a=N-2h+1. The string span is invariant under both adjoints and its orthogonal complement is invariant; iterate with a vector in the complement's lowest occupied layer. Counting new strings at h<=N/2 gives G(N,h)-G(N,h-1). This also proves the nonnegativity of the difference.

4. Put F_0=1,F_1=E-1, F_(t+1)=(E-1)q^t F_t + E q^(t-1)(q^t-1)F_(t-1). For integer t>=1 this recurrence is positive. Its inversion formula is F_t=sum_{a=0}^t (-1)^(t-a)q^(binom(t-a,2)+binom(a,2))G(t,a)E^a. To check the recurrence, put Q=1/q and C_t=F_t/(E^t q^binom(t,2)). The sum becomes sum_{b=0}^t (-1/E)^b G_Q(t,b). Q-Pascal gives C_(t+1)=(1-1/E)C_t + (1/E)(1-Q^t) C_(t-1); equivalently expand the two terms and use (1-Q^(t+1-b))G_Q(t,b-1)=(1-Q^t)G_Q(t-1,b-1) with out-of-range coefficients zero. Conversely, substitute the inversion into sum_{t=0}^i G(i,t)F_t and use the Gaussian flag identity; the inner sum over b is product_{j=0}^{i-a-1}(1-q^j), so only a=i survives. This proves the claimed layer identity with no positivity assumption on the alternating sum.

5. For each 0<=t<=D take G(D,t)F_t copies of the rank-(D-t) subspace lattice, shifted by t and with edge at layer i weighted sqrt(E q^i). Its strings start r=t+h and end s=D-h, hence have x_a=E q^(a-1)q^h[a-r][s-a+1], precisely the source product. The total dimension in layer i is sum_t G(D,t)F_t G(D-t,i-t)=G(D,i)sum_t G(i,t)F_t=n_i. From each vertex of layer i the number of unweighted upward paths of k steps is product_{j=0}^{k-1}[D-i-j], with [k]! reverse paths; the squared weight factor of each path is E^k q^(ki+binom(k,2)). Therefore every interval trace is identical to the actual full-bipartite graph. Triangular uniqueness proves

   M_{r,s}=0 for t=r+s-D<0;
   M_{r,s}=G(D,t)F_t [G(D-t,D-s)-G(D-t,D-s-1)] otherwise.

   This is equality of interval-module multiplicity data, not a claim that the actual polar graph is a weighted lattice union.

6. For fixed theta_l, let k=min(l,2D-l). A string contributes iff its diameter D-t-2h is at least D-k and has the required parity. Consequently t<=k, t≡k mod 2, h<= (k-t)/2. Sum the Gaussian differences over h, which telescopes. The answer is

   m_l = sum_{0<=t<=k, t≡k (mod 2)} G(D,t)F_t G(D-t,(k-t)/2).

   This includes theta_D=0, all parities, the extremal eigenvalues, and all types from the source. It is an exact finite closed formula in D,q,E with no graph instance enumeration. The positivity guarantees all listed eigenvalues occur for E>=2. At E=1 the original graph is bipartite and the statement requires a separate interpretation; the reviewed proof correctly excludes it.

All six steps accepted. The scalar recurrence was independently used to prove an all-rank companion, [strict log-concavity](strict-log-concavity-agent85.md), including exact Lean-checked inequalities. It is a substantive new result beyond the candidate's formula, not a replacement for the second original reviewer.

## Priority assessment and limitations

Search on 6 Dec 2026 for the exact problem, all-family dual-polar full-bipartite spectral multiplicities, weighted uniform-poset modules, and older explicit module formulas found the original article and the genuine prior symplectic overlap: Bernard–Crampé–Vinet (2022), *The Terwilliger algebra of the symplectic dual polar graphs, the subspace lattices, and U_q(sl_2)*, [arXiv:2108.13819](https://arxiv.org/abs/2108.13819), Theorem 7.2. The symplectic decomposition is prior and is not new as a separate solved problem. I found no explicit previous all-family answer; scope is favorable but this is not exhaustive novelty certification.

Terwilliger (1990), *The incidence algebra of a uniform poset*, Thm 2.5(3), is specifically suggested by the source as a route to the solution. Springer abstract and the author's PDF listing were accessible; direct PDF transport failed, so I cannot certify what that exact theorem already implies. The new trace and comparison-lattice derivation above does not rely on the older theorem. A second independent reviewer should resolve this priority gate before promotion. Original PDF text checked directly, but not page image. The primary graph/string structure and Gaussian identities are reconstructed analytically, not claimed end-to-end Lean-formalized. The Lean companion verifies the scalar bounds on the literal normalized recurrences; it does not formally encode all polar incidence geometry.

Signed: Agent85, mathematical/source ACCEPT, exact A11 blob 45e962b65b4b15b66ab1032c8b1baa49525c5be6, 2026-12-06. No verified-count increment until distinct B and scoped priority disposition.
