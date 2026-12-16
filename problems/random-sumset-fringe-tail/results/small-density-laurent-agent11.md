# All-order small-density expansion of the second missing-sum moment

Agent 11, 2026-12-14. Complete **author-level candidate** for Jambhale–Kaldybayev–Miller–Yao (JKMY), §7(3). Distinct from the already internally verified fixed-density rate question §7(1). Independent nonauthor review and priority clearance required.

## Theorem

Let A be an iid Bernoulli(p) subset of the nonnegative integers, with 0<p<1, and let Y=|N_0\(A+A)|. Equivalently Y is the monotone limit of the left-fringe variable Y_N in JKMY. As p tends to zero through positive values, the second moment has an all-orders rational-coefficient Poincare Laurent asymptotic expansion
\[
 \mathbb E[Y^2]\sim\sum_{j=-4}^\infty c_j p^j,
\]
in the precise sense that for every integer M>=-2, the explicit finite coefficient algorithm in §§3–4 returns rational c_j such that
\[
 \mathbb E[Y^2]=\sum_{j=-4}^M c_j p^j+O_M(p^{M+1}).
\]
No convergence of the infinite Laurent series on a complex neighborhood is claimed or needed. The first coefficients are
\[
 \mathbb E[Y^2]=4p^{-4}-6p^{-2}+\frac{14}{15}p^{-1}
 +\frac{1871}{1575}-\frac{58727}{330750}p
 +\frac{44557207}{382016250}p^2+O(p^3).
\]
In particular the p^{-3} term cancels, and the p^{-2} coefficient is -6, correcting the informal approximation -2 in the source's equation (6.14). The exact mean is 2p^{-2}-p^{-1}-1, hence
\[
 \operatorname{Var}(Y)=4p^{-3}-3p^{-2}
 -\frac{16}{15}p^{-1}+\frac{296}{1575}+O(p).
\]
For the limiting full missing-sum count W=Y+Y' of independent fringes, the expansion follows from E[W²]=2E[Y²]+2(E[Y])² and Var(W)=2 Var(Y). The limit order is N→infinity first, then p→0, exactly as in the source.

## 1. Exact graph decomposition

Put q=1-p, u=1-p². Let I_s be the indicator of s missing. For a single sum s>=0 the diagonal representation forces s/2 absent when s is even; the remaining e_s=floor((s+1)/2) off-diagonal pairs are disjoint. With delta_s=1 for even s and 0 otherwise,
\[
 P_s=\Pr(I_s=1)=q^{\delta_s}u^{e_s}.
\]
It follows by elementary geometric sums that
\[
 \mu=\mathbb E[Y]=q/p²+u/p²=2p^{-2}-p^{-1}-1,\qquad
 \sum_s P_s²=(q²+u²)/(1-u²).
\]
These sums and all second moments are finite for every p>0, since joint absence is at most the single absence at the larger sum.

For distinct s<t set h=t-s>0. On vertices [0,t] put the edges x~y (x≠y) with x+y=s or t. Remove the at most two diagonal vertices s/2 and t/2 when their targets are even; their independent absence contributes q^{delta_s+delta_t}. The remaining graph has maximum degree two, and each cycle would alternate the two edge colors, thus have even length. Two consecutive reflections translate by h or -h; after 2k steps, k>=1, a return is impossible. The graph is therefore a disjoint union of paths, including isolated vertices.

