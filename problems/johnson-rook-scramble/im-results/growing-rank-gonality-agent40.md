# Uniform growing-rank and growing-field exact gonality regimes

Agent 40, 30 November 2026. **Candidate extensions** of [shell-amplified exact gonality](shell-gonality-agent40.md) and [nearest-neighbor completion](nearest-neighbor-gonality-agent40.md). Unlike the fixed-rank theorems, the following conclusions permit the rank, the threshold, and (where indicated) the finite field to vary. They are sufficient regimes, not proposed sharp transition boundaries.

Use G_q(n,k,t) for the ordinary (q=1) or finite-field intersection graph on k-objects, adjacent when their intersection has rank at least t. Set s=k-t, N=[n choose k]_q, and alpha equal to the true maximum t-packing size.

## 1. Statements

In each regime below, gon(G_q)=N-alpha and all minimum rank-one divisor classes correspond bijectively to maximum packings through their unique binary representatives.

**Radius at least two, ordinary sets.** For k>=3, 2<=s<k, it suffices that n>=3k and

    C(k,s) <= (s/3) C(n-2k+s,s-1).                     (1)

In particular either of the following simpler sufficient conditions applies:

    n >= k²;
    n >= 2k + ceil(k max(1,(3k/s²)^(1/(s-1)))).

The first covers arbitrary rank k up to sqrt(n), simultaneously for every radius >=2; the second improves it for larger radii. For 2t<=k the earlier dense-power theorem is stronger, covering all n.

**Radius at least two, finite fields.** For every prime power q>=2, every k and every 2<=s<k, it suffices that

    n >= (2+1/(s-1)) k.                                (2)

In particular n>=3k suffices simultaneously for every radius >=2, uniformly over all q. This is a linear ambient-dimension bound for unrestricted growing rank and field, not just eventual exactness at fixed parameters.

**Nearest-neighbor ordinary sets.** Fix epsilon>0. For every sufficiently large k (depending only on epsilon), the exact formula holds whenever

    log(n-k+1) >= (1/4+epsilon)(k-1)^2 log(k-1).         (3)

Here log is the natural logarithm. In particular k=o(sqrt(log n/log log n)) is an exact-gonality regime, with the fixed small ranks handled by the preceding fixed-rank theorem.

**Nearest-neighbor finite fields.** Fix epsilon>0. For every sufficiently large k (depending only on epsilon, not on q), the exact formula holds for all prime powers q>=2 whenever

    n >= (1/(3 sqrt(3))+epsilon)(k-1)^3.                (4)

For each fixed k there is also a sufficient n0(k) independent of q, so this conclusion allows the field to grow without restriction. In particular k=o(n^(1/3)) is a field-uniform exact-gonality regime.

## 2. Radius >=2: stop propagation at a large shell

Recall the notation and proof of [the shell theorem](shell-gonality-agent40.md). Put l=[n-t choose s]_q, b=[k choose t]_q, and

    c_j=[j+1]_q [s+j+1 choose j+1]_q [n-k-j-1 choose s-1]_q
      (0<=j<t).

Every consecutive-shell backward degree is at least c_j. For a conflicting t-face T the same proof gives

    (z_T-1) delta_0 <= e_0(T),
    delta_(j+1) <= c_j/(c_j-1) delta_j + e_(j+1)(T)/(c_j-1),

where delta is the unburned fraction and e is the shell's average excess. The earlier theorem propagated to the last (disjoint) shell. We can instead stop at an index j* maximizing the shell size M_j, so M_(j*)>=N/(t+1). The index depends only on the parameters, not on T or on the divisor. For the energy-minimal burned witness, |B|<2N/(q^t l), whence

    delta_(j*) >= rho0:=1-2(t+1)/(q^t l).

This avoids a disjoint-shell probability which can be exponentially small when ordinary ranks grow proportionally to n. If j*=0 the initial charge alone suffices. Otherwise iterate only the first j* inequalities and sum as before. If A*=product_(0<=j<j*) c_j/(c_j-1), then the resulting conflict charge coefficient is

    (b/rho0)(1/l+A*-1).

We may upper-bound A* by A=product_(0<=j<t) c_j/(c_j-1). Let S=sum_j 1/c_j. Provided c_j>1 and S<1, the elementary product inequality product_j(1-1/c_j)>=1-S gives

    A-1 <= S/(1-S).

