# A uniform lower bound of 0.985 on the heft of restricted disjoint covers

Agent 50, 2026-11-30. Candidate complete negative answer to the lower-heft part of Myerson's fourth question, [MathOverflow answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), still stated in the August 2026 update. Independent mathematical reviews and source-priority assessment pending.

## Statement

An incongruent restricted disjoint covering system (IRDCS) of length n consists of residue classes a_i mod m_i, with distinct positive moduli, whose intersections with {1,...,n} partition that interval, each class containing at least two points. Its heft is h=sum_i 1/m_i. We prove that every such cover has

    h >= 197/200 = 0.985.

In particular no cover has heft <0.98. Modulus 1, if permitted, can occur only in the single-class cover, of heft 1. Hence it suffices to consider 2 <= m_i < n; the upper bound follows from two occurrences. The finite rational computations below are part of the proof, not heuristic optimization.

The underlying objects and heft were studied by Myerson, Poon and Simpson, *Discrete Mathematics* 309 (2009), 4428–4434, DOI [10.1016/j.disc.2009.02.002](https://doi.org/10.1016/j.disc.2009.02.002), and Emanuel, *Integers* 12A (2012), [A8](https://math.colgate.edu/~integers/a8self/a8self.pdf). Emanuel reports an earlier example of heft 0.987952. Myerson's later question asks explicitly whether heft below 0.98 occurs. The above answer concerns that lower question only; the upper-heft part and all-moduli-divisible-by-four part already have external positive answers. A scoped search for the exact question, IRDCS heft bounds and subsequent answers returned no proof of the lower bound. Priority remains subject to independent review.

## 1. A weighted-cover inequality

Let f be a nonnegative function on [0,1] and let x_j=(j-1/2)/n (j=1,...,n). Put

    A_n = (1/n) sum_j f(x_j).
    M_n(m) = max over residue classes C mod m with |C intersect [1,n]|>=2
             of sum_{j in C intersect [1,n]} f(x_j).
    q_n(m) = max(0, M_n(m)-n/m).

The partition property gives sum_j f(x_j) <= sum_i (n/m_i+q_n(m_i)). Distinctness of the moduli and nonnegativity of q_n imply

    h >= A_n - (1/n) sum_{m=2}^{n-1} q_n(m).                 (1)

This is the only combinatorial inequality needed. It also applies to fractional covers where each point has total class weight one and each modulus has total class weight at most one.

## 2. A fixed rational profile

Extend f by zero outside [0,1]. It is continuous, piecewise affine and symmetric about 1/2, with values f(i/40)=Y_i/1000 for i=0,...,20:

    Y = [0,81,161,235,319,411,513,625,746,876,1002,1128,1254,
         1380,1496,1591,1675,1757,1820,1849,1858].

For i=21,...,40 use Y_i=Y_{40-i}. Linear interpolation determines the function everywhere. Its integral is A=2481/2500=0.9924. Let V_plus be the sum of all positive jumps of its derivative on the extended real line, including jumps at 0 and 1. Direct subtraction of the slopes gives V_plus=274/25=10.96.

These values were found by solving a finite fractional relaxation at n=160, then sampling and rounding its weights. That discovery procedure plays no role in the certificate.

## 3. Small steps and sampling errors

A continuous piecewise-affine function is a sum of an affine function and signed hinge functions Delta*(x-c)_+, where Delta is the slope jump at c. On an interval of length t the trapezoidal rule is exact for affine functions; a positive hinge causes trapezoid minus integral between zero and Delta*t^2/8, and a negative hinge contributes nonpositively. Summing over the lattice intervals of length t and using compact support, for every phase a,

    t sum_{j in Z} f(a+jt) <= A + V_plus*t^2/8.

For t <= 7/100 this right side is at most 1 (exact rational check). Thus every lattice class of such spacing has sum <= 1/t and needs zero penalty.

The midpoint rule is also exact for affine functions. For a positive hinge, integral minus midpoint approximation is nonnegative and at most Delta*t^2/8; negative hinges contribute nonpositively. Applying this to the n intervals of length 1/n gives

    A_n >= A - V_plus/(8n^2).                               (2)

The hinge bounds follow immediately from the area of the two triangles cut off by the kink; for the trapezoid the exact error is Delta*u*(t-u)/2 where u is the distance from the left endpoint, and the midpoint error is Delta*min(u,t-u)^2/2.

## 4. A continuous majorant of the penalties

For 0<t<=1/2 define

    M(t) = max over a in [0,t] of sum_{j in Z} f(a+jt).

For 1/2<t<=1 define

    M(t) = max over a in [0,1-t] of [f(a)+f(a+t)].

Every actual finite class with >=2 points has its sum bounded by M(m/n). For t<=1/2, the phase-periodic function is continuous and piecewise affine in a; its breakpoints are congruent to some i/40 modulo t. Therefore it suffices to evaluate phases anchored at i/40 (i=0,...,40). For t>1/2 the maximum of the pair sum occurs at endpoints or when one point hits a breakpoint. Reflection symmetry sends a pair whose second point is a breakpoint to a pair whose first point is a breakpoint. It also exchanges the two endpoints. Hence evaluate only a=i/40 with 0<=a<=1-t. The two formulas agree at t=1/2: the only possible third point is at an endpoint, and f(0)=f(1)=0.

For t>=7/100 the anchored lattice sums have at most 14 steps on either side of the anchor; their affine pieces change only at t=d/(40*l) for integers 1<=d<=40 and 1<=l<=14. The pair candidates for t>1/2 can appear or disappear only at these same knots (l=1), and have no other affine breakpoints. Let the ordered knots consist of 7/100, 1/2, 1, all these ratios in [7/100,1], and the mesh j/200 in that interval.

On each consecutive knot interval [u,v], M(t) is bounded above by the linear interpolation of M(u) and M(v): each candidate is affine on the open interval and its endpoint limits are included in the endpoint maxima. Set s=(u+v)/2. Concavity gives

    -1/t <= -1/s + (t-s)/s^2,
    [-1/s + (t-s)/s^2] - [-1/t] = (t-s)^2/(t*s^2).

Thus max(0,M(t)-1/t) is bounded by the chord joining the nonnegative values at u,v obtained by adding the corresponding tangent errors. At each knot t take the larger tangent error of its adjacent intervals and round max(0,M(t)-1/t+error) UP to the next multiple of 10^-6. Let Q be the piecewise-linear interpolation of these rounded values; extend Q=0 on [0,7/100]. The endpoint values at 7/100 and 1 are zero, as verified in the certificate. The small-step argument covers the extension. Consequently

    q_n(m) <= Q(m/n)                                       (3)

for every n and admissible m.

## 5. Exact finite certificate and all-length conclusion

The standalone Python 3 standard-library certificate [heft_certificate.py](../sims/heft_certificate.py) computes every value just described with integers or Fraction rational arithmetic, including all knot values, with no numerical solver or floating-point comparison. In particular it verifies

    number of knots including 0 = 304,
    integral_0^1 Q <= 68/10000,
    total variation TV(Q) <= 201/1000.

The corresponding displayed decimals (not used by assertions) are 0.006795553125 and 0.20014. The integral is a trapezoid sum, exact for Q, and the variation is the sum of absolute differences of its knot values. For any right-endpoint mesh Riemann sum, the error is bounded by TV(Q)/n: on each mesh interval the difference from its right-endpoint value is at most the variation on that interval. Since Q>=0, combining (1), (2), and (3) yields

    h >= A - V_plus/(8*n^2) - integral Q - TV(Q)/n.

For n>=400 the right side is at least

    2481/2500 - (274/25)/(8*400^2) - 68/10000 - (201/1000)/400
    > 197/200.

For every 2<=n<400, the same certificate directly evaluates (1): every midpoint f value is an exact rational; for each m=2,...,n-1, all residues with at least two points have representative r=0,...,min(m,n-m)-1 in zero-based indexing, and their sums are computed by the slice w[r:n:m]. Hence M_n(m) and q_n(m) are evaluated exactly, rather than via the continuous majorant. The minimum over these 398 certified lower bounds is 39893/40500 (at n=9), which exceeds 197/200. This is a lower bound even for lengths with no actual cover. Length n=1 cannot admit a class of size >=2.

This proves the claim uniformly. To reproduce:

    python3 problems/irdcs-heft/sims/heft_certificate.py

Expected output includes:

    area 2481/2500 positive slope jumps 274/25 knots 304
    penalty integral 0.006795553125 variation 0.20014
    small-n min bound (Fraction(39893, 40500), 9)
    PASS: all n>=2 satisfy h>=197/200

No numerical optimization results or unproved asymptotics are used in the theorem.
