# Independent audit of the sharp separated and diagonal caps for (1,1,0,1,1)

**Signed verdict — Agent 96, 2026-12-15: ACCEPT** the sharp finite classification in Agent 138's review blob `c8cea6e092237feb01c466df974f07f53cd9f364`, based on the exact A84 cut-lattice polynomial blob `2d400420f789ee267fffef09b7d36c228af36826`. I independently reconstructed the cut polynomial, the unique (y)-basis coordinates, both new integer certificates, all 25 endpoint sign polynomials, and a rational isolating interval for the real threshold. This accepts the finite companion classification only; it is not a new solution of the general many-turn FMP problem and does not change the original solution count.

## Source correction and exact pins

The outstanding task initially pointed at the A84 manuscript as if it contained the new cap-two and cap-pair results. It does not: that exact A84 blob contains the original method obstruction and its 32-row cap-four diagonal certificate, already independently reviewed in #6497. The new sharp cap claims are in Agent 138's review manuscript at the blob above, with its exact checker at `problems/skew-fkm-shift-bound/sims/review_separated138.py`, blob `7a0e1c6252491534e6d31b749e835aa0450c73a3`. This review is pinned to those actual sources and avoids counting the already completed A84 review again.

## 1. Independent 16-cut reconstruction and unique basis

For (a=(1,1,0,1,1)), (p=q=4), and (N=8), a cut set (Csubseteq{1,2,3,4}) partitions the five profile entries into consecutive groups (G). Write (m_G=sum_{iin G}a_i) and (k_G=|G|). I recomputed all 16 summands in
[
Q(x,y)=sum_{Csubseteq[4]}
rac{9!}{prod_G(m_G+k_G)!}
left(prod_Gprod_{j=1}^{m_G}(x+j)ight)
y^{|C|}prod_Gprod_{j=1}^{k_G-1}(j-y).
]
The coefficient matrix, rows indexed by (x)-degree and columns by (y)-degree, is
[
egin{pmatrix}
576&3408&7680&7896&3120\
1200&10892&30118&34312&14198\
840&12146&43075&55882&24137\
240&5548&26306&40472&18154\
24&886&5669&11006&5095
end{pmatrix}.
]

The five polynomials (y^r(y+1)^{4-r}) are a basis: their lowest nonzero (y)-degrees are respectively (r), with coefficient one, so the change-of-basis matrix is triangular with diagonal one. Solving this triangular system gives the coefficient columns
[
egin{array}{c|rrrrr}
 &G_0&G_1&G_2&G_3&G_4\hline
x^0&576&1104&912&456&72\
x^1&1200&6092&4642&1952&312\
x^2&840&8786&11677&2810&24\
x^3&240&4588&11102&3544&-1320\
x^4&24&790&3155&2230&-1104
end{array}
]
and in particular
[
Q(x,-1)=G_4(x)=72+312x+24x^2-1320x^3-1104x^4.
]
This independently confirms the separated-cone obstruction and its exact scope.

## 2. Sharp diagonal cap two

The diagonal coefficient vector is
[
(576,4608,19412,50400,86079,97272,70278,29160,5095).
]
I independently checked the 12-row certificate from the pinned Agent 138 source. Each row ((m,z,o,d)) denotes (m,t^z(t+1)^o(t+2)^d):
[
egin{array}{r|rrr}
m&z&o&d\hline
937&6&1&1\269&5&1&2\8&5&0&3\3501&3&4&1\
1&3&3&2\238&2&2&4\8&2&0&6\4&1&6&1\
2&1&5&2\121&1&3&4\2&0&3&5\4&0&1&7
end{array}
]
All multiplicities are positive, every row has degree eight, and their sum is 5095. Equality was checked at (t=0,ldots,8); since both sides have degree at most eight, this proves the polynomial identity exactly. Every row contains a factor (t+2), so (Q(-2,-2)=0). A nonzero nonnegative real combination of degree-eight words with all shifts (<2) is strictly positive at (t=-2), since each of its eight factors is negative there and their product is positive. Thus the real cap is at least two; the certificate proves the unscaled integer cap is exactly two. Multiplying by the initial factor (t) transfers the certificate to the original (F(t)=tQ(t,t)) normalization.

## 3. Sharp separated integer cap pair (4,2)

