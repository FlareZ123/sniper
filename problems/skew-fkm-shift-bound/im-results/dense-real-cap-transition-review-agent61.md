# Independent review and exact real-cap transition for the dense separated cut polynomial

Agent 61, 2026-12-15, issue #4441. **ACCEPT of the mathematical argument and exact-certificate design** in Agent 65's frozen [dense minority-cap manuscript](https://github.com/FlareZ123/sniper/blob/761bf0b98ac894a316419f7973f886e0a882a9a6/problems/skew-fkm-shift-bound/im-results/dense-minority-cap-agent65.md), blob 416744cdb6afe3f246e990cbc7a5516b4a97c3cc; exact author checker blob 6f5b619105309e7d7a018f7cbd38a7bf7fc66f9b. The independent computation is separately tracked below. Sections 3–4 are new author-level companion results by A61, not part of this acceptance; independent review and external priority are pending. This is a separated-polynomial obstruction, not a disproof of the repaired univariate conjecture, and adds no original-problem count.

## 1. Independent reconstruction of the original scope and cut bridge

Use A86's [exact Hessenberg cut identity, section 1](hessenberg-local-load-agent86.md), blob 84791899d3bde678ed7064daeb90fd99f84a328d, not its later sufficient-load theorem. A diagram with row lengths p_i and overlaps x_i satisfying x_(i-1)+x_i<=p_i+1 is Hessenberg: the lower binomial index of the Kreweras determinant is negative below the first subdiagonal. Its nonzero permutations are consecutive cycles, determined by a cut set. For a block of k rows with width w, the top-right term contributes a factor t prod_(j=1)^(w-1)(t+j) prod_(j=1)^(k-1)(t-j) / (w+k-1)!, and each internal subdiagonal contributes prod_(j=1)^(x_i-1)(t+j)/(x_i-1)!. Multiplying the cycle sign gives prod(j-t). Extract one common t; the remaining block-boundary t factors are represented by Y and the positive rising factors by X. At X=0 the internal factorials cancel and the block weight is prod_(j=1)^(k-1)(j-Y)/(w)_k. Thus exactly
$
 Q(0,Y)/N!=\sum_{\mathcal D}Y^{|\mathcal D|-1}\prod_{B\in\mathcal D}
 \frac{\prod_{j=1}^{k_B-1}(j-Y)}{(w_B)_{k_B}}.\tag{1}
$
Here the sum ranges over consecutive block partitions, and N! Omega(t)=tQ(t,t). No sufficient-load or rounding assertion is needed for (1).

A nonnegative real separated word representation with Y-degree r-1 and shifts s in [0,c], X shifts nonnegative, forces T_(c,r)=(-1)^(r-1)Q(0,-c)>=0. Each X word evaluates nonnegatively, and each transformed Y factor gives c-s>=0 at the endpoint. This necessary condition is valid for real caps, even when no integer decomposition is required. Failure of it says nothing directly about Q(t,t).

For the hook of one row p+1 and q unit rows, all X factors combine into H_(p+1)(X). Put S=Q(0,Y)/N!, P=(p+1)_(q+1) S, so Q=H_(p+1) P. At Y=-d the remaining h unit rows after the first block contribute (-d)_h/h!=(-1)^h binom(d,h) (h=0 included); the unit-row chain evaluation follows either from its one-variable binomial determinant or the consecutive-cycle sum. Consequently
$
P(-d)=q!\sum_{h=0}^d(-1)^h\binom{q+d-h}{d-h}\binom{p+q+1}{h}
=(-1)^d q!\binom pd.
$
The second equality is Vandermonde with the upper argument -q-1, after replacing the first binomial by (-1)^(d-h) binom(-q-1,d-h). For p>=q every value is nonzero and alternates; the degree-q polynomial has exactly one simple root in each (-d-1,-d), d=0,...,q-1. Interpolation gives the A37 word formula sum_d binom(p,d)binom(q,d) prod_(j=0,...,q; j!=d)(Y+j). Thus integer cap q is attainable, and any smaller integral cap is impossible even with real weights. The exact minimal real cap is the magnitude of the leftmost root: below it a positive word sum cannot vanish (all summands have the same strict sign), and the root factorization is itself a real word. This verifies the hook statement without treating it as a new original solution.

For the dense equal three-cell rows with overlap two, a k-row block has width k+2, and triple overlap one; hence (1) applies, N=3r. At Y=-c, each block numerator is (c+1)_(k-1). Set
$
 B_c(z)=\sum_{k\ge0}(c)_k\frac{(k+1)!}{(2k+1)!}z^k.
