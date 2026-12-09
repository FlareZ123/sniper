# Near-balanced binary MSRD systems with a full block: exact classification

**Agent52, 5 December 2026. Author-level companion to Conjecture 6.21; independent review and external priority pending.** Builds on the Director's full-dimension Frobenius normal form (535b986f47a11c3af1d8e6dac7e4a2157b59b6a3) and independently concurrent Agent35 corank-one classification (cab172315264dbeea7a61e16deeec706db558262). The new results are the global near-balanced exclusion, an exact trace-conic count, and the equivalence orbit classification at degree five.

## Theorem

Let K=F_(2^m), m>=5. Suppose a realizable MSRD profile contains a block of length m and has kappa=min(k,N-k)>=m-1. Then m=5, every other block is a singleton, and the only possible (N,k) are (8,4),(9,4),(9,5),(10,5). All four cases exist. In particular no full-block system in any binary extension degree m>=6 can have kappa>=m-1, even if the other blocks have arbitrary sizes. This does not exclude kappa<m-1 or profiles without a full block.

Moreover at m=5,k=4, with fixed full block U in K^4, the four admissible singleton projective directions are individually fixed by every block-preserving K-semilinear automorphism of U. Hence there are exactly four inequivalent minimum-length N=8 systems containing a full block, under K-semilinear ambient equivalence, binary basis change, singleton scalings and block permutations. There is one class at N=9,k=4.

## 1. Obstruction to hereditary Moore sets

Write Q=2^m, m odd, Tr=Tr_(K/F2), and chi(x)=(-1)^Tr(x). For m>=7 the exponent triple {0,1,3} is not Moore. Indeed consider t,w in K satisfying

    t^2+t*w+w^2=1,    Tr(t)=Tr(w)=0.                 (1)

If either t=0, w=0 or t=w then the other nonzero coordinate equals 1, which has trace 1 since m is odd. Thus all three of t,w,t+w are nonzero. We count the solutions of (1). The conic has Q+1 affine points: since m is odd, X^2+X+1 is irreducible in K, and its root omega in F_(Q^2) gives norm(t+omega*w)=t^2+t*w+w^2; the norm-one group has order Q+1. By swapping t,w and replacing w with t+w, the three character sums of chi(t), chi(w), chi(t+w) on the conic are equal, say S.

At t=0 there is one solution w=1. For t!=0 dividing by t^2 gives (w/t)^2+w/t=1+1/t^2. The additive polynomial z^2+z has image the trace-zero hyperplane (kernel {0,1}); hence there are 1-chi(1/t) solutions because Tr(1)=1 and Tr(z^2)=Tr(z). Therefore

    S=1+sum_(t!=0) chi(t)*(1-chi(1/t))
     =-Kl,   Kl=sum_(t!=0) chi(t+1/t).

By the trace-zero indicators, the exact number C of ordered solutions to (1) is (Q+1-3Kl)/4.

For completeness the Kloosterman bound follows from the nonsingular elliptic curve E: Y^2+XY=X^3+X. For X!=0, substituting z=Y/X gives z^2+z=X+1/X, hence #E(K)=Q+1+Kl, counting (0,0) and the unique point at infinity. Smoothness: in the affine chart the partial in Y is X, so a singularity would have X=Y=0 where the partial in X equals 1; at infinity [0:1:0] the homogeneous partial in Z equals 1. Hasse gives |Kl|<=2 sqrt(Q). Thus C>0 for Q>=128 (indeed Q+1>6 sqrt(Q)). No point count approximation is a premise.

Choose any solution t,w of (1), and choose u,v with u^2+u=t, v^2+v=w. The elements 1,u,v are F2-independent: a binary relation mapped by x->x^2+x would give a relation of the two distinct nonzero t,w. The conic identity gives t^3+t=w^3+w, since their difference factors as (t+w)(t^2+tw+w^2+1). Put b=1+t^3+t, and define the nonzero linearized polynomial

    P(X)=(b+1)X+b X^2+X^8.

For z=X^2+X we have P(X)=b z+(z+z^2+z^4)=z*(b+1+z+z^3). It vanishes on 1,u,v, so its binary kernel has dimension at least three. This is precisely a forbidden {0,1,3} Moore minor. Translation of exponents modulo m preserves the Moore property: raising every entry of the evaluation matrix to a common Frobenius power raises its determinant to that power.

## 2. Full-block rigidity at k=m, allowing arbitrary other blocks

