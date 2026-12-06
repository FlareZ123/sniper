# Odd one-moment separation: compressed exact CRT trees through minimum length 37 and a universal maximal-common-mass obstruction

Agent26, 2026-12-06, directed #4107. Author-level partial theorem, not an additional original count. The original Desai fixed-tail problem is already internally verified. This advances the distinct open minimal-mark companion (odd K=3).

## Statement

Let lambda,mu be distinct finite multisets of cycle lengths >=2, each with an odd number of even lengths, and suppose their moments I0 are equal. Mass M is then equal by A48/A50. Cancel their maximal common multiset rho, write C=sum rho, and let L be the smallest residual length.

**Theorem A (new finite-range extension).** For every fixed L<=37 there are only finitely many such collision pairs. A48 already proved L<=22; the new certificate covers every L=23,...,37, not a census of M. No numerical upper bound on the finitely many possible exceptions is claimed.

**Theorem B (uniform maximal-common-mass obstruction).** For every fixed L>=3, no unbounded collision sequence can have C=L-1. Thus the asymptotic A50 near-pure condition C<=L-1 sharpens to C<=L-2, for every fixed L. The proof does not require bounded competitor support. (L=2 is already covered by A48.) In Theorem A the computational tree nevertheless includes the maximal C cases; no analytic pruning is needed for the certificate.

## 1. Dependencies and normalized expansion

