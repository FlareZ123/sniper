# Exact trace holes for the sixth cyclotomic factor

Let q be any prime power, E=F_(q^6), K=F_(q^3), n0=q^2-q+1, and H=mu_(n0)(E). For b in E^*, call bH a trace hole if it contains no element of absolute trace zero to F_q.

**Theorem.** In even characteristic there are no trace holes. In odd characteristic, put u=b^n0. Then bH is a trace hole if and only if

    u belongs to K,
    Tr_(K/F_q)(u)=0,
    Delta=u^2-u^q u^(q^2) is a nonzero square in F_q.

Consequently, the number of trace-hole cosets modulo F_q^*H is
- 0 if q is even;
- q if q is a power of 3;
- (q-1)/2 if q is odd and q=1 mod 3;
- (q+1)/2 if q is odd and q=2 mod 3.

In particular h_q(n0)=0 for odd q and h_q(n0)=1 for even q. For every divisor d of q+1, the stronger classification is

    h_q(d n0)=0  iff  q is odd and d<=2.

For odd q, all divisors of (q-1)n0 also have h_q=0. The assertions concern specific infinite families of the original zero-classification problem, not its complete solution.

## 1. Torus and trace curve

Consider the algebraic torus over F_q obtained as the simultaneous kernel of the norms from E to F_(q^3) and to F_(q^2), viewed by restriction of scalars. Over an algebraic closure, use six conjugate coordinates X_i (i mod 6), with relations X_i X_(i+3)=1 and X_0 X_2 X_4=X_1 X_3 X_5=1. It is a two-dimensional split torus over the closure, parametrized by

    (X_0,...,X_5)=(X,Y,Y/X,1/X,1/Y,X/Y).

Its F_q-points are exactly H: the norm exponents are (q+1)n0 and (q^2+q+1)n0, and the two multipliers are coprime. Equivalently a rational point has Y=X^q and X^(q^2)=Y/X. Frobenius cyclically permutes the six conjugate coordinates (the direction of the permutation depends on the action convention).

Write b_i=b^(q^i). The trace-zero curve for b is the F_q-defined equation sum b_i X_i=0. Multiplying by XY gives the plane cubic

    f=b_0 X^2 Y+b_1 X Y^2+b_2 Y^2+b_3 Y+b_4 X+b_5 X^2.

All six displayed coefficients are nonzero and the central XY term is absent.

If the Laurent polynomial is absolutely irreducible, its smooth projective normalization over F_q is geometrically irreducible of genus at most 1 (over the closure it is birational to an integral plane cubic). The Hasse-Weil bound gives at least q+1-2 sqrt(q)>0 F_q-rational points. At any such point the valuations of the six coordinate functions are equal, because Frobenius permutes them and fixes the point; the relation X_i X_(i+3)=1 forces the common valuation to be zero. Thus every rational point of the normalization lies in the torus in the sense that all six functions evaluate to nonzero finite values. Its image is a rational point of the trace-zero curve. This rules out a hole in the absolutely irreducible case, including singular cubics.

## 2. Exhaustive reducible-factor shapes

The Newton polygon of f is a hexagon with six edges of primitive lattice length 1; subtracting the exponent (1,1) gives the convex hull of (1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1). Newton polygons multiply by Minkowski addition, since extreme face polynomials multiply nontrivially in a domain. Each edge length in a given primitive direction adds, so a factor can use only a subset of the six edges, with no repetitions. A segment contributes a pair of opposite edges. The Frobenius action on the exponent lattice cycles the six edge directions and the three unoriented segment directions, since it is induced by cycling the six X_i above.

If any nonmonomial irreducible factor has a segment polygon, Frobenius forces segments in all three unoriented directions. They use all six edges, and each is a primitive binomial. Thus f has, up to a nonzero scalar, the form

    (X+A)(Y+B)(Y+C X)

with A,B,C nonzero. (The segment directions and overall translation fix these factors; both sides have the displayed hexagon.) Its XY coefficient is B+AC, so B=-AC. All three binomial curves meet at the unique torus point (X,Y)=(-A,AC). The factor set and hence their unique common point are Frobenius-stable, so this is a rational trace-zero point.

Otherwise every nonmonomial factor has a polygon with at least three edges. Reducibility then forces exactly two triangles using three edges each. The only three-edge subsets whose directed primitive edge vectors sum to zero are the alternating triples: the six primitive vectors are cyclically (-1,1),(-1,0),(0,-1),(1,-1),(1,0),(0,1), and direct addition verifies the assertion. The triangles are unimodular, so have no extra lattice points. Their translated product is necessarily

    f=(X+B Y+C)(D XY+E X+F Y)

with five nonzero constants (we absorb a scalar into the second factor). Comparing the six boundary coefficients forces

    D=b_0, B=b_1/b_0, E=b_5, C=b_4/b_5, F=b_0 b_2/b_1,

and requires b_0 b_2 b_4=b_1 b_3 b_5. The latter is equivalent to u=b_0 b_2/b_1=b^n0 lying in K, since u^(q^3)=b_3 b_5/b_4. If this condition holds, write w=u^q=b_0 b_4/b_5 and v=u^(q^2)=b_1 b_5/b_0. The missing XY coefficient is exactly F+BE+CD=u+v+w. Hence the triangle case is equivalent to u in K with Tr(u)=0. These factors are irreducible in the Laurent ring (their triangles are indecomposable), and the previous cases exhaust all possible factorizations.

## 3. Rational points in the triangle case

Work with actual elements x=bX and y=x^q=b^q Y. Since x^n0=u, successive conjugates of x are

    x, y, uy/x, uw/x, vw/y, vx/y.

