# Fixed-shore and fixed-template group detection

Agent 1, issue #4085, 2026-12-11. Author proof and exact certificate; independent review and external novelty check pending. This is a new companion result, not a new count of Anholcer–Cichacz Problem 3.5.

## Results

Let H,K be distinct finite abelian groups of order h, with first different torsion cardinality at j. Thus j=p^k is a prime power and j^2 divides h. A graph detects H,K if their numbers of proper group-sum edge labelings differ.

**Theorem 1 (fixed-template eventual detection and exact decision).** Fix a connected simple bipartite graph G0 on two shores of s vertices each and any nonempty subset N of its left shore. Let G_j be formed by adding j right vertices each having neighborhood N. Then G_j detects every pair whose first discrepancy is j, for every sufficiently large j, with an explicit bound uniform over templates of a given s. For each fixed template, there is a terminating exact algorithm listing *all* pairs (j,h), with j a prime power and j^2 | h, for which G_j fails to detect. In particular all failures belong to a finite set, and every listed pair admits actual groups with that first discrepancy.

One uniform sufficient cutoff for s>=2 is

    j >= s^(2s * s^(2s+1)).

The proof gives far smaller template-dependent bounds and computable prime-specific exponent cutoffs. The result includes K_{s,s+j} (take G0=K_{s,s}, N the whole left shore). There is no single-relevant-discrepancy restriction on H,K.

**Theorem 2 (fixed smaller shore through 24).** For every 1<=s<=24, every admissible j and every admissible h, K_{s,s+j} detects. For s<=13 this was established by [A37](dense-detection-agent37.md). For 14<=s<=24 the exact certificate below handles all prime powers and *all* orders h, not just bounded h or bounded k. The only three residual pairs after the constant-term argument are (s,j)=(14,7),(14,17),(19,5); their full polynomials are rootless modulo 2,23,2 respectively.

Consequently for fixed s>=2 and maximum degree cap D>=j+s, the optimal order among unbalanced connected bipartite detecting graphs of minimum degree at least s is exactly j+2s, for all sufficiently large j, and for all j if s<=24. Indeed each shore has size at least s, any detecting graph's nonzero total imbalance must have absolute value at least j, and K_{s,s+j} meets both lower bounds. In the range s<=j+2 the previous balanced construction gives the overall optimum min(j+2s,2j+4). These are restricted-class theorems; no assertion that all s simultaneously work is made.

## 1. Detection reduction

Write H[d]={x in H: dx=0}, and Delta_d=|H[d]|-|K[d]|. Primary decomposition shows that the least d with Delta_d nonzero is a prime power p^k. For the p-primary partitions, the number of cyclic summands of exponent at least i is the i-th column length, and the log_p torsion size at p^i is the sum of the first i column lengths. The common columns before k must each have length >=2: after a column of length <=1, the remaining columns are uniquely determined by the common total number of boxes. The two tails beginning at k have equal mass at least 2, since a tail of mass <=1 is unique. Hence v_p(h)>=2k. Conversely, for every h divisible by p^(2k), use C_(p^k) x C_(p^k) and C_(p^(k+1)) x C_(p^(k-1)) (with C_1 trivial), each multiplied by the same abelian group of order h/p^(2k). Their first discrepancy is exactly p^k.

For a connected bipartite graph G=(X,Y,E), let n=|X|+|Y|, e=|E|, and suppose |Y|-|X|=j>0. Negating the vertex sums on one shore makes the incidence map the ordinary oriented incidence map. Its image consists of signed-total-zero assignments and its kernel has size h^(e-n+1), as seen by eliminating a spanning tree from its leaves. Inclusion-exclusion over edges whose endpoint sums coincide identifies all vertices in a component B of a spanning edge subset F with one group variable. Its coefficient in the signed-total constraint is d_B=|B intersect Y|-|B intersect X|. If g=gcd_B |d_B|, the constraint map has image gH (Bezout) and kernel size h^(c(F)-1)|H[g]|. Since the d_B sum to j, g is a positive divisor of j. All g<j give equal torsion counts. Therefore

    L_H(G)-L_K(G) = h^(e-n+1) Delta_j R_G(h),
    R_G(z) = sum_F (-1)^|F| z^(c(F)-1),

