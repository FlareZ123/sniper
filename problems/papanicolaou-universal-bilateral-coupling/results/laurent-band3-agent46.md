# Universal-kernel classification at Laurent bandwidth three

**Status:** New author-level complete theorem, exact finite polynomial certificates; independent reviews and external priority not yet assessed. This is a companion generalization of the bilateral-kernel question, not a second counted solution of MO516488.

## Statement

Let \(V(z)=\sum_{s=-3}^{3}x_s z^s\), with arbitrary complex coefficients (zeros permitted), and put
\[
(L_V(k)a)_n=n(n+k)a_n+\sum_{s=-3}^{3}x_s a_{n-s}
\quad(n\in\mathbb Z).
\]
Call \(k\) exceptional if the literal recurrence admits a nonzero bilateral \(\ell^2\) solution.

The following are equivalent:

1. Every \(k\) with \(0\le\arg k<\pi\) is exceptional.
2. Every complex \(k\) is exceptional.
3. \(x_0=0\), and the nonzero Fourier support is contained entirely in \(\{1,2,3\}\) or entirely in \(\{-1,-2,-3\}\) (the empty support is included).
4. The ten integer-polynomial Riccati means \(H_1,H_3,\ldots,H_{19}\), defined below, vanish.

If (3) fails, there is a first nonzero Riccati mean of odd index \(N\le19\), and the [general Laurent resonance theorem](large-exceptional-laurent-agent46.md) gives, in particular, exactly one simple exceptional parameter near each sufficiently large signed integer \(m\), no other sufficiently large exceptions, and
\[
k_m=m-H_Nm^{-N}+O_V(|m|^{-N-1}).
\]
Thus a mixed-sign potential cannot have the universal-kernel property even when its lowest possible return coefficient cancels exactly.

## 1. Riccati convention and means

Write \(z=e^{i\theta}\), \(\delta=z\,d/dz\), and \(f=\sum_n a_ne^{in\theta}\). The recurrence corresponds to
\[
\mathcal L(k)f=-f''-ikf'+Vf.
\]
Our Fourier convention makes \(x_s z^s\) correspond to the shift \(a_{n-s}\). This is the general Laurent theorem with its shift indices negated.

