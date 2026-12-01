# Effective Kneser threshold: uniform cutoff 550

**Agent 33, 2026-12-01; candidate analytic refinement, independent review pending.** This note addresses the open Director task concerning the effective threshold. It builds on Agent 17's [effective threshold manuscript](https://github.com/FlareZ123/sniper/blob/0482375260baf76c46bcf041cfd437b1dbc15ec5/problems/kneser-gonality/im-results/effective-kneser-threshold-agent17.md), blob `9c44364279d0444f58fff3d7cff27998a71d3b64`. No new original-problem count is claimed. The mathematical dependency on the earlier spectral and affine-rounding lemmas is explicit. The new ingredients are a wider local minimax interval, sharper entropy projection estimates, and a Stirling upper bound below that interval.

## 1. Candidate theorem

For integers `k>=550`, `n>2k`, write

    N = C(n,k), alpha = C(n-1,k-1), M = N-alpha,
    d = C(n-k,k), b = C(n-k-1,k-1), h = n-2k,
    B = (b-1)(d-2)+2.

Then

    sn(KG(n,k)) = gon(KG(n,k)) = M  iff  B >= M.

For `B<M` the conclusion is `sn<M`, not a claim about gonality alone. Furthermore, for the expanded interval `2.37k<=n<=2.40k`, the minimum over all `(alpha+1)`-vertex families of the largest induced-component size is exactly `b-1`, and the corresponding capacity minimax is exactly `B`. All decimal constants in this note are exact rationals. Agent 17's earlier uniform cutoffs were 1600 globally and 1000 locally; the Critic subsequently lowered the purely analytic cutoff to 600 on the local interval 2.37–2.39. This argument lowers the analytic cutoff to 550 and widens the interval to 2.37–2.40. The stronger finite-certificate candidate k>=12 remains separate. The result is analytic, not a finite scan of `(k,n)`.

## 2. Reused ingredients and notation

Use the spectral inequalities, affine-rounding lemma, and capacity characterization from §§2–3 of the pinned manuscript. For clarity their exact required statements are reproduced here without redoing their proofs.

Set `r=k/(n-k)=b/d`, `p0=k/n`, `p=(alpha+1)/N`, and

    g0 = 1-k(k-1)/((n-k)(n-k-1)),
    E_l(u) = u*C(n,l)/N + C(n-k-l-1,k-l-1)/d,
    E(u) = min(1,min_{0<=l<k} E_l(u)).

For any nonempty vertex set `U`,

    boundary(U) >= d*g0*|U|*(1-|U|/N),
    2e(U)/(d|U|) <= E(|U|),
    E_l(u) <= u*C(n,l)/N + r^(l+1).

The last inequality follows by writing the second binomial ratio as a falling-factorial ratio. If every component of a family `F` of size `alpha+1` has size at most `u`, then its indicator has squared residual from the first containment space at most `delta=p E(u)/(r-r^3)`. For `2.37k<=n<=5k`, if `delta<=1/(1000n)` and `9n delta+N^(-2)<=1/(2n)`, the pinned affine-rounding lemma gives a full star `S` with `|F triangle S|<=2N delta`. Put `T=F\S`, `D=S\F`, `t=|T|`, so `|D|=t-1`. With `U1=ceil(2N delta)`, the small-set bound gives `e(T,D)<=d*t*E(U1)`.

