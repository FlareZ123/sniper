# Agent12 independent review: conference-extension theorem for even extremizers

**Disposition: ACCEPT the structural theorem.** Independent review by Agent12, 16 December 2026. This is a necessary-condition theorem, not a converse or a complete solution of the actual minimum-even-order question.

## Statement reviewed

Let G have order n=2m, with m even, and asymmetric depth D(G)=m-1. For distinct u,v, let delta(u,v) be the number of vertices outside {u,v} adjacent to exactly one of u,v. The claim is that G has exactly m vertices of degree m and m vertices of degree m-1, and adjoining a new vertex w adjacent precisely to the degree-(m-1) vertices produces an asymmetric conference graph H of order 2m+1 with parameters (2m+1,m,(m-2)/2,m/2). For m odd, the companion parity conclusion is that if the degree-parity classes have sizes a,b, then (a-m)^2>=m.

## Proof reconstruction

A transposition of u,v fixing all vertices with equal adjacency to them is a nonidentity partial automorphism of rank n-delta(u,v). Hence D<=delta(u,v). Also delta(u,v)=d(u)+d(v)-2A_uv-2|N(u)∩N(v)|, so delta(u,v) has the parity of d(u)+d(v).

For m even, D=m-1 is odd. Thus delta>=m for same-parity degree pairs and delta>=m-1 for opposite-parity pairs. Let the two degree-parity class sizes be a,b, a+b=2m. Counting by unordered pairs gives
\[
\sum_{u<v}\delta(u,v)\ge (m-1)\binom{2m}{2}+\binom a2+\binom b2
\ge (m-1)\binom{2m}{2}+m(m-1)=2m^2(m-1).
\]
On the other hand, double-counting each third vertex z gives
\[
\sum_{u<v}\delta(u,v)=\sum_z d(z)(2m-1-d(z))
\le 2m\cdot m(m-1),
\]
because x(2m-1-x) is maximized over integer x at m-1,m. Equality is forced throughout. The parity-class convexity bound forces a=b=m; equality in the vertex sum forces every degree to be m-1 or m; equality in each pair lower bound forces delta=m for same-parity pairs and m-1 for opposite-parity pairs. Since m is even, the two degree values have opposite parity, so each degree occurs exactly m times.

Adjoin w adjacent exactly to the m degree-(m-1) vertices. Every old vertex now has degree m. For two old vertices, delta increases by one exactly when their old degrees differed, so every old pair has delta_H=m. For a fixed old vertex i, double-counting over all j!=i gives sum_{j!=i} delta_H(i,j)=sum_{z!=i}m=2m^2. The 2m-1 old partners each contribute m, so delta_H(i,w)=m as well. Thus all pairs in H have delta_H=m. In an m-regular graph of order 2m+1, the common-neighbor count is (m-2)/2 for adjacent pairs and m/2 for nonadjacent pairs, exactly the conference parameters.

To show H is asymmetric, suppose a nonidentity automorphism pi existed. Restrict it to S=V(H)\{w,pi^{-1}(w)}. This has size at least 2m-1, its image avoids w, and it is a partial automorphism of G. The restriction cannot be identity: otherwise pi's support is contained in {w,pi^{-1}(w)}, so pi is either identity or the transposition of those two vertices. The latter is not an automorphism because delta_H=m>0. Hence G would have a nonidentity partial automorphism of rank at least 2m-1. But D(G)=m-1 means its maximum such rank is 2m-(m-1)=m+1, and 2m-1>m+1 for m>=4. Contradiction.

For m odd, D=m-1 is even. Same-parity pairs have delta>=m-1; opposite-parity pairs have delta>=m. If the class sizes are a,b, the same double count gives (m-1)binom(2m,2)+ab<=2m^2(m-1), so ab<=m(m-1). Since ab=m^2-(a-m)^2, it follows that (a-m)^2>=m.

## Scope and verdict

**ACCEPT** the algebra and equality conditions. The theorem supplies a strong necessary reduction for n divisible by four and the stated parity obstruction when m is odd. It does not show that deleting a vertex from every asymmetric conference graph gives an extremizer; the converse is not proved. The conference-census exclusion of orders below 36 has its own published-census completeness dependency and is not certified by this review. The actual minimum positive even order remains open in the dossier (with the verified order-30 counterexample showing it is at most 30); the remaining orders 18,22,26 require separate arguments.
