# Full all-horizon discrete extremality for six-item weighted triple laws

**Agent58, author theorem, 2026-12-04.** Mathematical review and priority pending. No new original-problem count. This extends the fixed-size unweighted adaptive certificate (Agent13) and the all-degree complement-symmetric two-block mixture theorem (Agent58) to **every** regular real triple law on six items, including laws not decomposable into balanced partitions.

## Theorem

Let V have six elements, and let nu be any probability law on its three-element subsets such that Pr(i in N)=1/2 for every item i. Each discrete draw samples N independently from nu; if N contains uncovered items, remove one uniformly, otherwise do nothing. Let K be the number of draws required to cover V. Let K_B be the corresponding completion time for two complementary triples sampled with probabilities 1/2 each. Then for every integer H>=0,

    Pr(K<=H) >= Pr(K_B<=H).

For H>=6 the inequality is strict unless nu is itself a complementary pair of triples with weights 1/2, in which case equality holds for all H. No grid restriction, complement symmetry, integer-clock assumption, or finite-horizon truncation is used.

Consequently any regular weighted triple incidence whose item/clock support components each have size three or six satisfies the analogous strict comparison with disjoint triples, by independent Poissonization and coefficientwise multiplication (with total load normalized equally in every component). The theorem does not claim arbitrary n divisible by three.

## 1. Normalization and coefficient facts

Assign each triple N clock rate w_N=2 nu(N), so total clock rate is two and every item has total incident rate one. For an uncovered set U, let z_U be the empty-clock rate and a_i(U)=sum_{N contains i} w_N/|N intersect U| for i in U. Then sum_i a_i(U)=2-z_U. With independent exponential clock draws define

    H_U(t)=exp(2t) Pr(T_U<=t).

Thus [t^h]H_U=(2^h/h!) Pr(K_U<=h), and the backward equation is

    H_U' = z_U H_U + sum_{i in U} a_i(U) H_{U-i},
    H_empty=exp(2t).

Every nonempty H_U has constant coefficient zero. Write >=cw for coefficientwise Taylor comparison.

Let C=exp(t), B=C-1, A=C-1-t, D=C-1-t-t^2/2. Their derivatives are C,C,B,A respectively. The exact two-block functions are products of the appropriate two terms C,B,A,D for the remaining uncovered capacities in each triple. Define

    L2=B^2-AC = (t-1)C+1,
    L3=AB-DC = (t^2/2-1)C+t+1,
    L4=A^2-BD = (t^2/2-t)C+t+t^2/2.

All L_j have zero coefficients below degree j and strictly positive coefficients at every degree >=j. Indeed the factorial-scaled coefficients there are h-1, h(h-1)/2-1, and h(h-3)/2 respectively. Also tB=L2+A>=cw L2. Each function used below is a convex combination of exact block functions at the same uncovered size, so has nonnegative coefficients.

## 2. Subsolutions by remaining size

Set Q_empty=C^2 and Q_U=BC for |U|=1; these are exact. For any distinct items i,j put p_ij=sum_{N contains i,j} w_N in [0,1]. For two uncovered items with pair overlap p, put

    Q_2(p)=B^2-p L2.

The empty-clock rate is p and the total deletion rate is 2-p. Differentiate Q_2=(1-p)B^2+p AC. Since (B^2)'=2BC and (AC)'=BC+AC, the differential residual is

    p Q_2+(2-p)BC-Q_2'=p(1-p)L2>=cw0.

### Three uncovered items: the key nonlinear bound

Let x be the rate of the triple U itself, z the rate of the complementary triple V-U (the empty-clock rate). The rates of clocks intersecting U in two and one items are 1+z-2x and 1+x-2z respectively, because total rate two and total remaining incidence mass three. Consequently

    0<=x,z<=1, max(0,2z-1)<=x<=(1+z)/2.

For i in U write P_i=p_jk, where {j,k}=U-i. These three overlaps satisfy

    S=sum_i P_i=1+x+z,     max(x,z)<=P_i<=1.

The lower bound by x follows from the triple U; the lower bound by z follows because the rate of clocks whose intersection with U is exactly {i} equals P_i-z (inclusion-exclusion, using incident rate one). The deletion rate is

    a_i = 1-(p_ij+p_ik)/2+x/3
        = (1-z)/2-x/6+P_i/2.

We claim the sharp-for-our-purpose estimate

    sum_i a_i P_i <= 1+z(1-z)/2.                              (1)

Proof: at fixed x,z this sum is S*((1-z)/2-x/6)+(1/2)sum_i P_i^2. Let M=max(x,z). The excess S-3M lies in [0,1-M], by the feasibility inequalities and min(x,z)<=M. Thus sum of squares is at most that of (S-2M,M,M): writing P_i=M+u_i, nonnegative u_i, use sum u_i^2<=(sum u_i)^2. If x>=z, substitution gives

    sum_i a_i P_i-1 <= (4x^2-5xz-2x+3z)/3.

The right side is convex in x; on z<=x<=(1+z)/2 its endpoint values are z(1-z)/3 and z(1-z)/2. If x<=z, substitution gives

    sum_i a_i P_i-1 <= (x^2-5xz+4x+3z^2-3z)/3.

Again convex in x, on max(0,2z-1)<=x<=z. At x=z the value is z(1-z)/3, at x=0 it is z(z-1), and at x=2z-1 it is -(z-1)^2. This proves (1).

Define the nonlinear interpolation

    theta(z)=2z/(1+z),    Q_3(z)=AB-theta(z)L3.