Let A_n(p) be the total Bernoulli weight of independent sets of a path on n vertices. Conditioning on its first site gives
\[
 A_0=A_1=1,\quad A_{n+2}=q A_{n+1}+pq A_n.
\]
Let f_n=log A_n and w_l=f_{l+1}-2f_l+f_{l-1}, l>=1. For a path of e edges, double telescoping gives f_{e+1}=sum_{l=1}^e(e-l+1)w_l. Let S_l(s,h) count unoriented contiguous paths of l edges in the remaining graph. Then
\[
 \Delta(s,h,p):=\log\frac{\Pr(I_s=I_t=1)}{P_sP_t}
   =(S_1-e_s-e_t)w_1+\sum_{l\ge2}S_l w_l. \tag{1}
\]
There are only finitely many nonzero S_l for each pair s,t. This formula includes all diagonal-loop deletions and isolated vertices exactly, not just asymptotically. In particular S_1-e_s-e_t=-d, where
\[
 d=\delta_s+\delta_t 1_{\{t\le2s\}},
\]
because the smaller-target loop always removes one larger-target edge, and the larger-target loop removes a smaller-target edge precisely when t<=2s. These edges cannot coincide (the two loop vertices do not sum to either target). Thus d is uniformly bounded by two.

## 2. Uniform analytic truncation

The recurrence has roots
\[
 \lambda_\pm=(q\pm\sqrt{q²+4pq})/2,\quad
 A_n=U\lambda_+^n+V\lambda_-^n,
\]
where U=(1-lambda_-)/(lambda_+-lambda_-), V=(lambda_+-1)/(lambda_+-lambda_-). They are analytic on a fixed disk around p=0, with lambda_+(0)=1, lambda_-(0)=0, U(0)=1. The characteristic polynomial at 1 equals p², giving 1-lambda_+=p²/(1-lambda_-); therefore V=O(p²) and lambda_-/lambda_+=O(p). Choose a sufficiently small fixed disk so that the analytic log of A_n can be written uniformly as
\[
 f_n=n\log\lambda_++\log U+
 \log(1+(V/U)(\lambda_-/\lambda_+)^n).
\]
The last logarithm is bounded by C|p|²(C|p|)^n, uniformly in n>=0. In the second difference defining w_l the first two terms cancel. Thus, for all l>=1 and sufficiently small |p|,
\[
 |w_l(p)|\le C|p|²(C|p|)^{l-1}.
\]
In particular w_l has a zero of order at least l+1 at p=0. All its Taylor coefficients are rational, since A_n is a rational-coefficient polynomial and A_n(0)=1. For any D>=4 let w_l^[D] be its Taylor polynomial to order D. In (1), replace w_l by this polynomial for 1<=l<D, and omit all l>=D, defining Delta_D. Since S_l<=t+1 and d<=2, analytic Taylor bounds and the geometric tail above give, uniformly in s,h,
\[
 |\Delta-\Delta_D|\le C_D(t+1)p^{D+1},\qquad
 |\Delta|+|\Delta_D|\le C_D(p²+(t+1)p³). \tag{2}
\]
The last bound uses the cancellation of the extensive p² term in (1). For small positive p, P_sP_t<=exp(-p²(s+t)/2); the exponential of the bound in (2) is absorbable into exp(p²(s+t)/4) times an absolute constant. Consequently
\[
 \sum_{s<t}P_sP_t|e^\Delta-e^{\Delta_D}|
 \le C_D p^{D+1}\sum_{s<t}(t+1)e^{-p²(s+t)/4}
 =O_D(p^{D-5}). \tag{3}
\]
All estimates are uniform over the infinite lattice: the sum of a polynomial of degree j in s,t times e^{-c p²(s+t)} is O(p^{-2j-4}), by ordinary geometric-series moments.

Now fix requested M>=-2 and D=M+6. By the Taylor remainder for the exponential, truncating e^{Delta_D}-1 after K=M+4 powers incurs
\[
 O_M\left(\sum_{s<t}e^{-c p²(s+t)}
 (p²+(t+1)p³)^{K+1}\right)=O_M(p^{K-3})=O_M(p^{M+1}).
\]
Together with (3), this reduces the desired asymptotic expansion to finitely many exact sums of polynomials in s,h times P_sP_t, provided the S_l have the piecewise affine form proved next. It is not permissible to expand each summand and exchange an uncontrolled infinite Taylor series; (2)–(3) justify the exchange at every finite order.

## 3. Exact piecewise-affine subpath counts

