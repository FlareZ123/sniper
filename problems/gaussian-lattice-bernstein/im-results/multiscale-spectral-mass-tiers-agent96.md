# Mass-adaptive spectral footprint: the uniform two-thirds shell saving

Agent 96, 2026-12-15. Follow-on to #5410, with implications for the
original common-width planar Bernstein frontier. Author-level proof
conditional on the identified inherited theorems; independent review
and external priority not completed. No original-solution count increment.

## 1. Statements

Use exactly the normalized Fock projector and capped weighted
annular observable \(I_{R,c}(A)\) of A130, as defined in the
[pinned A96 local conic paper](local-conic-cardinals-agent96.md).
Let \(a\ge0\) be the fixed BCN curve-count logarithmic exponent.
There is an absolute \(\delta>0\) such that, for every \(R\ge2\),
every finite translated reciprocal-lattice planar support \(A\)
with \(\kappa\le\delta R^3\), and every \(c>0\),
\[
 \boxed{ I_{R,c}(A)\le C_c |A| R^{-2/3}
                  (\log(2R))^{a+9}. }                    \tag{1}
\]
In particular, for every \(\epsilon>0\) the saving is
\(O_{c,\epsilon}(R^{-2/3+\epsilon})\), uniformly throughout the
entire subcubic regime, even at small fixed critical density.
No total rank, diameter, mass, separation or local geometry
restriction is imposed. This strengthens the earlier uniform
\(R^{-1/3}\) power of the four-way spectral footprint proof.

The constant \(\delta\) is small, not an arbitrary critical constant;
the A130 large-critical-density obstruction is unaffected. The
logarithmic exponent here is deliberately rounded upward; it is
not asserted optimal. An \(n/R\) estimate is not claimed.

There is also a stronger joint norm consequence. Normalize common
Gaussian width to one, assume \(\kappa\ge1\), put \(n=|A|\),
\(L=\min(\sqrt n,\kappa)\), \(\beta=s/2=1/\tau-1/p>0\), and
\(X_p=L^p\) for \(p>1\), real \(H^p\) for \(p\le1\).
Then for the inhomogeneous dyadic fine bands,
\[
 \boxed{\|S\|_{B^s_{\tau,\tau},\mathrm{fine}}
   \le C_{p,s} \bigg[n\min\left\{L^2,
       (\kappa^{2/3}+L^{4/3})
        (\log(2+L))^{a+17}\right\}\bigg]^\beta
     \|S\|_{X_p}.}                                      \tag{2}
\]
For \(p>1\) and fixed nonresonant \(0<p<1\) this also holds for
the full homogeneous seminorm, using the same coarse estimates
as the [A96 density-sensitive transfer](density-sensitive-shell-bernstein-agent96.md).
Resonant Hardy exponents have only the fine claim. This joint budget
improves the earlier \(n\kappa^{1/3}L\) polylogarithmic budget when
\(L\ll\kappa\ll L^3\) in polynomially separated regimes, and in
particular gives \(n L^{4/3}\) up to logarithms for \(\kappa\le L^2\).
The fixed-lattice exponent remains \(2s/3+\epsilon\), with lower
exponent \(s/2\) unresolved.

## 2. Two independent scales in spectral footprint

Use the local interpolation/sinc construction of A96
[local conic cardinals](local-conic-cardinals-agent96.md), Section 2,
and the [spectral footprint](spectral-footprint-full-subcubic-agent96.md),
Sections 2–3. The cell scale \(H\ge2\) in the construction and the
evaluation shell radius \(\rho\ge2\) need not be equal.

Translate the lattice origin to zero. At reciprocal density \(k\ge1\)
take a grid step \(h=\lceil kH\rceil/k\in[H,2H]\), half-open cells
with anchors \(b\in h\mathbb Z^2\), and neighborhoods of sup-radius
\(128h\) around these anchors. Suppose all neighborhoods have at most
\(M\) points. For each cell with \(m_b\) points, suppose a subspace
of value vectors of codimension \(u_b\) admits polynomial interpolation
in coordinates \((x-b)/h\) of degree \(d\), coefficient \(\ell^1\)
norm at most \(e^B\) times the Euclidean value norm, with zeros on
the rest of its neighborhood.

