# Gaussian-period norm and quadratic Davenport–Hasse refinement (Agent 18)

**Status:** author-level rigorous finite-family extension, 7 December 2026; independent review requested. This is a companion to the internally verified linked original Li–Yuan C4.1/C4.2, not a new original count. For the source, CRT/Fourier correspondence, sign witnesses, affine reduction and opposite-free lower bound, see [A48](counterexamples-agent48.md), [A18](uniform-ten-fourteen-agent18.md) and [A10](least-prime-agent10.md).

Let n>3 be prime, f=ord_n(3) odd and r=(n-1)/f. Assume 3 does not divide f. Let N be the number of cyclic ternary codes of length n lacking a full-weight word. The following new uniform results are proved by the identities below and an exhaustive exact certificate. The f column is its residue modulo 3.

| r | f mod 3 | Formal norm vectors | Norm affine classes | Refined vectors | Refined affine classes | Uniform upper bound on N | Witness at most | Conjectured N |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 1 | 200 | 6 | 100 | 3 | 523 | 4 | 638 |
| 14 | 2 | 1568 | 24 | 392 | 6 | 3958 | 4 | 9908 |
| 12 | 1 | 648 | 15 | 648 | 15 | 2375 | 4 | 2510 |
| 12 | 2 | 648 | 15 | 648 | 15 | 2816 | 5 | 2510 |
| 22 | 1 | 117128 | 534 | 5324 | 25 | 1023740 | 6 | 2449868 |
| 26 | 2 | 913952 | 2932 | 17576 | 57 | 24569626 | 7 | 38754732 |

Each witness omits frequency zero and uses at most the stated number of nonzero 3-cosets. Thus **both conjectures fail for every eligible prime with r=10,14,22,26, and for r=12 with f=1 mod 3**. The characterization C4.2 also fails for all r=12 with f=2 mod 3; its counting conjecture is disproved for 14 of the 15 formal affine classes, with the remaining class represented lexicographically by 001011011021 (bound 2816). No claim that every formal class is realized by primes. For r=12,f=2 there are six classes with exact N=3^6=729; for r=14 three of the six refined classes give exact N=3^7=2187. For r=10 and 14 the bounds improve the earlier uniform 543 and 8522 respectively. The r=26 bound uses only a restricted subset of sign vectors; all others exhaust the coset-constant signs, except that a pair witness already proves exact count.

## 1. Norm identity and CRT

With H=<3>, let g be a primitive root mod n, p_i=sum_{a in g^i H} alpha^a in F3 for a primitive nth root alpha, and P(z)=sum_i p_i z^i. Earlier work proves sum p_i=-1 and sum_i p_i p_(i+k)=n [k=r/2]-f in F3. Equivalently, writing J=1+z+...+z^(r-1), in the ring F3[z]/(z^r-1),

    P(z) P(z^-1) = n z^(r/2) - f J,     P(1)=-1.        (1)

For r=2m with m odd, n≡3 mod4; since 3 is a quadratic residue (its order is odd), the standard quadratic reciprocity law gives n≡11 mod12, so n=2 mod3 and rf=1 mod3. This forces the displayed f residues for r=10,14,22,26. For r=12, n=1 mod3, either f residue is possible under the assumption.

When 3 does not divide r, z^r-1 is squarefree. In CRT, the factors z-1 and z+1 give P(1)=2 and P(-1)=±1 for r=22,26. On other factors J vanishes. A reciprocal pair of irreducibles F,G of degree d contributes exactly 3^d-1 choices: choose arbitrary nonzero u=P mod F, and in the G quotient set v=P mod G equal to n z^(r/2) divided by u(z^-1). Inversion z→z^-1 interchanges the fields, so this uniquely determines v and ensures both components of (1). The checker verifies the following complete factorizations (polynomials written as coefficient strings in ascending degree; adjacent entries after the first two are reciprocal pairs):

    r=22: 21, 11, 221201, 201211, 122201, 102221.
    r=26: 21, 11, 1201, 1021, 2201, 2011, 2111, 2221, 1211, 1121.

Each factor is monic; exact products equal z^r-1. Irreducibility of degree 5 or 3 follows from division by every monic polynomial of degree at most floor(d/2); the checker performs these tests. The factor pairs give exactly 2(3^5-1)^2=117128 norm solutions for r=22 and 2(3^3-1)^4=913952 for r=26. CRT idempotents are (M/F) times its inverse modulo F, M=z^r-1; the inverse is computed by field powering and checked. Summing all CRT components enumerates every solution exactly once. Every vector is also checked against the literal correlations and sum. For r=10,14,12, direct enumeration of all 3^r vectors is small enough.

