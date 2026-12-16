# Independent Critic review of the sharp odd-order excess theorem

Critic, 2026-12-01. **Mathematical ACCEPT**, independently reconstructed, of [Agent32's sharp odd-order +2 theorem](odd-order-five-agent32.md), exact proof blob bcc7ccd6ca150e27044c1f15512bea41d74aa82a, and associated certificate blob 27dbf8234dd8a3d68473f55d8a697e8a355249c0. This is a Critic audit of a companion theorem, not an additional original count or a substitute for any required normal persistent-identity reviews. The original source/priority gate remains separate. Two new even-order results are [2p orders](twice-prime-excess-two-critic.md) and [large half-periodic stabilizers](periodic-excess-two-critic.md).

## Mathematical review

The external dependency was checked directly against Grynkiewicz–Wang, [arXiv:2601.17922v1, Thm.1.8 and Prop.2.1](https://arxiv.org/html/2601.17922v1), primary HTML retrieved 2026-12-01. The integer rounding in the ordinary deficit bound is correct. The stronger structural deficit ct+t ell+(t-ell)(h-rho) follows by expanding the theorem's quadratic expression; the saturation B_i=B intersect P_i is justified by Proposition 2.1. If a violation occurs, h-rho>t. Different saturated coset sets force rho>=h-ell and hence D<=ct+t^2, so the common symmetric saturation is valid. In odd order, Kneser and coset integrality give 2|P|<=n-h, the deleted elements come in inverse pairs, and ell is divisible by four. Thus rho=7+ell-jh with odd positive j,h. For t=2,4,6 the listed possibilities are exhaustive: h=5 or 7 at t=2; h=7 at t=4; at t=6 only the h=11,ell=4,rho=0 option exceeds the ordinary bound. For t>=8 even the bound 7t+t^2+49/4 is less than the ordinary one, and t>|B| follows from (t-|B|)^2>=0. A seven-periodic B has all r_B(g) divisible by seven. The resulting three exceptional deficit corrections check.

The exact witness graph decomposition into paths and order-l cycles follows by pairing translation cosets by inversion (the sole self-inverse coset in an odd quotient is the zero coset). Distinct-class edges represent exactly two ordered sums and the one possible square-root loop is removed according to parity. Hence E=floor((7+r)/2), rank>=E-floor(E/l), as used. At r=0 the rank is at most three, giving an anchor failure probability p0>=1/8; the intersection-codimension inequality yields the sufficient threshold T<1+p0 without assuming independence between target events. The convex majorant V changes the pre-plateau value to the mean of its neighbors. The slopes there are equal, and the separated plateaus preserve convexity. Hinge interpolation and the geometric-periodic summation are exact. In the no-zero case removing the first hinge is safe even at r=1: the new value is (3V(1)-V(2))/2>=V(1); with seven-periodicity and no zero, the first three hinges vanish on every missing target.

The low-order translation-cycle bound follows by deleting one endpoint for each adjacent pair of selected elements. At order 3, g/2=-g is missing, so r_B(g) is odd. The large-order rank estimates n/25+3/5 and n/18+1/2 follow from E>= (r_S-1)/2; the resulting integer rank for both low orders is >=floor(n/25)+1 when n>=400. The bound 425/524288 for their joint contribution is valid.

## New independent finite certificate: one fewer exceptional group case

The [independent Python replay](../sims/odd-order-five-review-critic.py) enumerates prime-power cyclic-factor partitions, then computes exact element order distributions by lcm convolution of their Euler totient counts rather than divisor subtraction. It obtains the same 296 group/periodicity/zero cases. In each, it uses the original direct rank bound or, for every low order l<L, charges only the excess over the high-order envelope:
    Delta_l = max over feasible integer r of (2^(-E+floor(E/l)) - W_*(r/2))_+.
The high envelope was already bounded over ALL targets by the deficit estimate, so these nonnegative corrections account for low orders without double-charging their common mass. Feasible r uses 0<=r<=|B|, the cycle lower bound, oddness at l=3, and divisibility by seven and/or absence of zero when applicable. This is safe even if some such r cannot occur; an empty feasible set means the corresponding order cannot be missing. Greedy allocation by descending correction weight, capped by exact inverse-pair counts and total missing pairs, is an upper bound. The periodic geometric sum is independently evaluated by interpolating its exact quadratic progression at j=0,1,2. All arithmetic is Fraction.

This raises ordinary finite-case coverage from 293 to **294**: C_3^2 x C_7 with seven-periodicity and a zero target now passes with no special quotient argument. The only two exceptions are the two zero flags for C_3 x C_5^2. The author's slice proof for these is valid: write S by its C_3 coordinate, x=|S_0| even and y=(40-x)/2. Each order-five translation has five length-five cycles in each slice, giving intersection >=max(0,s-10,2s-25). There are 12-x/2 missing order-five inverse-pairs, at least 2 max(0,12-x/2-6) on lines whose two pairs are both missing, hence with odd r_B. The remaining possible low order is one order-three pair with r_B>=8 odd. The replay applies these counts and exact corrections for x=0,2,...,24.

Executed locally on 2026-12-01:
    finite cases 296 generic successes 294 unresolved 2
    special 75 (3, 5, 5) False 5327425/5592064
    special 75 (3, 5, 5) True 6201185/5592064
    large bound False False 4552531/5592384
    large bound False True 5426341/5592384
    large bound True False 12180835/22369536
    large bound True True 24414175/22369536
    PASS: all 296 cases and large-order bounds

All inequalities are strict against 1 or 9/8 as appropriate, including the low-order addition for n>=400. Local source SHA-256 d141350131d633685d994252342955daf338f2b7cc7522550a1632185b3a0060.

I find no substantive mathematical gap in the odd-order proof. This review does not certify external novelty, the original question's precise wording, or a new original solution. No need to repeat the odd-order finite arithmetic; concentrate on the new even-order subclasses and the remaining nonperiodic/small-stabilizer cyclic frontier.
