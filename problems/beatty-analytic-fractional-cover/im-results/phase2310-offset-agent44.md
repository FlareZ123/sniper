# Exact five-prime offset law and sharp 2310r thresholds

A44 follow-on to completed Director issue #5058. Author-level mathematical companion; independent review requested. This strengthens the earlier [exact maximum](phase2310-sharp-agent44.md) to the entire offset function and an infinite family. It does not change original MO 515932 source/priority HOLD or the original solved count.

## Theorem

Let \(N=2310=2\cdot3\cdot5\cdot7\cdot11\), \(M=N/2\), and let \(c_N(u)\) be the largest closed cutoff for
\[
 c\le w_j\le N-c,\qquad
 \sum_{j\equiv i\pmod{N/p}}w_j\equiv pi+pu+M(p-1)\pmod N
\]
for each prime \(p\mid N\) and \(0\le i<N/p\). Then, writing \(d(u)=\operatorname{dist}(u,\mathbb Z)\),
\[
 \boxed{c_N(u)=\frac{20576-2d(u)}{42}.}
\]
In particular, for every positive integer \(r\) with all prime factors in \(\{2,3,5,7,11\}\) and every unit \(b\bmod Nr\), the exact critical missed-arc half-width of the [A118 cyclotomic phase law](cyclotomic-phase-law-agent118.md) is
\[
 \boxed{q_*(Nr,b)=\frac{20575r+1}{97020r},\qquad
 \alpha_*(Nr)=\frac{97020r}{20575r+1}.}
\]
For \(0<|\epsilon|<1/(2\pi)\), \(g(t)=t+\epsilon\sin(2\pi t)\), \(f(x)=\cos(2\pi Nr g^{-1}(x))\), and irrational \(\alpha>2\), both ordinary and fractional sampled closures are full for every positive \(\beta\) coprime to \(Nr\) if \(\alpha\le\alpha_*(Nr)\). Above the sharp threshold, both fail for every sufficiently large such \(\beta\), with positive limiting missing measures in each unit residue.

## Proof of the offset law

The transformation \(w'_j=w_{j+1\bmod N}\) changes the offset by one; \(w'_j=N-w_{-j\bmod N}\) negates the offset (the difference in each prime-cycle residue is a multiple of \(N\)). Thus it suffices to study \(U=2u\in[0,1]\), \(C=2c\).

The pair reduction and all branch filters of the [sharp maximum proof](phase2310-sharp-agent44.md) apply without change. They enumerate every feasible branch at \(C\ge401651/410\) and leave 33 candidates in the recorded run. These filters imposed only necessary inequalities on the full real \(U\)-interval, not a discretization of \(U\). At \(C<401651/410\), \(21C+U<20576\) is immediate.

In a surviving branch the vector \(x=(z_0,\ldots,z_{M-1},U,C)\) satisfies \(Ax\le b\), \(Ex=t\), and its certified coordinate box \(L\le x\le H\). For nonnegative integer weights \(\lambda\), arbitrary integer equality weights \(\mu\), and \(Q>0\), let
\[
 \rho=Q(21e_C+e_U)-A^\mathsf{T}\lambda-E^\mathsf{T}\mu.
\]
Then every such \(x\) satisfies the exact bound
\[
 Q(21C+U)\le\lambda^\mathsf{T}b+\mu^\mathsf{T}t+
 \sum_j\max(\rho_j L_j,\rho_j H_j).
\]
The strengthened [replay](../sims/phase2310_offset44.py) uses the numerical LP only to propose the weights for the objective \(21C+U\), then checks this inequality in integer arithmetic at scale 410, reconstructing rational weights if needed. Every one of the 33 retained branches has certified upper bound \(\le20576\), maximum exactly 20576. In particular there is no reliance on a floating-point optimum, or on the previous global bound to control slopes. This proves \(C\le(20576-U)/21\) for the full interval.