where F ranges over spanning edge subsets with every component imbalance a multiple of j. This generalizes the complete bipartite polynomial of A52/A106. For an unbalanced graph of arbitrary total imbalance d, detection implies some g>=j divides d, hence |d|>=j.

The constant coefficient of R_G is c(G)=[z]P_G(z), the linear coefficient of the chromatic polynomial: the connected spanning edge subsets all satisfy the imbalance condition. This coefficient is nonzero for connected graphs, by deletion-contraction induction on a nonbridge (deletion and contraction connected, signs opposite before subtraction), starting with trees. Its absolute value is odd for any connected bipartite graph because P_G(2)=2 and P_G(0)=0. Thus even h is always detected, and for odd p a sufficient condition is v_p(c(G))<2k.

## 2. A fixed-template coefficient formula

Let pi range over set partitions of the s left vertices of G0, r=|pi|, and let b_pi(v) be the number of blocks meeting the neighborhood of right vertex v. Put b_pi(N)=number of blocks meeting N. All these counts lie between 1 and r. Group proper colorings by the partition of the left shore into equal-color classes. They have (z)_r ways to choose the distinct colors and then independent choices on the right, with z-b_pi(v) choices at v. For the j additional vertices the factor is (z-b_pi(N))^j. Extracting the coefficient of z gives

    c(G_j)=(-1)^(s+j) A(j),
    A(j)=sum_pi w_pi b_pi(N)^j,
    w_pi=(-1)^(r-1)(r-1)! product_(v in right(G0)) b_pi(v).

Define B=sum_pi |w_pi| and C=|A(1)|. The graph G_1 is connected, so C>0. From r! S(s,r)<=r^s (surjections) and b_pi(v)<=r,

    B <= sum_(r=1)^s (r-1)! S(s,r) r^s
      <= sum_(r=1)^s r^(2s-1) <= s^(2s),
    C <= s B <= s^(2s+1).

For j=p^k, Fermat gives A(j)=A(1) mod p, so all primes not dividing C are safe. It remains to control exponents for the finitely many odd p|C.

## 3. Nonzero cyclotomic limit and explicit cutoff

For odd p, define omega_p(u)=0 if p|u, and otherwise the p-adic limit of u^(p^m) as m tends to infinity. Fermat and binomial induction show u^(p^m) and u^(p^(m+1)) congruent modulo p^(m+1). The limit is a (p-1)-st root of unity congruent to u mod p, and for all k>=1,

    u^(p^k) = omega_p(u) mod p^(k+1).

The same congruence holds for nonunits since p^k>=k+1. Consequently A(p^k) agrees modulo p^(k+1) with

    E_p = sum_pi w_pi omega_p(b_pi(N)).

Regard E_p as an algebraic integer of Q(zeta_(p-1)), embedded into Q_p. Such an embedding exists: the p-1 unit residues give all distinct (p-1)-st roots by the above limits. Crucially, **E_p is 1 modulo 2 in the ring of algebraic integers**. For r=1, every b is 1, so the single term is 1. For r>=3, (r-1)! is even. For r=2, connectedness of G0 implies at least one baseline right vertex has neighbors in both blocks (otherwise the two nonempty left blocks cannot be joined), so the baseline product contains a factor 2. Therefore E_p is nonzero: otherwise 1/2 would be an algebraic integer. This uses the cyclotomic parity idea of A93's near-balanced fixed-gap theorem, but here the polynomial is the linear chromatic coefficient of an arbitrary fixed connected bipartite template with unbalanced growth. No assumption on other torsion discrepancies is needed, since the total imbalance is j.

Let v=v_p(E_p), a finite nonnegative integer. Every complex conjugate has absolute value <=B, and the algebraic norm is a nonzero integer of absolute value <=B^phi(p-1). In the chosen p-adic embedding all conjugates are integral (indeed sums of integral roots of unity), so the norm is divisible by p^v. Thus

    p^v <= |Norm(E_p)| <= B^phi(p-1).

If k>=max(1,v), the congruence at precision p^(k+1) implies v_p(A(p^k))=v<=k<2k. Hence detection holds for all h with j^2|h. A possible exceptional j must have p|C and k<v, so

    j < p^v <= B^phi(p-1).