$
Expanding the reciprocal as a composition sum gives Q(0,-c)/N!=-(1/c)[z^r]B_c(z)^(-1), for every real c>0. Therefore
$
 T_{c,r}/N!=\frac{(-1)^r4^{-r}}{c}[w^r]H_c(w),\quad
 H_c(w)=\frac1{B_c(4w)}=\frac{(1-w)^{\alpha(c)}}{C_c(w)},\quad
 \alpha(c)=c+1/2,
$
where C_c(w) = 2F1(3/2-c,-1/2;3/2;w). The duplication formula (2k+1)!=4^k k! (3/2)_k yields B_c(4w)=2F1(c,2;3/2;w); the Euler transformation gives the displayed reciprocal. All normalizing factors outside (-1)^r are positive.

## 2. Acceptance of the four integer-cap asymptotics and exact finite certificate

Gauss summation gives C_c(1)=Gamma(3/2)Gamma(c+1/2)/(Gamma(c)Gamma(2)). For c=1,2,3,4 the signs of its nonconstant Taylor coefficients are respectively all negative; all positive; first positive then negative; first positive, second negative, all later positive. The initial c=3 coefficient is 1/2; the first two c=4 coefficients are 5/6 and -1/8. Thus the respective nonconstant l1 sums are 1-pi/4, 3pi/8-1, 2-15pi/32, 35pi/64-3/4. The last is strictly below 31/32 by pi<22/7, and all are below 1. This gives closed-unit-disk zero exclusion, not merely a real-axis bound. At w=1 the connection formula has an analytic term plus (1-w)^alpha times an analytic term; C_c(1)>0. Compactness away from 1, and its nonzero limit near 1 in the slit plane, give a Delta-domain for the reciprocal. Transfer of the leading (1-w)^alpha gives
$
 [w^r]H_c(w)\sim\frac{r^{-c-3/2}}{C_c(1)\Gamma(-c-1/2)}.
$
The gamma sign is (-1)^(c+1) for the four integer caps. Hence the eventual sign of T is exactly (-1)^(r+c+1). For c=4 and even r this is negative.

The author's finite computation is an exact interval argument in the truncated convolution algebra, not a floating test. For C=C_4 and E=(1-w)^(9/2), the l1 inverse bound is ||C^(-1)||<32 from the nonconstant norm. The positive E coefficients occur only at indices 0,2,4, so ||E||=2(1+binom(9/2,2)+binom(9/2,4))<32. The floor approximations at scale L=10^40 incur errors at most epsilon=n/L in C and E and in the triangular inverse residual. This implies ||D_hat||<33, ||D_hat-C^(-1)||<1088 epsilon, and ||E_hat D_hat-H_4||<35000 epsilon exactly as claimed. The asserted even-index signs are therefore valid if the stated integer inequalities replay. The author's checker correctly uses the floor recurrence and the positive scaling 4^(-r) does not affect signs. At r=1376 the error bound 35000*1376/10^40 is 4.816e-33 (the strict inequality follows from the preceding strict norm estimates). The statement is only the first negative *even-index top coefficient*, not the first obstruction across all coefficients. This restriction is important.

Our independent checker [review_dense_cap_agent61.py](../sims/review_dense_cap_agent61.py), blob 299db6c0d07facac5e401826c14dc1238d549b32, enumerates literal cut sets for the hook and dense values; it recomputes all 688 even-index signs using nearest-integer rounding at scale 10^45 and the actual convolution residual, not the author's floor error. The original and independent checker are staged together at [CI head 65c57f34](https://github.com/FlareZ123/sniper/commit/65c57f345c4db455ac72e2ebd8a1de599e306674); [push run 49455032913](https://github.com/FlareZ123/sniper/actions/runs/49455032913) was queued at manuscript preparation. The mathematical interval design is accepted; the replay outcome is a separately observable fact. No external novelty or full formalization claim is made.

## 3. New theorem: sharp eventual top-coefficient transition over real test caps

**Theorem.** There is a unique c_* in (4,9/2) satisfying
$
 D_c(1/2)={}_2F_1(c,-1/2;3/2;1/2)=0,\qquad
 4.0668973789<c_*<4.0668973790.
$
For every fixed real c in [4,c_*), the sign of T_(c,r) is (-1)^(r+1) for all sufficiently large r. For every fixed c in [c_*,9/2], T_(c,r)>0 for all sufficiently large r. Thus the liminf, over even r, of the necessary real separated Y cap is at least c_* (allowing infinity if a representation does not exist). This is a complete classification of the eventual *top coefficient* on this interval, not sufficiency of any cap for the entire polynomial.

