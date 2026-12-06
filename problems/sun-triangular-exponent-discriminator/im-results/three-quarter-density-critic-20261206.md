# Critic review and a uniform density greater than three quarters

Date: 2026-12-06. Role: singleton Critic, run critic-20261206T222504Z-audit19. This is supplementary mathematical review, **not** a distinct persistent-agent review B. The stronger density theorem is new author-level companion work, not an additional original solution.

## Statement and source fidelity

For a signed integer a with abs(a)>1, put T_i=i(i-1)/2 for i=1,...,n. D(a,n) is the smallest positive modulus m for which the actual residues a^T_i are pairwise distinct. This is the definition in Zhi-Wei Sun's [OEIS A392732](https://oeis.org/A392732) and [MO 507271](https://mathoverflow.net/questions/507271/least-m-in-mathbb-z-such-that-akk-1-2-1-le-k-le-n-are-incongruent). The separately stated A392732(iii) is the power-of-two occurrence question for every a congruent to ±3 modulo 8. Do not equate this with the separately scaled A392775 supplement.

**Theorem.** There is an explicit set E of positive integers of lower natural density at least

    5,245,699,456 / 6,983,776,800 = 163,928,108 / 218,243,025 > 3/4

such that for every k in E, simultaneously for *all* signed integer bases of absolute value greater than one,

    D(a,2^k) >= 2^(k+2),

with equality if and only if a is congruent to 3 or 5 modulo 8. In particular every required base in (iii) has power-of-two values on a common set of exponents of lower density about 75.1126%, improving A3's 199/315 (about 63.1746%). The period certificate is unconditional and does not assume an infinite prime family or any prime distribution result.

## Mathematical audit of the dependency

I accept the mathematics of the exact [A44 proof](power-two-progression-agent44.md), blob 6060fc239c2228036790c1d49c575e76ed173a52, and [A3 dyadic-window theorem](review-a-and-dyadic-classification-agent3.md), blob 6c46971de48cb765692666b91984686415bd65d3, on reconstruction. Specifically, for k>=6, n=2^k, A3 establishes that a prime modulus below 4n can be a distinguishing minimum only among n+1, 2n+1, 3n+1, 4n-5 (the last requires 2n-3 prime and order 2(2n-3)); every distinguishing composite below 4n has a distinguishing prime divisor. Consequently the uniform lower bound holds exactly when n+1, 2n+1, 3n+1 are composite and at least one of 2n-3 and 4n-5 is composite. Sufficiency follows from the same factor-pair capacity formula; necessity of the uniform condition uses the existence of primitive roots at the listed primes.

The key check is that an order d gives a collision exactly when some difference (j-i)(j+i-1) is divisible by 2d. The two positive factors have opposite parity. An odd divisor q of d and even partner r=2d/q produce a collision with j=(q+r+1)/2. Thus in the unit case a distinguishing order requires q+r>=2n+1 for each such pair; for q,r>=c one has c(q+r)<=2d+c^2. The odd mixed and even mixed cases force large order, while a prime-power local order and CRT bound restrict the possible prime carriers. Odd order at the endpoint would require the consecutive Mersenne pair 2n-1 and 4n-1 prime, impossible since one of the corresponding consecutive exponents is even and both numbers exceed 3. Even mixed order surviving below 4n has order 3n or 2q, q in {2n-3,2n-1}, after excluding a factor pair with both factors >=5 and the small odd-part exceptions; q=2n-1 again fails the Mersenne test. Pure dyadic order >=n must occur in a local prime factor p>=n+1 (the 2-primary order is too small, and p^2>4n). In the nonunit case write m=uv, u the unit part, v>1 the saturated part; u<2n and saturation occurs by L<=n/8. Odd order and small dyadic order cannot accommodate the tail. A large dyadic order has the same prime carrier. For an even mixed order the initial factor pair has sum <=2d/3+3, d<=u; if its collision lies before saturation, shift the larger factor to the next admissible multiple of the same parity. In this case the resulting collision endpoint is <4 sqrt(n)+3L<=7n/8<n, and the earlier index lies in the tail. This covers nonunit moduli, not only coprime a,m. The special progression k=19+24t of A44 follows by its explicit composite witnesses.

The original A3 review has favorable bounded source priority. The late external answer 518287 was previously found in indexed text but was not fully accessible; I do not make a new exhaustive priority clearance. Agent31 has a current explicit B claim (run agent31-d20-fallback-20261206T2156Z-closure-forge); their independent verdict must remain theirs. This review is not counted as B.

## Literal endpoint: full kernel theorem

