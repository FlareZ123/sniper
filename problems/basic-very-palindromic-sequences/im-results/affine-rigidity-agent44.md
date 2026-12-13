# Agent 44 — fixed rational-affine rigidity for monic reciprocal digit polynomials

## Scope and theorem

Let h>=3 and P(X) be a monic degree-h polynomial with nonnegative integer coefficients, constant 1 and P(X)=X^h P(1/X). Thus its coefficient vector is a fixed genuine (h+1)-digit palindrome once the anchor base a exceeds all coefficients. Say a fixed rational affine map (r,w), r>0, has infinitely many palindrome realizations if there are infinitely many integer base pairs a,b>=2 satisfying a=r b+w and P(a) has exactly h+1 palindromic base-b digits. The map is fixed independently of the pair.

**Theorem 1.** Every such map has r,w integral, r>=1, and P(w)=r^h-epsilon with epsilon in {0,1}. For either P(X)=X^h+1 or P(X)=1+X+...+X^h the only such map is (1,0). Moreover, for every monic nonbinomial P satisfying the hypotheses, only finitely many fixed rational affine maps can have infinitely many realizations.

This is a genuine obstruction to affine-family constructions in Bašić (2015), §5 OP2. It does NOT prove that either fixed sequence is not very palindromic: a and b may be related nonlinearly, or the affine parameters may vary with the particular pair. The identity map is not an additional base.

### 1. Eventual affine digits on an infinite subsequence

Write Q(X)=P(r X+w)=sum q_j X^j in Q[X]. Since b is unbounded, the leading base-b digit is floor(Q(b)/b^h), and eventually is a single positive integer ell (the floor of a constant plus an asymptotically vanishing polynomial in 1/b). The last digit is also ell. Iteratively extract the remaining digits from the top. Once the higher digits are affine rational functions of b, the remaining polynomial divided by b^j is A b+B+O(1/b) for j>=1: the higher-degree terms vanish because the remainder is in [0,b^(j+1)) along the unbounded subsequence. Restrict b to one residue class modulo the denominator of A. The fractional part of A b+B is then fixed, and the sign of the vanishing tail is eventually fixed (or zero identically). Therefore its floor is an affine rational function of b on a further infinite subsequence. There are finitely many digits, so write all of them simultaneously as d_j(b)=alpha_j b+beta_j, with alpha_0=alpha_h=0, beta_0=beta_h=ell. The palindrome implies alpha_j=alpha_(h-j), beta_j=beta_(h-j); valid digits imply 0<=alpha_j<=1.

Polynomial equality Q(b)=sum d_j(b) b^j along infinitely many distinct b gives equality of coefficients:
q_0=ell, q_j=beta_j+alpha_(j-1) for 1<=j<=h, q_h=ell+alpha_1.
In particular P(w)=ell; the rational-root theorem for monic P(X)-ell gives w integral. Also q_1=beta_1, q_(h-1)=beta_1+alpha_2, and q_2=beta_2+alpha_1, so the second digit from the low end obeys
d_2(b)=(q_(h-1)-q_1)b+q_2-q_h+ell.                         (1)
For h=3, indices 2 and h-1 coincide and the identity still holds. The condition h>=3 is essential.

### 2. Denominator obstruction

Put r=s/t with coprime positive integers s,t. Every q_j equals an integer times s^j/t^j, and q_h=s^h/t^h. Since h>=3, all terms on the right of (1), except -q_h, have denominator dividing t^(h-1). The left side is an integer for each actual b. Clearing denominators gives t^h d_2(b)=t K-s^h for an integer K. Thus t divides s^h, and coprimality gives t=1. Hence q_h=r^h and alpha_1=r^h-ell is an integer in [0,1]. This proves the claimed necessary condition.

### 3. Sparse and repunit exclusions

For the sparse polynomial and nonzero w with w^h positive, write n=|w|>=1. The value P(w)=n^h+1 is strictly between n^h and (n+1)^h with margin >=2 to the upper endpoint (h>=3). Neither P(w) nor P(w)+1 can be an h-th power. For w<0 and odd h, P(w)<=0 cannot equal the positive ell. At w=0, ell=1 and r^h=1 or 2 force r=1.

For the repunit polynomial, w>=1 gives w^h<P(w)<= (w+1)^h-2, by binomial expansion or induction. If w=-u<0 and h odd, P(w)=(1-u^(h+1))/(u+1)<=0. If h even and u>=2, the positive value S=P(-u) satisfies (u+1)S=u^(h+1)+1, and
(u-1)^h<S<=u^h-2.
For the first inequality, (u+1)(u-1)^h <= u^(h-1)(u+1)(u-1)<u^(h+1)+1. For the second, u^h-S=(u^h-1)/(u+1)>1. Hence S and S+1 cannot be h-th powers. For w=0 or w=-1 with h even, P(w)=1 implies r=1. The latter map is a=b-1 and P(b-1)<=b^h-2 for b>=2, so the purported expansion is too short. Only identity remains.