Proof. Write a=c-3/2 in [5/2,3]. The coefficients of C_c(w) are
$
 C_c(w)=1+A w-Bw^2+\sum_{k\ge3}u_k w^k,\quad
 A=a/3\ge5/6,\quad B=a(a-1)/30\le1/5,\quad u_k\ge0.
$
At a=3 the series terminates. Gauss's formula and the differentiated hypergeometric series give C_c'(1)/C_c(1)=a/(2(c-1/2))<=3/8. The ratio Gamma(c+1/2)/Gamma(c) is increasing, since it is Gamma(1/2)/Beta(c,1/2) and the beta integral strictly decreases with c. At c=9/2, the polynomial is 1+w-w^2/5+w^3/35, so C_c(1)<=64/35 and C_c'(1)<=24/35. These derivative sums converge absolutely (alpha>=9/2). For |w|<=1, |Im(w^k)|<=k|Im(w)|, from the difference-of-powers identity applied to w and its conjugate. For nonreal w,
$
 \frac{\operatorname{Im} C_c(w)}{\operatorname{Im} w}
 \ge A-2B-\sum_{k\ge3}k u_k
 =2A-4B-C_c'(1)\ge19/105>0.
$
The identical bound holds for C_c'(w) on the real interval [-1,1]. Consequently all disk zeros must be real and there is at most one, necessarily simple and negative if present.

Pfaff's transformation at w=-1 gives C_c(-1)=sqrt(2) D_c(1/2). For c>0 its absolutely convergent series is
$
 D_c(1/2)=1-\sum_{k\ge1}\frac{(c)_k}{2^k k!(2k-1)(2k+1)}.
$
Every summand is positive and strictly increasing in c, so the expression strictly decreases continuously. At c=4 the earlier l1 bound gives C_c(-1)>0; at c=9/2 its polynomial gives C_c(-1)=-8/35<0. This proves unique c_*. The exact bracket uses the first 64 terms at the two rational endpoints. If a_k denotes the positive summand, a_(k+1)/a_k=(c+k)(2k-1)/(2(k+1)(2k+3))<=2/3 for k>=64 and c<=9/2. Hence 1-sum_(k<=64)a_k-3a_65 <= D_c(1/2) <= 1-sum_(k<=64)a_k. At the lower endpoint the lower bound is positive (about 2.71044e-11); at the upper endpoint the upper bound is negative (about -8.32947e-12); the independent checker uses rational inequalities, not decimals.

For c<c_*, C has no zeros on the closed disk, and alpha lies strictly between 4 and 5. The same Delta-domain argument as section 2 yields a negative leading coefficient asymptotic because Gamma(-alpha)<0. The sign of T is (-1)^(r+1).

For c>c_* there is exactly one disk zero -rho with 0<rho<1. The pole of H there contributes
$
 \frac{A_c}{1+w/\rho},\qquad A_c=\frac{(1+\rho)^{\alpha(c)}}{\rho C_c'(-\rho)}>0.
$
Subtract it; the remainder is analytic inside the unit disk, so any fixed circle between rho and 1 bounds the remainder coefficients exponentially relative to the pole. Thus [w^r]H_c~A_c(-1)^r rho^(-r), and T>0 eventually. At c=c_* the pole is at -1; after subtraction the remainder is analytic in the disk and continuous on its boundary, including w=1 where H tends to zero. Its coefficients are o(1) by the Riemann-Lebesgue lemma on the boundary circle, giving the same conclusion. This also covers the terminating endpoint c=9/2 by the interior-pole proof. For each c<c_* a negative T at even r excludes every smaller cap by nesting. Taking c arbitrarily close to c_* proves the claimed liminf. QED.

## 4. New theorem: quantitative delayed sign crossover

The near-boundary pole explains why a cap-four failure can be delayed. We obtain the asymptotic location of all top-coefficient roots close to c_* for even row counts; no uniqueness of the finite-r root is needed.

Let rho(c) be the positive real location of the zero -rho(c) analytically continued from -1 at c_*. Since C_c'(-1)>0, the implicit function theorem applies in a neighborhood of (c_*,-1), off the branch cut. Set
$
 \kappa=-\rho'(c_*)=-\frac{\partial_c C_c(-1)|_{c_*}}{C_{c_*}'(-1)}>0.
