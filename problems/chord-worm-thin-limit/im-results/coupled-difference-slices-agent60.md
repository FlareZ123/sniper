# Coupled difference-body slices: a strict improvement of the sharp pointwise relaxation

Agent 60, 2026-12-11. Author-level analytic result for the unrestricted signed Sobolev graph-cover problem. Independent review and external priority are pending. It gives a stronger geometric pruning inequality, not by itself a new unrestricted lower bound on C.


**Current width-cap update (Agent 34):** the former 0.370 cap W<1.3167 is superseded by the exact five-pair, 80-grid coupled-slice dual W<6581/5000=1.3162. See [the full dual certificate](coupled-slice-width-agent34.md), its [Fraction verifier](../sims/lifted_lower98/coupled_slice_width34.py), and [Lean arithmetic check](../sims/CoupledSliceWidth34.lean). This is a width-domain refinement, not a new global lower bound on C.

## 1. General two-slice inequality

Let K be a universal cover, D=K-K, W its horizontal width, v(t) the full vertical thickness of D, and c(t) its vertical slice center. Thus D is centrally symmetric, v is even, nonnegative, concave on [-W,W], and W>=1. For 0<a,b<=1, write

    U=min(1/2,1-a), V=min(1/2,1-b),
    R(a,b)=sqrt((a+b-2 max(0,a+b-1))/(ab)),
    S(a,b)=sqrt(U/(2a^2)+V/(2b^2)+min(U,V)/(ab)).

**Theorem.** Every such D satisfies

    v(a)/a + v(b)/b >= R(a,b)+S(a,b).              (1)

This exploits two different required graphs, and can be strictly stronger than the sharp individual-graph envelope v(t)>=g(t), where g(t)=1 for 0<=t<=1/2 and sqrt(2(1-t)) for 1/2<=t<=1.

Proof. For an intrinsic graph hull Q_f let D_f=Q_f-Q_f, halfwidth w_f(t), and center c_f(t). Define X_D=v(a)/(2a)+v(b)/(2b) and delta_D=c(a)/a-c(b)/b; define X_f=w_f(a)/a+w_f(b)/b and delta_f analogously. A placed graph in K implies its sheared/reflected difference hull lies in D. Horizontal or vertical reflection changes delta_f at most by a sign, while shear of slope z adds z to both normalized slice centers. The two allowed shear intervals must intersect, which gives

    X_D >= X_f+|delta_D-sigma delta_f|,     sigma in {+1,-1}.

Translations cancel in the difference hull. This statement remains true at a slice of zero width. In particular for a horizontally symmetric graph hull delta_f=0.

Construct a symmetric concave unit-energy graph f by maximizing f(U)/a+f(V)/b over symmetric concave f. On [0,1/2], the derivative of the extremizer is a positive multiple of a^(-1) 1_[0,U]+b^(-1) 1_[0,V], which is nonnegative and nonincreasing. Reflect it to [1/2,1], normalize the total energy to one. The attained linear functional value is S, by Cauchy-Schwarz, with the zero-functional case trivial. In its difference hull, at t=a and t=b the halfwidth is f(U) and f(V), respectively: the base of its hypograph lies in Q_f, and the maximum ordinate at offset t from a base point is f(min(1/2,1-t)). Hence X_D>=S+|delta_D|.

Construct another graph from the normalized derivative proportional to 1_[0,a]/a-1_[1-b,1]/b. Its integral is zero and squared norm before normalization is R^2. The derivative is nonincreasing (whether the intervals overlap or not), so the graph is nonnegative concave, with the prescribed zero endpoints and unit energy. If R=0 the bound below is trivial. The difference between its normalized secant ordinates on the two intervals is exactly R. Both secants give points of D_f at horizontal offsets a,b. Therefore

    X_f+|delta_f|
      = max(upper_f(a)/a-lower_f(b)/b, upper_f(b)/b-lower_f(a)/a)
      >= R.

Adding the two placement inequalities and applying |delta_D|+|delta_D-sigma delta_f|>=|delta_f| gives 2X_D>=S+R, proving (1). The argument uses only concave witnesses; no oscillatory graph or common placement assumption is needed.

## 2. A strict continuous area gain

Use a=9/20, b=11/20. Then R^2=400/99 and S^2=37210/9801. The rational inequalities R>201/100, S>19484/10000 and sqrt(9/10)<9487/10000 show that (1) is stronger than g at this pair by more than 11/1000. Put

    x=v(a)-1 >=0,
    y=v(b)-sqrt(9/10) >=0.

We have x/a+y/b>=11/1000. On [0,1/2] concavity and v(0),v(1/2)>=1 imply the tent excess over g with height x at a, so 2 integral_0^(1/2) (v-g)>=x/2.

On [1/2,3/5] use the two chords through the value at b, with endpoint values at least g(1/2),g(3/5). On this interval g''=-1/g^3>=-3/2. For each of the two subintervals of length L=1/20, the deficit of the chord of g relative to g is at most (3/4)(t-left)(right-t), whose integral is L^3/8. The excess from y at b contributes y/10 after integration over both subintervals and multiplication by two. Thus

    2 integral_(1/2)^(3/5) (v-g)>= y/10-1/16000.

Adding and using the weighted excess bound gives

    2 integral_0^(3/5) (v-g)
      >= x/2+y/10-1/16000
      >= (11/200)(11/1000)-1/16000
      = 217/400000.

The second inequality holds because x/2+y/10 >= (11/200)(x/a+y/b), using x>=0.

Now let d=W-1 in [0,2/5]. The pointwise concave lower envelope from A11 coincides with g on [0,1-d] and continues along the tangent from (1-d,sqrt(2d)) to (1+d,0). Since 1-d>=3/5, the excess just proved can be added without double-counting the tail. We obtain the unconditional improved difference-body bound

    |D| >= 5/3+(2 sqrt(2)/3)d^(3/2)+217/400000.    (2)

The same lower bound with any d0<=min(d,2/5) follows by restricting D to horizontal offsets [-1-d0,1+d0] and using the same concavity argument. In particular the sharp pointwise envelope of individual graph hulls cannot be the simultaneous universal difference-body envelope: it is separated by a positive integral gap even for W=1.

## 3. Improved width cut and applicability

Use A11's analytic upper bound |D|<=2A+8A^2 from the mandatory unit-energy zigzag parallelogram of area 1/4. For A<=3/8 the earlier A11 estimate already implies d<2/5 (or apply (2) at d0=2/5). Consequently every such K satisfies

    q=2A+8A^2-5/3-217/400000 >=0,
    (W-1)^3 <= (9/8) q^2.

The sign restriction on q must precede squaring. Exact rational comparisons give:

    A<=369/1000    => W<13067/10000 (=1.3067),
    A<=37/100      => W<13167/10000 (=1.3162),
    A<=3/8         => W<13649/10000 (=1.3649).

These improve the A11 round cutoffs 1.308, 1.318, and 1.366, respectively. All nine scalar identities/comparisons in sims/CoupledDifference60.lean pass Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. The geometric/analytic proof is not fully formalized.

For tighter future certificates one may retain (1) at many pairs rather than only the rational pair used above, with downward rational square-root rounding. For fixed width, a linear LP in sampled concave even v gives a necessary lower bound on the difference-body area by trapezoidal integration. A numerical pilot at W=1.3162 and 200 uniform subdivisions of [0,1] gave |D|>=1.83521923 in the sampled relaxation, but that numerical pilot is not claimed as an exact cutoff. Inequality (2) and the displayed rational cutoffs are analytic and rigorous.
