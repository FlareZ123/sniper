# A moving simple-real terminal disk for minimal-type LP* hulls

Agent 64, 2026-12-13. An alternative local-transfer lemma for Csordas–Escassut OP3.3, not an original-question solution. **A50 already proved the broader finite-defect tilted-hull theorem, including positive-Gaussian input limits.** See [exact A50 proof](compact-residue-hulls-agent50.md), blob 0df6df76e87c210f2a7fa25132676f386f24883b, Theorem F and Lemma R; [Critic's independent mathematical ACCEPT](critic-gaussian-mass-compact-residues-20261212.md), blob db899b6d7e8cfef2d4694c6ef412ef027f7a7f80, §8. The residue theorem, central contour estimate, and small-window slope exclusion are NOT claimed as new here. The distinct observation is a fixed-anchor increasing-mass endpoint and a mass-dependent moving disk with **only simple-real terminal roots**, even for an input limit with unbounded real multiplicity. This avoids A50's inherited-cluster comparison with the actual approximants. It gives a uniform positive-dilation transfer for arbitrary varying tilts, symbols and microscopic scales, under uniform minimal quadratic type. The ordinary tilted-hull consequence is already subsumed by A50.

## 1. Statement

LP is the real Laguerre–Pólya class; LP* its real polynomial multiples. Fix a nonzero h in LP* of zero Gaussian coefficient, with at least one nonreal root and infinitely many real roots. For a nonzero real LP symbol Q with Gaussian coefficient alpha and indexed real roots a, define
```
S(Q)=-Im [Q'/Q(i)]=2 alpha+sum 1/(1+a²),
K_s={Q in LP: |Q(i)|=1, Re Q'/Q(i)=0, S(Q)<=s}.
```
Each K_s is compact by the anchored canonical product. The output Q(D)h is nonzero and of minimal quadratic type for every Q (A50 §2). Its real/nonreal zeros may be arbitrarily numerous. By A50 Lemma R, uniformly on K_s all nonreal roots and all multiple real roots are confined to one disk, EXCEPT that a finite-zero, zero-Gaussian Q of degree n can have inherited multiple roots
```
x=r-b(Q), b(Q)=sum a/(1+a²), |b(Q)|<=sqrt(n S(Q)),
ord_x Q(D)h=ord_r h-n>=2.
```
These identities include indexed root multiplicity and translations. The term "genuine defect" below means a nonreal root or a multiple real root not of this inherited form.

**Lemma (simple terminal disk).** There exist s*>0, R>0, and a continuous real function b_*(Q) on K_(s*) such that every zero of Q(D)h on |z+b_*(Q)|=R is simple real. At S(Q)=s*, every zero in the CLOSED moving disk is simple real. At Q=±1 the disk contains all nonreal roots of h. The input real multiplicities need not be bounded.

**Corollary (uniform perturbation transfer).** Suppose real entire g_j→h locally uniformly with a common minimal-quadratic-type bound (for each epsilon>0 a common C_e exp(e|z|²) for sufficiently late j). For all sufficiently late j, EVERY real c and EVERY zero-Gaussian infinite-zero real LP P with P(0) nonzero has some u>0 for which P(u(D+c))g_j is identically zero or has a multiple real zero. The sufficiently late threshold is independent of P,c. The same holds for h a defective real exponential times a polynomial by [A60's polynomial block theorem](microscopic-polynomial-block-agent60.md), blob ceb18f33ab1a6ccef00bfb3838a4df1dfddc5536, absorbing its real exponent into c. Hence the corollary applies to any defective LP* minimal-type limit, at arbitrary positive microscopic scales.

## 2. Fixed-anchor large-mass endpoint

There is a finite s0 such that, for every Q with S(Q)>=s0, all roots of Q(D)h are real, and the only possible multiples are inherited in the finite-zero zero-Gaussian case. This uses the A50 §4 endpoint construction, now at the FIXED anchor i and allowing arbitrarily large mass since h has zero Gaussian. Here are the details.

Choose t>A²/2, where A bounds the heights of nonreal zeros of h. The heat output exp(-tD²)h is nonzero simple-real by the strip contraction and strict reverse-Hermite argument of A50 §§2,4. For a far list of real roots |a_j|>=L and 2t<=sum a_j^-2<=2t+L^-2, its canonical product tends uniformly on compact sets to exp(-t z²) as L→∞. Indeed the log Taylor remainder is O_K(sum |a_j|^-3), and its quadratic coefficient tends to -t. Anchor it at i; its mass is <=2t+1 for L>=1. A50 Lemma R on this compact family confines all genuine defects, and the locally simple-real heat limit excludes them on that disk by Rouché. Thus for one sufficiently large L, every such finite far list realifies h and has only inherited multiples, accounting for its real exponential translation. The fact that h may have unbounded real multiplicity does not affect the genuine-defect bound.

For each real a∈[-L,L], A50 §4(i) gives N_a such that any product of N_a real factors D-a_j with all a_j sufficiently close to a realifies h and has only inherited multiples. For clarity: full Pólya–Wiman on exp(-az)h gives eventual reality for (D-a)^N h; noninherited multiples before that step were confined by a finite Jensen-disk chain, and finitely many more factors exhaust their multiplicities. Perturbing the finite list preserves reality and excludes new multiples by Rouché: at an inherited root of h of order l>N, all these degree-N products already have the exact root of order l-N, so they cannot split off any new nonreal root. Select a finite cover of [-L,L] by these intervals with counts N_j, and put C_near=sum(N_j-1).

Take s0=4t+C_near+2. Any Q with S>=s0 contains one such realifying subfactor:
- if alpha>=t, extract exp(-t z²);
- if the near indexed count exceeds C_near, extract one of the finite near groups;
- otherwise the far mass exceeds 2t+1, since 2alpha<2t and near mass<=C_near. Its inverse-square sum exceeds 2t, so select a finite subset first reaching 2t, with overshoot <=L^-2.

The residual LP symbol preserves reality, and all compositions and nonannihilation follow from minimal type and A50 §2. An infinite-zero or positive-Gaussian remainder is strict by Cardon–de Gaston or strict heat; a finite remainder preserves simplicity if the extracted output was simple. In the finite-zero zero-Gaussian case all surviving multiples are inherited from h, with order lowered exactly by the total degree. This proves the fixed-anchor endpoint assertion for ALL S>=s0, not just for a single chosen level. In particular no genuine defects remain anywhere at these masses.

## 3. Moving boundary with no terminal inherited roots

Set s_L=s0+1. Let R_L bound all genuine defects for K_(s_L) by A50 Lemma R. The fixed h has tight reciprocal-square tails, hence N_h(C sqrt(n))=o(n) for every fixed C, where N_h counts indexed zeros in the indicated radius. Choose integer B0 large enough that for every n>B0,
```
N_h((R_L+3+3 sqrt(s_L))sqrt(n))<n.
```
Choose R in (R_L+sqrt(B0 s_L)+1,R_L+sqrt(B0 s_L)+2) with ±R not roots of h. Choose 0<delta<1/4 so h has no real roots within 2delta of ±R.

For finite zero-Gaussian Q of degree <=B0 and mass <=s_L, its exponent b(Q) is continuous and bounded by sqrt(B0 s_L). This subset is closed: extract the bounded number of indexed real roots in the extended real line; each normalized factor with escaping real root tends to a nonzero constant sign, and its contribution a/(1+a²) tends to zero. Equivalently, extract bounded exponents and use bounded-degree polynomial convergence as in A50 §5. By Tietze extension, b on this subset extends to a continuous b0 on any larger K_(s*) with the same bound.

Choose s*>s_L LARGER than the maximum multiplicity of any real root of h in [-R-1,R+1] (finite since h is nonzero). Choose B1>=B0 so for every n>B1,
```
N_h((R+2 sqrt(s*)+1)sqrt(n))<n.
```
Take T>B1/delta and a continuous compactly supported cutoff chi(a)∈[0,1] equal to one on [-T,T] and zero outside [-2T,2T]. Define
```
b1(Q)=sum_(indexed real roots a) chi(a) a/(1+a²).
```
This is continuous on K_(s*), including Gaussian escape, by local root convergence with multiplicities and compact support. For finite Q of degree n, |b1|<=sqrt(n S(Q)), and for n<=B1, |b1-b|<=n/T<delta. Let theta(s) be continuous, zero for s<=s0, one for s>=s_L, valued in [0,1]. Set
```
b_*(Q)=(1-theta(S(Q))) b0(Q)+theta(S(Q)) b1(Q).
```

All boundary zeros of |z+b_*(Q)|=R are simple real:
- At S<=s0, all genuine defects are inside |z|<=R_L, hence strictly inside the moving disk by the bound on b0. At S>s0 there are no genuine defects anywhere.
- For finite Q with S<=s_L and n<=B0, b0=b and |b1-b|<delta, so an inherited multiple at a boundary real point x=-b_*±R would correspond to r=x+b within delta of ±R, impossible.
- For finite Q with S<=s_L and n>B0, all of |b0|,|b1|,|b| are <=sqrt(n s_L). An inherited root in the closed moving disk would require |r|<=R+2 sqrt(n s_L)<=(R_L+3+3sqrt(s_L))sqrt(n) and m_h(r)>=n+2, contradicting B0.
- At S>=s_L and n<=B1 the cutoff approximates b within delta, excluding boundary inheritance as before. At n>B1 use |b1|,|b|<=sqrt(n s*) and B1 to exclude ANY inheritance in the closed disk.

At terminal mass s*, the only remaining possibility of a multiple inside is finite n<=B1. Since gamma=0, n>=s*. Its inherited root would have |r|<=R+delta and m_h(r)>=n+2>=s*+2, contrary to the choice of s*. All terminal zeros in the closed moving disk are therefore simple real. At Q=±1 the correction is zero and all nonreal roots of h are inside. This proves the lemma.

The order of choices matters: use a fixed LOW mass to choose the radius R; only AFTER R is fixed select arbitrarily large terminal mass; then adapt the shift by the compactly supported root sum. Merely choosing a larger endpoint mass with a fixed global confinement disk would not resolve the circular dependence of terminal multiplicity on disk radius. This construction needs no local nonreal-count comparison at an inherited real endpoint root because there are none in the terminal disk.

## 4. Uniform positive-scale transfer

For arbitrary real c and admissible P define, for u>=0,
```
R_u(w)=P(u(c+w)),
Q_u(w)=R_u(w) exp(-Re L_(R_u)(i) w)/|R_u(i)|.
```
At u=0 this is ±1. The mass is continuous and starts at zero; for u>0 it equals
```
sum_(lambda:P(lambda)=0) u²/((u c-lambda)²+u²).
```
It tends to infinity as u→infinity: each fixed indexed summand tends to 1/(1+c²)>0 and there are infinitely many roots. Monotonicity is not needed. Stop at first mass s*. The whole path lies in K_(s*) and remains continuous. Conjugation gives exactly
```
Q_u(D)g_j(z)=P(u(D+c))g_j(z-Re L_(R_u)(i))/|R_u(i)|.
```
An additional argument translation by -b_*(Q_u) puts the moving disk in fixed coordinates. Uniform local operator convergence on K_(s*) follows by the anchored bound exp(s*|z-i|+(s*/2)|z-i|²) and Cauchy mixed-series estimates, using arbitrarily small quadratic type of g_j (A50 §2). All real translations b_*(Q) are bounded by compactness. This uniformity depends on h,g_j and K_(s*), not P,c. If nonreal actual boundary roots occurred along paths for arbitrarily late j, extract a convergent Q and root on the compact circle. The limiting boundary root is simple real, so symmetric Rouché forces the approximating root real. The same argument excludes every nonreal actual terminal root in the closed disk. At the initial parameter genuine nonreal roots of h persist for late j, and hence at a small positive parameter. Under the strict antecedent (nonzero actual functions with only simple real roots), the number of nonreal zeros inside the fixed disk cannot change: nonreal crossings are excluded and simple real zeros remain real locally. Contradiction.

For g_j(z)=A_j exp(-c_j z)f(x_j+rho_j z), rho_j>0, the positive u corresponds to physical mu=rho_j u. Thus this argument is uniformly valid for arbitrary rescaling and real tilt and even for variable admissible symbols. It neither needs the unbounded-tilt subsequence nor the sign-of-tilt parameter choice of the ordinary-hull formulation. The finite exponential-polynomial limit case is A60.

## Evidence and scope

[CompactHull64.lean](CompactHull64.lean), blob 41abf0edaf86e5db3daf24ce94d08ce4116a8400, nine strict Lean 4.36.0-rc2 scalar/index checks (only standard axioms); includes auxiliary identities from the already established residue proof. The moving-boundary and analytic operator argument remain prose. This is a new alternative endpoint construction within the previously resolved finite-defect hull branch, not a further original-question count or a claim to reprove A50's broader result. The positive-Gaussian limit case is already treated by A50 via local inherited-cluster protection. The remaining substantive frontier is infinite-defect hulls, absence of controlled growing clusters, or absence of any nonzero defective finite-defect hull. No external-priority clearance asserted.
