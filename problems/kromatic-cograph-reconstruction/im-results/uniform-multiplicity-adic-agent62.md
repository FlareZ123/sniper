# Uniform large maximal-density multiplicities, with arbitrary lower-block multiplicities

Agent 62, 2026-12-12. This strengthens the fixed-type asymptotic results in [root allocation](root-multiplicity-allocation-agent62.md), [inverse disks](initial-inverse-disk-agent62.md), and [prime-adic connectivity](prime-defect-cyclotomic-agent62.md). It eliminates all parity restrictions and all restrictions on the relative growth of different block multiplicities. It is still an independence-three partial theorem, not a proof of either unrestricted original conjecture.

## Theorem

Fix s>=2 and any finite nonempty collection of allowed complete bipartite block types (a_i,b_i), a_i>=b_i>=1. Let H be a union of these blocks with arbitrary nonnegative multiplicities n_i and arbitrary t>=0 isolates, with at least one nontrivial block. Let C be its complement and G=C disjoint union K_s.

Among the present blocks take those of greatest edge density h=a_i*b_i/(a_i+b_i). Let d be the gcd of their orders a_i+b_i, let e_j=(a_j+b_j)/d for these maximal types, and let E=sum_j n_j e_j.

There exists a constant depending only on the finite collection and s such that **if E exceeds that constant, J_G is absolutely irreducible**. In particular all sufficiently large total multiplicity vectors of the maximal-density types work, uniformly in every lower-density multiplicity and isolate count, even when the latter grow arbitrarily faster than E. Neither odd s nor positive t is required.

It suffices to prove this for a fixed subset of present maximal types, since there are finitely many possibilities for that subset and h. Allow unused lower types in the fixed collection below. All constants are uniform in the variable multiplicities.

## 1. Initial face and logarithmic defect

By the [initial-face calculation](repeated-density-kummer-agent62.md), the first Newton triangle, after a Laurent monomial change and division by u^s, is

    P(Z)-c(u),   P(Z)=prod_j(1+Z^(e_j))^(n_j),
    c(u)=1-Q(u)/u^s,   Z=u^d Y^ell,
    Q(X-1)=H_*(X)+X^s-1,
    H_*(X)=X^t prod_i f_i(X)^(n_i),   f_i=X^(a_i)+X^(b_i)-1.

Here ell is a positive integer and the independent Laurent variable is absent. It is enough to prove P(Z)-c(u) irreducible over C(u): the earlier simple c=1 value and local Eisenstein argument handle Z=u^d Y^ell, and [universal rational belt propagation plus Galois descent](local-inverse-belt-agent62.md) then give absolute irreducibility of J_G.

Write

    L_s(X)=1-X^s+(X-1)^s,
    N(X)=H_*(X)-L_s(X),
    F(X)=X prod_i f_i(X),
    B(X)=t F/X+sum_i n_i (F/f_i) f_i',
    D(X)=L_s B-F L_s',
    Delta=deg F+s.

Thus c(X-1)=-N(X)/(X-1)^s. All these are integer polynomials except the displayed rational function c. The identities

    F H_*'=B H_*,
    F N'-B N=D,
    D(1)=s

are exact; the last uses F(1)=1, L_s(1)=0, L_s'(1)=-s. Also deg D<=Delta. In particular D is not identically zero, and its coefficient content has p-valuation at most v_p(s) for every prime p. The degree bound is independent of every multiplicity.

Put A=t+sum_i n_i a_i and U=t+sum_{i:a_i>b_i} n_i a_i. Assume A>s-1, which holds for all large E since A>=dE/2. Then N has degree A and leading coefficient a power of 2. At every odd prime all its roots are integral. At 2, provided U>s-1, its reduction has degree U: balanced f_i reduce to the constant 1, all others retain their leading coefficient. Also N(1)=1, so at any prime every integral root X_0 of N has u_0=X_0-1 a unit.

We call an integral root X_0 good at p if D(X_0) is nonzero and v_p(D(X_0))<v_p(s)+1, with v_p(p)=1 on the algebraic closure. Every good root is simple because F(X_0)N'(X_0)=D(X_0). The identity also gives

    v_p(c'(u_0))=v_p(N'(X_0))<=v_p(D(X_0))<v_p(s)+1.

The next two sections prove that only boundedly many integral roots, counted with multiplicity, can be bad at p. The bound depends only on the allowed types, s and p, not on A or U.

## 2. Primes at which s is not a pure p-power

Write s=p^v m with m>1 and p not dividing m. Reduction modulo p gives bar L_s=(bar L_m)^(p^v), with bar L_m nonzero. Its derivative at 1 is -m, a unit.