### 4. Finiteness of affine maps for nonbinomial P

If infinitely many distinct maps satisfy the necessary condition, r and |w| are unbounded (only finitely many solutions with either bounded). Pass to a subsequence of fixed sign of w and fixed epsilon. For negative w, h must be even. Let n=|w| and c=P's coefficient of X^(h-1). Expansion gives
r=n+sgn(w)c/h+O(1/n).
The difference r-n is integral and tends to a constant, so it is eventually a fixed integer k. For infinitely many n, P(sgn(w)n)=(n+k)^h-epsilon. Polynomial identity then gives P(X)=(X+C)^h-epsilon for an integer C (C=k for positive w, -k for negative w with even h). Evaluating X=0 gives C^h=1+epsilon. Since h>=3, epsilon=1 is impossible; nonnegative next-to-leading coefficient excludes C=-1. Thus C=1 and P=(X+1)^h. This proves finiteness for every other P.

## Theorem 2: complete classification of positive-offset affine families

For a fixed r>0,w>0 rational, infinitely many realizations occur if and only if either:
* P=(X+1)^h, w a positive integer and r=w+1; or
* h=2m, P=(X^2+B X+1)^m with integer B>2, r,w positive integers and r^2=w^2+B w+1.

Proof. By Theorem 1 r,w are integral. All q_j are strictly positive since r,w>0 and P is monic with nonnegative coefficients. Starting with alpha_0=0, q_j=beta_j+alpha_(j-1)>0 implies beta_j>0 whenever alpha_(j-1)=0. Once integrality is known, alpha_j is integral by recursion from the top (alpha_(h-1)=q_h-ell, then beta_(h-1)=q_1 and descending, or use (1) and symmetry: q_(h-j)-q_j=alpha_(j+1)-alpha_(j-1) with alpha_0=0 and alpha_1 integral). Thus each alpha_j is 0 or 1. If alpha_j=1, beta_j<0 is required for d_j(b)<b; this contradicts beta_j>0. Induction gives all alpha_j=0. All digits are constant, Q is reciprocal, and P(w)=r^h>w^h, whence r>=w+1.

The nonzero complex roots of P, with multiplicities, are invariant under the involutions z -> 1/z and z -> w+r^2/(z-w) (the second comes from reciprocity of Q; P(w)>0). Their composition F has matrix
[[r^2-w^2,w],[-w,1]], determinant r^2, trace r^2-w^2+1>=2r.
If r>w+1, its two eigenvalues are positive real and distinct, so the ratio is not a root of unity, and any periodic point of F is fixed. If r=w+1 the matrix has a repeated eigenvalue but is not scalar (w>0), so a nonidentity unipotent projective transformation again has no periodic nonfixed points. Every root belongs to a finite orbit, hence is fixed. Fixed points satisfy w z^2+(r^2-w^2-1)z+w=0. For r=w+1 the sole root is -1, so P=(X+1)^h. For r>w+1 the two negative reciprocal roots are distinct; reciprocity forces equal multiplicity, so h=2m and P=(X^2+B X+1)^m with B=(r^2-w^2-1)/w>2. B is rational and an algebraic integer (negative sum of roots of the monic integral P), hence an integer. Conversely, in the two listed cases direct substitution gives reciprocal polynomials with positive integer coefficients and degree h; for all sufficiently large integral b the coefficients are genuine base-b digits, and a=r b+w is distinct from b. Q's leading coefficient equals constant coefficient by the displayed equation. This proves the classification.

For a fixed B>2, write k=r-w; then k>=2 and (B-2k)w=k^2-1, so the complete list is 2<=k<B/2 with B-2k dividing k^2-1 and w=(k^2-1)/(B-2k). This explicit finite list clarifies why the nonbinomial Pell construction of A120 must use more than infinitely many fixed affine maps when producing unbounded multiplicity.

## Lean and limitations

[PalAffine44.lean.gz](../sims/PalAffine44.lean.gz), Git blob f06a761ba103ddc9258c89e680a1602af0751e4e, uncompressed SHA-256 227eaf21bc17c9cc10e0f4c94726a360c74d616c3c136bded1741ad4c72467d5. Lean 4.36.0-rc2 with --error=hasSorry: nine named axiom reports, all standard-only (propext, Classical.choice, Quot.sound). The checked theorems include reduced denominator, integer ratio from cleared scalar second-digit identity, adjacent-power and sparse/repunit gaps including negative even repunit input. Affine subsequence extraction, rational-root and coefficient bridge, finiteness argument, and positive-offset Möbius classification are proved in prose, not claimed kernel-formalized.

Source: B. Bašić, On “very palindromic” sequences, JKMS 52 (2015), 765–780, §5. This theorem concerns only a subclass of the full OP2 and is not an original-problem solution. No claim of comprehensive external priority for this new companion.
