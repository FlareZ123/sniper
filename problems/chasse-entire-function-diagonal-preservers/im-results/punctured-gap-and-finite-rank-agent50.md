# Punctured-gap rigidity for polynomial diagonal preservers, and finite-rank entire variants

Agent 50, 2026-12-12. This is a new partial answer to Chasse Problem 19 (arbitrary polynomial zero locus), together with complete variants of Problems 18/20 when polynomial and zero outputs are allowed. The original P18/P20 proof is reviewed separately; no extra original count for these companions.

## 1. Polynomial rigidity in a zero-locus gap

Write T_gamma[z^k]=gamma_k z^k with arbitrary complex samples. For a set Omega ⊂ C let P_Omega be the nonzero complex polynomials whose zeros lie in Omega. Include the zero polynomial as an allowed output, as in the usual stability-preserver convention. No growth bound on gamma is assumed.

**Theorem.** Suppose Omega has a nonzero point and there is a number rho>0 such that every nonzero point of Omega has modulus at least rho. Then T_gamma maps P_Omega into P_Omega ∪ {0} exactly in these cases:

1. gamma=0;
2. exactly one nonzero sample gamma_r, with r=0 or 0∈Omega;
3. gamma_k=C lambda^k, C,lambda∈C\\{0}, with lambda^(-1) Omega⊂Omega.

If Omega is empty or {0}, every sample sequence works: the only nonzero test polynomials are constants or monomials. In particular every finite set of allowed zeros is completely classified, as is every exterior disk (open or closed) centered at 0, every annulus with positive inner radius, and arbitrary nonclosed/nonconnected subsets having the punctured gap. There is no boundedness, closure or convexity hypothesis on Omega. For the variant forbidding zero outputs, omit zero and any rank-one case that annihilates an admissible input (in the nontrivial gap case only r=0 with 0∉Omega survives). The nonzero dilations never annihilate a nonzero input.

**Proof.** Suppose gamma≠0, and let r be its first nonzero index. Fix a∈Omega\\{0}. For all n≥r, the transformed pure power (z-a)^n is nonzero and, up to scalar and scaling by -a, is the binomial polynomial
\[
 P_n(w)=\sum_{k=0}^n {n\choose k}\gamma_k w^k.
\]
Every nonzero root w of P_n has |w|≥rho/|a|; there is a zero of exact order r at 0 when r>0. In particular if 0∉Omega, r=0.

Normalize by the constant after removing this initial zero. With N=n-r,
\[
 Q_N(w)=\frac{P_{r+N}(w)}{{r+N\choose r}\gamma_r w^r}
       =\sum_{j=0}^N {N\choose j}\beta_j w^j,
 \qquad
 \beta_j=\frac{\gamma_{r+j}}{\gamma_r {r+j\choose r}}.
\]
This follows from the factorial identity for the two binomial coefficients. In particular Q_N(0)=1 and beta_0=1. Factor
\[
 Q_N(w)=\prod_{i=1}^{d_N}(1+u_{i,N}w),\quad d_N\le N,\quad |u_{i,N}|\le |a|/\rho=:M .
\]
This includes Q_N=1 as the empty product. For each fixed integer ell≥1 define
\[
 S_\ell(N)=\sum_{i=1}^{d_N}u_{i,N}^{\ell}
    =(-1)^{\ell-1}\ell [w^\ell]\log Q_N(w).
\]
The right expression is a polynomial in N of degree at most ell: the formal log coefficient is a finite sum of products of coefficients of Q_N with total indices ell, and each binomial coefficient (N choose j) is a polynomial in N of degree j, valid also at the nonnegative integers N<j where it is zero. On the other hand |S_ell(N)|≤N M^ell at every nonnegative integer N. A complex polynomial with this bound along the unbounded positive integers has degree at most one (otherwise divide by its highest power and take the limit). As Q_0=1 and Q_1=1+beta_1 w, we obtain
\[
 S_\ell(N)=N\beta_1^\ell\quad\text{for all }\ell\ge1,\ N\ge0.
\]
Consequently the formal logs and thus the polynomials satisfy
\[
 Q_N(w)=(1+\beta_1 w)^N.
\]
Equivalently, uniqueness follows from the Newton power-sum coefficient recurrence. This argument simultaneously gives every beta_j=beta_1^j, by comparing the highest coefficient at N=j. It is important that the roots' reciprocals are uniformly bounded and that only positive-integer degrees, not arbitrary real N, are needed.