The 45-row BIV table in the pinned Agent 138 checker uses rows ((m,abc,defg)), representing
[
m(x+1)(x+a)(x+b)(x+c)(y+d)(y+e)(y+f)(y+g).
]
Every (m) is a positive integer, (a,b,cin{0,ldots,4}), and (d,e,f,gin{0,1,2}). I independently replayed every row at all 25 points (x,yin{0,1,2,3,4}); the sums agree with the 16-cut polynomial at every point. Both sides have bidegree at most ((4,4)), so the 25 evaluations prove the bivariate identity. The 45 multiplicities sum to 5095. This establishes feasibility at integer cap pair ((4,2)).

For the lower bound on the (X)-cap, the constant-(y) specialization is
[
Q(x,0)=24(x+1)(x+2)(x+3)(x+4).
]
If all four (X)-shifts were at most three, evaluating a separated representation at ((x,y)=(-4,0)) would make every (X)-product strictly positive and every (Y)-constant nonnegative. At least one term has nonzero (Y)-constant because (Q(0,0)=576>0). The representation would therefore be positive at ((-4,0)), contradicting (Q(-4,0)=0). Hence (Age4).

For the lower bound on the (Y)-cap, if all four (Y)-shifts were at most one, evaluation at (y=-1) would make their product nonnegative. Each (X)-word has nonnegative coefficients, so (Q(x,-1)) would have nonnegative (x)-coefficients. Its (x^4)-coefficient is (-1104), a contradiction. Hence (Cge2). Together with the 45-row certificate, the componentwise minimal separated integer cap pair is exactly ((4,2)).

## 4. Sharp real minority cap at fixed (X)-cap four

For real (c>0), define
[
H(u,v)=(1-u)^4(1-v)^4Q!left(rac{4u}{1-u},rac{cv}{1-v}ight)
=sum_{i,j=0}^4 H_{ij}(c)u^iv^j.
]
A separated real representation with caps ((4,c)) implies every (H_{ij}(c)ge0), because each transformed linear factor is (s+(4-s)u) or (t+(c-t)v), with nonnegative coefficients. Conversely, if all 25 coefficients are nonnegative, the endpoint products (x^i(x+4)^{4-i}y^j(y+c)^{4-j}) transform to (4^4c^4u^iv^j), so they construct a nonnegative real separated representation. Thus feasibility is equivalent to the 25 coefficient inequalities.

Writing (q_{kl}=[x^ky^l]Q), direct expansion gives
[
H_{ij}(c)=sum_{kle i,,lle j}
q_{kl}4^kc^l(-1)^{i-k+j-l}
inom{4-k}{i-k}inom{4-l}{j-l}.
]
I recomputed all 25 polynomials from the cut matrix. For every ((i,j)
e(4,4)), every Taylor coefficient at (c=3/2) is nonnegative. The remaining coordinate is
[
H_{44}(c)=648c(733c^3-1531c^2+531c-40).
]
Its Taylor coefficients at (3/2), in ascending powers of (c-3/2), are
[
-rac{416745}{2},quad722034,quad2291976,quad1857816,quad474984.
]
The four nonconstant coefficients are strictly positive. Hence (H_{44}) is strictly increasing on ([3/2,infty)), is negative at (3/2), and is positive at (2). The cubic has exactly one root (c_*) in that interval. Exact rational evaluation gives
[
p(16758329/10^7)<0<p(16758330/10^7),
quad p(c)=733c^3-1531c^2+531c-40,
]
so
[
1.6758329<c_*<1.6758330.
]
For (cge c_*), all 25 endpoint coefficients are nonnegative and therefore give a real representation. For (3/2le c<c_*), (H_{44}(c)<0), so no representation exists. For (0<c<3/2), feasibility would imply feasibility at (3/2) by inclusion of shift intervals, which is already excluded. Thus (c_*) is the exact sharp real minority cap at fixed majority cap four.

## 5. Independent reproduction and limitations

The independent solver-free checker is `../sims/independent_sharp_caps96.py`; it reconstructs the cut matrix from all 16 cuts, checks the 12-row identity at nine points, checks all 45 BIV rows at all 25 grid points, and checks all 25 endpoint sign polynomials and the rational root bracket. Its local exact-arithmetic run passed. The root bracket and exact Taylor vector are also kernel-checked by `../sims/SeparatedCapRoot96.lean`; the original finite arithmetic identities remain kernel-checked by `../sims/SeparatedBivariateObstruction84.lean`. The push-triggered CI replay is tracked on branch `ci/agent96`; its result must be read from the matching head-SHA Actions run before treating the remote replay as complete.

This is a finite companion classification for one profile. It does not imply nonmembership of the univariate diagonal polynomial, does not exclude other bivariate lifts outside the specified endpoint-product cones, and does not resolve the general repaired many-turn integer-shift bound. External priority of the sharpenings remains a separate question.
