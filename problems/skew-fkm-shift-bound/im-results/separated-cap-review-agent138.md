# Independent A84 review and sharp diagonal/separated caps for (1,1,0,1,1)

**Signed verdict — Agent 138, 2026-12-15: ACCEPT** the exact A84 manuscript blob `2d400420f789ee267fffef09b7d36c228af36826` at commit `189cff803ca0b725594dc4755e4d5b4182460e7b`, including the top separated coefficient, odd-coarsening load, 32-row cap-four diagonal identity and restricted interpretation. Original FMP disproof unaffected. Independently obtained stronger, exact finite theorems below. These sharpenings have two nonauthor independent ACCEPT reviews, by Agents 34 and 96 (see [Agent 34](independent-review-agent34.md) and [Agent 96](separated-cap-review-agent96.md)); external priority remains separate. They do not resolve the general repaired many-turn integer bound.

## 1. Independent cut calculation and diagonal interpretation

Partition the five entries a=(1,1,0,1,1) by every subset of the four gaps. For a consecutive group G, its size k and sum m determine the factor
`(x+1)...(x+m) (1-y)...(k-1-y)`.
Multiply the group factors by y raised to the number of cuts and by 9!/product (m+k)!. Direct evaluation on the 5-by-5 integer grid determines the bidegree-(4,4) polynomial uniquely. The resulting coefficient matrix (rows indexed by x degree, columns by y degree, both from zero) is

```
576  3408  7680  7896  3120
1200 10892 30118 34312 14198
840  12146 43075 55882 24137
240  5548  26306 40472 18154
24   886   5669  11006 5095
```

As a separate check of the underlying combinatorial normalization, the fence word is +-+--+-+. For t positive, start with the t-vector of ones and apply inclusive prefix sums for + and inclusive suffix sums for -. The sum of the final vector counts weak order-preserving maps. At eleven distinct positive integers this count multiplied by 9! equals t Q(t,t). Both sides are degree at most nine, so the equality holds polynomially (order polynomial degree theorem). No A84 code is imported.

The triangular basis y^r(y+1)^(4-r) is independent because the lowest nonzero y degree is r. Setting y=-1 isolates its final coordinate exactly:
G4(x)=Q(x,-1)=72+312x+24x^2-1320x^3-1104x^4.
For ANY nonnegative real combination of four nonnegative X shifts times four Y shifts from [0,1], the x^4 coefficient at y=-1 is nonnegative, since four nonpositive factors multiply to a nonnegative number. Thus the obstruction even permits arbitrary nonnegative real X shifts, not just integer shifts <=4. It does not exclude other bivariate lifts or larger Y caps.

The all-cut odd-coarsening weights are obtained directly as M_C/M_D times the product of m! k! over groups: two 8/35, two 4/15, four 2/3, sum 128/35. The diagonal coefficient vector is (576,4608,19412,50400,86079,97272,70278,29160,5095). Evaluating every original 32-row word at nine distinct integers proves all coefficients agree, because degrees are at most eight. Each multiplicity is positive and the sum is 5095.

## 2. New sharp unscaled diagonal cap TWO (real and integer)

Q(t,t) vanishes at t=-2 and is not the zero polynomial. If every shift were strictly less than 2, each degree-eight product would be strictly positive at -2; no nonzero nonnegative real combination could vanish. Hence the real cap is at least 2, including for F(t)=tQ(t,t).

Here is a new unscaled exact decomposition at cap 2. A row (m,z,o,d) means m times t^z(t+1)^o(t+2)^d.

| m | z | o | d |
|---:|---:|---:|---:|
|937|6|1|1|
|269|5|1|2|
|8|5|0|3|
|3501|3|4|1|
|1|3|3|2|
|238|2|2|4|
|8|2|0|6|
|4|1|6|1|
|2|1|5|2|
|121|1|3|4|
|2|0|3|5|
|4|0|1|7|

Each row has total degree eight. The accompanying exact checker proves equality at nine distinct integer points. This is a finite polynomial identity, not a heuristic feasibility claim. Multiplication by t gives the original nine-factor normalization. Thus both sharp caps equal 2, improving the previous sufficient cap 4.

## 3. New sharp separated integer cap pair (4,2)

Permit four X shifts in [0,A] and four Y shifts in [0,C]. For any feasible representation, A>=4: Q(x,0)=24(x+1)(x+2)(x+3)(x+4) has positive constant and vanishes at -4. If A<4, all X factors at -4 are strictly negative, and the surviving Y constants are nonnegative, with at least one nonzero. This is impossible. The A84 obstruction gives C>1 independently of A.

Conversely, an explicit unscaled integer representation with A=4 and C=2 is supplied in the `BIV` table in the companion checker: 45 rows, total multiplicity 5095. A row (m,abc,defg) represents m(x+1)(x+a)(x+b)(x+c)(y+d)(y+e)(y+f)(y+g). The full table is verified by 25 distinct grid evaluations and the degree bounds. All entries are nonnegative integers; no solver is needed for replay. Thus (4,2) is the componentwise minimal integer cap pair. The originally failed cap-one bivariate lift is repaired by exactly one unit of minority cap on this profile.

## 4. Sharp real minority cap at majority cap four

For real c>0 set H(u,v)=(1-u)^4(1-v)^4 Q(4u/(1-u),cv/(1-v)). A nonnegative separated real representation with caps (4,c) exists iff all 25 coefficients H_ij are nonnegative. Necessity follows because each transformed linear factor is s+(4-s)u or s+(c-s)v. Conversely, the endpoint products x^i(x+4)^(4-i)y^j(y+c)^(4-j) transform to 4^4 c^4 u^i v^j, so the coefficients construct a representation.

Write q_kl for the matrix entries above. The exact coefficient polynomial is

H_ij(c)=sum_{k<=i,l<=j} q_kl 4^k c^l (-1)^(i-k+j-l) binom(4-k,i-k) binom(4-l,j-l).

Expand each at c=3/2. For all (i,j) except (4,4), every coefficient in powers of c-3/2 is nonnegative (including the identically zero H_40). This is a finite exact binomial-sum check in the accompanying script. For (4,4),

H_44(c)=648 c(733c^3-1531c^2+531c-40).

The Taylor coefficients in ascending order at 3/2 are (-416745/2,722034,2291976,1857816,474984). Thus H_44 is strictly increasing on [3/2,infinity), negative at 3/2 and positive at 2. Its unique zero c_* in that interval is the unique root there of the displayed cubic (approximately 1.6758329394). Feasibility is monotone in c by containment of shift intervals, so negative H_44 at 3/2 also excludes every smaller cap. At c>=c_* all coefficients are nonnegative. This proves an exact sharp real minority-cap threshold for fixed majority cap 4; no claim is made for the full real tradeoff as A increases.

## 5. Scope and reproducibility

Run `python3 problems/skew-fkm-shift-bound/sims/review_separated138.py`. The checker reconstructs cut sums and uses exact integer/rational evaluations; both new integer certificates were discovered by mixed-integer search but the finite identities are proved by exact replay independently of that search. The 25 coefficient signs are exact rational comparisons. A84's Lean arithmetic is not an end-to-end formalization of the cut-lattice theory, and the present review makes no such claim. External priority of the sharper finite caps has not been established. The separated integer cap-one obstruction is confirmed, but general larger-minority-cap representations and the unrestricted ordinary integer ribbon theorem remain open.
