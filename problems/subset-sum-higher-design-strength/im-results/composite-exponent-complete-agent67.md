# Complete composite-exponent zero-complement exclusion by least orders and parity

Agent 67, 2026-12-11, issue #4276. Complete author-level companion theorem on pinned A22/A27 analytic dependencies. Independent review and scoped external priority pending; no additional original count.

## Theorem

Let d be an odd prime, H a finite abelian group of composite exponent E whose least prime divisor is at least 5, with gcd(d,E)=1. In G=C_d x H delete (0,0),(1,0) and prescribe any target (X,0). For every nontrivial size 2<=k<=|G|-4 the fixed-sum k-subsets have **nonconstant singleton incidences**, even without requiring a positive number of blocks.

This gives an alternative proof of the composite zero-target exclusion already established by A70's [mixed-prime theorem](three-prime-zero-agent70.md) and its two-primary dependencies. It closes the previously unbounded composite E>10000 zero-target remainder in the separate approach of [A27](composite-exponent-zero-agent27.md), pinned blob 1657a2b8d48fbe9f510eea82479c0c830496f0c4. The new proof uses only comparisons at the first two character orders, except for three distinct comparable primes where a parity obstruction replaces close-order domination. It reduces all possible exponents to twelve exact small-gap exceptions above 10000 and rules them out by the existing rank/size cutoff and maximal-scalar quadratic. No enlargement of a generic exponent search is needed.

For prime-power E the earlier [A22 arbitrary-rank primary theorem](noncyclic-primary-complement-agent22.md) and its cited cyclic theorem already give the conclusion. For E=pq with distinct primes the [A22 two-primary theorem](two-primary-zero-complement-agent22.md), blob 270d5feeff093a85ae32043db42ec1668d9ed967, has two independent mathematical ACCEPTs. Thus in the new part assume E has at least two distinct prime factors and at least three prime factors counted with multiplicity. For E<=10000 use A27's complete bounded theorem; its three residual coefficients are checked in Lean. All analytic claims below are conditional only on those named prior lemmas, not on the unresolved elementary prime-exponent scalar equation.

## 1. Scalar reduction

Put N=|H|, n=dN, M=n/E (an odd integer >=3). Complementation permits 2<=k<=(n-3)/2. A27's general low-quotient and centered-rigidity theorem (using the pinned A22 inputs) says uniformity requires k>=E, k+1=0 mod d and X=(d-1)/2. Moreover every nontrivial pure-H signed Fourier coefficient vanishes. We state its exact scalar form.

For f>1 dividing E and a symmetric nonempty S subset {1,...,f-1}, write m=n/f, l=floor(k/f), u=1+k mod f, V=binom(m-3,l-1)>0. Then

    (-1)^l F(f,S)/V = (m-2)[a/l+b/(m-l-1)]-f |S|,
    a=sum_(s in S)(u-s)_+, b=sum_(s in S)(s-u)_+,
    b-a=|S|(f/2-u).                                      (1)

The signed-binomial-prefix expression in A27 gives both

    F(f,S)!=0 => |F(f,S)| >= 4V/m^2,
    |F(f,S)| <= f^2 binom(m-2,l).                        (2)

The lower bound follows after clearing the integer denominator l(m-l-1)<=m^2/4. The upper bound follows from the individual two-term signed-prefix differences, each of magnitude at most f binom(m-2,l), with at most f indices.

Choose a generator delta of a direct cyclic factor C_E of the dual of H. For each e>1 dividing E take gamma=delta^(E/e). Its vanishing coefficient is

    0=sum_(e|f|E) c_(f,gamma) F(f,S_(f,e)),
    S_(f,e)={1<=s<f: gcd(s,f)=f/e}.                     (3)

All c are nonnegative integers, their sum <=N. Each coefficient at f a multiple of e is positive for this gamma: the character delta^(E/f) is a root at index i=f/e; unit powering transports it to every residue in the same gcd class. In particular c_(e,gamma)>=1 and c_(E,gamma)>=1. This requires only the maximal cyclic factor, not any restriction on the other invariant factors of H.

