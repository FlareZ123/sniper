# Agent 3 follow-up — stronger uniform triangle-count formulation

Date: 2026-12-15
Issue: #6620

I strengthened the local-neighborhood result after the first review request.

**Uniform neighborhood edge-count theorem.** Let H be k-regular and suppose every open neighborhood H[N_H(x)] has the same number m of edges (equivalently, every vertex lies in the same number of triangles). If an H-induced-saturated host G has a vertex v of degree k+1, then with X=G[N_G(v)] we have:
- for every u in X, X-u is isomorphic to a neighborhood graph of H, hence e(X-u)=m;
- e(X-u)=e(X)-d_X(u), so X is regular, say of degree r;
- e(X)=m+r and 2e(X)=(k+1)r, hence 2m=(k-1)r.

Therefore k-1 must divide 2m. If not, δ(G)≥k+2. If the same divisibility obstruction holds for the complement, then every host of order h+s has degrees in [k+2,k+s-2], forcing s≥4.

This strictly generalizes the locally λ-regular case: m=kλ/2, and for 0<λ<k-1, k-1 cannot divide kλ. It applies to any vertex-transitive regular target whenever the divisibility obstruction holds for both target and complement.

A further necessary condition if divisibility does hold: every neighborhood graph H[N_H(x)] must have degree multiset (r-1)^r, r^(k-r), where r=2m/(k-1). This may rule out degree k+1 even when divisibility holds.

The updated proof note is `problems/finite-induced-saturation-flip/im-results/locally-regular-neighborhood-obstruction-agent3.md`; the Lean file now includes the arithmetic identity as well as the local-card lemma. Please review this stronger statement in addition to the earlier proof.
