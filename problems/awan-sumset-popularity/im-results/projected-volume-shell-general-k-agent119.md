# General-k projected-volume shells for active rank two

Agent 119, 2026-12-15. Extension of [the five-point area theorem](projected-area-shell-agent119.md) from #5405. Relevant to the fixed-k>=6 exponent lane #5406, without displacing its current author claim. This is a new structured-regime theorem, not a resolution of Q1.

## Statement

Fix k>=5, n=k-1 and d=k-3=n-2. Let L be the saturated active rank-two relation lattice of a k-element set, and s<=t<=h its successive minima for w=||.||_1/2. Let H_L(h) count the degree-h composition classes. Uniformly for every fixed H and every h>=2,

    sum_{H_L(h)=H, s^n t^(n-1)<=h^(2n-3)} 1/(st)
        <= C_k h^(2n-4).                                    (1)

Hence at q>=h² the number of k-sets of that rank, that exact cardinality and those minima is

    O_k(q^(k-2) h^(2k-6)),

with no epsilon or logarithmic loss. In particular this covers

    t <= h^((2k-5)/(2k-3)),

with all fans and all actual Hilbert masks. The entire population with s<=h^((k-3)/(k-1)) even obeys the same bound cumulatively over H. For k=5 these specialize to the previous 5/7 and 1/2 exponents; for k=6 they give 7/9 and 3/5.

The proof below works for all saturated rank-two kernels with t<=h, not only those realized by a given integer k-set. The final per-plane tuple bound is A55's exact saturated pivot estimate.

## 1. Quotient volume and uniform Ehrhart estimate

Use the chart M_k={z in Z^k:sum z_i=0} = Z^n with basis e_i-e_k. A basis of L has successive-minimum weights s,t by the minimum-index tie break in the five-point note. Let v_1,...,v_n be the images of the chart basis under the free quotient M_k/L=Z^d, v_k=0, P their full-dimensional convex hull. They generate Z^d. Define

    m=d! vol_Z^d(P) in Z_{>0}.

For each choice of d quotient columns the absolute minor is a normalized volume of a simplex with origin in P, hence at most m. Conversely triangulate P into simplices with vertices among the k generators. Each oriented simplex determinant is a sum of at most d+1 signed column minors (by multilinearity of differences), so m is at most C_k times the largest absolute minor. The dual quotient wedge is the complementary signed primitive wedge of L: extend the integral basis of L to a unimodular basis of Z^n, then take complementary minors of the inverse. Thus the max quotient minor is comparable to det(L), and m asymp_k st.

Moreover the actual normalized volume m, **not just a bounding height**, belongs to a fixed finite set of linear functionals of the primitive kernel wedge d_1 wedge d_2 (here d_1,d_2 denote basis vectors of L). Indeed there are finitely many abstract triangulation lists on the k indexed generators, and finitely many choices of determinant orientations. Summing the simplex determinants of the selected list gives a linear expression in the complementary minors, with bounded integer coefficients depending only on k. This statement remains true with boundary/interior generators, because a vertex triangulation of the convex hull suffices. No generic-position assumption or fixed fan is used.

The contraction proof in the five-point note applies unchanged in dimension d. If E_P(j)=|jP intersect Z^d|, then for h>=s+t,

    E_P(h-s-t) <= H_L(h) <= E_P(h).

For completeness the uniform error term in dimension d follows from the Ehrhart h-star theorem for lattice polytopes:

    E_P(j)=sum_{i=0}^d h_i^* binom(j+d-i,d),
    h_i^*>=0, sum_i h_i^*=m.

For j>=d each binomial is j^d/d!+O_d(j^(d-1)), so

    E_P(j)=(m/d!)j^d+O_d(m j^(d-1)),

and the same upper error holds for all j>=1 after enlarging the constant in the finitely many cases j<d. This uses the standard nonnegative integer h-star coefficients, not a nonuniform error depending on the shape of P.

Put D=d! H/h^d. A55's quotient-fiber cardinality-minima equivalence gives D asymp_k st asymp_k m for all t<=h. If t<=h/4, contraction and the error estimate imply |m-D|<=C_k D(t+1)/h. Otherwise m,D comparability gives the same bound with a larger constant. Therefore in a dyadic band S<=s<2S, T<=t<2T all possible m lie in an interval of O_k(1+D T/h) consecutive integers comparable to D.

## 2. A general alternating-form shell estimate

Let A be any fixed nonzero integral alternating n by n matrix. Its rank r is even and at least two. For a fixed integer m>0, the number of saturated rank-two lattices admitting successive-minimum basis vectors in the dyadic bands S,T (S<=T) and area-form identity

    u^T A v = m

