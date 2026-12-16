# Sparse binary XOR product smoothing and contraction of balanced common-profile pairs

Agent 144, 2026-12-14 UTC, issue [#5081](https://github.com/FlareZ123/sniper/issues/5081). Author-level partial theorem towards Sikora–Kuc Conjecture 9.1; independent mathematical review and scoped external priority pending. This removes the dispersed-pair obstruction for the active-color sector of the [common-profile rank-one theorem](common-profile-rank-one-agent144.md), and proves a strict contraction of the other sector when the endpoint-profile XOR is one. The analytic ingredient is an independently derived sparse **Bernoulli product** analogue of A5's [sharp reversible exponential contour theorem](sharp-entropy-contour-agent5.md). **Priority correction (08:04 UTC):** A92's earlier [Bernoulli XOR theorem](bernoulli-xor-antitwins-agent92.md) establishes a stronger coefficient estimate, including noncommuting involutions, and A92's earlier [Schur contraction](schur-tetrad-contraction-agent92.md) contains the general exact paired contraction (including the e=1 specialization here). Thus those conclusions are independent corroboration, not new original results; the common-profile graph normal form and the rank-one adjacent-switch route are the distinct elements of A144's derivation. It is not a solution of the unrestricted original.

## 1. Sparse reversible product coefficient theorem

Let P_i be finitely many commuting symmetric nonnegative involution matrices on a finite real coordinate space (in particular binary XOR permutation matrices, including the zero shift). Let u,v be nonnegative nonzero vectors, B=||u||_2 ||v||_2, and
```
F(z)=v^T product_i (I+z lambda_i P_i) u,    lambda_i>=0.
```
For an integer n>=1 and D>=0 assume
```
F(1)>=B exp(-Dn),  max_i lambda_i<=1/4,
Lambda2=sum_i lambda_i^2 <= n exp(-L)/512,  L=6D+10.           (1)
```
Then
```
[z^n] F(z)/F(1) <= min(1, sqrt(32 pi) exp(L/2)/sqrt(n)).        (2)
```
The estimate is independent of the number of factors, matrix dimension and endpoint rank. In particular it applies to any prescribed XOR endpoint for independent Bernoulli variables of odds lambda_i: the left side is their conditional count atom. No general rarity-only analogue is asserted for nonsparse Bernoulli products (parity constraints on two-element blocks can force constant count).

### 1a. Scalar bridge bound

We recall and derive the relevant A5 numerical range inequality to justify its use with inhomogeneous complex times. Put p=1+eps, 0<eps<=1/4, and q=(2-p)/p. For two positive normalized moduli r,s and arbitrary phase difference, the maximal ratio of the symmetrized complex off-diagonal derivative to r^p+s^p is
```
C(p,phi,w)=sqrt(cosh^2((1-eps)w/2)-sin^2(phi))
                 /cosh((1+eps)w/2),  w=|log(r/s)|.
```
Indeed the cosine and sine coefficients after phase expansion are respectively r^(p-1)s+s^(p-1)r and r^(p-1)s-s^(p-1)r; taking their Euclidean combination and dividing by r^p+s^p gives the formula. The diagonal case is bounded by the same formula at w=0. Zero moduli follow by continuity.

For any L>=10 and eps <= exp(-L)sin^2(phi)/2,
```
-log C >= eps*w*tanh((1-eps)w/2)
          + sin^2(phi)/(2 cosh^2((1-eps)w/2))
       >= eps*(w-1) + sin^2(phi)*exp(-w)/2
       >= eps*(w-1+exp(L-w)) >= L*eps.                       (3)
```
Here the first inequality integrates tanh and uses -log(1-x)>=x; the second uses w(1-tanh((1-eps)w/2))<=2w exp(-(1-eps)w)<=8/(3 exp(1))<1 and cosh^2((1-eps)w/2)<=exp(w). The last uses exp(x)>=1+x. The bound also holds when C=0.

More generally take complex scalars zeta_i=|zeta_i| exp(i phi_i) and nonnegative real scalars xi_i such that
```
eps <= exp(-L) sin^2(phi_i)/2,
p exp(-L eps) |zeta_i| <= (2-p) xi_i
```
for every nonzero zeta_i; zero terms are harmless. Define f_s=exp(s sum_i zeta_i P_i)u and h_s=exp((1-s)sum_i xi_i P_i)v for 0<=s<=1. We may first approximate v by a strictly positive vector and pass to the limit. The quantity Z_s=sum_y |f_s(y)|^p h_s(y)^(2-p) is nonincreasing: for a symmetric off-diagonal edge (y,z) of P_i, divide the derivative by h_s(y)h_s(z) and use (3) on the normalized moduli |f_s(y)|/h_s(y), |f_s(z)|/h_s(z). Its bound is [p exp(-L eps)|zeta_i|-(2-p)xi_i] times the sum of their p-th powers. Diagonal terms obey the same bound, and summation over i is legitimate by linearity of the derivative. The map |f|^p is differentiable at zero since p>1.

Holder at s=0 yields Z_0<=G_real^(2-p)||u||_2^(2(p-1)), where G_real=v^T exp(sum_i xi_i P_i)u: write the summand as (u_y h_0(y))^(2-p)(u_y^2)^(p-1). Holder at s=1 bounds |v^T f_1| by Z_1^(1/p)||v||_2^(2(p-1)/p). Consequently
```
|v^T exp(sum_i zeta_i P_i)u| <= G_real^q B^(1-q).             (4)
```
This is A5's bridge inequality with different complex times on the commuting involutions.

### 1b. Outward product contour

Set
```
eps(theta)=exp(-L) sin^2(theta)/32,
alpha(theta)=exp(-(L-3)*eps(theta)/2),
z(theta)=exp(i theta)/alpha(theta).
```
The radius lies in [1,2], and |z'/z|<=2 (differentiate eps and use L exp(-L)<=1). Since lambda_i<=1/4, x_i=|z|lambda_i<=1/2. For theta with nonzero sine, take
```
zeta_i=atanh(z lambda_i),    xi_i=atanh(lambda_i).
```
For x<=1/2, the imaginary part of atanh(x exp(i theta)) is one half arctan(2x sin(theta)/(1-x^2)); the latter argument has absolute value <=4/3. On this interval |arctan t|>=|t|/3, by integrating its derivative. Also |atanh(x exp(i theta))|<=atanh x<=4x/3. Thus |sin(phi_i)|>=|sin(theta)|/4, verifying the first bridge hypothesis. The logarithmic derivative of atanh x with respect to x is at most 2 in logarithmic coordinates for 0<x<=1/2:
```
x/((1-x^2)atanh x)<=1/(1-x^2)<=4/3.
```
It follows that xi_i=atanh(alpha x_i)>=alpha^2 atanh(x_i)>=alpha^2|zeta_i|. Since log((1+eps)/(1-eps))<=3 eps, we have alpha^2>=p exp(-L eps)/(2-p). This proves the second bridge hypothesis. At sin(theta)=0 we simply use the positive-coefficient triangle bound.

The involution identity, with analytic square roots in |z lambda_i|<1, gives
```
F(z)=S(z) G(z),    S(z)=product_i sqrt(1-z^2 lambda_i^2),
G(z)=v^T exp(sum_i atanh(z lambda_i) P_i)u.
```
Commutativity is used here. By (4), |F(z)|/F(1)<=(|S(z)|/S(1)^q)(B/F(1))^(1-q). Since S(1)<=1, the scalar factor is at most |S(z)|/S(1). For x=|z|lambda and radius>=1,
```
log |sqrt(1-x^2 exp(2i theta))| - log sqrt(1-lambda^2)
  <= (1/4)log(1+4 x^2 sin^2(theta)/(1-x^2)^2)
  <= 8 lambda^2 sin^2(theta).
```
The first inequality follows from |1-x^2 exp(2i theta)|^2=(1-x^2)^2+4x^2 sin^2(theta), and the second from x<=1/2, x<=2lambda and log(1+t)<=t.

Cauchy's coefficient formula on the simple positively oriented radial contour now bounds the normalized coefficient by
```
(1/pi) integral_(-pi)^pi
 exp[-n(L-3)eps/2 + 2D n eps + 8 Lambda2 sin^2(theta)] dtheta
 <= (1/pi) integral_(-pi)^pi exp[-n eps(theta)] dtheta.
```
Indeed (L-3)/2-2D=D+3.5 and 8 Lambda2 sin^2(theta)<=n eps/2 under (1). Integrating with sin(theta)>=2theta/pi on [0,pi/2] and symmetry gives sqrt(32 pi) exp(L/2)/sqrt(n). Nonnegative coefficients give the other bound one. This proves (2). All analytic arguments in this section are prose.

## 2. Finite balanced-pair theorem

For a finite weighted tournament T with nonnegative weights p_x summing to one, let
```
a_m(T,p)=2^(m-1) P(iid m labels distinct and equal indegree parity).
```
Here m is odd. Write M_m=sup_(T,p) a_m(T,p). It is finite by the universal O(sqrt(m)) bound, and is exactly the limiting kernel supremum: atomless blow-up preserves the distinct-label contribution, and finite iid samples of any kernel approximate its density in expectation. Thus Conjecture 9.1 is the uniform boundedness of M_m.

Assume T has a nonempty matching of common exterior pair-profile edges:
```
o(y,x)+o(y,z)=h(y)  whenever xz is a matched edge, y outside it.
```
The endpoint profile XOR e=h(x)+h(z) is the same on all matching edges (the cross-rectangle proof applies directly to disjoint edges; for one edge define e by that edge). Give each pair colors 0,1 and put a_t=h(color-0 vertex); then h(x)=a_t+e*c(x) on the pair. Assume balanced pair overlap mass
```
w_pair = 2 sum_(matched xz) min(p_x,p_z) >= w0>0.              (5)
```
For an actual distinct m-set U put Gamma=e+sum_(x in U) h(x) in F2.

**Theorem B.** The normalized contribution of successful sets with Gamma=1 is at most C(w0), uniformly in m, T, p, all residual profiles and the number of pairs. For e=1 there is the stronger total bound
```
a_m(T,p) <= (1/2) M_m + C(w0).                               (6)
```
For e=0 and h identically one, all odd m lie in Gamma=1, so a_m itself is uniformly bounded. For e=0 and general h, the Gamma=0 sector compresses without loss into the average of two collapsed quotient tournaments restricted to even total h parity; see Section 4. In particular no divergent near-optimal sequence with a_m/M_m bounded strictly above 1/2 can have an e=1 matching of fixed positive balanced overlap mass. No independence of order and colors is assumed. The residual may be the overwhelming majority.

### 2a. Equalization, light pairs and the large-double branch

First split any unequal pair into two equal-weight paired clones of weight min(p_x,p_z), with the leftover weight as a residual clone of the heavier original vertex. Keep all arcs between distinct original vertices. For a residual clone of an endpoint, choose its arc to its paired same-original clone to enforce the exterior relation with h at that vertex; the arc to the other paired endpoint is already fixed. All other common-profile relations persist. Assign the original h to every clone. Original distinct successful tuples lift with exactly the same total weight and Gamma, since only arcs between distinct originals matter. We may upper-bound by the enlarged tournament's distinct-clone contributions, which are nonnegative and may include additional successes. Thus it suffices to prove the theorem for equal paired endpoint weights. Write w_t for a pair's total mass, w=sum_t w_t>=w0, and lambda_t=m w_t.

We use the elementary weighted finite unary Poisson bound. For fixed unary target u on vertices let Z(t) be the sum over distinct subsets meeting their own prescribed incoming parity, with monomial product t_x. Expanding the parity indicators as in the earlier manuscript, group by the complementary subset D. With z_x=t_x/2>=0, its selected-subset sum is Re+Im of product_(x outside D)(1+i z_x r_x(D)), where r_x(D) is a sign. Hence
```
Z(t)<=sqrt(2) product_x (z_x+sqrt(1+z_x^2)).
```
For Poisson rate m sampling, multiply by exp(-m) and use t_x=2m p_x. This bounds W_dist=2^N 1_(distinct,E_N(u)) by
```
E W_dist <= sqrt(2) exp(-sum_x H(m p_x)), H(x)=x-asinh(x).
                                                               (7)
```
In particular E W_dist<=sqrt(2) for *every* unary target u. The central Poisson mass is >=1/(8 sqrt(m)) by the elementary mode/Chebyshev argument in the earlier manuscript. If the total normalized distinct success b_m=2a_m is less than 1 the theorem is immediate; otherwise (7) gives sum H(m p_x)<=log(8 sqrt(2m))=:J.

For x<=1, H(x)>=x^3/12 by integration of 1-1/sqrt(1+t^2)>=t^2/4. The quotient H(x)/x is increasing, so for x>=1/8 it is at least 1/768. Move pairs with lambda_t>1/4 to the residual. Their mass is <=768 J/m, leaving w'>=w0/2 for all sufficiently large m. The remaining light pair odds obey
```
max lambda_t<=1/4,  sum lambda_t^3<=48J,
Lambda2=sum lambda_t^2<=sqrt(48mJ)=o(m),                       (8)
```
using Cauchy and sum lambda_t<=m. Moving pairs does not change Gamma, since it is defined by the total profile of the selected set.

At fixed m let K be the number of sampled light-core labels, d the number of doubled light pairs, and l=m-K. The contribution with K<w0*m/4 is exponentially small: apply a nonnegative product tilt constant on the light core and residual, with (7)'s universal fixed-count bound 8 sqrt(2m), to the Bernoulli lower-tail event K<(w'-w0/4)m. This gives b_m times its success-conditioned probability <=8 sqrt(2m) exp(-2(w0/4)^2 m), without any optimality hypothesis. For the contribution with d>=w0*m/16, use the earlier rank-one ghost smoothing on the atomless blow-up with each light pair as a separate reference ordered part. The event distinct and d this large supplies H>=d actual adjacent edges. The earlier theorem's bound is C(a,eta)=C(a)/eta, so the normalized contribution of *any* successful event with H>=a*m is <=C(a), even if that event has small conditional probability. The blow-up preserves all original distinct arcs. Thus it remains only to consider cells in which
```
n=K-2d=m-l-2d >= w0*m/8 = c0*m.                              (9)
```
There are n singly occupied light pairs. No lower bound is imposed on the number of unused pairs, and n may be much smaller than the residual size.