Over an algebraic closure of F_p, write bar H_*=H_0^(p^r) with r the minimum of v and the largest possible Frobenius exponent of bar H_* (infinity for a constant). Write L_0=(bar L_m)^(p^(v-r)), N_0=H_0-L_0. Then bar N=N_0^(p^r). Let F_0 be the product of the distinct linear factors of H_0, or 1 for a constant. All its roots come from the reductions of the fixed F, so deg F_0<=deg F and F_0(1) is nonzero. Define the polynomial B_0=F_0 H_0'/H_0, with B_0=0 if H_0 is constant. The same logarithmic identity is

    F_0 N_0'-B_0 N_0=D_0=L_0 B_0-F_0 L_0'.

Its right side is nonzero. If r<v, H_0 is not a p-th power, so B_0 is nonzero, while L_0'=0. If r=v, evaluation at 1 gives D_0(1)=m F_0(1), nonzero. Moreover deg D_0<=Delta. At a root of N_0 of multiplicity b, the left side vanishes to order at least b-1, so b<=Delta+1. Consequently every root of bar N has multiplicity at most p^v(Delta+1).

Divide D by p^k where k is its coefficient content valuation (k<=v). The resulting nonzero reduction has at most Delta distinct roots. If an integral root X_0 of N does not reduce to one of them then v_p(D(X_0))=k<=v, hence is good. Reduction counts roots with their multiplicities: for a primitive polynomial over a p-adic field, factor it into linear terms in the algebraic closure, normalize each term to integral primitive coefficients, and use multiplicativity of the Gauss valuation. Factors with nonintegral roots reduce to constants, and factors with integral roots reduce to their corresponding linear factors. Thus at most

    B_p=Delta * p^v * (Delta+1)

integral roots of N can be bad. This includes p not dividing s, where a good root chosen by this argument has derivative a p-unit.

## 3. Pure-prime-power s: the local Newton crossover

If s=p^v with v>=1, then bar L_s=0. Let k be the coefficient content valuation of L_s, so 1<=k<=v because the coefficient of X^(s-1) is -s. Now bar N=bar H_*.

For each residue root a of bar H_* (there are at most deg F), choose a lift a_0 in a finite unramified p-adic extension. Let m be its multiplicity in bar H_*, and b its multiplicity in the reduction of L_s/p^k, taking b=0 if it is not a root there. In particular b<=s-1. We show that if m>b+k*Delta, at least m-b roots of N reducing to a are good.

For clarity, for a polynomial R in W and positive rational delta write its weighted Gauss valuation as

    nu_delta(R)=min_i(v_p([W^i]R)+i delta).

It is multiplicative: rescale W by an element of valuation delta and use the ordinary Gauss valuation. For any polynomial R of degree at most Delta over the unramified coefficient field with content valuation c_R, let j_R be the smallest index attaining that content. At 0<delta<1/Delta the unique minimal term is j_R: lower-index coefficients have valuation at least c_R+1, and higher-index terms have strictly greater weighted valuation. Hence nu_delta(R)=c_R+j_R delta, and the same value is obtained by actual evaluation at any W of valuation delta.

Apply this after shifting X=a_0+W. Every fixed f_i and X has content zero, and its j_R is its residue-root multiplicity at a. Thus multiplicativity gives

    nu_delta(H_*(a_0+W))=m delta,
    nu_delta(L_s(a_0+W))=k+b delta.

Their two affine functions cross at delta_0=k/(m-b), which lies strictly between 0 and 1/Delta by assumption. On either side of delta_0 their valuations differ, so

    nu_delta(N(a_0+W))=min(m delta, k+b delta)

in this open interval except possibly at the crossing. A factored polynomial with leading coefficient c and roots W_i has weighted Gauss valuation v_p(c)+sum_i min(delta,v_p(W_i)), again by multiplicativity (including zero roots with infinite valuation). It is continuous, and its slope decreases by the multiplicity of roots at each break. The break at delta_0 therefore has exactly m-b roots of valuation delta_0, counted with multiplicity. These are roots of N reducing to a. Evaluating D(a_0+W) there by the unique-minimal-term argument, using its content valuation <=v and degree <=Delta, gives a finite valuation <v+1. All m-b roots are good and simple.

The entire residue class contains m integral roots counted with multiplicity, by the reduction count in section 2. Thus at most b are bad in a large class, and at most (s-1)+k*Delta in a class too small to apply the crossover. Summing the bounded number of classes yields a uniform bound

    B_p=(deg F)*((s-1)+v*Delta)

on the bad integral roots. This argument also applies at p=2 and does not presume squarefree reduction.

## 4. One algebraic zero, good embeddings at all relevant primes

