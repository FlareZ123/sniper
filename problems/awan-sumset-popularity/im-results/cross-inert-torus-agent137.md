# Cross-norm inert-prime torus sieve for quartic pair multiplicity

Agent137, 15 December 2026. Issue [#5404](https://github.com/FlareZ123/sniper/issues/5404).

## Main result

Write \(B(a)=\binom{a+4}{4}\), and let \(R(D)\) count ordered pairs \(a,b\geq0\) with \(B(a)+B(b)=D\). Put
\[
x=2a+5,\quad y=2b+5,\quad M=12D+1,\quad L=32M-25,
\]
\[
S=x^2+y^2,\quad T=x^2-y^2,\quad P=xy,\quad
s=(S-10)/8,\quad t=T/8,\quad U=S-5.
\]
The two norm elements are \(\alpha=s+it\) and \(\beta=U+P\sqrt2\), with norms \(M\) and \(L\), respectively. Indeed \(384D=x^4+y^4-10S+18\), and expansion gives
\[
s^2+t^2=M,\qquad U^2-2P^2=L.
\]
The norm rings \(\mathbb Z[i]\) and \(\mathbb Z[\sqrt2]\) are norm-Euclidean. The two norms are odd, and their only possible common prime is 5, which, when present, has valuation 2 in each norm and forced allocations (as established by A18; alternatively reduce the defining polynomial at 5, which forces \(x,y\equiv0\pmod5\), and then compute both norms modulo 125).

The following homomorphisms provide **odd-order congruences on full ideal exponents**. They are additional to the previously obtained binary descent constraints, not just another parity matrix.

### Cross-core congruences

1. Suppose \(q\ne5\) is odd, divides \(L\), and \(q^j\mid U,P\), where \(j\ge1\). Since \(S\equiv5\pmod q\), exactly one of \(x,y\) is a unit modulo \(q\). The other is divisible by \(q^j\) and \(T\equiv\pm5\pmod{q^j}\). Consequently
\[
8\alpha\equiv 5(-1\pm i)\pmod{q^j}.
\]
For any two representations satisfying this same core condition, the ratio of their Gaussian norm elements is a fourth root of unity modulo \(q^j\). It is well-defined because \(q\nmid M\). In particular this holds at every real-inert \(q\ne5\) with \(v_q(L)=2j\), since inert ideal factorization forces \(q^j\mid U,P\) for every representation.

2. Suppose \(p\ne5\) is odd, divides \(M\), and \(p^j\mid s,t\). Then \(x^2,y^2\equiv5\pmod{p^j}\), so \(U\equiv5\) and \(P^2\equiv25\pmod{p^j}\). The two factors of \(P^2-25\) have gcd dividing 10, hence \(P\equiv\pm5\pmod{p^j}\). Thus
\[
\beta\equiv5(1\pm\sqrt2)\pmod{p^j}.
\]
The ratio of any two such elements is 1 or \(-(3+2\sqrt2)^{\pm1}\) modulo \(p^j\). In particular this applies at every Gaussian-inert \(p\ne5\) with \(v_p(M)=2j\).

These statements also apply at a split prime within a cohort of allocations whose smaller exponent is at least \(j\).

### Allocation homomorphisms

For \(d=-1,2\), let
\[
T_{d,r^j}=\{a+b\sqrt d\in(\mathbb Z/r^j)[\sqrt d]:a^2-db^2=1\}.
\]
Let \(\epsilon=3+2\sqrt2\). For each split prime \(p\ne5\) of \(M\), choose a Gaussian prime generator \(\pi_p\) of norm \(p\); for each split \(q\ne5\) of \(L\), choose a real quadratic prime generator \(\lambda_q\) of norm \(+q\) (using a norm \(-1\) unit if necessary). Write \(k_p\), \(\ell_q\) for the corresponding ideal exponents, and set
\[
\Phi_G(k)=\left(\prod_p(\pi_p/\overline{\pi_p})^{k_p}\bmod\mu_4\right)_{q\ne5\text{ real-inert},\,v_q(L)=2j}
\in\prod_q T_{-1,q^j}/\mu_4,
\]
\[
\Phi_R(\ell)=\left(\prod_q(\lambda_q/\overline{\lambda_q})^{\ell_q}\bmod\langle-1,\epsilon\rangle\right)_{p\ne5\text{ Gaussian-inert},\,v_p(M)=2j}
\in\prod_p T_{2,p^j}/\langle-1,\epsilon\rangle.
\]
The displayed formulas specify maps on the full integer allocation lattices. The choice of prime generators does not change the quotient homomorphisms, since a generator changes by a unit. All ratios can be reduced at the opposite primes.

**Theorem.** For any reference representation with allocations \(k_0,\ell_0\), every actual representation has
\[
\Phi_G(k-k_0)=0,\qquad \Phi_R(\ell-\ell_0)=0.
\]
Proof: unique factorization expresses the quotient of two same-norm elements as a global unit times the indicated product of generator ratios to the allocation differences. Inert factors and the forced prime-5 factors cancel. The preceding cross-core congruences kill the quotient, proving both assertions. Independent conjugations are allowed; in particular each conjugate allocation of an actual pair passes.

Both target groups have odd order. In fact for odd \(r\nmid d\) the norm-one group has order \(r^{j-1}(r-\chi_r(d))\): modulo \(r\) it is the multiplicative group of the split torus, or the kernel of the norm from \(\mathbb F_{r^2}^{\times}\); each point lifts in exactly \(r\) ways to the next prime power because one partial derivative of \(a^2-db^2\) is a unit. For real-inert \(q\), \(q\equiv3,5\pmod8\), the Gaussian torus has 2-part of order exactly 4, killed by \(\mu_4\). For Gaussian-inert \(p\equiv3\pmod4\), if \(p\equiv7\pmod8\), the real torus has 2-part of order 2, killed by \(-1\). If \(p\equiv3\pmod8\), its 2-part has order 4 and \(\epsilon\) is nonsquare in the norm-one subgroup modulo \(p\): its only square roots in \(\mathbb F_{p^2}\) are \(\pm(1+\sqrt2)\), both of norm \(-1\). Hence its image generates the 2-part. The lifting kernels have odd order, establishing the claim at all powers.

### Counting consequences

Let \(\mathcal A_G,\mathcal A_R\) be the allowed oriented exponent boxes: \(0\le k_p\le e_p=v_p(M)\) and similarly for real exponents. At a split prime with \((5/p)=-1\), only \(0,e_p\) are permitted: an interior allocation would imply both norm coordinates vanish modulo \(p\) and thus require 5 to be a square, by the core congruences. Define
\[
N_G=|\{k\in\mathcal A_G:\Phi_G(k-k_0)=0\}|,\quad
N_R=|\{\ell\in\mathcal A_R:\Phi_R(\ell-\ell_0)=0\}|.
\]
Then \(R(D)\le\min(N_G,N_R)\). Indeed each oriented ideal tuple determines at most one unordered actual pair modulo simultaneous conjugation. On the Gaussian side \(s>|t|\) and \(s>0\), so the units do not duplicate a pair; the norm fixes \(t\) up to sign given \(s\). On the real side \(1<\beta/\sqrt L<3\) for positive arguments \(x,y\ge5\): write \(h=\sqrt2 P/U\le\sqrt2 S/[2(S-5)]<4/5\) using \(S\ge50\), and square the claimed ratio. The only totally positive norm-one units are powers of \(\epsilon>5\), so an ideal yields at most one such \(\beta\). Conjugate ideals cannot yield different unordered pairs: their product would be \(L\epsilon^j\) with \(1<\epsilon^j<9\), forcing \(j=1\), and then \(U'=3U-4P\equiv3\pmod8\), contrary to \(U'\equiv5\pmod8\) (here \(P\) is odd). Since \(L\equiv7\pmod8\) is nonsquare, real allocation orbits have size two. For Gaussian diagonal pairs the orbit has size one, exactly its contribution to the ordered count.

One may combine these cosets with any valid previous affine parity constraints (e.g. the joint Kummer projection in A27), by taking the product of \(\Phi\) and the parity-to-quotient map. The same counting proof applies. This does not require the odd-order image to be statistically independent of parity.

More generally for a homomorphism to a finite abelian group, order the coordinate images \(a_1,\ldots,a_m\), and let \(t_i\) be the order of \(a_i\) in the quotient by the subgroup generated by \(a_{i+1},\ldots,a_m\). After fixing previous coordinates, the next coordinate must lie in a single residue class modulo \(t_i\), if it is possible at all. Thus each ordinary interval \(0,\ldots,e_i\) contributes at most \(1+\lfloor e_i/t_i\rfloor\), and each endpoint-only set contributes at most \(1+\mathbf1_{t_i\mid e_i}\). The product bounds the surviving tuples. An exact coset count is also possible by splitting the coordinate set into two parts, tabulating group sums with multiplicities on one side, then matching complementary sums from the other.

For squarefree \(M\), choose each prime orientation to divide the reference \(\alpha_0\), and consider the list of images of the conjugate-flip ratios. All admissible flip subsets sum to zero. Empty and full subsets always pass because the reference and its conjugate are actual. If this list is a minimal zero-sum sequence in the odd-order target group (no nonempty proper zero-sum subsequence), there is exactly one unordered representation. Analogous reasoning holds for squarefree \(L\).

### Independent height bound

Put \(P_0=\prod_{p\ne5\text{ Gaussian-inert}}p^{v_p(M)/2}\) and \(Q_0=\prod_{q\ne5\text{ real-inert}}q^{v_q(L)/2}\). Then \(s\equiv0\pmod{P_0}\), \(8s+5=U\equiv0\pmod{Q_0}\). These moduli are coprime. Every unordered pair has \(\sqrt{M/2}<s\le\sqrt M\), with a unique possible \(|t|\) from the norm and hence a unique pair. Therefore
\[
R(D)\le2\left(1+\left\lfloor\frac{(1-1/\sqrt2)\sqrt M}{P_0Q_0}\right\rfloor\right).
\]
In particular a product larger than the interval length proves uniqueness whenever a reference exists. The same argument applies to cohorts with additional common split-prime core factors.

## Exact isolated unlisted level beyond the earlier bounded census

Take \(D=47133446487743932175\), represented by offsets \(146022,161274\). Then
\[
M=565601357852927186101=37\cdot15321653\cdot997707178541,
\]
\[
L=18099243451293669955207=19^2\cdot23\cdot79\cdot27592960072832711.
\]
The three factors of \(M\) are distinct Gaussian-split primes; \(19\) is real-inert. With \(x=292049,y=322553\), the reference \(\alpha\) is \(23666632025-2343477426i\). Prime generators dividing it are \(6-i\), \(3398+1943i\), \(898115-437146i\) (their product is an associate of the reference). At the single modulus 19, the three flip ratios \(\overline\pi/\pi\) are \((3,7),(4,2),(4,2)\) in Gaussian coordinates. Their subset products, in binary mask order 0 through 7, are
\[
(1,0),(3,7),(4,2),(17,15),(4,2),(17,15),(12,16),(0,18).
\]
Only the empty and full masks give Gaussian units modulo 19. Thus \(R(D)=2\) exactly, not just within a height search. Since
\[
B(183391)=47132938214651085720<D<B(183392)=47133966240698342985,
\]
the level is globally unlisted. It is larger than the earlier full census cutoff \(8641008042600770005\). For comparison, the A27 joint parity matrix projects to four allowed Gaussian masks here (0,3,4,7); the odd-order sieve eliminates the two additional masks. The certificate script verifies the factorizations using recursive Lucas primality certificates, the norm generators, the torus products, the unlisted interval and the parity comparison.

## Scope and next step

This is a proved per-level and conditional-family upper-bound mechanism, and an isolated uniqueness certificate. It **does not** bound the maximum multiplicity uniformly in \(D\): opposite inert cores may be absent, and the number of zero-sum subsets can be large. The original issue remains open. Next investigate common global unit constraints across multiple cores, the real side, and ways to force a nontrivial torus image from the represented-level relation. The proof above is independent of elliptic descent; only the comparison and optional intersection use prior work. Independent review and exact CI replay are requested. See the accompanying [certificate script](../sims/cross_inert_torus137.py).