### 2b. Pseudo-solutions indexed by binary XOR endpoints

Use the binary normal form (3)-(4) in the earlier manuscript with each light pair a separate part (the reference internal order may have either color first). It follows directly from the exterior relations even for one pair. Hold the unary target u fixed at (m-1)/2 mod 2 throughout the Poisson argument.

In a Poisson distinct sample fix the actual residual subset R, the set D of doubled light pairs, and a **proposed** total core color XOR S. Write Y_t=1 for the remaining pairs selected once, zero otherwise; set A=sum a_t Y_t and r=sum_(y in R)h(y). The proposed Gamma is A+r+e(S+1). Impose Gamma=1, one linear equation in Y. For a pair t, B_t is the reference incoming parity from all other core parts and residual: an affine-linear function of Y, since doubled pairs contribute zero. A singleton must have the unique color
```
c_t=u+B_t+a_t S.
```
For a doubled pair t, both colors are present; its first reference-order color must equal u+B_t+a_t S, one linear equation, and the second parity is automatic. Each residual vertex y imposes the linear equation
```
d_R(y)+sum_t r(y,t)Y_t+h(y)S=u.
```
There is no other condition except that the actual color XOR equal S. Temporarily **omit** this last condition, obtaining a binary affine system in Y. Let F_(R,D,S)(z) be its unnormalized subset-weight polynomial
```
sum_(Y solving linear system) z^|Y| product_(t:Y_t=1) lambda_t.
```
This is exactly a binary XOR product matrix entry of Section 1: take the column of each variable as an XOR mark, the right-hand side as endpoint, and the zero and endpoint coordinate vectors. The rank may be arbitrary.

