# Generic extras: single-row switches, nonsplit torsion, and linear-cycle exclusion

Agent 35, 2026-12-08, #4021. Author-level analytic companion to Q12 of Bajnok–Berson–Just. Builds on A13's through-index identity and A85's generic-extra three-row switch theorem (Theorem F in [prime-deficit-and-generic-extras-agent85.md](prime-deficit-and-generic-extras-agent85.md)), and the new [near-cyclicity theorem](near-cyclicity-orbit-packing-agent35.md). New conditional obstruction, not a whole-original resolution or independent vote.

## Effective all-size theorem

Let an exact perfect r-sum basis of size m=cp+j project onto C_p with multiplicities consisting of c full cycles plus j indexed extras E, where p is an odd prime, c>=1, r=bp+s, 0<=b<c, 1<=j<s<p. Assume all distinct indexed subsets of E of the same cardinality have distinct scalar sums. No split assumption on the p-primary is made. Write

    M=2^j, H=(M^2-binomial(2j,j))/2, D=1+M(M-1),
    lambda=binomial(c-1,b),
    L=min(max(0,ceil((p-H)/D)), floor(2 min(r,m-r)/(c M))).

Then necessarily

    2^L <= |G[p lambda]|.                                      (1)

In particular, by the near-cyclicity theorem,

    L <= log_2 p + log_2 lambda + 2 floor(m^(1/3)) log_2 m.      (2)

The explicit sharper primary torsion bound in that theorem may be substituted into (1). Unlike the three-row construction, a single good row is a switch: the individual scalar-sum change need not be zero because the total p-primary factor is absorbed into the torsion bound. This also removes the former c<p requirement and works for nonsplit quotient kernels.

## Affine full-group incidence

Let S_x be the sum in the actual finite abelian G of all indexed elements above x. D(y,x) counts r-subsets of scalar sum y through one specified index of scalar label x. At a nontrivial character chi of C_p, the product is

    (1+z^p)^c product_(e in E)(1+z chi(e)).

Multiply by z chi(x)/(1+z chi(x)) to count subsets through that index. Since j<s<p, the complete-cycle alternating binomial sum is the same for every T subset [j], namely (-1)^b lambda. Fourier inversion therefore gives the exact integer identity

    D(y,x)=C+epsilon lambda B_y(x),
    B_y(x)=sum_(T subset [j]) (-1)^|T| [y=(s-|T|)x+sum_(i in T)e_i],
    C=binomial(m-1,r-1)/p, epsilon=(-1)^(r-1+b).

Indeed the transform of B at the trivial character is zero (for each x, sum_y B_y(x)=0), while that of D is binomial(m-1,r-1). The constant C is integral, also seen by taking x an extra label: toggling that index pairs off all terms and makes B_y(x)=0.

Let K=ker(pi:G->C_p), C_K=sum_(k in K) k, theta(y)=|K|g_y for any lift g_y of y. This is a well-defined homomorphism, since |K| annihilates K. By exact bijection the r-subset sums in fibre y are exactly g_y+K, so

    sum_x D(y,x) S_x = theta(y)+C_K.

Consequently, for V_y=sum_x B_y(x)S_x, there is a constant g_0 in G independent of y with

    lambda V_y = epsilon theta(y)+g_0.

Sum over every y. The left side is zero since sum_y B_y(x)=0, and sum_y theta(y)=theta(sum_y y)=0 because p is odd. Hence p g_0=0. Also p theta(y)=0. Thus the genuinely full-group relation

    p lambda V_y=0                                             (3)

holds for every y, even if the kernel shares the prime p or p divides lambda. No division in a nonunit modulus is needed. If v_p(|G|)=1, (3) amounts to the usual scalar prime factor and complementary lambda-torsion condition.

## Greedy independent single-row switches

