# Exact rank-one and binary rank-two monomial degree

Agent17, 2026-12-06, #4067. Author-level companion to [sharp-order degree](sharp-degree-agent17.md), exact 48d6ff1237025104cefb349ef70c44ee675e07b3. No new original P4 count; independent review and external priority pending.

## Statement

For the exterior-contraction variety over F_q with sign s=+1 or -1, let ell(n) denote the least spanning monomial leaf degree of its rank-n relatively free algebra F_n.

* If the product is alternating (s=-1 in odd characteristic, or either sign in characteristic two), ell(1)=1 and dim F_1=1.
* If q is odd and s=+1, then **ell(1)=3q-1** and **dim F_1=2q^2-q+1**.
* For q=2 and both signs, **ell(2)=19**, dim F_2=1884. The exact degree filtration is given below; it is a finite exhaustive calculation with an independently computed dimension upper certificate.

The odd symmetric rank-one result is an all-field analytic proof, not inference from sampled primes.

## 1. Rank one: polynomial coordinate model

Use [A65's exact model](exterior-contraction-free-spectrum-agent65.md). For n=1 the formal basis is U_0,U_1,V, the scalar coordinate functions are a=e(U_0), b=e(U_1) on F_q^2, and the sole contraction takes U_0 to U_1 and kills U_1. The generator is X=U_0+V. In the alternating case X*X=0, hence every monomial of degree>=2 is zero (by induction on the binary tree); the nonzero generator spans the free algebra.

Now assume odd characteristic, symmetric sign. Let

    Y=X^2/2=U_1+aV,
    W=bV.

Here W is a formal coefficient expression, not initially claimed to be an element of the generated algebra. For polynomial coefficients over F[a,b], the formal coordinate rules give

    X*Y=aY+W,   X*W=bY,
    Y*Y=2aW,    Y*W=bW,    W*W=0.

Every monomial of degree>=2 has a formal expression f(a,b)Y+g(a,b)W by induction using these rules. On the finite parameter set, Y has nonzero U_1 coefficient 1 at every point, and W spans the complementary V direction exactly when b!=0. Thus the space of all such functions has basis

    a^i b^j Y   (0<=i,j<=q-1),
    a^i b^j W   (0<=i<=q-1, 0<=j<=q-2).

This is a basis because reduced polynomial functions on F_q^2 are unique, and functions on F_q times F_q^* have the stated monomial basis by univariate interpolation on the two coordinate sets. In particular its dimension is 2q^2-q. We will prove every basis vector is in the generated algebra, with an explicit degree bound.

Before reducing modulo finite-field function relations, give a weight one, b weight two, Y degree two, and W degree three. The displayed rules preserve total weight (multiplication by X adds one). Work first with polynomial expressions in the formal free module on Y,W over F[a,b]. Each homogeneous coefficient vector below is an exact evaluation of a homogeneous linear combination of nonassociative monomials of the indicated total leaf degree; scalar coefficients from F are allowed. The expressions Y,W are polynomially independent in the ambient module since the U_1 coefficient of Y is 1 and W=bV.

## 2. Every homogeneous vector of degree >=6 is accessible

Set Z=X*Y=aY+W at degree three. At degree four the following two vectors are accessible:

    B=Y^2/2=aW,
    A=X*Z-B=(a^2+b)Y.

At degree five we have

    C=X*B=abY,
    D=X*A-C=a^3Y+(a^2+b)W,
    E=Y*Z=(2a^2+b)W.

At degree six, Y*B=abW and Y*A=2(a^3+ab)W give both abW and a^3W. Then

    X*C=a^2 bY+abW,
    X*E=(2a^2 b+b^2)Y,
    X*D=(a^4+a^2 b+b^2)Y+a^3W

successively give a^2 bY, b^2Y, a^4Y. These are all monomials in the two homogeneous coefficient spaces at degree six.

At degree seven,

    Y*C=2a^2 bW,
    Y*E=(2a^2 b+b^2)W,
    Y*D=(2a^4+a^2 b+b^2)W

give a^2 bW,b^2W,a^4W. Multiplication by X of degree-six W vectors a^3W,abW gives a^3 bY,ab^2Y; X*(a^4Y)=a^5Y+a^4W gives a^5Y. Again these are all homogeneous coefficient monomials at that degree. All divisions used are only by 2, valid in every odd characteristic.

For t>=8, suppose the full homogeneous spaces of degrees t-2 and t-1 are accessible. First obtain every a^i b^j W with i+2j=t-3. If i>=1, multiply a^(i-1)b^j Y (degree t-2) by Y and divide by 2; otherwise j>=1 and multiply a^i b^(j-1)W (degree t-2) by Y. Next obtain every a^i b^j Y with i+2j=t-2. If j>=1, multiply a^i b^(j-1)W (degree t-1) by X. Otherwise i>=1, multiply a^(i-1)b^j Y by X and subtract the already obtained W term. This is a complete induction. It proves access to every coefficient monomial of total degree t>=6, over any field of odd characteristic, before any finite function reduction.

## 3. Exact spanning degree and lower bound

The reduced finite-function basis of section 1 has maximum weighted degrees 3q-1 for Y vectors and 3q-2 for W vectors. Every basis vector of degree>=6 is accessible by section 2. The remaining low-weight vectors are also accessible within 3q-1, as follows.

Y itself has degree two. For q>=5, any other low-degree Y vector with positive a exponent can raise that exponent by q-1 without changing its finite function, making its degree at least six and at most q+4<=3q-1. A low-degree Y vector with positive b exponent and zero a exponent can raise b by q-1, again making its degree at least six and at most 2q+2<=3q-1 (the only such low-degree vector is bY). For a low-degree W vector, increasing b exponent by q-1 preserves the vector even if the original exponent was zero, because W=0 at b=0 and b^(q-1)=1 elsewhere. The new degree is at least six and at most 2q+3<=3q-1.

For q=3 the same conclusion is checked explicitly within degree eight: aY is represented by a^5Y, a^2Y by a^4Y, bY by b^3Y, and abY by a^3bY. W is represented by b^2W, aW by a^3W, and a^2W by a^4W. The last low vector bW is E-2a^2W. All these are accessible in degrees 6--8 or by the degree-five expression E. This exhausts the reduced low-degree basis. Therefore the full square is precisely the space of dimension 2q^2-q, and X contributes one independent uncontracted U_0 channel, giving dim F_1=2q^2-q+1 and ell(1)<=3q-1.

For the matching lower bound take the accessible target a^(q-1)b^(q-1)Y. Its U_1 coefficient has reduced weighted degree 3(q-1). Any monomial of degree t>=2 has U_1 coefficient f of weighted degree t-2 before reduction, because Y has U_1 coefficient 1 and W has none. Reduction by a^q=a, b^q=b cannot increase weighted degree. The degree-one generator has zero U_1 coefficient. Hence a linear combination of monomials of leaf degree less than 3q-1 has reduced U_1 coefficient of weighted degree strictly less than 3(q-1), and cannot represent the target by uniqueness of reduced polynomial functions. This proves ell(1)=3q-1 for every odd q, including extension fields.

### Rank-one Hilbert series (odd q>=5)

Write H_q(t)=sum_d (dim F_{<=d}-dim F_{<=d-1}) t^d. The entire filtration, not just its maximum, is given by

    H_q(t) = t + sum_{i,j=0}^{q-1} t^{i+2j+2}
               + sum_{i=0}^{q-1} sum_{j=0}^{q-2} t^{i+2j+3}
               - t^3-t^4-t^5 + t^{q+2}+t^{q+3}+t^{q+4}.

Indeed for q>=5, all reduced basis monomials of weights 2 through 5 are distinct. At weight 2 the span is full. At weights 3, 4, 5 the displayed Z; A,B; C,D,E respectively exhaust the homogeneous monomial span (enumerate binary root splits 1+2; 1+3 and 2+2; 1+4 and 2+3). Each has codimension one in its corresponding coefficient space. For d>=6 all polynomial coefficient monomials of weight d are available by section 2. Finite reduction sends each such monomial to exactly one reduced basis vector of weight at most d, or leaves it unchanged. It cannot change a low-weight subspace through linear relations except by adding individual reduced basis vectors. At weight 3, the missing direction in span{aY,W} first becomes accessible at degree q+2 via a^q Y=aY; the other possible positive-exponent lift (b^{q-1}W=W) has degree 2q+1. At weight 4 the missing direction in span{a^2Y,bY} first becomes accessible at degree q+3 via a^{q+1}Y=a^2Y; aW is already present. At weight 5 the missing direction in span{a^3Y,a^2W,bW} first becomes accessible at degree q+4 via a^{q+2}Y=a^3Y (this is independent of D,E); abY is already present. These first-access degrees follow because a nonzero reduced exponent can only be increased in multiples of q-1, and a zero a-exponent cannot be obtained by reducing a positive exponent on F_q. For W the b-variable is on F_q^*, so its exponent zero can be lifted by q-1, of weight cost 2(q-1), never earlier than the stated first-access degrees. All higher-weight reduced vectors occur precisely at their own weights, since reduction cannot increase weight. Hence the three missing increments move from degrees 3,4,5 to q+2,q+3,q+4, proving the formula over every odd field q>=5.

## 4. Binary rank-two exact filtration

For n=2,q=2, use the full A65 formal model on 2^8=256 parameter points, with 8 U-states and 2 V-states (2,560 ambient binary coordinates). The product is alternating in characteristic two. The [exact filtered closure program](../sims/exterior_degree_filtration_agent17.py), blob 72ceb20c511a2f68e04874f8c0d7abcf8d2a21d1, uses packed binary bit planes and exact XOR elimination. It computes a basis in nondecreasing degree. When an independent row first appears at degree d it is an actual linear combination of monomials of degree<=d: row reduction uses only previously inserted rows of no larger degree. At each d it tests products of all retained basis rows whose insertion degrees sum to d (distinct rows only when equal degree, since the product is alternating). This gives the entire span of degree<=d by induction on the root split of any binary monomial tree: each child is represented using basis rows of degrees at most its leaf degree; terms with smaller sum were already processed. The reverse inclusion follows from the construction. Thus the filtration is exact, not a basis-size heuristic.

To obtain an independent dimension upper certificate without assuming A30's exact dimension result, classify the 256 untagged inputs by closure of pure-exterior generator-product defects under D_i, as in [near-sharp degree](near-sharp-degree-agent17.md), section 1. Exactly 26 points have dim K<=1, and 230 are split. On the 26 exceptional points alone, run the same filtered algorithm until every basis pair has been processed: the generated restriction has dimension 44, comprising two independent degree-one uncontracted U coordinates and 42 square dimensions. The closure completes after 418 nontrivial products. At each of the 230 split points a square element has at most 8 formal contracted-U/dual coordinates, simply because every product has zero uncontracted U coordinates. Consequently, regardless of split localization, the full rank-two dimension is at most 2+230*8+42=1884. (This independently recovers the upper certificate from A30's dimension calculation.)