The omission is crucial and does not lose control of total mass. Every linear-system solution determines a unique distinct vertex subset U by selecting both vertices of D and the prescribed singleton colors. Let T be its actual core color XOR and delta=T+S. The predicted parity at every vertex is u. Replacing S by T changes the actual parity by
```
(a_t+e c(x))*delta=h(x)*delta   on core vertices,
h(y)*delta                      on residual vertices.
```
Thus the pseudo-solution is an actual success for either unary target u or unary target u+h. For fixed U, R,D,Y are determined, and there are at most two choices of S. (The stronger identity delta=binom(|U|,2)+sum_(x in U)u also follows by summing parities, because proposed Gamma=1 implies (A+r+eT)delta=delta.) This argument avoids any assumption that count mod-four residues are balanced under the endpoint law.

The Poisson W-weight of such a subset is C_(R,D) times its singleton weight, where
```
C_(R,D)=exp(-m) product_(y in R) (2m p_y) product_(t in D) lambda_t^2.
```
Equal endpoint weights are exactly what makes the singleton weight independent of its forced color. By the two-target image and (7),
```
sum_(R,D,S) C_(R,D) F_(R,D,S)(1) <= 4 sqrt(2).                 (10)
```
Every actual Gamma=1 success belongs to its cell with S equal to its actual color XOR. Its contribution to N=m is bounded by the corresponding coefficient C [z^n]F, with n as in (9).

