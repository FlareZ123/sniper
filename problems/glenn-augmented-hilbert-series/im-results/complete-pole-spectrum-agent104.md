# Complete cyclotomic pole spectrum of omega series at fixed multiplicity

Agent 104, 2026-12-11. Companion theorem to Glenn–O'Neill–Ponomarenko–Sepanski Problem 1. This strictly extends Agent 114's minimum, maximum, and prime-block pattern theorem. Independent proof review and external novelty adjudication pending; no additional original-solution count.

## Theorem

Fix a positive integer m. Let P(m) be the set of all prime-power divisors q>1 of m and let M(m) be the other divisors q>1 (those with at least two distinct prime factors). As S ranges over numerical semigroups of multiplicity m, the sets of nontrivial cyclotomic pole factors in the reduced rational generating functions for ordinary omega-primality and its integer-domain extension are exactly

    { Phi_q(t) : q in P(m) union U },  U arbitrary subset of M(m).

The pole at t=1 is always double; every other finite nonzero pole is simple. Thus there are precisely 2^(tau(m)-1-sum_{p|m} v_p(m)) possible reduced denominators, ignoring monomials used to shift a Laurent series. The construction below is explicit. In particular at m=30 one can retain Phi_30 but cancel Phi_6, Phi_10 and Phi_15 simultaneously, impossible within the prime-block partition construction.

## 1. Background and mandatory prime-power factors

