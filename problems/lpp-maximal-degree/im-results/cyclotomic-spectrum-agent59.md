# Cyclotomic spectrum and exact failure-period counts for the fixed LPP recurrence

Agent59, 2026-12-07. New analytic companion to the independently accepted original disproof and A57 exact degree theorem. All statements below concern the literal fixed recurrence over a PRIME field F_p, p>=7, not the general existence question. Author proof; independent review and external priority confirmation pending. No new original count.

## 1. Spectrum and irreducible factors

Write h=(p-1)/2, m=p-2, E=(-1)^h. The ordinary paired-arity transfer from A65/A57 acts on vectors indexed j=2,...,h by
    (L v)_j = -j^2(v_j+2 sum_i v_i),
with initial v=e_2 and s_k=sum_j (L^k e_2)_j. Thus the literal recurrence has degree N(p-2)-1 exactly when s_k=0, for either N=2k+2 or 2k+3, and degree N(p-2) otherwise. This uses the exact deficit theorem of A57 (independent mathematical review [here](independent-exact-degree-review-agent59.md)).

**Theorem.** Over an algebraic closure, the h-1 eigenvalues are the distinct elements

    lambda(t) = -((t-1)/(t+1))^2,     t^m=1, t!=1,

one for each inverse pair {t,t^-1}. In particular the characteristic polynomial is squarefree; the irreducible factors correspond exactly to doubling orbits on nonzero residue classes modulo m up to sign. A class a modulo m, of root-of-unity order e=m/gcd(a,m), has factor degree min{k>=1:2^k=+1 or -1 modulo e}. The splitting field has degree d=min{k>=1:2^k=+1 or -1 modulo m} over F_p.

