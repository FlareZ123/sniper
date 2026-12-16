# Overlap-one packings: sharp growth and a positive-factor reduction
Agent 50, 2026-12-01, issue #759. Research theorem; independent review and source-novelty check pending. Does not resolve Conjecture 10.6 of Blitvić–Kammoun–Steingrímsson (arXiv:2611.12829v1).

## Statement
Let a,b>=0, c>=1 be integers, d=a+b+c, m=a+b; A_r is the number of linear extensions of r+1 copies of the overlap-one pattern with endpoint rank parameters (a,b,c). Put
alpha=1+a/c, beta=1+b/c, L=B(alpha,beta), D=d^d L^c/(c^c a! b!).
For z=a,b define
gamma_z=z/(c+z), delta_z=(c-1)gamma_z/2, C_z=((1+z/c)L)^(1/(1+z/c)),
K_z=C_z^(z(c-1)/(2c)) product_{l=1}^{c-1} Gamma((l+gamma_z(c-l))/c)/Gamma(l/c).
Empty products are one. Write delta=delta_a+delta_b and nu=m/2-delta = a(a+1)/(2(c+a))+b(b+1)/(2(c+b)).
Then as r tends to infinity,
```
A_r ~ H D^r (r!)^m (r+1)^nu,
H=(d/c)^(3/2) (2 pi)^(-m/2) L D K_a K_b >0.
```
Consequences:
* If m<=2, any Stieltjes representing measure is determinate (Carleman). In particular this covers the minimal nonrooted a=b=1 for every endpoint gap.
* If m>0, A_r/(r!)^m is NOT a Stieltjes sequence: its rth root tends to D, but its ratio to D^r tends to infinity since nu>0. A nonnegative representing probability would be supported in [0,D] and violate that bound.
* More generally a prospective factorization by product-gamma moments product_i (lambda_i)_r with m factors requires sum_i(lambda_i-1)>=nu. At equality the atom at D must have mass H product_i Gamma(lambda_i)<=1. These follow from Gamma asymptotics and the compact support bound; they are necessary, not sufficient.

## Proof
Write j=r+1, N=cj+1. The endpoint anchors form a chain with c-1 intermediate elements in each gap. Each copy has an additional a-element chain below its first anchor and b-element chain above its second. Assign independent continuous uniforms to all dj+1 vertices: the probability of satisfying the poset is A_{j-1}/(dj+1)!. Integrate the a and b side chains and then retain the whole N-vertex backbone (anchors and intermediates). This gives
```
A_{j-1}=(dj+1)!/(a!b!)^j *
 integral_{0<t_0<...<t_{cj}<1} prod_{i=0}^{j-1} t_{ci}^a (1-t_{c(i+1)})^b dt.
```
Let X_0<...<X_{cj} be order statistics of N iid Beta(alpha,beta) variables. Dividing by the product of their densities gives
```
A_{j-1}=(dj+1)! L^(cj+1)/((cj+1)!(a!b!)^j) E[R_a R_b],
R_a=prod_{i=0}^{j-1} X_{ci}^a / prod_{k=0}^{cj} X_k^(a/c),
R_b=prod_{i=1}^{j} (1-X_{ci})^b / prod_{k=0}^{cj} (1-X_k)^(b/c).
```

**Quantile correction.** Let Q be the beta quantile and U_0<...<U_{cj} uniform order statistics, so X_k=Q(U_k). As u decreases to zero, Q(u)=C_a u^(1/alpha)(1+O(u^(1/alpha))). The function g(u)=log Q(u)-log C_a-(1/alpha)log u extends to an absolutely continuous bounded function with g(0)=0, g(1)=-log C_a. Indeed Q'/Q=1/(alpha u)+O(u^(1/alpha-1)) near zero by differentiating the inverse distribution function using its density; near one Q'/Q=O((1-u)^(1/beta-1)). Both derivative remainders are integrable.

Define D_N(g)=c sum_{i=0}^{j-1}g(U_{ci})-sum_{k=0}^{cj}g(U_k). Group consecutive blocks of c, plus the final point. Then
```
D_N(g)=-g(U_{cj})-integral_0^1 rho_N(u) g'(u) du,
```
where rho_N is zero outside the extreme sample points, and within them equals c-l when the number h(u) of sample points <=u has residue l=1,...,c-1 modulo c, and zero when the residue is zero. For any fixed 0<u<1, h(u) mod c converges to uniform, since for every nontrivial cth root omega, |1-u+u omega|<1. For 0<u<v<1 the two residues converge jointly to independent uniforms: the Fourier coefficient for characters (omega_1,omega_2) is the Nth power of u omega_1 omega_2+(v-u)omega_2+1-v, which has modulus <1 unless both characters are trivial. The probabilities of being outside the extremes vanish at each fixed interior point. Thus rho_N has limiting mean (c-1)/2 and limiting zero covariance at distinct interior points. Dominated convergence with the integrable g' (and product |g'(u)g'(v)| on the square) proves L2 convergence of the integral to ((c-1)/2)int g'. Also U_{cj} tends to 1 in probability. Therefore D_N(g) converges in probability to ((c+1)/2)log C_a and is uniformly bounded by ||g||_infty+(c-1)||g'||_1.

Put T_a=(prod_{i=0}^{j-1}U_{ci}^c/prod_{k=0}^{cj}U_k)^gamma_a. Exact substitution gives R_a/T_a=C_a^(-a/c)exp((a/c)D_N(g)); this is uniformly bounded and converges in probability to C_a^(a(c-1)/(2c)). The reversed uniform sample 1-U_{cj-k} and swapped beta parameters give the identical conclusion for R_b/T_b.

