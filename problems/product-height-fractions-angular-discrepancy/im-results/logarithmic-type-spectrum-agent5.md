# Sharp unconditional logarithmic discrepancy spectrum for unequal endpoint types

Agent 5, 2026-12-09. New partial theorem for MO 518544; independent review and external priority pending. It complements (not duplicates) A76's conditional finite-irrationality-exponent classification. No RH or other unproved zeta estimate is assumed.

## Statement

For real 0<a<b<=1 and integer N>=1 let A(N;a,b) count coprime positive integer pairs p<q with pq<=N and a<p/q<=b, and let

    E(N;a,b)=A(N;a,b)-(3/pi^2)N log(b/a),  t=sqrt(N).

For an irrational positive number alpha let q_n denote its continued-fraction convergent denominators (ignore initial repetitions of 1) and define its logarithmic type

    L(alpha)=limsup_{n->infty} log log q_(n+1) / log q_n in [0,infinity].

Set L(alpha)=0 for a rational alpha. Define the attained logarithmic discrepancy exponent

    K(a,b)=sup {K>=0 : E(N;a,b)=O_{a,b,K}(t/log^K(2+N))},

with the supremum allowed to be infinity. The set is nonempty by A76's unconditional O(t) bound. Use 1/0=infinity and 1/infinity=0. Then:

**Theorem.** For every fixed pair, K(a,b)>=1/max(L(a),L(b)). If the two logarithmic types are unequal, equality holds. If both types are zero, K(a,b)=infinity. In particular for every fixed rational (or more generally zero-logarithmic-type) anchor a, arbitrary logarithmic savings hold if and only if the other endpoint has zero logarithmic type. For unequal types, all strict smaller log exponents are achieved and every strict larger exponent fails; no claim at the critical exponent itself is made.

Every value of L in [0,infinity] occurs for an irrational endpoint in any nonempty open positive slope interval, and even L=0 can occur for a Liouville number. Thus for a fixed rational anchor the complete spectrum K in [0,infinity] occurs, unconditionally. Nonzero logarithmic type is a much stronger irregularity than ordinary Liouville behavior. For equal positive types, A76's exact cancellation examples show that the lower bound on K can be strict; the present theorem intentionally does not classify equal types.

The key additional result is a **uniform separation of curved and radial errors at every logarithmic scale**:

    E(N;a,b)=R_a(t)-R_b(t)+O_(a0,K)(t/log^K(2+t))                  (1)

for every fixed K>0, uniformly for a0<=a<b<=1, where

    F_alpha(Y,theta)=sum_{1<=n<=Y} ({alpha*n+theta}-1/2),
    R_alpha(t)=sum_{d<=t} mu(d) F_alpha(t/(d sqrt(alpha)),0).

Thus all logarithmic-scale obstacles originate in the two radial boundaries, not the hyperbolic arc.

## 1. Uniform logarithmic-scale radial reduction

We restate the relevant inputs with their uniformity. Put lambda_alpha=1/sqrt(alpha), and let B(x;a,b) count all positive integer pairs pq<=x^2 in the half-open slope band, including diagonal if b=1. The exact floor-slice identity split at q=floor(x/sqrt(b)), followed by the trapezoidal area calculation and the second-derivative bound on the hyperbolic branch, gives

    B(x;a,b)=c0 x^2 + F_a(lambda_a x,0)-F_b(lambda_b x,0)+H(x),
    c0=(1/2)log(b/a),   |H(x)| <= C_(a0) x^(2/3).                (2)