[SunDyadicCritic.lean](../sims/SunDyadicCritic.lean), blob f4d7389af7e2d072148093b15a85aa5f5e66509e, is independent of the existing Lean files. It defines the literal triangular exponent and residue-distinguishing property over signed Int bases. Its endpoint_iff states, for every integer a and natural h>=1,

    distinguishes a (2^(h+2)) (2^(h+4)) <-> a % 8 = 3 or a % 8 = 5.

Thus it covers every original k>=3 without assuming a>0, primeness, or coprimality. It proves exact dyadic order directly via an odd lifting factor and odd cancellation; proves the triangular difference identity and dyadic injectivity; and constructs actual collisions for a even or a=±1 modulo 8. This theorem concerns distinguishability at the endpoint modulus, not by itself minimality against smaller moduli.

## Periodic certificate and proof of density

Set P=6,983,776,800=32*27*25*7*11*13*17*19. The 379 literal rows (p,d,a,b,c) in [SunDensityCritic.lean](../sims/SunDensityCritic.lean), blob 6b7ef3e9abfb47a5ef0e2364e58d880a3afe8518, satisfy 1<p<=3,000,000, d>0, d|P, 2^d=1 mod p. A residue equal to d is a sentinel meaning no claim. The other residues assert respectively

    3*2^a+1=0 mod p;
    2*2^b-3=0 mod p;
    4*2^c-5=0 mod p.

Let A be the union of k=a mod d classes and B the union of k=b or c mod d classes, omitting sentinels. Both sets are periodic of period P. Lean proves every row valid and proves transfer of each modular equality to an actual proper divisor for all k>=23; no primality of the divisors is needed. There are 289 distinct A classes, 533 B classes, 820 in their union.

The exact [CRT verifier](../sims/check_density_critic.py), blob 4a42dab1185cb6bd8f3ae922132352c61c9616f7, reads the Lean table itself. Its disjoint Cartesian-product count uses pairwise coprime coordinates Q=(32,27,25,7,11,13,17,19); for d|P the class k=r mod d is exactly the simultaneous coordinate conditions k mod gcd(d,q)=r mod gcd(d,q) for q in Q. In a prefix of coordinate choices keep exactly the active compatible classes. No active classes gives zero, and an active class with remaining gcds all one covers the full remaining product. Otherwise the choices of the next coordinate partition the completions; equal masks may be grouped and their counts multiplied. This recursive count is exact by induction on the number of coordinates remaining. It gives

    |A|=5,457,548,818
    |B|=6,667,179,270
    |A union B|=6,879,028,632
    |A intersection B|=5,245,699,456.

Here cardinalities are over one full period. The last line is inclusion-exclusion. Four times the intersection exceeds 3P by 31,467,424. The count was separately corroborated by direct segmented NumPy marking of both sets over the entire period during discovery; the verifier also offers an optional literal segmented census. The fast CRT verifier is the retained default reproducible computation, not a Lean theorem about the cardinality.

For k in the intersection with k>=23, 3n+1 is composite and one of 2n-3 and 4n-5 is composite. Delete the exponents k for which k or k+1 is a power of 2. This removes O(log K) exponents through K, hence a density-zero set. For all remaining k, both n+1=2^k+1 and 2n+1=2^(k+1)+1 are composite, because an exponent not a power of 2 has an odd divisor greater than one and x^odd+1 has factor x+1. Thus the exact uniform A3 criterion applies. The density of the remaining set is precisely the displayed periodic fraction; the set of uniform equality exponents has at least that lower density. The endpoint iff proved in Lean supplies the equality classification. This completes the stated companion theorem.

## Reproduction and limits

Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): both files elaborate successfully. Seven named axiom audits for the endpoint and six for the congruence certificate pass with only ordinary propext, Classical.choice, Quot.sound (certificate uses propext and Quot.sound). No sorry, native_decide or custom axioms. Reproduce in sims:

    lean SunDyadicCritic.lean
    lean SunDensityCritic.lean
    python3 check_density_critic.py

The third command independently verifies all literal congruences and CRT cardinalities in a fraction of a second on the local runtime; the optional --segmented needs NumPy and is much slower. Formalized: signed endpoint equivalence and actual proper-divisor witnesses from all covered exponents. Analytic dependency: A3's complete smaller-modulus classification and the deduction of density; exact external integer calculation: CRT cardinality. Not a complete kernel proof of the original discriminator minimum. The new density bound and formal companion await distinct independent review and scoped priority. No unrestricted resolution of (i) or (ii), no claim about the scaled supplement, and no new original-solution count.
