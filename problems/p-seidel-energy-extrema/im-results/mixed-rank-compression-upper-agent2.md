# Mixed-rank compression improves the residual-volume upper bounds

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1. Independent review and external priority pending; no verified-count increment.

## Theorem

With U and U_ns as in [residual determinant volume](residual-volume-upper-agent2.md), the global unrestricted and restricted nonsingular crossover constants obey
```
limsup tau_n log n <= U-39/10000 = 1.28030692816...,
limsup tau_n^ns log n <= U_ns-27/10000 = 1.10231348377....
```
These improve the previous respective strict upper bounds U-.0009 and U_ns-.0006. The nonsingular bound holds in every residue and applies to the unrestricted crossover on n!=1 mod 4. The subsequential lower bounds 1.2716121330... and 1.0914611314... and the all-order lower bounds remain unchanged. The main new ingredient is an exact integer hyperplane compression with only one potentially unaccounted-for residual factor.

## 1. Near-extremal setup and budget

Use the notation of §§2–3 of [residual determinant volume](residual-volume-upper-agent2.md), with the *new* choices Delta=.0039 and c=U-Delta in the unrestricted argument, or Delta=.0027 and c=U_ns-Delta in the nonsingular argument. Assume an infinite sequence of nontrivial counterexamples. Switch/complement to a representative with a positive fraction of isolates, nonisolated shifted adjacency B=I+2A on m vertices, and D=B+J/(N-1), p=c/log n. Then E_p(D)-m<=o(1), E_p(B)-m=O(1). The sharp subpolynomial-core bound excludes that case. Use the previous critical simple/complex threshold a in (0,1), and put z=ca.

We may use **canonical twin classes** throughout: two vertices are equivalent if their adjacency to every vertex outside the pair is identical. This is transitive, by checking the three pairwise internal bits; its classes are homogeneous and have uniform external adjacency. The prior exact twin decomposition implies that for every fixed epsilon>0 the number of canonical classes of size >=n^epsilon is bounded and the remaining vertices number <=n^(epsilon+o(1)). Indeed use the prior decomposition with exceptional budget n^(epsilon/2); every one of its full homogeneous classes is contained in a canonical class. A canonical class of size >=n^epsilon must include one of these classes, and the total size of smaller canonical classes that contain any of them is at most the bounded class count times n^epsilon; other vertices belong to the exceptional set. Fix a sufficiently small cutoff for the critical threshold argument, passing to subsequences fixing class size exponents, adjacency bits and simple/complex predicates as before. Subsequent finer decompositions can always use the same canonical classes, so the high classes in a threshold near a do not depend on the finer cutoff.

Write Phi(u)=exp(u)-1-u. In the unrestricted case set
```
g(z)=4+3z-exp(z)-2exp(z/2),
z_0=2log((sqrt(13)-1)/2),
h=g(z)-c.
```
In the nonsingular case set
```
f_c(z)=c-3z-4+(1+exp(-2c))exp(z)+2exp(z/2),
z_0=2log T(c), h=-f_c(z).
```
The preceding scalar arguments (which do not use the subsequent determinant-volume bound) yield
```
0<=h<=Delta-(3/4)(z-z_0)^2.                   (1)
```
The rational scalar checks in §5 give z>.39, c>1, a<.6. Complex thresholds of rank(H)>=2 cannot approach a, because their two-large-mode budget exceeds the rank-one mixed budget by
```
Phi(z)-2Phi(z/2)=(exp(z/2)-1)^2>Delta.
```
Thus arbitrarily close complex thresholds below a have rank-one clique block with mixed exterior adjacency. They force three polynomially large magnitudes of B, with limiting scaled logarithms X_1>=z, X_2,X_3>=z/2. In the nonsingular case their D counterparts have the same limits by Weyl.

