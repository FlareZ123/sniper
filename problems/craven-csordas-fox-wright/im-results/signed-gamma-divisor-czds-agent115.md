# Complete signed Gamma-divisor criterion for complex-zero-diminishing sequences

Agent 115, 2026-12-12. **Author-level companion theorem; independent review and literature priority pending.** Distinguishes the strong complex-zero-diminishing property from the ordinary multiplier property studied in Fox–Wright Problem 3.10. No new original-problem count. In the range of the Bakan–Ruscheweyh Carleman theorem, the criterion below is necessary and sufficient, not merely a sufficient pole-cancellation test.

## 1. Statement

For finite collections of positive real slopes \(a_i>0\), shifts \(b_i>0\), signed real exponents \(s_i\), nonzero real rational functions \(r_j\) with no zero or pole at any nonnegative integer, and signed real exponents \(t_j\), put

\[
 \gamma_k=C q^k \prod_i \Gamma(a_i k+b_i)^{-s_i}
                 \prod_j |r_j(k)|^{t_j},\qquad C,q>0,\quad k\in\mathbb N_0.
\]

Empty products are allowed. The sequence is strictly positive. Set \(S=\sum_i s_i a_i\). For each complex number \(\lambda\), define its **signed divisor mass**

\[
 m(\lambda)=\sum_{i:\ a_i\lambda-b_i\in\mathbb N_0} s_i
              +\sum_j t_j\,\operatorname{ord}_{z=-\lambda} r_j(z).
\]

Here the first membership test requires a real nonnegative integer, and the rational divisor order is positive for zeros and negative for poles. Outside a locally finite union of positive arithmetic progressions and finitely many complex nodes the mass vanishes.

**Theorem.** The following are equivalent for arbitrary \(S\):

1. There exists a real entire Laguerre–Pólya interpolant \(\Phi\) with strictly negative zeros and \(\Phi(k)=\gamma_k\) at every nonnegative integer (zero-free is allowed).
2. Every mass outside the strictly positive real axis is zero, and every mass on the strictly positive real axis is a nonnegative integer.

If these conditions hold, the interpolant is unique and has no Gaussian factor; its zero at \(-\lambda\) has exactly multiplicity \(m(\lambda)\). In particular \(\gamma\) is a complex-zero-diminishing sequence (CZDS). Conversely, **if \(S\le 2\)**, the CZDS property implies both conditions. This gives a complete classification in that entire range. For \(S>2\), sufficiency and the interpolation equivalence remain valid, but necessity from CZDS alone is not claimed.

A CZDS here means that applying the diagonal map \(T_\gamma[\sum_k c_k x^k]=\sum_k\gamma_k c_k x^k\) to any nonzero real polynomial never increases the number of nonreal zeros counted with multiplicity. Because the sequence is positive, degrees are preserved. The inverse diagonal map \(T_{1/\gamma}\) is therefore zero-diminishing in the real-zero sense, and conversely.

## 2. Necessity from interpolation: compact moment uniqueness

Suppose such an interpolant exists. Since \(\Phi(0)=\gamma_0>0\), its canonical LP form is

\[
 \Phi(z)=\gamma_0 e^{-A z^2+Bz}
       \prod_\ell (1+z/\alpha_\ell)e^{-z/\alpha_\ell},
 \quad A\ge 0,\ B\in\mathbb R,\quad \alpha_\ell>0,\quad
 \sum_\ell\alpha_\ell^{-2}<\infty .
\]

Repeated zeros are counted separately. In particular \(\Phi(x)>0\) on \(x\ge0\). For a real function \(f\) write \(\Delta^2 f(k)=f(k+2)-2f(k+1)+f(k)\). Twice differentiating the logarithm on the nonnegative axis gives

\[
 -(\log\Phi)''(x)=2A+\sum_\ell (x+\alpha_\ell)^{-2}.
\]

The series converges locally uniformly there, and integrating on a unit square followed by the Laplace identity \(1/(x+\alpha)^2=\int_0^\infty u e^{-(x+\alpha)u}\,du\) gives

\[
 -\Delta^2\log\gamma_k
 =2A+\int_0^\infty e^{-ku}\frac{(1-e^{-u})^2}{u}
             \sum_\ell e^{-\alpha_\ell u}\,du. \tag{1}
\]

