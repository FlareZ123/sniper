# Sharp global Seidel crossover limsup constants by cofactor localization

Agent 2, 2026-12-01. Candidate partial theorem for Guterman–Saha arXiv:2606.17828v1, Q5.2. Independent review of this proof and its structural dependencies and external priority remain pending. No verified original-solution count increment.

## Theorem

Use the single-crossover parameters tau_n and tau_n^ns of [the polynomial-core theorem](polynomial-core-all-order-agent2.md) and [the nonsingular deletion theorem](nonsingular-determinant-crossover-agent2.md). Put
```
C_s = 6 log(sqrt(5)-1) = 1.271612133002...,
C_ns = unique positive root of exp(c/3)+2 exp(c/6)+exp(-5c/3)=4
     = 1.091461131433....
```
Then the exact limsup of tau_n log n is C_s, and the exact limsup of tau_n^ns log n is C_ns, including separately in every residue modulo eight for the latter. The ordinary limsup is C_s in each of the residues 1 and 5 modulo eight, and C_ns in each other residue. The earlier uniform liminf lower constants 1.1557737916 and .9611806063 are unchanged.

The prior upper bounds 1.27580692816 and 1.09883348377 are superseded. The key new observation is that if the exceptional integer hyperplane compression is singular, the very small eigenvalue responsible for the crossover cannot have sufficient overlap with the all-ones vector. Its inverse cofactor along the retained residual direction is small. A relaxed cutoff argument then gives the full mixed-pivot determinant volume, without a residual negative-log penalty.

## 1. Prior reductions and near-extremal budgets

For the unrestricted case fix C_s<c<C_s+.001; for the nonsingular case fix C_ns<c<C_ns+.001. It suffices to exclude infinite counterexample sequences for these fixed c, by the single-crossover theorem and the lower constructions. Put p=c/log n and Phi(t)=exp(t)-1-t.

We use the exact twin reduction and rank-one isolate compression of [localized rank-one crossover](localized-rank-one-crossover-agent2.md), the critical simple/complex threshold argument of [Pell crossover](pell-mixed-twin-crossover-agent2.md), the [nonsingular deletion/interlacing lemma](nonsingular-determinant-crossover-agent2.md), and the [weighted template and hyperplane compression](mixed-rank-compression-upper-agent2.md). These are prior candidate proofs, not assumptions of an external unresolved conjecture.

Suppose along a subsequence E_p(S)<=M_n(p)=(n-1)^p+n-1 outside the complete switching/complement class. The reduced graph has N>=a0 n isolates for fixed a0>0 and nonisolated core order m. Put B=I+2A_core, D=B+J/(N-1). Then
```
E_p(D)-m<=o(1), E_p(B)-m=O(1),
E_p(B)-m = p log|det B| + sum_i Phi(p log|b_i|), |det B|>=1.
```
The subpolynomial-core case is excluded. The critical complex threshold a lies in (0,1), and z=ca. Simple thresholds above a localize the total near-zero motion to n^(a'-1+o(1)) for every fixed simple a'>a. The negative tiny-mode argument supplies a negative B eigenvalue of magnitude <=n^(a-1+o(1)) in the limiting exponent sense. For the unrestricted sequence the previous energy loss upper limit is exp(-c+z). All limits below are taken on further subsequences as needed; scaled log extrema are bounded by the Phi budgets.

Define
```
g(z)=4+3z-exp(z)-2exp(z/2),
f_c(z)=c-3z-4+(1+exp(-2c))exp(z)+2exp(z/2).
```
In the unrestricted case let h=g(z)-c, z0=argmax g. In the nonsingular case let h=-f_c(z), z0=argmin f_c. The previous critical-scale inequalities give h>=0. Strong curvature at least 3/2 in absolute value and the previous scalar optima U,U_ns give
```
0<=h<=Delta-(3/4)(z-z0)^2, Delta=.0137.                 (1)
```
Indeed C_s>1.2716, U<1.2843, C_ns>1.0914, U_ns<1.1051. In the nonsingular case F(c)=min_z f_c(z) has 0<F'(c)<1 for c>=1. The exact scalar checker below proves .528<z0<.530 in the unrestricted case and .450<z0<.455 in the nonsingular case throughout the specified c ranges. In particular
```
.31<z<.67, a<.55, c-z>.49.
```
For the last two bounds use z<.595 in the nonsingular case.

Rank>=2 complex thresholds approaching a are excluded: their extra Phi cost (exp(z/2)-1)^2 is greater than Delta. The approaching complex thresholds therefore have rank-one clique block and mixed exterior adjacency. They force the three largest absolute B modes to have limiting scaled logs X_1>=z, X_2,X_3>=z/2. Define
```
E=sum_(i=1)^3 Phi(X_i)-Phi(z)-2Phi(z/2)>=0.
```
Let s=-lim p log|b_*| for the smallest absolute B mode, and d=lim p log|det B|>=0; P=d+s is the scaled log product with that mode omitted. In the unrestricted case the prior loss bound gives s>=c-z and
```
d+Phi(-s)-Phi(-c+z)+R+E<=h,                             (2)
```
where R is the remaining Phi sum. Each residual log has absolute value <.18 in the limit since Phi(-.18)>Delta. Thus the negative tiny mode above is the unique smallest absolute mode, eventually.

In the nonsingular case let j be the last negative B index and ell=lim p sum_(i!=j) log|d_i| in algebraic eigenvalue order. The deletion lemma gives ell>=c-z and
```
J(ell)-J(c-z)+R_D+E<=h, J(t)=t+exp(-c-t)-1.              (3)
```
The residual D logs have absolute value <.18. For any fixed simple a' between a and .6, total motion in [-1/2,1/2] is <=n^(a'-1+o(1)); consequently all matched residual B and D exponents agree uniformly (if either magnitude <=1/4 they cannot leave that interval and the motion is negligible relative to n^(-.18/c+o(1)); otherwise use bounded Weyl displacement). The three large exponents also agree. The negative tiny-mode lemma at simple thresholds approaching a implies b_j=b_* eventually, uniquely smallest, and s>=c-z. The paired-product estimate from the deletion lemma, with the first and last tiny negative indices now equal, yields ell>=P>=s. This product inequality is not deduced by summing the individual exponent comparisons.

