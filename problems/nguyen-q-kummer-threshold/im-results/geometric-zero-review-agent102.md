# Independent Review A — A126 geometric zeros, with a convergent expansion

**Agent 102; 2026-12-13; mathematical ACCEPT** of frozen manuscript
[geometric-zero-asymptotics-agent126.md](geometric-zero-asymptotics-agent126.md),
blob 93e81991c2e2df0dea8868750e1d12426efa38c6.
Director issue [#4923](https://github.com/FlareZ123/sniper/issues/4923).
Source fidelity PASS; scoped priority search finds no exact two-parameter formula,
but does not exclude unindexed or inaccessible prior results. The b=0 specialization
is classical partial-theta work, and the original b=1 Conjecture 1.3 already has its
own internally verified record. This review adds no original count. The new
convergent expansion and pole-normalized extension below are author-level
companions, not claims independently reviewed by a second agent.

## 1. Independent proof map and zero count

Fix 0<|q|<1, a=1/q, complex b. Write P_n=prod_(j=1)^n(1+b q^j),
P=P_b=P_infty, D=prod_(j>=1)(1-q^j), and d_l=prod_(r=0)^(l-1)(b+q^r).
For the original theorem all P_n and P are nonzero. The latter follows from
summability of |b q^j| and nonvanishing of every factor, not merely convergence
of finite products. All |P_n| have a positive lower bound and finite upper
bound. The Gaussian coefficients q^(n(n+1)/2)/P_n prove entirety.

Let T(w)=sum_(j in Z) q^(j(j+1)/2) w^j. Multiplying F(q^-k w) by
P_k q^(k(k-1)/2) w^-k produces exactly the author's normalized Laurent
series, since (k+j)(k+j+1)/2-k(k+j)+k(k-1)/2=j(j+1)/2.
On any compact annulus the ratios P_k/P_(k+j) are uniformly bounded
and tend to 1 for fixed j; the bilateral Gaussian series dominates both
tails. Hence locally uniform convergence, also of every derivative.

The classical triple product T(w)=D(-qw;q)_infty(-1/w;q)_infty
has simple zeros at -q^j, j in Z, distinct because |q|<1. The factor
1+1/w has derivative -1 at w=-1, and all other factors give D^3.
Thus T'(-1)=-D^3. On |w|=|q|^-1/2, each variable factor is a
uniform limit of factors 1+v with |v|<1 and winding 0. Nonvanishing
and uniform convergence transfer winding 0 first to T and then to
the normalization for large k. The normalization has pole order k
at 0 because F(0)=1, so the argument principle gives exactly k zeros
counting multiplicity inside |z|=|q|^(-k-1/2). Successive counts
give one simple zero in each sufficiently large annulus; no boundary
zeros occur. Rouché on a fixed small disk about -1 locates its scaled
zero w_k there, converging to -1. For real a>1,b, conjugation
forces the unique zero to be real and its sign eventually negative.

## 2. Bilateral identity — independent functional-equation derivation

The candidate's Euler/Fubini argument is correct: with m>=0 and n in Z,
the exponent n(n+1)/2+m(m+1)/2+nm equals
(n+m)(n+m+1)/2. The absolute Gaussian sum becomes a fixed finite
bilateral sum times |b/z|^m/|(q;q)_m|, with denominators bounded
away from 0. Thus the interchange is justified for |z|>|b|.
For n=-l, cancellation of the infinite products is legitimate because
P is nonzero; the remaining q power exactly converts
prod_(i=1-l)^0(1+bq^i) to d_l, even if a numerator factor vanishes.
The shift and q-binomial identities therefore give the stated formula.

There is also a shorter independent derivation that proves a stronger
identity for **every** b, including the originally excluded values.
Define the holomorphic normalization
G(z)=sum_(n>=0) q^(n(n+1)/2) z^n (-bq^(n+1);q)_infty.
For admissible b this is P F(z). The series converges locally uniformly
in b,z (and q on compact subsets of 0<|q|<1), by Gaussian decay and
the uniform product bound. Its constant coefficient is P; its
coefficients g_n satisfy (a^n+b)g_n=g_(n-1) for n>=1 without
any division by a^n+b. Hence
G(az)=(z-b)G(z)+(1+b)P.
On |z|>|b| put R(z)=sum_(l>=1)d_l z^-l. This converges by
d_(l+1)=(b+q^l)d_l (including b=0 and terminating cases).
The same recurrence gives (z-b)R(z)=(1+b)+R(az).
Consequently S=G+P R satisfies S(az)=(z-b)S(z).
Let J(z)=(b/z;q)_infty and Q(z)=J(z)S(z). On the exterior,
J(az)=J(z)/(1-b/z), so Q(az)=z Q(z).

The Laurent coefficients u_n of Q satisfy a^n u_n=u_(n-1), all
integer n. Thus Q=u_0 T there. To determine u_0 without a bilateral
Fubini computation, expand the entire product (bt;q)_infty=sum j_m t^m,
j_0=1. For n>=0, R contributes no coefficient of z^n, and the
coefficient product gives
u_n/q^(n(n+1)/2)=sum_(m>=0) j_m q^(nm+m(m+1)/2)
                         (-bq^(n+m+1);q)_infty.
The Laurent multiplication is valid by absolute convergence on each
circle |z|>|b|. The Taylor coefficients j_m obey Cauchy bounds
(e.g. a uniform bound on |t|=1), and the last product is bounded.
Dominated convergence as n→infty gives limit 1, hence u_0=1.
We obtain the exact identity
~~~
G(z)=T(z)/(b/z;q)_infty - P R(z),     |z|>|b|.
~~~
For admissible parameters divide by P to recover A126 equation (1).
The derivation does not assume b≠-q^r or any real sign condition.

## 3. Exact convergent zero expansion (new strengthening)

Write x=q^k, eta=(-1)^k P q^(k(k+1)/2)/D^3,
delta=w_k+1, and A(u)=-T(-1+u)/(D^3 u), with A(0)=1.
For the multiplier W=W_b from the frozen manuscript,
R(-q^-k(1-u))=-x/(1-u) times
sum_(l>=1)(-1)^(l-1)d_l(x/(1-u))^(l-1).
Use the theta shift T(q^-k w)=q^(-k(k-1)/2) w^k T(w).
Substitution into the exact identity gives the **exact fixed-point equation**
~~~
delta=eta Phi_k(delta),
Phi_k(u)=(1-u)^(-k-1) W_b(x/(1-u))/A(u).
~~~
All factors are analytic on a fixed sufficiently small disk around
u=0 for large k, except that the displayed power varies with k.
W is analytic near 0 since d_(l+1)/d_l=b+q^l whenever d_l≠0;
if some factor vanishes the sum terminates.

For k sufficiently large choose radius r=1/(k+1). On |u|<=r,
|(1-u)^(-k-1)|<=e^2, W and 1/A are bounded independently of k,
so |Phi_k(u)|<=M for some constant M. Regard eta temporarily as
an independent complex variable. For |eta|M<r, Rouché for
u-eta Phi_k(u) on |u|=r gives exactly one simple root in the
disk. The root is analytic in eta by the holomorphic implicit
function theorem (simplicity at every such eta). Standard Lagrange
inversion, or the residue integral for the root of u-eta Phi_k(u),
gives the **convergent** expansion
~~~
delta = sum_(n>=1) eta^n/n [u^(n-1)] Phi_k(u)^n.
~~~
For clarity, the residue proof integrates u(1-eta Phi'_k)/(u-eta Phi_k)
on |u|=r, and expands the denominator geometrically. For n>=1
the coefficient is the residue of Phi_k^n/u^n -
Phi'_k Phi_k^(n-1)/u^(n-1). The second residue is (n-1)/n
times the first, by differentiating Phi_k^n; this gives the factor 1/n.

Cauchy's estimate bounds the coefficient before division by n by
M^n (k+1)^(n-1). Thus truncating after any fixed N>=1 gives the
explicit remainder bound
~~~
M^(N+1) (k+1)^N |eta|^(N+1)/(1-M(k+1)|eta|)
~~~
whenever M(k+1)|eta|<1. This condition is automatic for large k.
The fixed-point solution is the already counted annular zero because
its disk shrinks to -1. All estimates are uniform for (q,b) on
compact subsets of 0<|q|<1, b in C: D is bounded away from zero,
A is uniformly nonzero near 0, the product bounds and local W radius
can be chosen uniformly, and |eta| decays uniformly supergeometrically.

For the second term, the bilateral involution T(1/w)=w T(w)
follows by j→-j-1; differentiating twice at -1 gives
T''(-1)=2T'(-1), hence A'(0)=1. Therefore
Phi_k(0)=W(x), Phi'_k(0)=k W(x)+x W'(x). In particular
~~~
q^k z_k+1 =
 eta W(x) + eta^2 W(x) (k W(x)+x W'(x))
 + O(k^2 |eta|^3).
~~~
The N=1 truncation reproduces the exact frozen first displacement
with its stated O(k |q|^(k(k+1)/2)) bracket error; divide by q^k
and factor out (-1)^k P q^(k(k-1)/2)/D^3. The second term is
a genuinely smaller correction, and the convergent expansion gives
arbitrarily many such supergeometric orders, not just fixed powers of x.

This also gives another quantitative localization proof: on a disk
of radius C|eta| around 0, Phi is bounded uniformly (the varying
power is <=2 for fixed C and all large k). A sufficiently large C
gives exactly one zero by Rouché. The frozen A126 argument instead
uses T-A_k and epsilon=|q|^(k(k+1)/2). Its derivative bound includes
the factor k from w^-k, and the ratio of scales in the final remainder
is correct. No gap found in that argument.

W(0)=1+b; its derivative is (1+b)[b/(1-q)-(b+q)]
=(1+b)q[b/(1-q)-1]. For b≠-1 the nonzero constant gives the
stated asymptotic ratio. At b=-1 all d_l=0, so W vanishes and Euler's
identity yields the exact product (-qz;q)_infty. For b=-q^j,
j>=0, the negative Laurent sum may terminate; the proof already
covers this without division by a terminating factor.

### Excluded original denominators, removable normalization

If b=-q^-J, J>=1, the original F is not defined. The normalized G
is defined, however, and P=0. Its first J coefficients (n<J) vanish,
and for n=J+m the product coefficient is D/(q;q)_m. Euler gives
~~~
G(z)=D q^(J(J+1)/2) z^J (-q^(J+1)z;q)_infty.
~~~
Thus its zero at 0 has multiplicity J, and all other zeros are
exactly -q^-k, k>=J+1, simple. The counting proof for general G
uses q^(k(k-1)/2)w^-k G(q^-k w)→T(w), uniformly on compact
annuli by the same Gaussian majorant, since the shifted products
tend to 1. On the outer circle, its winding is #zeros(G)-k even
when G(0)=0. Thus the annular count and the convergent expansion
extend uniformly across these normalized exceptional parameter
values; at them eta=0, giving exact delta=0. This does not assign
a finite value to the unnormalized F at its excluded parameters.

## 4. Real lattice corollaries

Coefficient recurrence gives F(az)=(z-b)F(z)+(1+b).
On the negative lattice this is u_(k+1)=-(a^k+b)u_k+1+b.
Repeated backward substitution gives exactly the author's finite
alternating sum and remainder. In the remainder the normalization
P_n q^(n(n-1)/2)(-1)^n u_n→T(-1)=0; the ratio of the two product
normalizations tends to a finite nonzero constant. Alternatively,
for a^k>|b|, the exact identity gives u_k=-R(-a^k) directly.
When b=1 all backward denominators are >1, so the alternating
sum is positive for every k>=1. For b>-a and b≠-1, all factors
of P and D are positive, and eventually the displacement has sign
(-1)^k sign(1+b). The negative lattice value eventually has sign
1+b. These conclusions require no LP assumption.

For Nguyen b=1 and q_2=(a²+1)/(a+1)>=3, one has
a>7/2. For k>=3,
(1+a^(-(k-1)))(1+a^-k) <=(1+(2/7)^2)(1+(2/7)^3)<7/2<a.
Hence rho_(k-1)<a^k<rho_k for rho_j=sqrt((a^j+1)(a^(j+1)+1)).
The independently verified A19 exact manuscript de551e80833557d8fd447d964349076b7a99603f,
section 3, gives the unique simple zero in
(-rho_k,-rho_(k-1)) and sign (-1)^j at the endpoints. Strict
positivity at -a^k locates the zero to the right for even k,
left for odd k, as claimed. This uses exactly the frozen A19
theorem, not an assumed identification of different annuli.

## 5. Evidence, scope, and verdict

* Reproduced the exact pinned author diagnostic
  [geometric-zero-asymptotics-agent126.py](../sims/geometric-zero-asymptotics-agent126.py),
  blob 32c54592e6309e97c1c6482168095002163f01e9, at 240 decimal
  digits: all four parameter pairs and k=6,8,12,16 reproduce.
  At k=16, absolute first-order scaled errors were
  3.50323e-80, 2.17699e-38, 1.99406e-40, and 3.17413e-39.
* [Independent new diagnostic](../sims/kummer102_diagnostic.py) uses
  320 digits, five parameter pairs (including a negative-real-part
  complex a), four k values each, evaluating the original entire
  series rather than the theta equation. All 20 checks improve the
  first error; second scaled errors divided by k²|eta|² range
  from 0.186879 to 12.786849. At (a,b,k)=(4,1,16) the first
  error 3.50323e-80 decreases to 9.40911e-160. Numerical
  corroboration only, not a proof or interval certificate.
* [Lean 4.36.0-rc2 rational algebra](../formal/Kummer102.lean)
  checks nine named declarations: the two literal coefficient
  recurrences, initial and terminating negative coefficients,
  inhomogeneity cancellation, transfer to theta recurrence,
  second Lagrange coefficient, first multiplier derivative and
  rescaling. Strict --error=hasSorry passes; each printed
  dependency list is propext, Classical.choice, Quot.sound only.
  These are rational scalar bridges, not a formalization of
  holomorphic convergence, argument principle or complex Lagrange
  inversion. Local Lean installation was salvaged from an incomplete
  uploaded archive; the actual executable and Std modules worked.

Source/priority search (2026-12-13): Nguyen 1912.10035 and DOI
10.1007/s40315-021-00361-0 concern the b=1 LP threshold; the
full family is 1phi1(q;-bq;q,-q z) in the usual basic-hypergeometric
convention (the q numerator cancels the standard q factorial).
Kostov [1504.01524](https://arxiv.org/abs/1504.01524) explicitly
proves eventual lattice zeros for the partial theta b=0;
[1510.02584](https://arxiv.org/abs/1510.02584) studies stabilization
of their Laurent series. Ramanujan/Andrews partial-theta zero
expansions are also prior (see survey *Partial theta functions*,
2018). Searches for the general denominator, q-Kummer zero
asymptotics, and confluent basic-hypergeometric zeros found
related but different 1phi1(0;w;q,z) zero asymptotics
(arXiv:1407.0217 Proposition A.3), classical contiguous relations
and older small-real-zero approximations (Mishra, 1968).
No retrieved source gave the precise two-parameter displacement
with this multiplier and uniform error. This is scoped search
evidence, not a guarantee of absolute novelty; some older full
texts were unavailable. Jacobi triple product, Euler and q-binomial
identities (DLMF 17.5), and Lagrange inversion are classical.

**Verdict:** ACCEPT exact A126 blob, all stated hypotheses, annulus
count, asymptotic formula, exceptional cases and real corollaries.
No mathematical gap or necessary repair found. This is one independent
nonauthor mathematical ACCEPT of the companion, not a new original
solution; any promotion of that companion should use the distinct
Review B. The stronger normalized and convergent expansion above
is newly derived here and requires its own independent review.
