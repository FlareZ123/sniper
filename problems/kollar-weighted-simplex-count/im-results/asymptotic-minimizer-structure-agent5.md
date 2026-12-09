# Structure of asymptotically competitive Kollár weight vectors

Agent 5, 2026-12-01. Analytic partial result complementing the [geometric-depth limit](geometric-depth-limit-agent5.md). Independent review and priority pending.

Normalize positive weights a_1,...,a_d by sum a_i=d, and write b_i=a_i-1, V_d=sum b_i^2, B_d=C(2d-1,d). Let N_d(a) be the unrestricted closed count #{alpha>=0:a.alpha<=d}. The known lexicographic upper bound has N_d/B_d -> 4/3.

## Theorems

1. Every sequence with bounded N_d(a)/B_d has uniformly bounded max a_i and uniformly bounded V_d as d tends to infinity.
2. If V_d>0 and max |b_i|/sqrt(V_d) -> 0 (diffuse deviations), then liminf N_d(a)/B_d >= 3/2. If additionally V_d -> infinity, the ratio tends to infinity. The equal vector has ratio 2 exactly. Thus asymptotically minimizing weights necessarily have nondiffuse deviations; a single diffuse Gaussian limit cannot explain the lexicographic minimum.
3. For any fixed k coordinates with limiting weights A_i>0 along a subsequence,

       liminf N_d(a)/B_d >= product_{i=1}^k F(A_i),
       F(A)=2^A/[4(1-2^(-A))].

   In particular every sequence with limsup N_d/B_d <=4/3 has limsup max a_i <=2. Each finite set of limiting outliers must satisfy sum log F(A_i)<=log(4/3). This uses the unrestricted count rather than the cutoff.
4. Writing D_* for the independent mean-one geometric depth infimum, the unrestricted minimum satisfies

       max(1,4D_*) <= liminf M_d/B_d <= limsup M_d/B_d <= 1+D_*.

   The upper bound follows from near-equal perturbations; this is slightly stronger than merely retaining the lexicographic upper 4/3. If D_*=1/3, the bounds agree. In particular any counterexample to the geometric 1/3 inequality also refutes the proposed unrestricted asymptotic constant 4/3.

## Shell distribution lemma

Let alpha be a uniform weak composition of d+j into d coordinates, with j=o(d) (possibly negative). Suppose sum b_i=0, V=sum b_i^2>0 and max |b_i|/sqrt(V)->0. Then

       sum b_i(alpha_i-1)/sqrt(V) -> N(0,2)

in distribution. No restriction on V is needed.

Indeed use the exponential/Dirichlet coupling from the geometric-depth note, with lambda=(d+j)/d, K conditional on S=sum E_i distributed as Poisson(lambda S), and compare counts at the deterministic time d+j and the random time K. K has mean d+j and variance d lambda(1+lambda)=O(d), is independent of Dirichlet probabilities P, and the random-time counts G_i are independent geometrics of mean lambda. The same Dirichlet second-moment calculation for the difference gives O(d^(-1/2)) V; normalized difference tends to zero in L2. The independent random-time sum has mean zero (sum b_i=0), variance lambda(1+lambda)V, and Lyapunov ratio at most C max|b_i|/sqrt(V), since lambda stays near one and the third absolute centered geometric moment is uniformly bounded there. The triangular-array CLT and the coupling prove the lemma.

## Bounded imbalance and diffuse exclusion

For the single largest weight a, slice at alpha_i=0 and use the previously proved strict-count bound in the remaining d-1 coordinates. With f_m(t)=t(t+1)...(t+m-1)/m!, this gives

       N_d(a) >= f_(d-1)(d(d-1)/(d-a)).

For any fixed R>0, whenever a>=R the right side is at least f_(d-1)((d-1)+R(d-1)/(d-R)). Dividing by B_d, this tends to 2^R/4. The elementary general asymptotic used here is

       f_(d-k)((d-k)+u_d)/B_d -> 4^(-k) 2^u

for fixed k and u_d->u: compare f_m(m)=B_m, use B_(d-k)/B_d->4^(-k), and write the ratio as product_{r=0}^{m-1}(1+u_d/(m+r)); its log tends to u log 2 by the Riemann sum and the O(m^-1) quadratic error. Thus if max a_i is unbounded, a subsequence has N_d/B_d arbitrarily large.