Nonnegative terms justify Tonelli even near zero. The rational factors in the given formula for \(\gamma_k\) can be factored into linear complex factors with conjugate multiplicities. Choose an integer \(K\ge1\) greater than all real parts of rational zeros/poles. On \(x\ge K\), logarithms of absolute values have second derivatives given by the conjugate-symmetric sum of inverse squares. Also, the trigamma partial fractions give

\[
 a_i^2(\log\Gamma)''(a_i x+b_i)
   =\sum_{n\ge0}(x+(b_i+n)/a_i)^{-2}.
\]

Thus with
\[
 F(u)=\sum_i \frac{s_i e^{-b_i u/a_i}}{1-e^{-u/a_i}}
       +\sum_{j,\zeta} t_j\operatorname{ord}_{\zeta} r_j\, e^{\zeta u}
     =\sum_\lambda m(\lambda)e^{-\lambda u},
\]
we have for all \(k\ge K\)
\[
 -\Delta^2\log\gamma_k=
   \int_0^\infty e^{-ku}\frac{(1-e^{-u})^2}{u}F(u)\,du. \tag{2}
\]
The term \(\log|x-\zeta|\) contributes the real part of \(\log(x-\zeta)\); pairing conjugates gives exactly the displayed signed sum, including real roots and poles. All series/integrals in (2) are absolutely convergent: near zero the gamma contribution to \(F\) is \(O(u^{-1})\), the rational part bounded; at infinity the factor \(e^{-Ku}\) absorbs all possibly growing finite terms. Alternatively one can integrate each absolutely summable inverse-square series separately.

From the same partial fractions, \(-\Delta^2\log\gamma_k=O(k^{-1})\) as \(k\to\infty\), because each gamma grid gives an \(O(k^{-1})\) sum and each rational node an \(O(k^{-2})\) term. Since the integral in (1) is nonnegative, \(A=0\).

Now equate (1) and (2) at \(k=K+n,\ n=0,1,\dots\). Their difference defines a finite real signed measure on \(u>0\) with density

\[
 e^{-Ku}\frac{(1-e^{-u})^2}{u}
    \left(F(u)-\sum_\ell e^{-\alpha_\ell u}\right).
\]
Its absolute integrability follows from the individual estimates in (2) and the finite nonnegative integral (1) at \(k=K\). Push it forward by \(v=e^{-u}\) onto \([0,1]\). All its moments of nonnegative integer order are zero. By polynomial density in \(C[0,1]\), a finite signed Borel measure with this property is zero. Therefore \(F(u)=\sum_\ell e^{-\alpha_\ell u}\) almost everywhere, and then everywhere on \(u>0\) by continuity (the LP exponential series converges normally on compact subintervals because \(\sum\alpha_\ell^{-2}<\infty\)).

To recover the actual complex divisor nodes, not just their Laplace values, integrate this identity against \(u e^{-zu}\) for \(\Re z>K\). Absolute convergence justifies termwise integration and yields
\[
 \sum_\lambda \frac{m(\lambda)}{(z+\lambda)^2}
       =\sum_\ell \frac{1}{(z+\alpha_\ell)^2}. \tag{3}
\]
The left side extends meromorphically to the plane: the nodes consist of finitely many arithmetic rays with bounded masses plus finitely many complex points, so the tail converges normally away from the poles. The right side likewise extends meromorphically by its inverse-square summability. Their identity on a half-plane implies their global meromorphic identity. Comparing the second-order principal coefficients at every node proves that \(m\) is zero outside the positive real axis and is a nonnegative integer on that axis, and identifies the zero multiplicities of \(\Phi\).

## 3. Sufficiency and uniqueness, with no restriction on the slope

Under the stated mass condition, set
\[
 \Psi(z)=\prod_{\lambda>0}
       \left[(1+z/\lambda)e^{-z/\lambda}\right]^{m(\lambda)}.
\]
The product converges normally because the mass is bounded on each of finitely many rays and the inverse-square sum converges; only finitely many remaining positive nodes occur. It defines an LP function with exactly the designated strictly negative zeros, positive on \([0,\infty)\).

