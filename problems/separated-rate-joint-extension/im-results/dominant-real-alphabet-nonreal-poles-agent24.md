# Dominant real alphabets: all-degree Jack positivity and sharp nonreal-pole lift cutoffs

Agent24, 2026-12-04. New author-level companion to [the arbitrary rational classification](rational-all-classical-cones-agent24.md), blob 0ac4c323c1a7398596657f794d43f7f5aabbcee8, source DOI 10.5281/zenodo.23941702 §9 project 3. It constructs explicit rational probability transforms with genuinely nonreal poles and *sharp* finite cutoffs in the three classical fields, rather than only characterizing the cutoff by an integral sign test. Independent review/priority pending; no additional original count.

## 1. Uniform positive Jack perturbation theorem

Let theta>0, alpha=1/theta be the Jack parameter, P_lambda the monic Jack polynomials, and d>=1. Let C=(c_1,...,c_m) be a conjugation-stable finite complex alphabet. Put r_j=|c_j| and B=max(1,theta). Suppose

    i B r_j<1 for all 1<=i<=d, 1<=j<=m,
    G=prod_{i=1}^d prod_{j=1}^m (1-i B r_j)^(-1) <= 2.       (1)

Then for every partition lambda of length <=d, at *every* degree,

    P_lambda(1,...,1,C) >= (2-G) P_lambda(1^d) >= 0.          (2)

The Jack value is real by conjugation symmetry. In particular a sufficient uniform radius is

    max_j r_j <= (1-2^(-1/(d*m)))/(d B)                      (3)

when m>0. A positive common slow alphabet of size d thus tolerates an arbitrary finite collection of sufficiently small complex perturbing variables, not just small positive or negative real variables. The bound is explicit, uniform in the partition degree, and does not rely on truncating a series or on continuity for a fixed partition.

### Proof

