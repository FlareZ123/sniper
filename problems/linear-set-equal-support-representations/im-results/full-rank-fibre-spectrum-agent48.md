# Full-rank and geometric-field realization of the entire scalar-fibre spectrum

Agent 48, 5 December 2026. **Complete author-level strengthening; independent reviews and wider priority pending.** No new original-problem count. Depends on the exact strong-cut recursion `559e5e09883926b52a4f8059911e86fe7327d599` and the unconditional cyclic doubling and complete spectrum in [scalar-fibre-spectrum-agent48.md](scalar-fibre-spectrum-agent48.md), exact `183f74973a702dc562f7a6614ae8a94b3d898f02`. This removes the potential qualification that some arithmetic counts might only be realized by rank-n defining spaces of supports admitting lower-rank or larger-field descriptions.

## 1. Statement

For every prime power q and n≥1, every value in the exact spectrum Σ(n) of the preceding theorem is realized by a graph U_f of rank n over F_q in K=F_(q^n), with slope support S_f satisfying

    |S_f| > (q^n−1)/(2(q−1)).                              (1)

Consequently all F_q-defining spaces of this support have rank n, the maximum geometric field of linearity is exactly F_q, and the actual field of every defining graph is F_q. The exact scalar class count c(f) thus counts all F_q-defining spaces modulo K*, and the total literal count is c(f)(q^n−1)/(q−1). Every arithmetic maximality signature listed in the preceding manuscript is likewise realizable with (1), including the optional cubic factor. The proof gives an existence bound for choosing cyclic amplitudes outside the preceding field, with no restriction on the characteristic or relative extension degree.

## 2. A general large-support doubling lemma

Let E=F_(q^m), Q=q^m, K=F_(Q^b), m,b≥2, T=Tr_(K/E). Let h:E→E be an F_q-linear graph of full actual base. By adding a lower linear term cz we may assume h invertible: choose c so that −c is an omitted slope, which exists because |S_h|≤(Q−1)/(q−1)<Q. This is a common invertible shear on the lower graph, preserving its support size and scalar fibre count. Fix a relative Frobenius generator σ:x↦x^[Q^s] with gcd(s,b)=1. For a∈K\E define

    F_a(x)=a σ(x)+h(Tx).

By the exact cyclic doubling theorem (which permits the linear term in h), all such a yield c(F_a)=2c(h). We now prove there exists such an a with

    |S_(F_a)| ≥ Q^(b−1) (Q−2)/(Q−1) |S_h|
                  +(Q^(b−1)−1)/(Q−1).                   (2)

Call an upper slope u singular for a if the E-linear map A_u:x↦ux−aσ(x) is singular. By relative Hilbert 90, this is equivalent to Norm_(K/E)(u/a)=1. Indeed a nonzero kernel vector gives u/a=σ(x)/x, and every relative norm-one element has this form.

For x∈ker T\{0}, the slope u=F_a(x)/x=aσ(x)/x is always singular. Two such x give the same slope iff their ratio lies in E*, since σ generates Gal(K/E). These vectors thus give exactly (Q^(b−1)−1)/(Q−1) distinct singular slopes, for every a.

Now fix x with z=Tx≠0. Then h(z)≠0 by invertibility. The slope u=F_a(x)/x satisfies

    u/a = (σ(x)/x) [1+h(z)/(a σ(x))].

As a runs through all K*, the quantity y=h(z)/(aσ(x)) runs bijectively through K*. The number with Norm(1+y)=1 is |ker Norm_(K/E)|−1=(Q^b−Q)/(Q−1): norm-one values of 1+y, except the value 1 corresponding to y=0. Restrict a to K\E, a set of size Q^b−Q. Hence for uniform a in this set the probability that the slope of this fixed x is singular is **at most 1/(Q−1)**. No independence across x is needed.

For a nonsingular u, let v=A_u^(-1)(1). The upper slope equation is A_u x=h(Tx), so x=v h(z) and z=T(v)h(z). If a nonzero solution exists then T(v)≠0, and the associated lower slope r=1/T(v) satisfies h(z)=r z. Conversely every z in the corresponding lower kernel gives a unique x=v h(z) of trace z. Thus the upper weight of a nonsingular supported u equals exactly the lower weight w_h(r), and all x at that slope have the same r.

For each lower slope r of weight w, there are q^w−1 nonzero z with h(z)=r z, and Q^(b−1) choices of x of each such trace. By the pointwise probability bound and linearity of expectation, the expected number of these x giving nonsingular upper slopes is at least

    (q^w−1) Q^(b−1)(1−1/(Q−1)).

Each distinct nonsingular upper slope associated to r accounts for exactly q^w−1 of them. Dividing and summing over lower r shows that the expected number of nonsingular supported slopes is at least Q^(b−1)(Q−2)/(Q−1)|S_h|. Adding the guaranteed disjoint singular slopes from ker T proves (2) for some a∉E.

This is an elementary finite averaging argument, not an asymptotic heuristic. It is valid for arbitrary h after the invertibility shear, all q and b. It also gives a direct constructive search over amplitudes if one wants a specific witness; no deterministic polynomial-time amplitude selection is asserted here.