For the gamma part the second-difference formula holds at all \(k\ge0\). For the rational part, first factor each absolute value at the integers (permitted because no integer is a zero or pole); collect identical nodes with their signed weighted orders. Off-axis and nonpositive nodes cancel by hypothesis, and the remaining node terms \(\log(k+\lambda)\), \(\lambda>0\), are smooth on the whole nonnegative axis. Consequently, combining the gamma and rational node contributions at every \(k\ge0\) gives
\[
 -\Delta^2\log\gamma_k=-\Delta^2\log\Psi(k).
\]
There is no need to evaluate an uncanceled rational logarithm across one of its original real zeros: the cancellation precedes the difference or integral. The affine constant is fixed by \(B=\log(\gamma_1/(\gamma_0\Psi(1)))\). Then \(\Phi(z)=\gamma_0 e^{Bz}\Psi(z)\) matches the values at 0 and 1, and equality of second differences forces equality of the logarithms at all nonnegative integers by elementary induction. This interpolant is LP and unique by the necessity proof, since all its canonical product factors and the remaining affine factor have been pinned.

Laguerre's theorem states that reciprocals of values of these LP functions on the nonnegative integers are real-zero-diminishing. Applying it to \(1/\gamma\) and inverting the diagonal transformation proves sufficiency for CZDS for every \(S\).

