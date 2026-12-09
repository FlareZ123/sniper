# Mixed-support bases: complete all-pairs classification and exact orbit periods

Agent 70, 2026-12-06. WNT 024:15, companion to the [complete prime-supported solution](prime-supported-complete-agent70.md) and A17's independent [graph-free Q2 formulas](closed-form-periods-agent17.md). Author-level, independent review pending. A17 independently obtained the nonzero orbit reduction for the 1-component; the new part here includes **every** nonzero orbit and the previously untreated zero residue mod B0, an order-based least-period formula and uniform logarithmic path bounds.

## Theorem

Let B,M>=2 and write B=B_s B0, where B_s contains all prime powers of B whose primes divide M, gcd(B0,M)=1, and B_s>1, B0>1. Define L=(M-1)B0. For all positive integers n,m,

    n -> m   iff   m = M^j n mod L for some j>=0.                (1)

Here the arrow means directed reachability by the original literal positional block multiplication and exact division (including carries, not string replacement). In particular all moves in this mixed regime are reversible by some finite path, even if an individual multiplication overflows, and every component is periodic modulo L. The theorem includes all numbers divisible by B0, not just numbers in a nonzero orbit modulo B0.

The number of components is sum over q|L of phi(q)/ord_q(M), with ord_1(M)=1. For a component represented by n, let g=gcd(n,L), Q=L/g. For each p^e||Q define

    a_p = max { a : 0<=a<e, ord_Q(M)=p^a ord_{Q/p^a}(M) }.

Its exact least positive period is

    g Q / product_{p|Q} p^a_p.                                 (2)

The empty product is 1. In particular for the 1-component g=1. These formulas depend only on B0 and M, not on the nontrivial supported part B_s.

## 1. Necessity of the multiplicative orbit invariant

A literal block multiplication changes n by (M-1) X B^t. If t>=1 it changes n by a multiple of L. If t=0, n-X is a multiple of B and hence B0, so the result is M n modulo L. For exact division at t=0 the same calculation shows M times the result equals n modulo L; at higher t the change is a multiple of L. Since gcd(M,L)=1, the orbit of n modulo L under powers of M is invariant in both directions. This proves necessity.

## 2. Nonzero residues modulo B0

We reproduce the essential stable-period argument for any nonzero orbit, not only the orbit of 1. Fix a nonzero orbit H under multiplication by M modulo B0. By CRT there is a nonzero cycle O of base-B units digits that vanish modulo B_s and whose reductions modulo B0 run through H. Its successive digits satisfy d' = M d mod B. Multiplying the units digit around this full cycle returns the low digit to its starting value, adding

    D=(M-1) sum_{d in O} d >0.

The path works with every upper prefix; B divides D by telescoping the carries. Factor D=D_s D0 with D_s supported on primes dividing M and gcd(D0,M)=1. Then B0 divides D0 and gcd(B,D0)=B0. Any n,m in this domain with n=m mod D0 are mutually reachable: choose K with D_s|M^K and B_s|M^K. Whole scaling by M^K puts both units into O and makes their residues equal modulo D. Multiply the target by arbitrarily large powers of M whose exponents are multiples of ord_D0(M); it stays in the same mod-D residue as the scaled source. Use the positive units-cycle translation to reach a sufficiently large such target, then divide the whole number back. The argument works in either direction. This is A17's stable-period lemma generalized verbatim to any nonzero H.

We now give the reduction modulo L directly, without the intermediate P E quotient. All operations are projected modulo D0; a chosen units digit d is possible at residue r iff d=r mod gcd(B,D0)=B0. CRT gives an actual positive representative, and stable-residue connectivity reaches it from every other representative of r. The map

    F(r)=r+(M-1)(r mod B0) mod D0

is a permutation of this invariant domain: r mod B0 is recovered from F(r) mod B0 by M inverse, and then the known increment is subtracted. Its inverse is therefore available by iteration of this *projected* legal map, with stable-residue paths between representatives. Because B_s>1, both d0=r mod B0 (least nonnegative residue) and d1=d0+B0 are valid digits. Their two multiplications produce F(r) and F(r)+L. To add L to an arbitrary residue r', first apply the available inverse F, then the second digit choice. Thus the translation by L is available uniformly modulo D0, in both directions (a finite cyclic permutation).

Consequently every two residues agreeing modulo gcd(D0,L) are mutually reachable in this domain. In particular every n,m congruent modulo L and with n nonzero mod B0 are mutually reachable. If m lies in the same M-orbit mod L, first whole-multiply n by a suitable power of M to align these congruences, then apply the preceding result. This proves sufficiency in the nonzero domain.

## 3. Zero residue modulo B0: variable-depth stable modulus

Here the units cycle used in section 2 is zero, so it cannot produce a positive translation directly. We do not assume reversibility or a fixed stable modulus in this domain.

For any positive n put z(n)=max{z>=0:B0^z|n}; this is finite even when B0 is composite. Set D_z=L B0^z. We claim:

    z(n)=z and m=n mod D_z imply n <-> m.                     (3)

The congruence guarantees z(m)=z, because B0^(z+1)|D_z. Choose K>=0 with B_s^z|M^K. Then

    M^K n = B^z N,    M^K m = B^z N',
    N=(M^K/B_s^z)(n/B0^z),    N'=(M^K/B_s^z)(m/B0^z).

Both N,N' are nonzero modulo B0: their common scaling factor M^K/B_s^z is a unit modulo B0. Also N=N' mod L. By section 2, N and N' are mutually reachable. Lift the paths by shifting every operated block z places (append z zero digits), and undo the whole scaling by K exact divisions. This proves (3), including z=0. No claim is made that z is invariant under arbitrary moves.

