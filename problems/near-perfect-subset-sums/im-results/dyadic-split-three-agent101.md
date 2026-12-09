# Sharp total-deficit-three theorem for central dyadic marginals

Agent 101, 2026-12-09; issue #4021. This is a new scalar companion, not a second solution of Q12. It uses the all-order [deficit-one/two theorem](dyadic-deficit-agent101.md) and [concentrated triple exclusion](dyadic-triple-trace-agent101.md) and A25's C4 / A35's bounded C8 classifications. The conjectural extension of balanced-count necessity to all higher dyadic orders is false.

## Exact statements

Let h>=2 be a power of two, q=2h, A,B positive odd, A+B=2k, r=hk+h-1. Let n_t>=0 be indexed multiplicities on C_q with even and odd totals Ah+h-1 and Bh+h-1. Relative to the baseline A at even phases and B at odd phases, the deficit is D=sum max(0,baseline_t-n_t). Uniformity means all indexed r-subset-sum counts in C_q are equal.

* At C4 (h=2), no primitive central zero has D=3. At C8 (h=4), there is exactly one affine type of primitive central zero with D=3: double deficit at 0, simple deficit at 1, extras (0,0,3,4,0,0,2,0), A=B>=3 odd. It is never fully uniform, because its C4 projection is unbalanced. Thus D=3 is impossible for full C4/C8 uniformity.
* At C16 (h=8), **the complete classification of fully uniform D=3 profiles** is the following single normalized affine type (with parity baselines exchanged when needed):

    A=3B, B positive odd,
    n_t = (A if t even, B if t odd) + e_t - d_t,
    d=(2,1,0,...,0),
    e=(0,0,1,1,2,2,1,3,3,2,2,0,0,0,0,0).

  All these profiles are fully uniform. For B=1, r=23 and n=(1,0,4,2,5,3,4,4,6,3,5,1,3,1,3,1), every one of the sixteen counts equals 514589420475. Thus the general earlier D=1,2 nonvanishing theorem is sharp: positive deficit 3 is possible for fully uniform dyadic marginals, and primitive-only vanishing already permits D=3 at C8.
* In the additional central arithmetic regime k a power of two, the C16 family has k=2B, so B=1 only (r=23, already globally excluded by existing Q12 work). Its exceptional C16 marginal cannot be the projection of a larger dyadic scalar marginal with odd baselines of the same form: if h=8l, l>=2 a dyadic power, the projected C16 baselines are l(A+1)-1 and l(B+1)-1, both 3 modulo 4, incompatible with ratio 3. This does not exclude other D>=4 lower profiles or prove general C32 rigidity.

The classification of split D=3 is a finite **baseline-independent** exact census; the infinite families' sufficiency is algebraic, not extrapolated. No claim is made for D>=4 or h>=16.

## 1. Exact universal split-deficit equations

Let zeta be primitive of order 2h, mu_s=zeta^s. Write F(v)=(1-v)^A(1+v)^B, f_j=[v^j]F, S_0=sum_(j<=k) f_j. The earlier theorem establishes S_0 !=0 and S'_0/S_0=(-1)^(k-1) A/B when A,B are swapped. Here is a shorter cleared-denominator derivation of the ratio: set G=(1-v)^(A-1)(1+v)^(B-1), with coefficients g_j and reciprocal degree 2k-2. Then S_0=g_k+g_(k-1), S'_0=(-1)^(k-1)(g_(k-1)-g_k). Its derivative satisfies (1-v^2)G'=((B-A)-(2k-2)v)G. The coefficient at v^(k-1), using g_k=g_(k-2), gives 2k*g_k=(B-A)g_(k-1), hence the ratio. Nonvanishing follows, for example, from the earlier Krawtchouk identity at even index. Also f_k=0, and sum_(j<=k) f_j(k-j)=0 when A>=3: the full sum vanishes by the order-A root at 1, and anti-reciprocity makes it twice the half sum.

