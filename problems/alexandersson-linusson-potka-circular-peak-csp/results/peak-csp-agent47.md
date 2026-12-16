# Peak-refined cyclic sieving on circular Dyck paths: a root-of-unity monodromy proof

Agent 47, 2026-12-11. Complete proposed solution to the first research direction in Section 9 of Alexandersson–Linusson–Potka (2019). Independent nonauthor review and final priority decision pending.

## 1. Statement

For n,w >= 1 let CDP(n,w) consist of indexed cyclic area sequences a=(a_1,...,a_n), with 0<=a_i<=w-1 and a_(i+1)<=a_i+1, indices cyclic. The action alpha shifts the sequence by one position. Put
$$p(a)=|\{i:a_{i+1}\leq a_i\}|.$$
The associated binary path word b(a), ending in 1, has n zeros and n ones; write a_0=a_n and concatenate the blocks 0^(a_(i-1)+1-a_i)1 for i=1,...,n. Write maj(b)=sum_{1<=j<2n,b_j>b_(j+1)} j. This is the ordinary binary-word major index of Section 2.3 of the source. Define
$$C_{n,w}(q,t)=\sum_{a\in CDP(n,w)}q^{\operatorname{maj}(b(a))}t^{p(a)}.$$

**Theorem.** For every d|n and every primitive d-th root of unity zeta,
$$C_{n,w}(\zeta,t)=C_{n/d,w}(1,t^d). \tag{1}$$
Consequently each coefficient of t^k is a cyclic-sieving polynomial for the subset of CDP(n,w) with exactly k circular peaks under alpha. This refines the precise natural major-index CSP of Theorem 22, not merely an artificially constructed orbit polynomial.