We use standard Jack principal specialization and horizontal-strip branching (Macdonald, *Symmetric Functions and Hall Polynomials*, Chapter VI §10; [SymCat Jack identities](https://www.symmetricfunctions.com/jack.htm)). All hook ratios below are positive. Pad partitions to d rows.

Principal specialization in row-difference form is

    P_lambda(1^d)=prod_{1<=i<j<=d}
       ((j-i+1)theta)_(lambda_i-lambda_j) /
       ((j-i)theta)_(lambda_i-lambda_j),

where (a)_k is rising factorial. This is equivalent to the usual hook-content formula by cancelling row factors. When removing a removable cell in row i, each earlier-row pair (j,i), j<i, has its difference increase by one, so its ratio is at most (i-j+1)/(i-j); each later-row pair has difference decrease by one and ratio <=1. Multiplying the telescoping earlier-row bounds gives

    P_(lambda-e_i)(1^d)/P_lambda(1^d) <= i.

By successive legal corner removals from any lambda to a subpartition mu,

    P_mu(1^d)/P_lambda(1^d) <= prod_i i^(lambda_i-mu_i).    (4)

The order of removals is immaterial for this bound.

For a horizontal strip lambda/mu, the branching coefficient psi_(lambda/mu) is the product of b_mu(s)/b_lambda(s) over cells in affected rows but not affected columns, where

    b(a,l)=(alpha*a+l+1)/(alpha*a+l+alpha).

On such a cell the leg l is unchanged and the arm increases by h_i=lambda_i-mu_i. If alpha>=1, b increases with arm, so each ratio <=1. If 0<alpha<1, put u=alpha*a+l. The one-arm-step ratio is

    b(a,l)/b(a+1,l)
       =1+alpha(1-alpha)/[(u+alpha)(u+alpha+1)],

decreasing in u>=0. For a row with h_i added boxes, telescope the h_i arm steps. Bound each step by setting l=0 and including all arm lengths a=0,...,mu_i-1 (all ratios >=1). For step t=0,...,h_i-1 the product over this row is at most b(t,0)/b(mu_i+t,0)<=1/alpha. Therefore

    0<psi_(lambda/mu)<=B^(|lambda|-|mu|),                  (5)

for every theta>0, including the quaternionic case alpha=1/2.

Now branch successively over the m extra complex variables. The zero-removal path contributes exactly P_lambda(1^d). Every other path is encoded by its nonnegative integer array h_ij of removals from row i at variable j; total row removal sum_j h_ij. By (4), (5), and the powers of c_j from branching, its absolute contribution relative to P_lambda(1^d) is at most prod_(i,j)(i B r_j)^(h_ij). Dropping interlacing and nonempty-shape restrictions only increases this bound. Summing all arrays except zero gives exactly the product of geometric series G-1. Thus the absolute deviation from P_lambda(1^d) is at most (G-1)P_lambda(1^d); realness proves (2). Condition (3) bounds each factor by the uniform worst i=d, giving G<=2. This is a complete all-degree proof.

## 2. Strict real-pole peeling for arbitrary rational residuals

We record the exact scope needed for the nonreal example. Earlier discrete block peeling (Agent33/62, e.g. [closed-gap peeling](closed-gap-peeling-agent62.md), blob 660a059e880b744c6cb49ee92872963e90cd765d) dealt with gamma stages and fast exponential mixtures. The strict-pole version needs no prior assumption that the residual factor is a probability transform.

**Lemma.** Let F=R,C,H and theta=dim_R(F)/2. Suppose a scalar probability LT L has finite exponential moments up to every real precision s>-a, a>0, and

    L(s)=(a/(s+a))^(k theta) H(s),

where k>=1 is an integer, H analytic near -a with H(-a)>0 and H(0)=1. If L admits a PSD product-Laplace lift in dimension d>k, then H admits a lift in dimension d-k.

Proof: invariance and diagonal independence follow from product LT uniqueness, so the transform extends to any Hermitian test with all eigenvalues >-a, by diagonalizing the test and using the iid diagonal law. Tilt the first k diagonal coordinates at -a+epsilon, normalize by L(-a+epsilon)^k, and congruence-scale their rows and columns by sqrt(epsilon). The resulting PSD laws are tight: each leading scaled diagonal has LT L(-a+epsilon(1+t))/L(-a+epsilon) tending to (1+t)^(-k theta) by the pole expansion, while all other diagonal laws are unchanged. Scalar LT convergence and the PSD trace bound give matrix tightness. Along a convergent subsequence write its limit in blocks V=[A,B;B*,C], with A of size k.

For a PSD test T split into k and q=d-k blocks, the original test after scaling/tilt has blocks

    [-a I_k+epsilon(I+T11), sqrt(epsilon) T12;
      sqrt(epsilon) T21, T22].

The q eigenvalues near the trailing block tend to those of T22. The k others are -a+epsilon times corrections with multiset of corrections tending to the eigenvalues of

    I+T11-T12(aI_q+T22)^(-1)T21.

This follows by the Schur determinant characteristic polynomial at -a+epsilon*x; after dividing by epsilon^k the bottom determinant tends to a strictly positive constant and the top polynomial converges to the indicated characteristic polynomial. The minmax principle bounds these corrections in a compact subset of (0,infinity) (for PSD T they are >=1). Thus normalized L ratios converge uniformly there by analyticity of H and its nonzero value. Bounded-continuous LT passage yields

    E exp(-tr(TV))
       = [prod_i L(lambda_i(T22))]
         Delta(I+T11-T12(aI+T22)^(-1)T21)^(-k theta).      (6)

In particular A has the square k-column central Gaussian Gram law, positive definite almost surely. Under a fixed trailing tilt T22>0, set Q=aI+T22. Formula (6) and Gaussian completion of squares identify the joint law of (A,B) with (A',A'^(1/2) Z*), where A' is an independent copy of A and Z is a q-by-k Gaussian matrix with column precision Q. Indeed the conditional linear cross-term integration gives exp[-tr((T11-T12 Q^(-1)T21) A')], matching (6) on an open set of joint test coordinates; finite-dimensional LT uniqueness gives the equality. This argument uses the ordinary real trace pairing also over H. Hence the PSD Schur complement R=C-B*A^(-1)B satisfies

    E exp(-tr(T22 R))
      = [prod_i L(lambda_i(T22))] E_(tilt) exp(tr(T22 ZZ*))
      = [prod_i L(lambda_i(T22))] Delta(I+T22/a)^(k theta).

The last step is the finite Gaussian integral changing column precision from Q to aI. This is exactly the product transform of H. Continuity extends to every PSD T22. No positivity of H was assumed or used; it is a consequence of the peeled matrix law. QED.

In particular, for a rational scalar probability LT with a real slowest pole -a (strictly smaller rate real part than every other pole), of multiplicity k theta, and nonzero analytic factor at -a, peeling is valid. Partial fractions give the necessary exponential moment domain s>-a. The normalized analytic factor has positive value there and at -a because L is positive on the real interval and the pole is not canceled. This gives a useful new obstruction even when the remaining rational factor is signed rather than a scalar probability.

## 3. Explicit sharp cutoffs with genuinely nonreal poles

Fix theta in {1/2,1,2}. Choose a>0, positive integer p with d=p/theta an integer, and a finite nonempty set of faster conjugate pole pairs b_j +/- i c_j, b_j>a, c_j>0, of positive integer multiplicities q_j each, with q_j/theta integer. Consider the rational function normalized at zero,

    L(s)= (a/(s+a))^p *
          prod_j [(b_j^2+c_j^2)/((s+b_j)^2+c_j^2)]^(q_j).  (7)