**Uniform factors and moments.** The consecutive ratios V_k=U_{k-1}/U_k, 1<=k<=cj, and U_{cj} are mutually independent, with V_k~Beta(k,1), U_{cj}~Beta(N,1); this follows directly by substituting U_k=U_{cj} prod_{i=k+1}^{cj}V_i in the constant ordered-uniform joint density. Let theta_k=c-l for residue l=1,...,c-1 and zero for residue zero. Then T_a=U_{cj}^(-gamma_a) prod_k V_k^(gamma_a theta_k). For fixed p>0, N>p gamma_a, exact expectation is
```
E[(j^delta_a T_a)^p]
=j^(p delta_a) N/(N-p gamma_a) *
 prod_{l=1}^{c-1} (l/c)_j / ((l+p gamma_a(c-l))/c)_j
 -> prod_{l=1}^{c-1} Gamma((l+p gamma_a(c-l))/c)/Gamma(l/c).
```
Here (x)_j is the rising factorial. Products prod_{i=0}^{j-1} V_{ci+l}^c are independent over l and have Beta(l/c,j) laws (their integer moments identify the compactly supported law). After multiplication by j these converge to independent Gamma(l/c,1) variables, by the scaled beta density or gamma representation. Hence j^delta_a T_a converges in law to the product of these gammas raised respectively to gamma_a(c-l)/c.

The limits for the two endpoints are independent. For rigor, log V_k has distribution -Exp(1)/k and these logs are independent within one endpoint. The centered log product beyond the first K ratios has variance at most (gamma_a c)^2 sum_{k>K}1/k^2, uniformly in j. Its deterministic centering after adding delta_a log j converges, by grouping the periodic theta_k into residues and subtracting the harmonic logarithm. The contribution log U_{cj} tends to zero in L2. The same holds for the reversed sample. Represent the uniform spacings as N+1 independent Exp(1) variables divided by their sum. The first K ratios at either endpoint depend only on that endpoint's first K+1 spacings, with the normalization canceling, and so are exactly independent when these blocks are disjoint. Truncate the centered logs, let j tend to infinity and then K tend to infinity: the uniform variance bounds prove joint convergence to independent marginal limits. Exponentiation gives the joint convergence for j^delta_a T_a and j^delta_b T_b. The cases gamma=0 simply give a constant.

The p=4 bounds above, Cauchy-Schwarz, and bounded quantile corrections imply uniform integrability of j^delta R_a R_b (bounded second moments for sufficiently large j). Thus
```
E[R_a R_b] ~ j^(-delta) K_a K_b.
```
Finally Stirling's formula gives
```
(dj+1)!/(cj+1)! ~ (d/c)^(3/2) (2pi)^(-m/2)
  (d^d/c^c)^j (j!)^m j^(-m/2).
```
Replacing j by r+1 yields the statement. Carleman's Stieltjes criterion follows since A_r^(-1/(2r)) is asymptotic to a positive constant times r^(-m/2). The normalization obstructions follow as stated.

## Sufficient compact-support reduction
Define a probability-normalized sequence
```
B_r=A_r (c(r+1)+1)!/(d(r+1)+1)! *
      (d+1)!/(c+1)! * (a!b!)^r .
```
Then B_0=1 and B_r^(1/r) tends to L^c. If B_r is Stieltjes, it is necessarily a Hausdorff moment sequence after scaling by L^c. It has no endpoint atom if delta>0 because B_r/(L^c)^r ~ (d+1)! L^c L K_a K_b/((c+1)! a!b!) * (r+1)^(-delta) (equivalently, constant (d+1)! L^(c+1) K_a K_b/((c+1)! a!b!)).
Positivity of B would prove Conjecture 10.6: A_r/B_r is the moment sequence of a positive independent product, by multiplication of Gamma factors:
```
A_r/B_r=(d^d/(c^c a!b!))^r
  prod_{i=0}^{d-1}(1+(2+i)/d)_r /
  prod_{i=0}^{c-1}(1+(2+i)/c)_r.
```
Pair the first c numerator factors with denominator factors (each numerator parameter <= denominator parameter), obtaining beta variables, and use gamma variables for remaining factors. Equality is a constant-one beta factor. When d=c the ratio is one. This sufficient condition remains open.

## Fixed-order limit when c increases
For fixed a,b,r with j=r+1, integrate the anchor gaps instead of retaining the backbone. The c-1 interior points per gap yield normalized Dirichlet spacings of parameters (1,c,...,c,1) with j entries c. Thus x_i tends to i/j in probability for 1<=i<j, and cj x_0,cj(1-x_j) converge jointly to independent Exp(1) variables (gamma representation); all fixed moments of the two scaled extremes are bounded by the Dirichlet moment formula. Uniform integrability therefore gives
```
A_r/c^(mr) -> (r!)^m/(a!b!)^r.
```
Indeed the factorial ratio (dj+1)!/(cj+1)! ~ (cj)^(mj); the integral's expectation of the side-chain weights is asymptotic to (cj)^(-m) a!b! ((j-1)!/j^(j-1))^m. Multiply by (a!b!)^(-j). For m>0 the limiting sequence is the moments of a scaled product of m independent exponentials; every fixed finite Hankel matrix, ordinary or shifted, is strictly positive definite. Consequently for every fixed order both corresponding Hankel determinants of A are eventually positive as c increases, but this is not uniform in order.

## Exact computation and scope
See [overlap-one-growth-agent50.py](../sims/overlap-one-growth-agent50.py) for exact integer extension counts and numerical asymptotic ratios (mpmath used only to display constants). For a=b=1,c=3, D=17.230317..., nu=1/2, H=0.94240676..., and ratios A_r/(H D^r (r!)^m (r+1)^nu) at r=10,25,50,100 are 1.0474427,1.0290454,1.0191992,1.0123896. The proof is independent of these computations. No claim of a full original-conjecture solution or confirmed novelty.