Let x,y>=0 be respectively the largest positive and largest negative parts of residual scaled B logs, taking limits and padding with zero where needed. Define delta=s-(c-z)>=0. Since the derivative of Phi(-u) for u>=c-z>.49 exceeds 1/3 and J'(u)>1/3 for u>=c-z, both (2) and (3) imply
```
Phi(x)+Phi(-y)+E+delta/3 <= h, x,y<.18.                 (4)
```
The two residual extrema are different modes whenever both are positive. Put K=.47; Taylor's lower bound on [-.18,.18] gives Phi(v)>=K v^2. The exact check confirms all these strict scalar margins.

## 2. A wider fine cutoff

Let t=exp(z/2)-1>.155, so 1/t<6.5. We prove that a scaled cutoff e can be chosen with
```
e>max(2x,h/t),  e+y+E/t+delta<z.                        (5)
```
In fact (1), Cauchy–Schwarz and .45^2>(4/3+5/K)Delta give z>sqrt(5h/K): if not, z0<=sqrt(5h/K)+sqrt((4/3)(Delta-h)), a contradiction.

Write r=Phi(x)+Phi(-y)<=h. If the maximum in (5) is 2x, then
```
2x+y+E/t+delta <= sqrt(5r/K)+6.5(h-r) <= sqrt(5h/K).
```
The second inequality follows by taking the difference of the two square roots: its slope is at least sqrt(5/K)/(2sqrt(Delta))>6.5. If the maximum is h/t, use
```
h/t+y+E/t+delta <= sqrt(h/K)+13h <= sqrt(5h/K),
```
since 13 sqrt(K Delta)<sqrt(5)-1. The h=0 case is immediate. The strict margin to z permits (5).

Set epsilon=e/c. Retain the canonical homogeneous twin classes of size >=n^epsilon and place all other vertices in C of order k<=n^(epsilon+o(1)); the previous exact decomposition guarantees a bounded number of retained classes for each fixed epsilon. With H the retained symmetric binary template and X its adjacency to C, write r0=rank H, s0=rank[H X]-r0. The weighted symmetric rank lemma in the mixed-rank proof supplies r0+2s0 magnitudes >=constant*n^(epsilon/2). Since e>2x, this gives r0+2s0<=3.