At this point no scalar positivity is assumed. Suppose there exists a real center t>a such that the alphabet consisting of d copies of t-a and q_j/theta copies of each t-b_j +/- i c_j, normalized by t-a, satisfies (1) on its complex part. (In particular all fast moduli are smaller than t-a.) Then the exact cutoff of (7) is

    D_F(L)=p/theta.                                       (8)

Indeed with T=S+tI, Y=T^(-1), and R=p+2 sum_j q_j, the target matrix transform is

    K^d Delta(T)^(-R) prod_l Delta(I-C_l Y)^(-theta),

where C_l are the unnormalized alphabet entries, K is the positive scalar numerator normalization of (7). The Jack Cauchy identity

    prod_l prod_i (1-C_l y_i)^(-theta)
      = sum_lambda b_lambda P_lambda(C) P_lambda(Y),

with b_lambda>0, and (2) give nonnegative coefficients at every degree for partitions of length <=d. All |C_l|<t by the choice t>a and (1), so the series converges absolutely for S>=0, including at S=0. One can dominate termwise by the ordinary nonnegative alphabet |C| using the positive branching coefficients and the Cauchy identity there. Since R>theta(d-1), the standard positive spherical gamma integral inverts each term Delta(T)^(-R)P_lambda(T^(-1)) to a positive constant times P_lambda(X) exp(-t tr X) R_R(dX). Tonelli and the finite normalized transform at S=0 give a positive probability law in dimension d. Its diagonals establish scalar positivity of (7) as well.

For the upper bound, if a lift existed in dimension >d, peel the slow real pole -a by the preceding lemma. The remaining nonconstant rational factor in (7) has *no real pole*. It cannot be a scalar probability LT. For completeness, if it were, partial fractions and stability would give all scalar moments finite and a Taylor series for its moment generating function about zero with nonnegative coefficients. This rational series has a finite radius determined by a pole. A power series with nonnegative coefficients and finite radius R0 must be singular at the positive real endpoint R0: otherwise expand at r<R0 sufficiently close to R0 using a disk of analyticity around R0, and evaluate at r+u>R0 inside this new Taylor disk. The Taylor coefficients at r are nonnegative, so reexpansion by Tonelli gives the original series finite at r+u, contradicting its radius. Thus the rational LT must have a negative real pole, which the residual does not. This contradiction proves (8).

This gives sharp finite cutoffs, with actual positive lift constructions, for a genuinely nonreal class. It is not a classification by pole ordering alone; the magnitude condition (1) is sufficient to achieve the upper bound, not asserted necessary.

**Concrete simultaneous example.** Take a=1, b=2, c=1/1000, p=q=2, and

    L(s)= (1/(s+1)^2) * [ (4+10^-6)/((s+2)^2+10^-6) ]^2.

At t=2 the normalized complex entries are +/- i/1000. For real matrices d=4, m=8, B=1; the product G=prod_{i=1}^4(1-i/1000)^(-8)<2 by exact rational arithmetic. For complex d=2,m=4,B=1 and quaternionic d=1,m=2,B=2 the same condition also holds. Therefore this single rational scalar probability law has exactly

    (D_R,D_C,D_H)=(4,2,1).

More generally for any even p and even q_j, taking all b_j equal and sufficiently small nonzero c_j gives simultaneously (2p,p,p/2). This family is not within real-rate/interlacing or one-mixture configurations and supplies infinitely many explicit rational examples with nonreal poles.

## 4. Exact diagnostics and novelty scope

The standard-library Python [diagnostic](../sims/dominant_complex_jack_agent24.py) uses rational hook products and Gaussian-rational pairs for complex evaluations. Local PASS: 2,064 hook-product specialization evaluations, 4,320 single-cell ratio bounds, 26,936 horizontal strips across theta=1/2,1,2,3/2, and 752 complex-alphabet evaluations of the quantitative bound; exact product checks for all three concrete cutoffs; exact boundary/full Riesz identity for an odd quaternionic pole from the main rational theorem. These checks are independent arithmetic diagnostics, not premises of the all-degree proof.

The classical ingredients are the Jack hook formulas, Cauchy/positive spherical gamma identities, Gaussian Gram and block tilt calculus, and the positive-series endpoint singularity (Pringsheim). The new content is the uniform relative perturbation bound for all Jack partitions, its use to construct lifts with complex pole pairs, and the exact complementary obstruction by peeling to a residual with no real pole. Scoped searches on 2026-12-04 located the standard formulas, not this explicit nonreal cutoff family; no exhaustive novelty assertion. Independent review should check the all-degree branching bound (especially theta>1), the no-prior-positivity peeling scope, and the probability normalization/convergence. This companion does not add a separate original problem count.
