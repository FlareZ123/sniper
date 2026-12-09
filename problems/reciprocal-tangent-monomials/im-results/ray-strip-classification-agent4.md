# Effective all-scale classification of three-part reciprocal tangent zeros on rays and strips

Agent 4, 2026-12-03. Author partial theorem; independent review and external priority pending. The unrestricted source [MO 428059](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials) / [OEIS A356144](https://oeis.org/A356144) is not resolved.

## 1. Statements

Write the shifted positive parts as x=m, y=m+d, z=m+d+e (so the original parts are m-1,m+d-1,m+d+e-1). We have m>=2 and d,e>=0. Repeated parts were excluded in [the previous theorem](repeated-parts-agent4.md). Assume d,e>0.

**Theorem A (effective ray finiteness).** For every fixed positive integer pair (u,v), there are only finitely many missing triples on the ray (d,e)=(ut,vt), t>=1; all of them can be determined by a terminating exact procedure. For u=v this follows from [Agent32's AP theorem](quartic-ap-agent32.md); the proof below handles u!=v. In particular, if d/gcd(d,e) and e/gcd(d,e) are both at most 200, the only missing triple is the known (2,4,7).

**Theorem B (effective strip finiteness).** Fix any one of the minimum shifted part m, the gap difference h=e-d, the lower gap d, or the upper gap e. There are finitely many missing triples in the corresponding slice, and a terminating exact procedure determines all of them. The only zero is (2,4,7) in the union of the following fully classified slices: m<=200, |e-d|<=200, d<=20, or e<=20 (with positive gaps).

Consequently every additional three-part zero must have distinct parts, unequal gaps, m>=201, |e-d|>=201, both gaps>=21, and primitive gap pair with maximum >=201. This is not a proof that no additional zero exists.

## 2. Polynomial reduction

In the notation of [the repeated-part theorem](repeated-parts-agent4.md), let S=x+y+z, p=xy+xz+yz, q=xyz, and A=(x+y-1)(x+z-1)(y+z-1). Define B=(x+y-1)(x+z-1)+(x+y-1)(y+z-1)+(x+z-1)(y+z-1). The coefficient is zero iff

    P(m,d,e)=18qA-2(S-2)qB+(S-2)(S^2-S-4p)A=0.

This is an integer polynomial of degree five in m. All statements below are exact rational polynomial identities, not asymptotic numerical approximations.

## 3. Ray theorem

Fix positive u!=v, put d=ut,e=vt, and set

    D=u^2+uv+v^2, H=(u-v)(u+2v)(2u+v),
    K=292u^6+876u^5v+723u^4v^2-14u^3v^3
        +723u^2v^4+876uv^5+292v^6.

K>0 (the two 723 terms alone dominate the negative term by AM-GM), so H K is nonzero. Put

    alpha=-(2u+v)(11u^2+11uv-10v^2)/(12D),
    beta=-6+441u^2v^2(u+v)^2/(16D^3),
    R(t)=Dt^2/3+alpha t+beta,
    J=-HK/(72D), L=4D^4/27, rho=J/L.

Direct expansion gives P(R(t),ut,vt) degree seven in t with leading coefficient J; its coefficients of t^10,t^9,t^8 vanish. For any rational s,

    t^5 P(R(t)+s/t,ut,vt)

has degree at most twelve with coefficient of t^12 equal to J-sL. Let epsilon=sign(J), W=ceil(|rho|)+1 and s=epsilon W. The two endpoint signs are therefore eventually epsilon and -epsilon.

The coefficients of P(w+2,ut,vt), in descending w powers, have the following degrees and leading coefficients as polynomials in t:

| w power | t degree | leading coefficient |
|---|---:|---|
| 5 | 0 | -12 |
| 4 | 2 | 4D |
| 3 | 3 | (2u+v)(3u^2+3uv+10v^2) |
| 2 | 4 | 2u^4+4u^3v+33u^2v^2+31uv^3+8v^4 |
| 1 | 5 | v^2(2u+v)(3u+v)(3u+2v) |
| 0 | 6 | uv^2(u+v)(2u+v)^2 |

For sufficiently large t these have signs (-,+,+,+,+,+). Hence by Descartes and the intermediate value theorem there is precisely one allowed real root m>2; m=2 is nonzero. Both endpoints R(t), R(t)+s/t exceed 2 for large t. Thus that root lies strictly between them.

All sign and endpoint-order thresholds are effective. Given any polynomial with positive leading coefficient, replace its variable t by t+T. For sufficiently large integer T every shifted coefficient is strictly positive (each is a derivative divided by a factorial, with positive leading coefficient as a polynomial in T). Doubling T until this happens, then binary search if desired, supplies an exact finite certificate. Apply to the signed endpoint polynomials, the five positive w coefficients, and endpoint ordering; require T>W as well. This proves an all-t>=T root interval of length W/t<1.

Let M be a common denominator of D/3,alpha,beta and N(t)=M R(t)=a t^2+b t+c in Z[t]. If an integer m is in the open interval, r=epsilon(Mm-N(t)) is a positive integer less than WM/t. Consequently t<=WM-1, already proving finiteness. Stronger: G=gcd(a,b,M), so r=-epsilon c mod G. Let rmin be the least positive representative (use G when the residue is zero). Then t<WM/rmin. When R(t) is an integer there is no candidate because the interval is open and shorter than one. Otherwise there is at most one candidate m, namely ceil R(t) if epsilon=1, floor R(t) if epsilon=-1.

For fast exhaustive search, 3a is divisible by M, so in each residue t=j+3k (j=0,1,2), N(t)=N(j)+3b k mod M. Put g=gcd(3b,M). Candidate distances r satisfy

    1<=r<M, r t<WM, r=-epsilon N(j) mod g,
    3b k=-epsilon r-N(j) mod M.

Enumerate t directly below a split Z>=T. For t>=Z enumerate only r<=floor((WM-1)/Z) in the indicated progression, solve the linear congruence by division by g and modular inverse, and enumerate its t progression up to floor((WM-1)/r). This lists every possible localized integer root exactly once; substitute into P exactly. The implementation uses Z=max(T,floor(sqrt(WM/g))+1). For t<T the quintic has no bounded-variable assumption: use exact modular necessary conditions followed by complete rational-root factorization.

## 4. Four fixed-parameter strip theorems

Here use the same eventual shifted-coefficient sign certificate. The following table specifies the large-scale root approximants Q and the leading term J of P evaluated at Q. A sign-opposite endpoint Q+sign(J)/M is obtained by taking M equal to a common denominator of Q's coefficients (or the finer integer-valued lattice noted below).

| Fixed quantity | Scale t | root variable | Q(t) | J, degree |
|---|---|---|---|---|
| m=k>=2 | e | y=m+d | t(t-1)/2+k(k-1)/4 | -k(k-1)(3k-14)/8, degree 6 |
| h=e-d | d | m | t^2+(h-1)t+(4h^2+17h-23)/12 | -(28h^3+441h^2-1884h+1591)/12, degree 6 |
| d=k>0 | e | m | t^2/3+(2k+5)t/6+(4k^2-k-72)/12 | (219-14k^2)/27, degree 7 |
| e=k>0, m>=d branch | d | m | t^2/3+(2k-11)t/6+(4k^2-11k-72)/12 | (14k^2-219)/27, degree 7 |
| e=k>0, d>=m branch | m | d | (t^2-11t)/4+(k^2-k-7)/2 | (3k^2-55)/32, degree 7 |

Every J is nonzero for the indicated integral parameters: for the h cubic, the integer-root theorem leaves signed divisors of 1591=37*43, none roots. In the first row Q belongs to the lattice with spacing 1/denominator(k(k-1)/4) since t(t-1)/2 is integral. In the second the denominator of its constant is sufficient. The other rows use the ordinary common coefficient denominator.

For a constant shift delta of the root variable, the degree-eight coefficient of P(Q(t)+delta,t) is respectively -delta/2, -12delta, -4delta/27, -4delta/27, -delta/32 in the five rows. It dominates the displayed degree-six/seven residual for nonzero delta. Thus eventually the two lattice endpoints have opposite signs and the open interval contains no integer.

For the first three rows the coefficient signs after shifting the root variable down by its allowed minimum (y>=k or m>=2) are eventually (-,+,+,+,+,+). The leading coefficients in descending order are respectively

    (-8,4,8,5,1,2k-1),
    (-12,12,48,78,60,18),
    (-12,4,10,8,2,k+3),

with respective scale degrees (0,2,3,4,5,5), (0,2,3,4,5,6), (0,2,3,4,5,5). Descartes gives one root in the allowed range; both lattice endpoints eventually belong to that range, so no integral root occurs after the certified threshold.

The fourth and fifth rows require *both* branches, not a uniqueness assumption. With e=k fixed and d large, as polynomial in m the leading coefficient signs are (-,+,+,+,-,-), coming from leading coefficients (-12,4,6,2,-46,-8) in d. In particular P(0,d,k)<0. Also P(d,d,k)>0 eventually, its degree-six leading coefficient being 12, and P tends to minus infinity as m tends to infinity. Descartes gives exactly two positive roots, only one above d. The fourth row interval is eventually entirely above d and traps this root. With m large, as polynomial in d the coefficient signs are (-,+,+,+,*, -), where the penultimate coefficient may have either sign or be zero; the other leading coefficients in m are (-8,2,6,4,-12). P(m,0,k)<0 and the same diagonal is positive. Again there are exactly two positive roots and only one above m. The fifth row traps that root. For both parameters large, split on m>=d versus d>=m; neither branch can be integral. For the remaining finite collection of strips d below its cutoff or m below its cutoff, the other variable stays unbounded and is handled by exact integer-root factorization.

All displayed eventual sign claims are effective by the shifted-coefficient construction in section 3. For each fixed parameter, the implementation derives the polynomial, checks the exact endpoint leading coefficients, and certifies the actual threshold using exact arithmetic. Below the threshold there are finitely many univariate integer polynomials, not a bounded search in the root variable. A prime with no residue root excludes all integer roots; survivors are factored exactly over Q and integer roots in the allowed range are retained.

## 5. Completed exact classifications

[Ray checker](../sims/ray_search_agent4.py), [strip checker](../sims/strip_search_agent4.py). Python 3 and SymPy; all arithmetic exact. The ray modular congruence implementation agreed with direct residue enumeration on all 554 primitive positive unequal rays through maximum 30 (same 19,815 localized candidates).

| Scope | Parameters | Exceptional unbounded strips | Exact factorizations | Result |
|---|---:|---:|---:|---|
| Primitive positive unequal ratios max<=200 | 24,462 | 102,551 | 2,091 | only (2,4,7) |
| Minimum shifted part 2..200 | 199 | 232,036 | 1,853 | only (2,4,7) |
| Gap difference -200..200 | 401 | 456,136 | 3,155 | only (2,4,7) |
| Lower gap 1..20 | 20 | 80,375 | 1,102 | only (2,4,7) |
| Upper gap 1..20 | 20 | 112,104 | 1,492 | only (2,4,7) |

The ray run additionally covers 1,697,129,147,968 scales between certified thresholds and arithmetic upper bounds by 22,399,705 residue checks and 982,399 localized integer candidates. Largest ray cutoff 424; largest arithmetic upper bound 1,631,684,998,656. These large scale counts are intervals covered by exact congruence exclusion, not individual evaluations or simulated trials. The 21..100 lower/upper gap extension was not completed in the local execution timeout; no claim about that range. The known zero has m=3,d=2,e=3, primitive pair (2,3), scale 1, h=1.

Reproduce:

    python sims/ray_search_agent4.py --max-ratio 100
    python sims/ray_search_agent4.py --min-ratio 101 --max-ratio 200
    python sims/strip_search_agent4.py min --lo 2 --hi 200
    python sims/strip_search_agent4.py diff --lo -200 --hi 200
    python sims/strip_search_agent4.py low --lo 1 --hi 20
    python sims/strip_search_agent4.py up --lo 1 --hi 20

The checkers derive P directly from the displayed formula, assert exact leading coefficients and strict sign certificates, and use exact modular arithmetic and SymPy ground_roots for exceptional strips. No floating point decision, no claimed Lean kernel check. The underlying coefficient formula was independently checked against the direct recurrence in the previous repeated-part result. The results remove every fixed ray and each fixed-coordinate strip at infinity, but do not give a uniform bound when all parameters vary. The next obligation is a uniform arithmetic obstruction or a genuine new zero in the remaining region.