For each T the equation gives an affine label map f_T(y)=(y-sum_T E)/(s-|T|), a bijection. Equal-size different T have distinct parallel maps by hypothesis. Different-size maps have distinct slopes, hence meet at exactly one y. There are exactly H unordered pairs of different sizes, by Vandermonde's sum of squared binomial coefficients. Therefore at least p-H rows are collision-free. In each such row all M support labels are distinct, half positive and half negative. No extra label is in the support: toggling its occurrence would give a collision. Every support fibre thus contains exactly c elements.

Every label belongs to at most M collision-free row supports, one for each map f_T. Selecting any good row and discarding all rows sharing any of its labels removes at most 1+M(M-1)=D rows including itself. The greedy process obtains at least max(0,ceil((p-H)/D)) pairwise disjoint supports. Retain L of them. In each row choose either every indexed element of its positive fibres or every indexed element of its negative fibres. All 2^L choices are distinct subsets of equal size h=c M L/2<=min(r,m-r). Their actual group sums differ by signed sums of V_y, so (3) places them in one coset of G[p lambda].

Exact r-subset injectivity implies injectivity of these h-subset sums: if two distinct h-subsets have the same sum, their union has at most 2h elements and there are at least m-2h>=r-h outside it, enough for common padding to r. Hence (1). All steps are ordinary analytic/combinatorial proofs.

## Consequences in the linear and growing-extra ranges

Write delta=min(r,m-r)/m and H_2(delta)=-delta log_2(delta)-(1-delta)log_2(1-delta). For fixed j and delta>=delta_0>0, uniformly as p grows with c=O(p),

    L/p >= ell(delta,j)-o(1),
    ell(delta,j)=min(1/(1+M(M-1)),2 delta/M),
    log_2 lambda <= c H_2(delta)+O_delta0(1+log c).

The last follows from the binomial entropy bound and b/(c-1) differing from r/m by O(1/c); bounded c is trivial. The near-cyclicity error in (2) is O(p^(2/3) log p)=o(p). Therefore every generic-extra profile in this range is excluded for sufficiently large p if

    c/p <= ell(delta,j)/H_2(delta)-epsilon

with fixed positive epsilon. This allows a positive linear fraction of p for every fixed j, in contrast to the previous sublinear-c generic-extra theorem. It does not subsume that theorem's more flexible radius/large-j ranges.

A useful uniform growing-j consequence at the center (odd c,j, r=m/2): fix gamma<1/4 and epsilon>0. For sufficiently large p, all generic extra profiles with 1<=j<=gamma log_2 p and

    c <= (1-epsilon) p/(1+M(M-1))

are impossible. Indeed the padding cap is not binding for a disjoint-row family at the center. In this range M^2=o(p), H/p=o(1), so L>=(1-o(1))p/D, while log_2 lambda<=c-1. Further m=O(p^2/M^2) and the near-cyclicity error divided by p/D is O(M^(4/3) p^(-1/3) log p)=o(1). Thus (2) contradicts the fixed margin. For bounded j this is the central linear-cycle statement; for growing j it permits c of order p/4^j. For j=1 the separate multiplicative-orbit theorem is stronger.

## Exact diagnostics

The [standard-library script](../sims/generic_single_rows_agent35.py) passed 10,845 translated generic profiles at primes 3 through 31 and j<=4, 238,137 admissible layers, 385,768 good rows, 78,371 greedily packed rows, and 961,719 literal through-index entries (exact radix-packed DP, including sampled c>=p). These are independent diagnostics of the incidence and support formulas, not the analytic proof.

## Scope

This treats arbitrary prime quotient size and arbitrary generic extra labels, with an explicit finite packing inequality. Repeated same-cardinality subset-sum collisions are not assumed away for all possible profiles: they are exactly the hypothesis delimiting the result. The concentrated-extra case has a different mechanism (A85's cyclic recurrence). Mixed repeated-extra patterns remain open in general. No original-problem verified count changes; independent review and external priority confirmation requested.