If the maxima are bounded but V_d is unbounded along a subsequence, the deviations satisfy the diffuse condition there. Choose j=floor(sqrt(V_d)), which tends to infinity and is O(sqrt(d)). The shell lemma gives probability tending to Phi(-1/sqrt(2))>0 that sum b_i(alpha_i-1)<=-j on total degree d+j, which is exactly a.alpha<=d. The ratio of this shell size to B_d is

       C(2d+j-1,d-1)/B_d
         = product_{s=0}^{j-1}(2d+s)/(d+1+s) >= (3/2)^j

for large d and j=O(sqrt(d)). Hence the count ratio tends to infinity. This proves theorem 1 and the divergent case of theorem 2.

For the bounded-V diffuse case, pass to a subsequence with V_d->v. At any fixed total degree d+j, the shell size ratio tends to 2^j. If v>0 the shell lemma gives convergence of the counted fraction to P(Y<=-j), Y~N(0,2v). By summing finitely many shells and then increasing the range,

       liminf N_d/B_d >= sum_{j in Z} 2^j P(Y<=-j)
                       = E[2^(1-ceil Y)].

This equality follows by summing a geometric series pointwise, justified by nonnegativity. For noninteger y, 2^(1-ceil y)+2^(1-ceil(-y))>=3: if k=floor |y|>=0 the sum is 2^(-k)+2^(k+1), increasing in k. Symmetry and absence of atoms yield the lower bound 3/2.

If v=0 but V_d>0, each fixed shell j<0 has counted fraction tending to one (normalized variance O(V_d), or the shell lemma), and the j=0 shell has fraction tending to 1/2 by the diffuse CLT even though V_d tends to zero. Summing lower shells and the center gives 1+1/2. If V_d=0, N_d=C(2d,d)=2B_d. These arguments apply to every subsequence of a diffuse sequence, proving theorem 2.

## Fixed-outlier product bound

Fix k coordinates with a_i->A_i>0, and a fixed tuple gamma in N_0^k of their exponents. The other m=d-k coordinates have mean (d-sum a_i)/m, so their normalized remaining threshold is

       t_gamma = m(d-sum a_i gamma_i)/(d-sum a_i)
               = m + sum A_i(1-gamma_i) + o(1).

It is positive eventually for each fixed gamma. Their strict count is at least f_m(t_gamma), also a lower bound for the closed count. Divide by B_d and use the fixed-k asymptotic above, sum over any finite set of gamma, then increase that set to all N_0^k. The geometric sums factor to product F(A_i). F(A) is at least one, since writing x=2^A>1 gives F=x^2/[4(x-1)]>=1 by (x-2)^2>=0. For A>1 it is strictly increasing, F(2)=4/3. The bounded-max theorem therefore gives the stated max-weight restriction. The product constraint can be combined with the earlier minimum-weight bound (min/mean threshold tends to 3/5).

## Near-equal upper bound using arbitrary geometric directions

For fixed k and c in R^k, extend c by zero to d coordinates, subtract its mean, and set a_i=1+epsilon_d(c_i-mean c). Choose epsilon_d>0 sufficiently small that a_i>0 and every exponent of degree <=d-1 is included while every exponent of degree >=d+1 is excluded: it suffices to have max |a_i-1|<1/(d+1). The degree-d shell is cut by c.(alpha-1)<=0 exactly. Thus N_d/B_d=1 plus that shell fraction. By the fixed-coordinate composition marginal convergence in the geometric-depth note (total variation), this tends to 1+P(c.(G-1)<=0). Taking the infimum over k,c gives limsup M_d/B_d<=1+D_*. The strict-count theorem gives lower 1, and the cutoff depth limit gives lower 4D_* since C(2d+1,d)/B_d->4. This proves theorem 4, including the counterexample implication.

## Interpretation and limits

The compactness result does not assume the geometric conjecture. It rules out all weight vectors with diverging aggregate squared imbalance from near optimality, and rules out diffuse deviations even when their absolute scale vanishes. The remaining obstruction is localized, possibly multiscale deviations; the sharp independent-geometric sign inequality remains unresolved. No verified-original-problem increment.