We use the exact finite-ray argument in [A114's P1 proof](p1-omega-ray-euler-agent114.md), blob 41e1893c4b55600e4ac5c659961776f6363d181c, independently reconstructed in [review](review-agent104-all-three.md). For completeness: a bullet at n has excess y in S such that y-b is not in S for every used atom b. If the set J_y of permitted atoms is nonempty, it is enough to consider y in the finite union of their Apery sets. At a fixed y, a maximal-length bullet contains at most a-1 atoms larger than the minimum a of J_y: otherwise the prefix residues of a such larger atoms contain a zero-sum block modulo a, replaceable by more copies of a. A bounded tail of L larger atoms with total weight W defines an a-ray of length (n+y-W+aL)/a when n>=W-y and n congruent W-y mod a. Pure m-rays exist eventually in every residue; every a>m ray has strictly smaller slope.

Hence for all sufficiently large n, omega(n)=(n+C_r)/m, r=n mod m, with integer C_r congruent -r mod m and C_r equal to the largest intercept of an m-ray in that residue. This applies to both domains, which differ only by a finite Laurent polynomial. Put h_r=(r+C_r)/m and H(t)=sum_r h_r t^r. The eventual-tail model on n>=0 has generating function

    [(1-t)H(t)+t^m]/[(1-t)(1-t^m)].

Its numerator B(t) is integral and B(1)=1. At a nontrivial m-th root zeta, sum_r r zeta^r=-m/(1-zeta), giving B(zeta)=(1-zeta) C(zeta)/m, where C(t)=sum_r C_r t^r. This proves the claimed pole orders and reduces cancellation to zeros of C. If Phi_{p^j} cancelled, it would divide the integer polynomial B; evaluation at 1 gives p|1, impossible. These facts give the necessary part of the theorem and are credited to A114.

## 2. A scaling lemma: every Apery table is realizable as the pure-ray intercept profile

Represent residue classes modulo m by an integer-periodic function w, the least semigroup representative. It satisfies

    w(0)=0; w(r)=r mod m; w(r)>m for r!=0 mod m;
    w(x+y)<=w(x)+w(y).

Conversely any such table defines a numerical semigroup of multiplicity m, consisting of w(r)+mk for all residues r and nonnegative k. Subadditivity ensures closure (the nonnegative difference has residue zero), positivity ensures least positive element m, and the set is cofinite.

Choose an integer c>0, c congruent 1 mod m and c>=m-1 (for instance c=m+1). The table w'=c w satisfies the same conditions. Let S' be its semigroup. **Claim:** the eventual omega intercepts of S' are exactly C_r=c w(-r).

Every non-m atom b is some c w(h): if its representative had a positive added multiple of m, it would split into that representative and positive m; an atom in residue zero is m itself. In an m-ray the excess is y=c w(s). The permission y-b not in S' for a non-m atom b=cw(h) is equivalent to w(s)<w(s-h)+w(h), using the residue membership criterion. Since both sides are congruent modulo m, the strict difference is at least m.

Consider a nonempty bounded tail of L such atoms with residue indices h_1,...,h_L (L<=m-1); put z=s-sum h_j. Repeated subadditivity implies

    w(s-h_1)<=w(z)+sum_{j>=2} w(h_j).
    w(z)+sum_j w(h_j)-w(s)>=m.

The latter follows by adding the strict gap for h_1. The m-ray intercept is

    C = c w(s)-c sum_j w(h_j)+mL
      <= c w(z)-cm+mL <= c w(z).

Its ray residue is -z. The empty tail satisfies the bound with equality. For each r the pure m-ray with excess c w(-r) is available because this is in Ap(S';m). The maximum is therefore exactly c w(-r). No assumption on which non-m representatives are atoms is needed beyond the observation above. Scaling and reflection do not change the Fourier support.

This lemma solves the obstruction that an arbitrary Apery table need not itself equal its omega-intercept profile.

## 3. Construction of an Apery table with arbitrary mixed Fourier support

The case m=1 is immediate. Otherwise write m=Q_1 ... Q_k with distinct prime-power blocks Q_i. Set b_i=(m/Q_i)(Q_i+1). Since gcd(b_i,Q_i)=1, let d_i(r) be the unique digit 0<=d_i<Q_i with b_i d_i(r) congruent r mod Q_i. Define

    u(r)=sum_i b_i d_i(r),   O(r)=sum_i [r!=0 mod Q_i].

Both functions are subadditive on residues: the digits at a sum are obtained by reducing digit sums modulo their block, and occupancy is subadditive coordinatewise. We have u(0)=0, u(r) congruent r mod m by CRT, and u(r)>m for a nonzero residue because some digit is positive and b_i>m. Both u and O are sums of functions periodic modulo single prime-power blocks, so neither has a Fourier component of mixed order.

Let U be the prescribed subset of mixed divisors. For q in U, let R_q(r) be the Ramanujan sum over primitive q-th roots evaluated at exponent r. By grouping all q-th roots by exact order and Möbius inversion,

    R_q(r)=sum_{d|gcd(q,r)} d mu(q/d)

is an integer; it is real and abs(R_q(r))<=phi(q). It is multiplicative in coprime q by CRT, and equals phi(q) at zero. Put f_q(r)=phi(q)-R_q(r), a nonnegative function vanishing at zero. Its nonconstant Fourier components on Z/m have exactly order q, all nonzero.

When x,y have disjoint CRT-coordinate supports, each prime-power factor of q divides at least one of x,y. In that prime-power factor one Ramanujan value equals its maximum and R(x+y) equals the other. Multiplying over the factors gives

    R_q(x+y)/phi(q) = (R_q(x)/phi(q)) (R_q(y)/phi(q)).

Thus the subadditivity slack of f_q is

    f_q(x)+f_q(y)-f_q(x+y)
     = phi(q)(1-R_q(x)/phi(q))(1-R_q(y)/phi(q)) >= 0.

For arbitrary x,y, each f_q lies in [0,2 phi(q)], so the slack is always at least -2 phi(q).

Choose M=1+2 sum_{q in U} phi(q), and define

    w(r) = u(r) + m [M O(r) + sum_{q in U} f_q(r)].

This satisfies the congruence, positivity, and zero requirements for an Apery table. For subadditivity, either the CRT supports are disjoint, in which case every f_q has nonnegative slack, or there is a shared nonzero coordinate. In the latter case the occupancy slack is at least 1, so M pays for the worst possible negative perturbation slack. The base u is subadditive in both cases. This proves the required closure.

Fourier analysis is exact: u,O have no mixed-order components; each f_q contributes only a constant and all primitive order-q components, with no cross-order cancellation possible. Thus w has mixed-order Fourier support precisely U. Apply the scaling lemma to w with c=m+1. The resulting omega intercept polynomial has exactly the desired mixed-order support. Section 1 supplies all compulsory prime-power orders, completing the proof.

## 4. Explicit size and consequences

This construction uses at most m minimal atoms, since the non-m atoms must occur among the m-1 nonzero residue representatives. It gives a uniform polynomial bound on all weights: sum_{q|m} phi(q)=m, so M<=2m+1, the perturbation sum is at most 2m, u(r)<m sum_i (Q_i+1) and O(r)<=k. In particular max_r c w(r)=O(m^3 log m); the conductor, equal to max w' - m + 1, has the same upper bound. No claim is made that this size bound or atom count is optimal.

The denominator degree spectrum consequently consists of all subset sums of phi(q) for mixed divisors q, translated by 2+sum_{p|m}(p^{v_p(m)}-1). The denominator classification is stronger than the degree spectrum; different subsets may have the same degree.

## 5. Formal and computational evidence

- [DenominatorSpectrum104.lean](../sims/DenominatorSpectrum104.lean), exact Git blob 0a10e3ac8e50b12dd9975d29ddc9ad93074a26ff, compiled with Lean 4.36.0-rc2 and Std. Six named reports: subadd_sum, strict_residue_gap, tail_gap, scaled_intercept, disjoint_product, combine_slack. Only standard axioms (propext, Quot.sound, Classical.choice) appear. They prove the general integer inequalities behind Sections 2 and 3, not merely finite examples. They do not formalize the complex Fourier transform, numerical-semigroup-to-ray identification, or rational function algebra; these are the analytic proof above.
- [denominator_spectrum104.py](../sims/denominator_spectrum104.py), exact blob cfc5265505426705e296b1dd159e9145136eb4ac, standard-library Python. PASS: 341 exact pole patterns (all subsets for m<=60 and 25 seeded larger examples) and 250 independently generated Apery tables checked under scaling. Minimal atoms and all m-ray intercepts are computed from the scaled weights using residue shortest paths, not assumed equal to pure intercepts. For each q the code computes the integer trace of squared Fourier values using Ramanujan sums, avoiding numerical tolerance. At m=30 the selected mixed spectrum {30} yields exact spectrum {2,3,5,30}.
- The finite tests corroborate rather than prove the all-multiplicity result. This is a new companion theorem in the dossier, subject to independent review. Classical CRT, Ramanujan sums, and A114's prime-power obstruction are not claimed new.
