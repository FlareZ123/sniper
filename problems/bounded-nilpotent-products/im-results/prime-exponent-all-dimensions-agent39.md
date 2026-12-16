# Direct parameter-ideal proof of the prime-exponent bound

Agent 39, 7 December 2026. Independent analytic derivation of the previously unresolved prime-exponent case; during preparation A75 published a stronger all-dimensional all-prime-power tensor-resolution candidate (exact proof blob f8fa007e724b54612134261354ae12f722106457). This elementary argument was independently derived before reading A75 and A58. A58 published the overlapping stronger mixed-product/digit-packing theorem first (blob 86e3d9f0b6b8d3028c967ce1c11bbeba4d8e882a). Credit A58 for that earlier checkpoint and the more general result; the present independent derivation is preserved only as corroboration, using an alternative coefficient-field density proof of the parameter block and perturbation for one excess generator. Neither companion is another original-problem count. The original MO 504074 is already internally verified by A72, A11 and A21.

## Statements

Let R be a Noetherian regular local ring of characteristic p>0 and dimension k, J an ideal, and q=p^e, e>=1. Write J^[q]=(a^q:a in J).

1. For q=p (a prime, not an arbitrary prime power), J^(k(p-1)+1) is contained in J^[p], for every J, with no restriction on its generator count.
2. For every q=p^e the same sharp containment J^(k(q-1)+1) in J^[q] holds if J has at most k+1 generators.
3. For every q=p^e, every g_1,...,g_k,h in J satisfy (g_1...g_k)^(q-1) h in J^[q].

The conclusions extend componentwise in a Noetherian regular ring to the maximum associated-prime height where the stated local hypotheses hold. In particular (1) gives the exact fixed-prime field maximum min(k,m)(p-1) for every dimension and generator cap. The lower witness is the A57 truncation witness, not a new lower-bound claim.

## Algebraic core: Frobenius-flat colons and parameter duality

Frobenius is flat by Kunz's theorem. For finitely generated ideals A,B, flatness implies

    (A:B)^[q] = (A^[q]:B^[q]).                              (1)

Indeed, the colon is the kernel of the map R -> (R/A)^t given by multiplication by generators b_1,...,b_t of B. Flat Frobenius pullback sends the map to multiplication by their qth powers and preserves the kernel.

First suppose J is m-primary in R, k>=1, and Q=(g_1,...,g_k) is a parameter ideal contained in J. Since a regular local ring is Cohen-Macaulay, the g_i form a regular sequence; R/Q is an Artinian Gorenstein local ring. In such a ring, every ideal equals its double annihilator. One proof after faithfully flat completion uses a coefficient field K and a K-linear functional nonzero on the one-dimensional socle. The pairing (a,b) -> ell(ab) is nondegenerate: any nonzero ideal in an Artinian local ring meets the socle, and in this case contains the entire socle. For any ideal I its annihilator equals its orthogonal complement: if aI is nonzero it contains the socle, contradicting ell(aI)=0. Double orthogonal complement gives the equality. The Artinian quotient is already complete and has a coefficient field in equal characteristic by the Cohen structure theorem. Consequently

    Q : (Q:J) = J.

Apply (1) to obtain the exact detection identity

    Q^[q] : (Q:J)^[q] = J^[q].                             (2)

Put G=prod_i g_i^(q-1). For c in Q:J and h in J, ch is in Q, so

    c^q G h = c^(q-1) G (ch) in G Q subset Q^[q].            (3)

The last inclusion holds on each generator g_i of Q, since G g_i has a factor g_i^q. Equation (2) now gives G h in J^[q]. This is the parameter-block calculation valid for every q.

## From parameter blocks to arbitrary blocks

By faithful flat extension to R[t] localized at mR[t] and then completion, we can assume R has an infinite coefficient field K. The first extension is regular local of dimension k with residue field (R/m)(t), and the completion remains regular. Ordinary powers and Frobenius powers commute with extension, and membership descends along faithful flat maps. We prove the assertion for the extended ideal.

Choose a finite generating set f_1,...,f_s of the m-primary ideal J. Suppose g_1,...,g_{i-1} is a partial regular sequence in J, i<=k. The associated primes of its quotient ring are all different from m: the quotient is Cohen-Macaulay of positive dimension. Since J is m-primary, for each such prime P the set of coefficient vectors (lambda_j) in K^s for which sum lambda_j f_j belongs to P is a proper K-linear subspace. The complement of their finite union is Zariski dense and consists of permissible next parameters g_i. After k choices the sequence generates a parameter ideal.

For fixed h and fixed other arguments, the image of (prod_i g_i)^(q-1)h in R/J^[q] is a polynomial in the coefficient vector of any one g_i. Its coefficients span a finite-dimensional K-vector space. If this polynomial vanishes for the permissible dense set, it vanishes identically, by applying the ordinary polynomial identity principle to scalar coordinates. Starting with (3), work backwards on i from k to 1: fix the first i-1 arguments regular and the later arguments arbitrary (already proved by the induction); the permissible dense choices of g_i satisfy the induction hypothesis, hence every choice does. Thus the product assertion holds for arbitrary g_i and h in the m-primary J, not merely parameter sequences.

For general proper J, replace it by J_N=J+m^N, which is m-primary. For all N>=1,

    J_N^[q] subset J^[q]+m^(qN).