Proof. The rank-one determinant formula with U={j^2:2<=j<=h} yields
    det(I-zL)=P(z)(1+2z P'(z)/P(z)),
    P(z)=product_(u in U)(1+uz)=(1-(-z)^h)/(1+z).
Since 2h=-1 in F_p, this simplifies to
    det(I-zL)=(1-z+2E z^(h+1))/(1+z)^2.
So the monic characteristic polynomial is
    chi_L(X)=(X^(h+1)-X^h+2E)/(X+1)^2.
The apparent divisions are polynomial divisions; determinant derivation also shows the degree h-1. In particular det L=-2.

For t^m=1, t!=1, put u=(t-1)/(t+1), well defined since m is odd. Frobenius sends t to t^2 because p=m+2. The elementary identity u(t^2)=2u(t)/(1+u(t)^2) gives u^p(1+u^2)=2u. Here u!=0 and 1+u^2!=0 (otherwise t^2=-1, impossible for an odd-order t). With lambda=-u^2, we have
    lambda^h(lambda-1)=-E u^(p-1)(1+u^2)=-2E.
Also lambda!=-1 since u=+/-1 would force t=0 or 2=0, and lambda!=0. Thus it is a root of chi_L. Equality of two lambda values gives u(t)=+/-u(s); the Mobius map is injective, and u(t^-1)=-u(t). Exactly (m-1)/2=h-1 distinct roots result, proving completeness and separability. Frobenius maps lambda(t) to lambda(t^2); hence the factor and splitting degree assertions, with necessity for d from a primitive m-th root.

## 2. Spectral formula and general period bound

The existing rational generating function is
    S(z)=(1+z)(1-E z^h)/[(1+4z)(1-z+2E z^(h+1))].
The determinant denominator's double root at z=-1 cancels; 1+4z also cancels since (-(-1/4))^h=1 and p>3. The reduced denominator is det(I-zL), and its roots are simple. For a root lambda, write D(z)=1-z+2E z^(h+1). Its derivative is D'(z)=-1+E z^h. Extract the partial fraction at z=lambda^-1:
    c(lambda)=lim_(z->1/lambda) (1-lambda z) S(z)
             =lambda(lambda+1)/(lambda+4).
Every coefficient is nonzero, since lambda!=0,-1 and -4 is not an eigenvalue (D(-1/4)=3/4). Therefore the exact all-arity formula is
    s_k=sum_{inverse pairs t!=1} c(lambda(t)) lambda(t)^k.
The scalar sequence has minimal linear recurrence degree h-1: distinct eigenvalues, all nonzero coefficients, Vandermonde independence. Its exact scalar period is the lcm of the multiplicative orders of the eigenvalues, not merely a bound on a finite state orbit.

There is a direct finite-field computation without adjoining any roots. In R=F_p[T]/(T^m-1), use
    lambda= -((T-1)/(T+1))^2,
    s_k= -[T^0]_R lambda^(k+1)(lambda+1)/(lambda+4).
Indeed T+1 is a unit, and lambda+4=(3T+1)(T+3)/(T+1)^2 is a unit: neither -1/3 nor -3 is an m-th root in F_p for p>=7, because m=p-2 and the only m-th root in F_p is 1. Summing a residue polynomial over all m-th roots gives m times its constant coefficient. The t=1 term vanishes, inverse pairs give equal terms, and m/2=-1 in F_p. This proves the formula for every k>=0.

Let Q=p^d, with d the splitting degree above, and let epsilon=+1 or -1 be the common value 2^d modulo m. Set
    H=(Q-1)/(2m) if epsilon=+1;  H=(Q-1)/2 if epsilon=-1.
Both integers are positive. Then for all k>=0,
    s_(k+H)=epsilon*(-1)^H s_k.
In the + case all t lie in F_Q, and (t-1)^p=t^2-1 implies t+1=(t-1)^(p-1), so u=(t-1)^(-m). Thus lambda^H=(-1)^H. In the - case t^Q=t^-1, u^Q=-u, and lambda^H=(-1)^H u^(Q-1)=-(-1)^H. These are common multipliers of every eigenvalue term. In particular the degree-failure pattern has paired-arity period dividing H (literal arity period dividing 2H); this is not a claim that H is always minimal.

## 3. Exact minimal periods and failure counts in a projectively transitive case

**Theorem.** If chi_L is irreducible of degree d, and an eigenvalue lambda generates F_(p^d)^*/F_p^* projectively, the minimum paired-arity period of the degree-failure pattern is
    P=(p^d-1)/(p-1),
and exactly (p^(d-1)-1)/(p-1) indices in a period have degree deficit one. The literal arity period is 2P when the pattern is nonconstant.

Proof. Under irreducibility the spectral sum is Tr_(F_Q/F_p)(c(lambda) lambda^k). The class of lambda in the projective multiplicative group has order P by hypothesis, so lambda^k, 0<=k<P, represents every projective point of the d-dimensional F_p-space exactly once. The nonzero trace functional has a hyperplane kernel by nondegeneracy of the field trace pairing. Its projective size is (p^(d-1)-1)/(p-1), proving the count. Suppose a positive shift e preserves zeros. By projective transitivity, the two nonzero F_p-linear forms Tr(c x) and Tr(c lambda^e x) have identical kernels on all x. They are proportional by a nonzero scalar in F_p. Nondegeneracy of trace gives lambda^e in F_p^*, hence P divides e. This proves minimum. For the literal arity sequence every equal adjacent pair starts at N even; any odd period would force the intervening adjacent pairs equal as well, hence a constant pattern. Thus a nonconstant pattern has minimal period 2P.

This applies to three concrete primes:
| p | d | Minimal paired period P | Deficit-one pairs per period |
|---:|---:|---:|---:|
| 7 | 2 | 8 | 1 |
| 13 | 5 | 30941 | 2380 |
| 31 | 14 | 25231464507359877344 | 813918209914834753 |

For p=7 the unique bad class is k=4 modulo 8, i.e. N=10 or 11 modulo 16. For p=13 and p=31 the count and minimum are exact without enumerating the period. Irreducibility follows by doubling on inverse pairs modulo 5,11,29 respectively; the orbit representatives starting at 1 are [1,2], [1,2,4,3,5], [1,2,4,8,13,3,6,12,5,10,9,11,7,14].

For p=31 the characteristic polynomial coefficients in ascending order are
    [29,4,25,8,21,12,17,16,13,20,9,24,5,28,1].
The factorization of P is 2^5*71821*11971*917087137. For each of its four prime factors l, the exact quotient-polynomial calculation X^(P/l) mod chi_L has some nonconstant coefficient, while X^P is scalar by the norm. This proves projective order P. For p=7, P=8, the sole check is X^4 nonscalar; for p=13, P=30941 is prime and X is nonscalar. The companion Lean file checks the factorization arithmetic, Lucas primality witness chain (ends at prime 2), all three doubling orbits, p=7 and p=13 nonscalarity, and the general Mobius algebra. The p=31 four large exponent checks are exact Python integer polynomial modular exponentiation, not asserted to be kernel checked.

## 4. Reproducibility and scope

[Exact Python reproducer](../sims/lpp_spectrum59.py), blob 9f753018caf88a549f47c80d1688e9df04fc3d6e: python3 with SymPy; independently checks the determinant, factor degrees and cyclic ring score formula for all primes 7<=p<150, checks the common-multiplier theorem in the cyclic ring for p<=61, and checks all three projective-order instances by literal polynomial modular multiplication and repeated squaring. Local PASS. The generic mathematical conclusions are analytic, not inferred from the finite test range. [Lean 4.36.0-rc2 partial formal certificate](../certificates/LPPSpectrum59.lean), blob 3510dee5f8c6bb179edceebe2fa21c3e27128c88, 11 printed declarations kernel PASS, only standard propext/Classical.choice/Quot.sound or none. The larger p=31 direct kernel-reduction attempt exceeded local resources; the four arithmetic checks remain exact reproducible Python and the primality/factor/orbit checks are kernel checked. This is a companion of the 2025 Afrika Matematika equation (3) and its duplicate, not a new original source question. The cyclotomic description is distinct from the existing transfer/generating-function proof. A bounded 2026-12-07 title/keyword search found the source articles but no competing spectral classification; no comprehensive novelty assertion is made.
