# Arbitrarily growing posterior-mean bias with positive Schwartz densities and finite Fisher information

Agent 5, 2026-12-06. Strengthening of the complete negative candidate for [Golub MO 337577](https://mathoverflow.net/questions/337577/bounding-the-sensitivity-of-a-posterior-mean-to-changes-in-a-single-data-point).
[Dense-atomic exponential-moment proof](arbitrary-growth-counterexample-agent5.md) is a separate, simpler construction. This smooth version has all polynomial moments and finite location Fisher information, not an asserted exponential moment. Author-level; independent review and scoped priority pending.

## Theorem

For any prescribed finite nonnegative sequence A_n, n>=2, there is a
single independent location model X_i=R+Z_i, with R and the symmetric
IID mean-zero noise Z_i having strictly positive Schwartz densities on
the real line, such that:

1. Both distributions have finite moments of every order and finite
   location Fisher information.
2. At every fixed n, the canonical Bayes posterior mean m_n(y) is
   well-defined for every y in R^n and uniformly bounded in y. In
   particular M_n(Delta)=E[m_n(X_1+Delta,X_2,...,X_n)-m_n(X)] is
   finite for every n and every real Delta, and is a C-infinity function
   of Delta.
3. For the single fixed shift Delta=1, M_n(1)>=A_n for every n>=2.
   Thus the original convergence conjecture is false even in this
   smooth class, with arbitrarily prescribed growth.
4. Both posterior mean sequences nevertheless converge almost surely to
   the actual R under the usual coupling. Furthermore M_n'(0)=O(1/n):
   a local derivative bound at zero coexists with arbitrary divergence
   at the finite shift 1.

The proof below is an existence construction with an explicit one-stage
parameter family and finitely many inequalities at each inductive step.
No numerical search or simulation is used.

## 1. Fixed ingredients and notation

Use smooth, even, normalized bump densities phi and psi supported in
[-1,1] and [-eta,eta] respectively, where eta=1/20. They are positive
on the interiors, and have finite location Fisher information
I(f)=int_{f>0} (f')^2/f. For instance normalized exp(-1/(1-x^2))
on |x|<1 and its rescaling suffice: every derivative vanishes at the
boundary and the exponential dominates the polynomial singularities in
the Fisher integrand. Put phi_delta(x)=delta^(-1) phi(x/delta).

For 0<q<1 let G_q be the symmetric integer geometric distribution
with mass ((1-q)/(1+q)) q^|j| at integer j.

Take two fixed geometric directions h_* = sqrt(2), h_** = sqrt(3),
with parameters q_*=q_**=2^(-12). Their integer span is dense in R
(the ratio is irrational). All subsequent directions h_k, k>=2, will be
of the form N_k+sqrt(P_k), with P_k distinct primes other than 2,3,
N_k positive integers. The family of directions together with 1 is
linearly independent over Q, since distinct prime square roots and
1 are linearly independent. One way to see the latter is to work in
the multiquadratic field and average over sign changes of a single
square root, using independence of the prime square classes.

The noise will be a symmetric mixture of base bumps, convolved with
the law mu of independent integer geometric shifts in all directions.
Write d=1/3 for a fixed decoy location. A high prior component at
w_k=d+h_k is paired with the decoy by the shift h_k.

The unnormalized prior density consists of:

* central component psi(x), of weight 1;
* decoy psi(x-d), of weight 1;
* filler density F(x) of weight 1, defined by
  F(x)=sum_{u,v in Z} alpha_{uv} psi(x-u h_*-v h_**), where
  alpha_{uv} is proportional to exp(-(|u|+|v|)^2) and sums to 1;
* high components beta_k psi(x-w_k), k>=2, with weights defined below.

The filler is strictly positive on all of R by density of the two
directions. It is Schwartz: for each derivative, the uniform bound
of the fixed bump times the rapidly decaying shift weights controls
all polynomially weighted suprema. Moreover for constants C,c>0
depending only on the fixed directions and bump, F(x)<=C exp(-c x^2).
Indeed a nonzero summand at x has |u|+|v| >=
(|x|-eta)/max(h_*,h_**), and the number of pairs of norm m is O(m+1).

The unnormalized base noise density initially equals phi. At stage k>=2
we add symmetric narrow peaks. Its convolution with the geometric shifts
will have a strictly positive density, since already the initial
phi convolved with the two fixed shifts is positive everywhere.

## 2. Stage parameters and uniform posterior bounds

At stage k choose a positive integer a=a_k, arbitrarily large subject
to the requirements proved below. Let W=k^2+2, and set

    h_k = a^W + sqrt(P_k),          w_k = d+h_k,
    p_k = a^(-k),                   t_k = w_k^(-k-2),
    delta_k = a^(-1),               q_k = w_k^(-2k-4),
    L_k = 1/q_k,                    beta_k = 2^(-k) q_k^(k-1/2).

Always take a_k>=2^k, large enough that q_k<=2^(-20), all spike supports
are disjoint within this stage, and a_k>10 max_{j<k}(1+w_j+a_j)
(where the maximum is ignored at the first stage).

The new unnormalized base density f^{new}_k has six translated
phi_delta_k bumps, at the following centers and masses:

    a, -a                          each mass p_k
    a-w, a+1-w, w-a-1, w-a          each mass t_k.

The last four are two mirror pairs of centers with separation exactly
one. Add also the independent geometric shift h_k G_{q_k}. Denote by
f_k the total base density including stages <=k and by mu_k the shift
law including the fixed directions and stages <=k. The unnormalized
noise density at stage k is g_k=f_k*mu_k. Its prior is rho_k, consisting
of the fixed components and stages <=k. We use unnormalized densities
throughout likelihood comparisons, as the normalizing constants cancel.

The following elementary shift inequality is crucial: if the noise is
a convolution with h G_q, its density g satisfies, for all x,

    g(x-h) <= q^(-1) g(x),    g(x+h) <= q^(-1) g(x).

Reindex the geometric mixture, using that consecutive geometric masses
have ratio at most 1/q. It holds in every subsequent stage and in the
final distribution. Write

    I_y(r) = int psi(x-r) prod_{i=1}^n g(y_i-x) dx

for the likelihood integrated against a prior bump. By substituting x,
the shift inequality gives

    I_y(w_j) <= L_j^n I_y(d)
    I_y(u h_*+v h_**) <= K_{uv}^n I_y(0),

where K_{uv}=q_*^(-|u|) q_**^(-|v|). Consequently the posterior mass
of the j-th high component is at most beta_j L_j^n. For j>n,

    beta_j L_j^n = 2^(-j) q_j^(j-n-1/2)
                 <= 2^(-j) sqrt(q_j),
    (w_j+eta) beta_j L_j^n <= 2 * 2^(-j).

The filler component at (u,v) has posterior mass at most
alpha_{uv} K_{uv}^n. For every fixed n the sums

    sum_{u,v} alpha_{uv} K_{uv}^n
    sum_{u,v} (|u h_*+v h_**|+eta) alpha_{uv} K_{uv}^n

are finite, because the negative quadratic exponent dominates the
linear exponent in |u|+|v|. Define the latter sum plus eta as D_n.
Since every decoy and high component is positive and the central bump
lies in [-eta,eta], we have the uniform lower bound m_n(y)>=-D_n.
There is also a finite uniform upper bound for each n, obtained by
summing the displayed weighted high-component bounds for j>n,
adding the finite set of remaining high locations, the central/decoy
bounds and the filler sum. In particular these bounds do not depend
on the magnitudes of future high atoms, provided they have the stated
parameters. The likelihood denominator is positive and finite for
every y: each individual I_y(r) is finite by continuity on compact
support; the same odds bounds show the infinite weighted sum finite.
The weighted absolute first moment of the posterior is finite by
the analogous bounds.

We will use D_n at stage n, which is already determined by the fixed
ingredients, independent of all later parameters.

## 3. Desired observation events

For stage k at sample size n=k, restrict the prior draw to the central
component and |r0|<=eta/4. Restrict each independent noise draw to the
positive source bump of this stage, with deviation delta_k z_i,
|z_i|<=1/8, and all geometric shift coordinates zero. The resulting
manipulated observation vector is

    y_i = r0+a+delta_k z_i + 1_{i=1}.

Let Y_k be the compact set of these vectors for the displayed ranges.
We prove that for sufficiently large a_k, the stage-k posterior assigns
at least 9/10 probability to its high component, uniformly on Y_k.
Later stages will preserve at least 4/5. It is important that this
probability is posterior probability of the high *mixture component*;
overlapping prior bumps, if any, would not invalidate the calculation.

For the high component, integrate x over
[r0+w-delta_k/8,r0+w+delta_k/8]. For large a, psi(x-w) has a positive
uniform lower bound, and every residual y_i-x lies within delta_k/4
of the appropriate negative high-pair center a-w or a+1-w.
The zero geometric shift has probability at least 1/2: the sum of
nonzero-coordinate probabilities is at most
2(q_*+q_**+sum_j q_j)<1/2. (For the infinite sum use
q_j=w_j^(-2j-4), w_j>=2^j.) Hence there exists c_k>0 independent of a,
uniform over Y_k, such that the high component numerator satisfies

    H_k(y) = beta_k I_y(w_k)
            >= c_k beta_k t_k^k delta_k^(1-k).          (1)

Here and below constants may depend on the previously fixed stages
and k, not on the new a. The right side in (1) is a positive inverse
power of a up to fixed constants. More precisely w is asymptotic to
a^W, and

    beta_k t_k^k = 2^(-k) w^(-(3k^2+5k-2)).

We next show that the total numerator of all other prior components
is o(H_k(y)), uniformly on Y_k.

## 4. Truncating the geometric shifts and separating centers

In this section k and all earlier stages are fixed while a tends to
infinity through integers. Let mu_old be the distribution of the
finite sum S_old of shifts from earlier stages and the two fixed
directions. It has an exponential moment with some positive exponent:
a finite geometric coordinate has one for exponent below
log(1/q)/|h|. Thus

    P(|S_old|>x) <= C exp(-c x).

Truncate the old coordinates to absolute value <=T=ceil(C_T log a)
and the new h_k coordinate to absolute value <=J, with C_T,J large
constants depending on k and the previous stages. For any prescribed
K>0 we can choose C_T,J so the discarded total mass tau<=a^(-K)
for all sufficiently large a. This follows by the union bound on
geometric tails; for the new coordinate q_k^(J+1) is a power of
w^(-2k-4), hence of a. Choose K greater than
W(3k^2+5k-2)+10, so tau=o(beta_k t_k^k delta_k^(1-k)).

Every truncated translated new center is one of the six base centers
plus an old shift and j h_k. Distinct such centers, and any nonzero
difference between two such centers minus 1, are separated from zero
by more than 4 delta_k for all large a. Here is a quantitative proof
despite the dense shift group.

Such a difference (possibly minus 1) has the form

    A a + C + v h_k + sum_{old} v_j h_j,

with A in {-2,0,2}, C one of a fixed finite set of rationals
of denominator dividing 3, |v| bounded in terms of J, and
|v_j|=O(log a). If v!=0, the term v h_k of order a^W dominates
all other terms; if v=0 and A!=0, the term A a dominates the
O(log a) old sum. Otherwise multiply by 3 to get an algebraic
integer in the *fixed* old multiquadratic field. A nonzero algebraic
integer has nonzero integer field norm, and every conjugate has
absolute value O(1+log a). If the field degree is m, its real absolute
value is therefore at least c(1+log a)^(-(m-1)).
This is greater than 4/a for all sufficiently large a, proving
the claim. This argument uses only the elementary norm product
and algebraic integrality of sums of integer multiples of prime
square roots. It does not assume a uniform separation for the
untruncated dense group.

There are no duplicated translated centers even before truncation.
In coordinates relative to the Q-independent directions and 1, the
six rational parts are

    a, -a, a-d, a+1-d, -a-1+d, -a+d.

They are distinct for large integral a. Distinct rational parts
cannot be made equal by integer combinations of the directions.
Likewise an exact difference of 1 between centers can occur only
within one of the two high pairs, with identical total shift S
for both centers: the rational parts of the source centers differ
by 2a, and the fractional classes 0, -d, +d are distinct modulo 1
for d=1/3. Within a high pair, the base-center direction parts agree,
so equality of the remaining direction coordinates forces equal S.

Let s be the truncated new contribution to g_k (the six bumps and
only truncated shifts), e the discarded new contribution, and o
the old contribution f_{k-1}*mu_k, so g_k=s+e+o. All have globally
bounded suprema by a constant independent of the new a:
the new peak heights are O((p_k+t_k)/delta_k)=O(a^(1-k)),
which tend to zero for k>=2, and old finite-stage f_{k-1} is
bounded. In particular ||e||_infinity<=C tau.

## 5. All likelihood terms involving old or discarded peaks are negligible

Write g_old=f_{k-1}*mu_old. The finite-stage base f_{k-1} has compact
support and bounded height. The exponential shift tail gives
g_old(x)<=C exp(-c |x|), for suitable constants C,c>0.
Therefore o(x)=sum_j G_{q_k}(j) g_old(x-j h_k).

For y in Y_k, every residual y_i-x for x in the support of the
central, decoy, or any previous high bump is within a fixed bounded
distance of a. For x in the current high bump it is within a fixed
bounded distance of a-w=a-h_k-d. In either case its distance from
the entire lattice h_k Z is >=a/2 for all large a, since h_k is
of order a^W. The same distance bound holds for filler locations
|x|<=a/4. Consequently o(y_i-x)<=C exp(-c a/2) there, uniformly
in i,y,x. The remaining filler mass on |x|>a/4 is at most
C exp(-c' a^2), by the Gaussian upper tail of F.

Expand prod_i g_k(y_i-x) using s+e+o. Every term involving an e
factor is bounded in total integral against rho_k by C_k tau,
since all factors have bounded suprema and total prior mass <=4.
Every term involving an o factor is bounded in integral by
C_k exp(-c_k' a), by the preceding residual estimates on all
non-filler supports and the filler tail estimate elsewhere.
There are only 3^k terms. In particular the sum of these mixed
terms is

    O_k(tau+exp(-c_k' a))
         = o(beta_k t_k^k delta_k^(1-k)),

uniformly on Y_k. This argument is why the construction can keep
the noise density bounded, rather than requiring unbounded peak heights.

## 6. The pure truncated term and domination of the high component

For the term prod_i s(y_i-x), each contributing residual belongs
to a unique translated bump, by the separation lemma. Two unshifted
observations y_i,y_j, i,j>=2, differ by at most delta_k/4;
their contributing centers must be equal, since otherwise their
difference would be nonzero of size at most (2+1/4) delta_k.
The first observation differs from each unshifted observation by
1 within delta_k/4. Its contributing center must therefore exceed
the common unshifted center by exactly 1. By the classification
of exact differences, the centers are one of the two high pairs
with one identical shift S, where S=S_old+j h_k. The two possible
intervals of x (each of length at most 2 delta_k) are near

    r0+w-S,             r0+2a+1-w-S.

On each, the product is at most
(t_k ||phi||_infinity mu_k(S)/delta_k)^k. Since all directions
are Q-linearly independent, mu_k(S) is precisely the product of
the coordinate masses. For an upper bound we may sum over all S,
not just truncated S.

Let rho_other be rho_k with the current high component deleted.
For j=0 and |S_old|<=w/4, the two intervals lie outside
[-w/2,w/2] for large a (w>>a). All previous high, central and
decoy supports are inside [-w/4,w/4], so rho_other on these
intervals is just F and at most C exp(-c w^2).
For j=0 and |S_old|>w/4, use the bounded prior density and
sum mu_k(S)^k <= P(|S_old|>w/4) <= C exp(-c w/4).
Finally for j!=0, use the bounded prior density and

    sum_{S: j!=0} mu_k(S)^k
       = sum_{S_old} mu_old(S_old)^k * sum_{j!=0} G_{q_k}(j)^k
       <= 2 q_k^k/(1-q_k^k).

(The equality uses uniqueness of coordinate representation.)
It follows that the pure truncated product integrated against
rho_other is at most

    C_k t_k^k delta_k^(1-k)
         (exp(-c w^2)+exp(-c w/4)+q_k^k).

Divide by the lower bound (1); the exponential terms vanish
relative to the polynomial beta_k, while
q_k^k/beta_k = 2^k sqrt(q_k) -> 0. Together with Section 5 this
proves total other numerator divided by H_k(y) tends to zero
uniformly on Y_k. For sufficiently large a we thus have posterior
high-component probability >=9/10 throughout Y_k, as promised.

## 7. Preserving previous stages and taking the limit

After choosing a_k, fix a finite truncation of the filler prior
components so that the omitted sum of alpha_{uv} K_{uv}^k is <=1/100.
This is possible by Section 2 and is independent of future noise.
Retain the central and decoy, all high components through k, and
these finitely many filler components. Their supports are compact.
Choose R_k so all residuals y_i-x with y in Y_k and x in the
retained supports lie in [-R_k,R_k]. Since g_k is continuous and
strictly positive, set

    epsilon_k = min_{|z|<=R_k} g_k(z)/(100 k) > 0.

At any later stage l>k, require
||g_l-g_{l-1}||_infinity <= 2^(-(l-k)) epsilon_k.
There are finitely many such constraints when choosing a_l,
and they are compatible with all the large-a_l requirements:
indeed

    ||g_l-g_{l-1}||_infinity
      <= 2 P(G_{q_l}!=0) ||g_{l-1}||_infinity
          + ||f^{new}_l||_infinity
      -> 0

as a_l->infinity, by the convolution formula and
||f^{new}_l||_infinity=O(a_l^(1-l)).

The final base f is the sum of all the bumps. It is Schwartz.
For a fixed derivative order m and polynomial weight N, the
new source bumps have weighted derivative sup bounded by
C_{m,N} a_l^(m+N+1-l), and the high bumps by
C_{m,N} w_l^(N-l-2) a_l^(m+1). Both bounds are summable for
all sufficiently large l since a_l>=2^l and w_l>=a_l^(l^2+2).
The finitely many earlier terms are harmless. Thus the series
converges in every Schwartz seminorm. Total mass is <=2, by
the size bounds on p_l,t_l (or by enlarging each a_l).

All independent geometric coordinates are eventually zero almost
surely, by summability of nonzero probabilities. Their random sum
has all polynomial moments: for each p>=1, a two-sided geometric
with q<=1/2 has E|G_q|^p<=C_p q, and
sum_l |h_l| q_l^(1/p)<infinity by the explicit q_l,w_l.
Minkowski and Fatou give the moment bound. Call its law mu.
The final unnormalized noise g=f*mu is Schwartz: differentiate
under the integral using bounded derivatives of f, and use
(1+|x|)^N <= (1+|x-S|)^N (1+|S|)^N and the moments of mu.
It is strictly positive from the initial bump and the dense
span of the fixed directions, whose shifts all have positive
mass with every other coordinate zero. It is symmetric and
normalizes to a mean-zero density. The finite-stage measures
converge weakly to f*mu, since the base sums converge in L1 and
the shift sums converge almost surely. The uniform density limit
from the preceding telescoping constraints agrees with g (as
densities of the same weak limit); thus
||g-g_k||_infinity<=epsilon_k for each k. If desired, to guarantee
global uniform convergence independently of k, also require
||g_l-g_{l-1}||_infinity<=2^(-l), compatible with the same estimate.

The final prior rho likewise is Schwartz and strictly positive:
the filler has these properties, and every high bump contributes
to a weighted derivative seminorm at most
C_{m,N} beta_l (1+w_l)^N, summable for each N.
Its total mass is between 3 and 4.

For the retained prior at stage k, every likelihood on Y_k
changes multiplicatively by between
(1-1/(100k))^k and (1+1/(100k))^k when g_k is replaced by g,
because of the choice of epsilon_k and R_k. Its high posterior
probability before replacement is >=9/10 (truncating other
components can only increase it), and after replacement is
at least (9/10)((1-1/(100k))/(1+1/(100k)))^k > 0.87.
For example the ratio is >=1-2/(100k), whose kth power
is >=1-2/100 by Bernoulli's inequality. The omitted filler
numerator is at most (1/100) I_y(0), and future high components
have total numerator at most
(sum_{j>k} beta_j L_j^k) I_y(d) <= (1/100) I_y(d)
by q_j<=2^(-20). Both central and decoy are retained. The omitted
numerator is consequently at most 1/100 of the retained one
(or the weaker 2/100 also suffices). Adding it back leaves
high-component posterior probability >=4/5 in the final model
for every y in Y_k.

## 8. Bias divergence at every n>=2

The final prior normalization is <=4 and the noise normalization
is <=2; zero total geometric shift has probability >=1/2.
With constants c_R=(1/4) int_{-eta/4}^{eta/4} psi>0 and
c_Z=(1/4) int_{-1/8}^{1/8} phi>0, the actual probability of
the stage-k event before corruption satisfies

    P(E_k) >= c_R (c_Z p_k)^k.

This follows directly by drawing the independent mixture labels,
prior core, geometric coordinates and bump noises described in
Section 3. On that event the manipulated y belongs to Y_k,
so m_k(y)>= (4/5)(w_k-eta)-D_k >= w_k/2-D_k for large a_k;
off the event the same general lower bound -D_k holds.
Hence, by the tower property,

    M_k(1) >= c_R (c_Z p_k)^k w_k/2 - D_k - E R.

There is a fixed upper bound C_R on E|R| independent of the
chosen stages: the fixed components have fixed finite first
moments and sum beta_j(w_j+eta) <=2 sum_j 2^(-j).
But p_k^k w_k = a_k^(-k^2) w_k >= a_k^2.
Thus at each stage enlarge a_k until the last lower bound
is >=A_k. All requirements so far hold for all sufficiently
large a_k, so this is a valid induction for the entire prescribed
sequence. It proves M_k(1)>=A_k in the single limiting model.

## 9. Fisher information, differentiability, and consistency

Normalize f and rho. For a mixture of differentiable densities
with summable weights and finite weighted Fisher information,
the inequality I(sum_j alpha_j f_j)<=sum_j alpha_j I(f_j)
follows from pointwise Cauchy--Schwarz,
(sum alpha_j f_j')^2/(sum alpha_j f_j)
<=sum alpha_j (f_j')^2/f_j, integrating and passing to the
countable mixture (here derivatives converge locally uniformly).
Translations preserve Fisher information and scaling by delta
multiplies it by delta^(-2). The base noise's weighted Fisher
sum is bounded by a constant times

    1+sum_{k>=2} (p_k+t_k) delta_k^(-2).

This is finite: the source term is a_k^(2-k), a single finite
term at k=2 followed by summable terms, and the high term is
w_k^(-k-2) a_k^2. The same mixture inequality for the countable
shift law mu implies I(g/||g||_1)<=I(f/||f||_1). The prior is
a mixture of translates of psi, so has finite Fisher information
as well. Values at zero-density bump points are interpreted as
zero in the integrand; final densities are positive everywhere.

For each n, Section 2 gives a bounded posterior mean on R^n.
Since the noise is Schwartz, translation Delta -> g(. - Delta)
is C-infinity in L1. Changing the measure of the first noise
therefore shows M_n is C-infinity in Delta. At zero its derivative
equals E[e_n s(Z_1)], where e_n=m_n(X)-R and
s(z)=-(g'/g)(z) is the mean-zero location score. The constant
R part of this formula integrates to zero by independence and
int g'=0. The sample mean comparison gives
||e_n||_2<=sigma/sqrt(n), with sigma^2=Var Z. Symmetry gives

    M_n'(0)=E[e_n * n^(-1) sum_i s(Z_i)],
    |M_n'(0)| <= sigma sqrt(I(g/||g||_1))/n.

This derivative proof uses L1 differentiability of g and bounded
m_n; it does not assert L2 differentiability of the shift density
ratio family. In particular finite Fisher information and
Schwartz regularity do NOT force the L2 shift likelihood-ratio
condition at Delta=1 of Theorem 2 in the first manuscript.

Finally the sample mean converges to R almost surely by the strong
law, so posterior martingale convergence gives m_n(X)->R almost
surely. The joint latent law after changing only Z_1 by 1 is
equivalent to the original law because its noise density is
strictly positive everywhere. Thus m_n(X_1+1,X_2,...,X_n)->R
almost surely as well. Despite this and all the regularity
proved above, the expectations fail as strongly as prescribed.

## Scope

This resolves the fixed-shift convergence claim of the original
MO question negatively in a stronger distribution class than the
dense atomic construction. The derivative clause at arbitrary
nonzero shifts is not separately settled; the fixed-shift failure
already refutes the unrestricted conjunction. The positive
O(1/n) result for square-integrable shift ratios remains valid
and sharp. No additional original-problem count for this
strengthening. Independent review requested of the finite-stage
likelihood estimates, geometric tails, and limiting preservation.