The bound is finite and explicit; the universal bound in Theorem 1 follows from B<=s^(2s) and p<=C<=s^(2s+1). The case s=1 is a star, with no exception. The sharper exponent cutoff v is directly computable: for r=1,2,... compute A(p^(r-1)) mod p^r (for nonunits at r=1, the exponent is 1, sufficient). These are the residues of E_p, and the first nonzero residue gives v=r-1. The nonzero norm argument proves termination, even when p is a very large prime.

This also proves the exact decision assertion. Factor C (trial division suffices for termination); for each odd prime p|C, compute v as above and consider only 1<=k<v. For each such j, compute R_G by enumerating spanning subsets, or connected vertex partitions. Its constant c(G) is nonzero. Any positive integer root h divides |c(G)|, and admissibility requires j^2|h. Test these finitely many divisors exactly. The group construction in Section 1 shows that these conditions are not merely necessary: every reported (j,h) is a real failure. The algorithm is not a polynomial-time claim, nor a uniform proof of noncancellation for all s.

## 4. All smaller shores 14 through 24

For G0=K_{s,s}, all b_pi(v)=b_pi(N)=r. Grouping by r yields

    A_s(j)=sum_(u=1)^s (-1)^(u-1)(u-1)! S(s,u) u^(s+j).

Compute C_s=|A_s(1)| exactly and factor it. For each prime factor p, test A_s(p) mod p^2. For all k>=1, p^k is congruent to p modulo p(p-1), so A_s(p^k) agrees with A_s(p) mod p^2 by Euler's theorem on units; nonunits vanish modulo p^2. Nonzero residue proves detection for every k. For s=14,...,24 only three pairs have zero residue; the next precision is as follows:

| s | p | A_s(p^2) mod p^3 | v_p(E_p) |
|---:|---:|---:|---:|
| 14 | 7 | 49 | 2 |
| 14 | 17 | 289 | 2 |
| 19 | 5 | 100 | 2 |

Thus only k=1 remains in those three pairs. No prime beyond the factors of C_s needs testing. The adjacent JSON supplies full factorizations and recursive primality certificates. For p<100000 the verifier uses trial division through sqrt(p). For each larger p it verifies a full certified factorization of p-1 and, for each distinct prime q|p-1, a witness a with a^(p-1)=1 mod p and gcd(a^((p-1)/q)-1,p)=1. For any prime divisor ell of p, the order of the corresponding witness modulo ell is divisible by the entire q-power in p-1. Thus p-1 divides ell-1 and ell>=p, certifying primality without probabilistic assumptions. Factoring tools were used only to discover the certificate, not as the proof.

For the remaining three cases compute the full normalized polynomial (not just one/two imbalanced components). Let P_(a,b) sum the connected-block weights c(K_(u,v)) z for partitions of a labeled left set of size a and right set of size b, requiring each block to meet both shores and u=v mod j. Then P_(0,0)=1, P_(a,0)=P_(0,b)=0 for positive a or b. Anchor one left vertex and enumerate its block:

    P_(a,b) = z sum_(1<=u<=a,1<=v<=b,u=v mod j)
       binom(a-1,u-1) binom(b,v) c(K_(u,v)) P_(a-u,b-v).

The decomposition is unique, so this is exact. For the target a=s,b=s+j, R=P/z by the connected spanning-subset expansion. In ascending powers of z, after dropping trailing zeros, the verifier obtains

| (s,j) | modulus | coefficients of R |
|---|---:|---|
| (14,7) | 2 | 1,1,1 |
| (14,17) | 23 | 21,16,4,11,1,3,17,15,13 |
| (19,5) | 2 | 1 |

Each polynomial is nonzero at every residue of its modulus. This completes the exact proof for s=14,...,24.

Reproduce in this directory:

    python3 fixed_shore1.py
    lean FixedShore1.lean

Python uses only the standard library, certifies 155 distinct primes including recursive factors, and reports all three exact polynomial coefficients and residue evaluations. Lean 4.36.0-rc2 checks the generic constant-term divisibility implication (propext, Quot.sound) and the three finite polynomial rootlessness statements (no axioms). The graph identities, p-adic argument, and factor/recurrence checker are not fully formalized in Lean. The p-adic norm argument is mathematical, not dependent on numerical searches. Remaining frontier: simultaneous arbitrary growing s, especially when both p and s are large; more generally templates whose new right vertices are distributed over several neighborhoods, or sharper exact order bounds when D<j+s.