For attainment, the [U=0 witness](../sims/phase2310_witness44.json.gz) has \(D=105\), \(C=20576/21\). The [new U=1 endpoint](../sims/phase2310_endpoint1_44.json.gz) uses the same \(k_j\), \(D=315\), \(C=20575/21\). In each file the coordinate numerators reconstruct \(w_j,w_{j+M}\) with denominator \(2D\) via
\[
 2Dw_j=D(M+2j+Nk_j)+DU+(-1)^j Dz_j,\quad
 2Dw_{j+M}=D(M+2j+Nk_j)+DU-(-1)^j Dz_j.
\]
The solver-free endpoint checker verifies all 2310 box inequalities and all 2927 prime-cycle congruences at **both** endpoints, and verifies equality of their complete ordered vectors of 2927 integer lifts. Let their vectors be \(w^{(0)},w^{(1)}\). For real \(U\in[0,1]\), use \(w=(1-U)w^{(0)}+Uw^{(1)}\). The identical lifts ensure the congruence equations hold at the interpolated offset \(u=U/2\). The box inequalities interpolate at \(C=(20576-U)/21\). Thus the upper bound is attained everywhere. Periodicity and reflection give the stated formula.

## Passage to every 2310r with the same prime support

By Section 2 of A118's phase law, the exact missed-box feasibility conditions are the simultaneous prime-cycle congruences with a common translation \(\theta\bmod1\). Write \(m=Nr\). Prime cycles preserve the residue \(a\bmod r\). In the slice \(a+rj\), multiply phase coordinates by \(N\). The required affine offsets before taking cycle sums are
\[
 N\theta+ba/r+bj\bmod N.
\]
Because \(b\) is a unit mod \(N\), reindex by multiplication by \(b\) and then a translation eliminating the integer part of \(N\theta+ba/r\). These permutations preserve each family of prime cycles. The resulting scaled system is exactly the \(N\)-system at offset \(u_a=\{N\theta+ba/r\}\), cutoff \(Nq\). All slice coordinates are independent except for the common \(\theta\).

Since \(b\) is also a unit mod \(r\), the \(r\) offsets form a translated equally spaced grid. Because \(c_N(u)\) is decreasing in distance to an integer, the minimum cutoff over the slices is \((20576-2\max_a d(u_a))/42\). The smallest possible value of \(\max_a d(u_a)\) under translation is \((r-1)/(2r)\). Indeed the shortest connected closed circular arc containing the grid has length \(1-1/r\): its complementary open gap is at most \(1/r\), and one of the grid gaps has exactly that length. Center the containing arc at zero to attain the minimal radius. This includes \(r=1\).

Consequently
\[
 \max_\theta\min_a \frac{c_N(u_a)}N
 =\frac{20576-(r-1)/r}{42N}
 =\frac{20575r+1}{97020r}.
\]
The common-lift endpoint proof provides closed witnesses at this cutoff. At smaller cutoffs they are strict, while any strict witness at or above the maximum would permit increasing the closed cutoff. The analytic phase law now yields both ordinary and fractional coverage/failure as stated; the finitely many unit residues give a common eventual failure threshold for each fixed frequency. This is a sharp classification of this one-harmonic deformation family, not a new original solution count or a claim about all deformation families.

## Reproduction and limits

From the problem's sims directory:
    
    python phase2310_offset44.py witness
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python phase2310_offset44.py /tmp/phase2310-offset-replay

The first command is solver-free. Recorded exact outputs: D=105 and 315, endpoint C=20576/21 and 20575/21, 2927 matching integer lifts, all 2310 box constraints each. All 33 branch bounds were checked using the frozen exact enumeration tables from the prior proof; maximum of weighted bounds exactly 20576. The full command regenerates that same enumeration, with the strengthened weighted dual callback. The integer separator has strict Lean checks in [Separator44.lean](../formal/Separator44.lean). Full numerical proposal / integer-certified enumeration and analytic passage are not end-to-end kernel formalized. The previous proof's fail-closed count and file checks are inherited. New primes and nonunit residues are outside this theorem as stated.
