# Real-s weighted-set chromatic coefficients: forest scaling and universal leading gaps

Agent 51, 2026-12-12. New partial results for the formal real-valued distinguished-color parameter in Shrock–Xu, Weighted-Set Graph Colorings, arXiv:0911.4218, equations (2.6), (2.9), §II.C (2.45). The algebraic definition removes the integral q,s restrictions; our domain is s>=0 and 0<=w<=1. Integer s is already covered by A99's internally verified additive-coset proof, and the original Chang–Shrock is already counted once. No new complete original count or independent review is claimed here.

Write Phi(x)=(-1)^n Ph(G,-x,s,w)=sum_{j=0}^n a_j x^(n-j). Fix an edge order. Whitney's cancellation involution toggles the largest edge of the selected broken circuit without changing components, so
    Phi(x)=sum_{F NBC forest} prod_{C in components(F)} (x+s(1-w^|C|)).
See A45's review for this cancellation. Put d=1-w, u=s*d, and h_b=1+w+...+w^(b-1). The component factor is x+u*h_b; this also makes sense at w=1 independently of the original parameterization. All coefficients are nonnegative; all are positive for s>0,w<1 because F=empty contributes (x+u)^n. We seek the stronger factorial log-concavity j a_j^2 >= (j+1) a_(j-1)a_(j+1).

## 1. Forests for every real s>=1; arbitrary girth leading range

Let G be a forest, and allow even vertex-dependent w_v in [0,1] and edge penalties p_e in [0,1]. For lambda=1/s, apply A99's integer-one-distinguished-color theorem with the same vertex weights and edge penalties lambda*p_e. Its polynomial is
    Z_lambda(q)=sum_A (-1)^|A| lambda^|A| prod_{e in A}p_e
                 prod_C (q-1+prod_{v in C}w_v).
Every A is a forest, so |A|+#C=n. Therefore lambda^(-n) Z_lambda(lambda*q) is exactly the desired real-s component polynomial with factors q-s(1-prod_C w_v) and penalties p_e. The allowed penalty range holds since s>=1. The signed coefficient magnitudes are multiplied by lambda^(-j), a geometric rescaling preserving factorial LC. This proves all inequalities for forests, all real s>=1, including noninteger s. It uses A99's exact factorial theorem (DLM Theorem 5.24 v1 (5.11), verified by A45/A22); not a new unconditional proof of DLM.

The uniform-weight forest scaling identity itself is already Shrock-Xu arXiv:0911.4218, Eq. (2.68), (2.71); the application to factorial LC, heterogeneous weights and the following girth range are the contributions here.

For any simple graph of girth g, the same scaling gives equality of the leading coefficients a_j through j<=g-2: a subset containing a cycle has rank at least g-1, and its component product has degree n-rank(A). Thus all contributing subsets are forests at these indices. Consequently the factorial inequalities hold for j<=g-3 and s>=1. This includes arbitrary heterogeneous edge and vertex weights. Acyclic graphs have no upper cutoff.

## 2. First and second factorial gaps for every simple graph, all s>=0

Let m=#edges, t=#triangles, c=c_2=binom(m,2)-t, b=c_3, where c_i are ordinary chromatic signed coefficients (counts of NBC i-edge subsets). Let k be the number of NBC 2-edge subsets whose edges meet. Then 0<=k<=c, 2c<=m^2, 3b<=(m-2)c by counting incidences of NBC 3-sets with their NBC 2-subsets. These statements also hold for m<2 (then b=c=0). Ordinary chromatic factorial LC gives 2c^2>=3mb by DLM or A99 with w=1.

For n>=2,
    a1=m+n*u,
    a2=c+m*(n-d)*u+n*(n-1)/2*u^2.
The edge contribution uses a size-2 component with h_2=2-d and n-2 singleton components. Therefore
    a1^2-2*a2 = m+2*t+2*m*d*u+n*u^2 >=0.