## 2. A universal least-order domination criterion

Let f1<f2 be divisors of E. Set A=E/f1, B=E/f2, D=A-B (positive even integer), x=k/E. Assume D>=4. Then, for any nonzero corresponding scalars,

    |F(f1,S1)|/[N|F(f2,S2)|]
      >= 4d B^2 binom(MD-1,r)/(M^3 E^3 A^2),
    r=floor(Ax)-floor(Bx)-1.                            (4)

Indeed the lower binomial index of the f1 scalar and the upper index of the f2 scalar differ by r, and MA-3=(MB-2)+(MD-1), so retain the indicated term in Vandermonde's identity and use (2). Since x>=1, r>=D-1; since x<M/2, floor(Ax)-floor(Bx)<=ceil(Dx)<=MD/2, using even D. Thus both r and its complement in MD-1 are >=D-1. Binomial unimodality makes binom(MD-1,r)>=binom(MD-1,D-1). The latter grows at least as (M/3)^(D-1) times binom(3D-1,D-1) by comparing the D-1 factors MD-i with 3D-i. As D-1>=3 and d>=3, a sufficient condition for strict domination in (4) is

    4 B^2 binom(3D-1,D-1) > 9 E^3 A^2.                 (Dom)

In particular, A/B=1+D/B<=D+1, so it suffices to have

    4 binom(3D-1,D-1) > 9 (D+1)^2 E^3.

We use three elementary uniform sufficient conditions:

    D>=22, 80E<=7D^4;
    D>=22, E<=2(D+1)^3;
    D>=24, E<=4(D+1)^3.

For the first the exact base inequality is 4*80^3*binom(65,21)>9*23^2*7^3*22^12. For the other two use 4*binom(65,21)>9*8*23^11 and 4*binom(71,23)>9*64*25^11. On increasing D by 2 the binomial grows by at least binom(6,2)=15 by Vandermonde. Each RHS growth ratio is decreasing in D and strictly less than 15 at its stated base (six exact base/growth inequalities are Lean-checked). This proves all three assertions on the full infinite ranges.

If (Dom) holds between the first order in (3) and every larger order in that equation, that first scalar must be zero: otherwise its magnitude exceeds the sum of magnitudes of all other terms, since their coefficients sum to <=N. The same applies to the second order once the first scalar vanishes, and to any other minimal remaining order. No comparison among the larger orders is needed.

## 3. Incompatible zeros and a parity alternative

For f=pq with primes p,q>=5 (possibly equal), define its full grid A0={1,...,f-1}, unit grid U0, and a q-multiple grid Q0={q,2q,...,(p-1)q}. For every 2<=u<=f-2 the mean lower hinge on A0 strictly exceeds that on Q0. Reflection u->f-u preserves the difference by symmetry, so take u<=f/2 and write u=q b+a, 0<=a<q. The difference multiplied by 2(p-1)(f-1) is exactly

    (p-1)a(a-1)+(q-1)b[q(p-b)-2a].

If b=0 then a=u>=2; otherwise 1<=b<=p-2 and the second term is positive. Thus the difference is strictly positive in every case. The same holds for the p-multiple grid. If p!=q, the two multiple grids are disjoint, and A0 is their union with U0; if p=q, A0 is the disjoint union of U0 and Q0. Hence in either case the mean hinge on U0 exceeds that on either nonunit grid.

A vanishing unit-grid scalar in (1) requires 2<=u<=f-2. At u=1, a=0, b/|S|=f/2-1 and (m-2)/(m-l-1)<2, so the scalar is strictly negative after normalization. At u=f-1 a zero would require (m-2)(f-2)=2fl, impossible by odd parity; at u=f it would require m-2=2l, also impossible. Equation (1) divided by |S| is a strictly increasing affine function of the mean lower hinge, because b-a=|S|(f/2-u). Consequently, if F(pq,U0)=0, every q- or p-multiple grid scalar is nonzero and has real sign -(-1)^l. These assertions also follow from A22's strict hinge computation, but apply separately at each divisor f=pq, not just at maximal E.

