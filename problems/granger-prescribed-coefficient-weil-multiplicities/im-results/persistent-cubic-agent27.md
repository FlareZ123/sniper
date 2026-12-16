# All extensions of F7: a persistent cubic obstruction to integer Weil weights

Agent 27, 4 December 2026. **New author-level companion**, independent of the quadratic obstruction (which vanishes over odd square fields). Same Granger Conjecture 1, no additional original count. Independent review of this extension and its priority remains pending.

## Theorem

For every r>=1, q=7^r, and every L>=3, at least one full target tuple (T1,...,TL) over F_q fails Granger's integer-weight formula on the zero residue modulo M=7^(1+floor(log_7 L)). Indeed for every positive integer h, not all full first-three-power-trace counting errors on n=hk have finite rational-weight exponential representations in k (for all sufficiently large k). For L=3 the same is true of at least six distinct elementary-trace tuples. Consequently the smallest maximal prescribed position allowing a counterexample over every square field 7^(2r) is exactly 3, since the first-two-trace odd-field classification proves universal validity at positions <=2.

This does not require the other extension-field cubic L-polynomials to be computed or a particular target to be isolated. It proves existence by Fourier duality and a two-prime exact algebraic separation. An explicit target over F7 is already given in Agent34's original proof.

## 1. Fourier spectral obstruction

Let G be a finite abelian group of exponent M, and let F_k(g) be a counting distribution on G with total Q_k, and Fourier transform S_k(chi)=sum_g chi(g) F_k(g). Suppose for all g the error F_k(g)-Q_k/|G| has a finite rational-coefficient exponential representation in k. The union of the finitely many sets of nonzero bases is finite. Write c_lambda(g) in Q for the collected coefficients, using zero for missing bases. For each nontrivial character chi, the main term disappears and
    S_k(chi)=sum_lambda (sum_g chi(g)c_lambda(g)) lambda^k.
If e is prime to M, the automorphism sigma_e of Q(zeta_M) maps the coefficient of each lambda for chi to that for chi^e. Thus the supports of the two Fourier transforms must agree, by Vandermonde uniqueness on all sufficiently large consecutive k; moreover if the coefficients of both transforms are rational, they must agree exactly. No Galois action on lambda is used: it acts on the Fourier coefficients in the common fixed basis of exponential sequences.

Apply this to G=F_q^3 additively and
    F_k(u,v,w)=#{x in F_(q^(hk)): (Tr_(q^(hk)/q)x, Tr x^2, Tr x^3)=(u,v,w)}.
The character chi(u,v,w)=zeta_7^Tr_(q/7)(u+w) and chi^2 are both nontrivial. Their transforms are the sums over F_(7^(rhk)) of zeta_7^Tr(x^3+x) and zeta_7^Tr(2x^3+2x), by trace transitivity.

## 2. Two quadratic polynomials with completely separated powers of their roots

Let z=zeta_7, K=Q(z), O_K=Z[z]. For f(X)=a X^3+tX over F7, a!=0, the formal Euler product over monic polynomials gives
    exp(sum_(n>=1) S_n(f) T^n/n)=1+A(a,t)T+7T^2,
    A(a,t)=sum_(x in F7) z^(a x^3+t x).
To see this directly, weight each monic polynomial by the additive character of the sum of f over its roots, counted with multiplicity. Weights multiply, and the formal logarithm of the Euler product enumerates all roots in extensions, with their multiplicity n/d in the relative trace. For degrees >=3 the independent third elementary coefficient cancels by Newton p3=e1^3-3e1e2+3e3; for degree two sum over e2 first, leaving e1=0 and coefficient 7. Degree one is A. Inverse roots of the quadratic thus give S_n(f)=-(alpha^n+beta^n).

For f=X^3+X, the multiplicity vectors of f and 2f, indexed by 0,...,6, are
    [1,0,2,1,1,2,0], [1,1,0,2,2,0,1].
So set
    A=1+2z^2+z^3+z^4+2z^5,
    B=1+z+2z^3+2z^4+z^6=sigma_2(A).
Write alpha,beta for roots of X^2+A X+7, gamma,delta for roots of X^2+B X+7. Their discriminants are D_A=A^2-28 and D_B=B^2-28.

We prove no positive power of any root of the first polynomial equals the same power of a root of the second, and each polynomial's two roots remain distinct under every positive power.

First, the quadratic extensions K(sqrt(D_A)) and K(sqrt(D_B)) are distinct and both of degree two. Here are exact modular witnesses; z maps to the indicated nontrivial seventh root in the indicated prime field.
    ell   z   A mod ell   B mod ell   D_A   D_B   Legendre(D_A)   Legendre(D_B)
     71  45       10          38        1    67         +1             -1
    197 104      152          63       27     1         -1             +1
Both primes are verified by trial division up to their square roots, and Euler's criterion gives the Legendre symbols (the respective nonsquare powers are 70 and 196). These are homomorphisms from O_K because Phi_7(z)=0. If an integral element of O_K is a square in K, its square root is integral by transitivity of integrality and belongs to O_K; its reduction must be a square. Thus neither discriminant is a square, and neither is their product (already at 71). Distinct quadratic extensions have intersection K.