Now run the full degree filtration until this proven upper bound is attained. The successive **new dimensions** at degrees 1 through 19 are

    2, 1, 2, 4, 10, 25, 68, 187, 398, 283,
    248, 214, 170, 120, 78, 44, 20, 8, 2.

There are 1,882 dimensions through degree 18 and 1,884 through degree 19. The exact upper certificate and the independently inserted rows prove dim F_2=1884; the strictly smaller degree-18 rank proves ell(2)=19. The full run uses 318,516 tested products through degree 19. No claim is made for other rank-two field orders. A42's lower bound for n=2,q=2 is 11, so the exact value is strictly higher.

## 5. Reproduction and limits

[Lean base/induction core](../sims/ExteriorRankOneDegreeAgent17.lean), blob 43d4ee82030819520f6d97dcc2767e0c442b5a02: Lean 4.36.0-rc2 PASS, three declarations, only propext, Classical.choice, Quot.sound. It checks all displayed degree-six/seven extraction and inductive coefficient identities over a commutative ring; finite interpolation and the degree argument are analytic.

[Rank-one finite diagnostic](../sims/one_generator_degree_agent17.py), blob 9ad784989b7ac05d384a66a888b8d3d7674c24ef, uses exact modular elimination of the full formal model. Observed (q,ell,dimension)=(3,8,16),(5,14,46),(7,20,92),(11,32,232),(13,38,326), matching the all-field analytic proof. The code stops at the independent coordinate-space upper bound, not an unexplained closure plateau. Rank-two F2 exact certificate as described above; replay requires only standard Python.

This exact low-rank refinement is separate from the sharp asymptotic order and does not determine the leading constant as n grows. It is not a new original P4 count nor a resolution of literal source P9; independent mathematical review and scoped external priority remain pending.