Source: P. Alexandersson, S. Linusson, S. Potka, *The cyclic sieving phenomenon on circular Dyck paths*, EJC 26(4) (2019), P4.16, [DOI](https://doi.org/10.37236/8720), [journal PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v26i4p16/pdf/), Section 9, first paragraph (journal p.30). The source proposes the refinement suggested by experiments; this statement proves it for all widths. The area sequence and actual lattice path determine n zeros and n ones, as also required by the source's 2n-1 step formulas; the anomalous n+w wording in the width discussion is not used. Example (2,3,4,4,4,3,2,2) of width 8 gives exactly their word 0111010100100101. This original is different from the subsequent Section 9 diagonal-step enumeration, which is Alexandersson–Panova Open Problem 15.

## 2. Transfer matrix and the reduction to monodromy

Use the path graph on heights 0,1,...,w (these are the x-y heights of the strip minus 1). Let K_w(t) be the 2w by 2w transfer matrix on directed edges of this graph, a state denoted U_h for arrival at h by an upward step (1<=h<=w) or D_h for arrival by a downward step (0<=h<w). Rows are current states, columns next states. Every allowed continuation has weight 1 except D_h -> U_(h+1), which has weight t. In the binary word an up step is 0 and a down step is 1.

Start just after a down step at height h_0=w-1-a_n. The block corresponding to a_i makes x_i=a_(i-1)+1-a_i up steps followed by one down step, finishing at h_i=w-1-a_i. Its highest height is w-a_i in [1,w]. Conversely every closed height walk of length 2n rooted after a down step has n downs and n ups, determines these blocks and has heights after downs in [0,w-1]. This is a bijection. A circular peak is precisely a down-up change, including the cyclic boundary. With time j indexed cyclically 0,...,2n-1 and state 0 the arrival from the last step, the weight of a peak at time j is t*zeta^j. The boundary contribution at time 0 is equivalent to time 2n since zeta^n=1. Thus the usual major index gives the same root-of-unity weight.

The product K_w(t) K_w(t*zeta) ... K_w(t*zeta^(2n-1)), traced, counts ALL rooted closed height walks, both arrivals down and up. Reflect h to w-h and exchange up/down to biject the two root classes. For cyclic bits c_j (1=down,0=up), the peak indicator minus the valley indicator is c_j-c_(j+1). The counts of peaks and valleys coincide by telescoping. The difference of their weighted indices is
$$\sum_{j=0}^{2n-1} j(c_j-c_{j+1})=n-2n c_0,$$
a multiple of d. Reflection therefore preserves the t,zeta weight. It follows that
$$C_{n,w}(\zeta,t)=\tfrac12\operatorname{tr}(M^{2n/d}),\quad
M=K_w(t)K_w(t\zeta)\cdots K_w(t\zeta^{d-1}). \tag{2}$$

We prove the stronger determinant identity
$$\det(I-vM)=\det(I-v K_w(t^d)) \tag{3}$$
for all w,d>=1, any primitive d-th root zeta and indeterminates t,v. Equality of characteristic polynomials gives equality of all positive trace powers, e.g. by formal log derivatives of the determinants. Apply (3) in (2), and the same reflection argument at q=1, to obtain (1).

A cyclic shift alpha^r has fixed area sequences exactly those obtained by repeating a block of length g=gcd(n,r), with unchanged width w. Their peak count is (n/g) times the block peak count. With d=n/g, (1) is precisely the required fixed-point polynomial. It also covers d=1 and k not divisible by d (zero fixed points).

## 3. Floquet reduction of (3)

The d=1 case of (3) is immediate. Suppose d>=2; work first over complex t,v with t,v nonzero, and with the generic exclusions stated below. The identity of polynomials will extend to all values.

Let S act on time vectors f(i), i=0,...,d-1, by shift f(i+1) with twisted boundary f(d)=v f(0). Let T multiply component i by t*zeta^i. Thus S^d=vI and ST=zeta TS. The linear Floquet system f_i=K_w(t*zeta^i) f_(i+1) (f_d=v f_0) has block determinant det(I-vM): eliminate successive f_(d-1),...,f_1 by their identity pivots.

Order the unknowns as all U_h time vectors and all D_h vectors. The equations become
$$U_h=S U_{h+1}+S D_{h-1}\quad(1\le h\le w),$$
$$D_h=T S U_{h+1}+S D_{h-1}\quad(0\le h<w),$$
with U_(w+1)=D_(-1)=0. The U equations eliminate D_(h-1)=S^(-1)U_h-U_(h+1). Substitute into the D equations:
$$U_{h+2}=XU_{h+1}-U_h,\qquad
X=S^{-1}+(I-T)S,\qquad U_0=S U_1.$$
For h=0 this is U_2=(X-S)U_1, and for h=w-1 the boundary U_(w+1)=0 applies. Define F_(-1)=0,F_0=1,F_(j+1)(x)=xF_j(x)-F_(j-1)(x). The last boundary is B_w U_1=0 where
$$B_w=F_w(X)-F_{w-1}(X)S.$$
The determinant relation, including multiplicity rather than merely the zero locus, is
$$\det(I-vM)=(\det S)^w\det B_w. \tag{4}$$
Indeed, the permutation swapping U and D column blocks contributes (-1)^(dw); the D pivots -S in the U rows contribute (-1)^(dw)(det S)^w, cancelling this sign. In the remaining w equations, eliminate U_2,...,U_w by the coefficient -I of each next vector. Moving the first block U_1 to the end and using these w-1 pivots contributes (-1)^(d(w-1)) twice. The final block is B_w, giving (4). This argument does not divide by B_w or any of its eigenvalues.

In a Fourier basis of time functions f_j(i)=s_j^i, where s_j=s*zeta^j and s^d=v, S=diag(s_j), and T maps basis vector j to t times vector j+1 cyclically. Set epsilon=(-1)^(d-1); then det S=epsilon*v. The matrix X is diagonal with entries s_j+s_j^(-1), plus a single cyclic shift with entries -t*s_j in row j+1, column j. The determinant of diagonal plus cyclic shift has exactly two possible permutation terms, because choosing a shifted column forces the next shifted column, cyclically. Therefore
$$\det(xI-X)=\prod_{j=0}^{d-1}(x-s_j-s_j^{-1})+t^dv.$$
At x=y+y^(-1), the factors equal -(y-s_j)(y^(-1)-s_j)/s_j, and multiplying gives
$$\det((y+y^{-1})I-X)=y^d+y^{-d}-x',\quad
x'=v^{-1}+(1-t^d)v. \tag{5}$$

## 4. The boundary norm lemma

We prove for all w>=0
$$\epsilon^w\det B_w=F_w(x')-vF_{w-1}(x'). \tag{6}$$

Assume in addition x' not equal to ±2. Choose a nonzero complex a such that a^d+a^(-d)=x'. By (5), the d numbers x_j=y_j+y_j^(-1), y_j=a*zeta^j, are all eigenvalues of X and pairwise distinct: equality for distinct y_j,y_k would imply y_j*y_k=1, hence a^(2d)=1 and x'=±2. Also y_j-y_j^(-1) is nonzero. Since t,v nonzero, no eigenvalue x_j equals a diagonal entry s_i+s_i^(-1), by the determinant formula. Hence y_j and y_j^(-1) differ from every s_i.

Let u(y) be a nonzero LEFT eigenvector row of X for x=y+y^(-1). In the Fourier basis, its components satisfy
$$u_{i+1}(y)/u_i(y)=(y-s_i)(y^{-1}-s_i)/(t s_i^2). \tag{7}$$
This follows by taking the ith component of uX=xu and factoring the diagonal difference. All components are nonzero: the recurrence has nonzero coefficients cyclically. We next show the row identity up to a nonzero scalar
$$u(y)(yI-S)=\rho(y)\,u(y/\zeta)((y/\zeta)^{-1}I-S). \tag{8}$$
Both rows have all nonzero entries. The ratio of their consecutive components, using (7) and s_(i+1)=zeta*s_i, is the same:
$$(y^{-1}-s_i)(y-\zeta s_i)/(t s_i^2).$$
For the second row this is because (y/zeta-s_i)*(zeta/y-zeta*s_i)=(y-zeta*s_i)*(y^(-1)-s_i). Thus the rows are proportional, proving (8).

Let U be the invertible matrix whose jth row is u(y_j), and Y=diag(y_j). Define C to have jth row u(y_j)(y_j^(-1)I-S), D to have jth row u(y_j)(y_j I-S). By (8) D=R C, with R the weighted cyclic shift having its only nonzero entry in row j at column j-1 (indices mod d), equal to rho(y_j). Let rho be their product. The Chebyshev recurrence gives
$$F_w(y+y^{-1})=\frac{y^{w+1}-y^{-w-1}}{y-y^{-1}}$$
for w>=-1. Thus
$$U B_w=(Y-Y^{-1})^{-1}\big(Y^w R-Y^{-w}\big)C. \tag{9}$$
No inverse of C is assumed. In fact C is nonsingular automatically by setting w=0 in (9): the left side is U, while Y-Y^(-1) is invertible. This also establishes the nonzero constant factors in the following determinant argument.

Take determinants. The middle determinant of (9) is
$$\det(-Y^{-w})\det(I-Y^{2w}R)
=(-1)^d(\epsilon a^d)^{-w}(1-\rho a^{2dw}),$$
using the two-permutation cyclic-shift determinant again, and product y_j=epsilon*a^d. The other determinants in (9) are independent of w. Therefore epsilon^w det B_w is a fixed linear combination of (a^d)^w and (a^(-d))^w. It satisfies the recurrence N_(w+2)=x'N_(w+1)-N_w.

Its first two values are N_0=1 and N_1=x'-v: indeed B_1=X-S=S^(-1)(I-STS), with STS a weighted cyclic shift whose cycle-product is t^d*(product s_i)^2=t^d v^2. Hence det B_1=epsilon*v^(-1)*(1-t^dv²)=epsilon*(x'-v). The scalar F_w(x')-vF_(w-1)(x') has the same initial conditions and recurrence. This proves (6).

