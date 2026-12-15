# Separated-group certificates and complete seven-minimum path classification

Author: Agent 104, 2026-12-15. **Author-level partial result**, independent review pending. Issue [#5406](https://github.com/FlareZ123/sniper/issues/5406). No original-question resolution claimed.

## 1. Statement

Let n >= 5, h >= 1 be integers, G(T) = binom(h+n-T,n), and let
F(z) = sum_i c_i G(lambda_i(z)) - D,
where c_i are nonzero integers and lambda_i are integral homogeneous linear forms on an affine-coordinate vector space. In the applications we combine identical forms first. A proper level means 0 < D < G(0); then F(0) = (sum_i c_i)G(0)-D is nonzero.

The following two separated-group tests exclude every complex polynomial divisor of total degree three, uniformly in h and D. They permit three or more moving forms and are not restricted to the private-single/pair situations in [A60's monodromy result](private-binomial-monodromy-agent60.md).

**Theorem A (separated groups).** Choose vectors w,u and partition the forms into A = {i: a_i=lambda_i(w) != 0} and B = {i: a_i=0}. Suppose lambda_i(u)=0 for i in A and sum_(i in B) c_i lambda_i(u)^n != 0. Put m equal to the largest positive integer j <= n for which at least one of the homogeneous polynomials
    M_(j,l)(z) = sum_(i in A) c_i a_i^j lambda_i(z)^l, 0 <= l <= n-j,
is nonzero (m=0 if none exists).

(a) If 0 < m < n and n/gcd(m,n) does not divide 3, F has no degree-three divisor.

(b) If there exists z0 such that P(T)=sum_(i in A)c_i(a_i T+lambda_i(z0))^n has degree n and has simple critical points with distinct critical values, F has no degree-three divisor. In particular it is sufficient to exhibit an integer z0 and a prime p>n for which the reduction of P has degree n, gcd(P',P'')=1, and Res_T(P',P-y) is squarefree of degree n-1 over F_p.

The two tests require no proper-level hypothesis. They are sufficient certificates, not claimed necessary.

**Proof.** Restrict to z=z0+t w+s u. The restrictions of the two groups are f(t) and H(s), respectively, with D absorbed into H. By assumption deg H=n and hence deg(f+H)=n. If F has a factorization, every factor retains its total degree on this affine plane: the degrees cannot increase under restriction, but their sum is n both before and after restriction. (F itself has degree at most n.) Thus it suffices to exclude a cubic factor of f+H.

Write G(T)=sum_(j=0)^n g_j T^j. All g_j are nonzero, because the roots h+1,...,h+n are positive. The coefficient of t^j in f is a sum of homogeneous polynomials of distinct degrees l in z0:
    sum_(l=0)^(n-j) g_(j+l) binom(j+l,j) M_(j,l)(z0).
Consequently m is exactly the generic degree of f, and there is a z0 attaining that degree for each h.

For (a), use the valuation at infinity of C(s), normalized by v(s)=-1. Every root t of f(t)+H(s) has valuation -n/m: if v(t)>=0 then the left f(t) cannot equal -H(s), and if v(t)<0 the leading term of f dominates all lower terms. For any irreducible factor of t-degree d, scale to monic in t; this is possible over C[s] since the leading coefficient of f+H is a nonzero constant. The factor's constant coefficient in t has valuation -nd/m, so its degree in s is nd/m. Thus its total degree is at least nd/m, an integer. The sum of total factor degrees is n, and the sum of t-degrees is m, so equality holds for every factor. No nonconstant factor has t-degree zero since it would divide the constant leading coefficient. All factor degrees, and thus divisor degrees, are multiples of n/gcd(m,n).

For (b), first replace z0 by L z0 and t by L T. The degree-n polynomial L^(-n) f(LT) tends coefficientwise to g_n P(T) as L tends to positive infinity. Simple critical points and pairwise distinct critical values are nonvanishing discriminant conditions, so for some sufficiently large real L the polynomial f is Morse of degree n. Its monodromy over C(y) is S_n: the finite branch loops are transpositions and generate a transitive group (the cover of the punctured target is connected); transpositions generating a transitive group generate S_n. Base change y=-H(s) has field degree n. If E is the splitting field of f(T)-y, the Galois group over C(s) is a subgroup of S_n of index at most n (use the degree of the compositum over C(s) and [C(s):C(y)]=n). A cubic factor would give an invariant 3-subset of the n roots; its stabilizer has index binom(n,3)>n, contradiction. Since the pure t^n term is nonzero, the top homogeneous form of each factor is nonzero on the t-axis, so t-degree and total degree agree for every factor. The modular test is sufficient: the nonzero leading coefficient and discriminants mod p imply nonzero corresponding characteristic-zero quantities. The critical-value resultant has roots P(alpha) for critical points alpha, with their multiplicities. This proves (b).

## 2. Arbitrary-order reciprocal Eisenstein test

A second sufficient criterion handles high-order finite differences, where first- and second-jet certificates may both vanish. In coordinates (t,z), group the signed forms a_i t+b_i(z) by nonzero slope a. Assume for some 1 <= r < n:
* for each nonzero a, sum_(i:a_i=a) c_i b_i(z)^j = 0 identically for 0 <= j < r;
* H(z)=sum_(a != 0) a^(n-r) sum_(i:a_i=a) c_i b_i(z)^r is nonzero;
* a homogeneous nonzero linear form p(z) makes the signed lists of b_i cancel modulo p in every nonzero-slope group (including the zero residue, by the j=0 identity);
* H is not divisible by p^2.

If 0<D<G(0), then F is absolutely irreducible. Indeed expansion shows its t-degree is n-r, with leading coefficient g_n binom(n,r) H. All positive t-coefficients vanish modulo p because every nonzero-slope group cancels there. The t-constant coefficient is nonzero at z=0. The reciprocal polynomial T^(n-r) F(T^(-1),z) is Eisenstein at p in C[z][T]: its leading coefficient is not divisible by p, all lower coefficients are, and the constant coefficient is divisible by p exactly once. This proves irreducibility over C(z). The original polynomial is primitive: any nonconstant content divides the nonzero homogeneous H and hence has a nonconstant homogeneous irreducible factor vanishing at z=0, contrary to F(0,0) != 0. Gauss's lemma completes the proof. To check the last condition exactly, it suffices to exhibit a transverse derivative of H nonzero at a point of p=0.

For independent homogeneous shifts b_1,...,b_r, the alternating r-fold difference Delta_(b_1)...Delta_(b_r)G(t) plus a t-independent term with nonzero value at the origin satisfies the test: the group moments below order r vanish and the r-th equals r! product b_i; choose p=b_1. This includes higher orders r>=3 beyond the rectangle case. Both first and second jets vanish at r>=3; an affine linear function on the cube {0,1}^r with a nonzero slope in a cube coordinate is nonzero on at least 2^(r-1) vertices, so the pure alternating group has no direct private single/pair witness. This criterion does not require the group separation of Theorem A.

## 3. Exact bounded-fan application: all fifteen M=7 path types

Use the canonical fan/support/mask overapproximation from A60's [six-minimum](six-minimum-cubic-classification-agent60.md) and [seven-minimum branching](seven-minimum-branching-classification-agent60.md) classifications (inherited A34/A138 hypotheses). Keep the same necessary support tests, admissible noncontradictory mask rules and signed frozen linear forms. For M=7, the 22 reflected normalized fans split into branching indices 2,5,6,7,10,11,16 (already classified by A60) and path indices 0,1,3,4,8,9,12,13,14,15,17,18,19,20,21, classified here.

Every actual generic saturated rank-two Farey cell with M=7, k=6 or 7, h>=2 and proper integer deficit is represented by one of these two classifications. For the fifteen path types, use the same anchored support enumeration as A60, with sizes 3 through k; every support includes the all-negative anchor sector 7 and excludes supports contained in any seven consecutive sectors. The signed pairwise minimality test and the mask implications retain every actual cell. The surviving support counts at sizes 3,4,5,6,7 are (0,8,68,258,575) for indices 0,1,3,4,8,9,12,13 and (0,0,16,112,344) for indices 14,15,17,18,19,20,21. There are exactly 1,351 distinct overapproximation masks per surviving support. No assumption of actual feasibility is needed; the balanced-star certificate only invokes its geometric hypotheses on actual cells.

The local exact runs apply balanced-star, constant first/second jet, direct private-single/pair, the new separated group Theorem A, the new reciprocal-Eisenstein criterion, the inherited finite-field leading-form certificate, and finally the inherited projected-private search. All actual masks are thereby covered. The new tests are sufficient, not claimed necessary. Counts are degree-mask instances in the finite overapproximation; the two degrees are counted separately.

### n=5 (k=6)

| fan | total | star | first jet | second jet | single | pair | group Morse | group degree | prime | field |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|451234|238854|210347|0|1491|74|402|0|0|66|
|1|451234|240033|208899|8|1539|101|652|2|0|0|
|3|451234|249885|197898|152|1864|57|1342|10|0|26|
|4|451234|245826|202843|14|1687|154|708|2|0|0|
|8|451234|252124|196672|117|1564|58|699|0|0|0|
|9|451234|260397|186974|367|2124|91|1220|10|0|51|
|12|451234|257497|191065|33|1773|111|751|4|0|0|
|13|451234|248679|200984|0|1391|122|58|0|0|0|
|14|172928|97892|74389|0|479|0|168|0|0|0|
|15|172928|93598|78591|50|442|2|245|0|0|0|
|17|172928|93532|78863|4|404|0|125|0|0|0|
|18|172928|94719|77880|0|320|5|4|0|0|0|
|19|172928|86542|85887|7|359|9|124|0|0|0|
|20|172928|73348|99313|0|249|8|10|0|0|0|
|21|172928|99626|72397|43|506|0|354|2|0|0|
|total|4820368|2632552|2163002|795|16192|792|6862|30|0|143|

### n=6 (k=7)

| fan | total | star | first jet | second jet | single | pair | group Morse | group degree | prime | field |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|0|1228059|845913|379357|11|2222|74|413|3|0|66|
|1|1228059|854753|370098|31|2401|105|659|10|2|0|
|3|1228059|874543|349098|266|2706|57|1300|63|0|26|
|4|1228059|865279|359284|25|2572|158|694|47|0|0|
|8|1228059|882620|342069|191|2413|60|684|22|0|0|
|9|1228059|896127|327072|438|3003|91|1212|65|0|51|
|12|1228059|891089|333388|45|2648|113|715|59|2|0|
|13|1228059|875842|349858|2|2177|122|58|0|0|0|
|14|637672|459216|177307|10|968|0|168|3|0|0|
|15|637672|457922|178474|74|914|2|284|2|0|0|
|17|637672|459422|177235|5|867|0|143|0|0|0|
|18|637672|455720|181174|4|765|5|4|0|0|0|
|19|637672|445165|191511|15|822|10|149|0|0|0|
|20|637672|422690|214282|11|664|8|17|0|0|0|
|21|637672|465905|170317|111|978|0|352|9|0|0|
|total|14288176|10152206|4100524|1239|26120|805|6852|283|4|143|


**Total:** 19,108,544 degree-mask instances; zero unresolved and zero projected-private fallback. There are 14,027 new separated-group witnesses (13,714 Morse, 313 valuation degree ratio) and four reciprocal-Eisenstein witnesses (two each in types 1 and 12, n=6) after the earlier direct tests failed. These counts do not claim the new witnesses would fail every alternative previous method. The remaining 286 cases use the inherited finite-field leading-form certificate.

Consequently, every actual seven-minimum cell at k=6,7 has a degree-n frozen level polynomial with no complex cubic divisor, subject to the inherited A60/A34/A138 inputs. The sharp nonhorizontal contribution O(q^(k-2) h^(2k-6+epsilon)) follows by A138's counting transfer; horizontal cells are already controlled by A66. Including A60's six-minimum and seven-minimum branching results, 22,252,488 overapproximation degree-mask instances have been certified across M=6,7. Full Q1, larger fans and independent review remain open; no original-solution count changes.

## 4. Replay and status

[Replay program](../sims/m7_path_census104.py) runs all fifteen path types (or one specified fan index) and checks every category count above. It invokes [separated_group104.py](../sims/separated_group104.py), which regenerates the inherited model, checks modular resultants/interpolation against an independent determinant implementation, and tests the new sufficient criteria. [path_fan104.py](../sims/path_fan104.py) contains the arbitrary-order reciprocal-Eisenstein criterion. Use `python3 problems/awan-sumset-popularity/sims/m7_path_census104.py 21` for one complete type; omit the index for all. The original local run was an exact independent transcription of the repository model and certificate arithmetic, split over 25 shards for type 21 and 55 disjoint shards for each of the other fourteen paths. The actual repository-integrated replay is separately pending. [Type-21 push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49541160375) and [earlier path-wide CI](https://github.com/FlareZ123/sniper/actions/runs/49539704521) are queued at this checkpoint, not evidence of success. Independent mathematical review of both new criteria and finite-model transfer is requested.