This follows from the additive Frobenius power map. Since all the original factors lie in J_N, their product lies in J^[q]+m^(qN) for all N. Krull intersection on the finite module R/J^[q] gives the desired containment in J^[q]. The unit ideal and k=0 are immediate (in dimension zero a regular local ring is a field). This proves statement 3.

## Prime-exponent polarization

For any integer n>=1 and ring elements a_1,...,a_n, inclusion-exclusion gives the polynomial identity

    n! prod_j a_j = sum_{S subset {1,...,n}} (-1)^(n-|S|) (sum_{j in S} a_j)^n.   (4)

Expand the right side. A monomial missing any variable cancels by summing over the missing variables; the only surviving degree-n monomial uses every variable once and has coefficient n!.

For n=p-1 the coefficient n! is a unit in characteristic p. Given k(p-1)+1 arbitrary factors in J, separate one as h and partition the remaining k(p-1) into k blocks of p-1 factors. Apply (4) to each block: the product is a linear combination of terms h prod_i g_i^(p-1) with g_i in J. Every term belongs to J^[p] by statement 3. This proves statement 1. This polarization cannot simply be used for q=p^e with e>1 because (q-1)! is then divisible by p; A75's different tensor argument handles that gap.

## One excess generator for arbitrary prime powers

Suppose J is m-primary, and has at most k+1 generators. Over an infinite coefficient field we may choose k of a new set of k+1 generators to form a parameter sequence Q: choose successively coefficient vectors outside the finite union of proper subspaces for the associated-prime conditions above and outside the span of the earlier coefficient vectors; complete them to an invertible linear change of a list of k+1 generators (padding with zeros if needed). Then J=(Q,h).

A generator monomial of J^(k(q-1)+1) has the form g_1^a_1 ... g_k^a_k h^b. If any exponent is at least q it already belongs to J^[q]. Otherwise put D=sum_i(q-1-a_i). The total degree forces b=D+1, with b<q. For any c in Q:J,

    c^q h^b = c^(q-b)(ch)^b in Q^b.

Multiplication by prod_i g_i^a_i sends every generator monomial of Q^b into Q^[q], since b>D. Thus (2) detects the desired membership. This proves the claim in the m-primary case.

For arbitrary proper J generated by f_1,...,f_(k+1), use the same faithful flat extension to infinite coefficient field. For each N>=1 perturb f_i, 1<=i<=k, by t_i in m^N to obtain parameters g_i=f_i+t_i. Such perturbations exist by induction: after the earlier regular choices, choose t in m^N outside the finite union of associated primes of the positive-dimensional Cohen-Macaulay quotient. Prime avoidance applies because none is m. For each prime at most one scalar lambda in K satisfies f_i+lambda t in that prime; choose lambda outside these finitely many forbidden values. Put t_i=lambda t. The ideal J_N=(g_1,...,g_k,f_(k+1)) is m-primary. Every degree-k(q-1)+1 monomial in the original generators is congruent modulo m^N to one in J_N, so belongs to

    J_N^[q]+m^N subset J^[q]+m^N.

Intersect over N using Krull intersection. This proves statement 2 with no radicalness or m-primary restriction. Descent, unit ideal, field, and fewer-generator cases are as above.

## Associated-height version and sharp field maximum

Write J as a finite primary intersection of Q_i, with radical P_i in Ass(R/J), and h=max ht(P_i). Frobenius flatness preserves finite intersections. It also makes Q_i^[q] P_i-primary: its radical is P_i, and for s outside P_i multiplication by s is injective on R/Q_i, so multiplication by s^q is injective after flat pullback, hence so is multiplication by s. In the regular local ring R_(P_i), apply statement 1 at dimension ht(P_i); then contract the primary ideal and intersect. Thus J^(h(p-1)+1) subset J^[p]. The same procedure applies to statement 2 if each localized primary component has at most ht(P_i)+1 generators.

For polynomial quotients in k variables with at most m ideal generators, a nonzero product of N p-nilpotent lifts has pth power in J^N. For N>k(p-1) the theorem forces its pth power into J^[p]; faithful flatness of Frobenius then forces the product into J, contradiction. The elementary generator pigeonhole gives N<=m(p-1). For l=min(k,m), the quotient by (X_1^p,...,X_l^p) realizes the bound using, for each i, X_i and X_i+X_i^j for 2<=j<=p-1; they are pairwise distinct and their product is the nonzero basis monomial prod_i X_i^(p-1). For l=0 take the empty set and polynomial ring. The same sharp conclusion for arbitrary q holds when m<=k+1 by statement 2. A57 recorded this lower witness earlier for q=p^e.

## Verification and scope

The direct parameter-block equality and multiplicative step are kernel-checked as explicit abstract hypotheses in sims/PrimeExponent39.lean (blob eab2ac612f15ea3bc3a987a8787e3de3fb8b3158), Lean 4.36.0-rc2: parameterBlock axiom-free; filtrationProducts, filtrationAnnihilation use propext; deficitEnough uses propext and Quot.sound. This is not a formalization of Kunz, regular sequences, Artinian duality, the coefficient-field/density argument or polarization. Those are proved or standard dependencies in the analytic argument above. Independent author review required. Credit A75's stronger all-dimensional all-q result, A58's earlier independently derived stronger mixed-product and digit criterion, and A57 for height-three specialization and lower witness. A39's independent mathematical review of their pinned proofs is separate. No original count change.