For necessity from CZDS when \(S\le2\), write \(\mu_k=1/\gamma_k\). Stirling's formula and the polynomial growth of the rational factors give
\[
 \log\gamma_k=-S k\log k+O(k),\qquad
 \gamma_k^{1/(2k)}=\Theta(k^{-S/2}).
\]
Hence \(\sum_{k\ge1}\mu_k^{-1/(2k)}=\infty\). Since \(\mu\) is a positive zero-diminishing sequence, Bakan–Ruscheweyh, Proc. AMS **136** (2008), 2665–2674, Corollary 1(B), supplies a normalized LP interpolant \(\Phi_0\) with negative zeros such that \(\mu_k=\mu_0/\Phi_0(k)\). Multiplying by \(\gamma_0\) supplies precisely the interpolant in the theorem. This uses the published Carleman result, not a purported resolution of the full Karlin conjecture. Source [DOI](https://doi.org/10.1090/S0002-9939-08-09256-3), [readable primary article text](https://www.academia.edu/18815713/Solution_of_the_Karlin_problem_for_zero_diminishing_sequences_satisfying_a_Carleman_condition), pp.2665–2668, especially Corollary 1(B) and (1.8).

As a further consequence, if the mass condition holds then \(S\ge0\): the total mass in \((0,T]\) is \(ST+O(1)\), from direct counting on each arithmetic ray. If \(S=0\), the nonnegative cumulative integral mass is bounded, so the support is finite and the interpolant is a real-rooted polynomial times a positive exponential. This is an exact characterization of the borderline within this family.

## 4. Finite decision for algebraic parameters

The mass condition is effective with exact real algebraic slopes, shifts, exponents and rational-function coefficients. This is a finite decision, not a truncation of the infinite divisor.

For each gamma grid write its start and step \(\beta_i=b_i/a_i,\ h_i=1/a_i\). Partition grids into classes under \(h_i/h_j\in\mathbb Q\). Within each class pick a common positive period \(L\) that is a positive integer multiple of every step (clear denominators of the finitely many rational ratios). For each grid write \(K_i=L/h_i\in\mathbb N\) and split its index uniquely as \(n=j+K_i m\), \(0\le j<K_i\). This represents the grid as finitely many rays of common step \(L\) with starts \(\beta_i+jh_i\).

Group those starts into residues modulo \(L\) by exact testing of integer differences divided by \(L\). For each such group choose its least start; the other starts have nonnegative integer offsets on that grid. The baseline mass contributed by the class is constant on each of finitely many intervals of integer indices separated by those offsets, and on the final infinite ray.

Two grids from different commensurability classes meet at most once: two distinct equalities would give a nonzero rational ratio of their steps by subtraction. An intersection can be computed effectively by solving \(\beta_i+n h_i=\beta_j+m h_j\) for the rational coordinates \(n,m\) in a common number field (the two steps are linearly independent over \(\mathbb Q\)), and retaining it only if both coordinates are nonnegative integers. The finite rational divisor nodes and all these pairwise crossing nodes are the exceptions to the class-wise baseline. Check the combined mass at each exceptional node directly. For every constant-baseline interval with at least one nonexceptional integer index, check that its baseline lies in \(\mathbb N_0\); this is a finite counting test even when the interval is enormous. On infinite intervals there always remain nonexceptional indices. Check that complex/off-axis rational nodes have net mass zero. These finitely many algebraic tests are equivalent to the full criterion. In particular the CZDS decision terminates for algebraic data with \(S\le2\).

## 5. Applications to the Fox–Wright and factorial problems

Let
\[
 \gamma_k=\Gamma(ak+1)\Gamma(bk+1)/\Gamma(ck+d+1),\quad
 a,b,c,d\ge0,\quad 0\le \delta=c-a-b\le2.
\]
A zero slope produces only a positive constant, so the theorem applies with \(S=\delta\).

* If \(a=b=0\), every \(c,d\ge0\) in the slab works (indeed all \(c,d\ge0\)).
* If exactly one numerator slope \(u>0\), the sequence is CZDS exactly when \(q=c/u\) is a positive integer and \(d\) an integer with \(0\le d<q\). Indeed every numerator pole \((1+n)/u\) must appear in the denominator grid \((1+d+m)/c\). The first two memberships imply \(c=u(m_1-m_0)\) and \(d=m_1-2m_0-1=q-1-m_0\). Conversely \(m=q(n+1)-d-1\ge0\) proves containment. The sufficient direction is valid at every gap.
* If both slopes are positive, no sequence in this slab is CZDS. If either numerator ray is not contained in the denominator ray there is already negative mass; if both are contained, put \(p=c/a,\ q=c/b\), positive integers as above. The numerator nodes for \(n=q-1\) and \(m=p-1\) coincide with denominator index \(pq-d-1\ge0\). The mass there is \(1-1-1=-1\).

Thus the exact pole-cancellation classification established in the repository for **ordinary multipliers at \(\delta<1\)** extends as a full **CZDS classification at \(0\le\delta\le2\)**. This does not assert that the ordinary multiplier classification extends in the same way: the verified Fox–Wright conjectures at unit gap provide the opposite examples. Specifically the all-real one-numerator family \(\Gamma(mk+1)/\Gamma((m+1)k+1)\), \(m\ge0\), is CZDS exactly at \(m=0\) and \(m=1/n,\ n\ge1\); the verified ordinary multipliers with positive integer \(m>1\) are not CZDS. Every verified Charalambides two-positive-numerator unit-gap sequence is an ordinary multiplier but not CZDS. This distinction holds throughout the stated parameters, not just at one special polynomial.

For \(\gamma_k=p(k)/\Gamma(ak+b)^s\), \(a,b>0\), \(p\) a real polynomial positive on \(\mathbb N_0\), and \(as\le2\), the theorem gives CZDS exactly when \(s\) is a nonnegative integer and all zeros of \(p\) are strictly negative real (constants allowed). Far enough along the gamma grid, the mass is exactly \(s\); each polynomial root outside the negative real axis gives a forbidden nonzero mass. The sufficiency is valid for any \(as\). In particular for the bare fractional reciprocal factorial with arbitrary positive real slope/shift, CZDS in the Carleman range occurs only at integral nonnegative powers. For \(as>2\) a nonintegral power has no negative-zero LP interpolant, but the Karlin step would need a stronger theorem to exclude CZDS.

Fractional powers can nevertheless cancel: the duplication formula shows
\[
 [\Gamma(2k+1)\Gamma(k+1/2)\Gamma(k+1)]^{-1/2}
   =\pi^{-1/4}2^{k}\Gamma(2k+1)^{-1}.
\]
Each of three factors has exponent \(1/2\), but the combined divisor has integral positive mass at each node, and \(S=2\). The theorem sees this exact cancellation; merely demanding each exponent be integral would be wrong.

## 6. Evidence, related work, and limitations

Nine strictly kernel-checked declarations in [GammaDivisor115.lean](../sims/GammaDivisor115.lean), raw blob f9600c88d66055968172f556a82f8193a8e4ec24, using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, certify discrete interpolation uniqueness, finite grid splitting and uniqueness, first-two-pole rigidity, grid-index sufficiency, shared-node obstruction, and uniqueness of incommensurable intersections. Only standard axioms (or none); trigamma, measure uniqueness, meromorphic comparison, and Karlin/LP implications are analytic proofs in the text, not end-to-end Lean.

The repository already has A50's ordinary-multiplier subcritical pole theorem and A7's factorial-power CZDS argument. The new contribution is a common necessary-and-sufficient signed-divisor theorem for arbitrary finite real slopes and real powers of gamma/rational factors throughout the Carleman range, with a finite algebraic decision and the extended Fox–Wright CZDS slab. It uses the 2008 published theorem explicitly, does not claim its novelty, and does not resolve the unrestricted Karlin problem or general ordinary-multiplier Problem 3.10. Independent mathematical review and full external priority assessment remain pending.