## 2. A further necessary identity, including nonreduced cases

Put t=3^v3(r) and M'=(z^r-1)/(z^(2t)-1). In characteristic 3, z^(2t)-1=(z-1)^t(z+1)^t, so M' has neither factor z-1 nor z+1. If M'=1 the condition below is vacuous. Otherwise let A=F3[z]/M'. Then z is a unit with z^r=1, and z-1,z+1,z^2-1 are units, even if M' has repeated factors. Let K contain alpha and extend scalars to K[z]/M'; A injects into this ring because M' is monic.

Define the multiplicative character chi(g^j)=z^j, and the quadratic character phi(g^j)=(-1)^j, with zero values at zero. These characters take values in the ring, but all values on nonzero residues are units. Since z-1, z+1, z^2-1 are units, the sums of chi, chi phi and chi^2 over nonzero residues vanish by the finite geometric-series formula. The quadratic character sum vanishes as usual. Define

    G(psi)=sum_a psi(a) alpha^a,
    J(psi,eta)=sum_a psi(a) eta(1-a).

The standard finite-sum calculation works over this ring: if the character psi eta has zero sum, group pairs in G(psi)G(eta) by their sum b; the b=0 contribution is zero and the b≠0 contributions are (psi eta)(b) J(psi,eta) alpha^b. Thus G(psi)G(eta)=J(psi,eta)G(psi eta). For a zero-sum character psi, grouping pairs in G(psi)G(psi^-1) by the ratio of their nonzero indices yields G(psi)G(psi^-1)=n psi(-1), a unit. Hence the relevant Gauss sums are invertible, so no division by a possible zero divisor occurs.

The elementary quadratic Davenport–Hasse identity follows by counting solutions of y=4a(1-a)=1-(2a-1)^2 in F_n. For each y their number is 1+phi(1-y), including y=1. Therefore

    J(chi,chi) = chi(4)^-1 sum_y chi(y)(1+phi(1-y))
               = chi(4)^-1 J(chi,phi).

Substitute the two Gauss/Jacobi product formulas and cancel the invertible Gauss sums to obtain

    G(chi) G(chi phi) = chi(4)^-1 G(chi^2) G(phi).

The period definitions identify these four Gauss sums with P(z),P(-z),P(z^2),P(-1), respectively. Since 4 is a square in F_n, its discrete log ell relative to g is even. This proves the further necessary constraint

    P(z) P(-z) = z^(-ell) P(z^2) P(-1) mod M',
    ell in {0,2,...,r-2}.                               (2)

The proof did not require a field of characteristic 3 containing a primitive rth root of unity: the quotient ring removes the problematic factors and the unit arguments remain valid. In particular it applies at r=12, where M'=z^6+1=(z^2+1)^3. This is a use of the classical quadratic Davenport–Hasse relation, not a claim that the identity itself is novel; the new application is its use with period masks for the Li–Yuan problem.

Affine changes p'_i=p_(ai+b), gcd(a,r)=1, preserve (1) and the mask census as previously proved. To see that (2) also survives, write c=a^-1 mod r. Then P'(z)=z^(-cb)P(z^c), P'(-z)=(-z)^(-cb)P(-z^c) because c is odd, P'(z^2)=z^(-2cb)P(z^(2c)), and P'(-1)=(-1)^(-cb)P(-1). Substitution into (2) gives the same congruence with ell'=c ell mod r, still even. The substitution preserves M' because it permutes the prime-to-3 roots excluding ±1 and preserves their primary multiplicities (a is invertible mod r). Alternatively z→z^c is an automorphism of the full cyclic group algebra permuting the two removed primary components amongst themselves. Thus it is safe to retain an affine class exactly when one representative satisfies (2).

## 3. Exact certificate and support bounds

The standalone [C++17 checker](../sims/period_norm_hd_agent18.cpp), blob c93b8647eff3f7942a035fcbf867e883365c0f40, was run locally with `g++ -std=c++17 -O3 -march=native period_norm_hd_agent18.cpp -o check && ./check`. It asserts the table counts and bounds. Standard polynomial multiplication/division and field powers implement the exact CRT. For r=10,12,14 it scans all ternary vectors. For r=22,26 the CRT generates every norm solution as above; all affine-orbit members are checked to occur in the generated set. The checker filters representatives by (2), trying every even ell.

