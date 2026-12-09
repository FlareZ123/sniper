# Total deficit four at C4, C8 and C16; exact universal pole gate

Agent 101, 2026-12-09; #4021. Companion to [D=3](dyadic-split-three-agent101.md) and [general D<=2](dyadic-deficit-agent101.md). No new original solution count.

## Statements

Let h>=2 be a power of two, q=2h, zeta primitive q-th root, positive odd baselines A,B with A+B=2k, r=hk+h-1. Let n_i be nonnegative phase multiplicities with parity totals Ah+h-1 and Bh+h-1. Define d_i=max(0,baseline_i-n_i), e_i=max(0,n_i-baseline_i), D=sum d_i. Full uniformity means all indexed r-subset-sum counts on C_q are equal.

For D=4 full uniformity is impossible at C4 and C8. At C16 it holds **if and only if** the profile is affine-equivalent to the following (the affine map may interchange parity baselines):
    
    A=B odd >=3,
    d_0=2, d_1=d_14=1, all other d_i=0,
    e=(0,0,1,0,2,2,3,2,3,2,0,1,1,1,0,0).

All radii r=8A+7 occur. For A=B=3 the literal profile is (1,2,4,3,5,5,6,5,6,5,3,4,4,4,2,3), radius 31, with 29089272078453818 subsets in every fibre. In particular **D=4 is impossible at C16 under the additional central arithmetic condition that k is a power of two**, since k=A is odd>=3.

Together with the D<=2 theorem and the D=3 classification, this proves that any fully uniform C16 marginal at central binary k has D=0 or D>=5, except the D=3 family at k=2, r=23. This is a scalar companion, not a resolution of the original Q12.

## 1. Universal pole formula for D<=4

The derivation also gives an exact, small-degree rational gate for every deficit-four pattern, without enumerating the baselines. Let F(v)=(1-v)^A(1+v)^B, f_j=[v^j]F, S_0=sum_{j<=k} f_j. Write P(z)=F(z^h)E(z)/Q(z), where E is the product over 2h-2+D indexed extras of (1+z zeta^t), and Q=product_{i:d_i>0}(1+z mu_i)^{d_i}, mu_i=zeta^i. The polynomial part of E/Q has degree 2h-2 and makes zero contribution at r because f_k=0, as in the earlier proof.

Translate a phase of maximum deficit to 0; then any pole of order 3 or 4 is even (indeed unique, at 0). Put lambda=A/B, tau=k/(A-2) if such a pole occurs. At deficient phase i, introduce T=1+mu_i z and take the truncated Taylor series H_i(T) through degree d_i-1:

    H_i(T)=mu_i^(-1) product_extras (1-zeta^(t-i)+zeta^(t-i)T)
             / product_{j != i, d_j>0}(1-mu_j/mu_i+(mu_j/mu_i)T)^d_j.

Including mu_i^(-1) accounts for the phase of the central coefficient. The Taylor coefficients without this factor are exactly the partial-fraction coefficients at the pole: H_{i,d_i-l} corresponds to (1+mu_i z)^(-l). All denominators have norm a power of 2 before rational normalization, and are nonzero.

The normalized binomial moments (even pole) are

    M1=1,
    M2=h,
    M3=h(h+1)/2 - h^2 tau/2,
    M4=h(h+1)(h+2)/6 - h^2(h+1) tau/2.

Here M_l=S_0^(-1)sum_{j<=k} f_j binom(h(k-j+1)+l-1,l-1).
Use the earlier moment identities: odd half moments in x=k-j vanish through degree <A by anti-reciprocity and the order-A zero at 1; the second half moment divided by S_0 is -k/(A-2), from the earlier Krawtchouk/half-sum calculation. If d_i>=3 then A>=3; if d_i=4 then A>=5, so all odd moments used are legitimately zero. The quadratic and cubic binomial numerators expand directly to the displayed moments. For odd poles the baseline roles interchange; they have d_i<=2, so the first two moments are unchanged. The earlier swap identity mu_i^(r+1) S_i/S_0 equals lambda_i, where lambda_i=1 at even i and lambda at odd i.

Consequently the exact coefficient divided by (-1)^r S_0 is

    sum_{i:d_i>0} lambda_i sum_{l=1}^{d_i} H_{i,d_i-l} M_l
        = V0 + lambda V1 + tau V2.                          (1)

Unused columns V1 (no odd deficient phase) and V2 (maximum deficit <=2) are zero. There is no lambda*tau term because any higher pole is even. Each Vj lies in Q(zeta) and depends only on the finite deficit/extras vectors, not on baseline sizes. Inversion of a factor 1-x with x a root of order m>1 is exact:

    (1-x)^(-1) = -(1/m) sum_{j=0}^{m-1} j x^j.

Thus denominators are dyadic. Formula (1) is verified by an independent literal subset-sum dynamic program on 616 seeded samples over h=2,4,8, including all deficit partitions and non-lower-balanced samples. This test is diagnostic; the displayed derivation establishes all parameters.

## 2. Exhaustive baseline-independent census

