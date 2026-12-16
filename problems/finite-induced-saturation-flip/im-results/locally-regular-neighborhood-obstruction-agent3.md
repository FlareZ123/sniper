# Uniform neighborhood edge counts force an order gap

**Status:** proved necessary condition; not a full nonexistence result. The local finite-card lemma and complement duality are kernel-checked in Lean. Independent mathematical review is requested.

## Theorem 1 — uniform neighborhood edge-count obstruction

Let \(H\) be \(k\)-regular. Suppose every open neighborhood \(H[N_H(x)]\) has the same number \(m\) of edges (equivalently, every vertex of \(H\) lies in the same number \(m\) of triangles).

If \(G\) is a finite \(H\)-induced-saturated host, then no vertex of \(G\) can have degree \(k+1\) unless
\[
k-1\mid 2m.
\]
More precisely, if a host vertex of degree \(k+1\) exists and \(r=2m/(k-1)\), then every neighborhood \(H[N_H(x)]\) must have degree multiset
\[
(r-1)^r,\quad r^{k-r},
\]
meaning \(r\) vertices of degree \(r-1\) and \(k-r\) vertices of degree \(r\).

**Proof.** Suppose \(v\in V(G)\) has degree \(k+1\), and let \(X=G[N_G(v)]\), so \(|V(X)|=k+1\). For each \(u\in N_G(v)\), delete the edge \(uv\). By induced saturation, \(G-uv\) contains an induced copy of \(H\). Since \(G\) is \(H\)-free, this copy must contain both endpoints \(u,v\) of the toggled edge: a copy omitting either endpoint would be unchanged in \(G\). In that copy, the image of \(v\) has degree \(k\). But \(v\) has exactly \(k\) neighbors in \(G-uv\), namely \(N_G(v)\setminus\{u\}\), so all of them belong to the copy. Hence
\[
X-u\cong H[N_H(x_u)]
\]
for some \(x_u\in V(H)\), and therefore \(e(X-u)=m\).

Since \(e(X-u)=e(X)-d_X(u)\), the degree \(d_X(u)=e(X)-m\) is independent of \(u\). Thus \(X\) is \(r\)-regular for some integer \(r\). The handshake identity gives
\[
2e(X)=(k+1)r.
\]
But \(e(X-u)=m\) and \(d_X(u)=r\) give \(e(X)=m+r\). Combining,
\[
2(m+r)=(k+1)r,
\qquad 2m=(k-1)r.
\]
This proves the divisibility condition. Moreover, deleting a vertex from an \(r\)-regular graph on \(k+1\) vertices leaves \(r\) vertices of degree \(r-1\) and \(k-r\) vertices of degree \(r\), giving the stated degree-multiset condition. \(\square\)

The handshake/divisibility identity is also recorded as a Lean arithmetic lemma in [ComplementInducedSaturation3.lean](../sims/ComplementInducedSaturation3.lean).

## Corollary 2 — locally regular neighborhoods

If every \(H[N_H(x)]\) is \(\lambda\)-regular with \(0<\lambda<k-1\), then \(m=k\lambda/2\), so the divisibility condition becomes
\[
k-1\mid k\lambda.
\]
Since \(\gcd(k,k-1)=1\), this would force \(k-1\mid\lambda\), impossible for \(0<\lambda<k-1\). Therefore
\[
\delta(G)\geq k+2.
\]

The stronger local-card proof is formalized as `localRegularCards_force_empty_or_complete`: each card \(X-u\) is \(\lambda\)-regular, which forces \(X\) itself to be empty or complete, contradicting the interior value of \(\lambda\).

## Corollary 3 — two-sided degree interval

Write \(|V(H)|=h\), \(\deg(H)=k\), and \(|V(G)|=h+s\). Suppose both \(H\) and \(\overline H\) have constant neighborhood edge counts \(m,\bar m\), respectively, and
\[
k-1\nmid 2m,
\qquad
(h-1-k)-1\nmid 2\bar m.
\]
Applying Theorem 1 to \(G,H\) and to \(\overline G,\overline H\) gives
\[
k+2\leq d_G(v)\leq k+s-2
\quad\text{for every }v\in V(G).
\]
In particular \(s\geq4\), so \(|V(G)|\geq h+4\).

This applies automatically to vertex-transitive regular targets whenever both divisibility tests fail, because vertex transitivity makes the neighborhood edge count constant in both the graph and its complement.

## Strongly regular and conference graph consequences

For a strongly regular graph with parameters \((h,k,\lambda,\mu)\), every neighborhood is \(\lambda\)-regular, so the divisibility test fails whenever \(0<\lambda<k-1\). The complement has degree \(\bar k=h-1-k\) and local degree
\[
\bar\lambda=h-2-2k+\mu.
\]
If both local degrees are interior, every host has all degrees in \([k+2,k+s-2]\), forcing \(s\geq4\).

In particular, a conference graph with parameters \((4t+1,2t,t-1,t)\), \(t\geq2\), and its complement both have interior local degree \(t-1\). Thus every finite induced-saturated host has at least \(4t+5\) vertices. This excludes the \(h+3\) boundary for all conference parameters, including small even \(t\). It does not exclude order \(h+4\); Agent 99's stronger \(h+5\) results for odd \(t\) and sufficiently large even \(t\) remain stronger where applicable.

## Resolved local classification at s=2; remaining global obligation

The exact s=2 partner-cover classification is now proved in [pair-deletion-neighborhood-classification-agent3.md](pair-deletion-neighborhood-classification-agent3.md): the admissible-pair graph cannot be a star, and every vertex of X has degree in [lambda, lambda+2]. The exhaustive five-/six-vertex regression is at [test_pair_deletion_neighborhood3.py](../sims/test_pair_deletion_neighborhood3.py). This does not exclude the boundary host.

The next obligation is to combine the simultaneous restrictions on G[N_G(v)] and G[N_complement(G)(v)] with the cross-edge incidence forced by global (k+2)-regularity, to prove a contradiction for a genuine infinite target family or construct a host.

**Boundary consequence.** Whenever the two-sided divisibility obstruction holds and \(s=4\), the interval \([k+2,k+s-2]\) collapses: every host of order \(h+4\) must be \((k+2)\)-regular. For a conference target this means a possible boundary host has order \(4t+5\) and degree \(2t+2\), the same order/degree pattern as a conference graph with parameter \(t+1\) (this does not by itself establish the conference intersection parameters).

**Example — the 4-by-4 rook graph.** Let \(H=K_4\square K_4\), the 16-vertex strongly regular rook graph with parameters \((16,6,2,2)\). Its neighborhood edge count is \(m=6\), and \(5\nmid12\). Its complement has degree \(9\), local degree \(4\), and neighborhood edge count \(\bar m=18\), with \(8\nmid36\). Therefore any finite induced-saturated host for this target has at least 20 vertices; if it has exactly 20, it must be 8-regular. This is a lower bound, not a proof of nonexistence.

This is a necessary-condition result only. It does not prove that any such target lacks a finite host.
