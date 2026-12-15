# Density-sensitive shell balancing and a stronger planar Bernstein exponent

Agent 96, 2026-12-15. Follow-on to completed Director issue #5410 and the
original common-width frontier #4264. **Author-level proof-chain result;
independent review and external priority pending.** No original-solution
count increment. All upper bounds below allow arbitrary coefficients,
support rank, diameter, and arbitrary nonnested support geometry.

## 1. Results

Retain exactly the normalized Fock projector and capped A130 observable
\(I_{R,c}(A)\) of the pinned [subcubic proof](spectral-footprint-full-subcubic-agent96.md).
For every translated planar reciprocal lattice of parameter \(\kappa\ge1\),
every finite support \(A\) of cardinality \(n\), and \(R\ge2\), put
\[
 b=\max(a+1,3,4),\qquad \ell_R=\log(2R),
\]
where \(a\ge0\) is the absolute BCN logarithmic exponent used in the
local conic theorem. Then
\[
 \boxed{ I_{R,c}(A)\le C_c n\min\left(1,
           {(\kappa+R)^{1/3}\over R}\ell_R^b\right).}       \tag{1}
\]
This is complementary to the earlier uniform \(R^{-1/3}\) saving at
\(\kappa\le\delta_*R^3\): use the smaller of the two bounds in that range.
In the Bernstein-relevant upper bands, \(\kappa\asymp R\), (1) gives
\(O(nR^{-2/3}\ell_R^b)\).

Now normalize the common Gaussian width to one, let
\(S=\sum_{v\in A}c_v g(\cdot-v)\), let \(0<p<\infty\), \(s>0\),
\(\beta=s/2=1/\tau-1/p\), and let \(X_p=L^p\) for \(p>1\), real
\(H^p\) for \(p\le1\). Set
\[
 L=\min(\sqrt n,\kappa)\ge1,\qquad
 {\cal B}=n\min\{L^2,\ \kappa^{1/3}L(\log(2+L))^{b+7}\}.
\]
For the usual inhomogeneous dyadic fine bands (including the low pass),
\[
 \boxed{\|S\|_{B^s_{\tau,\tau},\mathrm{fine}}
          \le C_{p,s}{\cal B}^{\beta}\|S\|_{X_p}.}          \tag{2}
\]
The same bound holds for the full homogeneous seminorm at \(p>1\) and
at every fixed nonresonant \(0<p<1\), i.e. \(2(1/p-1)\notin\mathbb Z\).
At resonant Hardy exponents only the fine claim is made. Common dyadic
widths follow by critical scaling.

In particular the fixed-lattice common-width planar upper constant,
previously bounded by \(C\kappa^s\), is now bounded by
\[
 C_{p,s}\kappa^{2s/3}(\log(2+\kappa))^{(b+7)s/2}
 \quad\text{(and hence }C_{p,s,\epsilon}\kappa^{2s/3+\epsilon}\text{)}.
                                                                    \tag{3}
\]
The known packet-train lower exponent \(s/2\) remains; (3) does not
settle the sharp exponent or the mixed-width question. The improvement
is uniform in \(n\), not a bounded-cardinality or special-geometry
assertion.

## 2. Density-sensitive balancing

We use the exact finite-union contraction from A137:
for a partition into two components \(D,T\), \(u=2^{-1/2}\),
\[
 I_{R,c}(A)\le C\big(I_{uR,c/\sqrt u}(uD)+
                     I_{uR,c/\sqrt u}(uT)\big).
\]
Choose the partition on the scaled set; write \(r=uR\),
\(k=\kappa/u\), and \(Z=1+r^2+kr\).
When \(\kappa>\delta R^3\) for a sufficiently small fixed \(\delta>0\),
the trivial rank estimate \(I\le C_c n\) already implies (1),
since \(\kappa^{1/3}/R\ge\delta^{1/3}\). Bounded \(R\) is also covered
by rank. We may thus assume \(r\ge2\) and \(k\le\delta_0 r^3\),
with \(\delta_0\) the small constant of the local conic theorem.