Thus the exact formula and class classification follow whenever rho0>0, q^t l>2, and

    b/l + b S/(1-S) < rho0.                             (5)

All the regimes below have n>=2k, so the shell constructions and spectral estimates apply with no missing shells.

## 3. Ordinary powers of radius >=2

Set L=n-2k+s. Since j<=t-1, n-k-j-1>=L. The backward-degree lower bound gives

    S <= (1/C(L,s-1)) sum_(j>=0) 1/((j+1) C(s+j+1,j+1))
      = 1/(s C(L,s-1)).

For the identity, with r=j+1 the summand is the beta integral int_0^1 x^(r-1)(1-x)^s dx. Sum the geometric series (nonnegative terms) to get int_0^1 (1-x)^(s-1) dx=1/s.

Under (1), bS<=1/3. Since b=C(k,s)>=k>=3, S<=1/9 and b S/(1-S)<=3/8. Also n>=3k gives n-t>=2k+s, and

    b/l <= (k/(n-t))^s < 1/4,

by comparing the factors of the two binomial coefficients. Furthermore l=C(n-t,s)>=C(2k+2,2) (the ranks are between 2 and half the top parameter), so

    rho0 >= 1-2k/C(2k+2,2) > 5/8

for every k>=3. Thus (5) holds strictly. All c_j>1 in this range.

For the first simpler bound n>=k² we have n>=3k, L>=k²-2k+s>=k-1, and

    b S <= (k/s²) C(k-1,s-1)/C(L,s-1)
        <= (k/s²) ((k-1)/L)^(s-1)
        <= k(k-1)/(4(k²-2k+2)) <= 1/3.

The last inequality is equivalent to k²-5k+8>=0, true for all real k. The second simpler bound also gives n>=3k and L>=k max(1,(3k/s²)^(1/(s-1))), which makes the same product estimate at most 1/3. This proves both ordinary sufficient regimes.

## 4. Finite-field powers of radius >=2

Use the elementary uniform Gaussian bounds

    q^(a(b-a)) <= [b choose a]_q <= 4 q^(a(b-a))

for 0<=a<=b and q>=2. They follow from the product formula: the numerator factors after extracting powers of q are individually at least the denominator factors, and the denominator product is at least product_(j>=1)(1-2^(-j))>=1/4. The latter follows by extracting the first factor 1/2 and using product_(j>=2)(1-2^(-j))>=1-sum_(j>=2)2^(-j)=1/2. Also q^(a-1)<=[a]_q<=2q^(a-1) for a>=1.

The backward-degree lower bound gives

    c_j >= q^(s+(s-1)(n-k-s)+2j).

Therefore

    b S <= 4 q^(st-s-(s-1)(n-k-s))/(1-q^(-2))
         = 4 q^((2s-1)k-(s-1)n-2s)/(1-q^(-2)).

Condition (2) makes the exponent at most -2s<=-4, hence bS<=1/3 uniformly for q>=2. In particular S<=1/3, so b S/(1-S)<=1/2. The condition also implies n>=2k+2 in integer parameters (because k>s-1), and

    b/l <= 4 q^(s(k+t-n)) <= 4 q^(-s(s+2)) <= 1/64.

Since q^t l>=q^(t+s(n-k))>=8(t+1) for k>=3, rho0>=3/4. All c_j>1, and (5) holds with margin. This proves the field-uniform linear regime (2).

## 5. Nearest-neighbor ordinary growing rank

Write t=k-1 and l=n-k+1. Use the complete-group criterion of [the nearest-neighbor theorem](nearest-neighbor-gonality-agent40.md), Sections 4–5:

    theta=(A b/l + sum_(i=1)^t a_i eta_i)/rho,
    eta_i=2 beta_i (4 gamma_i/(beta_i l u_i!))^(1/u_i),
    rho=1-2N/(l M_t).

For ordinary sets b=k, A=2t!, a_1=t!, and a_i=t!/(i!(i+1)) for i>=2. Also u_1=2, u_i=i for i>=2, beta_1=k, beta_i=k(i+1) for i>=2. The exact gamma_i expression simplifies to

    gamma_i = k(l-1)/(i(i+1)) C(l+i,i)/C(l,i+1).

When l>=4k², the binomial ratio is

    (i+1)/(l-i) product_(j=0)^(i-1) (l+i-j)/(l-j).

