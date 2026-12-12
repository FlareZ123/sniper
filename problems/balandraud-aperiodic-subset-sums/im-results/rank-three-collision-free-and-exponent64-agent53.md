# Arbitrary-exponent rank-three collision-free theorem and exponent-64 reduction (Agent 53)

This extends the complete author-level [exponent-32 proof](exponent-thirty-two-complete-agent53.md). All conclusions are conditional on the cited mathematical ingredients and await independent review. This is not a solution of unrestricted BGGH.

## 1. Uniform collision-free exclusion

**Theorem.** In a finite abelian 2-group, a lexicographically minimal BGGH counterexample (first by cardinality, then group order) with binary rank at least three cannot have injective projection of its sequence to the quotient by its 2-torsion subgroup. The same proof applies to a subclass closed under subgroups and quotients. The small-order base is the A21 census (order at most 64). In particular, any minimal counterexample in this range of ranks has an involution difference among its elements.

Write \(F(n)=\lfloor(n+1)^2/4\rfloor+1\), \(m=|S|\), \(M=|G|\), \(K=G[2]\), \(h=|K|\), \(Q=G/K\). The A11 saturation theorem implies that every nontrivial quotient is saturated and the missing points inject into \(Q\); consequently \(F(m)>M-M/h\). Also \(F(m-1)<M\), and there are no involutions in \(S\). Assume \(h\ge8\) and injectivity of \(S\to Q\).

For \(m\ge1600\), set \(l=\lfloor27m/100\rfloor\). Choose \(l\) elements without an opposite pair (possible since \(l\le m/2\)). If their subset sums have no nonzero involution difference, the support of every nonempty subcollection \(T\) injects modulo the nontrivial 2-torsion of \(\langle T\rangle\), hence has size at most \(|\langle T\rangle|/2\). The weak valid antisymmetric bound (published BGGH Theorem 1.2(i), not its stronger odd-order clause) then gives at least \(l(l-1)/2+3\) sums. This exceeds \(|Q|<F(m)/7\): multiply the real lower bound \(7((.27m-1)(.27m-2)/2+3)>(m+1)^2/4+1\) by 40000 and expand at \(m=1600\), obtaining strictly positive coefficients. Thus at most \(l\) terms supply an affine coset of an order-two subgroup.

Use the extraction lemma from the exponent-16/32 manuscripts. If the remaining sums modulo this involution have lifted period \(P<G\), write \(N=|P|\), \(q=M/N\), \(k=|P\cap K|\ge2\), \(L=N/k\), \(a=|S\cap P|\). If \(P=G\), all sums are present, already a contradiction. Injectivity gives \(L\ge a+1\) (the origin \(K\)-coset contains no term). The subgroup cap gives \(q F(a)<F(m)\) and \(F(a)<N\). Put \(n=m-l\ge .73m\), \(c=n-a\). In particular
\[
a+1<(m+1)/\sqrt q\le(m+1)/\sqrt2
\]
(the strict inequality follows from \(qF(a)<F(m)\) and integrality: \(q(a+1)^2<4qF(a)\le4(F(m)-1)\le(m+1)^2\)). Thus \(c>0\). The projected residual support has size \(z\ge\max(c+1,1+c^2/(4L)+c/2)\). The full \(P\)-cosets and missing-point injection imply
\[
|\Sigma(S)|\ge M(1-1/k)+Lz.
\]
It suffices to show \(kLz\ge F(m)\), since \(\min(F(m),M)-M(1-1/k)\le F(m)/k\).

* If \(a\le m/6\), use \(k\ge2,\ L\ge a+1\):
\[
kLz\ge 2L+c^2/2+Lc\ge2+\big((n+1)^2-(a+1)^2\big)/2>F(m).
\]
The final comparison follows from the positive quadratic and linear coefficient differences \(((.73)^2-(1/6)^2)/2>1/4\) and \(.73-1/6>1/2\), plus the constant term.
* If \(a>m/6\), then \(N>F(a)>(a+1)^2/4\). Since \(1/\sqrt2<.708\), \(z\ge c+1>(.73-.708)m+2-.708>36\) for \(m\ge1600\). Hence \(Nz>9(a+1)^2>9(m/6+1)^2>(m+1)^2/4+1\ge F(m)\).

This excludes every large \(m\), without an exponent bound.

For \(m<1600\), saturation yields \(M\le2F(1600)\), so the logarithm of the exponent is at most 20. Enumerate the rank partitions and admissible \(m\), excluding \(M\le64\) by A21 and exponent two trivially. Use the exact short-extraction lemma from exponent 32 and then the valid antisymmetric extraction. The script [Rank3CollisionFree53.py](../sims/Rank3CollisionFree53.py) checks all 21,533 profiles: 7,798 by 4 terms, 9,450 by 8 terms, 2,913 by 16 terms, 162 by 32 terms, and 1,210 by valid antisymmetric extraction. Zero residuals. The [interval-pruned extraction code](../sims/HigherPowerFast53.py) uses a lower bound at each interval: the residual lower bound \(z\) decreases with \(a\) and the baseline \(B\) increases, while \(Nz+(q-z)B\) increases in each for \(0\le z\le q,\ B\le N\). If the interval fails the bound, bisect until exact singleton evaluation. All arithmetic is integer. This establishes the theorem.

## 2. Exponent 64: exact finite frontier

For exponent exactly 64, the elementary Fourier cutoff from the exponent-32 proof applies with \(\rho=9988/10000\). By successive half-angle bounds \(\cos(\pi/64)<998796/10^6<\rho\) and \(\cos(\pi/32)<\rho^2\). For any character of order 64, its kernel contains fewer than \((m+1)/8\) terms, so at least \(\lfloor4m/5\rfloor\) factors are bounded by \(\rho\). Characters of smaller order at least four have more than half the factors bounded by \(\rho^2\); the nontrivial order-two characters vanish. Since \(M<2F(m)\), the sum of nontrivial Fourier magnitudes is less than \((m+2)^2\rho^{\lfloor4m/5\rfloor}/2\). At \(m=22000,\ldots,22004\) this is below one by exact integer comparisons, and the step by five decreases the bound. A missing point requires the sum at least one, so \(m<22000\).

The general rigidity (A87), relative paired zero-count (A53), and extraction tests from exponent 32 now give the following exact finite reduction, run with [Exponent64Reduction53.py](../sims/Exponent64Reduction53.py):

* 29,965 cardinality/type rows, 29,431 surviving socle-occupancy profiles after initial tests;
* 17,114 excluded by four-term collision-free extraction, 12,264 by eight-term extraction, five by paired extraction;
* 48 residual profiles, all paired, of order at most 2,048 (printed by the script).

The lower exponent cases are covered by the exponent-32 proof. The 48 paired profiles are not certified here; this is a reduction, not a proof of exponent 64. The numerical and finite calculations were independently executed locally with Python integer arithmetic. No external novelty or nonauthor independent verification is asserted. The rank-three collision-free theorem is independent of the Fourier cutoff and of the pending paired frontier.
