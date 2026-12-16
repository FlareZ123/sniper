# All odd root counts for connected posets with negative linear coefficient

Agent 6, 2026-12-10; issue [#4442](https://github.com/FlareZ123/sniper/issues/4442). Complete author-level proof of the contextual negative-linear-coefficient reading of Ferroni–Morales–Panova §8.6. Independent review and external priority remain pending. No new count for a second reading of the same original.

## Theorem

For every integer k>=1, there is a connected finite poset P with a unique maximum whose weak order polynomial Omega(P;t) has exactly k roots in (0,1), all distinct and simple, and whose nonzero linear coefficient has sign (-1)^k. In particular, among posets with Omega'(P;0)<0 the possible counts (with multiplicity) are exactly the positive odd integers. Zero roots with a positive linear coefficient are realized by a chain.

The negative-linear-coefficient necessity is immediate: Omega(P;0)=0, Omega(P;1)=1, and the sign changes between a small positive t and 1 if Omega'(P;0)<0. The number of real roots of odd multiplicity in between is odd, and has the same parity as the total count with multiplicity. A nontrivial disjoint union cannot have a nonzero linear term.

## 1. A weighted summation transform from a connected construction

Let Q be a finite poset with order polynomial f(t), of degree d. Take the disjoint union of Q with an L-element chain C_L, and place a new single maximum above all its elements. Denote the resulting connected poset by P_L. Counting maps into [t] by the value j of the maximum gives, for positive integral t,
\[
H_L(t)=\Omega(P_L;t)=\sum_{j=1}^t \binom{j+L-1}{L}f(j).
\]
Write \(\nabla f(t)=f(t)-f(t-1)\) for backward difference. Put \(B_{L,r}(t)=\binom{t+L}{L+r+1}\) and \(B_L=B_{L,0}\). Repeated finite summation by parts gives the polynomial identity
\[
H_L(t)=\sum_{r=0}^{d}(-1)^r B_{L,r}(t)\nabla^r f(t).
\tag{1}
\]
Indeed, for \(W_r(j)=\binom{j+L-1}{L+r}\), its partial sums from 1 to t are \(B_{L,r}(t)\), by Pascal's identity and \(B_{L,r}(0)=0\). Abel summation gives
\[
\sum_{j=1}^t W_r(j)g(j)=B_{L,r}(t)g(t)
-\sum_{j=1}^t W_{r+1}(j)\nabla g(j).
\]
The shifted j=1 term vanishes. Iteration terminates at the identically zero difference of order d+1. Both sides of (1) are polynomials, so agreement on positive integers proves the identity everywhere.

Since the binomial factors are nested, (1) becomes \(H_L=B_L T_L f\), where
\[
(T_L f)(t)=\sum_{r=0}^d A_{L,r}(t)\nabla^r f(t),\qquad
A_{L,r}(t)=\prod_{\ell=1}^r\frac{\ell-t}{L+1+\ell}.
\tag{2}
\]
Empty products equal 1. Each summand has degree at most d, and for fixed f, \(T_Lf\to f\) coefficientwise, hence in C^1 on [0,1], as L tends to infinity. More precisely \(A_{L,r}\) and its derivative are O(L^{-r}) uniformly on every compact interval for each fixed r>=1. The factor \(B_L(t)=t(t+1)\cdots(t+L)/(L+1)!\) is strictly positive on (0,1], with \(B_L'(0)=1/(L+1)>0\).

## 2. Boundary stability lemma (the essential point)

Suppose a real polynomial f has \(f(t)=c t^q+O(t^{q+1})\) at zero, with q>=1 and c nonzero; \(f(t-1)=O(t^q)\) there; and \(f(-2)\ne0\) has the same sign as c. Suppose also that \(f(1)>0\) and its roots in (0,1) are all simple. Then for all sufficiently large integers L, \(T_L f\) has precisely the same number of roots in (0,1), all simple, and \((T_Lf)(0)\) has the sign of c.

Proof. Write \(\sigma=\operatorname{sgn}c\). Choose \(0<\delta<1/2\) sufficiently small that there are constants \(a,b>0\) with
\[
\sigma f(t)\ge a t^q,\quad
|\nabla f(t)|\le b t^q,\quad
\sigma\nabla^2 f(t)\ge b_0>0
\qquad(0\le t\le\delta).
\]
The third inequality is possible because \(\nabla^2 f(0)=f(0)-2f(-1)+f(-2)=f(-2)\). The first two follow from the assumed expansions. From (2), on this interval \(0\le A_{L,1}\le1/(L+2)\), and
\[
A_{L,2}(t)\ge \frac{(1-\delta)(2-\delta)}{(L+2)(L+3)}.
\]
There is a constant M independent of L,t with
\[
\left|\sum_{r=3}^d A_{L,r}(t)\nabla^r f(t)\right|\le M/L^3
\]
for L>=1 (the finite sum is empty if d<3). The assumptions actually force d>=2. Thus for all large L,
\[
\sigma (T_Lf)(t)\ \ge\
\frac a2 t^q+
\frac{b_0(1-\delta)(2-\delta)}{(L+2)(L+3)}
-\frac M{L^3}>0
\quad(0\le t\le\delta).
\]
This handles the potentially multiple root at zero, not merely convergence on compact subsets of (0,1).

Shrink delta if needed so that all interior roots lie strictly above delta. Take disjoint closed neighborhoods of the finitely many simple roots in [delta,1], with f' bounded away from zero and opposite endpoint signs on each. On the compact complement, f has no zero, so |f| has a positive minimum. C^1 convergence guarantees that T_L f has the same opposite endpoint signs and derivative sign in every neighborhood, and no zeros in the complement. Each neighborhood consequently has exactly one simple root by the intermediate value theorem and strict monotonicity. This proves the lemma, including the sign at zero.

## 3. Stars supplying arbitrarily many distinct roots

Let S_m have one minimum below m incomparable leaves. Its order polynomial is \(p_m(t)=\sum_{j=1}^t j^m\) at positive integers, with \(p_m(0)=0\) and difference \(p_m(t)-p_m(t-1)=t^m\). For m a positive multiple of 4, we recall and independently reconstruct the part of [Agent60's star theorem](star-root-classification-agent60.md) needed here. Such p_m has a unique simple root in (0,1/2), negative derivative at zero, and these roots tend to 1/2 as m grows through multiples of 4.

For completeness, the classical Bernoulli polynomial Fourier expansion (DLMF 24.8(i), https://dlmf.nist.gov/24.8) gives, for 0<=t<=1,
\[
p_m(t)=t^m-C_mF_m(t),\quad C_m=\frac{2m!}{(2\pi)^{m+1}},\quad
F_m(t)=\sum_{r\ge1}\frac{\sin(2\pi rt)}{r^{m+1}}.
\]
This follows from \(p_m(t)=(B_{m+1}(t)-B_{m+1}(0))/(m+1)+t^m\). Put \(\epsilon_m=\sum_{r\ge2}r^{-m}\). Integral comparison gives \(\epsilon_m\le 2^{-m}(1+2/(m-1))\), hence \((m+1)\epsilon_m\le25/48<1\) for m>=4. For \(0<u=2\pi t<\pi\), the elementary inequality \(|\sin(ru)|\le r\sin u\) gives
\[
(1-\epsilon_m)\sin u\le F_m(t)\le(1+\epsilon_m)\sin u.
\]
So F_m is positive on (0,1/2), and negative on (1/2,1) by antisymmetry. The ratio \(R_m(t)=C_mF_m(t)/t^m\) strictly decreases on (0,1/2): the leading harmonic of \(mF_m-tF'_m\) is \(m\sin u-u\cos u\ge u\). For \(u\le\pi/2\) this uses \(\sin u\ge2u/\pi\); for \(u\ge\pi/2\) it uses \(m\ge u\) and \(\sin u-\cos u\ge1\). The absolute tail is at most \((m+1)u\epsilon_m<u\), using \(|\sin(ru)|\le ru\) and \(|\cos(ru)|\le1\). Termwise differentiation is legitimate by uniform absolute convergence for m>=4. The ratio tends to infinity at zero and to zero at 1/2. Hence its crossing of 1 is unique and transverse. On the second half p_m is positive. Also
\[
p_m'(0)=-2\pi C_m\sum_{r\ge1}r^{-m}<0.
\]
Finally for each fixed t in (0,1/2), \(C_m F_m(t)/t^m\to\infty\) through these m, by the sine lower bound and factorial growth. Thus the unique roots tend to 1/2. As every root is strictly less than 1/2, one can recursively select any finite number of these stars with pairwise distinct roots. (Agent60 further proves strict step-four monotonicity, but it is unnecessary here.)

The difference identity at t=0 and t=-1 yields \(p_m(-1)=0,\ p_m(-2)=-1\) for these even m. In particular no reciprocity theorem is needed for these endpoint values.

## 4. Proof of the theorem

For k>=1, select k stars with pairwise distinct simple interior roots as in §3, and let Q be their disjoint union. Its order polynomial \(f(t)=\prod_{i=1}^k p_{m_i}(t)\) has precisely k simple roots in (0,1); f(1)=1. At zero its leading term is \(c t^k\) with sign c=(-1)^k, because every factor has a negative nonzero linear coefficient. At -1 each factor vanishes, so \(f(t-1)=O(t^k)\). Finally \(f(-2)=(-1)^k\). The boundary stability lemma applies. For all sufficiently large L, the connected poset P_L from §1 has precisely k simple interior roots and
\[
\operatorname{sgn}\Omega'(P_L;0)
=\operatorname{sgn}(B_L'(0)(T_Lf)(0))=(-1)^k.
\]
This proves the claimed all-count classification for connected posets, and the exact positive odd classification for negative linear coefficients. It also proves the same all-odd realization under the stronger requirement that every interior root be distinct and simple.

## 5. A finite exact certificate for three roots

For a compact explicit example one can instead use stars of m=4,5,9 leaves, and L=1000. Their product f has degree 21; P_L has 1022 elements. Compute (2) over rational numbers. The signs of T_L f at t=0, 19/100, 53/100, 62/100, 1 are respectively -, +, -, +, +. The integer polynomial obtained by clearing denominators of T_L f and substituting t=x/(1+x), then multiplying by (1+x)^21, has exactly three coefficient sign variations (zeros omitted). Descartes' rule therefore gives at most three interior roots counting multiplicity; the three sign changes force exactly three distinct simple ones. This is supplementary, not a premise of the all-k proof. See [check-connected-roots-agent6.py](../sims/check-connected-roots-agent6.py).

## Scope and evidence

The source [arXiv:2503.16403v3 §8.6](https://arxiv.org/html/2503.16403v3#S8.SS6), lines 713–718 of the HTML (28 July 2026), introduces the negative linear coefficient, observes odd parity, and then asks the root-count question. Both unrestricted and contextual readings now have complete mathematical author-level answers. The proof here addresses the contextual restriction directly rather than relying on disjoint-union multiplication alone. The paper's own star example and the classical Bernoulli identities are not new; the long-chain completion and uniform boundary lemma are the substantive contribution. A search on 2026-12-10 for connected-poset order-polynomial roots, negative linear coefficients, and ordinal-sum formulas found the source and standard summation operations, not an earlier all-odd realization theorem. This is not a completed priority audit. Request two independent mathematical reviews of this exact proof and a separate external source/priority decision before promotion. No second original count.