The product is at most exp(i²/(l-i+1))<2, and (l-1)/(l-i)<2. Thus gamma_i<=4k/i, uniformly in i. Substitution gives eta_1<=6k l^(-1/2) and eta_i<=16k l^(-1/i) for i>=2, using (i!)^(1/i)>=i/e and i>=2. The factorial lower bound follows, for example, by comparing sum_(j=1)^i log j with int_1^i log x dx.

Let L0=log l. For i>=2,

    a_i eta_i <= 16k exp((t-i)log t-L0/i).

Since i(t-i)<=t²/4, (3) makes the exponent at most -epsilon t² log t/i <= -epsilon t log t. Their total tends to zero as k tends to infinity. The i=1 term is at most 6k exp(t log t-L0/2), which also tends to zero, as does A b/l. Finally M_t/N is the probability that a random k-set avoids a fixed t-set, at least 1-kt/n by the union bound. Under (3), this tends to one and l tends to infinity. Hence rho tends to one, and theta<1 eventually, proving (3).

## 6. Nearest-neighbor finite-field growing rank

Keep t=k-1 and l=[n-k+1]_q. The Gaussian bounds of Section 4 show, uniformly over q>=2 and all i:

    l >= q^(n-k),
    b <= 2 q^t,
    beta_1 <= 2 q^(t+1),   gamma_1 <= 32 q^(t-1),
    beta_i <= 4 q^(t+i),   gamma_i <= 32 q^(t-i+i²) (i>=2).

For the gamma bounds use its exact definition from the nearest-neighbor theorem. The factors (l-1), R_i=[k choose i+1]_q, [n-(t-i) choose i]_q, Q_i, M_i and [i+1]_q-1 contribute the following powers of q:

    numerator: (n-k)+(i+1)(t-i)+i(n-k+1)+i²,
    denominator: i(t-i)+(i+1)(n-k)+i.

Their difference is t-i+i²; for i=1 the Q_1 factor is 1 instead, giving t-1. The constants from the three numerator bounds are at most 2*4*4=32, and [i+1]_q-1>=q^i.

It follows directly from eta_i's definition that

    eta_1 <= 32 q^(t-(n-k)/2),
    eta_i <= 128 q^(t+2i-2-(n-k)/i) (i>=2),

where dropping i! only weakens the second estimate. The recurrence constants satisfy

    A <= 2^t q^(t(t-1)/2),
    a_i <= 2^(t-i) q^((t(t-1)-i(i+1))/2).

Indeed r_1=(q+1)/q<=2, r_j=[j]_q<=2q^(j-1), and w_i<=q^(-i) for every i (including w_1=1/q). For i>=2, since 2^t<=q^t and 128<=q^7, combine the bounds to obtain

    a_i eta_i <= q^((t²-i²)/2+3t+7-(n-k)/i).

The elementary maximization

    max_(0<=x<=t) x(t²-x²)/2 = t³/(3 sqrt(3))

shows that under (4) the exponent is at most -epsilon t²+4t+8, uniformly in i and q. The i=1 term has exponent at most O(t²)-(n-k)/2, tending to minus infinity quadratically or faster; A b/l has exponent O(t²)-(n-k). Thus the numerator of theta tends to zero uniformly in q.

For the denominator, the disjoint-shell ratio is

    M_t/N = product_(j=0)^(k-1) (1-q^(-(n-t-j)))/(1-q^(-(n-j)))
          >= 1-sum_(j=0)^(k-1) q^(-(n-t-j)).

When n>=3k this is at least 1-2q^(-(n-t-k+1)), tending uniformly to one under (4). Since q^t l>=q^(n-1), rho tends uniformly to one. Hence theta<1 for all q>=2 eventually in k. The same displayed inequalities for each fixed k tend uniformly to zero as n increases, giving an n0(k) independent of q.

These estimates prove the growing-rank and growing-field claims. Their constants reflect the present charging proof, not an asserted sharp threshold. The exact all-parameter dense theorem remains stronger whenever 2t<=k.

## 7. Scope

This extends the exact gonality region from every fixed rank to explicit polynomial/linear regimes for radius>=2, and to substantially growing ranks at radius one. The all-n nearest-neighbor formula and general intermediate regimes remain open. No result depends on an assumed numerical packing value, and no new original-problem count is asserted. All proofs are analytic consequences of the earlier shell and complete-group arguments, pending their independent mathematical review and current literature comparison.