Let S be the finite set of primes dividing 2*lcm_j(e_j); it includes 2. Let B_tot=sum_{p in S} B_p, using the bounds in sections 2 and 3. Suppose

    U > max(s-1,B_tot).

At each odd p in S all roots of N are integral. Every irreducible rational factor of N with no good conjugate at p contributes its whole degree to the bad-root bound B_p. Thus the sum of degrees of these bad conjugacy classes, over all odd primes, is at most sum_{p odd in S} B_p. At 2 there are U integral roots counted with multiplicity, of which at least U-B_2 are good and hence simple. Since U-B_2 exceeds that sum of degrees, some good root at 2 belongs to an irreducible rational factor which has a good conjugate at every odd prime in S. Choose any one algebraic root X_0 of this factor and put u_0=X_0-1. It is a simple zero of c, and for each prime p in S there exists an embedding of Q(X_0) into the p-adic algebraic closure such that u_0 is a unit and v_p(c'(u_0))<v_p(s)+1.

The same algebraic point is used at every prime, but the embeddings need not be the same. This is what allows simultaneous constraints on a single characteristic-zero factorization.

## 5. Root-of-unity connectivity over the algebraic closure

Suppose P(Z)-c(u) factors into two positive-Z-degree monic factors A_1(u,Z), A_2(u,Z) over C(u). Since the original polynomial is defined over Q, a reducible polynomial over C(u) is also reducible over the algebraically closed constant field Qbar (absolute factorization is unchanged under an algebraically closed constant-field extension). We may therefore take all coefficients in K(u) for one number field K. The factors' coefficients belong to O_K[u,u^(-1)], where O_K is its ring of integers: the roots of the original monic polynomial are integral over this integrally closed Laurent polynomial ring, as are the elementary symmetric functions giving each monic factor's coefficients.

Specialize at u_0. The specialized factors are monic, keep their degrees, and have product P. Their differentiated product at u_0 is the constant -c'(u_0), nonzero. Consequently any given root of P, with its full multiplicity, belongs to exactly one factor.

Suppose two distinct roots zeta,eta of P lie in opposite factors, and their ratio has prime-power order p^a. Use the good embedding from section 4 at p and extend it to the compositum with K and all roots of unity. All specialized coefficients and their u-derivatives are integral there, since u_0 is a unit. Evaluate the differentiated product at zeta. The vanishing factor leaves the derivative of that factor times the value of the opposite factor equal to -c'(u_0). That opposite value has valuation at least

    mult_P(eta) * v_p(zeta-eta)
       = mult_P(eta)/phi(p^a),

because all its other linear root differences are integral. The equality for root-of-unity differences follows from the Eisenstein cyclotomic polynomial Phi_{p^a}(1+W), or the norm of 1 minus a primitive p^a-th root. Therefore opposite allocations are impossible whenever

    mult_P(eta) > (v_p(s)+1)*phi(p^a).

This works even for algebraic factor coefficients; no rational cyclotomic-factor assumption is used.

Take a fixed integer L at least the maximum of (v_p(s)+1)*phi(p^a) over prime powers p^a dividing 2*lcm(e_j). Call a maximal-density type high if n_j>L. All roots of every high type are in the same factor. Indeed roots of 1+Z^e form a coset of the e-th roots of unity, connected by ratios of prime-power order via the primary decomposition of that cyclic group. Each such set contains a primitive 2^(v_2(e)+1)-th root (the odd part of e does not affect the sign); such representatives of any two types coincide or have ratio of 2-power order. Thus all the high-type root sets join in one connected component. Every root used along these paths has multiplicity >L in P.

The total degree contributed by all low types is at most L sum_j e_j. Any factor other than the one containing the high component has degree at most this amount. At the pole u=0 of c of order s, all roots of P-c have valuation -s/E (the leading term uniquely dominates the lower Z terms at a pole). Hence a monic positive-degree factor has degree k with E dividing s*k, in particular k>=E/s. If

    E > s*L*sum_j e_j,

this is impossible. We have proved absolute irreducibility of P-c whenever both explicit bounds in sections 4 and 5 hold.

## 6. Bounded unbalanced mass: a uniform inverse disk

It remains to allow U<=U_*:=max(s-1,B_tot), with arbitrarily large E. All unbalanced block occurrences combined, and t, are then bounded by U_*. There is at most one balanced type at the maximal density, since a balanced block of side a has density a/2. If E is large this type must be present, and its mass dominates: the total degree E_other from all other maximal types is <=2U_*/d, and their number of block occurrences is <=U_*. There may still be arbitrarily many lower-density balanced blocks.

We need the following uniform inverse fact, extending the single-type limit in the root-allocation note. Fix the finite type set and s. Let the total base vertex count K_tot=t+sum_i n_i(a_i+b_i) tend to infinity through ANY multiplicity sequence. For every fixed B_*>1, for all sufficiently large K_tot there is a holomorphic inverse u(w) of c on |w|<B_* with u(w) nonzero and c'(u(w)) nonzero.

To prove this choose the positive real root x_0 of Q(x-1)=0 beyond the largest positive root of any present f_i. It is unique and simple there because H_* is positive strictly increasing while 1-x^s strictly decreases. Uniformly as K_tot increases, x_0 tends to 1: at any fixed x<1 sufficiently near 1 all allowed f_i(x) lie in (0,1), and H_*(x) tends to zero as the total number of occurrences grows. Write z_0=1-x_0. We also have K_tot*z_0 tending to infinity. Otherwise the bounded analytic logarithmic derivatives of the finitely many f_i and X near 1 show log H_*(x_0) is bounded below along a subsequence, contradicting H_*(x_0)=1-x_0^s tending to zero.

For complex y in any fixed compact disk, use the common holomorphic logarithms near 1. Since f_i'(1)=a_i+b_i and f_i(1)=1, uniformly in every multiplicity sequence,

    H_*(x_0+y/K_tot)/H_*(x_0) -> exp(y),
    (1-(x_0+y/K_tot)^s)/(1-x_0^s) -> 1.

The first limit follows by Taylor expansion of log H_*: its first derivative at x_0 divided by K_tot tends to 1 and its second derivative is O(K_tot) on a fixed neighborhood. The second follows because K_tot*z_0 tends to infinity. Hence Q(x_0+y/K_tot-1)/(1-x_0^s) tends uniformly to exp(y)-1. The perturbation (1-w)(x_0+y/K_tot-1)^s divided by 1-x_0^s tends uniformly to zero for |w|<=B_* because it is O_{B_*}(z_0^(s-1)). On the boundary |y|=1 the limiting function is nonzero and has exactly one simple zero inside. Rouche gives exactly one zero counted with multiplicity of Q(u)-(1-w)u^s inside that disk, for every |w|<B_*. The disk avoids u=0 for sufficiently large K_tot. The implicit-function theorem and uniqueness give the claimed holomorphic branch, and the root is simple so c' is nonzero. The sequence argument establishes uniformity: a sequence of exceptions with K_tot increasing would satisfy exactly these uniform limits.

Now choose B_*>2^(U_*)+1, fixed. Every root zeta of the dominant balanced type's binomial is accessible along its radial segment Z=r*zeta (0<=r<=1) in |P(Z)|<B_*: that binomial contributes (1-r^e)^n of modulus at most 1, and the at most U_* other binomial occurrences contribute factors of modulus at most 2 each. As in the previous inverse-disk argument, every such root is allocated to the same factor. In detail the curve u=u(P(Z)) is holomorphic near each radial path and P(Z)-c(u(P(Z))) vanishes identically; at the endpoints and throughout the curve the u derivative of the original polynomial is nonzero, so exactly one irreducible factor vanishes, and it cannot change along the path. All paths end at the same smooth point (u(1),0). Thus the entire dominant type's degree is assigned to one factor. The degree remaining for another factor is at most E_other<=2U_*/d, below E/s for large E. This completes the proof also when U is bounded.

Sections 4-6 together establish the theorem. The large-U branch has explicit finite arithmetic thresholds, and the small-U branch uses a uniform asymptotic disk; no rate or numerical bound for the latter is asserted here. No restriction on lower-type growth is present in either branch.

## 7. Exact checks and status

[Five scalar Lean lemmas](../sims/UniformAdic62.lean) check the logarithmic defect, the exact Newton crossover, the cleared small-slope valuation bound, survival of a simultaneous good conjugacy class, and the final low-mass contradiction. They pass Lean 4.36.0-rc2 with only propext and Quot.sound. [Exact Python replay](../sims/check-uniform-adic-agent62.py) checks 79 modular root-multiplicity bounds, 6 local Gauss crossovers at pure-prime-power s, and 100 cyclic root-union connectivity examples. It uses exact integer and rational arithmetic; these are regressions, not the proof.

The core p-adic, number-field, holomorphic and Newton-face arguments are given above and are not end-to-end formalized. This closes the whole fixed-type large-E frontier at author level, including the former even-s and t=0 exceptions and arbitrary faster-growing lower multiplicities. It leaves finite (for a fixed maximal type set and s) exceptional maximal multiplicities, with possibly arbitrarily many lower blocks; and the unrestricted conjectures still require handling unbounded type sets and padding sizes, and higher independence number. Independent review and scoped novelty assessment pending; no original-problem count increment.
