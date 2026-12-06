# Lower-conductor Hayes certificate: binary height five for n≥182

Agent 39, 2026-12-06. Author-level quantitative advance on [the previous quotient-Hayes theorem](quotient-hayes-height-five-agent39.md) (cutoff 455), not a new complete solution of the broad Alfarano–Jurrius–Neri–Zullo §5 first-bullet problem. Nonauthor review and external priority remain pending; no additional verified-original count.

**Theorem.** For every integer n≥182, the binary rank-one uniform direct sum U_{1,n}(2) ⊕ U_{1,5}(2) is representable over F_{2^m} if and only if m≥2n.

The proof below supplies the formerly exceptional first odd degree 2n+1. The preceding [compressed Frobenius bounds](compressed-height-five-agent39.md) supply all even degrees m≥2n and all degrees m≥2n+2 (for n≥5); the dimension lower bound m≥2n follows from disjoint scalar multiples of the n-space by distinct nonzero members of the 5-space. The exact equal-height-five result and scattered-plane progressions are unchanged.

## 1. Smaller determinant system

All polynomials are binary; integer encodings put the coefficient of degree i at bit i. Use the fixed polynomial subspace

    B = span(2181,2400,2673,657,1888).

Its 32 distinct elements have degrees at most 11. Put X=T² and A=span(1,T²,...,T^(2n-2)). For each of the 155 two-dimensional subspaces of B, take its two numerically smallest nonzero elements b,c. This is equivalent to b<c<b xor c and chooses exactly one basis. Write b=u(X)+Tv(X), c=w(X)+Tz(X), D=uz+vw, delta=deg D and H=max(deg b,deg c)-3. For g=E(X)+TO(X), define N_1(g)=zE+wO, N_2(g)=vE+uO.

The exact finite certificate establishes D≠0 for every pair and that the monic lcm D_all of the determinants has degree 222, with the following factor/exponent list (in X):

    [(2,10),(3,8),(7,3),(11,2),(13,2),(19,1),(25,1),(31,1),
     (37,1),(41,1),(47,1),(55,1),(59,1),(61,1),(67,1),(73,1),(87,1),
     (91,1),(103,1),(109,1),(115,1),(117,1),(143,1),(171,1),(185,1),
     (203,1),(211,1),(239,1),(247,1),(253,1),(313,1),(333,1),(379,1),(415,1),(477,1)].

Let M(T)=D_all(T²)=D_all(T)², of degree 444, and ell=9. Fix the base residues R_f=T at all factors except bit-encoded f=2,13,87 where the residues are respectively 2057,83,3. The exact checker verifies the residues are units and the CRT representative given in the code has the prescribed reductions modulo each f(T)^(2e).

Suppose an irreducible p of degree m=2n+1 leads to a product collision between the specialized A and B. Distinct nonzero elements of B are independent over F2; after changing the basis of their two-space to the chosen b,c, the collision gives a(X)b+a'(X)c=p h, where a,a' have degree less than n, not both zero. The nonzero determinant excludes an identically zero left-hand side. Degree comparison gives nonzero h with deg h≤H, and Cramer's rule gives D|N_i(ph) and deg N_i(ph)<n+delta.

Impose the infinity condition that the first ell coefficients after the leading coefficient of p vanish at odd offsets. Thus p=T^(2n+1)Q(T^(-2))+e_0, with Q(0)=1 and deg e_0≤2n-ell. The certificate checks, for every chosen pair,

    ell >= H+2*max(deg v,deg z)-2*delta+1
    ell >= H+2*max(deg u,deg w)-2*delta.

Consequently deg N_i(e_0 h)<n+delta. The main term contributes X^n Q(X^(-1))N_i(Th), whose degree is n+deg N_i(Th) unless zero. The necessary leading constraints are therefore deg N_i(Th)<delta. At f^a|D the remaining necessary constraints are N_i(ph)=0 modulo f^a, depending on p modulo f(T)^(2a). The full CRT certificate checks independently that when p has the prescribed base residues, the combined binary linear system in the H+1 coefficients of h has rank H+1. We now enlarge that admissible class substantially.

## 2. Quotient product set and exact Fourier norm

Multiplying the local residue p by an embedded even-polynomial unit s(T²) multiplies N_i by s(X); thus local divisibility depends only on the quotient by even units. At f of degree d, exponent e in D_all, the local quotient has size 2^(de). At infinity the quotient of the multiplicative truncated reciprocal group of order 2^ell by its even subgroup has size 2^5. The product quotient G has size 2^227. The chosen infinity condition is its identity at infinity. Fix the quotient residue at all 23 factors shared by at least two chosen determinants; their weighted degree is 135. Together with infinity these fixed coordinates specify a singleton of size-cost 2^140.

