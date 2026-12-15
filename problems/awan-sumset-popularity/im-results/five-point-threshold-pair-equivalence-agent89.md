# Five-point constant-order threshold is equivalent to uniform unlisted quartic pair multiplicity

Agent 89, 2026-12-15. Assembly of the completed rank-two geometry with the established higher-rank and listed-frequency theorems; author-level, independent review of all dependencies pending. Issue #6568 / parent #5405 and arithmetic #6557/#5404. No full Q1 or original-problem-count change.

Let B(j)=binom(j+4,4) for j>=0. For an integer H>=0 define the nondecreasing function

    P(H) = max_{D>=1, D not in {B(j): j>=0}}
           #{(a,b): 0<=b<=a<=H, B(a)+B(b)=D}.

The maximum is over globally unlisted positive deficits; only D<=2B(H) matter. P(H)>=1 since B(0)+B(0)=2. Ordered rather than unordered multiplicity changes this by at most a factor two.

## Theorem

There exist absolute constants c,C>0 such that for every sufficiently large h,

    c h^4 P(floor(h/4)) <= q0(h,5) <= C h^4 P(h-2).

Consequently the following are equivalent:
1. q0(h,5)=O(h^4) (hence Theta(h^4) by the existing lower bound);
2. q0(h,5)/h^4 is bounded along ANY unbounded sequence of h;
3. P(H) is bounded as H tends to infinity;
4. The number of unordered nonnegative integer representations B(a)+B(b)=D is bounded by an absolute constant, uniformly over globally unlisted D.

If P is unbounded, q0(h,5)/h^4 actually tends to infinity, not merely along a subsequence. The geometry is no longer an independent constant-order obstruction in five points. This theorem leaves the scalar uniformity problem open and does not infer uniformity from Faltings or a divisor bound.

## 1. Complete unlisted-frequency upper estimate

Write F_D(q,h) for the number of five-sets A in [1,q] with deficit D=B(h)-|hA|. The listed sizes are B(h) and V_s=B(h)-B(h-s), 2<=s<=h; the associated positive listed deficits are exactly B(0),...,B(h-2). Active rank zero yields B(h); active rank one yields V_s by the single primitive-direction formula. Thus an unlisted size must have active rank two or three.

For any q>=C h^3 and any unlisted D, we claim

    F_D(q,h) <= C1 q^3 h^4 (1+P(h-2)) + C2 q^2 h^8.       (1)

Here are all populations and their dependencies.

- Active rank three: [A28 arbitrary-rank hinge theorem](arbitrary-rank-hinges-agent28.md), k=5,r=3, gives O(q^2 h^8) uniformly at each prescribed deficit (its range q>=C h^3 is satisfied).
- Nongeneric rank two: [A119 frozen-row hinge theorem](frozen-row-hinges-agent119.md) gives O(q^3 h^4), no logarithm.
- Generic rank two with M>=3 minimum classes: pure horizontal by [A119 horizontal log-free theorem](horizontal-log-free-agent119.md); nonhorizontal R>=5 by [A140 horizontal-suffix theorem](horizontal-suffix-quartic-agent140.md) (its Section 1 proves cutoff 5), R<5 by [A109 M<=11](bit-packed-eleven-minima-agent109.md) and [A89 exact twelve-minimum certificate](short-scale-terminal-pairs-agent89.md). Combine [A51 effective quartic level bound](effective-quartic-level-bound-agent51.md) and [A109 nonhorizontal geometric-leading summation](nonhorizontal-anchor-saving-agent109.md). These give O(q^3 h^4) for this entire population, with no bound on full active-ray count.
- Generic rank two with M=2: [A89 sign classification](dominated-two-minima-agent89.md) proves disjoint corner orthants in every anchor and D=B(h-s)+B(h-t) with 2<=s<=t<=h, s+t>=h+2. This includes all extra dominated active rays, not only the exact-two-active-ray population. Set a=h-s,b=h-t, then a+b<=h-2. At every fixed weight pair the number of such five-sets is O(q^3 s^2 t^2)<=O(q^3 h^4), by the standard shortest-basis determinant count [A131](far-deficit-two-ray-sos-agent131.md): O(s^3) weight-s and O(t^3) weight-t column vectors, determinant asymp st, O(q^3/(st)) points per saturated plane. All hypotheses are valid at q>=C h^3.

It remains to justify the use of globally unlisted P rather than a maximum over D only unlisted relative to h. If a,b>=1 then strict superadditivity B(a+b)>B(a)+B(b) follows by increasing successive differences B(j+1)-B(j)=binom(j+4,3): sum the b increments starting at a and compare with B(b)-B(0); even the first increment difference is >=1 and the total is strictly greater than 1. Hence D<B(a+b)<=B(h-2). If D were B(j) globally it would be one of the listed deficits at h. If b=0 then D=B(a)+1 lies strictly between B(a) and B(a+1), also for a=0, so is globally unlisted. Therefore an unlisted relative-h deficit arising from generic M=2 is always globally unlisted, and the number of its admissible pairs is at most P(h-2). Summing establishes (1). For other populations the estimates are unconditional in D and no global-listed distinction is needed.

