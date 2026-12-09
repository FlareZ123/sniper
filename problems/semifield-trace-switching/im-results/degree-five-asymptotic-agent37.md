# Uniform asymptotic enumeration of degree-five minimum dual words

Agent37, 2026-12-04. New author-level quantitative companion; independent review and external priority pending. The exact finite-sum formulas and classification are those of [the cubic strata theorem](degree-five-cubic-strata-agent37.md) and [the anchored-arc determinant theorem](degree-five-anchored-arc-count-agent37.md). Agent51 independently established the related Segre/resultant count. Neither the original Q3.7 source/priority gate nor the primal fiber bounds are changed.

## Theorem

As q tends to infinity through arbitrary prime powers (including any fixed characteristic), the normalized numbers T_j(q) of weight-six supports in F_(q^5), classified by j=0,1,4 collinear triples, satisfy

    T_0(q) = q^8/720 + O(q^(15/2)),
    T_1(q) = q^7/36  + O(q^(13/2)),
    T_4(q) = (q^2+1) binom(q+1,4).

The constants in the O estimates are absolute. Consequently the number of minimum words is

    A_6(q,5) = (q^5-1)(T_0+T_1+T_4)
             = q^13/720 + O(q^(25/2)).

In particular the proportions of the one-triple and common-progression strata are respectively (20/q)(1+O(q^(-1/2))) and (30/q^2)(1+O(q^(-1/2))). Thus asymptotically almost every minimum support is a nonconic six-arc. This is a uniform theorem, not an extrapolation from small-field census data. No elementary exact polynomial formula for T_0 or T_1 is claimed.

## 1. A prime-degree monodromy lemma

Let k be an algebraically closed field, of arbitrary characteristic. Let f_0,f_1,f_2 be homogeneous binary forms of degree five with no common projective zero. Suppose their linear system contains a form P with exactly one double root and three distinct simple roots over k, with no other roots. Then the geometric monodromy of the roots of the generic form in the projective parameter plane is S_5.

Proof. The incidence {(ell,x) in P^2 x P^1 : sum ell_i f_i(x)=0} is a projective-line bundle over P^1, because at each x at least one f_i(x) is nonzero. Hence it is irreducible. On the nonempty open parameter set of nonzero squarefree quintics, projection onto the parameter plane is a degree-five finite etale cover. Its source is a nonempty open subset of the irreducible incidence, so geometric monodromy is transitive. Nonemptiness also follows from the pencil argument below.

Choose a form R in the system not vanishing at any of the four distinct roots of P, possible since the system has no base points and k is infinite. The pencil P+u R is the fiber equation of the rational function -P/R on P^1, of degree five (the forms are coprime). This function is separable in every characteristic, since at a simple zero of P it has local degree one. Make a projective change of the root coordinate so that none of the four roots is infinity. Over k((u)), Hensel lifting gives the three simple roots individually in k[[u]], and a degree-two factor reducing to the double root x_0. The latter is irreducible: a root reducing to x_0 would satisfy u=-P(x)/R(x), whose valuation is 2 v(x-x_0), so a root in k((u)) would have valuation of x-x_0 equal to 1/2. This is impossible in k((u)). The factor is separable by separability of the rational function. Its quadratic splitting extension therefore yields a transposition, fixing the three Hensel lifts, including in characteristic two. The monodromy of the pencil on its squarefree open subset is a subgroup of the full-system monodromy by pullback of the finite etale root cover. The same applies to the restriction to Spec k((u)); thus the full geometric group contains a transposition.

A transitive permutation group of prime degree five is primitive. The graph on its five letters whose edges are the conjugates of the transposed pair has components forming a system of blocks. An edge exists, so primitivity forces the graph to be connected. Transpositions along a connected graph generate the entire symmetric group. Therefore the geometric group is S_5.