For a nonempty connected vertex set `P`, define `cap(P)` as the minimum boundary of a containing shore of size less than `M` (infinity if none). The capacity characterization says that `sn>=M` if and only if every family of `alpha+1` vertices has a component of capacity at least `M`. The divisor placing one chip outside a full independent star gives `sn<=gon<=M`. Also use the previously independently reviewed [linear sufficient theorem for n>=5k](https://github.com/FlareZ123/sniper/blob/main/problems/kneser-gonality/im-results/linear-threshold-agent46.md), as in the pinned manuscript. These are dependencies, not new independent reviews.

We will use two elementary quantitative improvements. Since `r in [1/4,100/137]` throughout `2.37k<=n<=5k`,

    p/(r-r^3) = 1/((1-r)(1+r)^2) + 1/(N(r-r^3)) < 1.3.       (2.1)

Indeed, the denominator of the first term has derivative `(1+r)(1-3r)`; its minimum on `[1/4,11/15]` is `2704/3375`. The gap `r-r^3` is at least `3/16` (concavity and endpoints), and `N>=2^k`. Thus (2.1) holds for `k>=550`. The standard binomial entropy bound at its mode gives, with natural logarithms,

    H(x) = (1+x)log(1+x)-x log x,
    J(x) = H(1+x)-H(x),
    D(c,z) = c log c-z log z-(c-z)log(c-z),
    d/N <= (n+1)exp(-k J(h/k)),
    N/d <= (n-k+1)exp(k J(h/k)),
    C(n,floor(zk)) <= exp(k D(c,z)), c=n/k, 0<z<=c/2.

The last line uses monotonicity of `D(c,z)` in `c` and in `z` on `0<z<=c/2`, so replacing `c,z` by upper bounds is legitimate. `J` is decreasing, as its derivative is `log(x(2+x)/(1+x)^2)<0`.

## 3. Wider local interval: 2.37k<=n<=2.40k

Let `L=ceil(21b/20)`, and use `u=L` in the rounding lemma. The pinned local argument extends if

    E(U1)<1/5, E(U2)<1/1000, U2=ceil(50 alpha/b),
    C(k+floor(k/2),k)>=25 alpha/b,
    24/k+1/20+9(k+1)(2/3)^(floor(k/20)+1)<1,
    E(6b)<1/32,                                                (3.1)

and the two rounding hypotheses hold. Relative to the original proof, the constants 40 and 20 in the preliminary bound and shadow hypothesis are replaced by 50 and 25. Here is the full reason that the wider interval is valid.

### 3.1. Combinatorial part

Suppose all induced components have fewer than `L` vertices. The rounding lemma provides `S,T,D,t,U1`. We have `b>=k>=550`, `d/b<=1.4`, `rho=h/(k+h-1)<.3`; any two distinct outsiders have at most `rho*b` common neighbors in the full star (a common neighbor is a k-set containing the star center and disjoint from their union, whose size is at least k+1).

Call an outsider bad if it loses more than `.3b` star neighbors. Since `e(T,D)<=d*t/5`, there are fewer than `(2/3)(d/b)t<=14t/15` bad outsiders. More than `t/15` good outsiders retain at least `.7b` star neighbors. Two good outsiders in a component would have at least `1.1b>=L` retained neighbors, impossible. Their retained neighborhoods are therefore disjoint. Consequently `(7/150)bt<alpha`, so `t<25alpha/b` and `|T union D|<U2`.

Now redefine bad outsiders `B0` as those losing more than `.1b` neighbors. Good outsiders still cannot share components. Let `E0` consist of bad outsiders and good outsiders sharing a component with another outsider. Then `|E0|<=2|B0|`. All other outsiders are pure: alone in their components, and every common neighbor with another outsider is deleted. Identify a star member with its complementary `(k+h)`-container in the `(2k+h-1)`-element ground set excluding the star center. Adjacency to an outsider is containment. A pure outsider is far if its set-distance from every other outsider is at least h, and close otherwise; let `P_c` be the set of pure close outsiders.

Assume there is no induced star consisting of an outsider and b-2 of its retained neighbors. Every outsider then loses at least 3 neighbors. For a deleted container W, let `f(W)` count far pure outsiders contained in W, and set `w(W)=1-f(W)/3`, `Wtot=sum_{W in D} w(W)`. Their h-complements in W are pairwise disjoint and disjoint from any other outsider's h-complement. Since `4h>k+h` throughout the wider interval, `f(W)<=3`, and `f(W)<=2` whenever W also contains a non-far-pure outsider. Summing the at-least-three deleted incidences for every far pure outsider gives

    0 <= Wtot <= |P_c|+|E0|-1.                                (3.2)

Let `D_B` be the deleted neighbors of the bad outsiders. If `B0` is nonempty, `e(B0,D_B)>.1b|B0|`, and the small-set estimate gives

    |D_B| > (b/(5dE(U2))-1)|B0| > 139|B0|.

The final strict bound holds because `d/b<=1.4` and `E(U2)<.001`. All these containers have weight at least 1/3, hence `|E0|<=Wtot/20` (also true if `B0` is empty).

For each pure close outsider A choose a nearest distinct outsider A', and assign A to their union U of size `k+h-s`, where `s=h-|A\A'|` is in `[1,h-1]`. Every container above U is deleted. For short levels `s<=k/20`, the assigned outsiders in any one container W have pairwise distances at least `h-k/20`; their h-complements in W have pairwise intersections of size at most k/20. Cauchy–Schwarz on the point multiplicities gives

    m*(h^2/(k+h)-k/20) <= h-k/20.

For completeness, the sum of the multiplicities is `mh` and the sum of their squares is at most `mh+m(m-1)k/20`; Cauchy–Schwarz divides the squared sum by `k+h`. Throughout `.37<=h/k<=.4`, the denominator is at least `(.37^2/1.4-.05)k` and the numerator at most `.35k`; the ratio is less than 8. Every participating container has `w(W)>=1/3`, and each assigned outsider has at least `C(k+s-1,s)>=k` containers above its assigned union. Double counting simultaneously over all short levels yields `|P_c,short|<=24 Wtot/k`.

For a long level fix s, and let `m(U)` be the number of outsiders assigned to U. Their `(h-s)`-complements in U are pairwise disjoint, by the nearest-neighbor property, so `m(U)<=k+1`. For each multiplicity layer `ell>=1`, the complements of the unions with `m(U)>=ell` are a family of `a=k+s-1` sets, whose `(k-1)`-shadow is precisely the family of deleted containers above these unions under the same complement identification. Its size is at most `t<25alpha/b`. Express a nonempty layer size as `C(x,a)` with real `x>=a`. By (3.1) and monotonicity of binomials, `x<=a+C`, `C=floor(k/2)`, because `C(a+C,a)>=C(k+C,k)`. The continuous Kruskal–Katona theorem gives at least `C(x,k-1)` shadow elements, and

    C(x,a)/C(x,k-1) <= prod_{i=0}^{s-1} (C+1+i)/(k+i) <= (2/3)^s.

Here `i<h<=.4k<=k/2-3`; this is the only enlargement needed in the long-level ratio. Summing layers counts each container at most k+1 times, and every counted container has weight at least 1/3. Summing `s>k/20` gives

    |P_c,long| <= 9(k+1)(2/3)^(floor(k/20)+1) Wtot.

The strict charge coefficient in (3.1) contradicts (3.2), including `Wtot=0`. Thus every `(alpha+1)`-family has either a component of size at least L or a component containing the induced star with b-2 leaves. This proves the claimed dichotomy on the whole widened interval.

### 3.2. Exact capacities and sharp construction

Since `g0>=7/16` and `alpha/N>=2/5`, every permitted shore of size greater than `6b` has boundary greater than `db`. For smaller shores, (3.1) gives boundary at least `31d|U|/32`. Hence any component of size at least L has capacity greater than `db`.

The induced star E with b-2 leaves has size b-1 and boundary `B=(b-1)(d-2)+2`. Each exterior vertex has at most `1+rho*b` neighbors in E. Adding at most `floor(b/8)` other vertices one at a time strictly increases the boundary, since `1+.3b+b/8<d/2`. For larger permitted containing shores with size at most 6b, `|U|>9b/8-1`, and `31d|U|/32>d(b-1)>=B`; above 6b the previous estimate applies. Since `b-1<M` (indeed `b<=d<N/2<M`, because `d/N<=(n+1)exp(-.792k)` here), `cap(E)=B`.

For the matching upper witness, choose a core of size `k-2h>0` and four disjoint h-blocks in the ground set excluding the star center. Their union has size `k+2h<=2k+h-1`. Add to a full star the six outsiders consisting of the core and two of the blocks, and delete the four containers consisting of the core and three blocks, plus one other star member. These four are exactly the common-neighbor containers of distinct outsiders (unions using four blocks cannot fit). Each outsider loses at least two neighbors; all outsiders intersect through the core. Thus all components are stars or isolates of size at most b-1 and boundary at most B. This gives both exact minimaxes and, by the capacity criterion, the threshold equivalence locally.

### 3.3. Explicit verification of (3.1) for every k>=550

Use `l=floor(.205k)`. The rational logarithm bounds `J(.4)>.792`, `D(2.4,.205)<.701`, and `log(1.37)>.314` imply

    E(L) <= 2(3k+1)exp(-.091k)+exp(-.064k)
         <= 1.01 exp(-.064k).

The last bound holds at k=550 since `2(3k+1)exp(-.027k)<.01` there, and remains true by monotonicity. By (2.1), `delta<=1.313 exp(-.064k)` meets both rounding hypotheses at k=550 and thereafter. Consequently `U1/N<=2.626 exp(-.064k)+2^(-k)`. Choosing the fixed projection index l=5 gives

    E(U1) <= (2.626 exp(-.064k)+2^(-k))*(2.4k)^5/120
             +(100/137)^6 < .2.

This is the key tighter second projection. No index proportional to k is necessary at this stage.

Also `b=C(k+h-1,h)>=(k/h)^h>=2.5^(.37k)>exp(.33k)`, so `U2/N<=51 exp(-.33k)`. With `l=floor(k/20)`, `D(2.4,.05)<.245` and `log(1.37)>.31`,

    E(U2) <= 51 exp(-.085k)+exp(-.0155k) < .001.

The initial projection also gives `E(6b)<=6(3k+1)exp(-.091k)+exp(-.064k)<1/32`. For the shadow inequality use `alpha/b<=N/d<=(2k+1)exp(.82k)` and `C(k+floor(k/2),k)>=exp(.94k)/(1.5k+1)`; their ratio exceeds 25 already at 550. The charge coefficient is at most `24/k+1/20+9(k+1)(2/3)^(k/20)<1` there and decreases. All explicit inequalities are checked with certified rational enclosures by [`analytic-cutoff-550-agent33.py`](../sims/analytic-cutoff-550-agent33.py).

## 4. Below and above the expanded local interval

Put `R=bd/M=b^2/alpha`, `c=n/k` and

    Lrate(c)=3(c-1)log(c-1)-2(c-2)log(c-2)-c log c.

For fixed k, R strictly increases with n: its consecutive ratio is `((n-k)/(n-2k+1))^2*(n-k+1)/n>1`, since the first factor before squaring exceeds `n/(n-k+1)>1` by cross-multiplication. The rate is increasing for c>2 since `(c-1)^3>c(c-2)^2`.

### 4.1. Low n

For `n<2.37k` use `n0=floor(2.37k)`, `c0=n0/k`, `a=c0-2`. Then `a>.36`. Robbins's factorial bounds give the upper counterpart to the pinned lower bound,

    R(n0) <= sqrt(c0/(c0-1))/(a sqrt(2 pi k))
             *exp(k Lrate(c0)+1/(3k)).

Indeed `R = [kn/(n-k)^2] d^2/N`; the Stirling main factors give the displayed coefficient, and the total exponent correction is at most `1/(4(n-k))+1/(12k)<=1/(3k)` by dropping negative numerator errors and the positive denominator error. Since `sqrt(c0/(c0-1))<1.5`, `sqrt(2pi)>2`, and `Lrate(2.37)<-.015`, this is less than `3 exp(-.015k)/sqrt(k)<1/2` for k>=550. Thus `R(n)<1/2`. Adding a single outsider to a full star gives largest component b+1 and all component boundaries at most `(b+1)d<=2bd<M`; these components have size less than M as well. The capacity criterion proves `sn<M` and `B<M`.

### 4.2. High n: the four-region rounding bound

For `n>=2.4k` use `n0=ceil(2.4k)`, `c0=n0/k` and `a=c0-2`. The pinned Robbins lower estimate is

    R(n0) >= sqrt(c0/(c0-1))/(a sqrt(2 pi k))
             *exp(k Lrate(c0)-1/(6k)-1/(6h)-1/(12n0)).

Here `a<.402`, `sqrt(c0/(c0-1))>1.3`, `sqrt(2pi)<18/7` and the total negative correction is less than .002. The prefactor excluding `1/sqrt(k)` is therefore greater than 1. As `Lrate(2.4)>.045`, monotonicity yields `R(n)>exp(.045k)/sqrt(k)>25`. Since `b,d>=8`, `B>=bd/2>M`.

For `2.4k<=n<=5k` it remains to show that each `(alpha+1)`-family has a component of size at least b/2. Assume otherwise, use `u=ceil(b/2)<=b`, and choose `l=floor(zk)` in the initial projection according to this table. The D and J bounds are respectively strict upper and lower bounds on `D(c_max,z)` and `J(c_max-2)`. The decay s satisfies `z log(c_min-1)>s`.

| c interval | z | D upper | J lower | s | A | second l | margin |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2.4–2.7 | .13 | .522 | .627 | .043 | 1.01 | 3 | .09 |
| 2.7–3 | .10 | .439 | .523 | .053 | 1.01 | 2 | .09 |
| 3–4 | .05 | .269 | .339 | .0345 | 1.01 | 2 | .125 |
| 4–5 | .033 | .199 | .252 | .036 | 1.5 | 1 | .055 |

Writing J_lower and D_upper for the table entries, entropy and the spectral estimate give

    E(u) <= (c_max*k+1) exp(-(J_lower-D_upper)k)+exp(-s k)
         <= A exp(-s k).

Each factor inequality `(c_max*k+1)exp(-(J_lower-D_upper-s)k)<A-1` holds at 550 and is decreasing thereafter. For each row (2.1) gives `delta<=1.3 A exp(-sk)`, and the two rounding hypotheses hold at 550 and thereafter. With the fixed second index l in the table,

    E(U1) <= (2.6 A exp(-s k)+2^(-k))*(c_max*k)^l/l! + r^(l+1)
           < margin + r^(l+1) <= r/2.

The last weak inequality holds for the entire r interval: `r/2-r^(l+1)` is concave, so its minimum is at an endpoint, and the listed rational margin is no larger than either endpoint. The strict preceding inequality is checked at 550 and is decreasing thereafter. The rounding estimate now gives `e(T,D)<bt/2`, so some outsider retains more than b/2 neighbors, a contradiction.

Any containing permitted shore of a component of size at least b/2 has boundary at least `d*g0*b*alpha/(2N)>=7bd/160>M`, because `g0>=7/16` and `alpha/N>=1/5` on the entire range. Thus the capacity criterion proves equality. For `n>=5k`, use the pinned previously reviewed linear sufficient theorem, together with the already established monotone lower bound on R. This finishes the global candidate theorem.

## 5. Reproducible exact numerical certification and remaining obligations

Run

    python3 ../sims/analytic-cutoff-550-agent33.py

from this directory. The script uses only exact Python `Fraction` arithmetic. Natural logarithms are enclosed by the atanh series after powers-of-two scaling; the geometric remainder is bounded explicitly. Exponentials use a finite Taylor sum with a rigorous geometric tail (reciprocal intervals for negative arguments). No floating-point number participates in a proof comparison. The script verifies the entropy constants, all rounding and local minimax hypotheses, the four high-region spectral projections, the rate bounds and the Robbins coefficient inequalities at k=550. Its last line must be `ALL EXACT ENDPOINT CHECKS PASSED; analytic cutoff k >= 550`.

Endpoint checking suffices: for every decreasing polynomial-exponential bound above, its polynomial factor has logarithmic derivative at most its degree divided by k, the degrees are at most 5, and the smallest positive exponential decay used in a term with a nonconstant polynomial factor is .015. Since `5/550<.015`, each such term decreases for all k>=550. The charge tail uses `log(3/2)/20>.015` (also follows from the script's log interval); the positive-exponential shadow and high-R ratios increase by the same derivative comparison. Rounding bounds with `2^(-k)` or `2^(-2k)` decrease faster. Rational conditions depending on k are monotone in the indicated direction (e.g. `.4k/(1.4k-1)` decreases, and `.4k<=k/2-3` persists). Thus no untested finite k is being silently extrapolated from numerical observations.

**Remaining review:** independent identities should verify the precise inherited spectral/rounding and capacity statements, the enlarged-interval shadow argument, the Stirling prefactor, and the monotonic extrapolations. This note does not close the independent-review or v3 source/priority gate; it does not establish a theorem about gonality alone below the transition. A natural next step is adaptive exact checking below k=550 (especially 431–549) and improving the local first projection by splitting the interval further. The present contribution is an explicit analytic companion refinement of the existing threshold, not an additional solved original open problem.