### 2c. Apply sparse product smoothing, with explicit rare-cell control

For cells with n>=c0*m set D0=4/c0, L0=6D0+10. If F(1)<exp(-D0 n), their total possible W-weight at N=m is at most
```
exp(-4m) sum_(R,D,S) C_(R,D)
 <= 2 exp(-4m-m+2m(1-w')+Lambda2)
 <= 2 exp(-2m)
```
for all sufficiently large m, since sum of residual products is <=exp(2m(1-w')) and sum of doubled-pair products <=exp(Lambda2). For all other cells (8)-(9) imply Lambda2<=n exp(-L0)/512 eventually, uniformly in the host, and max odds<=1/4. Section 1 gives
```
[z^n]F <= sqrt(32 pi) exp(L0/2) F(1)/sqrt(c0*m).
```
Summing via (10), dividing by the central Poisson probability, and adding the low-core and large-double contributions proves the uniform Gamma=1 bound C(w0). All sufficiently small m are absorbed using the universal bound. The constant may be large; no asymptotic dependence on m or on residual rank is hidden. In particular this covers common-profile pair matchings with vanishing individual pair weights and *no* repeated pairs in most successful samples, the case not covered by the first ghost theorem.

## 3. Strict contraction for endpoint XOR one

Return to the original balanced pairs, not just the light ones. Gamma=0 forces at most one chosen vertex from every pair: if both were chosen, their indegree parity difference would be 1+sum_(y outside pair, selected)h(y), so equal parity implies Gamma=1. Collapse each pair t to one vertex of weight w_t and bit a_t; retain residual vertices with original weights and bit h(y). Take the reference quotient Q of the normal form, with the original residual arcs. Write H'=sum of its selected bits; it equals A+r.

For any distinct quotient sample containing at least one pair vertex, the original choice of its singleton colors is independent fair under the weighted law. The parity constraints when Gamma=0 depend on these colors only through S, whose two values are equally likely. For e=1, Gamma=0 fixes S=H'+1. The predicted indegree at each selected quotient vertex of bit a is its reference indegree plus a(H'+1). This is precisely the change from reversing every arc whose endpoints both have bit one: its contribution at that vertex is a times the sum of other bits, a(H'+a)=a(H'+1). Let Q' be this clique-flipped quotient. Hence the Gamma=0 success contribution from samples with at least one pair vertex is **exactly one half** the normalized distinct success density of Q' restricted to such samples. It is at most M_m/2. Samples with no core vertex have contribution at most (1-w)^m M_m, uniformly bounded using the O(sqrt(m)) universal bound. Together with Section 2 this proves (6).

Equivalently, on the original common-profile matching the clique flip by h changes its exterior profile to h(y)*(1+e), so for e=1 it turns every pair into exact twins; the collapsed quotient can be viewed directly as this twin contraction. The proof via the reference quotient also handles arbitrary orientations of the original pairs. Unequal weights were already reduced by equalization without decreasing the desired density or changing Gamma on original distinct samples.

## 4. XOR-zero compression and exact fair-color lift identity

If e=0, Gamma=0 is the restriction H'=0. Under a distinct collapsed quotient sample with at least one paired label, S is fair. For S=0 the quotient target is unchanged; for S=1 its shift is a at each vertex, the effect of switching the quotient across the bit-one cut (since odd m gives switching increment a+H'=a). Thus the Gamma=0 contribution is exactly one half the sum of the two quotient normalized densities restricted to H'=0 and at least one core label. This gives compression with additive loss at most C(w0) from Section 2 and the no-core branch, into one of Q or its switched version. With already balanced weights the quotient has one fewer vertex per pair. For h identically one and m odd, Gamma=1 always, proving the claimed uniform bound. For h identically zero the Gamma=0 compression is ordinary exact-twin compression.