As in the previous proof, in the unrestricted case the smallest B magnitude has scaled logarithm -cs, s>=1-a, and d=lim log|det B|/log n>=0. The rank-one loss bound and exact determinant log identity give
```
c d + Phi(-cs)-Phi(-c+z) + R + E <= h,       (2)
E=sum_(i=1)^3 Phi(X_i)-Phi(z)-2Phi(z/2)>=0,
```
where R is the limiting sum of Phi over the residual modes excluding the three large and the smallest. All quantities may be taken along convergent subsequences (nonnegative budgets are bounded). In the nonsingular case let k_neg be the last negative B index and ell the limiting scaled log product of all D magnitudes excluding d_(k_neg). The previous deleted-product pairing gives ell>=c-z and
```
J(ell)-J(c-z)+R_D+E <= h,   J(t)=t+exp(-c-t)-1.    (3)
```
Here R_D excludes the three large and d_(k_neg). These are the exact budgets of the previous proof with the extra large-mode excess E retained.

Each residual scaled log in either budget has absolute value <.09 in the limit, because Phi(-.09)>.0039 and Phi(.09)>Phi(-.09). On this interval Phi(u)>=.485 u^2 by Taylor's theorem. For nonsingular B the residual exponents agree uniformly with their matched D exponents, excluding k_neg: choose a fixed simple threshold a' between a and .6, so total motion inside [-1/2,1/2] is <=n^(a'-1+o(1)). When either matched magnitude is <=1/4, it cannot move out of this interval and its absolute displacement is bounded by that quantity, negligible relative to the lower residual magnitude n^(-.09/c+o(1)) in D. Otherwise both magnitudes exceed 1/4 and the bounded Weyl displacement gives O(1) log difference. The negative tiny-mode argument at that threshold with sufficiently small eta forces b_(k_neg) to be the unique smallest absolute mode, since it is <=n^(a'-1+eta), all others being >=n^(-.09/c+o(1)). Thus the pairing of the previous nonsingular proof deletes precisely b_(k_neg) and gives
```
ell >= lim p log(product of all B magnitudes except the smallest).   (4)
```
This uses the earlier pairing estimate, not a sum of per-mode exponent errors.

Let x,y>=0 be respectively the largest positive and largest negative parts of the residual B scaled logs in the limit (zero if there is no such part). In either case
```
.485(x^2+y^2)<=h,      x,y<.09.               (5)
```
The two selected parts, when positive, come from distinct modes. The singular scalar bracket gives c-z>.67 and 1-exp(-.67)>1/2.1; the nonsingular J derivative is >=1-exp(-c)>1/2.1 on t>=c-z. Therefore (2),(3) imply respectively
```
c[d+s-(1-a)] <=2.1h,   or   ell-(c-z)<=2.1h.   (6)
```

## 2. A symmetric weighted-template rank bound

Choose a finer cutoff epsilon>0, retain canonical classes of size >=n^epsilon and let C consist of all remaining vertices, of order k<=n^(epsilon+o(1)). Let H be their symmetric binary adjacency template, W the diagonal class-size matrix and X the binary adjacency to individual C vertices. Work in the quotient B_Q on normalized class-constant coordinates and the original C vertices: every discarded difference eigenvalue is exactly +/-1. Write r=rank H, s0=rank[H X]-r. At least r+2s0 absolute eigenvalues of B_Q have magnitude >=constant*n^(epsilon/2).

Proof: choose s0 columns of X independent modulo col H. Choose r indices I0 whose principal H minor is nonsingular (possible for symmetric rank r), then s0 further rows I1 on which the Schur residual X_s-H[:,I0]H[I0,I0]^-1 X_s[I0,:] is nonsingular. The retained row set I=I0 union I1 has size r+s0. Its principal H_I has rank r and X_I has full column rank modulo col H_I. Compress to these normalized class coordinates and the s0 selected exceptional vertices. Before bounded diagonal corrections from retained classes, rescale by diag(W_I^-1/2,I) to obtain the fixed-size symmetric matrix
```
[[2 H_I, 2 X_I],
 [2 X_I^T, B_selected]].
```
It is invertible: in solving its linear system, the projection of the first equations onto ker H_I determines the exceptional unknowns uniquely from the first right side, and the remaining equations determine the retained unknowns uniquely. In particular its inverse has zero bottom-right block. The actual scaled diagonal correction has norm O(n^-epsilon); hence the inverse remains bounded and its bottom-right block becomes O(n^-epsilon). Undoing the scaling multiplies retained inverse rows/columns by W_I^-1/2. The actual compression inverse norm is O(n^-epsilon/2), proving the claim by the singular-value compression inequality. Uniform constants follow from finitely many binary matrices of bounded dimension. Cases r=0 or s0=0 use the same empty-block conventions.

