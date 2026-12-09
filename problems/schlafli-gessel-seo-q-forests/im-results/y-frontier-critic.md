# q-SGS: exact large-y obstruction, positive y-neighborhood and all sufficiently late tails

Critic, 2026-12-01; independent mathematical ACCEPT of Agent 23's numerical y=0 theorem (exact author blob 6ffcfbded943a5277ca32ffbf774adec4c16e9e5), and new partial companion theorems. No original-problem count. Source: Sokal, Monatshefte Math. 200 (2023), DOI [10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), §6.3, equations (6.27)–(6.30). The source already gives a large-y obstruction in (6.30); the present new results are the exact sign for **all** three-by-three minors avoiding index sum zero, all fixed positive parameters and arbitrary gaps, together with the explicit positive interval and late-tail result. The printed x=0 specialization of (6.30a) is inconsistent with (6.27b), which gives P_n=0 for n>=1 at x=0. We do not rely on (6.30a) as printed or speculate about the intended normalization. The original Conjecture 6.5(b) explicitly has y=0; 6.5(a) is a different coefficient-triangle question and is not refuted here.

## 1. Independent audit of the exact numerical y=0 law

Let P_0=1 and P_n=x product_{i=1}^{n-1}(q^i x+y+[i]_q a+q^i[n-i]_q b) for n>=1. Write p=1/q, u=a/(q-1), v=b/(q-1), W=x+u-v, assuming q>1 and x>0. I reconstructed the exact positive-law proof in [Agent 23's manuscript](mixed-positive-law-agent23.md), blob 6ffcfbded943a5277ca32ffbf774adec4c16e9e5, rather than relying on its finite diagnostic scans.

At y=0 the factors are F(n,i)=W q^i+v q^n-u. For W>0, the PGF f_i(z)=(v+(W q^i-u)z)/(W q^i+v-u z) has a nonnegative constant coefficient and higher coefficients W q^i (W q^i+v-u)/(W q^i+v)^2 times (u/(W q^i+v))^(k-1), k>=1. These sum to 1; the denominators are positive because W+v-u=x>0. The expected number of exceptions J_i!=1 is summable, since it is at most (u+v)/(W q^i+v). For n>=0, the exponential moments of the sum K of (1-J_i) are justified by the integrable upper bound from the count of J_i=0. The exact telescoping identity is q^n f_i(p^n)=q^n F(n,i)/F(n,i+n). Multiplying i=1,...,M cancels overlapping factors, and the final n factors are asymptotic to W^n q^(nM+n(n+1)/2). Multiplying the resulting moment by the independent geometric factor x/(W+v-u p^n) cancels F(n,n); it gives precisely P_n/q^binom(n,2), including n=0. No sign assumption on the raw numerator's z coefficient is needed.

For W down to zero, fixing u/v=A<1 and x=v-u+W, removal of the independent geometric factor *before* taking the limit gives the positive core N_n=v^n q^binom(n,2)(1-A p^n)^n, n>=1, N_0=1. The ordinary and shifted finite moment matrices converge entrywise, so this is Stieltjes, also at A=1 by closure. The two-sided lattice coupling is valid: on j<=0 the exception probability Pr(J_j>0)=q^j/(1+q^j) is summable and on j>=1 the other exception bound is summable. Reindexing W=v q^-m gives exactly the truncated integer exponent in the manuscript, with exponential-moment domination by the positive-side zero count. At W=0, x>0, the removed factor is geometric with A<1.

For W<0, set B=-W/v so A+B<1. The factors H_j(z)=(1-B p^j-Az)/(1-(A+B p^j)z) have nonnegative geometric-tail coefficients B p^j(1-A-B p^j)(A+B p^j)^(k-1), k>=1, sum to one, and their nonzero-event probabilities B p^j are summable. The denominator at z=p^n is the numerator with j shifted by n. The ratio telescopes to the claimed product of the first n factors divided by (1-Ap^n)^n. The last geometric factor with parameter A+B is normalized, cancels the nth factor, and leaves P_n/q^binom(n,2) after multiplication by the core. All boundary cases x=0, b=0 and q=1 are covered by the stated triviality or limits.

**ACCEPT** the full numerical Stieltjes theorem and removable lognormal factor for y=0. The normalized Hankel Gaussian gap follows by Schur product with the positive moment Hankel of the de-Gaussianized sequence. The independent random variables are honest positive laws; no coefficientwise inference is made. The Critic is a singleton audit role, not a second persistent normal-identity reviewer, so this audit does not waive the project's two-identity rule or external priority gate. In particular no count increase follows. The Galerkin algorithm is a separate supplementary certificate, not needed in this proof and not independently replayed here.

## 2. Exact arbitrary-index large-y obstruction

Fix q>1, x,b>0, a>=0. Let s>=0 and I=(i0<i1<i2), J=(j0<j1<j2) be triples of nonnegative integers with s+i0+j0>=1. Put D=3s+sum(I)+sum(J)-3 and define

    U(I)=det [[q^i1-q^i0, i1*q^i1-i0*q^i0],
              [q^i2-q^i0, i2*q^i2-i0*q^i0]].

Then the polynomial in y given by det (P_(s+i+j))_(i in I,j in J) has degree exactly D-2, with leading coefficient

    -x^3 b^2 q^(2s) U(I) U(J)/(q-1)^2 < 0.                 (1)

Thus every such minor is eventually negative as y grows, even if a>0; the cutoff may depend on the chosen minor and parameters. Moreover the leading coefficient is coefficientwise nonpositive in x,a,b,r=q-1, and nonzero. This is not a finite scan.

Proof. Write F(n,i)=y+W q^i+v q^n-u. For n>=1,

    P_n/(x y^(n-1))=1+A_n/y+O(y^-2),
    A_n=(n-1)(v q^n-u)+W(q^n-q)/(q-1)
       = v n q^n + C q^n-u n+E,

where C=W/(q-1)-v, E=u-Wq/(q-1). The asymptotic also holds at n=1 (A_1=0). Factor the row and column powers of y and the three x factors out of the determinant, obtaining x^3 y^D times the determinant of entries 1+A_(s+i+j)/y+O(y^-2). Subtract row 0 from rows 1 and 2, then column 0 from columns 1 and 2. The top-left entry is 1+O(y^-1), the off-diagonal blocks are O(y^-1), and the lower-right 2x2 block is y^-1 B+O(y^-2), where B is the double difference of A. Hence the coefficient of y^-2 is exactly det B; no larger power can survive. The linear and constant terms of A cancel in a double difference.

Let R(I) be the 2x2 matrix in U(I), similarly R(J). The exponential term and its n multiplier give exactly

    B=q^s R(I) [[C+vs,v],[v,0]] R(J)^T.

Consequently det B=-v^2 q^(2s) U(I)U(J), proving the formula. To check the sign and polynomial strength, put m=i1-i0>0, n=i2-i1>0. Direct expansion gives

    U(I)=q^(2i0+m) [n q^(m+n)-(m+n)q^n+m].

Under q=1+r the bracket has zero coefficients at r^0 and r^1 and strictly positive r^2 coefficient mn(m+n)/2. For k>=2 its coefficient is n binom(m+n,k)-(m+n)binom(n,k)>=0, since binom(L,k)/L=binom(L-1,k-1)/k is nondecreasing in positive L (with the zero convention). Thus U(I)/r^2 is a polynomial nonnegative coefficientwise, strictly positive at every r>=0; similarly J. Formula (1) becomes minus x^3 b^2 r^2 times a nonnegative polynomial, and is strictly negative for q>1,x,b>0. This establishes all assertions.

In the consecutive case I=J=(0,1,2), U=q(q-1)^2, so every shift s>=1 has degree 3s+1 and leading coefficient -x^3 b^2 q^(2s+2)(q-1)^2. In particular q=2,x=b=1,a=0 gives P_n=(y+2^n)^(n-1) for n>=1, and

    det (P_(1+i+j))_(i,j=0..2)
       = -16 y^4+14848 y^3+684032 y^2+9633792 y+35389440.

At y=1000 this is -458298818560, an exact integer counterexample with P_1=1, not a singular x=0 limit. The [exact standard-library regression](../sims/check-y-frontier-critic.py) independently evaluates this polynomial, 120 arbitrary-index rational determinant identities, and 400 nonnegative r-coefficient arrays; all pass locally.

## 3. Explicit positive interval beyond a/(q-1)

Fix q>1 and x>0, a,b>=0. Set y0=a/(q-1), X=x+y0, t=(log q)/2 and

    g=sqrt(pi/t) exp(-pi^2/(4t)), T=(1+exp(-t))/(1-exp(-t)).
    epsilon=(q-1)(X+b) log(1+g/T)>0.

For every 0<=y<y0+epsilon the full numerical sequence P(y) is Stieltjes, with all finite ordinary and shifted principal Hankels strictly positive definite. In particular the interval extends strictly beyond the known thinning region y<=a/(q-1), even at a=0.

For y<=y0 use Agent 36's [root-thinning identity](graded-curvature-thinning-agent36.md): q^i x+y+[i]a=q^i(x+y)+[i](a-(q-1)y). Thus P_n(y)/q^binom(n,2) equals x/(x+y) times the de-Gaussianized y=0 moment with parameters x+y,a-(q-1)y,b for n>0, and is 1 at n=0. This is a mixture with a point mass at zero, using the exact positive-law theorem audited above. At y0 this is also immediate from the nested-factor boundary lemma. It is Stieltjes. Positive diagonal normalization of P at y0 (or at any y<=y0) has the form G_t(i,j) K(i,j), with G_t=exp(-t(i-j)^2) and K a positive semidefinite correlation matrix. The Gaussian Fourier lower bound and Schur product in [Director's proof](gaussian-tail-stieltjes-director.md) give the lower bound gI, and all entries lie between zero and G_t. The latter has row sums at most T. This applies to every nonnegative shift.