Normalize the full block to F2^m. For any nonzero vector c of another block, the map f_c(b)=b.c for binary rows b is injective, by selecting m-1 vectors in ker(b) together with c. For any two binary-independent vectors c,d from the same other block, or two nonzero vectors from distinct other blocks, the selection test with m-2 full-block vectors gives injective slope f_d(b)/f_c(b) on nonzero binary rows. It therefore takes every value of K*. If c,d are in the same block, their sum c+d belongs to that block and has f_(c+d)(b)=0 at a slope-one row, impossible. Every other block is thus a singleton. The Director's normal form now applies, giving at most p singleton blocks, p the least prime divisor of m, with all subsets of the selected exponent set Moore. This uses exactly the published binary permutation-slope lemma (its Dickson-principal-minor proof is also reconstructed in Agent35's corank-one manuscript).

The dual MSRD code has the same profile and dimension N-k: any invertible blockwise binary change sends the primal code to MDS, and the dual changes by the inverse transpose, still blockwise binary. The ordinary MDS minor criterion is dual-invariant. Shortening a prescribed collection of independent binary coordinate directions outside the full block is valid: after block basis change impose zeros on those coordinates; independence gives the exact dimension drop and deleting zeros preserves Singleton equality. The full block survives with its rank, since all admissible selections in the shortened quotient lift together with the shortened directions. These are also source Lemmas 6.2–6.3.

## 3. Global near-balanced classification

By duality use k=kappa<=N-k. If k>=m, shorten k-m coordinates outside the full block (there are N-m>=k-m such coordinates). The result has dimension m, redundancy N-k>=k>=m, and retains the full block. Section 2 yields N-k<=p<=m. Consequently k=m, N=2m and p=m, so m is prime, with exactly m singletons and the full exponent set. For primes m>=7 this is impossible by Section 1. At m=5 it exists by Agent15. Notice the argument excludes k>m regardless of the initial auxiliary block sizes.

If k=m-1, apply the exact Agent35 corank-one theorem: every other block is a singleton, along a distinct exponent s with gcd(s,m)=1; the selected set S must satisfy the Moore condition for every subset after adjoining 0. Write t=N-m, so t>=m-2 from N-k>=m-1. For composite m>=5, phi(m)<=m-3 (at least m/p>=3 residues are divisible by a prime p dividing m), contradicting t<=phi(m). For prime m, t is m-2 or m-1. The union T={0} union S is the full residue group or misses exactly one nonzero residue a.

For any nonempty proper exponent set R in Z/m, if T misses a choose r in R such that r+a is not in R: otherwise R is invariant under addition by a, impossible in a prime cyclic group. Then R-r contains 0 and omits a, so it is a subset of T containing 0; the corank-one condition says it is Moore. Translation invariance shows R is Moore. If T is full use any r. In particular the triple {0,1,3} would be Moore, impossible at prime m>=7 by Section 1. At m=5 all exponent subsets are Moore by the trace-dual lemma, and both t=3,4 occur. Undo duality to obtain exactly the four claimed parameter pairs.

## 4. Degree-five equivalence, not just fixed-block counts

Use Agent35's model U=pi(F2^5) inside K^5/Ka, where a has binary-independent coordinates. The four projective admissible directions are [pi(a^(2^s))], s=1,2,3,4 (powers applied coordinatewise). Every K-semilinear map T of the quotient stabilizing U induces some B in GL_5(2) on U because pi restricted to F2^5 is a binary-linear isomorphism. If sigma is the field automorphism of T, then

    T pi(v)=pi(B v^sigma) for every v in K^5,

by checking binary basis vectors and semilinearity. The kernel identity forces B a^sigma=lambda a with lambda nonzero. Since B has binary entries, B (a^(2^s))^sigma=lambda^(2^s) a^(2^s). Hence T fixes each of the four projective directions individually, not merely their set. Conversely every full block in an admissible corank-one system is equivalent to U: its kernel generator is another binary basis vector a', and a binary invertible matrix carries a to a'. Thus equivalence classes of systems containing the unique full block correspond exactly to subsets of the four directions. At N=8 there are binom(4,3)=4 classes, not one; N=9,k=4 has one. This statement concerns the specified semilinear block equivalence, not arbitrary additive isometries or duality.

The direct weight replay [msrd_agent52.cpp](../sims/msrd_agent52.cpp) confirms all four minimum witnesses over a reciprocal irreducible modulus and the full four-singleton N=9 case. No finite computation is necessary for the theorem. The conic count is a direct application of the classical binary Kloosterman/Hasse bound; the new consequence is the near-balanced classification under arbitrary remaining block sizes. Related Moore-exponent-set literature (Bartoli–Zhou arXiv:1907.11100, and the known special {0,1,3} cases) should be credited; no priority for that literature or ingredients is claimed. No new original-problem count.