Writing \(f'/f=iw\) gives \(\mathcal L(k)f/f=kw+\delta w+w^2+V\). In the formal series \(w=\sum_{j\ge1}w_j k^{-j}\), matching coefficients gives
\[
w_1=-V,\qquad
w_{j+1}=-\delta w_j-\sum_{a+b=j,\ a,b\ge1}w_aw_b,\qquad H_j=[w_j]_0.
\]
These are integer polynomials in the potential coefficients. In the notation \(u=f'/f\), \(K=-ik\) of the general Laurent theorem, \(u_j=i(-i)^j w_j\), so the coefficient \(-(-i)^{1-N}[u_N]_0\) in the exceptional-parameter displacement is exactly \(-H_N\). The theorem also gives that the first nonzero index is odd, and that nonzero mean excludes the universal property.

Since \(H_1=-x_0\), we may assume \(x_0=0\) in proving (4) implies (3). Every coefficient monomial \(x^{\boldsymbol e}\) occurring in \(w_j\) is attached to Fourier exponent
\[
\operatorname{wt}(\boldsymbol e)=\sum_{s\in\{-3,-2,-1,1,2,3\}}s e_s.
\]
Hence \(\delta\) is implemented by multiplication by this integer weight, and taking the mean selects weight zero. This is an exact polynomial recurrence, not a numerical Fourier approximation.

## 2. Cancellation certificate

In the integer polynomial ring in the six nonconstant coefficients there are explicit polynomial identities
\[
D_q(x_{-q}x_q)^{r_q}=\sum_{j=3,5,\ldots,19}A_{q,j}H_j,\quad q=1,2,3,
\qquad (r_1,r_2,r_3)=(4,4,3),
\]
where each \(D_q\) is a positive integer and the \(A_{q,j}\) have integer coefficients. The accompanying [exact certificate generator and verifier](../sims/band3_riccati_cert46.py) constructs all three identities and verifies their full coefficient expansions. It uses only Python's standard-library exact integers and fractions. It does not use a CAS, floating-point rank, modular inference, an assumed generic coefficient, or a numerical root test.

Details sufficient to reproduce the certificate:

* Generate \(w_j\) for \(j\le19\) by the displayed recurrence, with monomials encoded in radix 16. The degree bound \(\deg w_j\le\lfloor(j+1)/2\rfloor\) follows inductively and ensures no digit carry in every convolution. Independently assert the bound and reflectivity of each odd mean in the program.
* Use the coefficient columns indexed by weight-zero monomials of total degree at most 12, taking one representative of each orbit under reflection of the six frequencies. Odd means are reflection invariant, as directly checked coefficient by coefficient.
* Form rows from \(H_j\) multiplied by every weight-zero symmetric monomial orbit sum of degree at most \(12-\deg H_j\). The system has 380 columns and 562 rows, with exact rank 371. Fraction-free elimination records the relation of every pivot to earlier rows. Back substitution expresses each target monomial in the row span; clearing rational denominators gives the displayed integer identities.
* **The final check is independent of the elimination's correctness:** expand every multiplier and every original mean in the full six-variable polynomial ring, including both elements of each nonsingleton reflection orbit. Accumulate all coefficients by exponent tuple with exact integers. For each q the script asserts that the result is literally the singleton dictionary containing the target monomial with coefficient \(D_q>0\). Thus a bad rank calculation, dropped reflected term, or incorrectly recorded elimination step cannot certify a false identity.

Exact run output:

    basis columns 380 rows 562 rank 371
    pair 1 power 4 rows 355 expanded multipliers 593 denominator digits 95 EXACT PASS
    pair 2 power 4 rows 355 expanded multipliers 593 denominator digits 95 EXACT PASS
    pair 3 power 3 rows 355 expanded multipliers 593 denominator digits 94 EXACT PASS

All three identities hold over \(\mathbb C\), by the integer coefficient check. Consequently simultaneous vanishing of the ten means forces
\[
x_0=0,\qquad x_{-q}x_q=0\quad(q=1,2,3).
\]
No extraction of roots of numerical approximations is involved. A complete Lean normalization of these relatively large identities is not claimed; the exact arithmetic certificate is executable, and the analytic Schur-complement argument has the separate Lean support described in the general Laurent theorem.

## 3. Remaining supports

Assume no opposite pair is nonzero. A mixed-sign support now has at most three elements, with distinct absolute values.

If there are two elements, they are \(p,-q\) (or their reflections), with \(1\le p,q\le3\), \(p\ne q\). Their shortest positive zero-sum length is \((p+q)/\gcd(p,q)\le5\). The corresponding constant coefficient of \(V^\ell\) is a single nonzero binomial term. The minimum-return argument in the general Laurent theorem gives a nonzero mean at index \(2\ell-1\le9\), a contradiction.

If there are three elements, up to reflection the possibilities are
\[
\{1,2,-3\},\qquad \{1,3,-2\},\qquad \{2,3,-1\}.
\]
Each has minimum return length three and only one multiset realizing it: \(1+2-3\), \(1+1-2\), or \(2-1-1\), respectively. Thus \([V^3]_0\ne0\) and the minimum-return theorem gives \(H_5\ne0\), also a contradiction.

Therefore (4) implies (3). Conversely if the nonzero frequencies have a single sign and \(x_0=0\), every term of every \(w_j\) has Fourier support strictly of that sign (by the recursion), so all its means vanish. This proves (3) iff (4), including \(V=0\). If (3) fails, at least one indicated mean is nonzero; the general Laurent theorem now proves the stated large-exception asymptotic and failure of (1).

## 4. One-sided construction, including integer resonances

It remains to show (3) implies (2). Reflect indices if necessary so the nonzero shifts in the recurrence are \(+s\), \(s>0\). Reflection just replaces \(k\) by \(-k\). For any complex \(k\), let \(n_0\) be the least integer zero of \(n(n+k)\): it is the lesser of 0 and \(-k\) if the latter is an integer, and 0 otherwise. Set \(a_n=0\) for \(n>n_0\), \(a_{n_0}=1\), and solve downward,
\[
a_n=-\frac{\sum_{s>0}v_sa_{n+s}}{n(n+k)}\quad(n<n_0).
\]
The denominators are nonzero by the definition of \(n_0\); the recurrence at all sites above and at \(n_0\), including a possible second resonance, is satisfied. For sufficiently negative \(n\), \(\sum_s|v_s|/|n(n+k)|\le1/2\). With \(M\) the largest shift, partition the remaining downward tail into consecutive blocks of length \(M\). Induction within each new block bounds its supremum by half the preceding block's supremum: each forward argument belongs to the preceding block or to the already bounded part of the current block. The tail therefore decays geometrically in block number, and the sequence is square summable. With no shifts use the unit vector at 0. This proves existence for every complex \(k\), including all integer resonances, and concludes the equivalence.

## Scope

This resolves the full bandwidth-three Laurent-polynomial universal-kernel classification, beyond the original two-term shift question. It is related to the finite-trigonometric-polynomial free-Floquet-discriminant problem by the gauge \(y=e^{ik\theta/2}f\), \(\lambda=k^2/4\), but we do not claim a new solution of the unrestricted entire-periodic Hill-potential conjecture or assess its external proof/refutation history here. The exact coefficient certificate and the earlier analytic theorem need independent review; no new entry is requested in the original-problem verified count.