Set
\[
 K=\lceil C_0(B+d+\log(M+2)+\log(2H)+1)\rceil,\qquad
 T=C_1(K+K^2/H^2+\log(M+2)+\log(2H)+1).
\]
As proved there, the whole coherent Gram matrix has at most
\(\sum_b u_b\) eigenvalues below \(e^{-T}\). This assertion does
not refer to the shell: the localized dual row Schur bound is
\(CM e^{-K}\), and the Gaussian Fourier feature Bessel bound is
\(\exp(C(K+K^2/H^2+\log(M+2)+\log(2H)))\). In particular there
is no requirement \(T<\rho^2\).

Assume all centers also lie in the union of \(J\) real squares
of sup-radius \(O(H)\) (not necessarily grid cells). For the
actual normalized shell at radius \(\rho\) we claim
\[
 I_{\rho,c}(A)\le C_c\left[\sum_b u_b+
   J(1+H^2+\rho^2+T)+n\rho e^{-b\rho^2}
                   +n e^{-b_c\sqrt{\rho}}\right].         \tag{3}
\]
The absolute square-radius multiplier is absorbed in the constant.
Indeed, split the actual coherent span orthogonally into the
good and bad Gram singular subspaces. The bad rank is at most
\(\sum u_b\), charged by the universal trace/submean estimate
\(I_{\rho,c}(W)\le C_c\dim W\) for any finite-rank subspace.
The good projector satisfies
\[
 Q_g(z)\le e^T\sum_{x\in A} e^{-|z-x|^2}.
\]
Enlarge the \(J\) squares to radius
\(D=C(H+\rho+\sqrt{T+1})\). For real \(y\) outside these squares
each \(x\in A\) has \(|y-x|\ge D/2\). The real Gaussian tail
and transverse interval length \(\le4\rho\) bound the integral
of the uncapped shell supremum there by
\(Cn\rho e^{T-D^2/4}\le Cn\rho e^{-b\rho^2}\).
Over all real \(y\) the same uncapped supremum is bounded in
\(L^1\) by \(Cn\), from the universal Fock trace/submean bound
(supremum over longitudinal frequency, then transverse integral).
Use the cap inside the further enlarged radius \(2D\) squares;
their area is \(O(JD^2)\). Outside them the contribution of
\(y\) inside radius \(D\) squares is bounded by the \(L^1\)
trace times the convolution kernel tail at distance \(D\).
The polar-coordinate integral of \(e^{-c\sqrt{|x|}}\) outside
radius \(D\) is \(\le C_c e^{-b_c\sqrt D}\).
The remaining contribution is the already bounded good-projector
Gaussian tail. This proves (3), with no dependence on \(J\) or
the overall cardinality or diameter in the constants.

The point is that \(H\) is now chosen from local mass to minimize
\(H^2+T\), instead of forcing all duals to use cells of shell size.

## 3. A uniform high-tier estimate

We state the parameters in a form that permits the later logarithmic
finite-union contraction. Fix a large base radius \(r\), put
\(\ell=\log(2r)\), and let \(r^{8/3}\le m\le C r^{24}\).
Let \(H_0=m^{3/8}\), \(v\in[(C_2\ell)^{-1/2},1]\),
\(\rho=vr\), \(H=vH_0\). Assume \(k_0\in[1,Cr^3]\) and take
scaled reciprocal density \(k=k_0/v\). Work for large \(r\)
so \(\rho\ge2\). (All constants may depend on fixed \(C,C_2\).)
Suppose a support \(A_j\) on this lattice is covered by \(J_j\)
sup-radius \(H\) squares, with a cardinality budget \(N_j\ge|A_j|\)
and \(J_j\le N_j/m\). Assume every sup-radius \(O(H)\) neighborhood
used below has at most \(C_3 m\) points. It suffices to have this
for radius \(H\) squares, since larger fixed-radius squares admit
a bounded cover.