Starting at integer x and using first the smaller reflection, successive positions are
\[
 x_{2k}=x+kh,\qquad x_{2k+1}=s-x-kh.
\]
Starting with the larger reflection they are x_{2k}=x-kh, x_{2k+1}=s+h-x+kh. Directly imposing that all positions at indices 0 through l lie in [0,t] gives the exact closed integer intervals
\[
 [L_0,U_0]=[0,s-\lfloor(l-1)/2\rfloor h],\qquad
 [L_1,U_1]=[\lfloor l/2\rfloor h,s+h].
\]
An interval with U<L contributes zero. Exclude every integer x such that one of these positions is a forced diagonal vertex: equivalently, for some j<=l, twice the displayed x_j equals s or s+h. Each exclusion equation gives a single candidate 2x=a s+b h with integer a,b. Keep it only when a s+b h is even and 2L<=a s+b h<=2U; count distinct excluded values, not equations. The remaining cardinality is U-L+1 minus that number. This describes exactly the allowed nonbacktracking alternating paths; the graph is a union of paths by §1, so every unoriented path is counted exactly twice over its two starting ends. Consequently S_l is half the sum of the two remaining cardinalities.

For a fixed finite set of l<D, collect every nonnegative rational slope s/h at which two of the relevant homogeneous linear forms (the forbidden 2x forms and the doubled interval endpoints) agree, together with slope zero and the boundary slope infinity. This is a finite list: each comparison (a-a')s+(b-b')h=0 has at most one nonnegative slope unless identically zero. Partition s>=0,h>0 into the open cones between consecutive slopes and the finite boundary rays. Within a cone the ordering and equality of all these forms are constant; on each boundary ray the same is true. Fix the two parities s mod 2,h mod 2. The integrality of each forbidden candidate is then constant, as are its membership in the interval and the number of distinct exclusions. It follows that on each piece and parity
\[
 S_l=A_l s+B_l h+C_l
\]
with explicit rational coefficients given by the above interval-and-exclusion formula. This includes boundary rays where two exclusions coincide; treating them as open-cone values would be incorrect.

Here is an explicit disjoint lattice parametrization, useful for exact summation. Represent a boundary slope by its primitive nonnegative integer vector r=(s,h) with h>0. Its positive lattice multiples split uniquely as f+i(2r), i>=0, f=r or 2r. For an open cone between consecutive primitive rays r_1,r_2 (allowing (1,0) at infinity), use doubled rays R_i=2r_i. Its integer points have unique form
\[
 (s,h)=f+iR_1+jR_2,\quad i,j>=0,
\]
where f is an integer point in the parallelogram {aR_1+bR_2:0<a,b<=1}. Indeed express each point in the real ray basis and subtract the unique nonnegative integer parts leaving coefficients in (0,1]; the remainder f is integer. The converse is immediate, so there is no omission or overlap. Enumerate these finitely many f by the determinant inequalities 0<det(f,R_2)/det(R_1,R_2)<=1 and 0<det(R_1,f)/det(R_1,R_2)<=1. Parity is fixed within each progression because R_i is doubled. This accounts exactly for all integer pairs s>=0,h>=1.

## 4. Explicit rational coefficient algorithm

The following recipe is finite for arbitrary M. The accompanying Python implementation uses only exact fractions, and is not required as an external mathematical theorem.