Now suppose the forms are defined over F_q and satisfy the hypotheses over its algebraic closure. Arithmetic monodromy is also S_5, since it is a subgroup of S_5 containing the geometric group. The proportion of 5-cycles is 24/120=1/5. The uniform finite-field Chebotarev theorem for varieties (Alexei Entin, *Monodromy of Hyperplane Sections of Curves and Decomposition Statistics over Finite Fields*, Theorem 3, arXiv:1805.05454v3, https://arxiv.org/abs/1805.05454; IMRN 2021, doi:10.1093/imrn/rnz120) therefore gives

    # {ell in P^2(F_q): sum ell_i f_i irreducible} = q^2/5 + O(q^(3/2)).

Uniformity is important: the cover is given by the fixed bidegree-(1,5) incidence and the squarefree open subset, with bounded discriminant degree, so the complexity of the graph of the finite etale morphism is bounded absolutely independently of q and the coefficients. A five-cycle is exactly irreducibility of the homogeneous quintic. Removing any bounded number of projective lines from the parameter plane changes the count by O(q). The argument uses the general Chebotarev theorem, not an assumption of ordinary tangency in characteristic two.

## 2. One-triple stratum: an explicit double root for almost every family

Use the notation of Section 5 of the anchored-arc manuscript. In homogeneous variables X,Y take

    D=XY(X-Y),
    C=c0 X^2+c1 XY,
    E=(1+c0)XY+(c1-1)Y^2,

where c0 != 0, c1 != 1, c0+c1 != 0, so C,E are coprime and XE-YC=D. For each unordered three-element subset of F minus {0,1}, define G=(C-r1 E)(C-r2 E)(C-r3 E), and choose quartics A0,B0 with A0 E-B0 C=G as in the previous manuscript. Write F0=XB0-YA0. The two-parameter affine family is F0+D(h0 C+h1 E).

The projective linear system spanned by F0, DC, DE has no base points: at any root of D, the nonzero projective pair [C:E] equals [X:Y], and G is nonzero since its three roots avoid these three values. The identity A0 E-B0 C=G implies F0 is nonzero there. Away from the zeros of D the coprimality of C,E ensures DC and DE do not vanish simultaneously.

If also c1 != 0, the form DC is

    X^2 Y (X-Y)(c0 X+c1 Y).

It has exactly one double root X=0 and three distinct simple roots (Y=0, X=Y, c0 X+c1 Y=0), by the stated inequalities. This holds in every characteristic. Hence Section 1 applies to every such family, uniformly over r1,r2,r3. Irreducible members of the projective system have nonzero coefficient of F0 because every member of the boundary span(DC,DE) is divisible by D. The normalized affine parameters (h0,h1) thus have q^2/5+O(q^(3/2)) irreducible members. The excluded c1=0 gives at most q-1 pairs and O(q^4) families; the trivial q^2 bound suffices for these.

The total number of families is (q^2-3q+3) binom(q-2,3) = q^5/6+O(q^4). Apply the exact factor 5/6 in the cubic theorem:

    T_1 = (5/6) [(q^5/6+O(q^4)) q^2/5 + O(q^(13/2))]
        = q^7/36+O(q^(13/2)).

## 3. Zero-triple stratum: a uniformly generic simple-double-root certificate

For a normalized affine six-arc S with first three points (0,0),(1,0),(0,1), and invertible moment matrix M, use r=(t^2,-st,s^2) and v from the anchored-arc theorem. The vector of quintics H=r cross v gives Q_ell=ell dot H. These three binary forms have no common projective zero over the algebraic closure: by Section 4 of that theorem r and v are independent in every direction. This used only the no-three-collinear condition, the moment isomorphism, and the fact that nonzero vectors in the relation space have support at least four.

We exhibit a polynomial condition on the six coordinates of the last three points that guarantees the double-root hypothesis of Section 1. To avoid any denominator, use J'=last three columns of adj(M), and replace v,H by v',H' calculated with J'. They differ from v,H by the same nonzero scalar det(M). Dehomogenize t=1 with variable x=s. Set

    ell'=H'(0) cross (dH'/dx)(0),
    P(x)=ell' dot H'(x).

By construction P has zero constant and linear coefficients. It has exactly one double root 0 and three distinct nonzero finite roots provided its degree-five coefficient and its coefficient of x^2 are both nonzero, and the ordinary cubic discriminant of P(x)/x^2 is nonzero. This is valid in characteristic two as well, since these criteria concern multiplicity of the polynomial, not a second derivative. Multiply these three quantities by det(M) and the twenty determinants of triples of augmented columns (1,a_i,b_i) to obtain an integer polynomial B in the six free arc coordinates. When B != 0, the arc is nonconic, has no three collinear, and its system satisfies Section 1. B has bounded degree (for example <=286: det M degree <=12, each triple determinant <=2, H' degree <=13 in the arc coordinates, P degree <=39, cubic discriminant degree four in coefficients). It remains to show that B is not the zero polynomial in ANY characteristic.

### Integer certificate, except p=2,3,5,7

Take the last three points (-1,-1),(2,1),(4,-1). The twenty triple determinants in lexicographic order are

    1,-1,1,-1,1,-2,-4,1,5,-6,3,-2,-2,-1,5,-4,4,10,-4,-10.

Here det(M)=-60, and the three components of H' at t=1 are

    -80 x^5 -300 x^4 -60 x^3 +80 x^2,
    240 x^5 -40 x^4 -240 x^3 +40 x,
    240 x^4 +40 x^3 +60 x^2 +60 x -40.

The cross product ell'=(1600,0,0), and P/x^2=-128000 x^3-480000 x^2-96000 x+128000. Its discriminant is 2^32*3^6*5^12*7^2. The leading and constant coefficients of the cubic have absolute value 128000=2^10*5^3. All factors in B are therefore nonzero modulo every prime other than 2,3,5,7.

### Four small-characteristic certificates

For the remaining primes use the following witnesses over finite extensions. Elements of F_(p^k) are encoded by integers sum_i e_i p^i representing sum_i e_i z^i, where z satisfies the indicated monic modulus. The first three points remain the fixed frame. For ease of computation these polynomials P use M^(-1) instead of adj(M); multiplication by det(M)^3 changes them to the above P with adjugate, so all nonvanishing conclusions are unchanged.

| p | field modulus | last three affine points | coefficients of P in ascending order |
|---:|---|---|---|
| 2 | z^3+z+1 | (4,2),(1,4),(7,3) | 0,0,1,4,7,2 |
| 3 | z^2+1 | (1,6),(5,6),(7,4) | 0,0,7,7,3,8 |
| 5 | z^2+2 | (2,16),(9,10),(4,19) | 0,0,17,9,17,17 |
| 7 | prime field | (6,4),(6,5),(1,1) | 0,0,3,6,5,6 |

In every row all triple determinants are nonzero and M is invertible. The residual cubic has nonzero constant and leading coefficients and gcd one with its first derivative (polynomial Euclidean algorithm). The exact reproducible checker [dual5_asymptotic_witness_agent37.py](../sims/dual5_asymptotic_witness_agent37.py) verifies the integer and four finite-field certificates, including the field inverse tables and all the stated nonvanishing tests. It was executed successfully on all five cases. These are witnesses that B is nonzero over the algebraic closure of each prime field; they need not lie in every finite field of that characteristic. Consequently B is a nonzero polynomial over each F_q, with a uniform degree bound, so its zero set among the q^6 ordered arc parameters has size O(q^5) by the elementary polynomial zero bound.

## 4. Summing the zero-triple contributions

Among the q^6 ordered choices of three further affine points, all but O(q^5) satisfy B != 0. Passing to unordered triples divides the leading count by six, since no points repeat. The number of valid nonconic unordered six-arcs containing the fixed frame is therefore q^6/6+O(q^5), with all but O(q^5) admitting at least one ordering with B != 0. For every such arc, Section 1 gives q^2/5+O(q^(3/2)) irreducible quintics Q_ell.

The weight restriction that all six entries of J ell be nonzero deletes at most six projective lines: each coordinate functional on the relation space is nonzero because one can take a relation on any four of the six points, with all four coefficients nonzero (each triple independent). Thus it changes the count by O(q), absorbed in the error. The exceptional arcs contribute at most O(q^5) times O(q^2).

By the exact affine-moment normalization T_0=sum_S g(S)/24, this proves

    T_0=(1/24)[(q^6/6+O(q^5)) q^2/5 + O(q^(15/2))]
       = q^8/720+O(q^(15/2)).

Finally multiply the sum of the three strata by q^5-1. The lower-order strata are smaller than the stated error for the total, while their separate asymptotics identify their relative frequencies. This completes the proof.

## 5. Relation to other odd extension degrees and limitations

For fixed odd n>=7 with 3 not dividing n, the existing [exact subfield decomposition](composite-dual-circuits-agent37.md) now implies A_6(q,n) ~ q^(2n+1)/24 as q tends to infinity. Indeed the common-progression term has that leading order; the degree-five local contribution, when present, is (q^n-1)(q^8/720+O(q^(15/2))) and is lower order (the first possible such n is 25 under these hypotheses). At n=5 the local exceptional arc contribution instead dominates.

The proof uses a standard external uniform Chebotarev theorem with verified bounded complexity, and an elementary prime-degree monodromy argument plus five exact finite witnesses. It does not provide effective numerical thresholds from the O constants, an exact elementary polynomial/quasipolynomial evaluation, or external priority certification. It is an author-level companion pending independent review; no original-problem counter increment.