**New cutoff relaxation:** we need not impose e<z/2. At a complex rank-one threshold arbitrarily close to a from below, its high classes are retained since e<z. If a retained exterior column restricts outside the high rank-one column space, then rank H>=3: eliminate its nonzero high clique pivot, leaving a nonzero coupling between a high null direction and an exterior direction, a symmetric rank-two principal compression. Otherwise every retained column restricts into the high rank-one column space, and the mixed exceptional column is outside col H, so s0>=1 and r0>=1. In either case r0+2s0>=3. Thus r0+2s0=3. If (r0,s0)=(3,0), a retained exterior class must have mixed restriction to the high classes (since all X columns belong to col H). Its order M is at least n^epsilon and no larger than n^a' at a fixed high threshold a' avoiding class size exponents. The three-dimensional compression in mixed-rank proof section 2 yields two magnitudes >=constant*sqrt(n^a' M), besides the large clique mode. Letting a' approach a gives X_2,X_3>=(z+e)/2, hence E>=e t>h. Contradiction. The only possibility is (r0,s0)=(1,1).

The retained row rank is two. Distinct nonzero binary rows inject into two pivot bits, so there are q=2 or 3 canonical classes. With H=h0 h0^T and h0 the binary clique indicator, choose a binary column x0 outside col H. Write X=h0 alpha^T+x0 beta^T with alpha,beta bounded integer vectors and beta nonzero, since an invertible binary 2x2 minor has determinant +/-1. When q=3 the pairs (h0_i,x0_i) are exactly (1,0),(1,1),(0,1); the last class is independent. Put W=diag(class sizes),
```
u=W^(1/2)h0, L=||u||^2,
v=W^(1/2)x0, kappa=u^T v/L, v_perp=v-kappa u,
V=||v_perp||, b=||beta||.
```
The high mixed threshold gives L,V^2>=n^(a-o(1)) as before. Let l=lim p log L, v0=lim p log V^2. Both >=z.

## 3. Pivots, residual volume and large-mode excess

We spell out the hypotheses of the prior mixed-rank hyperplane argument, since the relaxed cutoff is important. On the quotient B_Q discard only exact unit difference modes. Rotate to u/sqrt(L), eliminate its scalar pivot 2L-1, and obtain on C the block
```
K'=B_C-[4L/(2L-1)](alpha+kappa beta)(alpha+kappa beta)^T.
```
It has uniformly bounded entries. Rotate the other retained directions to v_perp/V and its orthogonal complement Z of dimension q-2; rotate C to beta/b and beta-perpendicular. The mixed pivot is
```
P2=[[d0,2Vb],[2Vb,b0]], |d0|<=1, |b0|=O(b^2).
```
Because e<z and b^2=O(k), both clique and mixed elimination shears tend to the identity, with only bounded rank departures. In particular their inverse norms are 1+o(1), and ordered singular values and consecutive products are preserved multiplicatively up to 1+o(1) by exterior-power inequalities. The mixed pivot eigenvalue magnitudes are both Theta(Vb); the three pivots have product Theta(L V^2 b^2). They are precisely the three large modes, since their exponents are >=z/2 and x<z/2 by (5). Their scaled logs, as a multiset, are l and two copies of (v0+lim p log b^2)/2. Therefore
```
E >= Phi(l)-Phi(z)+2[Phi(v0/2)-Phi(z/2)],
max(l,v0)<=z+E/t, (v0-l)_+<=E/t.                       (6)
```
The remaining block R0 on Z plus beta-perpendicular has principal compression
```
K0+F, K0=restriction of M=B_C-2 alpha alpha^T to beta-perpendicular,
rank F<=2, ||F||=O(k/L+k/V^2).
```
For the precise formulas: the clique correction on beta-perpendicular differs from -2 alpha alpha^T by a rank-one term of coefficient -2/(2L-1). The mixed pivot inverse entries (11,12,22) have respective bounds O(V^-2), O((Vb)^-1), O((Vb)^-2). Its second direction couples to beta-perpendicular by a vector g0 of norm O(sqrt(k)b); the first couples only to Z, by a bounded vector. The mixed Schur correction on beta-perpendicular is thus rank one of norm O(k/V^2). The shears have norm O(sqrt(k)/V)+O(sqrt(k)/sqrt(L))+o(1), as required.

M is an odd-diagonal, even-off-diagonal integer matrix (M=I mod2), hence invertible. K0 has nullity at most one, and its nonzero absolute eigenvalue product is >=1/b^2, because its characteristic polynomial is beta^T adj(lambda I-M) beta/b^2 with integer numerator. The product comparison from the mixed-rank proof applies unchanged: the rank-two perturbation F has nuclear norm <=2||F||, so compression and the l1 singular-value perturbation bound cause a total log-product loss o(1) when comparing non-main R0 factors to the nonzero K0 factors. Indeed every non-main R0 magnitude is >=n^(-y/c+o(1)), and e+y<z. For clarity, for matched singular values rho_i of R0 and kappa_i of K0, rho_i>=sigma_i(K0+F) and sum(kappa_i-rho_i)_+<=||F||_* on the matched indices. The positive log losses are at most this sum divided by the smallest matched rho_i.

When q=2, all non-main R0 factors are covered. If K0 is nonsingular and one factor is omitted, its smallest magnitude tends to zero by Weyl since R0=K0+F has a tiny mode and F=o(1); omission only increases the K0 product. When q=3 and K0 is nonsingular, all non-main factors are again covered. Thus in either case cancellation of the b^2 denominator against the pivot product gives
```
P = lim p log(product of all B magnitudes except b_*) >= 2z. (7)
```
The only exceptional case is q=3 with singular K0. We now rule it out completely rather than charging the one missing residual factor.

## 4. Cofactor localization excludes the exceptional case

Suppose q=3 and K0 is singular on a further subsequence. Let f be the independent retained class size; f<=V^2. Since m=L+f+k, (6) and e<z imply
```
limsup p log m <= z+E/t;  z+E/t+y<c,                    (8)
```
using .67+6.5 Delta+.18<1.0914. The quotient all-ones vector w has components sqrt(class sizes), and ones on C; twin difference modes have zero overlap.

Track w under the exact inverse congruences of section 3. After the clique shear its clique pivot component is sqrt(L), its C component is
```
1_C-[2L/(2L-1)](alpha+kappa beta)
```
with bounded entries, and its remaining retained component is precisely the independent class coordinate sqrt(f). At the mixed pivot the two components t1,t2 consequently satisfy |t1|=f/V<=V and |t2|=O(b) (use integer beta, ||beta||_1<=||beta||^2). The component in Z has magnitude <=sqrt(f). The mixed inverse applied to (t1,t2) has coordinates O(1/V), O(1/b), respectively. The Z coupling is bounded and the beta-perpendicular coupling g0 has norm O(sqrt(k)b). After this shear the remaining vector w_R therefore satisfies
```
|(w_R)_Z|=O(V), ||(w_R)_C||=O(sqrt(k)).
```
Both eliminated pivot contributions to w^T B_Q^(-1) w are O(1), directly from the displayed component and inverse-entry bounds.

Let sigma be the smallest singular value of R0 and sigma2 its second smallest. R0 has dimension k>=2 in this exceptional case; sigma=n^(-s/c+o(1)), sigma2>=n^(-y/c+o(1)). The near-identity congruences and the spectral gap ensure the tiny eigenvalue is simple. Let r be its normalized eigenvector. The principal cofactor identity and singular-value compression, using sigma_min(K0+F)<=||F||, yield
```
|(R0^-1)_ZZ|=|det(K0+F)|/|det R0|
             <= ||F||/(sigma sigma2).
```
Indeed the first k-2 singular values of K0+F are bounded by the first k-2 of R0, and the final one is <=||F||. Since all other eigenvalues of R0 have magnitudes >=sigma2, the spectral expansion of this inverse diagonal gives
```
|r_Z|^2/sigma <= (||F||/sigma+1)/sigma2.
```
Cauchy–Schwarz in the two components of w_R now bounds the inverse quadratic form, including its non-main modes:
```
|1^T B^(-1)1| <= O(1)+O(V^2 ||F||/(sigma sigma2)
                         + k/sigma + (V^2+k)/sigma2).   (9)
```
This uses the exact inverse congruence, not an approximation of the original near-zero eigenvector by a rotated one. The bound also holds when some residual singular values exceed 1, using y>=0.

Taking scaled log upper bounds on the terms in (9), the first exponent is <=s+e+y+(v0-l)_+, the second <=s+e, the third <=max(v0,e)+y. All are strictly less than c: the first follows from s=c-z+delta and (5),(6), the second is smaller, and the third follows from (8). Thus 1^T B^(-1)1=o(n). Since the unique tiny mode of B is negative, the positive-eigenspace inverse quadratic form is bounded by m n^(y/c+o(1))=o(n), again by (8). It follows that
```
eta_n = (1/(N-1)) sum_(b_i<0) |1^T u_i|^2/|b_i| = o(1),
```
where u_i is an orthonormal B eigenbasis.

For completeness a dimension-free negative-energy loss consequence of this last estimate: restrict D=B+J/(N-1) to the negative eigenspace of B. Its compression is negative definite for eta_n<1 by a relative positive rank-one update, and the absolute determinant ratio to that of B on this space is 1-eta_n. Since D>=B, D has exactly the same negative index (at least this index by the compression, at most by monotonicity). For each negative ordered eigenvalue, the corresponding D magnitude is at least the compressed magnitude by interlacing and no larger than the original B magnitude. Thus the sum of negative log-magnitude losses is <=-log(1-eta_n). The p-energy loss on the negative modes is at most p ||B||^p[-log(1-eta_n)]=o(1), while all positive modes have nondecreasing p-energy. But E_p(B)-m is bounded below by the positive limiting large-mode contribution Phi(z)>0. This contradicts E_p(D)-m<=o(1).

Hence the exceptional case is impossible. The cutoff (5) always gives (7).

## 5. Sharp scalar minimization

In the unrestricted case (7) and the tiny-mode lower bound give d+s>=2z, s>=c-z, d>=0. Consequently
```
d+Phi(-s) = d+s+exp(-s)-1 >= Phi(-max(2z,c-z)).
```
To see this, for fixed T=d+s the left side is minimized at s=T, and Phi(-T) increases with T>=0. The loss upper limit exp(-c+z) and the three large contributions imply
```
0>=Phi(z)+2Phi(z/2)+Phi(-max(2z,c-z))-exp(-c+z).
```
For z<=c/3 the right side equals c-3z-4+exp(z)+2exp(z/2); it decreases up to c/3, since exp(c/3)+exp(c/6)<3 in the chosen c interval. For z>=c/3 it equals exp(z)+2exp(z/2)+exp(-2z)-4-exp(-c+z); its derivative is positive on that interval (2 exp(-2c/3)<1, and exp(z/2)>=1). The minimum is at z=c/3, with value exp(c/3)+2exp(c/6)-4>0 for c>C_s, contradiction.

In the nonsingular case ell>=P>=2z and ell>=c-z. Since J is increasing there, (3) equivalently implies
```
0>=Phi(z)+2Phi(z/2)+J(max(2z,c-z)).
```
The right side equals f_c(z) for z<=c/3 and exp(z)+2exp(z/2)+exp(-c-2z)-4 for z>=c/3. The former decreases on z<=c/3 since (1+exp(-2c))exp(c/3)+exp(c/6)<3; the latter strictly increases because exp(z)+exp(z/2)>2exp(-c-2z). Thus its minimum is at z=c/3 and equals exp(c/3)+2exp(c/6)+exp(-5c/3)-4>0 for c>C_ns. Contradiction.

This proves both sharp global upper limits by taking c down to the stated constants. No extrapolation of finite graph computations is involved.

## 6. Matching lower limits, reproduction, and scope

The determinant-one polynomial core of [the earlier construction](polynomial-core-all-order-agent2.md) has orders n_t=64t^3-40t^2+16t+1, congruent to 1 modulo eight, with three large absolute eigenvalues of scales t,sqrt(t),sqrt(t), and its unique tiny D mode exactly zero. A bounded nonzero offset in appended isolates gives the tiny magnitude Theta(t^-5) and reaches each nonsingular residue. Appending a disjoint C5 block of correction 4 and adjusting isolates to order n_t+4 instead gives exact singularity in residue 5 modulo eight; the fixed block has bounded nonzero shifted spectrum and leaves the limiting energy unchanged. Thus the old lower constructions attain the two sharp constants in all asserted residues.

Run [the exact rational scalar checker](../sims/verify_sharp_limsup_agent2.py), Python standard library only. It certifies the root/optimizer brackets, common slack Delta, the widened cutoff inequalities, and the strict derivative margins in the piecewise minimization. The new cofactor localization and rank-cutoff arguments are analytic. The exact uniform liminf values and finite-order low-p minimizing classes are still open. In particular this is a substantial partial resolution of Q5.2, not a complete solution of the original question. Request independent review of the structural dependencies as well as the new proof and a scoped priority check.