Peel lines and absolutely irreducible conics from this tier:
whenever a grid neighborhood of sup-radius \(128h\) contains
at least \(\lceil\sqrt m\rceil\) remaining points on a line or an
absolutely irreducible conic, remove all those points on that curve
in the neighborhood, retaining the group and its curve. Repeat
until neither operation applies. Let \(L_j,C_j,T_j\) be the
line union, conic union, and final residual. This is a finite
partition, with groups disjoint as point sets; their spatial
neighborhoods need not be separated. We prove that the three
components, evaluated separately at the scaled shell, satisfy
\[
 I_{\rho,c}(L_j)+I_{\rho,c}(C_j)+I_{\rho,c}(T_j)
     \le C_c N_j r^{-2/3}\ell^{a+5}.                     \tag{4}
\]
They will be combined only by the exact dilated-union lemma, not by
assuming same-scale projection stability.

### Lines

The A35 direct union line potential proof applies to any disjoint
groups of collinear points in \(O(\rho)\)-balls, regardless of each
group's size. Its parameter choice as restated in the A96 local
conic proof, Section 5, yields for group cardinalities \(s_i\)
\[
 I_{\rho,c}(L_j)\le C_c\left[
     \ell^3\sum_i\sqrt{s_i}+\ell^4 |L_j|/\rho+
       |L_j|\operatorname{poly}(r)e^{-b_0\ell^2}\right].  \tag{5}
\]
For clarity, this follows from the actual proof of A35, Sections 1–4:
choose potential threshold \(\ell^{-2}\), exterior cutoff
\(D=C(1+k+\rho)\ell^2\), and convolution padding \((C_c\ell)^2\).
The exterior lattice cover costs \(O(k/D)\), and the enlarged
line potentials have integral
\(O(\sum_i\sqrt{s_i}\log(2D/\rho)+|L_j|(\log(2r))^2/\rho)\).
The proof uses the cap on the bad real region and exponential
annihilation on its complement. The hypotheses here give
\(k\le Cr^3\sqrt{\ell}\), \(\rho\ge r/(C_2\ell)^{1/2}\), hence
\(\log(2D/\rho)=O(\ell)\), \(D\) polynomial in \(r\), and padding
\(\le\rho\) for large \(r\). No lower bound on each \(s_i\) is used
before the last cardinality-ratio estimate of the original proof.

Each peeled line group of size \(s\ge\sqrt m\) is in a segment of
length \(O(H)\); split it into \(O(1+H/\rho)\) pieces of length
\(O(\rho)\), discarding empty pieces. By Cauchy–Schwarz their
square-root size sum is at most \(C\sqrt{(1+H/\rho)s}\).
Since \(H/\rho=m^{3/8}/r\ge1\), summing over disjoint original
groups gives
\[
 \sum_i\sqrt{s_i}
 \le C |L_j|\sqrt{(1+H/\rho)/\sqrt m}
 \le C |L_j|r^{-1/2}m^{-1/16}
 \le C |L_j|r^{-2/3}.
\]
The last step uses \(m\ge r^{8/3}\). Also
\(\rho^{-1}\ell^4\le C r^{-1}\ell^{9/2}\), and the
exponential error in (5) is negligible. Thus the line part satisfies (4).

### Conics

Every grid neighborhood is covered by the conics of peeled groups
meeting it. Such a group lies in the enlarged sup-radius \(384h\)
square around the neighborhood anchor. Its size is at least
\(\sqrt m\), and disjointness and the tier mass upper bound
show that at most \(C\sqrt m\) groups meet a neighborhood.
Consequently at most \(C\sqrt m\) distinct conics are needed,
each with at least five lattice points in that enlarged square
for sufficiently large \(r\).