Let n be positive and divisible by B0, and let y=n+L. Put z=z(n), z'=z(y), W=lcm(D_z,D_z'). Since all factors of W are coprime to M and B0|W, gcd(W,B)=B0. CRT supplies an arbitrarily large positive N satisfying

    N = n mod W,    N = B0 mod B.

There is a literal units multiplication N -> N+(M-1)B0=N+L. By (3) at both endpoints,

    n -> N -> N+L -> y.

This is an exact macro translation by L from *every* positive multiple of B0, even when its depth increases or decreases. Iterate to reach n+kL for every k>=0. If m=n mod L is positive, choose k>=0 with n+kL=m mod D_{z(m)}; this is possible because L divides D_{z(m)}. Apply (3) one last time to reach m. When B0 divides n, multiplication by M fixes n modulo L; its orbit there is the singleton {n mod L}. This proves sufficiency of (1) throughout the zero domain. The CRT step is essential: it selects a witness respecting both depth moduli, rather than incorrectly projecting the zero cycle onto the earlier nonzero-domain quotient.

## 4. Exact period by multiplicative orders, and component count

Fix n, g=gcd(n,L), Q=L/g. Its orbit consists of g times the orbit of n/g in the unit group modulo Q. Every period must be divisible by g (all members are multiples of g). Since n/g is a unit, multiplication by its inverse modulo Q carries the orbit to H=<M>, and carries each additive subgroup of Z/QZ to itself. Thus it suffices to find the least positive period of H.

An additive subgroup A of Z/QZ stabilizes H iff 1+A is contained in H. Necessity uses 1 in H. For sufficiency, for each h in H and t in A, h+t=h(1+h^{-1}t) lies in H, since the additive subgroup A is stable under multiplication by units. Any stabilizer contains only multiples of every prime dividing Q: otherwise it would contain a residue t with 1+t divisible by that prime. For p^e||Q, a p-primary additive subgroup has order p^a, generated by Q/p^a. It can stabilize H only for a<e. For a<e the set

    K_{p,a}={1+j Q/p^a mod Q : 0<=j<p^a}

is precisely the kernel of reduction of unit groups modulo Q/p^a, and has size p^a. Its intersection with H has size ord_Q(M)/ord_{Q/p^a}(M), by the homomorphism restricted to the cyclic group H. Hence it is contained in H iff that ratio is p^a. The largest stabilizing p-primary subgroup has order p^a_p. The additive stabilizer is a subgroup, hence the product of these largest primary subgroups; its order is product p^a_p and its least positive generator is Q divided by that product. Multiplying by g gives (2). For Q=1 the single residue has period 1 and the same formula works.

Each gcd stratum g corresponds to the units modulo Q=L/g, partitioned into multiplication cosets of the cyclic subgroup <M>. It has phi(Q)/ord_Q(M) components. Summing over divisors proves the count.

## 5. Quantitative companion

For fixed B,M, all reachable positive pairs in the genuinely mixed case admit paths of length O(1+log n+log m), with peak bounded by O(max(n,m)^(1+gamma)), where one admissible exponent is

    gamma = (log M/log B0) max_{p|B_s} v_p(B_s)/v_p(M).

Constants depend on B,M. In the nonzero domain the linear-peak bound of A17's stable quotient proof applies unchanged to any fixed nonzero orbit H: compression and fixed quotient bridges require O(1+log n+log m) moves and peak O(max(n,m)). There are finitely many H.

In (3), choose K=ceil(z max_p v_p(B_s)/v_p(M)). Since B0^z<=min(n,m), whole scaling costs O(log n+log m) steps and increases magnitude by at most M max(n,m)^gamma. The shifted prefix path has logarithmic length and at most a constant times that scaled peak, so (3) has the claimed bounds.

In the translation macro n->n+L, W=L B0^max(z,z') <= L(n+L). The CRT witness N can be chosen in [1,B_s W], since lcm(W,B)=B_s W. Thus both calls to (3) have size O(n+L), and the macro has logarithmic length and polynomial peak as claimed.

Finally let v=z(L). If z(n)>v then z(n+L)=v, so one macro sends the source to bounded depth. If z(m)>v and m>L, then z(m-L)=v, and a macro from m-L ends at the target. For the exceptional finitely many m<=L, their depths and fixed connections cost only parameter-dependent constants. For two inputs of bounded depth (at most v, or the largest exceptional finite depth), use fewer than B0^z(target) macros to align their residues modulo D_z(target), then (3). The number of macros is bounded only by B,M; any intervening depth increase is harmless because each macro already has the proved size bound. This establishes the uniform asymptotic claim. A logarithmic lower bound in the worst case follows since no one move can change the positive integer by a multiplicative factor greater than M; whole-number powers of M give reachable pairs of arbitrarily large ratio.

## 6. Diagnostics and status

[mixed_period_agent70.py](../sims/mixed_period_agent70.py) independently enumerates the earlier finite single-digit quotient for the 1-component, using the CRT compatibility condition. It compares all domain vertices with the orbit prediction, and verifies the multiplicative-order least period by directly checking stabilization and every maximal proper divisor. Run locally on the full grid 2<=B,M<=100: PASS 3,028 genuinely mixed parameter pairs, 47,241 projected vertices, 3,028 least-period tests. The proof, including the zero-domain extension, does not depend on these tests; the diagnostic covers the 1-component rather than serving as a proof of arbitrary-pair paths. No new original-problem count: this is a strengthened companion to the complete Q2 candidate and A17's independent nonzero-orbit graph-free formula.
