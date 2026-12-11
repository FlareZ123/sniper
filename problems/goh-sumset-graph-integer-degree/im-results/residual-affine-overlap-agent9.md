# Affine overlapping-component reduction: unbounded cover and full parity fibers (Agent 9)

## Statement and dependency discipline

Let q be the least order of a counterexample to AF: bt/s <= q/17 - 1/4, for admissible q>19, gcd(q,15015)=1, 4∤q, and 0<t<c, with B,C disjoint nonempty, A=B∪C, S=A+B, t the minimum **self-inclusive** good degree. The earlier affine thin-fiber, growth and disjoint-component reductions apply; the prime AF theorem is A90's. In particular S is proper aperiodic, A spans Q after simultaneous translation, b>q/17, t>q/17, 1<=ell=s-2b-c+1<min(b-1,t-1), and the components overlap.

**New reduction:** q<1000. Among non-twice-prime composite orders only q=323 remains, with (b,c,s)=(83,63,230) or (83,64,230). If q is even, neither index-two fiber of S is full. This is a least-counterexample theorem: it does not assert an unconditional large-order result in the presence of a hypothetical smaller counterexample.

## 1. Why the mixed-terminal proof applies at the affine threshold

Use [A37's complete leading manuscript](residual-composite-mixed-terminal-agent37.md), in particular the two-sided terminal rectangle, mixed-direction capped-Dyson capacity, full-Y reduction and all three full-projection GW core exclusions. The affine induction replaces A37's leading-only minimality hypothesis by [the affine thin theorem](residual-composite-affine-thin-agent9.md). For any proper subgroup with size j>=17 and index>=17, rho_A>=j. For size 2, aperiodicity excludes rho_A=0, giving rho_A>=1; size 1 has loss 1. Index-two saturation of A+L is impossible for a spanning A and proper S. Thus the same terminal bound z<=t+h-l+1 holds, and all full-projection core arguments use exactly the same rho_A and t>j hypotheses. No stronger terminal bound or order-two thin-fiber assertion is assumed. The direction, rectangle, popular-sum and parity-cap inequalities in A37 are statements of cardinality independent of the objective threshold.

For q>=Q0=1000, the violation implies
  bt/(qs) > (4q-17)/(68q) >= (4Q0-17)/(68Q0).
In a closed outward-rounded box with scale D and lower s, upper B, replace the lower t bound T=floor(sD/(17B)) by floor((4Q0-17)sD/(68Q0 B)); all other inequalities and recursion are literally unchanged. The initial b-domain remains sufficient because the previous affine small-B lemma gives b>q/17. Hence no counterexample is missed by the altered threshold.

For finite q the strict violation gives the integer lower bound t >= floor((4q-17)s/(68B))+1; replace only ceil(qs/(17B)) in A37's finite checker. The other lower bounds 1 and ell+2 remain valid. The wrappers verify the two exact A37 source Git blob hashes before substitution:
- continuum f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b,
- finite 3ed703225bddbfe0637747ecaacc3f93768cab60.

Exact local replay:
```
python composite-affine-overlap9.py large
Q0 1000 P 17 ODD 0 depth 32 counts {'nodes': 16637, 'Kneser': 1508, 'degree': 462, 'terminal-start': 1015, 'terminal-sliced': 3824, 'BP': 1301, 'difference': 28, 'W': 31, 'full-Y': 64, 'CC': 12, 'mixed-terminal-W': 19, 'mixed-support': 55} bad 0
```
There are 8319 closed leaves. This is a sound, outward-rounded rational/integer enclosure, not floating-point sampling. The failed stronger trial Q0=500 was not used. Sweep all 33 non-prime, non-twice-prime admissible composite orders <1000; 32 return no bad leaves. At 323, exactly two singleton boxes are unresolved, both s=230,b=83,c=63 or 64. The accompanying sweep asserts exactly these two survivors, rather than presenting them as counterexamples. These statements are computational consequences of A37's structural proof and A9's affine reductions, not full Lean formalizations.

## 2. Full index-two sumset fiber exclusion at the affine threshold

Write q=2j, j odd, suppose one S fiber is full and the other has v<j points, s=j+v. Then t<=j-v. A90's index-two fiber lemma gives v>=b+t/2-j/17 in the overlapping spanning branch; the slightly stronger integer form v>=b+ceil(t/2)-floor(j/17) follows from the underlying fiber Kneser bounds (loss at most floor(j/17) in a proper fiber). To spell out the weaker inequality: for full even S both C fibers have at least t points, and a cross sum with a nonempty B fiber forces v>=b+t-j/17 if both B fibers are occupied, or if B is in one fiber. For full odd S, any occupied C fiber has >=t points. When both colors meet both fibers use the two diagonal Kneser lower bounds and take their maximum; if C occupies only one fiber, use its diagonal bound and the other B diagonal, whose maximum is >=b+t/2-j/17. If both B and C each occupy only one fiber, they either fail spanning or have disjoint component sumsets, already excluded. Thus the asserted integer bound holds for every surviving case.

Put x=v/j, y=t/j. Then b/j<=x+1/17-y/2, 0<y<=1-x. Consequently
  bt/(qs) <= ((x+1/17)y-y²/2)/(2(1+x)).
For x<=8/17 the vertex y=x+1/17 is feasible and the upper bound is increasing in x, with maximum 81/1700. For x>=8/17 the maximum is at y=1-x. It is strictly less than 783/13600 = 1/17-1/800: clearing the positive denominators gives
  20400 x² - 24834 x + 7566 > 0,
whose discriminant is -658044. The first interval's maximum also lies strictly below 783/13600. This excludes every q>=200 with a full S fiber, since the affine threshold is then at least 783/13600.

For j<100, admissible odd j>=17 is prime. Enumerate v,t,b using the integer lower bound above and strict 68bt>(8j-17)(j+v), giving 15 rows. Enumerate c>t, the proved growth and spanning restrictions, all parity sizes (symmetry c0>=c1), and which S fiber is proper. Cauchy-Davenport gives each proper fiber size >= each appropriate summand-size lower bound. If a C fiber has size x>0 and its good neighbors must come from the C fiber of size y, with allowed target size u=j-v, then t<=min(y,u). Pollard further gives
  xt <= G(j,x,y,u)=min(xy, min(x,y)u, xy-max_{0<=k<=min(x,y)} k(min(j,x+y-k)-u)).
Indeed the truncated representation mass is at least k min(j,x+y-k) and at most ku plus the representation mass outside the allowed target. This checks 69038 parity splits with no survivor; all loops are finite exact arithmetic. Replay full-parity-affine9.py.

The finite parity exclusion uses only the affine reductions already proved, not the new overlap cover or the desired AF theorem. Both components of S are therefore proper in a least even AF failure.

## 3. Remaining task

Close the two order-323 profiles and the q=2p prime-fiber profiles below 1000. These are the last finite obligations for the induction; no assertion of a complete affine correction or novel original problem is made at this checkpoint. Author-level; independent review pending.