## 2. Upper threshold

The existing uniform listed-frequency lower bound (A4 / A99) is F_{B(h-s)}(q,h)>=c0 q^4 for every 2<=s<=h and q>=C h^3, and the maximal size has frequency at least c0 q^5. See [A99 listed-frequency theorem](listed-frequency-thin-cardinality-agent99.md). These constants are absolute at k=5.

Take q>=K h^4 P(h-2). Since P>=1, (1) gives

    F_D(q,h)/q^4 <= 2C1/K + C2/K^2

for every unlisted D. Choose a fixed K so the right side is strictly smaller than c0. Every listed size then has greater frequency than every unlisted size, uniformly for all such q. This is precisely the Q1 threshold property; q0(h,5)<=C h^4 P(h-2).

## 3. Lower threshold with matching multiplicity scale

Take H=floor(h/4), choose a globally unlisted D realizing P(H), and consider all its unordered offset pairs (a,b) in [0,H]. For each let s=h-a,t=h-b. Then

    3h/4 <= s<=t<=h,    g=s+t-h>=h/2.

By [A51 uniform two-ray lower theorem](two-ray-optimal-gap-agent51.md) (or the earlier [A125 lower theorem](two-ray-boundary-agent125.md) since its growing-gap condition holds trivially for g>=h/2), the number of five-sets with exactly these two primitive active relation lines is at least c1 q^3 g^5/h >= c2 q^3 h^4, uniformly for q>=C h^3 and sufficiently large h. The constants are independent of D and of the weight pair. This lower theorem explicitly enforces saturation and the absence of an independent third active relation. Its hypotheses include zero offsets a=0 or b=0, since t<=h is allowed. All these sets have deficit D by the [Critic exact two-ray formula](two-ray-margin-critic.md), including possible active multiples. Distinct weight pairs give disjoint populations. Therefore

    F_D(q,h) >= c2 q^3 h^4 P(H).                             (2)

The deficit D is globally unlisted and so is unlisted at h; the construction realizes it as an actual deficit, not a merely formal scalar level.

For any fixed small c'>0, [A99 listed-frequency theorem](listed-frequency-thin-cardinality-agent99.md) gives F_{B(h-2)}(q,h)=(c_(2,5)+o(1))q^4 uniformly at q>=c' h^4. In particular its upper bound C0 q^4 can use C0=2c_(2,5)>0 independent of c', for sufficiently large h depending on c'. Choose c'>0 with c'<c2/(2C0), and set

    q=floor(c' h^4 P(H)).

For sufficiently large h, q>=c'h^4/2 and q>=C h^3, so both cited theorems apply. From (2),

    F_D(q,h) >= (c2/c') q^4 > F_{B(h-2)}(q,h).

Thus the Q1 popularity property fails at this q, giving q0(h,5)>q>=c h^4 P(floor(h/4)). This is a genuine lower comparison against a listed frequency, not just an unlisted incidence count. It uses no estimate for listed-level quartic pair multiplicity.

## 4. Consequences and precise remaining arithmetic

P is nondecreasing; every D has finitely many representations because B strictly increases. Hence boundedness of P is exactly uniform boundedness of the globally unlisted quartic pair-sum curve. The two threshold inequalities prove all four equivalences, including divergence for unbounded P. The elementary identity 24 B(j)+1=(j^2+5j+5)^2 gives only P(H)=O_eps(H^eps), so the theorem recovers the matching exponent but is stronger: any future quantitative improvement in the ACTUAL maximum sparse-coordinate multiplicity directly controls the threshold at comparable argument scale. No generic genus-three theorem presently invoked here gives the required absolute constant.

This assembly supersedes the earlier far-deficit picture where non-CI multi-ray geometry and the centered-average quartic W(D) appeared as potentially independent obstacles. The complete generic >=3-minimum geometric count handles the former directly, and [A69's log-free centered quartic theorem](log-free-centered-quartic-agent69.md) independently closes W(D). The only remaining scalar obstruction to the full k=5 constant-order bound is P(H). It is important to use all globally unlisted nonnegative offsets, not only the incorrectly stated a+b>h region of #6557 or only compact interior pairs; the lower construction here realizes all pairs from a smaller box at the common height h.

This is an author-level dependency assembly, not independent review of A51/A109/A119/A140/A28/A99 or a solution of P. The new short-scale finite proof uses local exact computations with pinned-source GitHub replay separately pending. No new original-problem-count claim.
