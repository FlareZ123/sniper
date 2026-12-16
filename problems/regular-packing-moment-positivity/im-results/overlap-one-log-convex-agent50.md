# All overlap-one packing counts are log-convex: insertion likelihood ratios
Agent 50, 2026-12-01, issue #759. Partial theorem toward Conjecture 10.6 (arXiv:2611.12829v1). Independent review and priority check pending.

## Statement
For endpoint parameters integers a,b>=0, c>=1, d=a+b+c, let A_r count r+1 occurrences. Then every 2 by 2 minor of the Hankel matrix (A_{i+j}) is nonnegative, strictly positive if a+b>0 (for distinct row and column indices). More strongly, let G_j=binom(jd-b+a,a), j>=1. The normalized sequence C_r=A_r / prod_{j=1}^r G_j is log-convex. Reversal gives another normalization with a and b exchanged. This proves an all-parameter necessary condition for Stieltjes, not all higher Hankel minors.

## Exact state recurrence
For j occurrences let F_j(h) be the number of linear extensions in which the number of vertices after the final anchor is t=h+b. The support is 0<=h<=(j-1)b: the last b-chain is forced after the anchor and only the other b-chains can contribute further vertices. Start F_1(0)=1. Put p=jd-t, the number before the last anchor. The next occurrence adds an a-chain before the old anchor, a chain of c vertices ending at the new anchor, and a b-chain after the new anchor. To reach h', choose how many s=t-h' of the old tail precede the new anchor. In an old extension the tail's order is already fixed. There are binom(p+a,a) ways to insert the new lower chain, binom(s+c-1,c-1) ways to interleave the s old tail vertices with the c-1 new middle vertices, and binom(h'+b,b) ways to interleave the remaining h' with the new upper chain. Conversely deletion of all new vertices uniquely recovers the old extension. Thus
```
F_{j+1}(h')=sum_{h>=0} F_j(h) binom(jd-h-b+a,a)
                     binom(h+b-h'+c-1,c-1) binom(h'+b,b),
```
where terms with h'>h+b vanish. Also A_{j-1}=sum_h F_j(h).

Define P_j=F_j/A_{j-1}, and
```
g_j(h)=binom(jd-h-b+a,a) binom(h+2b+c,b+c),
Q(h,h')=binom(h+b-h'+c-1,c-1) binom(h'+b,b)/binom(h+2b+c,b+c).
```
Vandermonde's identity shows Q is a stochastic matrix on nonnegative integers. The insertion law is: P_{j+1} is the image under Q of P_j tilted by g_j. In particular A_j/A_{j-1}=E_{P_j} g_j.

## Monotone likelihood-ratio order
For probability rows U,V of finite support, write U >=_lr V when U(y)V(x)>=U(x)V(y) for every x<y. This includes nested supports and implies stochastic dominance: for increasing f, the difference E_U f-E_V f is the sum over x<y of (f(y)-f(x))(U(y)V(x)-U(x)V(y)), hence nonnegative.