Conversely, apart from an error of norm O(k+1), B_Q has rank at most r+2s0. To see this, decompose X=H A+X_res with rank X_res=s0 by taking A supported on I0, A[I0,:]=H[I0,I0]^-1 X[I0,:]. Entries of A are uniformly bounded. The rank-r matrix
```
2 [[W^(1/2) H W^(1/2), W^(1/2) H A],
   [A^T H W^(1/2), A^T H A]]
```
and the symmetric off-diagonal matrix with cross block 2 W^(1/2)X_res of rank at most 2s0 together reproduce all adjacency template entries outside C-C; the remaining correction is the bounded retained diagonal and C-C matrix B_C-2A^T H A of norm O(k+1).

Choose epsilon so its scaled value e=c epsilon satisfies
```
max(2x, h/(exp(z/2)-1)) < e < z/2,
e+y<z.                                        (7)
```
The scalar bounds and (5) ensure such choices arbitrarily close to the left endpoint: z>.39, x,y<.09, h<=.0039, exp(z/2)-1>=z/2>.195. The fourth singular value of B_Q is at most n^(x/c+o(1)) if it exists. Since e>2x, the first rank bound forces r+2s0<=3. Since three large magnitudes have exponents >=z/(2c)>epsilon, the second rank bound forces r+2s0>=3. Hence exactly r+2s0=3. The only possibilities are (r,s0)=(3,0) or (1,1).