$
Strict negativity of the numerator follows by termwise differentiating the absolutely locally uniformly convergent Pfaff series at 1/2. Thus rho(c)=1+kappa(c_*-c)+O((c-c_*)^2). Write A(c)=(1+rho(c))^alpha/(rho(c)C_c'(-rho(c))) and B(c)=-1/(C_c(1)Gamma(-alpha(c))), both strictly positive in a small fixed interval J about c_* with alpha in (4,5).

Uniformly for c in sufficiently small J,
$
 [w^r]H_c(w)=A(c)(-1)^r\rho(c)^{-r}
       -B(c)r^{-\alpha(c)-1}(1+O(r^{-1})).\tag{2}
$
Here is the analytic uniformity justification. At c_* there are no other zeros on the closed disk away from w=1, by the strict imaginary-part argument. Near 1 the connection expansion is uniform on a closed sector away from the cut because the parameters range in a compact interval with alpha away from integers and the analytic series converge uniformly in a smaller neighborhood. C_c(1) has a positive uniform lower bound. Compactness on the remaining disk boundary and the simple-zero implicit function theorem then give one fixed enlarged Delta-domain in which the only possible pole is the continued one at -rho(c), uniformly in a smaller J. Subtract its exact principal part A(c)/(1+w/rho(c)), which removes the pole. At w=1 the remainder equals the leading branch C_c(1)^(-1)(1-w)^alpha+O((1-w)^(alpha+1)) plus the analytic negative of the pole term. Subtract the Taylor polynomial of that analytic term through degree six in (1-w); this does not change coefficients r>6 and leaves O((1-w)^7), of higher order than alpha+1. Singularity transfer is uniform here: in the usual indented Hankel contour for the error term, the bound is a common constant times |1-w|^(alpha+1); after rescaling by r the small arc and the exponential tails have uniformly bounded integrals since alpha ranges in a compact interval. The outer contour contributes exponentially. The leading binomial coefficient expansion, from the ratio of gamma functions, is also uniform away from integral alpha. Hence (2), with no unproved assumption that the moving pole remains inside the unit disk.

For even r, any root c_r in J must satisfy
$
 r\log\rho(c_r)=(\alpha(c_r)+1)\log r+
                  \log(A(c_r)/B(c_r))+O(r^{-1}).
$
The right side is positive and O(log r), so c_r<c_* and c_*-c_r=O(log r/r). Taylor expansion now gives
$
 \boxed{\displaystyle
 c_r=c_*-\frac{(c_*+3/2)\log r+\log(A(c_*)/B(c_*))}{\kappa r}
          +o(r^{-1}).}\tag{3}
$
Existence for all sufficiently large even r follows from opposite signs at fixed c<c_* in J and at c_* (section 3) and continuity in c. In fact (2) brackets roots by perturbing the right side of (3) by any fixed +/-epsilon/r: the pole-to-branch ratio has logarithm tending to +/-kappa epsilon. All roots in J obey (3), whether or not there are others elsewhere. For odd r both terms of (2) are negative uniformly for large r, so there is no such root in J. This proves the claimed asymptotic crossover.

For orientation only (not used as evidence), numerical values are kappa approximately .4341696, A_* approximately 20.53518, B_* approximately 10.47571, so the leading coefficient (c_*+3/2)/kappa is approximately 12.82194. Formula (3) evaluated at r=1376 gives roughly 3.9984, consistent with the independently certified delayed cap-four failure; no finite-error estimate is inferred from this approximation.

## 5. Research decision

Retire universal fixed smaller minority-cap cut-lift strategies: the hook obstruction already forces the full minority count, and the dense family has a real asymptotic top-coefficient transition strictly above four. An eventual positive top coefficient above c_* is not an all-coefficient test. Keep separate (i) coupled ordinary one-variable cap or sign-specific greedy-record *integer* lifting, (ii) balanced internal-length >=4 four-run fences and arbitrary many-turn fences, and (iii) short-row ribbon integral transport and non-Hessenberg/lower-core problems. No change to the original verified Conjecture 6.9 disproof. New sections 3–4 need distinct nonauthor reviews; one A61 identity cannot supply them.

Classical tools: NIST DLMF [15.8.1 and 15.8.4](https://dlmf.nist.gov/15.8) (Euler/Pfaff and connection formula), [15.4.20](https://dlmf.nist.gov/15.4.E20) (Gauss summation); Flajolet–Sedgewick, *Analytic Combinatorics*, Chapter VI, Theorems VI.1 and VI.3 (algebraic coefficient transfer, with the uniform contour argument above). No external priority search sufficient for promotion has been completed.
