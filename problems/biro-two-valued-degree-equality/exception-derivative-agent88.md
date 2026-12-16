# A single derivative polynomial per exceptional prime

Author-level exact analytic reduction and exhaustive finite computation, 7 December 2026. Independent review requested.

The [Abel equation](exception-abel-agent88.md) gives a normalized polynomial w(Y) of exact degree e+1 with

16 w w'+35w+18(Y-1)=0 mod Y^l, w(0)=-1/m,

where m=e+k, l=min(m,s), s=(6e+3-3k)/2. For k>=3, l>=e+2. The unique formal solution through index l agrees with w; work with that formal solution in the derivative calculations below (only derivatives through index l<p are needed, so no characteristic-p obstruction to their construction).

Put z=(Y-1)/w and P(z)=16+35z+18z^2. Then z(0)=m and the differential rules are

w'=-(35+18z)/16,  z'=P(z)/(16w).

For n>=2 define polynomial T_n by T_2=1 and

T_(n+1)=P T_n'+[35n+18(n+1)z]T_n.

The chain rule proves inductively

w^(n)=(-18/16^n) w^(1-n) P(z) T_n(z).

At Y=0 this evaluates the nth Taylor derivative. The identities can be derived directly modulo the required precision from the truncated differential equation, since differentiating n-1 times loses only n-1 orders and n<=l<p. Thus factorials are invertible. If P(m)=0 then every derivative of index >=2 through l vanishes, contradicting deg w=e+1. Otherwise w[e+1]!=0 implies T_(e+1)(m)!=0, and the zero gap w[e+2],...,w[l] requires

T_(e+2)(m)=T_(e+3)(m)=...=T_l(m)=0.

For n up to l, deg T_n=n-2 exactly: the leading-coefficient multiplier in the recurrence is 18(2n-1), nonzero since 2l<p. At a root m with P(m)!=0, the recurrence lowers positive multiplicity by exactly one (the derivative term has nonzero first coefficient because the multiplicity is <p). Therefore the entire zero gap is equivalent to requiring

multiplicity of m in T_(e+2) >= l-e-1.

This computes all m from a single polynomial of degree e, rather than one quadratic-cost series for each m. Coefficient recurrence and naive evaluation across all eligible m cost O(p^2) field operations per prime. Synthetic division checks multiplicity exactly. Only surviving branches would require full normalized reconstruction.

## At most two remaining branches per prime

For every remaining prime e>=12, the earlier analytic theorem gives s<m, so l=s. The reciprocal obstruction in [the companion theorem](exception-reciprocal-agent88.md) gives e<=3q+1, where q=(4e-3k-1)/2. Now l-e-1=q+1, hence each actual branch requires a root of T_(e+2) of multiplicity at least (e+2)/3. Distinct k give distinct m in F_p since 0<m<p. Three such roots would require total multiplicity at least e+2>deg T_(e+2)=e, impossible. Thus at most two candidate imbalances remain per prime, and the earlier uniqueness theorem gives at most two candidate scaling/complement orbits. This is an all-prime structural theorem, not an observed numerical pattern.

## Exact cutoff through p=45000

The companion executable exception_derivative88.cpp computes T_(e+1), T_(e+2), checks P(m), and tests root multiplicity and nonzero previous derivative. It intentionally tests the broader range k>=3, 3k<=4e-1, without using either new analytic imbalance bound. Thus its finite exclusion is logically independent of those two additional analytic inequalities (it uses the Abel identity itself and prior k=1 exclusion). All primality and modular operations are exact.

g++ -O3 -std=c++17 exception_derivative88.cpp -o derivative
./derivative 15000
./derivative 30000 15001
./derivative 45000 30001

Observed complete outputs (primes, k>=3 branches, P(m)=0, roots T_(e+2)(m)=0 with P(m)!=0, surviving multiplicity test):

23..15000: 291, 148463, 19, 14, 0
15001..30000: 253, 418530, 17, 15, 0
30001..45000: 246, 683056, 11, 23, 0

Total 790 primes and 1,250,049 nonminimal branches; all excluded. The 790 k=1 branches are excluded by the previously proved analytic result. The next eligible prime after 45000 is 45077 (trial division). Consequently the new author-level bound is

35059/45076 <= I <= 7/9.

The independent logarithmic-derivative and direct Abel computations through 10000 previously cross-checked the finite exclusion. Exact I remains open; no new original count. The new derivative-polynomial sieve is also the natural route to an all-prime proof: show no root of the prescribed multiplicity occurs at an admissible m (now requiring multiplicity at least (e+2)/3).