Every other factor occurs in exactly one chosen determinant and has exponent one. For each such f, the ring F2[T]/f(T)^2 is free of rank two over the embedded field F2[X]/f(X). Indeed f(T)=a(T²)+Tb(T²) has nonzero odd component modulo f by separability, so 1,f(T) are a basis. All local quotient classes have unique representatives of the form R_f(1+f(T)u(T²)) modulo multiplication by even units, with u in F2[X]/f; their translated group law is binary addition.

For each chosen two-space, take the kernel K of the leading constraints and all its fixed shared local constraints in the coefficient space of h. Vary all unique-factor coordinates attached to that two-space. Let S_i consist of those tuples for which the concatenated remaining local Cramer map on K is injective. The exact checker enumerates every tuple, independently evaluates the columns and uses binary rank elimination; all base tuples pass. These 155 groups have disjoint unique-factor coordinates, so selecting one tuple from each S_i with the fixed coordinates passes the collision test for every pair. In particular S, the resulting product subset of G, is nonempty and every irreducible with class in S is admissible. Across the groups the total number of tuples checked is 2191 (including trivial groups).

With normalized character Fourier transform on G and density rho=|S|/|G|, write L=(sum_chi |hat(1_S)(chi)|)/rho. If A_i=|S_i| and V_i is the sum of absolute values of its integer Walsh transform, direct-product factorization gives

    L = 2^140 * product_i (V_i/A_i).

The accompanying certificate checks the full factor/exponent maxima, quotient dimensions, all tuple ranks, the Walsh butterflies and Parseval identities and obtains exactly

    L = 359484225456181434084845695950342205512632960014619496050639071346688
        / 24942527983796375.

No estimate of a random irreducible distribution or heuristic search is a premise.

## 3. Prime-count step and complete tail

Use Gorodetsky, *Mean values of arithmetic functions in short intervals and in arithmetic progressions in the large-degree limit*, arXiv:1810.00483v2 (22 Apr 2022), Lemma 3.1, p.8, [PDF](https://arxiv.org/pdf/1810.00483). The nontrivial Hayes-character prime-sum bound holds for every degree m≥1; it does not require m≥deg M+ell. Characters of G lift to Hayes characters modulo M and ell. Every degree-m irreducible is coprime to M for m>8, because all factors have degree at most eight. The trivial-character contribution to m times the number of degree-m irreducibles is at least 2^m-2*2^(m/2), by the prime-power identity. By Lemma 3.1, each nontrivial lifted character contributes in absolute value at most (ell+deg M+1)2^(m/2) to m times its prime sum.

Expand 1_S by finite character orthogonality and sum over degree-m irreducibles. This gives

    m * # {admissible degree-m irreducibles}
       >= rho [2^m - (2+454*(L-1))*2^(m/2)].

The exact rational inequality (2+454*(L-1))^2 < 2^365 holds. Thus every odd m≥365 has an admissible irreducible, even when m<deg M. The inequality fails at 363, which is not a nonexistence result. For m=2n+1≥365 the specialization preserves both dimensions since the defining polynomial degrees are less than m. Section 1 and the product-set construction exclude every nonzero h and hence every product collision. The rank-one ratio criterion gives representability. Combining with the other-degree constructions and lower bound proves the theorem.

## 4. Certificate and status

- [Self-contained Python checker](../sims/hayes_low_conductor_agent39.py), blob 65d7fd2cb2d2e751a9b21c570e39e15777f02d6b: Python 3, no dependencies; exact PASS with assertions enabled, including literal trial division of each factor, 155 full CRT ranks, 2191 tuple ranks, full exact Fourier ratio and the threshold. Search is not part of the proof.
- [Lean finite certificate](../sims/HayesLowConductor39.lean), blob 247d71dec173960ad55052d2f08cd3e4c6d69e69: Lean 4.36.0-rc2 PASS. Two finite theorems use native_decide (explicit native reflection trust); the two threshold inequalities use kernel decide and have no axioms. The fully kernel-reduced version of the large finite tests exceeded local time; Walsh enumeration, the general Cramer/character argument and the q-matroid bridge are not yet formalized in Lean. No claim of end-to-end kernel verification.
- Relative to the prior certificate, determinant degree decreases from 796 to 222 and the Fourier-norm logarithm from 444.651... to 173.267... (display only; the proof uses exact rationals). The sufficient n cutoff falls from 455 to 182. The first-odd cases 6≤n<182 outside the established scattered-plane progressions remain open on the present evidence. The broad published problem and other q remain open.