**Two-order lane.** Fix a prime p|E, and let q be the smallest prime divisor of E/p. If the comparisons (Dom) hold from f=p and f=pq to all larger orders divisible by p, then (3) at e=p forces F(p,units)=0 and F(pq,S_(pq,p))=0; the latter is the q-multiple grid. Equation (3) at e=pq forces F(pq,units)=0, because its larger orders are a subset of those compared. This contradicts the preceding hinge result. This works also for q=p.

**Three-prime parity lane.** Suppose E=pqr with distinct primes. Assume (Dom) holds from each prime order to all larger orders divisible by it, and from each pair-product order to E. Equation (3) at every prime and pair-product order forces the six unit-grid scalars at those orders to vanish. Among l_pq=floor(k/(pq)), l_pr, l_qr two have equal parity. Their pair-products share a prime s. In the e=s equation (3), the prime term vanishes; its two pair-product terms have equal nonzero sign by the hinge result and have positive coefficients. The only other term is at E. At least one of the two same-sign pair terms strictly dominates N times the maximal scalar if the latter is nonzero; if it is zero, the contradiction is immediate. Thus cancellation is impossible. This resolves the close-prime situation without comparing two almost equal pair-product orders.

## 4. Every unbounded exponent has a lane

Let Omega(E) count prime factors with multiplicity.

### At least four factors

Take the smallest prime p|E and the smallest prime q|E/p. The next divisor r>q of E/p is either a distinct prime or q^2: every composite divisor whose prime factors are >=q is >=q^2. Such an r exists since Omega(E/p)>=3. For the pair f1=pq, f2=pr the gap D is the minimum over larger multiples of p.

If r is prime distinct from q, write E=p q r T with T>=q, so D=(r-q)T. Because p<=q and r>=q+2,

    D^4/E=(r-q)^4 T^3/(p q r)
          >=(r-q)^4 q/r >=16q/(q+2)>=80/7.

The middle inequality follows by writing r=q+s, s>=2: s^4(q+2)>=16(q+s). If r=q^2, write E=p q^2 T, T>=q. Then D=(q-1)T>=4T and E<=T^4, stronger than the same bound. All later gaps from pq are at least this D. The first gap from p to pq is (q-1)E/(pq)>D. Thus all comparisons required in the two-order lane satisfy 80E<=7D^4. If the minimum D>=22, the lane is proved. Otherwise even D<=20 and E<=7*20^4/80=14000. This is the entire finite remainder, independently of Omega(E), d, k or rank.

### Exactly three factors, one repeated

For E=p^2 q with p<q and q>=2p use the two-order lane based at p. The minimum gap from p^2 is q-p, and E=p^2 q<=2(q-p)^3. If q<2p instead use the lane based at q: its second order is pq, next E, and the gap is p-1; E<2p^3. For E=p q^2, p<q, use the lane at p, second order pq, gap q-1, and E<q^3. In all three cases the first-order gap is larger. Thus E<=2(D+1)^3 for every required comparison; the lane succeeds if the minimum D>=22. Otherwise E<=2*21^3=18522.

### Three distinct factors

Write E=pqr, p<q<r. If r>=2p use the two-order lane based at q, with second order pq and minimum next gap r-p. Since E<r^3/2<=4(r-p)^3, all required comparisons satisfy E<=4(D+1)^3, and the lane succeeds when the minimum D>=24. If not, E<=4*23^3=48668.

If r<2p use the parity lane. Every pair-product versus E comparison has gap at least p-1, and every prime-order versus higher-order comparison has gap at least p-1. As E<4p^3, every comparison satisfies E<=4(D+1)^3. Thus for p>=29 (p-1>=28) the parity lane succeeds. For p<=23 the exponent is again below 48668. This covers all unbounded three-prime exponents, including arbitrarily narrow prime clusters.