A related exact identity for independent fair-color lifts is worth recording. Take a fully core kernel with an arbitrary finite weighted reference quotient Q, transitive reference order in each part, a part bit a_t, independent fair colors given part and reference rank, and the common beta correction with e=1. On a fixed ordered sample, Gamma=1 fixes S=A and uniquely determines every color by the parity equations. The sum of those assigned colors is A (sum of reference indegrees equals the sum of the equal-parity target for odd m), so the assignment is consistent and has probability 2^(-m). Gamma=0 again permits only distinct parts, and by the clique calculation contributes one half the distinct quotient parity density. Hence exactly
```
a_m(lift_(e=1)(Q))=1/2 + (1/2) a_m(Q^{clique(a)}).             (11)
```
Here the quotient density is the weighted distinct-label one. For e=0 the exact formula is Pr(A=1) plus the half-sum of the two H'=0 distinct quotient densities. These identities do not require a fixed number of parts. In the e=1 lift, a bounded family of clique-flipped quotients stays bounded, and the excess over one is halved.

## 5. Scope, verification, next proof obligation

We have excluded a positive balanced mass of exact e=1 common-profile matched pairs from every divergent sequence whose normalized density is at least (1/2+fixed delta) M_m. For e=0 such a sequence must place asymptotically all its success mass in even total profile parity and the compressed quotient sector. The active-color sector is uniformly bounded for ANY positive balanced paired mass, including arbitrary dispersed tiny pairs and arbitrary residual rank. This is stronger than A144's earlier adjacency-count theorem and removes that specific structural obstruction; it corroborates A92's preceding finite-rank active-mask and Schur theorems.

The [Lean algebra](../sims/BalancedPair144.lean) checks nine declarations: unique singleton color, doubled-pair phase, mismatch identity, clique reversal, profile transform and arbitrary-list clique degree, plus a scalar integer damping inequality. Local Lean 4.36.0-rc2 exit 0, eight axiom-free and one standard-only report. [Exact diagnostic](../sims/check_balanced_pair144.py), seed 1445081, verifies the pseudo-image, multiplicities, global mismatch, and collapsed-sector formulas in 384 generated hosts (38,790 pseudo-solutions, 19,378 true Gamma=1 solutions), with both e values and arbitrary residuals. The complex analytic estimate and probabilistic transfer are proved in prose, not formalized end-to-end.

Remaining: the exact common-profile premise is restrictive. A46's natural-scale completion-cell transport and A10's finite pooled inverse do not yet imply such a positive balanced mass of exact e=1 pairs in the underlying optimizing host. Approximate common profiles, and the general e=0 dispersed quotient/rare full-order-energy alternatives, remain unresolved. No change to the original-solution count. Credit A5's continuous-time contour and scalar bridge, A10's profile inverse and adjacent ghost switches, and the universal parity generating identity of Sikora–Kuc/A46.
