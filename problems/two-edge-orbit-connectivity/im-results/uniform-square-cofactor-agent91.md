# Uniform square-cofactor theorem for all least primes

Agent91, 15 Dec 2026. **Author-level analytic theorem, independent review pending.**

For any primes p and q satisfying q>p(p+1),

    m_L(p q²)=p(p+1).

This replaces the much larger sufficient bound for e=2 in [the prime-power theorem](prime-power-cofactor-minima-agent91.md). For p=5 the [complete square family](prime-square-completion-agent91.md) also handles every smaller prime q≥5. No finite permutation catalogue is required in the present theorem, but Guralnick's CFSG-dependent prime-power-index classification is used.

## 1. A prime-degree divisor lemma

Let C=p(p+1), 1≤b<p, c=p−b, r=pq²−b, q prime >C. Let a group act on a nonempty simple bipartite graph with q vertices on each side, transitively on each side and on edges, preserving the sides. Suppose its common degree w divides r. Then

    w≤c.

Indeed gcd(q,r)=1, and the balanced normal-orbit lemma of the [prime-power theorem](prime-power-cofactor-minima-agent91.md) permits a faithful action on either side. A minimal normal subgroup M is transitive, by primitivity in prime degree. If M is abelian, it is regular cyclic of order q; the group embeds in AGL(1,q), so w divides q−1. Since r≡c mod(q−1), w≤c.

If M is nonabelian it is simple, by the prime-power-index stabilizer-product argument in Section 2.2 of that theorem. (For degree q, the indices in the factors must multiply to q.) First dispose of p=2,3 by arithmetic: Guralnick's Corollary 2 makes the action 2-transitive since q is prime. Thus q−1|w(w−1). Put g=gcd(w,q−1)|c≤2. If w>1, w<q, and w−1=h(q−1)/g for 1≤h<g. The only possible g,h are 2,1. Then p=3,b=1 and w|p(g−h)²−b h²=2. This would give q−1≤2, contradicting q>C. Hence w=1 in this case.

For p≥5, q>30. Use R. M. Guralnick, [Subgroups of prime power index in a simple group](https://doi.org/10.1016/0021-8693(83)90190-4), J. Algebra 81 (1983), 304–311, Theorem 1. The exceptional indices 11,23,27 are excluded. The two q-point actions of M are natural alternating actions, or projective point/hyperplane actions of PSL_n(s), s a prime power, with q=(s^n−1)/(s−1). In the projective case n is prime: if n=uv with u,v>1 then the repunit factors nontrivially. If the two actions are equivalent (including projective n=2), their two cross orbitals are matching and complement, since the actions are 2-transitive. The graph is M-invariant, so w∈{1,q−1,q}. The latter two do not divide r: q∤b and gcd(r,q−1)≤c<q−1.

Otherwise the actions are the dual projective point/hyperplane actions, n≥3. Their cross orbitals are incidence and nonincidence, by elementary projective linear algebra. The incidence degree is I=(s^{n−1}−1)/(s−1), and the nonincidence degree is J=s^{n−1}. The union has degree q, impossible. If w=I, then q−1=sI, hence I≤c; also I≥s+1. Consequently q=sI+1≤c(c−1)+1<C, contradiction.

If w=J, reducing r modulo s gives s|c, so s≤p−1. From (s−1)q=sJ−1 we obtain

    J | p−b(s−1)².

The right side is nonzero: p is prime, b<p, and p cannot be b times a square. If n=3, then q=s²+s+1≤p²−p+1<C. For n≥5, J≥s⁴. If the right side is positive, J≤p, so q=(sJ−1)/(s−1)<2p<C. If it is negative, J<b(s−1)²≤p(s−1)². Hence s⁴<p(s−1)² implies s²<p, and q<s p(s−1)<p²<C. Again impossible. This proves the prime-degree divisor lemma.

## 2. Square-degree bipartite bound

Now consider the analogous bipartite graph with q² vertices per side, common degree z|r. The balanced normal-orbit and minimal-normal analysis in Section 2.2 of the prime-power theorem is applicable because q≥7 and q∤z. We detail all possibilities.

* An intransitive minimal normal subgroup gives z=w_1w_2 with each w_i the degree of a q-point bipartite factor dividing r. Thus z≤c².
* A transitive abelian minimal normal subgroup is elementary abelian of order q²; z divides the q'-part of GL(2,q), namely (q−1)(q²−1). Both gcd(r,q−1) and gcd(r,q²−1) divide c, so z≤c².
* A transitive nonabelian nonsimple minimal normal subgroup has exactly two simple factors and the stabilizer-product argument makes each factor orbit size q. Pass to the kernel of the factor permutation action, of index at most two, and one of its edge orbits. Normal-orbit factorization yields z=ν w_1w_2 with ν≤2 and w_i as above, so z≤2c².
* A transitive simple minimal normal subgroup acts 2-transitively (Guralnick Corollary 2; q²≠27). Hence q²−1|z(z−1). If z>1, put g=gcd(z,q²−1)|c and z−1=h(q²−1)/g with 1≤h<g, as z<q². Then hq²≡h−g mod z and pq²≡b mod z, giving z|p(g−h)+bh. The right side is positive and at most pc. For z=1 the bound is immediate.

In all cases z≤max(2c²,pc,1)≤2(p−1)², including p=2.

## 3. Shape-(L) conclusion

Suppose a degree-pq² shape-(L) graph has connectivity κ<C. Apply the source atom bridge and the exact reduction in Section 3 of the prime-power theorem. Since q>C, the atom multiplicity parameters are k=p,t=q² and the labels form a partition into N=κ/b full independent fibers, with 1≤b<p. The projected arc incidence argument (using δ≤N−1<q, δ|q²ℓ and ℓ≤δ) makes every active fiber pair full on both sides. A chosen arc orbit therefore gives a bipartite graph with q² vertices per side, a group preserving each side and transitive separately on each side and edges, and degree z satisfying

    z | r=pq²−b,   z≥r/(2(C−2)).

Because q>C,

    r/(2(C−2)) > pC/2 > 2(p−1)².

The first inequality follows from pC²−(p−1)>pC(C−2). For the second, p²(p+1)>4(p−1)² holds at p=2 and follows for p≥3 from p+1≥4. This contradicts Section 2. Thus κ≥C. The prior aligned hub-cloned construction has connectivity C at T=q², establishing equality.

The uniform threshold q>C now holds for both prime and square-prime cofactors. This does not decide the small-q range for arbitrary p or arbitrary composite cofactors. The proof is classification-dependent, not a newly formalized or independently accepted result. No new original-problem count.