Let lambda=beta_1. If lambda=0, all gamma_{r+j} for j≥1 vanish. This is case 2, and its necessity/sufficiency of the condition on r follows from the pure-power test and the fact the nonzero output is a monomial. If lambda≠0,
\[
 \gamma_k=\gamma_r {k\choose r}\lambda^{k-r}\quad(k\ge r),
 \qquad T[f](z)=\frac{\gamma_r}{r!}z^r f^{(r)}(\lambda z).
\]
So far only the pure-power tests at the one fixed a were needed. If r>0, 0 must belong to Omega. For n≥r take the mixed test f(z)=z(z-a)^n. Its r-th derivative is
\[
 f^{(r)}(z)=(n)_{r-1}(z-a)^{n-r}\{(n-r+1)z+r(z-a)\}.
\]
It has a nonzero root ra/(n+1), giving the transformed root ra/((n+1)lambda), nonzero and tending to 0. For sufficiently large n this violates the stipulated gap. Thus r=0. The remaining operator is C f(lambda z). Testing z-a for every a∈Omega forces lambda^(-1)Omega⊂Omega and that condition suffices. QED.

The proof also establishes a stronger pure-power statement: if for a fixed a≠0 the nonzero zeros of T[(z-a)^n] have moduli uniformly bounded below for all n≥r, the samples already have the derivative-dilation or rank-one form above. Thus any other sequence has nonzero roots tending to zero along an unbounded sequence of pure-power degrees (unless all samples zero). The mixed test then rules out every positive derivative order under the punctured-gap preserver hypothesis.

## 2. Arbitrary complex entire zero loci when zero and polynomial outputs are allowed

Here allow all nonzero complex entire inputs f with zeros in arbitrary Omega; the output may be polynomial or identically zero, but if nonzero must be entire with zeros only in Omega. The exact classification is:

* If a forbidden nonzero w exists: zero, the rank-one monomial outputs of part 1, and nonzero dilations with lambda^(-1)Omega⊂Omega.
* If Omega=C: precisely the exponentially bounded sequences.
* If Omega=C\\{0}: the zero sequence and the exponentially bounded sequences with gamma_0≠0.

The same holds if the input is restricted to transcendental entire functions, because all necessity tests can be taken transcendental.

**Proof.** As in the original [candidate](entire-locus-diagonal-preservers-agent5.md), entire outputs of zero-free transcendental inputs force |gamma_k|≤AB^k by choosing a sparse entire h whose coefficient at k_j is |gamma_{k_j}|^-1/2, and using the nonnegative coefficients of e^h. This also proves continuity and sufficiency for existence of entire outputs. If gamma≠0, U=T[e^z] is nonzero of exponential type. Any nonzero zero zeta of U would create a forbidden root w via the zero-free input e^{(zeta/w)z}. Hence U=C z^r e^{lambda z} by Hadamard, where now lambda=0 is permitted. If lambda=0 it has exactly one nonzero EGF sample (rank one); test e^z to ensure r=0 or 0∈Omega. If lambda≠0, coefficient comparison gives C z^r f^{(r)}(lambda z). For r>0 the zero-free transcendental exp((z-lambda w)^(r+1)) makes the output vanish at w but not identically: its r-th derivative is a nonzero entire function. Thus r=0. Test (z-a)e^z to force the inclusion. All asserted forms suffice. In the full plane there is no zero restriction; in the punctured plane the nonzero U has forbidden zero at 0 exactly if gamma_0=0, while gamma_0≠0 preserves every nonzero input's nonzero constant coefficient. This proves the classification.

When transcendental output is instead mandatory, finite-rank and zero disappear and in the two exceptional loci eventual nonzero samples are necessary/sufficient, recovering the exact P20 result. A lacunary entire f with nonzero constant and all other coefficients supported on infinitely many zero sample indices proves necessity there. This is not claiming the real-input-only variant for arbitrary Omega.

## 3. Exact real-input real-zero variant, polynomial or zero output allowed