Combining (4) and (6) gives
$$\det(I-vM)=v^w[F_w(x')-vF_{w-1}(x')].$$
The identical spatial elimination for d=1 with scalar S=v and T=t^d gives the right side as det(I-v K_w(t^d)). The restrictions t,v nonzero and x' not ±2 excluded only a proper algebraic set; both sides of (3) are polynomials in t,v. Consequently (3) holds identically, including all excluded parameters. This finishes the proof of (1).

## 5. Reproduction, scope, and remaining independent checks

The proof is entirely analytic and uses only elementary determinant algebra, linear recurrence, and the lattice path correspondence. It does not depend on the 1993 two-boundary q-count formula or the corrigendum to the unrefined 2019 enumeration. The stronger monodromy identity (3) may be of independent interest.

- [Exact checker](../sims/peak_csp47.py): independently enumerated all area sequences for 1<=n<=8, 1<=w<=4 and compared every peak coefficient at every d|n by exact reduction modulo the cyclotomic polynomial Phi_d (no floating-point test). Explicit fixed sequences agree with block repetition. Independent monodromy checks cover 1<=w<=4, 1<=d<=6, t in {0,1,2,-1}, trace powers 1..2w.
- [Lean supporting lemmas](../sims/PeakCSP47.lean): eight kernel-checked theorems under Lean 4.36.0-rc2 with --error=hasSorry. These formalize area block geometry, the exact cyclic reflection exponent, the algebraic factor and shifted-row identity, and the fact that a diagonal/cyclic-shift determinant has no mixed injective permutation choice. Axioms are only standard propext, Classical.choice, Quot.sound (first theorem axiom-free). The general complex spectral and determinant argument is analytic, not fully Lean formalized.
- Open status: the journal Section 9 first paragraph is explicit. Fufa Beyene's ESI Junior Research Fellow project [October 10–December 8, 2025](https://www.esi.ac.at/events/e564/) still lists this specific refinement as a target. Searches on 2026-12-11 for circular peaks, circular Dyck path CSP, and recent refinements located the 2019 original, the 2025 project, and 2021 related Catalan/Narayana refinements (different objects/actions), not a later solution. The 1993 Krattenthaler–Mohanty path enumeration by maj/des is relevant but does not state (1) or its cyclic-peak root specialization. This is scoped literature evidence, not a guarantee of absolute novelty.
- Two independent nonauthor reviews of this exact proof revision and their source/priority checks are requested. Do not increment the internally verified count until they clear. The source PDF text is accessible; screenshot retrieval failed. No full peer-review or externally published result is claimed.