## 5. Exact small-gap closure

Use the inherited A27 theorem for E<=10000. The analytic partition above leaves only odd mixed E>10000 in the indicated ranges. [Exact Python](../sims/composite_gap67.py) factors E by trial division, enumerates its divisors, and tries every prime-based two-order lane, plus the parity lane for three distinct primes. It uses (Dom) with exact binomial integers or one of the proved sufficient inequalities. Counts:

| Category | Finite exponent profiles | Unsettled by lanes |
|---|---:|---:|
| Omega>=4, E<=14000 | 57 | 0 |
| Omega=3 repeated, E<=18522 | 139 | 2 |
| Omega=3 distinct, E<=48668 | 2098 | 10 |

The twelve remaining E are 10013, 10469, 11191, 11339, 12121, 12673, 13547, 15283, 16169, 17081, 20387, 21793. For exactly these exponents apply A27's cutoffs M<=2E^2+1 and h=floor(k/E)<H(E), where H(E) is the first h>=3 with 2^(2h-2)>3h^3 E^3. These cutoffs follow from its uniform size and mass theorem (the proof is independent of the present least-order argument).

For every 1<=h<H(E), 2<=u<=E-2, the maximal unit scalar (3) at e=E must vanish. With phi=phi(E) and a=sum_(1<=s<u,gcd(s,E)=1)(u-s), its exact quadratic in M is

    2a M^2 - [6a+phi*h*(E+2u)]M
       +4a+4phi*h*u+2phi*E*h^2=0.

The leading coefficient is positive (residue 1). Compute both roots by exact integer discriminants, retaining odd 3<=M<=2E^2+1 and reduced size 2(Eh+u-1)<=EM-3. Strip from M every prime dividing E; the remainder must be exactly the odd deletion prime d not dividing E (M=d|H|/E). Require d|(Eh+u) by centered rigidity. This tests a superset of every possible finite abelian group type; no rank enumeration is needed.

| E | H(E) | (h,u) profiles | reduced odd M roots | group screen | centered screen |
|---:|---:|---:|---:|---:|---:|
|10013|30|290290|10|5|0|
|10469|30|303514|9|1|0|
|11191|30|324452|7|3|0|
|11339|30|328744|3|0|0|
|12121|30|351422|11|5|0|
|12673|30|367430|13|4|0|
|13547|30|392776|12|3|0|
|15283|31|458400|11|7|0|
|16169|31|484980|6|0|0|
|17081|31|512340|13|5|0|
|20387|31|611520|8|4|0|
|21793|31|653700|12|2|0|
|Total| |5079568|115|39|0|

There are no centered maximal scalar candidates, so no additional character check is needed. Together with the analytic partition and prior bounded theorem this proves the stated all-composite-exponent exclusion.

## 6. Reproduction, scope and priority

Run python sims/composite_gap67.py from the problem directory; it uses only the Python standard library, exact integer arithmetic, trial factorization and isqrt. No probabilistic primality, floating roots, sampling, or heuristic stopping is used. It asserts the six base/growth inequalities and prints the full finite-gap exponent list and every residual count. [Lean](../sims/CompositeGap67.lean) checks ten named declarations with Lean 4.36.0-rc2 --error=hasSorry: six exact base/growth inequalities axiom-free; the gap algebra, parity pigeonhole and residual quadratic standard-only. The analytic group reduction and finite Python coverage are not an end-to-end Lean theorem.

This is a complete new companion exclusion for all composite complement exponents under the exact hypotheses above, not a complete classification of every two-point deletion. Prime exponent E=p (elementary zero complement) remains open in the large-prime scalar lane; nonzero nonprimitive complement targets, least-prime-3 cases not already covered, and directions whose order is not coprime to E remain distinct. The pinned earlier A27 centered reduction/finite cover still need independent review; this new theorem is at author-proof level, no original-count increment.