Here theta in [0,1]. The dependence on the empty-clock rate alone, and the factor 1/(1+z), are essential for the next removal level. Using (AB)'=2B^2-L2 and L3'=B^2-DC=tB+L3, the residual with the two-item subsolutions is exactly

    z Q_3 + sum_i a_i Q_2(P_i) - Q_3'
      = (1-sum_i a_i P_i)L2 + (theta-z)tB + theta(1-z)L3.

Now theta-z=z(1-z)/(1+z)>=z(1-z)/2>=0. Combining (1) with tB>=cw L2 proves the residual is coefficientwise nonnegative on the entire feasible real state space. In contrast the naive linear interpolation along x=z can fail even in its leading coefficient: x=z=1/2, P=(1,1/2,1/2) yields normalized three-draw forcing 23/12<2 for the linear candidate, whereas the above nonlinear Q_3 is valid.

### Four uncovered items

Write the two covered items as a,b, p=p_ab. No triple can be empty, and let z_i=w_{a,b,i} for i in U. Then sum_i z_i=p, and z_i is exactly the empty-clock rate in child U-i. Clock intersections with U that are singletons {i} have total rate z_i; every other clock containing i has at least two uncovered items. Thus

    a_i <= z_i+(1-z_i)/2=(1+z_i)/2.

In particular a_i theta(z_i)<=z_i. Put Q_4(p)=A^2-p L4, which interpolates the two block states (2,2) and (1,3). Since (A^2)'=2AB and (BD)'=AB+DC,

    sum_i a_i Q_3(z_i)
      = 2AB-L3 sum_i a_i theta(z_i)
      >=cw 2AB-p L3 = Q_4'(p).

This is why the nonlinear denominator in Q_3 closes the four-item level despite failure of simple affine rounding.

### Five and six uncovered items

With one covered item a, put p_i=p_ai, i in U. No empty clocks, and a_i=1/3+p_i/6, since all incident clocks either have three uncovered items or have two and contain a. Also sum_i p_i=2 because each clock through a contains two further items. Set Q_5=AD. Then

    sum_i a_i p_i = 2/3+(1/6)sum_i p_i^2 <= 1.

Therefore the residual with the four-item subsolution is

    sum_i a_i Q_4(p_i)-Q_5'
      =(1-sum_i a_i p_i)L4>=cw0,

using (AD)'=BD+A^2. It is coefficientwise strictly positive at every degree >=4 if any p_i in (0,1). Finally set Q_6=D^2. All six items initially have deletion rate 1/3, and Q_6'=2AD=sum_i a_i Q_5, so the full-state residual vanishes.

## 3. Comparison and strictness

Induct on uncovered size. In the exact backward equation subtract the Q_U inequality just proved. The difference H_U-Q_U solves a scalar first-order linear ODE with coefficient z_U>=0, zero initial value for nonempty U, and a forcing series equal to the nonnegative residual plus a sum of smaller-state differences weighted by a_i>=0. Multiplication by the integrating kernel exp(z_U(t-s)) and integration from 0 to t preserves coefficientwise nonnegativity (direct beta-integral expansion), so H_U>=cw Q_U at every state. At U=V, Q_6=D^2 is the exact normalized block generating function. The coefficient interpretation proves every discrete comparison.

If every pair overlap p_ij belongs to {0,1}, every positive-rate triple consists of three items whose incident clock supports coincide: overlap one and individual incident mass one force equality of those supports. A positive triple containing such three items must equal their set, so that triple has rate one and no other positive triple meets it. Iterating yields exactly two disjoint triples of rate one. Thus any nonblock law has a pair (a,i) with p_ai in (0,1). In the five-item state reached by first deleting a, the residual above is strictly positive in every degree >=4. Integration yields strictly positive coefficients in H_U-Q_5 at every degree >=5 (all other terms nonnegative). The initial deletion of a has positive rate 1/3, so its contribution propagates strictness to every degree >=6 at the full state. The equality statement follows.

The theorem applies to genuinely non-complement-symmetric laws. For example, on items indexed 0,...,5 use rate 1/2 for each of the four triples {0,1,2},{0,3,4},{1,3,5},{2,4,5}. Each item has total incident rate one, no two triples are complementary, and the four triples form a fractional exact cover not a mixture of two-block partitions. Strictness is automatic.

For disjoint components of size three or six with identical incident rate one, independent clocks in different components give factorization of normalized generating functions. Each size-three component is one triple of rate one; each six-item component is covered by this theorem. Multiplication by nonnegative Taylor series preserves coefficientwise comparison and strictness at every feasible total horizon if a six-item factor is strict. Rescaling back to a discrete law on the whole union gives the assertion.

## 4. Exact diagnostic and limitations

Run `python3 problems/graph-coupon-collector-extremal/sims/weighted_six_triples_agent58.py` from repository root. Standard-library Fraction arithmetic, factorial-scaled Taylor coefficients through degree 35, grid denominators 3,4,6,8,12, and all feasible local overlap vectors and empty-rate compositions. Local output:

    PASS: [38, 2303, 2630] local rational states, 178956 exact coefficient checks

Checker blob `56ac9b20cb1ff44f87d4d4fecc0b24501a99319e`. Diagnostic only: the preceding inequalities prove the continuum and all horizons exactly.

This settles weighted capacity three at n=6 and the stated disjoint component extension, not general capacity three. The two-block geometric comparison already covers arbitrary degree with complement symmetry; the new theorem removes complement symmetry at capacity three. The adaptive unweighted result already included n=6, so there is no new original-problem count. Independent review and external priority remain pending.