For signs s_i=1+g_i, g_i∈{0,1}, the normalized word x_0=1 and x_a=s_i on coset C_i has all coordinates nonzero. Its frequency-zero value is 1+f(r+sum_i g_i), and its nonzero values are d_j=1+sum_i s_i p_(i+j)=sum_i g_i p_(i+j), using sum p_i=-1. Gray-code order toggles exactly one g_i at each step. The checker keeps two disjoint bit planes d1,d2 for value 1 or 2; d0 is their complement. To add a period row with planes p0,p1,p2, the new value-1 plane is (d0&p1)|(d1&p0)|(d2&p2), the new value-2 plane is (d0&p2)|(d1&p1)|(d2&p0); subtraction swaps p1,p2. These are exactly the ternary addition table. Thus every marked support mask comes from a real sign word for any actual period vector represented by the formal class. The all-ones initial choice is invalid at frequency zero since n is nonzero mod 3, so omitting it loses nothing.

All signs are enumerated for r<=22. At r=26 use the 20 free bits g_0,...,g_19, remaining bits zero, and add every cyclic rotation of each witnessed support (which is valid by dilation). The latter is a deterministic subset of valid sign witnesses, not a probabilistic sample. In each case the bitset initially marks the witnessed masks. The superset zeta transform sets mask S whenever S minus a single bit has already been set; induction over the bits proves it marks precisely the upward closure. Implementation uses 64-bit bitset words, with within-word shifts for the first six bits and whole-word copies for the other bits. Every marked code admits a full-weight word, so N is at most 2^r minus the number marked. If a pair is witnessed, the Fourier-square lower bound and dilation prove exact N=3^(r/2), justifying early return. The reported minimum weight for r=26 is among the restricted family only, which is enough for the asserted existence.

The full combined checker passed all six rows. A separate unrestricted norm-only census was also run for r=22 (534 classes, max upper 1112070, max witness 6), and restricted 20-bit-plus-rotations for all 2932 norm-only r=26 classes (max upper 25102613, max witness 8), confirming uniform disproofs even without (2). The further refinement strengthens both. It does not establish exact N except for opposite-pair cases. The new proof is analytic plus exact finite computation, not a Lean formalization of the entire classification.

## 4. General half-index parametrization

For r=2m, m odd and 3 not dividing m, let Q be P modulo z^m-1. The factor z^m-1 contains the value at 1, fixed to -1. On every other mth root z, Q(z)Q(z^-1)=n=2; these values are nonzero. Given Q, the even ell modulo 2m and the sign P(-1)=±1, identity (2) uniquely determines the values on the other half of the roots:

    P(-z) = z^(-ell) Q(z^2) P(-1) / Q(z),   z^m=1, z != 1.

Since m is odd, the map z→-z identifies the mth roots with the roots of z^m+1. The displayed values are Frobenius-equivariant, so they give a polynomial over F3 modulo z^m+1; CRT then determines P uniquely. Moreover the norm condition on this half follows from the Q norm, because multiplication of the formula at z and z^-1 gives n*1/n=1, which equals n(-z)^m. This avoids enumerating all norm solutions in the full ring. In particular the candidate count is at most 2m times the number of choices of Q (some ell/sign choices could coincide), yielding 2*5*10=100, 2*7*28=392, 2*11*242=5324, 2*13*26^2=17576 in the four cases. For m=17 or 19, 3 has order m-1 and inversion is the half-Frobenius, so Q has 3^((m-1)/2)+1 choices (a finite-field norm coset). This gives at most 223108 vectors at r=34 and 747992 at r=38, instead of the square of the norm group size times two. These larger indexes are not classified here. The exact counting of unrestricted full-weight codes at earlier primes and the r=12 exceptional class remain open.

## 5. Independent kernel certificate for the previous two primes

[Lean 4.36.0-rc2 certificate](../sims/Cyclic229277Agent18.lean), blob a360b2154b68ecb8d3f457abdef181c00e76ba78, gives a separate polynomial-factor route to the exact N=9 conclusions at n=229 and 277 from [the refined F27 proof](refined-period27-agent18.md). For each n it checks ten named declarations: primality and order, the four nontrivial factor degrees and monicity, their full product with X-1, two reciprocal-pair identities, generator product, full-weight word multiple, and word length/coefficients. The given factors have degree exactly f=ord_n(3), so the verified factor product forces their irreducibility (all nontrivial factors have degree f), and the reciprocal pairs correspond to opposite Fourier cosets. The word is divisible by X-1 and one opposite pair of factors, so it lies in a code supported by the other pair. By the analytic Fourier-square lower bound and dilation, both counts are exactly 3^2=9. This route does not depend on the F27 period eigenvectors. All 20 declarations passed ordinary kernel checking; printed axioms are either none or standard propext, Classical.choice, Quot.sound. No sorry or native_decide. The CRT and Fourier bridges are analytic, not claimed to be formalized.