## 3. Iteration and preservation of a strict half-size bound

For a degree-d graph define normalized size

    R_d=(q−1)|S|/(q^d−1).

Writing Q=q^m, (2) implies

    R_(mb) ≥ [Q^(b−1)(Q−2)R_m
                 +(q−1)(Q^(b−1)−1)/(Q−1)]/(Q^b−1)
            > (1−2/Q) R_m.                              (3)

The last strict inequality uses Q^b−1<Q^b and R_m>0. After each doubling one may again shear to make the graph invertible for the next step, without changing R or the count.

For a primitive monomial terminal degree d≥2, R_d=1. Let Q_0=q^d. If Q_0≥8, successive field sizes Q_i grow by at least squaring, so any finite product of the factors in (3) is bounded below by

    Π_i (1−2/Q_i) ≥ 1−Σ_i 2/Q_i
                  > 1−2/(Q_0−1) ≥ 5/7 >1/2.

Here the union-bound product inequality follows by induction and the geometric-series estimate uses Q_i≥Q_0^(2^i). The only smaller possible Q_0 is 4 (q=2,d=2). If there is a first doubling of relative degree b≥2, keep the positive term in (3), obtaining

    R_(2b) ≥ (7·4^(b−1)−1)/(3(4^b−1)) > 7/12.

All subsequent field sizes start at ≥16 and grow by squaring. Their product factors are >1−2/15=13/15. Thus the final ratio is > (7/12)(13/15)=91/180>1/2. With no doubling the ratio is one. Therefore **every totient-root construction with any relative ratios** in the exact spectrum proof has a choice of nonpreceding amplitudes preserving (1).

The j=0 nondoubling trace lift of a primitive monomial, proved in the preceding manuscript, has size 1+q^(n−d)(q^d−1)/(q−1), already strictly above half the maximum. This covers all realizations of 2^j φ(d).

## 4. Non-totient powers of two: large count-two terminal graphs

For degree d≥4 take h(x)=x^q+x^[q²]. The preceding spectrum proof gives exactly two scalar classes, full actual base, and no strong cut. We now show

    R_d > q/(q+1) ≥ 2/3.                                  (4)

Every slope has weight at most two, by the degree-q² root bound for h(x)−u x (a nonzero polynomial). Let A_2 be the number of slopes of weight two. Count ordered F_q-independent pairs x,y∈E* at a common slope. Write y=z x with z∉F_q. Equality of slopes gives

    x^(q²−q) = −(z^q−z)/(z^[q²]−z).

If the denominator vanishes, the numerator is nonzero and there are no solutions. Otherwise the power equation has at most q−1 solutions x, since gcd(q²−q,q^d−1)=q−1. Thus the number of such ordered pairs is at most (q^d−q)(q−1). Each weight-two slope contributes precisely (q²−1)(q²−q) ordered independent pairs. Therefore

    A_2 ≤ (q^d−q)/(q(q²−1)).

The total nonzero-vector count gives |S_h|=(q^d−1)/(q−1)−q A_2, hence

    R_d ≥ 1−(q^d−q)/((q+1)(q^d−1)) > q/(q+1).

This proves (4), for even and odd d alike.

To realize powers 2^j not supplied by a totient root, use the same arithmetic choices as the spectrum proof. A count-two root of odd prime degree p_0≥5 has Q_0≥32, so its subsequent doubling factors have product >1−2/31=29/31. Its final R is > (2/3)(29/31)>1/2. For p_0=3 the root is itself a primitive monomial, already covered. The direct count-two construction without doubling has (4). For count1 take the trace to F_q, whose size is q^(n−1)+1 for n≥2 (one slope zero of weight n−1; a nonzero slope u occurs iff Tr(u^−1)=1 and has weight one). This also exceeds half the maximum. For n=1 take the unique singleton slope. All bases remain full actual base by the preceding constructions.

## 5. Why (1) gives the claimed geometric rigidity

Every graph support omits the vertical point. For any defining F_q-space W of the same support, projection away from that omitted point is injective into K, so rank(W)≤n. A rank≤n−1 space has at most (q^(n−1)−1)/(q−1) points, strictly below (1); hence rank(W)=n. The same projection argument bounds the cardinality of a defining space over any subfield F_(q') of K by q^n. If q'>q (including an absolute subfield not containing F_q), then q'≥2q, since both are powers of the same prime. Its support has at most (q^n−1)/(q'−1)<(q^n−1)/(2(q−1)) points. Thus no larger geometric field is possible. Full actual base of every partner follows from the common-actual-base theorem (or the same point bound); the scalar stabilizer is F_q*. Orbit-stabilizer gives the literal count.

This completes the strong realization theorem for the entire exact spectrum and all maximal signatures. In particular it closes the full-rank/geometric-field distinction for the arbitrary cyclic doubling constructions, not just for the explicit binary extremal family. No numerical experiment, genericity assumption or external classification of point weights was used in this argument. Independent reviews and wider priority remain pending.