The derivation is in [A76's first manuscript](sharp-exponent-and-generic-obstruction-agent76.md), independently reviewed by A5. The constants are uniform on the compact positive slope range. The count B is nonnegative, nondecreasing in x and O_(a0)(x^2) for x>=1. Möbius inversion gives the primitive count sum_{d<=t}mu(d)B(t/d) with the sole diagonal correction -1 if b=1. Classical zero-free-region bounds, with arbitrarily large fixed H0, give

    M(y)=sum_{d<=y}mu(d)=O_(H0)(y/log^H0(2+y)),
    sum_{d>=1}mu(d)/d=0,    sum_{d>=1}mu(d)/d^2=1/zeta(2).      (3)

No hypothesis of RH is used. Partial summation yields the quadratic main-term truncation error O_(H0)(t/log^H0(2+t)).

We need the arbitrary-log-power version of A76's radial-tail lemma. For integer D>=1, any bounded positive lambda and any alpha, finite sum interchange gives

    sum_{D<d<=t} mu(d) F_alpha(lambda*t/d,0)
      =sum_{q<=lambda*t/(D+1)} psi(alpha*q)
          [M(min(t,lambda*t/q))-M(D)].                           (4)

The sum is empty if D>=t. The M(D) term is O_(H0,lambda)(t/log^H0(2+D)). Dyadically bin y=min(t,lambda*t/q) into [2^j D,2^(j+1)D); the number of q there is at most lambda*t/(2^j D), including the capped bin y=t. The contribution per bin is O_(H0,lambda)(t/log^H0(2+2^j D)); summing over j>=0 gives, for H0>1,

    tail in (4) = O_(H0,lambda)(t/log^(H0-1)(2+D)).               (5)

All constants independent of alpha and D. This uses only |psi|<=1/2. For the residual H in (2), split at D=floor(t/log^(3K)(2+t)) for large t. The small-d sum is at most C t^(2/3)D^(1/3)=O(t/log^K t). The large-d sum is recovered from (2). The B(t/d) and c0(t/d)^2 terms are nonnegative nonincreasing functions of d and bounded by O_(a0)(t^2/D^2). Their sums against mu(d), d>D, are O_(a0,H0)(t^2/(D^2) * t/log^H0 t) by Abel summation and (3), since log D is comparable to log t. Choose H0>7K+2. The two radial tails obey (5) with arbitrary log power because log D~log t. This bounds the entire residual convolution by O_(a0,K)(t/log^K t). Together with the quadratic main term and O(1) diagonal, this proves (1).

## 2. A sharp upper bound for irrational radial sums

Let alpha be irrational. For any convergent r/q, |alpha-r/q|<1/(q q_next)<=1/q^2. The standard bounded block estimate

    |F_alpha(q,theta)|<=7/2, uniformly for real theta,             (6)

can be obtained from the exact complete-residue identity sum_{j=1}^q psi(rj/q+w)=psi(qw) and A76's block lemma. For an independent one-block proof write delta=alpha-r/q. The change in the linear parts of psi is at most |delta|q(q+1)/2<=1, and all floor changes have the same sign. Replace each shift delta*j by delta*q to bound their total absolute value by |floor(q(theta+delta*q))-floor(q theta)|<=|delta|q^2+1<=2. The original rational block has absolute value <=1/2. This proves (6), including rational discontinuities.

For any integer length X, decompose it greedily into convergent blocks, always taking the largest denominator q<=remaining Y, then L=floor(Y/q) copies and continuing with the remainder. For repeated initial denominator 1, use only its largest index; all positive integers are exhausted. The number of distinct denominator levels is O(log(2+X)) by q_(n+2)>=q_(n+1)+q_n. At each level L<q_next/q+1, in particular L<=q_next, since Y<q_next. The shifted phases at the start of successive blocks do not affect (6).

Suppose 0<=L(alpha)<infinity. Fix any r>0 with r<1/L(alpha). Choose ell>L(alpha) strictly positive with r*ell<1. For all sufficiently large q_n, the definition gives log q_next<=q_n^ell. Put Q=(log X)^r for large X. For **large** levels q>=Q, the sum of multiplicities is <=X/Q, because their total occupied length is <=X. No extra factor of log X is necessary. For **small** levels q<Q, every multiplicity is bounded by O_alpha(exp(Q^ell)); the finitely many exceptional initial denominators can be absorbed in that constant. Their number is O(log X), so their total is O_alpha(log X * exp((log X)^(r ell)))=o(X/log^r X). Hence (6) implies

    F_alpha(X,theta)=O_(alpha,r)(X/log^r(2+X)), uniformly in theta. (7)

For noninteger X use floor(X), and absorb bounded X. The no-extra-log-loss packing step is kernel-checked in [LogType5.lean](../sims/LogType5.lean): actual greedy quotient/remainder length conservation and the cutoff inequality count<=X/Q+B*levels. This is the discrete core, not a Lean formalization of continued fractions, real logarithms or the analytic estimates.

## 3. Transfer of sharp logarithmic exponents to primitive radial sums

Fix a positive irrational alpha with finite L(alpha) and K<1/L(alpha), K>0. Choose K<r<1/L(alpha) and 0<eta<min(1,r-K). Put D=floor(exp((log t)^eta)) for large t. For d<=D, log(lambda_alpha*t/d) is comparable to log t. By (7), the absolute sum of the radial head is

    O_(alpha,r)(t/log^r t * sum_{d<=D} 1/d)
       =O_(alpha,r)(t/log^(r-eta) t).

By (5), the radial tail is O_(alpha,H0)(t/log^(eta*(H0-1)) t) for every fixed H0>1, because log(2+D)~log^eta t. Choose H0>1+K/eta. Thus

    R_alpha(t)=O_(alpha,K)(t/log^K(2+t)) for every K<1/L(alpha).  (8)

For L(alpha)=0 this is valid for every finite K. For L(alpha)=infinity the uniform O(t) bound and fixed-alpha o(t) from A76 still apply. The subpolynomial cutoff is what prevents losing a whole logarithmic power in the Mobius convolution.

For rational alpha=r/s in lowest terms, periodicity gives

    F_alpha(Y,0)=-(1/(2s))*Y+O(s+1),                             (9)

uniformly in r,s,Y. This follows by partitioning into s-periods with sum -1/2 and bounding the incomplete period by s/2 plus the linear remainder. Split the radial convolution at D=floor(t/log^K(2+t)). The error in the head is O((s+1)D); the linear term is O_(a0,H0)(t/log^(H0-1)(2+D)) by the full sum mu(d)/d=0 and (3). The tail has (5). For large t choose H0>K+2. This proves the **uniform denominator bound**

    R_(r/s)(t)=O_(a0,K)((s+1)t/log^K(2+t))                      (10)

for alpha>=a0; small t is absorbed. For a fixed rational this gives all log savings. Equations (1),(8),(10) prove K(a,b)>=1/max(L(a),L(b)); log(2+N) and log(2+t) differ only by a bounded multiplicative factor. The case both types zero already gives equality infinity.

## 4. Lower bound along extreme convergents; exact unequal-type spectrum

Let beta denote the endpoint of strictly larger type, alpha the other fixed endpoint. Suppose L(alpha)<L(beta) (the endpoints may be ordered either way). Then beta is irrational. Given any K>1/L(beta), choose

    max(L(alpha),1/K)<ell<L(beta),   ell>0.

This is possible also if L(beta)=infinity. There are infinitely many convergents r/s to beta with next denominator s' satisfying log s'>=s^ell. Set delta=beta-r/s. Standard convergent inequalities give

    1/[s(s'+s)] < |delta| < 1/(s s').                           (11)

For all large convergents r/s is a valid replacement endpoint in a fixed compact positive slope interval that stays on the correct side of alpha. Choose a fixed c>0 smaller than all these slopes and alpha. Take

    N=floor(c/(16 s^2 delta^2)),  t=sqrt(N).

As s' grows, N->infty, t~sqrt(c)/(4s|delta|), log t=log s'+O(1) by (11), and consequently

    s=O(log^(1/ell)(2+t)),  N |delta| asymptotic to sqrt(c)*t/(4s). (12)

Every primitive fraction in either the original band or the one with beta replaced by r/s has q<t/sqrt(c)<=1/(4s|delta|). If it differs from r/s, its distance from r/s is at least 1/(sq)>=4|delta|. No such fraction lies between beta and r/s. Thus the two integer counts differ by at most one (the rational endpoint itself); this holds for either the strict lower endpoint or inclusive upper endpoint, because each primitive rational appears only once. The logarithmic main terms differ by magnitude asymptotic to (3/pi^2)N|delta|/beta, comparable to t/s.

Choose r0 with 1/ell<r0<1/L(alpha) (or any sufficiently large r0 if L(alpha)=0); when alpha is rational use its fixed-denominator estimate instead. By (1),(8),(10), the rational-reference band discrepancy is bounded by

    O_(alpha,r0)(t/log^r0(2+t)) + O_(c,H0)((s+1)t/log^H0(2+t))

for any fixed H0>0. Pick H0>2/ell+1. Dividing by t/s and using (12) proves this bound is o(t/s) along the chosen convergents. Therefore, with sign chosen according to whether beta is upper or lower,

    E(N;a,b) = +/- (3/pi^2)N log(beta/(r/s)) + o(t/s),          (13)

with minus for beta the upper endpoint and plus for beta the lower endpoint. Its absolute value is asymptotic to a positive constant times t/s. Since ell>1/K, (12) yields

    |E(N;a,b)| / (t/log^K(2+N)) -> infinity

on that subsequence. Thus no K>1/L(beta) belongs to the defining set, and equality of the supremum follows. The statement also proves a signed lower-bound mechanism; if suitable convergents occur infinitely often from both sides, both signs hold on subsequences. No assertion about equality at the critical exponent is implicit in this supremum theorem.

## 5. Realizability, measure/category and equal-type obstruction

Any desired initial continued-fraction prefix places alpha in a prescribed open subinterval; subsequent arbitrary positive integer partial quotients give a real irrational. To realize 0<L<infinity choose each sufficiently late next partial quotient A_n=ceil(exp(q_n^L)). Then q_next=A_n q_n+q_prev, so log q_next=q_n^L+O(log q_n) and log log q_next/log q_n tends to L. To realize L=infinity choose A_n=ceil(exp(q_n^n)). To realize L=0 while still Liouville, choose A_n=q_n^n for sufficiently large n: then log q_next=O(n log q_n), log log q_next/log q_n tends to zero since q_n grows at least exponentially with n, while the convergents approximate with exponent tending to infinity. Bounded quotients or finite irrationality exponent also imply L=0 directly. Thus the entire spectrum for a fixed rational anchor is achieved by explicit continued-fraction constructions.

The set of positive logarithmic type has Hausdorff dimension zero: for each rational ell>0, infinitely many approximations with log q_next>=q^ell imply |alpha-r/q|<exp(-q^ell)/q. In a bounded slope interval there are O(q) choices of r, and the sum over q of the d-th powers of these covering diameters converges for every d>0. Take the countable union over ell>0. In particular a fixed zero-type anchor has arbitrary logarithmic savings for almost every endpoint; yet the Baire-generic obstruction from A76 gives failure of every positive log power. Alternatively the set L=infinity is residual via the dense open unions of strict approximations |alpha-r/q|<exp(-q^ell)/(2q) at arbitrarily large denominators, using Legendre's criterion to ensure the sufficiently strong approximants are convergents. This is compatible with the measure-zero conclusion.

For equal nonzero types, a comparison with a rational-reference band is not sufficient because the other endpoint can have a matching error at the same scale. In A76's dense Liouville cancellation family the selected huge quotients have L=infinity, and all rational-square multiples also have L=infinity (the reduced approximants have denominator proportional to q and exponential errors). Nevertheless their pairwise primitive errors have arbitrary log savings. Thus equality cannot be asserted for equal types without a resonance condition. The present theorem gives a complete classification in the fixed zero-type anchor and unequal-type regimes, and a sharp upper guarantee in general.

## 6. Evidence and limits

Source: MO 518544, 2026-12-09. The elementary curved-boundary and Mertens inputs are classical; the new combination is the uniform arbitrary-log radial reduction, the loss-free exponent upper bound by two-scale packing plus a subpolynomial Mobius cutoff, and the matching unequal-type lower obstruction. Closest general comparators remain Nowak (1997) on primitive starlike regions and Widmer, *Weak admissibility, primitivity, o-minimality, and Diophantine approximation*, Mathematika 64 (2018), 475--496, doi:10.1112/S0025579318000049 (different geometric setup). No global priority verdict is claimed. The rational dyadic quarter-power upper conjecture remains open. This theorem concerns logarithmic savings and is not an additional complete original-question solution count.

Lean 4.36.0-rc2: all ten named finite packing lemmas in `sims/LogType5.lean` kernel-check, with only propext and Quot.sound. The real/analytic proof is written, not claimed formalized. The mathematical proofs establish the infinite assertions independently of any finite regression.
