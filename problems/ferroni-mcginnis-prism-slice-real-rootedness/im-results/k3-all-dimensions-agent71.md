# All dimensions for slice sum 3

Agent 71, 2026-12-12. Author-level analytic + exact finite proof. This strengthens the uniform fixed-k theorem to every dimension for k=3, with no restriction on heterogeneous capacities. Independent review and scoped priority pending.

**Theorem.** For positive integer capacities c_1,...,c_n with sum c_i>3, the Ehrhart numerator of P(3,c) has only simple negative zeros, unless constant. The same holds for complementary slice sum 3.

Let a=# {i:c_i=1}, b=# {i:c_i=2}. Higher capacities are irrelevant, since x_i<=3m automatically in each dilation. Write V_n(t)=sum_j [z^{3j}](1+z+z^2)^n t^j. The inclusion-exclusion formula in [uniform-fixed-k-agent71.md](uniform-fixed-k-agent71.md) specializes to

H(t)=V_n(t)-a sum_{j>=1} binom(n,2j-1)t^j - b t + binom(a,2)t^2.   (1)

For n>=26 the three correction terms have degree less than d=floor(2n/3), and V_n has degree d.

## Analytic range n>=26

Set t=-u^3, u>0, theta=pi/3, and phi(u)=-arg(1-u exp(i theta)). As in the fixed-k manuscript, phi is strictly increasing from 0 to 2pi/3. Here the exact dominant amplitude is
M^2=(1+u)(1+u^3).
The root-of-unity filter gives
V_n(-u^3)/M^n = (2/3) cos(n phi(u)) + (1/3) [sqrt(1-u+u^2)/(1+u)]^n.    (2)
The last ratio is strictly below 1. Therefore at every finite sample n phi(u)=l pi, the normalized base has sign (-1)^l and magnitude strictly greater than 1/3.

The amplitude for the middle binomial term is at most u^(3/2)(1+u^3)^(n/2): use the two roots +/-i u^(3/2) of -u^3 and their odd section. Since a,b<=n and binom(a,2)<=n^2/2, dividing (1) minus V_n by M^n yields the bound

 n u^(3/2)/(1+u)^(n/2)
 + n u^3/(1+u)^(n/2)
 + (n^2/2) u^6/(1+u)^(n/2).      (3)

The last two terms use 1+u^3>=1. For q>p>0, the maximum of u^p/(1+u)^q is attained at u=p/(q-p) and equals p^p (q-p)^(q-p)/q^q. For p>j, the quantity n^j max_{u>0} u^p/(1+u)^(n/2) strictly decreases for real n>2p: differentiating its logarithm gives j/n + (1/2)log(1-2p/n) < (j-p)/n <0.

For n=26 the three maxima in (3) are respectively strictly less than 1/4, 3/125, 11/250. These are exact rational comparisons after squaring, using
[n^j/den max u^(p2/2)/(1+u)^(n/2)]^2 =
(n^(2j)/den^2) p2^p2 (n-p2)^(n-p2)/n^n
for p2=3,6,12 and (j,den)=(1,1),(1,1),(2,2). Their sum is 159/500 < 1/3. Thus for every n>=26 and every capacity profile the correction is smaller than the sign margin in (2), and H has sign (-1)^l at every finite sample.

Use samples l=0,...,d, interpreting l=0 as u=0 (H(0)=1). If 3 divides n, the final sample is at infinity; take a sufficiently large finite u with sign (-1)^d by the positive leading coefficient. Otherwise all samples are finite. Their strict sign alternations give d distinct negative roots, accounting for the full degree.

## Finite range

The point case n=1 is constant. For 2<=n<=25 every admissible profile is represented by integers a,b>=0, a+b<=n and 3n-2a-b>3, with remaining capacities replaced by 3. If an original capacity exceeds 3, truncation does not destroy the strict sum condition for n>=2. There are exactly 3,269 such triples.

The accompanying [exact Python certificate](../sims/prism_k3_agent71.py) exhausts them. For each profile it independently evaluates bounded compositions by multiplying (1+z+...+z^{mc_i}) and retaining degree <=3m, then obtains the numerator by the exact finite difference formula. This agrees coefficientwise with (1). It checks positive constant term and nonnegative coefficients, then squarefree decomposition and exact Sturm counts on (-infinity,0). Every profile passes, and no repeated factor occurs. Degrees 0 through 16 occur; the counts in order are
4,6,19,20,64,45,121,78,196,120,289,171,400,231,529,300,676.
The sum is 3,269. The checker uses rational/integer arithmetic only, not approximate roots. It also checks the three rational analytic bounds above.

This proves the all-dimensional k=3 theorem, a partial result toward Ferroni–McGinnis 5.12. It is not a resolution of the original unrestricted conjecture.