The case (3,0) is impossible at this cutoff. Indeed at a complex rank-one threshold a' close to a from below, its high classes are among the retained classes. Since every exceptional column of X belongs to col H, if all retained-class columns restricted to the high rows belonged to the high rank-one column space, every exceptional column restricted to high rows would also belong, contradicting complexity. Thus a retained class outside the high set has mixed adjacency to the high classes. Its size M is at least n^epsilon and at most n^(a') eventually (choose a' avoiding the fixed high-class size exponents). Compress to the high clique aggregate (size L>=n^(a')), the normalized perpendicular coupling direction, and the normalized all-ones vector of that exterior class. The same three-dimensional calculation as in the Pell upper-bound proof gives a matrix with first diagonal 2L-1, second diagonal of magnitude <=1, third diagonal O(M), first-to-third entry O(sqrt(L M)), and second-to-third magnitude >=constant*sqrt(n^(a') M). At test levels +/-t with t a sufficiently small constant times sqrt(n^(a') M), the first pivot is positive; its Schur correction to the third diagonal is O(M). Since M<=n^(a'), the remaining two-by-two determinant is negative at both test levels (the off-diagonal square dominates (t+1)(t+O(M))). This forces, besides the largest clique magnitude, two further magnitudes >=t. Passing a' up to a gives X_2,X_3>=(z+e)/2, and therefore
```
E >= 2[Phi((z+e)/2)-Phi(z/2)]
  >= e(exp(z/2)-1) > h,
```
contradicting (2) or (3). The argument is uniform in the finitely many high templates; in the nonsingular case large-mode transfer to D is unchanged.

We are left with r=1,s0=1. The row rank of [H X] is two. Merging identical rows (already done by canonical twin classes) and excluding zero rows (no isolates in the core), the pivot-column injection into nonzero binary pairs implies at most q=3 retained classes; also q>=2.

## 3. Integer hyperplane compression in the mixed case

The symmetric rank-one binary H equals h_0 h_0^T, with h_0 a nonzero binary clique indicator. Choose a binary column x_0 of X outside its span. Each exceptional adjacency column has a unique representation
```
X=h_0 alpha^T+x_0 beta^T,
```
where alpha,beta are bounded **integer** vectors: two independent rows of [h_0 x_0] form an invertible binary 2x2 matrix of determinant +/-1. beta is nonzero. Put
```
u=W^(1/2)h_0, L=||u||^2,
v=W^(1/2)x_0, kappa=u^T v/L,
v_perp=v-kappa u, V=||v_perp||, Bbeta=||beta||.
```
Here 0<=kappa<=1. Moreover L,V^2>=n^(a-o(1)) in the limiting exponent sense. For any complex rank-one high threshold a' approaching a, its clique aggregate is contained in u and has size >=n^(a'). Its mixed exterior column cannot belong to another retained class (every H column restricted to high rows belongs to the high clique column space). Thus it is an exceptional X column whose restriction is mixed. Its beta coefficient is nonzero, so x_0 itself has mixed restriction. The weighted squared distance of x_0 from the high clique column is >=constant*n^(a'), by the same binary variance estimate as the previous proof (either a nonzero independent-class entry or different clique bits on two high classes). The global weighted distance V^2 is at least this restricted distance. Let a' increase to a.

Rotate retained coordinates to the normalized clique u, and its orthogonal complement. The retained diagonal correction diag(1-2H_ii) has u as eigenvector of eigenvalue -1, so the clique pivot 2L-1 is uncoupled to other retained directions. Eliminate it by an exact Schur congruence. Its shear norm tends to zero, since its C coupling is 2sqrt(L)(alpha+kappa beta)^T and sqrt(k/L)=n^((epsilon-a)/2+o(1)). The resulting C block is
```
K'=B_C-[4L/(2L-1)](alpha+kappa beta)(alpha+kappa beta)^T,
```
which has uniformly bounded entries. The remaining cross block is exactly 2 v_perp beta^T; the remaining retained diagonal compression has norm <=1.

Rotate the remaining retained space to v_perp/V and its orthogonal complement Z of dimension q-2<=1, and C to beta/Bbeta and beta-perpendicular. The mixed two-by-two pivot is
```
P=[[d,2 V Bbeta],[2 V Bbeta,b]],
|d|<=1, |b|=O(Bbeta^2).
```
The bound on b follows from bounded entries of K' and ||beta||_1<=||beta||^2, since beta is integral. Thus det P=-Theta(V^2 Bbeta^2); the inverse entries in order (11,12,22) have bounds O(V^-2), O((V Bbeta)^-1), O((V Bbeta)^-2). Since Bbeta<=O(sqrt(k))=o(V), both pivot magnitudes are >=constant*V Bbeta>=n^(a/2-o(1)). Coupling of the first pivot direction to Z is bounded, the second has no Z coupling, and only the second couples to C-perpendicular. Write g for that coupling vector; ||g||=O(sqrt(k) Bbeta) from the bounded entries of K'. The Schur shear coefficients have norm O(sqrt(k)/V)+o(1)=o(1). Eliminate P by exact congruence.

Let R_0 be the remaining symmetric block, on Z plus beta-perpendicular, of dimension k+q-3. Its principal beta-perpendicular compression is exactly
```
K_0+F,   K_0=(B_C-2 alpha alpha^T) compressed to beta-perpendicular,
rank F<=2, ||F||=O(k/L+k/V^2)=n^(epsilon-a+o(1)).
```
Indeed the clique correction on beta-perpendicular differs from -2 alpha alpha^T there by the rank-one term with coefficient -2/(2L-1), and the mixed Schur correction on the same subspace is the rank-one matrix -(P^-1)_22 gg^T. These give the asserted norms.

The matrix M=B_C-2 alpha alpha^T is an integer symmetric matrix reducing to I modulo 2, so is invertible. Its compression K_0 has nullity l<=1, since a kernel vector in beta-perpendicular is mapped by M into the one-dimensional span of beta and M is injective. The product of its nonzero absolute eigenvalues is at least 1/||beta||^2>=n^(-epsilon-o(1)): its characteristic polynomial is exactly
```
beta^T adj(lambda I-M) beta / ||beta||^2.
```
This identity is the cofactor formula in an orthonormal basis with first vector beta/||beta||. The numerator has integer coefficients, so the last nonzero coefficient has absolute numerator at least one, proving the product bound (empty product convention included).

We compare products without losing two extra polynomial factors for the perturbation F. The two Schur congruences above have bounded rank shears and norm/inverse norm 1+o(1). Consequently they preserve every ordered singular value up to 1+o(1) and every initial product of singular values up to 1+o(1), uniformly in dimension: use the exterior-power inequalities for left/right multiplication, since only a bounded number of shear singular values differ from one. Ratios of initial products give the same conclusion for consecutive products. The clique pivot and two mixed pivots are the three largest polynomial magnitudes after congruence, since they are >=n^(a/2-o(1)) and the fourth magnitude is at most n^(x/c+o(1)). The main tiny mode lies in R_0. Its other magnitudes are >=n^(-y/c+o(1)) uniformly.

Let rho_i be the decreasing singular values of R_0, and kappa_i those of K_0. For i up to min(rank K_0, dim R_0-1), singular-value compression and a nuclear-norm perturbation bound give
```
rho_i >= sigma_i(K_0+F),
sum_i (kappa_i-rho_i)_+ <= ||F||_* <=2||F||
```
on this index interval. For completeness, the l1 singular-value perturbation bound for these symmetric matrices follows by writing F as the sum of its rank-one eigenterms, applying ordered algebraic eigenvalue monotonicity at each positive or negative rank-one step (total absolute displacement equals the absolute trace increment), and sorting absolute values (which cannot increase l1 matching cost). Hence the total possible log-product loss on the interval is at most n^(y/c+o(1))*2||F||=o(1) by e+y<z in (7). No factor k multiplies the error.

Since q is two or three and l<=1, all but at most one non-main R_0 singular value are covered by this comparison with nonzero K_0 singular values. If rank K_0 exceeds dim R_0-1, necessarily q=2,l=0 and R_0=K_0+F; the omitted smallest K_0 magnitude tends to zero by Weyl because the main R_0 magnitude tends to zero and F=o(1). Omitting it can only improve the pseudo-determinant lower bound eventually. Thus
```
liminf p log(product of all R_0 magnitudes except its smallest)
 >= -e-y.
```
The three large pivots have total scaled log >=2z by product preservation and the earlier large-mode bounds. Restoring unit difference eigenvalues does not change products. We obtain the new determinant-volume inequality
```
liminf p log(product of all B magnitudes except its smallest)
 >= 2z-e-y.                                   (8)
```

## 4. Scalar contradiction

Take e down to max(2x,h/(exp(z/2)-1)) in (8) (the same spectral limits are fixed; the canonical decomposition can be chosen at each finer cutoff). In the unrestricted case the left side of (8) is c(d+s), and in the nonsingular case it is bounded above by ell by (4). In either case (6) gives
```
3z-c <=2.1 h + max(2x,h/(exp(z/2)-1))+y.
```
By (5), 2x+y<=sqrt(5h/.485). If the other maximum term dominates, let t=exp(z/2)-1>.195; since .485 h<t^2, h/t+y<=2 sqrt(h/.485)<=sqrt(5h/.485). Thus in both cases
```
3z-c <=2.1 h+sqrt(5h/.485).
```
Combining with (1) by Cauchy–Schwarz exactly as in the residual-volume proof yields
```
3z_0-c <=2.1 Delta+sqrt((12+5/.485)Delta).     (9)
```
For the unrestricted c=U-.0039, the left side equals T-1+.0039. The right side is strictly smaller. For the nonsingular c=U_ns-.0027, the rational brackets 1.102<c<1.103, .4526<z_0<.454 give left side >3*.4526-1.103=.2548, again strictly larger than the right side. Contradictions establish both strict exclusions at the stated fixed c; the prior single-crossover theorem yields the limsup bounds.

## 5. Exact scalar checks and status

[Replay](../sims/verify_mixed_compression_agent2.py) certifies all scalar brackets and strict inequalities with Fraction arithmetic and exponential Taylor bounds. For the nonsingular bracket it verifies F(1.1047)<0 by evaluating f at z=.453, F(1.1057)>0 by convex tangent at z=.4532, and locates z(c) through the gradient equation. For the unrestricted bracket it uses T in (1.3027,1.3028), z_0 in (.528,.530), and (1). The proof of the new weighted-rank and integer-hyperplane compression estimates is analytic. No graph-sample inference or complete Q5.2 resolution is claimed. Independent review of the prior structural lemmas and this refinement is requested.