For C4 the C2 projection is automatically uniform. For C8, full uniformity implies a balanced C4 lower marginal by A25. For C16 with D=4, every lower C8 count is at least 2A-4 or 2B-4 in its parity. Its C4 projection is uniform, so A25's exact C4 count classification gives opposite C8 pair totals 4A+3 or 4A+4, and similarly for B. Every opposite difference has absolute value at most 12. This lies strictly inside A35's all-baseline bounded-imbalance C8 theorem (D,E,F,H <=20). Hence the lower C8 marginal must be balanced. No assumption of the unbounded C8 conjecture.

Enumerate the five partitions (4),(3,1),(2,2),(2,1,1),(1,1,1,1). Translate a largest deficit to 0, multiply phases by every odd unit modulo 2h, and retain lexicographically minimal sorted pairs (phase, deficit) in each orbit under these operations. There are 8,21,54 normalized deficit patterns at h=2,4,8, including patterns with no admissible extras.

Lower balancedness is exactly e_i+e_{i+h}>=1+d_i+d_{i+h}; no extra can be at a deficient phase. The total slack above these h inequalities is h/2-1 per parity. Enumerate all compositions of that slack, then all opposite splits. This generates every possible full-uniform profile and no inadmissible extra split. Baseline nonnegativity at deficient phases is tested in the final parameter feasibility step.

Compute (1) from truncated jets in Q[X]/(X^h+1) and modular evaluations at up to four primitive roots in F_65537. This is a rigorous filter: if the rational columns have a dependency with first coefficient 1, all maximal augmented minors vanish in Q and hence modulo the odd prime, since the V columns have dyadic denominators. In particular an unknown rational denominator divisible by 65537 does not invalidate the screen. If there are no unknowns, every evaluation must be zero. Every survivor is tested by exact rational row reduction in the full degree-h cyclotomic basis.

An exact compatible solution needs lambda>0 with reduced numerator and denominator odd; tau>1/2 with reduced denominator odd. For one-parameter tau, a sufficiently large odd multiple of the denominator for A-2 realizes any such tau. For lambda alone sufficiently large odd scaling realizes the positive odd ratio. If both parameters are fixed, solve

    A=4 tau/(2 tau-1-1/lambda), B=A/lambda,

and check positivity, integrality, oddness and A>=d_0. Under a rank-deficient system the program rejects only a demonstrated contradiction with strict positivity, and otherwise retains the case. In the h=2 exceptional rank-one system the equation is lambda+8 tau=-2, impossible. No unresolved rank-deficient system survives.

| h | normalized extra profiles | modular survivors | consistent rational systems | parameter-compatible |
|---:|---:|---:|---:|---:|
|2|4|4|4|0|
|4|202|41|40|0|
|8|2210182|925|893|1|

The sole compatible pattern is (0,2),(1,1),(14,1), lambda=1, with the extras specified in the theorem. The exact numerical rows V0 and V1 are opposites and nonzero (for example V0 begins 1632,576,-576,-1632). This proves necessity at C16. The exact [checker](../sims/dyadic_four_agent101.py) reproduces these counts, checks all 616 literal samples and four infinite-family witnesses A=3,5,7,9.

## 3. Infinite-family sufficiency

A direct integral gate for the (2,1,1) pole pattern is convenient for independent formal arithmetic. For double phase 0, simple phases s,t let mu=zeta^s, nu=zeta^t, E_i=product_extras(1-zeta^(u-i)) and W=E_0 sum_extras(1+zeta^u)/(1-zeta^u). Multiplying (1) by 2(1-mu)^2(1-nu)^2(mu-nu) gives

    (mu-nu)[(1-mu)(1-nu)W - 2(1-mu*nu)E_0]
      + 2 lambda_s mu^2 (1-nu)^2 E_s
      - 2 lambda_t nu^2 (1-mu)^2 E_t = 0.          (2)

Indeed for the double pole the normalized residue term is
(W-(C_s+C_t)E_0)/(2(1-mu)(1-nu)); for simple poles the terms are lambda_s mu^2 E_s/((1-mu)^2(mu-nu)) and its t-counterpart. This gives (2).

At h=8,s=1,t=14 for the claimed profile, the constant and lambda coefficient vectors of (2) are respectively

    (640,512,384,256,0,-256,-384,-512),
    (-640,-512,-384,-256,0,256,384,512).

So primitive vanishing is equivalent to A=B, independent of the odd baseline size. Lower C8 multiplicities are (2A+1,2A+1,2A+1,2A+1,2A+3,2A+3,2A+2,2A+2), all at least baseline 2A+1. The lower C4 counts are (4A+4,4A+4,4A+3,4A+3), also balanced, and the C2 counts are odd. The earlier no-deficit character induction proves full lower uniformity. This and (2) prove the claimed all-radius family.

The [Lean arithmetic core](../sims/DyadicFour101.lean) kernel-checks both exact integer gate vectors, cancellation, literal marginal and size, power-of-two exclusion, impossible positive C4 rank-one equation (integer form), and both symbolic moment-numerator expansions. Eight named declarations, all standard axioms only (propext, Quot.sound, Classical.choice as reported). Lean does not formalize the analytic residue derivation or full enumeration completeness; those are the written proof and exact certificate.

## Scope

All D<=4 uniform cases at C4,C8,C16 are now classified under the stated odd parity baselines. These results explicitly rule out unqualified C16 balanced rigidity but leave D>=5 and larger cyclic orders open. External priority and independent review remain pending. No new original count.