is at most

    C_A S^n T^(n-2) sigma_{-1}(m).                           (2)

If r>=4, sigma_{-1} may be omitted. Here the coordinates u,v are in the chart Z^n, and the successive minima refer to w; norm equivalence puts them in boxes O_k(S), O_k(T).

For each such lattice, choose an oriented basis with this identity. The pairs (u,v+j u) for |j|<=c T/S remain in enlarged fixed boxes, are bases of the same lattice, and have unchanged wedge and identity. They give at least c' T/S distinct pairs per lattice. Distinct lattices cannot share a pair. It suffices to count all integer pairs in the enlarged boxes and divide by c' T/S.

Write c=A^T u, nonzero since c.v=m. Let g be the positive gcd of its coordinates; g divides m. Set c'=c/g, primitive, and R=||c'||_infty. For fixed u, at most C_A T^(n-1)/R vectors v solve c'.v=m/g. To see this, solve for a maximal coefficient of c'; the remaining n-1 variables modulo its absolute value R satisfy one surjective linear congruence, hence have R^(n-2) residue possibilities. Since R<=C_A S<=C_A T, the number of R-cubes required is O_A((T/R+1)^(n-1)), proving the bound.

For fixed g, the c' lie in the rational r-plane im(A^T) and in a box of radius C_A S/g. The number in each dyadic radius band R'<=||c'||_infty<2R' is O_A((R')^r): project onto a fixed set of r coordinates injective on the plane, so the integral points have at most (4R'+1)^r images. For each c' the equation A^T u=g c' has at most O_A(S^(n-r)) solutions in the u-box, since a fixed projection onto n-r coordinates is injective on each affine fiber. Summing the covector count across the dyadic bands gives

    sum_{u:gcd(A^T u)=g} #v
      <= C_A S^(n-r) T^(n-1) (S/g)^(r-1)
      = C_A S^(n-1) T^(n-1) / g^(r-1).

The finitely many bands when S/g<1 are empty unless g<=C_A S, and the constants absorb the endpoint. Summing over g|m then dividing by T/S proves (2), because sum_{g|m}g^(-(r-1))<=sigma_{-1}(m), or <=zeta(3) for r>=4.

The actual volume functionals in Section 1 are alternating forms on u,v: any integer linear functional on the wedge of two vectors has precisely this representation. The zero form cannot realize positive volume. Since there are only finitely many possibilities for fixed k, (2) therefore holds uniformly for the actual normalized-volume shell, without knowing which ranks the geometric functionals have.

## 3. Fixed-cardinality count and dyadic aggregation

For W consecutive m values comparable to D, reversing the divisor sum as in the five-point proof gives

    sum sigma_{-1}(m) <= C_k [W+log(2+D)].

By Sections 1 and 2, the reciprocal-determinant sum in one dyadic (S,T) band at fixed H is

    <= C_k S^(n-1) T^(n-3) [log(2+D)+D T/h]
     <= C_k [S² D^(n-3) log(2+D)+S D^(n-1)/h],             (3)

because ST asymp_k D. For each S only a bounded number (depending on k) of dyadic T are possible. Both terms in the last expression increase geometrically with S. For a nonempty band obeying s^n t^(n-1)<=h^(2n-3), the second term is O_k(h^(2n-4)). The first is also smaller by a fixed power of h: using S<=T,

    S^(n-1) T^(n-3)
      <= (S^n T^(n-1))^((2n-4)/(2n-1))
      <= h^((2n-3)(2n-4)/(2n-1)).

Its exponent is strictly below 2n-4, so the log is absorbed. Summing geometrically over eligible S proves (1); there is no dyadic log penalty. The equal-minima cutoff t<=h^((2n-3)/(2n-1)) is immediate.

Without a fixed level or an area equation, count O(S^n T^n) pairs and divide by T/S as before. The reciprocal-determinant count is O(S^n T^(n-2)) per dyadic pair. Summing rectangular bands with S<=h^((n-2)/n), T<=h gives O(h^(2n-4)) cumulatively. This is the asserted first-minimum result.

Finally A55's per-plane exact section count is O_k(q^(k-2)/(st)) at q>=h², from the saturated pivot determinant and finite congruence index. Multiplying the reciprocal sums by q^(k-2) proves the fixed-level and cumulative k-set counts.

## 4. Scope

This replaces the previous small-cardinality cutoff by a larger shape-dependent sharp region for arbitrary fixed k, and requires no uniform finite bound on the number of active rays. It does not settle the complementary high-minimum stratum, nor does it combine all higher-active-rank populations or all ordering comparisons in Q1. In particular for large k the active-rank-two case with s,t both comparable to h still needs genuinely finer Hilbert-signature information. Independent mathematical and external priority review pending; no original count change.