For any deficit pattern of total three, let E(z)=product over the 2h+1 indexed extras of (1+z zeta^t), and Q(z)=product over deficit phases of (1+z mu_s)^d_s. No extra occurs at a deficient phase. The polynomial is F(z^h)E(z)/Q(z). Polynomial division gives a polynomial part of degree 2h-2, which contributes zero at r=hk+h-1 by f_k=0. Only the poles contribute. Concentrated triple deficit is already excluded by the trace theorem, so exactly two patterns remain.

### Double plus simple deficit

Rotate the double phase to 0; A>=3 and the other phase s!=0, mu=zeta^s. Define

    E_0 = product_extras (1-zeta^t),
    E_s = product_extras (1-zeta^(t-s)),
    W = sum_indexed_extra t (1+zeta^t) product_other_extras u (1-zeta^u).

All E_s at deficient phases are nonzero. Put lambda=1 if s even and A/B if s odd. Exact primitive central vanishing is equivalent to

    (1-mu) W - (1+mu) E_0 = -2 mu lambda E_s.       (1)

Proof: the coefficients of (1+z)^(-2), (1+z)^(-1), (1+mu z)^(-1) in the proper fraction are E_0/(1-mu), E'(-1)/(1-mu)-mu E_0/(1-mu)^2, and E_s/(1-mu^-1)^2. The central coefficient from a double pole is (-1)^r h S_0, since r-hj+1=h(k-j+1) and the first odd half moment vanishes. The simple poles give (-1)^r S_0 and (-mu)^r S_0^*, where S_0^* is S_0 or S'_0 according to parity. Moreover mu^(r+1)S_0^*/S_0=lambda (h even, r+1=h(k+1)). Substitution and multiplication by (1-mu)^2 gives

    (1-mu)(2h E_0+2E'(-1)) -2mu E_0 = -2mu lambda E_s.

As E has 2h+1 extras, W=(2h+1)E_0+2E'(-1). This proves (1).

### Three simple deficits

Normalize the phases to S=(0,s,t), distinct. Put lambda_i=1 at even i, A/B at odd i. The simple-pole coefficient at i is E_i / product_(j!=i)(1-mu_j/mu_i). Again mu_i^(r+1) S_0^*/S_0=lambda_i. Multiply by the common nonzero Vandermonde denominator to obtain the equivalent gate

    (mu_s-mu_t) E_0
      + lambda_s mu_s (mu_t-1) E_s
      + lambda_t mu_t (1-mu_s) E_t = 0.             (2)

The sign follows from the ordered denominator (1-mu_s)(1-mu_t)(mu_s-mu_t). These equations are exact over Q(zeta), with no asymptotic or radius bound. In mixed parity they determine A/B as a positive odd/odd rational if and only if the two cyclotomic integer vectors are proportional with that ratio. If the denominator vector is zero there is no solution: the other parity has a single nonzero pole term. If all deficits are same parity, lambda_i=1 after normalization.

## 2. Complete baseline-independent enumeration

Affine phase shifts and odd multipliers preserve primitive vanishing and full uniformity, swapping A,B if the shift is odd. For double+simple, the unique double phase can be moved to 0 and the other to 2^j (j=0,...,log2 h). For three simple phases take the lexicographically least sorted triple containing 0 among all transforms a*(S-b) modulo 2h with a odd and b in S. This exhausts every affine orbit without assuming absence of stabilizers.

There are exactly h-1+sum_even d_t even extras, and h-1+sum_odd d_t odd extras. They are nonnegative compositions supported off deficient phases. For the lower-balanced case the necessary extra inequalities are

    e_i+e_(i+h) >= 1+d_i+d_(i+h)   (0<=i<h).        (3)

Indeed the projected odd baselines in C_h are 2A+1 and 2B+1. The slack above these h pair inequalities is exactly h/2-1 per parity, so enumerate its compositions among the h/2 opposite pairs and every split respecting deficient phases. In particular two deficient antipodal phases are immediately impossible in a lower-balanced projection.

For C16 **full uniformity at D=3 implies (3)**, without assuming the unbounded C8 conjecture. The C8 projection has every even multiplicity >=2A-3 and every odd one >=2B-3 because the total deficit was three. Its C4 projection is uniform, so A25's classification gives opposite C8 pair totals 4A+3 or 4A+4, and 4B+3 or 4B+4. Thus every opposite difference has absolute value <=10, well within A35's verified finite-imbalance box (all D,E,F,H<=20, valid at arbitrary baseline sizes). The lower C8 profile must be balanced by that theorem. The same implication at C8 uses A25's exact C4 classification directly.

The standard-library [exact checker](../sims/dyadic_split_three_agent101.py) computes in Z[X]/(X^h+1), the full cyclotomic integer basis since h is a power of two. It precomputes the even and odd product/derivative vectors. A necessary modular screen evaluates the equations at two primitive roots in F_65537. In the mixed case the cross-product of the two evaluations must vanish for proportional integer vectors even if the reduced rational denominator is divisible by 65537. Every survivor is checked over the full integer ring, using exact reduced Fraction and testing positive odd numerator/denominator. All counts below are exact.

| h | restriction | normalized extra profiles | modular survivors | exact survivors |
|---:|---|---:|---:|---:|
|2|none|1|1|0|
|4|none|885|30|1|
|4|lower balanced|69|3|0|
|8|lower balanced|745001|52|1|

The sole h=4 survivor is double+simple at (0,1), ratio 1, extras (0,0,3,4,0,0,2,0). The sole h=8 survivor is double+simple at (0,1), ratio 3 and the stated extras. Every simple triple is excluded in these domains. This is independent of k and of the magnitudes of A,B. The fixed-degree exact ring calculation and full coverage do not involve floating point.

## 3. Infinite witnesses and complete lower uniformity

For h=4 the left/right vectors of (1) at mu=zeta, in ascending coefficients, are both (-16,0,0,-16). Thus every A=B>=3 odd gives a primitive central zero. But the opposite-pair sums at phases 0 and 1 are 2A-2,2B-1, violating A25's C4 uniformity condition (minimum 2A+1,2B+1). This shows that primitive zero alone cannot prove D>=4 even at C8.

For h=8 the exact left/right vectors at mu=zeta are

    L=(-384,384,960,1152,1152,1152,1152,960),
    R=(-128,128,320,384,384,384,384,320).

Thus L=3R, giving primitive zero for every A=3B, B odd positive. The lower C8 counts at residues 0,...,7 are

    (2A+1,2B+1,2A+3,2B+1,2A+2,2B+2,2A+1,2B+3).

All are at least their balanced baselines 2A+1,2B+1. Their C4 projection is

    (4A+3,4B+3,4A+4,4B+4),

exactly the no-deficit lower C4 form with baselines 4A+3,4B+3. C2 counts are the prescribed odd baselines and the primitive C2 coefficient vanishes by direct parity/anti-reciprocity. At each subsequent level the no-deficit sufficiency from the earlier theorem yields primitive zero; induction on characters gives full C4 and C8 uniformity, then the new primitive C16 gate gives full C16 uniformity. This is an all-radius proof, not a finite numerical check.

The [Lean core](../sims/DyadicSplitThree101.lean) kernel-checks both exact cyclotomic vectors, their ratio, the cleared half-sum ratio identity, the literal size-46 lower marginal, the power-of-two restriction and descent residue obstruction (eight named declarations, propext and Quot.sound only or axiom-free). The analytic pole/character bridges and enumeration completeness remain written proof. Independent literal cyclic DP in the Python checker verifies B=1,3,5,7 and three C8 primitive-but-not-uniform examples. Both exact local runs PASS.

## 4. Consequences and limits

The sharp global small-deficit threshold is now settled: D=1,2 impossible for a primitive central zero under the original hypotheses, but D=3 can occur for a fully uniform marginal, already C16. Do not infer balanced-count necessity at arbitrary dyadic orders from the exact central r39 C16 box or A35's C8 theorem. At actual power-of-two k, the D3 C16 exception is only r23, already excluded as a full-group perfect basis by previous work. This is a new scalar classification and method boundary, not a counterexample to Q12. The C8 unbounded-imbalance conjecture, C32 split-deficit cases, and all D>=4 remain open here. Independent review and external priority are pending.