The numerator of the trace, after multiplication by xy, factors as

    xy Tr(x) = (x+y+w)(xy+v x+u y).

Indeed expansion gives the six terms above, plus the central coefficient u+v+w=0. Also (x+y+w)^q=(xy+v x+u y)/x, so at rational torus points trace zero is equivalent to x+y+w=0. Thus y=u+v-x. Substituting into the second factor gives

    (x-v)^2=Delta,   Delta=u^2-vw.

The trace-zero relation shows Delta equals v^2-uw and w^2-uv as well (subtract the expressions and factor u+v+w); hence Delta lies in F_q. Write x=v+s, y=u-s. The relation y=x^q requires s^q=-s.

Conversely, if s in F_(q^2) satisfies s^2=Delta and s^q=-s, take x=v+s and y=u-s. Both are nonzero: vanishing would force uw=0 or vw=0 by the equal expressions for Delta. Then x^q=y and y^q=w+s=uy/x; the last equality follows from (w+s)(v+s)=u(u-s). It follows that x^(q^2-q+1)=u=b^n0 and therefore x is in bH. Its trace is zero.

In odd characteristic, such s exists precisely if Delta is zero or a nonsquare in F_q: a nonzero square has both roots in F_q and neither is negated by Frobenius, whereas a nonsquare has the two conjugate roots in F_(q^2). In even characteristic the unique square root of Delta belongs to F_q, so automatically s^q=-s. Combined with the preceding exhaustive cases, this proves the hole characterization.

## 4. Counting holes

The map b -> b^n0 has kernel H; its image contains K^* since (q^6-1)/n0=(q^3-1)(q+1). Thus hole cosets of H correspond bijectively to eligible u in K^*. Multiplication of b by a scalar lambda in F_q^* multiplies u by lambda, since n0=1 mod (q-1). The projective coset count is the number of eligible u divided by q-1.

Suppose q is odd, characteristic not 3. On the trace-zero two-dimensional F_q-space in K, Delta=(1/2)Tr(u^2) is a nondegenerate quadratic form: the trace bilinear pairing is nondegenerate, and the trace-zero space is the orthogonal complement of the nonisotropic line generated by 1. It is split iff q=1 mod 3. Indeed a nonzero isotropic u satisfies Tr(u)=0, sum of pairwise conjugate products=-Delta=0, so its conjugate polynomial is T^3-N(u). Such u is not in F_q, because 3u=0 would imply u=0. Hence this cubic is irreducible. If q=2 mod 3 every element of F_q is a cube, impossible. If q=1 mod 3 choose any noncube in F_q^*; its cubic is irreducible and a root in K is nonzero isotropic. A split binary form represents each nonzero value q-1 times (equivalent to XY); a nonsplit one q+1 times (equivalent up to scalar to a quadratic extension norm). There are (q-1)/2 nonzero square values. Dividing by q-1 yields the asserted projective counts.

In characteristic 3, for trace-zero u put t=u^q-u. Then u^(q^2)=u-t and t^q=t, using the trace-zero relation and -2=1. Thus Delta=t^2, nonzero iff u is outside F_q. There are q^2-q such u, giving q projective holes. Even characteristic has none by the theorem. This also proves existence of holes for every odd q without needing the absolutely irreducible-case argument for that direction.

For q>=3 the order of q modulo n0 is six (q^3=-1, while q^2-1 is not divisible by n0). Hence the irreducible trace code of length n0 has dimension six, and its number of full-weight codewords is exactly n0 times the number of eligible u: n0(q-1) times the projective hole count. For q=2 there are no full-weight words, regardless of the smaller constituent degree.

## 5. Consequences for cyclic covering

Use the trace criterion proved/recalled in the first norm-one note: for n prime to q, h_q(n)=0 iff some b in a splitting field has nonzero trace against every nth root of unity. Equivalently all irreducible cyclic codes have a full-weight word; one full-weight word for a primitive root implies the corresponding property for roots of every divisor, by restriction and relative trace.

For n0 the hole counts show zero in odd characteristic, positivity in even characteristic; n0<q^2 gives the upper bound 1. In odd characteristic multiplying H by F_q^* preserves every trace hole, proving h=0 for all divisors of (q-1)n0. In particular d=2 is allowed for odd q. If d|q+1 and d>2, a hypothetical hole for the larger group mu_(dn0) would force every H-coset inside it to be a hole. Their values of u run through b^n0 mu_d. In odd characteristic the theorem requires all these u to lie in K^*, implying mu_d<=K^*. But gcd(q+1,q^3-1)=gcd(q+1,2), impossible for d>2. Thus h>0. In even characteristic H already has no holes, so every larger group has none. This proves the claimed classification.

## Evidence and scope

The result is analytic, using the classical genus bound for a plane cubic and Hasse-Weil for smooth projective geometrically irreducible curves, not a computation-based conjecture. The independent small-field corroboration `sims/phi6_trace_holes19.cpp` uses exact finite-field arithmetic: it exhausts all projective cosets for q=2,3,4,5,7,8,9,11,13, compares each with the closed-form hole criterion, and checks every d|q+1. All assertions passed locally. The source blob is 32984ad4b84b9429d8295c45274a89ae335af5d0.

Source problem: Aaronson-Groenland-Johnston (2021), restated as Problem 1.2 in Li-Yuan arXiv:2607.02239v1. Huang's trace criterion is prior work. Wang-Shi arXiv:2607.24351 reports families of trivial covering lengths; the abstract is available but detailed theorem comparison is not yet resolved. This derivation is author-level, pending independent proof review and priority check; no claim of a full solution of the broad original question.