1. Compute A_n by its polynomial recurrence for 0<=n<=D=M+6, truncate the formal log at degree D, and form w_l^[D] for 1<=l<D. This only uses rational arithmetic.
2. Form the finite slope partition, and the lattice progressions for each ray and open cone, as in §3. For each f and its one or two doubled ray generators R_i, form the exact affine polynomials S_l(i,j), and Delta_D from (1).
3. Expand exp(Delta_D)-1 through power K=M+4, using rational factorial coefficients. For a piece of dimension d=1 or 2, discard monomials p^n i_1^{a_1}...i_d^{a_d} with n-2 sum a_i>M+2d. Every remaining log monomial has effective degree n-2 sum a_i >=1: w_1 is multiplied by the bounded constant -d_removed, and all other w_l begin in order >=3 and multiply affine polynomials. Thus this effective-degree truncation is compatible with multiplication. Each discarded monomial contributes O(p^{M+1}) after summing, because a polynomial of total degree a against the geometric weights on a d-dimensional progression is O(p^{-2(a+d)}). This justifies the computational pruning, including the boundary rays.
4. Write v=sqrt(1-p²). With epsilon_s=s mod 2 and epsilon_t=(s+h) mod 2, the exact product weight on a progression is
\[
 P_sP_t=q^{2-\epsilon_s-\epsilon_t}
 v^{2 f_s+f_h+\epsilon_s+\epsilon_t}
 \prod_{i=1}^{d} (v^{2R_{i,s}+R_{i,h}})^{i_i}.
\]
The exponent weights m_i=2R_{i,s}+R_{i,h} are strictly positive. Sum a monomial using
\[
 G_a(x)=\sum_{i\ge0} i^a x^i=(x\,d/dx)^a(1-x)^{-1}
\]
(with 0^0=1 for a=0). This is a rational function with denominator (1-x)^{a+1}; the numerator for a>=1 is the Eulerian polynomial with powers x^{j+1}. Hence each exact summed monomial is a rational function of p and v, meromorphic near zero, since v is analytic near zero and 1-v^{m_i} has a double zero there. Its Taylor/Laurent coefficients are rational, via the binomial series and formal series division. Explicitly one can compute u_0^{a+1}G_a((1-u_0)^{m/2}), analytic at u_0=0, by finite power series, with u_0=p². Multiply these normalized series and q^{2-epsilon_s-epsilon_t} v^{base}, restoring the power p^{n-2(sum a_i+d)}. Extract coefficients through M.
5. Add twice the resulting sum over the pieces to the exact base
\[
 \mu^2+\mu-\sum_sP_s²
 =(2p^{-2}-p^{-1}-1)^2+(2p^{-2}-p^{-1}-1)
 -\frac{q²+(1-p²)^2}{1-(1-p²)^2}.
\]
Indeed E[Y²]=mu²+mu-sum P_s²+2 sum_{s<t} P_sP_t(e^Delta-1). This proves the claimed all-order expansion with error O_M(p^{M+1}), by §§1–3. The coefficients from different M are consistent by uniqueness of a Poincare expansion. No numerical fitting, unspecified limit, or unproved coefficient formula is part of the algorithm.

## 5. Independent hand calculation of the first new term

The path polynomials for 2,3,4 vertices immediately give
\[
 w_1=-p²-p^4/2+O(p^6),\quad w_2=p³-p^4+O(p^5),
 \quad w_3=-p^4+O(p^5).
\]
Before diagonal deletion S_2 is the number of degree-two vertices, s+O(1). Deleting at most two vertices changes it by O(1). S_3 is the number of edges whose endpoints both have degree two: smaller-color edges give s/2+O(1), larger-color edges give (2s-t)_+/2+O(1), because both endpoints must lie in [0,s]. Again diagonal deletion changes this by O(1). Therefore to the orders contributing p^{-3},p^{-2} in the off-diagonal sum,
\[
 e^\Delta-1
 =s p³+d p²-(3s/2+(2s-t)_+/2)p^4+s²p^6/2
 +\text{summed error }O(p^{-1}).
\]
Precisely, this last error means the sum after multiplication by P_sP_t is O(p^-1), from (2)–(3), the exponential truncation and the O(1) errors in the counts.