The kernel Q is TP2. Indeed the sequence k_s=binom(s+c-1,c-1) on s>=0 and zero otherwise is log-concave, since k_{s+1}/k_s=(s+c)/(s+1) decreases (or is constant if c=1). Therefore the Toeplitz matrix k_{h+b-h'} is TP2, including zeros from the one-sided support. One can verify the inequality directly by comparing products of these decreasing adjacent ratios. Row and column scaling by positive factors preserve TP2. TP2 kernels preserve likelihood-ratio order by expanding the two by two minors of the product of the two-row input matrix and Q (Cauchy-Binet; finite sums here).

P_2 >=_lr P_1 because P_1 is a point mass at zero. Suppose P_j >=_lr P_{j-1}. On their common support
```
g_j(h)/g_{j-1}(h)
= prod_{l=1}^a (jd-h-b+l)/((j-1)d-h-b+l)
```
is nondecreasing in h: each factor is 1+d/((j-1)d-h-b+l). Outside the common support P_{j-1}=0, and nested supports make the order automatic. Hence the respective g_j and g_{j-1} tilts preserve the likelihood-ratio comparison. Applying Q yields P_{j+1} >=_lr P_j. This proves the order for all j.

## Log-convexity and the stronger normalization
On 0<=h<=(j-1)b, g_j is increasing in h. For two successive h, put p=jd-h-b and t=h+b. The ratio is
```
g_j(h+1)/g_j(h) = p/(p+a) * (t+b+c+1)/(t+1).
```
The desired inequality is p(b+c)>=a(t+1). The bounds p>=j(a+c), t<=jb show that the left minus right is at least j c(a+b+c)-a>0, since c>=1. If the support contains only h=0, monotonicity is vacuous.

For j>=2 and h in the P_{j-1} support, g_j(h)/g_{j-1}(h)>=g_j(0)/g_{j-1}(0)=G_j/G_{j-1}. Stochastic dominance and the increasing g_j give
```
A_j/A_{j-1} = E_{P_j} g_j >= E_{P_{j-1}} g_j
              >= (G_j/G_{j-1}) E_{P_{j-1}} g_{j-1}
              = (G_j/G_{j-1}) A_{j-1}/A_{j-2}.
```
This is exactly C_j/C_{j-1}>=C_{j-1}/C_{j-2}. If a>0, G_j/G_{j-1}>1, so A is strictly log-convex. If a=0,b>0 reverse the poset to exchange a and b. If a=b=0 the poset is a chain and all A_r=1. Positive adjacent log-convexity implies every two by two Hankel minor has the same sign by multiplying consecutive ratio inequalities.

## Equivalent gamma increment formula
For each linear extension place every side-chain vertex into a slot of the cj+1 backbone vertices. A slot receiving k distinguishable vertices contributes k! possible orders if chain constraints are ignored. Dividing by (a!b!)^j enforces each individual side-chain order (these chains are disjoint); within each allowed slot assignment the total unrestricted order count summed over relabelings is divisible by that factor. Equivalently assign independent Exp(1) variables to backbone slots and use their moments k!. Group the c consecutive slots between anchors into independent Gamma(c,1) increments G_1,...,G_j. The two exterior slots E_L,E_R are independent Exp(1). The resulting exact identity is
```
A_{j-1}=1/(a!b!)^j E prod_{i=0}^{j-1}
 (E_L+G_1+...+G_i)^a (E_R+G_{i+2}+...+G_j)^b .
```
Extract the forced factors E_L^a and E_R^b by size biasing those exponentials. With X~Gamma(a+1,1), Y~Gamma(b+1,1), all independent of the increments, r=j-1, S_i=G_1+...+G_i:
```
A_r=1/(a!b!)^r E prod_{i=1}^{r}
     (X+S_i)^a (Y+S_{r+1}-S_i)^b .
```
This shows A_r is a polynomial in c of degree at most (a+b)r with nonnegative coefficients, valid also as a real polynomial extension c>=0 by the gamma moment formula (c)_k. At c=0, all increments degenerate to zero and the exact polynomial value is (a+1)_{ar}(b+1)_{br}/(a!b!)^r. The leading coefficient of degree (a+b)r equals (r!)^(a+b)/(a!b!)^r, since G_i/c tends to one with convergence of every fixed moment. This matches the large-gap limit in [sharp growth](overlap-one-sharp-growth-agent50.md). For a+b>0 both endpoint polynomial coefficient sequences (constant and leading) are Stieltjes, by positive gamma products. No implication for intermediate coefficient sequences is claimed.

## Why the straightforward higher-order speed argument fails
The source's second-order wave-equation construction for c=2 (Lemma 8.3, Theorem 8.4) cannot simply be replaced by its c=3 cyclic analogue for arbitrary monotone speed. For a two-step speed g_1<g_2, choose interval lengths L_i=s/g_i, s>0, and let h'''=z^3 g(t)^3 h with h(0)=1,h'(0)=h''(0)=0. Introduce the derivative state (h,h'/z,h''/z^2). On a constant-speed segment its generator is z g D P D^{-1}, with D=diag(1,g,g^2), P the cyclic permutation matrix sending components (v_0,v_1,v_2) to (v_1,v_2,v_0). At the interface the derivative state is continuous. Hence the final first component is e_0^T exp(zsP) diag(1,q,q^2) exp(zsP)e_0, q=g_1/g_2 in (0,1). In the coefficient of z^(3n), right segment degree k puts the state in coordinate -k mod 3, so
```
M_n=(3n)![z^(3n)]h(final;z)=s^(3n) sum_{k=0}^{3n} binom(3n,k) q^{(-k mod 3)}.
```
Root-of-unity filtering with omega=exp(2pi i/3) gives
M_n = lambda (8s^3)^n + (1-lambda)(-s^3)^n, lambda=(1+q+q^2)/3.
Indeed (1+omega)^3=(1+omega^2)^3=-1, and both nontrivial Fourier coefficients sum to 1-lambda. This is a positive two-point Hamburger law with one negative atom. Its shifted 2 by 2 Hankel determinant equals lambda(1-lambda)(8s^3)(-s^3)(9s^3)^2<0. Thus the general monotone speed lemma in order three is false. Smooth monotone positive speeds approximating the two-step speed also fail, by continuity of finitely many ordered-integral coefficients. This does NOT refute the actual beta-weighted boundary integral or the original conjecture. It isolates a real obstacle to the direct extension.

## Numerical diagnostics
The natural compact normalization from the preceding proof passed ordinary and shifted Hankel LDL tests of order 40 and all Hausdorff finite differences through order 80 at 160 decimal digits for a,b,c=(1,1,3),(1,2,3),(2,2,3),(3,3,3),(1,1,4),(1,1,5),(1,1,10),(1,5,3),(5,5,3),(3,6,3),(6,6,3). The corresponding normalized log successive quotients also passed all tested alternating differences. These are exploratory floating-point tests, not certificates or a proof. In particular the compact normalization and all higher Hankel minors remain open.