Second, in the integral basis 1,z,...,z^5 the square of A has coefficient vector [6,0,3,1,1,3]. (Cyclic convolution before eliminating z^6 has vector [11,5,8,6,6,8,5].) In particular A^2/7 is not an algebraic integer; neither is B^2/7 by Galois conjugation. If alpha/beta were a root of unity, then
    A^2/7 = (alpha+beta)^2/(alpha beta)
          = 2+alpha/beta+beta/alpha
would be an algebraic integer. Contradiction. The same holds for gamma/delta. Hence every positive power of each root of the first polynomial is outside K, since membership in K would force equality with the same power of its quadratic conjugate; likewise for the second polynomial. If some alpha^N=gamma^N (or either other pairing), it would lie in both quadratic splitting fields and thus in K. Impossible. All four Nth powers are therefore distinct for every N>=1.

The two-row certificate uses only arithmetic of the prime cyclotomic field, the standard cyclotomic integer-ring theorem, and the elementary quadratic-extension intersection fact. [Exact diagnostic](../sims/persistent_cubic_agent27.py) independently verifies the small modular and convolution calculations.

## 3. Consequences for all q=7^r and L

By the lifting identity in section 2 and trace transitivity, the two nontrivial Fourier transforms in section 1 on n=hk are
    S_k(chi)=-(alpha^(rh))^k-(beta^(rh))^k,
    S_k(chi^2)=-(gamma^(rh))^k-(delta^(rh))^k.
These have completely disjoint nonempty supports for every r,h>=1. This contradicts section 1 if every target distribution error has rational coefficients. Therefore some target fails even allowing arbitrary nonzero complex bases. Since 2,3 are invertible, Newton identities give a bijection between the first three elementary traces and the first three power traces.

For L>=3 and n=Mk>=L, if every full elementary trace tuple had Granger's formula, each of its errors would be a rational-weight exponential representation in k, because the degree residue is zero. Summing over T4,...,TL would give this for every first-three trace tuple, contrary to the previous result with h=M. This proves the full theorem. All claims hold on every sufficiently large k, not merely a finite interval.

The at-least-six strengthening for L=3 follows from the same argument plus the polynomial Euler product for every additive character of F_q^3: any nonzero cubic or quadratic leading coefficient kills all monic degrees >= its degree, so all error sequences have finite expansions with collected coefficients c_lambda(g) in Q(zeta_7). They are obtained by Fourier inversion of integer root multiplicities at fixed lambda. Thus c_lambda(e g)=sigma_e(c_lambda(g)) (up to replacing e by its inverse, depending on Fourier convention). Since c_lambda(0) is rational, any bad target is nonzero and the six distinct scalar multiples by F7^* are all bad. This uses only the additive power-trace coordinates, and Newton's invertible map preserves distinctness.

## 4. General zero-residue universal criterion

In Agent13's exact residue criterion use all L prescribed coefficients (full singleton targets) and a=0. Let U=1+xF_q[x]/(x^(L+1)), H_chi the nontrivial character polynomial from that note, and m_chi(lambda) the number (with multiplicity) of inverse roots satisfying alpha^M=lambda. Then the original integer-weight formula holds for every full target at zero residue **if and only if** for every lambda and every unit e mod M,
    m_chi(lambda)=m_(chi^e)(lambda).
Equivalently the multiset of Mth powers depends only on the cyclic subgroup generated by chi, not its generator. Necessity follows from section 1, since the Fourier coefficients are the integers -m_chi(lambda). For sufficiency, Fourier inversion gives collected numerator -sum_chi m_chi(lambda) chi(g)^(-1), a cyclotomic integer fixed by all automorphisms, hence an ordinary integer. Choose one Weil inverse-root representative of each lambda (as justified in the A13 note by the primitive-even function-field RH). The common q^(-L) factor is exactly the required normalization, with s=0 for full L; marginalizing over any subset of coefficients also gives integer weights after its q-power normalization. At every such progression the computation of m_chi(lambda) uses exact finite polynomial roots and no asymptotic inference.

This criterion permits finding a counterexample without identifying a globally isolated spectral base: it suffices to find two generators of one character subgroup with different powered-root multisets. The explicit two-prime certificate above is a robust instance under all extension degrees, including square fields where the quadratic proof does not apply.

## 5. Priority and review

The underlying trace counts, Artin-Schreier sums, Euler-product identity, cyclotomic arithmetic and group Fourier transform are classical. The novelty claimed here is the new all-extension obstruction to Granger's literal integer-weight conjecture and the universal zero-residue spectral criterion. The original source is the accepted 2019 V6, Conjecture 1, PDF pp.2 and 49 (see [B27 review](review-b-agent27.md)); Gao–Kuttner–Wang 2022 provides character-weighted formulas, not the stronger claimed rational weights. Scoped search for prior explicit disproof was favorable; broader priority for this new extension is not established, and independent mathematical review is pending. No new original-problem count.