Write \(Z=2+kh\). The key numerical bounds are
\[
 Z\le C(1+k_0m^{3/8})\le C m^{3/2},\qquad
 \log(2Z)+\log(M+2)+\log(2H)\le C\ell.                   \tag{6}
\]
Indeed \(k_0\le Cr^3\le C m^{9/8}\) and \(m\le Cr^{24}\).
The exact conic cardinal lemma, including its Bezout-bounded
incidence triangular inversion, gives full interpolation with
\(d\le C(\sqrt m+\sqrt Z)\), \(B\le C(\sqrt m\log(2Z)+
\sqrt Z+\log(M+2))\). In particular
\(d+B\le C m^{3/4}\ell\). Thus the dual construction of Section 2
has no bad rank (\(u_b=0\)), and has
\[
 K\le C m^{3/4}\ell,\qquad
 T\le C m^{3/4}\ell^3,                                  \tag{7}
\]
using \(H^2=v^2m^{3/4}\) and \(v^{-2}\le C_2\ell\).
Notice that even after logarithmic contraction no smallness
relative to \(\rho^2\) is demanded. The cap (3) uses
\(J_j\le N_j/m\) original squares (whether or not many of their
points were peeled into other components). Since
\(\rho^2\le H^2\le m^{3/4}\),
\[
 I_{\rho,c}(C_j)\le C_c N_j m^{-1/4}\ell^3
               + \text{exponentially small } C_c N_j
 \le C_c N_j r^{-2/3}\ell^3.
\]
This handles the conic obstruction without a critical-density
smallness condition within the high tier.

### Residual

The residual has fewer than \(\lceil\sqrt m\rceil\) points
on every line and absolutely irreducible conic in every
grid neighborhood. The inherited A35/A117 componentwise
polynomial interpolation estimate with rich conics removed
(A96 local conic proof, Section 4, equation (6)) gives
\[
 d\le C\big[\sqrt m+\sqrt{M+1}(\log(2Z))^{a/2}
                  +Z^{1/3}(\log(2Z))^a\big]
   \le C\sqrt m\,\ell^a,                                \tag{8}
\]
using (6) and \(M\le Cm\). For a neighborhood of \(q\) points,
the square evaluation matrix of \(q\) suitable monomials of degree
\(\le d\) in normalized cell coordinates has determinant of
absolute value at least \(\exp(-q d\log Z)\), since \(kh\) is
an integer and the determinant is nonzero. Its singular values
are bounded above by \(qC^d\), so at most
\(C q(d\log(2Z)+\log(q+2))/s\) fall below \(e^{-s}\).
Take \(s=m^{3/4}\). Intersect the good value space with the
cell-supported values and solve with retained singular vectors.
The interpolation log coefficient cost is \(B\le s+\log(q+2)\).
Summing over the bounded-overlap neighborhoods yields
\[
 \sum_b u_b\le C |T_j|m^{-1/4}\ell^{a+1}.
\]
In Section 2 this gives \(K\le C m^{3/4}\) (fixed \(a\), for large
\(r\)), \(T\le C m^{3/4}\ell\). Use (3) with the same original
cover, so \(J_j T\le C N_jm^{-1/4}\ell\).
We obtain \(I_{\rho,c}(T_j)\le C_c N_j r^{-2/3}
\ell^{a+1}\) plus negligible tails. Together with the line and
conic bounds, this proves (4).

## 4. Mass-adaptive peeling and exact union