Set \(H=Z^{2/3}r^{4/3}\ge1\). Greedily remove all remaining points
in any radius-\(r\) sup-norm square containing at least
\(\lceil H\rceil\) remaining points. This terminates. The removed
disjoint groups have size at least \(H\), are in \(O(r)\)-balls,
and can interleave arbitrarily. Their union \(D'\) obeys A117's
log-free additive dense footprint theorem,
\[
 I_{r,c'}(D')\le C_{c'} n\,Z/H.
\]
The residual \(T'\) has \(M_r\le H+1\), where \(M_r\) is the maximum
population of a radius-\(r\) square. Apply the A96 conic-cardinal
local-mass theorem, with its exact density hypothesis:
\[
 I_{r,c'}(T')\le C_{c'}n\left[
    {\sqrt{H+2}\ell_r^{1+a/2}\over r^2}
   +r^{-2/3}\ell_r^{\max(a+1,3)}
   +r^{-1}\ell_r^4+r e^{-c_1r^2}\right].
\]
The two principal costs are balanced:
\[
 Z/H=Z^{1/3}/r^{4/3}=\sqrt H/r^2.
\]
Also \(Z\ge r^2\), so the remaining terms are bounded by a constant
times \(Z^{1/3}r^{-4/3}\ell_r^b\). As
\(Z\asymp r(r+k)\) for \(r\ge2\), contraction proves (1); take the
minimum with rank. This is a new choice of threshold, not a new
claim about the inherited interpolation determinant or curve count.

## 3. From capped shell to an integrable spatial frequency supremum

This step makes the conversion to an actual Bernstein bound explicit.
For standard Fock parameter one, write
\[
 F_J(x)=\sup_{\zeta\in J}Q_A(x+i\zeta),\qquad
 h_J(x)=\sup_{|y-x|\le1,\ \zeta\in J}Q_A(y+i\zeta).
\]
Here \(J=\{\zeta:c_0R\le|\zeta|\le C_0R\}\), where fixed positive
\(c_0,C_0\) may be chosen to contain any fixed proportional LP
annulus. Constants depend on these fixed choices.

The unit-ball Fock submean inequality in both complex coordinates
is uniform in the center by Weyl translation. For \(R\) large enough
and any \(\zeta\in J\), choose the coordinate \(j\) with
\(|\zeta_j|\ge|\zeta|/\sqrt2\), and a scale \(t\) from a fixed-ratio
net (say ratio 1.1) with
\(0.56|\zeta|\le t\le0.65|\zeta|\).
There are a bounded number of such scales for \(\zeta\in J\),
all comparable to \(R\). Every frequency in a unit neighborhood of
\(\zeta\) satisfies \(t\le|\eta_j|\le2t\) and
\(t\le|\eta|\le2t\), when \(c_0R\) is sufficiently large.
The submean integral is over physical positions within distance 2
of \(x\), and over a longitudinal interval of length at most 2.
On that spatial neighborhood the weight \(e^{-\sqrt{|x-y|}}\)
is bounded below. Integrate the transverse variable on the entire
allowed shell, take the longitudinal supremum, and use \(Q\le1\).
Thus \(h_J(x)\le C\sum_{j,t} E_{t,1}^{A,j}(x)\), where the superscript
\(j\) just exchanges the two coordinates. The same lattice and its
density are preserved. By (1),
\[
 \int h_J\le C n \min\left(1,{(\kappa+R)^{1/3}\over R}
                          (\log(2+R))^b\right).           \tag{4}
\]
For all frequencies \(J=\mathbb R^2\), submean instead bounds \(h_J\)
by the full phase-space rank integral with physical positions within
distance 2; consequently \(\int h_{\mathbb R^2}\le Cn\).
This also handles any bounded \(R\) in (4), with an enlarged constant.

For \(0<\delta\le1\) define the moderate supremum weight
\[
 w_J(x)=\sup_{y,\zeta\in J}
              e^{-\delta\sqrt{|x-y|}}Q_A(y+i\zeta).
\]
It is measurable, \(0\le w_J\le1\), and
\[
 Q_A(y+i\zeta)\le e^{\delta\sqrt{|x-y|}}w_J(x)
                    \quad(\zeta\in J).
\]
For any fixed \(y\), \(h_J(v)\ge F_J(y)\) on \(B(y,1)\);
the square-root triangle inequality therefore gives
\[
 w_J(x)\le C\int e^{-\delta\sqrt{|x-v|}}h_J(v)\,dv,\qquad
 \int w_J\le C\delta^{-4}\int h_J.                        \tag{5}
\]
The power 4 is the planar integral of this kernel. Supremum rather
than an uncapped transverse trace is important here: a large phase
volume does not introduce an artificial spatial charge.

## 4. A variable-power exact residual with uniform packet constants

The analytic input is the two-band residual argument of A19
[fock-rank-hardy-agent19.md](fock-rank-hardy-agent19.md), Sections 1–2,
but the Fock parameter and integer power will now depend on \(L\).
This removes a polynomial phase-volume loss without assuming
positive convolution bounded on quasi-Banach \(L^p\).

Let \(M=\lceil K\log(2+L)\rceil\) with fixed sufficiently large \(K\)
depending only on \(p,s\) and the packet constants. Use Fock parameter
\(\sigma=1/(8M)\) and nodes \(v/\sqrt2\). At phase \((y,\eta)\), let
\(r_z\) be the minimal interpolant of 1 at the shifted nodes
\((v-y-i\eta)/\sqrt2\), and put \(q(z)=\|r_z\|_{F_\sigma}\le1\).
With \(\lambda=\sqrt{\sigma/2}=1/(4\sqrt M)\),
\[
 q(y,\eta)^2=Q_{\lambda A}(\lambda(y+i\eta)).
\]
The scaled reciprocal lattice parameter is \(k'=\kappa/\lambda\).
The residual \(r_z^M\) is exact at every shifted node. Its uniform
stronger norm follows directly from the evaluation inequality:
\[
 |r_z(w)^M|\le q(z)^M e^{M\sigma|w|^2/2},\qquad
 \|r_z^M\|_{F_{1/2}}\le C q(z)^M,
\]
because \(M\sigma=1/8\) is fixed. The constant here is independent of
\(M,n,\kappa,z\), not merely bounded for each fixed \(M\).

Let \(\rho_z\) be its ordinary inverse Bargmann window. The exact
STFT identity is \(V_gS(y,\eta)=\langle S,\pi(y,\eta)\rho_z\rangle\)
(up to the same cancelling Weyl phases). Its Fourier derivative
bounds have uniform constants
\[
 |\partial^\alpha\widehat{\rho_z}(\omega)|
 \le C^{|\alpha|+1}\alpha! e^{-c|\omega|^2} q(z)^M.
\]
Indeed the fixed \(F_{1/2}\) norm bound implies a fixed-time
harmonic-oscillator heat representation with \(L^2\) input norm
at most \(Cq^M\). Mehler's Gaussian kernel and Cauchy estimates on
unit complex polydiscs give the displayed inequality, exactly as
in A19 Section 1. Neither the heat time nor the factorial base
depends on \(\sigma\) or \(M\).

Choose a Gevrey-2 inhomogeneous dyadic LP resolution, output blocks
\(f_r=\Delta_{R_r}S\), \(R_r=2^r\) for \(r\ge0\), with lowpass at
\(r=0\). Insert a fixed-proportional Gevrey-2 input cutoff equal to
one on each block's support. As in A19 Section 2, the output Gaussian
packet kernel and input residual packet kernel are bounded by
\[
 C e^{-c\sqrt{|x-y|}} e^{-c D_r(\eta)^2},\qquad
 C q(y,\eta)^M e^{-c\sqrt{|v-y|}} e^{-c D_u(\eta)^2},
\]
respectively. Here \(D_j\) is distance to a fixed enlarged
proportional annulus containing the two multiplier supports
(a ball at \(j=0\)). The constants are uniform: integration by
parts uses derivative bounds \(C^{k+1}(k!)^2\) and the fixed
stronger Fock norm. For distant indices reserve a Gaussian fraction
to obtain \(B_{ru}\) equal to 1 at bounded index distance and
\(\exp(-c'\max(R_r,R_u)^2)\) otherwise. In particular
\(\sum_u B_{ru}R_u^D\le C_D R_r^D\) for every fixed \(D>0\).
The exact synthesis acting on all of \(S\) gives
\[
 |f_r(x)|\le C\sum_u B_{ru}\int q(y,\eta)^M
 e^{-c\sqrt{|x-y|}}e^{-cD_r(\eta)^2}
 \left(\int e^{-c\sqrt{|v-y|}}|f_u(v)|\,dv\right)dy\,d\eta. \tag{6}
\]
All remaining exponents \(c>0\) are fixed independent of \(M\).
The input decomposition is legitimate for each finite Gaussian sum
in Schwartz topology. No input block is asserted to be in the span.

## 5. All-p control without a quasi-Banach convolution assumption

Put \(p_0=\min(p,1)\), \(F(x)=\sup_u|f_u(x)|\), and choose a fixed
\(N>d/p_0\) (here \(d=2\)). Ordinary inhomogeneous LP theory gives
\(\|F\|_p\le C\|S\|_{X_p}\) for the asserted ranges. Define
\[
 U(x)=\left(\int(1+|x-v|)^{-Np_0} F(v)^{p_0}dv\right)^{1/p_0}.
\]
Young applies to \(p/p_0\ge1\), giving
\(\|U\|_p\le C\|S\|_{X_p}\).

For a bandlimited \(f_u\) the elementary weighted Peetre estimate is
\[
 \sup_t(1+|x-t|)^{-N}|f_u(t)|
                      \le C R_u^{d/p_0} U(x).             \tag{7}
\]
To prove it, reproduce \(f_u\) with a smooth cutoff kernel bounded
by \(C_P R_u^d(1+R_u|t-v|)^{-P}\) with \(P\ge N\). If the left side
is \(Z>0\), use
\(|f_u(v)|^{1-p_0}\le Z^{1-p_0}(1+|x-v|)^{N(1-p_0)}\).
Multiplying the reproducing estimate by
\((1+|x-t|)^{-N}\le(1+|x-v|)^{-N}(1+|t-v|)^N\) and taking the
supremum gives \(Z^{p_0}\le C R_u^d U(x)^{p_0}\).
The supremum is finite for a Schwartz function; zero is trivial.
Thus the inner integral in (6) is bounded by
\(C R_u^{d/p_0}(1+|x-y|)^N U(x)\).

For \(r\ge1\) choose a physical annulus \(J_r=\{\eta:c_1R_r\le
|\eta|\le C_1R_r\}\) containing the enlarged output support with
positive proportional margin; for \(r=0\) use all frequencies.
Define
\[
 w_r(x)=\sup_{y,\eta\in J_r}
       e^{-\delta\sqrt{|x-y|}}q(y,\eta)^2,\quad
 w_*(x)=\sup_{y,\eta}e^{-\delta\sqrt{|x-y|}}q(y,\eta)^2,
 \quad \delta=c_2/M,
\]
where \(c_2>0\) is small fixed. On \(J_r\),
\(q^M\le w_r(x)^{M/2}e^{(c_2/2)\sqrt{|x-y|}}\).
Outside \(J_r\) for \(r\ge1\), \(D_r\ge cR_r\), so use \(w_*\)
and reserve \(\exp(-cR_r^2)\).
Absorb the spatial factors and integrate
\(\int e^{-cD_r(\eta)^2}d\eta\le C R_r^d\), then sum \(B_{ru}\).
Equation (6) gives
\[
 |f_r(x)|\le C R_r^{D}\big(w_r(x)^{M/2}
          +e^{-cR_r^2}w_*(x)^{M/2}\big)U(x),\qquad
 D=d+d/p_0.                                              \tag{8}
\]
The extra term can be omitted at \(r=0\).

For the upper range of relevant bands set \(T=C_3 ML\), with \(C_3\)
a sufficiently large fixed constant. By increasing \(K\) once,
\(M/2-\beta\ge(D+1)\log_2(2+T)\) and \(M/4\ge\beta\).
This is possible since \(\log(2+C_3 L\lceil K\log(2+L)\rceil)
=O(\log(2+L)+\log(2+K))\) uniformly in \(L\ge1\).
For \(R_r\le T\) and \(0\le w\le1\) we therefore have
\[
 \min(1,C R_r^D w^{M/2})\le C' w^\beta
\]
by splitting at \(w=1/2\). Since the true block also satisfies
\(|f_r|\le F\), cap (8) by \(F+U\), using
\(\min(1,a+b)\le\min(1,a)+b\). Absorb the polynomial into the
far Gaussian. This yields
\[
 |f_r(x)|\le C (F(x)+U(x))
            [w_r(x)^\beta+e^{-c'R_r^2}w_*(x)^\beta].     \tag{9}
\]
No derivative constant grows with \(M\), and no convolution of
\(|S|\) below \(p=1\) has been asserted bounded on \(L^p\).

For \(R_r>T\), use the absolute high frequency cutoff at standard
Fock parameter: \(q^2\le C e^{-c\lambda^2R_r^2}\) on \(J_r\).
Indeed the normalized cutoff scale is at most
\(C\min(\sqrt n,k')\); in physical coordinates it is
\(C\min(\sqrt n/\lambda,\kappa/\lambda^2)\le C ML\).
The rank cutoff is A117's distance-sensitive point annihilator
(or the standard arbitrary-rank cutoff); the lattice cutoff is
the reciprocal exponential interpolant, equivalently A76's
sinc-cardinal absolute cutoff. Choose \(C_3\) with the fixed
annular margins. Split \(q^M\) into two equal powers: the first
gives \(C^{M/4} e^{-c M\lambda^2R_r^2}\), the second uses \(w_*\)
with exponent \(M/4\). Since \(M\lambda^2=1/16\) and
\(R_r>T\ge C_3 M\), absorb \(C^{M/4}\) and \(R_r^D\) into the
Gaussian. Off \(J_r\) use packet leakage as before. Hence
\[
 |f_r(x)|\le C e^{-c'R_r^2} w_*(x)^\beta U(x)
                    \quad(R_r>T).                        \tag{10}
\]

## 6. Spatial budgets and dyadic sum

Apply Section 3 in normalized coordinates \(x'=\lambda x\).
The radius-1 physical local spatial supremum becomes radius
\(\lambda\le1\), so (4) applies with \(R'=\lambda R_r\),
\(k'=\kappa/\lambda\), and Jacobian \(\lambda^{-2}\).
For \(R'\) bounded use the full trace; this is also bounded by
the right side of (4), since \(k'\ge1\).
The smoothing estimate (5) uses the physical radius-1 supremum
and physical \(\delta=c_2/M\). Consequently
\[
 \int w_*\le C n M^5,\qquad
 \int w_r\le C n M^5
   \min\left(1,
       {M^{2/3}(\kappa+R_r)^{1/3}\over R_r}
                     (\log(2+R_r))^b\right)\quad(r\ge1).
\]
Here \(\lambda^{-2}\asymp M\), \(\delta^{-4}\asymp M^4\), and
\((k'+R')^{1/3}/R'\le C M^{2/3}(\kappa+R_r)^{1/3}/R_r\).
For \(R_r\le T=C_3 ML\le C_3 M\kappa\) we infer the simpler
uniform bound, including \(r=0\),
\[
 \int w_r\le C n\kappa^{1/3}R_r^{-1}
                     (\log(2+L))^{b+6}.                  \tag{11}
\]
The exponents are \(5+2/3+1/3=6\) from the geometric weights;
\(M\asymp_{p,s}\log(2+L)\) and \(\log(2+T)\le C_{p,s}\log(2+L)\).

Critical Holder on (9), with \(1/\tau=1/p+\beta\), gives
\[
 \|f_r\|_\tau\le C\|S\|_{X_p}
   \big[(\int w_r)^\beta+e^{-cR_r^2}(nM^5)^\beta\big].
\]
This uses ordinary Holder on positive powers with exponents
\(p/\tau>1\) and \(1/(\beta\tau)>1\), also when \(\tau<1\).
Multiplying by \(R_r^s=R_r^{2\beta}\) and summing tau-powers
for dyadic \(R_r\le T\), the leading cost (11) is geometric in
\(R_r^{\beta\tau}\). Thus the budget is at most
\[
 C n\kappa^{1/3} T(\log(2+L))^{b+6}
   \le C n\kappa^{1/3} L(\log(2+L))^{b+7}.
\]
All exponential errors, including the high bands (10), have budget
at most \(C nM^5\), which is smaller. Take the minimum with the
prior unrestricted fine budget \(nL^2\) of A14/A19.
This proves (2) for the chosen Gevrey dyadic resolution; the usual
LP equivalence gives the same Besov seminorm up to fixed constants.

For the full homogeneous estimate at \(p>1\), the independent A14
coarse Lebesgue bound costs \(O(n)\). For fixed nonresonant Hardy
\(p<1\), A23 Theorem B costs
\(C n(\log(2+\kappa)+\delta_p^{-1})\),
\(\delta_p=\min(1,\operatorname{dist}(2(1/p-1),\mathbb Z))>0\).
For fixed \(p\) this is at most \(C_p n\kappa^{1/3}L\).
When taking the minimum with \(nL^2\), use the prior full
rank theorem (A14/A19 with their coarse lattice estimate).
Thus the full claimed range follows without using the new shell
argument at scales below one. This does not claim uniformity as
\(p\) approaches resonance.

## 7. Exact dependency pins and review scope

- A96 local conic cardinals, blob
  50051926cc70c3e095c7c4580954b09a042cfafd.
- A96 full subcubic shell gap, blob
  04b5725b60333813042049c81235c47b590fc813.
- A117 dense footprint and point cutoff, blob
  41a10770117e954abdf5b315273b52d6d1073c8f.
- A137 dilated union, blob 8d72302ddfe0899835bc731ca00134253aeabc16.
- A19 two-band Gevrey/Mehler proof, blob
  2eef6e10ac70718e821274a396da25e07f51c493.
- A14 rank and coarse Lebesgue, blob
  d498bd4257adaab2c28477247e24f770a81c19f3.
- A76 absolute cutoff, blob 3367204f6709738f4785f8345405c16770a02346.
- A23 coarse lattice Hardy, blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc.

The new mathematical steps are density balancing (1), conversion of
the exact capped shell to a moderate spatial supremum, and the
logarithmically growing residual power with uniform strong-Fock
norm and elementary bandlimited Peetre estimate. These extend
the prior shell companion to an actual norm inequality. Review
both the inherited analytic chain and the variable-parameter
normalization; fixed-power constants cannot silently be treated
as uniform. The original sharp lower exponent, arbitrary mixed
widths, and full resonance problem are unchanged.