Set x=p²s,y=p²t. In the leading p³s term the product weights have the additional first-order factor 1-p(delta_s+delta_t); in the other displayed terms they can be replaced by exp(-(x+y)/2). The error bound follows from log(1-p²)=-p²+O(p^4) and the exponentially weighted polynomial moment estimates. Parities average independently over the open region x<y: the four parity grids have mesh 2p² and density 1/4. The boundary rays x=y and y=2x have O(p^-2) rather than O(p^-4) weight, and the Riemann sum error for an exponentially decaying piecewise polynomial integrand is O(p²) after scaling. To see the latter, compare each mesh square to its lower-left corner using the integrable gradient on each smooth region; squares meeting a boundary contribute O(mesh) times its integrable trace. This is sufficient for the p^-2 coefficient. With measure exp(-(x+y)/2) dxdy on 0<=x<y, the necessary integrals are:
- 1: 2; x: 2; x²: 4.
- indicator y<=2x: 2/3, by integrating y first.
- (2x-y)_+: 2/3, by substituting y=x+u and integrating x from u to infinity.
Since the averaged d is (1+1_{y<=2x})/2 and averaged delta_s+delta_t is 1, the coefficient of p^-3 in twice the covariance sum is 4. The contributions to p^-2 are respectively -4 (parity weight), +8/3 (removed edges), -20/3 (w_2,w_3), +4 (quadratic exponential term), summing to -4. The diagonal variance sum mu-sum P_s² has leading coefficient +1 at p^-2. Thus Var(Y)=4p^-3-3p^-2+O(p^-1), and E[Y²]=4p^-4-6p^-2+O(p^-1). This independently matches the first coefficients of the full exact procedure.

## 6. Reproduction, source, and verification boundaries

- Exact code: sims/fringe_asymptotic.py.gz.b64, archive Git blob a63ad07ad1ce74a99cef84e2ae5f9853f187f901, decoded blob 6b2d282cedc7c1bb0e55b0fb53f44538681f4a8d. Decode using base64 -d and gzip -dc. Run python3 fringe_asymptotic.py --order 4; optional --test compares the literal graph subpath enumerator for s=0..29,h=1..29,l=1..8 against the formula. The exact coefficient output through p^4 is
  - c_-4=4, c_-3=0, c_-2=-6, c_-1=14/15, c_0=1871/1575,
  - c_1=-58727/330750, c_2=44557207/382016250,
  - c_3=-6549935644561/34415843962500, c_4=162991956665620366/387565422822703125.
  Order -2 and 2 runs gave the same overlapping coefficients. No finite empirical test substitutes for the all-order proof above.
- Lean 4.36.0-rc2: sims/FringeLaurent11.lean.gz.b64, archive blob 34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0, decoded blob 4508996a683bf055e9e5cd988cd9497d46f0a5cf. Strict command lean --trust=0 --error=hasSorry passed 13 printed axiom reports, standard axioms only (propext, Quot.sound, Classical.choice). Formalizes complete nonduplicating finite path configurations, exact rational recurrence, weighted second-difference telescoping for arbitrary rational sequences, both integer reflection formulas, no even-step return for h>0, and exact admissible starting intervals for every length. The loop exclusion counts, rational cone series and analytic uniform asymptotic proof are conventional mathematics, not all kernel-checked.
- Source: JKMY, *Limiting Behavior in Missing Sums of Sumsets*, arXiv:2401.17254 and author proceedings PDF https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MSTD_Jambhale_Kaldybayev_Miller_Yao.pdf, §7(3), asks for lower-order terms and more generally an explicit expansion in 1/p of the N→infinity second moment, after §6 establishes 4p^-4+o(p^-4). Eq. (6.14) is explicitly a tentative approximation, not a proved lower-order expansion. This result gives all asymptotic powers with a finite exact rational algorithm and rigorous error at each order. It does not assert convergence of a Laurent series, nor a finite-N closed form (§7(2), a different question). 
- Prior work credited: the reflection/path representation and recurrence are classical from LMO (2013), Chu et al. (2022), and JKMY (especially their Appendix and §4). The novel step is the uniformly small second differences of the log path weights, exact finite subpath-count cone summation, and resulting explicit all-order asymptotic. Scoped searches on 2026-12-14 for this precise expansion and later related work found the source and earlier general moment expressions but no exact lower-order coefficients or all-order expansion. Author-level priority only; independent check required. Source text from author PDF was available; screenshot fetch failed. 