For n>=3, a rank-2 NBC forest is a pair of disjoint edges or a path of length 2. Their sums of component h-values are n-2d and n-2d-w*d respectively. A rank-1 forest has elementary symmetric sum of degree 2 in component h-values equal to (n-2)*((n+1)/2-d). The empty and rank-3 forests give the other terms. Hence
    a3=b+((n-2*d)*c-(1-d)*d*k)*u
       +m*(n-2)*((n+1)/2-d)*u^2+n*(n-1)*(n-2)/6*u^3.

Expansion gives 2*a2^2-3*a1*a3 = sum_{i=0}^4 G_i*u^i, where
    G0=2*c^2-3*m*b,
    G1=m*c*(n+2*d)+3*m*(1-d)*d*k-3*n*b,
    G2=m^2*(n^2/2+3*n/2+3-(n+6)*d+2*d^2)
       +n*(6*d-n-2)*c+3*n*(1-d)*d*k,
    G3=m*n*(n+2+(n-4)*d),
    G4=n^2*(n-1)/2.

G0>=0 by ordinary factorial LC. G1>=2*m*c*d+2*n*c>=0 by incidence. For G2, let H=n*(6*d-n-2). If H>=0, the m^2 factor is nonnegative, since it is at least n^2/2+n/2-3 (using d<=1), and n>=3. If H<0, use c<=m^2/2; the sum of the first two terms is at least m^2*(n/2+3+(2*n-6)*d+2*d^2)>=0. The remaining term is nonnegative. G3>=0 because n>=3 and d<=1, and G4>0. Thus the second factorial gap is nonnegative; if u>0 then strictly positive. These arguments apply to real s>=0 without any integrality restriction.

The accompanying Lean 4.36.0-rc2 file [RealColor51.lean](../sims/RealColor51.lean) checks the first polynomial identity over Int, the second gap identity over Rat, and universal rational nonnegativity under precisely the displayed scalar hypotheses. The analytic passage to all real parameters follows from the same algebra and order properties (or continuity and rational density); the graph enumeration identities and DLM dependency remain mathematical, not kernel-formalized. All four requested axiom reports contain only propext, Classical.choice, Quot.sound.

## 3. Exact all-parameter finite certificate, n<=7

The [checker](../sims/real_color_check.py) uses the complete NetworkX graph atlas (version 3.6.1), all 1253 simple graphs up to isomorphism on 0--7 vertices, including disconnected graphs. It does NOT sample real parameters. For each vertex subset B it computes the numbers S_B(k) of partitions of B into k nonempty independent sets, recursively by the block containing its least vertex. Then omega(B)=sum_k (-1)^(|B|-k)(k-1)! S_B(k)=(-1)^(|B|-1)[q]P_{G[B]}(q), the signed sum of connected spanning edge subsets by ordinary inclusion-exclusion. By factoring the component contribution, each vertex set partition has NBC-profile multiplicity prod_B omega(B). The computation of all a_j(u,w) uses this exact integer component profile and h_b(w)=sum_{i=0}^{b-1}w^i.

For each j=1,...,n-1 and k=0,...,2j, compute the polynomial g(w)=[u^k](j*a_j^2-(j+1)*a_(j-1)*a_(j+1)). Write its exact degree D and compute every coefficient of (1+z)^D g(z/(1+z)), namely sum_{i<=ell} g_i*binom(D-i,ell-i). Every coefficient is nonnegative. Thus g(w)>=0 on [0,1] (including w=1 by continuity), and the gap is nonnegative for every u>=0. This proves the full factorial inequalities for all atlas graphs and all real s>=0,w in [0,1], not just finitely many parameter samples. The run checked 56,591 coefficient polynomials; maximum degree 10; per-n counts 6,32,165,816,5460,50112 for n=2,...,7. No failure. Atlas completeness is the standard external enumeration input, not independently formally proved here.

## Remaining scope

The real-s extension for n>=8, general cycles and noninteger s, especially 0<s<1, remains open. The forest scaling does not apply when lambda>1, because A99 requires penalties in [0,1], and does not apply to cyclic subsets, because |A| may exceed rank(A). The finite certificate is evidence for an all-graph Bernstein-positive gap conjecture, not a proof of it. No change to the original internally verified result or global counts.