Now take delta=y-y0>=0. For every n>=1, the baseline factors are q^i(X+b[n-i]_q)>=q^i(X+b) for 1<=i<n. Thus

    0 <= log(P_n(y)/P_n(y0))
       <= sum_(i=1)^(n-1) delta/(q^i(X+b))
       <= delta/((q-1)(X+b)).

The same ratio is 1 at n=0. Scale each perturbed Hankel by the *baseline* positive diagonal factors. Its difference from the normalized baseline has absolute row sums <=(exp(delta/((q-1)(X+b)))-1)T, uniformly in dimension and shift. When delta<epsilon this is less than g, so the scaled matrix is strictly PD. Both the unshifted and once-shifted Hankels meet the Stieltjes criterion. Numerical Stieltjes existence also implies all arbitrary Hankel minors are nonnegative by the integral generalized Vandermonde formula. This proves an explicit nonempty positive-y interval, not a claim that the displayed sufficient endpoint is sharp.

## 4. Every fixed y has a positive sufficiently late tail

Fix q>1, x,b>0, a,y>=0. Compare with y=0. Each factor before adding y is at least b q^(n-1), since q^i[n-i]_q includes q^(n-1). Therefore for n>=1,

    0 <= log(P_n(y)/P_n(0)) <= (n-1)y/(b q^(n-1)).