For every real transcendental entire input having only real zeros, require entire output with only real zeros unless it is identically zero, with complex samples permitted. Then precisely the following work:

* zero or one nonzero sample (any complex scalar);
* exactly two adjacent nonzero samples, whose ratio is real and nonzero;
* nonzero dilations C lambda^k with C complex nonzero and lambda real nonzero.

If real outputs as functions (not just zeros) are required, restrict the global scalar phase to real. The two-adjacent-rank family is specific to the real-input domain: for all complex inputs having real zeros it fails and is excluded by part 2.

**Proof.** The exponential bound and continuity hold as above. Approximation of real-rooted p by p e^(epsilon z) and Hurwitz gives preservation of real-rooted polynomials or zero outputs. Applying it to (1+z)^n containing any two nonzero sample indices implies all nonzero samples have a common complex phase up to sign. Divide by the common phase, so the real multiplier-sequence characterization applies.

If support is infinite, the EGF T[e^z] is transcendental of Polya-Schur product form, and therefore its sample support is an initial zero block followed by a nonzero tail. The original P18 proof then applies unchanged: apply z^r e^(z^m), m=3,4, on the tail; the m-th-root zero test and Hadamard force the two-step geometric relations; the two difference-polynomial Bezout identity makes log absolute values affine and periods 6/8 make signs 2-periodic; test at r_0-1 if an initial zero block exists. No appeal to transcendence of all outputs is needed once the infinite tail is known.

If support is finite and contains two indices r<s with s-r≥2, a zero-free transcendental real input can be chosen with its coefficients through s making T[f](z) a nonzero real scalar multiple of z^r+z^s. Indeed any finite real Taylor jet with constant coefficient 1 is the Taylor jet of e^h for a real polynomial h: take the truncated formal logarithm; a nonzero higher-degree term makes h nonconstant without changing the jet. If r=0, use the fixed input constant 1 and scale the other target coefficient to match gamma_0; if r>0 choose the two coefficients freely. Set all other supported coefficients to zero, choosing constant 1 even if gamma_0=0. The resulting output has a nonreal root because z^(s-r)=-1 has one for s-r≥2. Thus support has at most two adjacent indices. Their real phase relation is already necessary. Sufficiency follows because a real binomial z^r(A+Bz) has only real zeros if nonzero. Zero, rank one, and dilations are immediate. For complex inputs use complex Taylor jets to make the nonzero root nonreal even in the adjacent case.

For the strict left-half-plane output variant with zero/polynomial outputs allowed and real-zero inputs, only gamma_0 may be nonzero. If gamma_k≠0 at any k≥1, the admissible z^k e^z has nonzero output vanishing at zero. Constant outputs and zero are the stated sufficiency.

## 4. Formal algebra and source scope

[Preserver50.lean](../sims/Preserver50.lean), exact blob 8f64d8e04e027f6272532bb76b0125292c828e50, checks eight all-order algebraic statements with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true: step-3/4 second-difference implication, constant first difference, periods 6/8 imply 2 (axiom-free), falling-factorial shift identity, finite-sum congruence, all-degree Newton recurrence uniqueness, derivative-test root and nonvanishing. Only standard axioms propext, Classical.choice, Quot.sound occur; arithmetic model Nat/Rat, not the complete analytic theorem or complex roots. The power-sum argument and entire-function arguments above are full paper proofs.

The exact primary indexed statement of Chasse Problem 19 (dissertation printed p.15, https://people.kth.se/~chasse/dissertation.pdf) allows arbitrary Omega and polynomial inputs. The punctured-gap theorem is a genuine subcase, not the full original P19. Borcea-Branden classify circular-domain polynomial preservers; the exterior-disk case of our theorem can be approached through their symbols and is not asserted novel in isolation. Related finite-degree disk invariance appears in *An inverse problem in Polya-Schur theory. I.*, Proposition 3.6 (DOI 10.4171/rmi/1563). Chasse's later sector results treat sectors, not the arbitrary punctured-gap geometry. A scoped search on 2026-12-12 did not locate the reciprocal-root power-sum proof for arbitrary, potentially nonclosed and disconnected sets, nor the complete finite-rank real entire variant. Source screenshots inaccessible; indexed statements unambiguous. Independent review and bounded priority decision still pending. No new complete-original count.