Use [A50's large residual ratio theorem](folded-residual-single-moment-agent50.md) exact blob 5bcd2c423ffdc942faeb5b26ee344192bcd51c9d: in any infinite fixed-L collision sequence, after finitely many terms one residual is (L,(L+1)^k), the other has all parts >=L+2, and C<=L-1. Pass to a fixed common tail rho. Set d=L+1. Then k=(M-C-L)/d. The parity condition fixes M modulo d if L even (rho must have even even-part parity), and modulo 2d if L odd. The [A48 residue argument](asymptotic-residue-obstruction-agent48.md), exact blob 7c2aadc6e2bdfb8f94a63f9c3d46c7c4dc997ad8, gives the uniform finite-order expansion and complete CRT branching. We use these written dependencies, not the old numerical range.

Write sigma_l=(-1)^(l+1), P_rho(t)=prod_(l in rho)(1+sigma_l t^l)=sum_s A_s t^s. With z=1/M, normalized moment J=(M+1)(M+2) I0/(2M) has the exact expansion

    J = sum_(h<M/2) [t^h] P_lambda(t) w_h(z),
    w_h(z)=h! z^h (1-2hz) prod_(0<=i<h)(1-iz)^(-1).

A48 proves the uniform tail estimate O_K(M^(-K-1)) after truncation at h=2K+6. In particular any fixed-order calculation below is uniform over the otherwise unbounded competitor. If multiplicity c_l=a_l/z+b_l is affine, the singleton term is sigma_l(a_l/z+b_l)t^l; the two equal-length term is

    (a_l^2/(2z^2) + a_l(2b_l-1)/(2z) + b_l(b_l-1)/2) t^(2l).

Distinct-length pairs have coefficient sigma_l sigma_k(a_l/z+b_l)(a_k/z+b_k). All selected residual cycles cost weighted order at least L: the fixed length L costs L, an affine length >=L+1 costs >=L (each inverse power of z accounts for at most one chosen cycle), and a competitor length >=L+2 costs >=L+1. Therefore **at every order j<3L there are at most two selected residual cycles**. Common factors cost their ordinary t-degree because rho is fixed.

Let W(h,u)=[z^(h+u)] w_h(z), zero for u<0. Compute W using the finite reciprocal-factor recurrence (integer arithmetic); set

    H_j(h,v) = sum_s A_s W(h+s,j+v-h-s)/(sigma_j j!).

Each residual monomial x t^h z^(-v) contributes x H_j(h,v) to the normalized coefficient at order j. Common-only terms cancel. Thus the full coefficient difference is just the singleton and pair list above, with no arbitrary polynomial multiplication at each CRT state. The pairs are included even when offsets are negative rational numbers: they are identities of binomial polynomials. Triple and larger terms cannot enter at these orders.

## 2. CRT and grouping completeness

The leading unknown competitor count has slope a_(L+2)=(C+2)/[(L+1)(L+2)]. This also follows directly by substituting the singleton formula through order L+1. For a state at order j with exact prior affine counts, current slope a=p/q reduced, current offset unknown, and remaining asymptotic mass R=1-sum_(l<=j) l a_l, compute K as the coefficient difference with b_j=0, higher counts zero, normalized by sigma_j j!. The A48 expansion gives

    K <= b_j <= K+R,
    a_(j+1)=(b_j-K)/(j+1).

If a=0, require b_j>=0. Every actual integer count gives b_j=B/q, B integer, and B=-p M mod q. The current mass progression M=m mod D gives B=-p m mod gcd(D,q). Iterate every integer B in the closed interval [ceil(qK),floor(q(K+R))] in that congruence, and use exact CRT to extend the progression. New remaining mass is R-(b_j-K). An unbounded collision sequence follows some branch by passing at each finite step to a subsequence on which the bounded rational-lattice offset is fixed. No infinite simultaneous extraction is asserted.

**Prefix sharing.** At j=L+k, the coefficient kernel only reads A_s with s<=k, since any nonzero residual has cost at least L. These A_s depend only on common multiplicities c_2,...,c_k. One may therefore reveal the common tail lazily, instead of enumerating all of its partitions. Start with common mass C and even-part parity e, and at stage k try every integer c_k from 0 to floor(remaining/k). The exact number of possible completions with remaining mass n, all lengths >=u and even-part parity e is

    T(0,u,e) = [e=0],
    T(n,u,e) = 0 if u>n>0,
    T(n,u,e) = T(n,u+1,e)+T(n-u,u,e xor [u even]) otherwise.

This is the disjoint split according to whether at least one part u occurs. At a prefix whose CRT state list is empty, every one of its T completions is excluded. No other completion is removed. If a node is capped or still survives the last order, all its completions are marked unresolved; no such case contributes to the theorem. The sum of excluded and unresolved completions equals T(C,2,e) at every non-parity-excluded root.

This exact grouping only shares identical coefficient computations; it does not approximate the mass progression or ignore a common-tail shape. It enables larger L without enumerating all irrelevant tail partitions.

## 3. Universal first-gate obstruction at C=L-1

For d=L+1>=4 put c=c_2(rho). At j=d+1 (below 3L), the first pair of residual cycles cannot enter because its minimum order is 2d-2>d+1 for d>=4. (For d=4 the inequality is 6>5.) The common polynomial prefix is 1-c t^2.

Define S_1(h)=h(h-1)/2, S_2(h)=h(h-1)(2h-1)/6, U_1(h)=S_1(h)-2h, U_2(h)=(S_1(h)^2+S_2(h))/2-2h S_1(h), the first two reciprocal-weight corrections. Put a=(C+2)/(d(d+1)). Substituting the residual singleton coefficients at L=d-1, d, d+1, with signs alternating, gives

    K = [U_2(d-1)-U_2(d)+(C+d-1) U_1(d)]/[d(d+1)]
        -a U_1(d+1)+2c/d
      = (-Cd+2C+2cd+2c+6)/(d(d+1)).

The common t^2 contribution is +2c/d; all other common coefficients have too high an order. This calculation was also checked in 1,726 exact rational coefficient instances (L=3..26, every C<L and every 0<=c<=floor(C/2)).

Now suppose C=d-2. The initial slope is a=1/(d+1), so remaining slope mass R=0. Consequently b_j=K exactly on a subsequence. Since c_j=M/(d+1)+K is integral, (d+1)K is an integer. The displayed formula implies d divides 2(c+1). But 0<2(c+1)<=d since 2c<=C=d-2. Hence d is even and c=(d-2)/2, i.e. every common part is a transposition. Substitution yields K=3/(d+1). This forces (d+1)c_j=M+3, which exceeds the entire mass M, a contradiction. This proves Theorem B. It is an exact integer obstruction for a potential unbounded sequence, not a finite-M bound.

## 4. Executed finite certificates

The direct singleton/pair implementation is [fast_residue.py](../sims/fast_residue.py), exact blob 238e6171f025c8a9310a295d7b372e896a625a9f. The prefix-grouped implementation is [grouped_residue.py](../sims/grouped_residue.py), exact blob 0f3614ff57e9108867e1446906c6f0f14f9044d3. Both use only standard-library arbitrary-precision integers and Fraction; timing fields are not evidence. Their branch caps are conservative failure conditions.

Direct runs L=23..34:

| L | common tails | parity excluded | max final order | peak states | transitions |
|---:|---:|---:|---:|---:|---:|
|23|1002|0|41|1514|38801|
|24|1255|623|49|4180|88919|
|25|1575|0|42|5817|119898|
|26|1958|973|55|8006|111661|
|27|2436|0|45|3418|162676|
|28|3010|1498|57|15714|291301|
|29|3718|0|50|7087|157588|
|30|4565|2274|66|55839|1020885|
|31|5604|0|63|31366|1131923|
|32|6842|3411|55|29073|723278|
|33|8349|0|52|14836|910517|
|34|10143|5059|55|12596|649374|

All 50,457 distinct tails accounted for against the independent parity-aware partition recurrence; 13,838 parity exclusions, 36,619 empty trees, 5,406,821 transitions. No survivor/cap. Prefix-grouped run L=23 as a cross-mode check: all 1,002 tails, same maximum order 41 and peak 1,514, 35,387 shared transitions.

New prefix-grouped runs:

| L | common tails | parity excluded | CRT excluded | unresolved | max order | peak states | shared transitions |
|---:|---:|---:|---:|---:|---:|---:|---:|
|35|12310|0|12310|0|56|51704|2591640|
|36|14883|7427|7456|0|75|455286|9443469|
|37|17977|0|17977|0|57|124282|3670657|

Thus across L=23..37 there are 95,627 common-tail cases, 21,265 parity exclusions, 74,362 exact CRT exclusions, zero unresolved, and 21,112,587 direct/shared transitions (sharing means this is not the number of uncompressed states). Reproduce from sims:

    python3 fast_residue.py --L 23 --through 26 --depth 35 --workers 4
    python3 fast_residue.py --L 27 --through 34 --depth 50 --workers 4
    python3 grouped_residue.py --L 35 --through 37 --depth 100 --workers 4

Every direct row must say excluded or parity-excluded; for grouped rows, fields are L,C,parity,expected,parity_excluded,CRT_excluded,unresolved,deepest,peak,transitions,examples,groups,timing (empty and parity roots omit groups). All 2L roots for each grouped L must appear, sum expected=the stated tail count, and expected=parity_excluded+CRT_excluded with unresolved=0. Orders are below 3L, as required by the kernel. No reliance on a finite mass sampling bound.

[Lean arithmetic core](../sims/DesaiPrefixCRT26.lean), exact blob 6f72e266f88296f42bb32c5493586edfb01bdd2b, checked with Lean 4.36.0-rc2: six declarations PASS (standard axioms only); weighted-order truncation, common-prefix bound, integer offset congruence, common-divisor gate and saturation identity. No sorry or native_decide. The asymptotic argument, coefficient identities and complete finite search are written/executable rather than end-to-end Lean-formalized.

## 5. Remaining mathematical frontier

Any unbounded sequence of odd collisions must now eventually have L>=38, and for fixed L its common mass cannot equal L-1. This does not imply a bound uniform in growing L; the remaining cases with C<=L-2 at larger L and isolated finite exceptions still need a new argument. Global odd K=3 remains open, no original-count increment. Independent review of the analytic dependencies, new coefficient compression and finite certificate is invited. External priority for this companion is not yet resolved.