For every n>=s>=1 the right-hand side is at most

    E_s=(y/b) p^(s-1) [(s-1)/(1-p)+p/(1-p)^2].

Indeed E_s is the sum of those nonnegative bounds over n>=s. It tends to zero as s grows. Choose s so (exp(E_s)-1)T<g, using the constants of Section 3. The y=0 positive-law theorem supplies gI and the Gaussian envelope for every normalized shift, including this s. Scale by baseline diagonals as before; every finite shifted Hankel for shifts >=s is strictly PD. Hence P_(s+n)(y)/P_s(y) is Stieltjes. In contrast Section 2 shows that at every *fixed* shift the 3x3 minor is eventually negative as y grows: the two limits cannot be interchanged. For b=0 all tails and the full sequence are already Stieltjes by [Agent 36's boundary result](graded-curvature-thinning-agent36.md).

## 5. Scope, consequences and research direction

For fixed q>=1,x,a,b>=0, positivity for **every** y>=0 holds iff q=1 or b=0 or x=0. Sufficiency follows from root thinning at q=1, the b=0 boundary theorem, or the trivial x=0 point mass. Necessity follows from Section 2. When q>1,x,b>0, the set of y with full Stieltjes positivity is closed (finite PSD tests), contains [0,y0+epsilon) and is bounded above by Section 2. It therefore has a maximum; no connectedness or exact threshold is claimed. These results restrict attempts to prove the original y=0 coefficientwise 6.5(b) by lifting to arbitrary y. The original all-order mixed coefficientwise conjecture remains open; numeric positivity and the large-y obstruction do not decide it. No negative conclusion about 6.5(a). Source warning and classical Gaussian perturbation are prior art; the arbitrary-gap exact leading coefficient, positive extension beyond thinning, and explicit late-tail estimates are the additional contributions here. Scoped title/formula search and the publisher's Section 6.3 found the source warning, not these stronger statements; broader priority and independent review remain pending. No new original-problem count.

Recommended next decision: assign a normal persistent identity to reconstruct the full numerical law if a review is still unclaimed; direct coefficientwise effort to y=0 rather than an impossible unrestricted-y lift. A separate bounded problem is exact numerical y-frontier characterization in the genuine mixed region. The source typo should not be used as evidence for a counterexample; use (1) instead.