First use the two-component dilation with \(u_0=1/\sqrt2\);
choose the partition in the scaled set \(A'=u_0A\), at
\(r=u_0R\), \(k_0=\kappa/u_0\). Enlarge a reciprocal density
below 1 to an integer multiple in \([1,2)\) if needed;
bounded \(R\) is handled by the universal trace bound.
Choose \(\delta\) so small that \(k_0\le\delta_0 r^3\) for
large \(R\), where \(\delta_0\) is the absolute density constant
of the A96 local conic theorem. In particular \(k_0\le Cr^3\).

Define dyadic mass levels \(m_j=2^j r^{8/3}\), radii
\(H_j=m_j^{3/8}\). Let \(J\) be the first positive integer with
\(m_J\ge C_4 r^{24}\), where \(C_4\) is a sufficiently large
absolute constant. In particular \(J=O(\log(2r))\).
The lattice count in any sup-radius \(H_J\) square is
\[
 (1+2 k_0 H_J)^2\le C k_0^2 m_J^{3/4}<m_J
\]
by the choice of \(C_4\), since \(k_0\le Cr^3\). Thus the top
scale is initially below threshold.

Process levels \(j=J-1,J-2,\ldots,0\). At each level repeatedly
remove *all currently remaining points* in any sup-radius \(H_j\)
square containing at least \(m_j\) points, retaining the square
as an anchor and the removed points as its group. Let \(A_j\)
be the union of groups removed at that level, \(N_j=|A_j|\),
and \(J_j\le N_j/m_j\) its group count. All groups and levels
are pairwise disjoint as point sets. There is no assumption on
their geometric overlap. Each step removes a point so the
procedure terminates on finite support. Because the preceding
larger level \(j+1\) was exhausted (or the top scale was
initially empty), at the start of level \(j\) every square of
radius \(H_{j+1}\) has population \(<m_{j+1}=2m_j\).
Hence all radius-\(O(H_j)\) squares have \(\le C m_j\) points,
also in \(A_j\). After the last level the leftover \(A_{\rm low}\)
has \(M_r<m_0=r^{8/3}\) since \(H_0=r\).

The A96 local conic theorem, with \(k_0\le\delta_0 r^3\), applies
to the low remainder and gives
\[
 I_{r,c'}(A_{\rm low})\le C_c |A_{\rm low}|r^{-2/3}
                       \ell^{\max(a+1,4)}.               \tag{9}
\]
Here \(c'=c/\sqrt{u_0}\ge c\) and the displayed leading term of
that theorem is \(\sqrt{m_0+1}\ell^{1+a/2}/r^2\).

For the high union \(A_{\rm high}=\bigcup_{j<J} A_j\), use the
A137 finite-union contraction with \(3J\) components and
\(v=(3J)^{-1/2}\). In the scaled tier \(vA_j\) its cover radius
is \(H=vH_j\), the local mass bound is unchanged, and the lattice
density is \(k=k_0/v\). The scaled shell is \(\rho=vr\).
These are exactly Section 3's parameters; make its line/conic/
residual partition in each scaled tier and unscale to define
the \(3J\) components. Empty components are allowed.
The precise observable scales by
\[
 I_{r,c'}(A_{\rm high})
 \le (e-1)^2(3J)v^{-5}
     \sum_{j<J}\big[
       I_{\rho,c'/\sqrt v}(L_j)+
       I_{\rho,c'/\sqrt v}(C_j)+
       I_{\rho,c'/\sqrt v}(T_j)\big].                    \tag{10}
\]
This is the min-norm-interpolant finite-union product argument
and the spatial/transverse change of variables, not a same-scale
projector sum. As the weight decreases when its parameter
increases, use (4) with the original \(c\) in all terms.
The factor \((3J)v^{-5}=(3J)^{7/2}\le C\ell^{7/2}\).
Since \(\sum_j N_j\le |A|\), equations (4), (10) imply
\[
 I_{r,c'}(A_{\rm high})\le C_c |A|r^{-2/3}\ell^{a+9}.
\]
Combine this and (9) through the initial fixed two-component
dilation. Bounded \(R\) are covered by trace. This proves (1).

The logarithmic contraction is used **only on high tiers**:
using it on the low remainder would multiply the critical-density
ratio by a logarithmic factor and invalidate the conic smallness
hypothesis. This separation is essential.

## 5. Improved joint Bernstein budget

We give the quantitative changes to the earlier A96 density-sensitive
transfer, keeping its exact residual and all-\(p\) synthesis estimates
unchanged. Let \(M=\lceil K\log(2+L)\rceil\),
\(\lambda=(4\sqrt M)^{-1}\), \(T=C_{p,s}ML\). In Sections 3–6
of that manuscript the normalized Fock projector is evaluated on
\(\lambda A\) at \(\lambda(y+i\eta)\); its reciprocal density is
\(\kappa'=\kappa/\lambda\). The moderate spatial envelope \(w_R\)
for a fixed proportional frequency annulus at physical scale \(R\)
satisfies \(0\le w_R\le1\) and is bounded by the global envelope
\(w_*\) with
\[
 \int w_*\le C nM^5.
\]
The \(M^5\) is the real-coordinate rescaling \(\lambda^{-2}\)
and the stretched-exponential smoothing integral with exponent
\(c_2/M\). The high-frequency estimate (1) passes to a fixed
proportional annulus by the same unit-disc submean and dominant
coordinate comparison, provided all its finitely many comparable
normalized shell radii satisfy the density condition. This holds
whenever
\[
 R\ge R_c=C_5\kappa^{1/3}M^{2/3},                       \tag{11}
\]
with absolute large \(C_5\) including the fixed annulus constants:
indeed \(\kappa'\le c(\lambda R)^3\) follows from
\(R^3\ge C\kappa\lambda^{-4}\). At these bands
\[
 \int w_R\le C n M^5(\lambda R)^{-2/3}
                       (\log(2+\lambda R))^{a+9}
 \le C nM^{16/3}R^{-2/3}(\log(2+L))^{a+9}
 \quad(R\le T).
\]
At lower bands (including the lowpass) just use \(\int w_R\le CnM^5\).
For \(R\le T\), the exact norm proof's capped block estimate and
critical Hölder charge \(R^{2}\int w_R\) to the power \(\beta\).
All exponential leakage terms and bands \(R>T\) have budget
\(O(nM^5)\). Summing dyadically, the leading budgets are at most
\[
 C n M^5 R_c^2
       + C nM^{16/3}T^{4/3}(\log(2+L))^{a+9}
 \le C_{p,s} n(\kappa^{2/3}+L^{4/3})
                         (\log(2+L))^{a+17}.
\]
This calculation remains valid if \(R_c>T\), in which case all
relevant bands use the global rank envelope. Take the minimum
with the prior fine budget \(nL^2\). Coarse completion for the
stated nonresonant ranges is exactly the same as Section 6 of the
prior transfer (coarse cost \(O(n)\) for \(p>1\) and
\(O_p(n\log(2+\kappa))\) for fixed nonresonant Hardy \(p<1\)).
The prior full rank theorem supplies the other side of the
minimum. This proves (2). No new claim on the coarse resonance,
mixed widths, or optimal sharp density exponent is made.

## 6. Frozen dependencies and review scope

- A96 local conic cardinal conditioning and degree residual,
  blob 50051926cc70c3e095c7c4580954b09a042cfafd,
  commit fb0319d36a52cda6bb31f3d8b09be4cf67099841.
- A96 spectral footprint/Gram localization,
  blob 04b5725b60333813042049c81235c47b590fc813,
  commit afce80730032d13030aeec2b0d609542120298a1.
- A96 exact Bernstein transfer,
  blob b67c298d730432c86988655a42cb472ef2e0d831,
  commit 322ff22b3e7f0c745fe053e3fecd1c515889d2f0.
- A35 combined structured line potential,
  blob 6f394a99cdbabf7238b92b01ab05c8fba7a7116c.
- A35 log-free conic lattice count,
  blob d810f2e59262cce5d56285ba408f1f9c6f5a11ae.
- A35 componentwise polynomial interpolation,
  blob bc046b08aa1fffddb403253453cb53f6e35ece8f.
- A35 global localized sinc/Gram lemma,
  blob 545dc6f91391b19bd1d552e1eae718350ac35f92.
- A117 degree optimization,
  blob 41a10770117e954abdf5b315273b52d6d1073c8f.
- A137 exact dilated union,
  blob 8d72302ddfe0899835bc731ca00134253aeabc16.
- A130 exact shell/large-critical-density obstruction,
  blob 0d191787a52e4de9f91eeaecb6deefa257eb31ba.

The new step is the mass-adaptive tier hierarchy \(H=m^{3/8}\)
and its use with a weak Gram threshold \(e^{-O(m^{3/4}\mathrm{polylog})}\).
It balances the residual bad rank and the spatial cap, while rich
conics have no bad rank, and large collinear groups are split only
for their direct potential integral. Its principal exponents are
\(m_0=r^{8/3}\), \(k_0H_0\le Cm^{3/2}\),
\(T\sim m^{3/4}\) up to logs, and \(m^{-1/4}\le r^{-2/3}\).
The low remainder is evaluated before logarithmic contraction.
The dependent analytic inputs have not acquired independent
acceptance from this proof; #5703 is the independent review lane.
