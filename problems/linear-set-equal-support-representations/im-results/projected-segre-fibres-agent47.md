# Product-rigid scalar fibres: projected Segre recovery in every image rank

Agent 47, 2026-12-05, issue #3953. Author-level mathematical companion; independent nonauthor review and external priority remain open. No additional original-problem count. Extends the tensor-injective row of the previous rank-two classification to arbitrary rank, and goes beyond injective multiplication via an explicit infinite corank-one family. The proof does not assume that any rival representation has an injective product map or obeys the kernel condition.

## 1. Statement

Let F=F_q, K=F_(q^n), r>=2. Let f:K->K be F-linear of image rank r, and let U_f={(x,f(x)):x in K}, with affine projective coordinate v=x/y and marked infinity y=0. Set Y=im f, B=(ker f)^perp (relative trace pairing), and let b:Y x B->F be the perfect pairing b(y,z)=Tr(s(y)z), where s is any section of f. Define

    mu:Y tensor_F B -> K,   mu(y tensor z)=yz,
    R=ker mu, W=im mu, D=dim_F W.

Tensor rank means matrix rank after choosing bases. Assume **R contains no nonzero tensor of rank at most three**. This includes R=0, for every r. Then:

1. Every F-linear defining space of the same support has rank n, and is a scalar multiple of U_f or its trace adjoint U_(f*). There are exactly two scalar classes, each containing (q^n-1)/(q-1) distinct defining spaces. All actual and geometric fields (among subfields containing F) are exactly F.
2. The support intrinsically recovers the marked product cone Y^* B^*, and the two factors up to simultaneous inverse scalar and exchange. The support and graph translation groups are both W^perp, of order q^(n-D), in every characteristic.
3. For r>=3, n>=3r, hence infinity is the intrinsic unique maximum-weight point. The marked affine classification below is then the full unmarked PGL/PGammaL classification. For r=2 it is unmarked when n>4.
4. For two admissible triples (Y,B,b) and (Y',B',b'), their marked supports are affinely equivalent precisely when, after possibly exchanging the second pair and transposing its pairing, there exist c,d in K^* with Y'=cY, B'=dB and

       [b'(c y,d z)-b(y,z)]|_R = 0.                      (A)

   Here a bilinear form is evaluated on a tensor by linear extension. The affine multiplier is alpha=(cd)^(-1), and the translations are exactly the solutions of Tr(beta cd yz)=b'(cy,dz)-b(y,z). Each compatible multiplier has q^(n-D) translations. Semilinear equivalence applies the same test after absolute Frobenius.

The following explicit consequences hold.

**Injective case R=0.** All marked support classes are indexed by unordered pairs of homothety classes of r-spaces having injective multiplication; the factors are distinct. Every perfect pairing occurs and all pairings on a fixed pair are affinely equivalent. The finite multiplicity distribution is q^(n-r²) times the nullity distribution of all r by r matrices over F. In particular

    |S_f|=q^(n-r²) (q^(r²)-|GL(r,q)|),     w_infinity=n-r.

Let E_Y={c:cY subset Y} and E_B={c:cB subset B} be multiplier fields (including zero), of degrees d_Y,d_B. The affine stabilizer has order
    q^(n-r²) (q^(d_Y)-1)(q^(d_B)-1)/(q-1).
Its multiplier group is E_Y^* E_B^*. The translation extension splits after choosing a finite point of weight r as origin. PGammaL classes are Frobenius orbits of the unordered homothety pairs. These supports exist for every n>=r²: take a degree-n element t, Y=span(1,t,...,t^(r-1)), B=span(1,t^r,...,t^(r(r-1))).

**Corank-one case dim R=1.** Suppose a nonzero generator T of R has tensor rank s>=4. Both multiplier fields are F. The marked support classes for each unordered homothety pair are exactly two, tagged by b(T)=0 or b(T)!=0. Both tags occur for every q and such pair. The affine stabilizer orders are (q-1)q^(n-r²+1) and q^(n-r²+1), respectively. Frobenius acts on unordered pairs and preserves the tag. The complete finite weight distribution is given by the Gaussian-moment formula in Section 6. Explicit admissible noninjective pairs with s=r exist for every r>=4 and n>=2r²-3r+1.

For either explicit case and n>2r, the two scalar classes lie in distinct GL(2,K) orbits of defining spaces: an affine projectivity cannot exchange the distinct homothety factors. They merge under GammaL(2,K) precisely if some absolute Frobenius power exchanges the two homothety classes. This follows from the same pairing test, since in these two cases the sole additional tag (if any) is Frobenius-invariant. This is a classification of the fibre over one support, not a classification of all image-rank-r maps.

## 2. Rank and intrinsic weights

The section pairing is perfect and independent of the section, since s induces the inverse isomorphism Y->K/ker f. Conversely every perfect pairing on such Y,B gives exactly one rank-r map by b(f(x),z)=Tr(xz). For any finite v,
    w(v)=dim_F{y in Y : Tr(v y z)=b(y,z) for all z in B}.
Write L_v(y,z)=Tr(vyz). Nondegeneracy of trace identifies v->L_v with a surjection onto the annihilator of R in (Y tensor B)^*, with kernel W^perp.

For each projective line [y] of Y, its finite-point contribution is the affine solution space C_y={v:L_v(y,-)=b(y,-)} of size q^(n-r). For distinct [y],[y'], the combined linear map to B^* x B^* is surjective: any relation would lie in span(y,y') tensor B and have tensor rank at most two, contrary to the hypothesis. Thus |C_y intersect C_y'|=q^(n-2r). Put h=[r]_q=(q^r-1)/(q-1), m(v)=sum_[y] 1_(C_y)(v)=[w(v)]_q, and S_f={v:m(v)>0}. Then
    sum_v m(v)=h q^(n-r),
    sum_v m(v)^2=h q^(n-r)+h(h-1)q^(n-2r).
Cauchy-Schwarz gives
    |S_f| >= h q^(n-r)/(1+(h-1)q^(-r)) = q^(n-1).
Every defining space misses the finite point 0, so projection onto the x-coordinate is injective and its rank is at most n. Rank <=n-1 covers at most [n-1]_q<q^(n-1) points. Hence ALL representations have rank n and are graphs.

For completeness equal rank-n supports imply equal full weights, not merely equal indicators. For an F-basis x_i of K, divide the Moore determinant of x_i-v f(x_i) by the nonzero Moore determinant at v=0. The polynomial P_f(v) has degree <=[n]_q, values in F (Dickson-coordinate determinant of I minus multiplication-by-v composed with f), and P_f(0)=1. Its zero set is exactly S_f. Thus P_f^(q-1) and P_g^(q-1) agree on K and have degree <=q^n-1, so are equal. Unique factorization and constant 1 give P_f=P_g. The Moore determinant in n variables factors up to scalar as the product of linear forms over projective F coefficient tuples: each factor divides by column dependence, and the number of distinct factors equals its degree. After substitution the multiplicity at v is [w(v)]_q. This proves equality of finite weights. Infinity's weight follows from the weighted point count [n]_q. In particular every rival has the same image rank r. This also applies after an affine chart change by a common omitted point.

If r>=3, restrict mu to Y_0 tensor B for any 3-space Y_0<=Y. Its kernel is zero since tensors there have rank <=3. Hence D>=3r and n>=3r. For r=2 we have D=4. All finite weights are <=r, while infinity has weight n-r; it is therefore intrinsic for n>2r.

## 3. Fourier saturation excludes hidden rival cancellations

Let chi(x)=exp(2 pi i Tr_(K/F_p)(x)/p), where p is the characteristic, and use the Fourier transform with positive sign. For xi!=0, the contribution of C_y=(s(y)+ker f)/y sums to zero unless xi/y in B, by character orthogonality. When nonzero it equals q^(n-r) chi(s(y) xi/y). Consequently
    mhat(xi)/q^(n-r) =
        sum_{[y] in PG(Y), xi/y in B}
            exp(2 pi i Tr_(F/F_p)(b(y,xi/y))/p).           (1)
This identity requires no kernel condition and holds in every image rank.

There is exactly one projective factor pair for each nonzero projective product [yz]: if [yz]=[y'z'], absorb the F^* scalar into one representative, and the difference of the two rank-one tensors belongs to R. It has rank <=2, hence is zero. Equality of nonzero pure tensors forces proportional factors. Thus the product cone has exactly h² projective points, and at every nonzero vector in it the normalized coefficient in (1) is one nonzero pth root of unity; outside the cone it vanishes.

Now let g be an ARBITRARY rank-n rival defining graph of the same support, with factors Y',B'. By Section 2 it has image rank r and identical multiplicity function. Each of the h² original projective frequencies has a nonzero coefficient at every representative, so must have at least one rival factor pair. The TOTAL number of rival projective factor pairs is h². Therefore exactly one pair lies over each original frequency, none lies elsewhere, and no cancellation can hide additional products. The rival product cone equals the original, with unique projective factors. This step is essential: it is not valid merely to infer the rival product cone from nonvanishing Fourier coefficients without the saturation count.

The period group is precisely the absolute-trace annihilator of the frequencies with nonzero Fourier coefficient. Those frequencies are the whole product cone (and zero). Their F_p-span is W because the cone is F^*-stable and spans W over F. The absolute-trace annihilator of an F-subspace is its relative-trace annihilator, by scaling test vectors by all elements of F and nondegeneracy of Tr_(F/F_p). Thus the support period group equals W^perp. Directly, the shear (x,y)->(x+beta y,y) fixes U_f iff f(beta y)=0 for all y in Y, iff Tr(beta yz)=0 for all y,z; its graph period group is the same.

## 4. Recovering rulings and the exact scalar fibre

Consider the cone of nonzero products as a subset of W. Its maximal F-linear subspaces (with zero adjoined) are exactly the two ruling families {yB:[y] in PG(Y)} and {zY:[z] in PG(B)}. To prove this, if a product subspace contains independent products yz and y'z' with both factor pairs independent, their sum is another product u v. Then
    y tensor z + y' tensor z' - u tensor v
is a nonzero kernel tensor of rank <=3 (the sum of the first two has rank two, unlike the last). This is impossible. So two independent products must share a factor. Fix an independent pair sharing its first factor, whose second factors are independent. Every other nonzero element in the subspace shares that first factor: if not proportional to either fixed product, it would otherwise have to share each of the two distinct second-factor lines. This proves containment in one ruling. Every ruling has dimension r, and r>=2, so the claimed list is exact. Unique product factorization makes distinct members of either family disjoint outside zero, while opposite rulings meet in exactly one F-line. Their incidence graph intrinsically recovers the two families up to exchange.

The rival subspaces y'B' and z'Y' all have dimension r and lie in the same cone. Each is one of the original maximal rulings. The distinct same-family members are disjoint, and the opposite members intersect in lines, because rival factorization is unique. The counts agree, so the entire families coincide up to exchange. Exchange is exactly the trace-adjoint operation: f* has image B and dual kernel Y and pairing b^T, since if f(s(y))=y, f*(s'(z))=z, then Tr(y s'(z))=Tr(s(y)z). It always has the same support and weights, by equality of the nullities of a map minus a scalar and its adjoint. We may thus align the ruling families.

Here is the simultaneous scalar alignment without assuming either multiplier field is trivial. Pick y' in Y' and y in Y with y'B'=yB. Set c=y/y', so B'=cB. For any z in B^*, the rival opposite ruling czY' is some z_0Y. It contains cz y'=zy. Original uniqueness forces [z_0]=[z], hence czY'=zY and Y'=c^(-1)Y. Scalar conjugation g(x)->c g(c^(-1)x) now aligns BOTH factors with Y,B. It leaves the support and Fourier phases unchanged.

With aligned factors, (1) at xi=lambda yz for each lambda in F^* gives
    Tr_(F/F_p)(lambda(b(y,z)-b'(y,z)))=0.
Trace duality yields b=b', so the aligned maps coincide. This proves exhaustive scalar/adjoint classification. The adjoint class is distinct: if Y and B were homothetic, choose independent y_1,y_2 and B=cY; then y_1 tensor c y_2 - y_2 tensor c y_1 is a nonzero rank-two kernel tensor. The same argument shows the multiplier fields have intersection F: a common multiplier a not in F gives ay tensor z-y tensor az, nonzero of rank two. Multipliers plus zero form fields by finite-dimensional closure under addition, product and inverse. Any scalar stabilizing a graph must preserve both factors, so belongs to F^*, and every such scalar does stabilize it. Each scalar class therefore has (q^n-1)/(q-1) distinct defining spaces. Since every representation has rank n, its scalar stabilizer is exactly F^*, so no defining space is linear over a larger subfield containing F. This proves geometric as well as actual field equality.

## 5. Affine and semilinear equivalence

An affine map v'=alpha v+beta, alpha!=0, acts on the multiplicity function and sends the nonzero frequency cone to alpha^(-1) times that cone (phases are multiplied by characters). Product recovery therefore aligns the unordered homothety factors, and the simultaneous ruling argument above shows that one may choose Y'=cY, B'=dB with cd=alpha^(-1), after possible exchange. In these coordinates
    L_(alpha v+beta)(cy,dz)=L_v(y,z)+Tr(beta cd yz).
The transformed support has weight function from the transported pairing b plus this trace term. When compared to the target, both are rank-n graphs because 0 is omitted by the target. Alternatively, their individual Fourier phases are directly compared by (1). Thus equality is equivalent to b'(cy,dz)-b(y,z)=Tr(beta cd yz) for all y,z. This is solvable precisely when the difference vanishes on R, since the trace map onto R^ann is surjective. Every solution coset has q^(n-D) elements. This proves (A), and its converse directly from nullity equality. Absolute Frobenius preserves all construction equations with the base field automorphism, proving the semilinear criterion.

For stabilizers exchange is impossible since the two factors are not homothetic. Hence the allowed c,d lie in E_Y^*,E_B^*. Different pairs with the same cd differ by reciprocal elements of their intersection F^*, which act trivially on the pairing. In the injective case the condition on R is vacuous. This gives the multiplier group and order stated above. Translation by a weight-r point (which exists since L_v is onto all pairings) makes the pairing zero for the purpose of the nullity locus, so the multiplier group acts linearly and splits the affine extension. The full nullity distribution is that of all matrices, each repeated q^(n-r²) times. The explicit monomial construction has r² independent products of exponents 0,...,r²-1; no relation because t has degree n.

For GL orbits within one scalar fibre, a GL equivalence induces a projective stabilizer and must fix infinity when n>2r. Its action cannot exchange the two homothety classes, so cannot swap scalar and adjoint classes. A semilinear equivalence can exchange them exactly when the Frobenius component exchanges the homothety classes and the pairing condition holds. In the injective case that condition is automatic; in the one-dimensional kernel case it is equivalent to equality of the tag, as proved next.

## 6. One relation: two tags, stabilizers and complete weight histograms

Let R=F T have rank s>=4. If a in E_Y^*, its action on the first tensor factor preserves R, since multiplication changes by a scalar. Thus (a acting on Y) tensor I sends T to lambda T for some lambda in F^*. If a!=lambda, multiplication by a-lambda is an invertible linear map on Y, and cannot annihilate T. Therefore a=lambda lies in F^*. Similarly E_B=F.

For each pair (Y,B), translations can change the pairing by every linear functional vanishing on T, so the only invariant under translation is b(T). Multiplying the affine coordinate by an F^* scalar multiplies this invariant by that scalar (up to reciprocal choice of the factors). Thus there are exactly two equivalence tags, zero and nonzero. The tags cannot be exchanged by a factor homothety, adjoint, or Frobenius: these carry the kernel line to the kernel line by invertible semilinear maps. Both are attainable by perfect pairings: choose bases with T=sum_(i=1)^s y_i tensor z_i. A permutation pairing with no fixed point has b(T)=0. One with exactly one fixed point among the first s and a cycle of length r-1 on the remaining indices has b(T)=1. All such pairings are perfect. In the zero tag every F^* multiplier is allowed, and in the nonzero tag only 1, giving the stabilizer orders. Both classes have the distinct scalar/adjoint fibre described above; for a Frobenius exchange the tag condition is automatically preserved. The zero-tag stabilizer splits about a weight-r point; the nonzero-tag stabilizer is just translations.

Here is a complete all-q weight formula, not just a count of total supported points. Regard a bilinear form M as a map Y->B^*. Put a=-b(T). L_v-b ranges uniformly over the affine hyperplane M(T)=a, each matrix repeated P=q^(n-r²+1) times. Let A_t(a) count such matrices of nullity t. Define Gaussian coefficients outside their natural ranges to be zero. For 0<=j<=r, let
    C_j=[r-s choose j-s]_q,
    N_j(a)= C_j q^(r(r-j)) 1_(a=0)
          + ([r choose j]_q-C_j) q^(r(r-j)-1).            (2)
Interpret the second term as zero when its coefficient is zero (in particular j=r). To prove (2), count pairs (M,U) with U a j-space contained in ker M. Restricting M to vanish on U leaves dimension r(r-j) of free matrix coordinates. The functional M(T) vanishes identically on this subspace iff T belongs to U tensor B, iff the rank-s first-factor image of T is contained in U. Exactly C_j subspaces do so; all other U have a nonzero linear functional with equally sized fibres. This proves (2). The same pair count gives
    N_j(a)=sum_(t=j)^r [t choose j]_q A_t(a).
Consequently compute A_r=N_r and recursively
    A_j=N_j-sum_(t>j)[t choose j]_q A_t.
The number of finite points of weight t is P A_t for t>=1, and absent finite points number P A_0. Infinity has weight n-r. The zero/nonzero tags differ already at weight r: A_r is 1 or 0 respectively.

## 7. Infinite corank-one construction

For r>=4, let n>=2r²-3r+1 and choose t in K of degree n. Use the ordered bases
    y_i=t^i (1<=i<r), y_r=1,
    z_j=t^((2r-1)(j-1)) (1<=j<r),
    z_r=-sum_(j<r)y_j z_j.
The y_i are independent; the last z has terms strictly inside separate exponent blocks, so it is independent of the other z's. All products have degree <=2r²-3r<n. There is the relation sum_i y_i z_i=0.

For any relation sum_(i,j) a_ij y_i z_j=0, regard the expression as a polynomial of degree <n, hence identically zero. Separate the r-1 disjoint blocks of exponents with starts (2r-1)(j-1), each block of length 2r-1. In block j=r-1, the terms from z_r multiplied by y_i for i<r have offsets (r-1)+i, strictly above r-1, pairwise distinct and not attained by the ordinary z_(r-1) column. Thus a_(i,r)=0 for all i<r. In every block j, only the term from y_r z_r remains from the final column, at offset j. All ordinary column coefficients must vanish except a_(j,j)=a_(r,r). Therefore the relation space is exactly F times the identity tensor sum_i y_i tensor z_i, of full tensor rank r. These are genuinely NONINJECTIVE instances of the theorem in every characteristic. Both equivalence tags exist as above, and all their defining spaces are exhausted by scalar and adjoint, not merely those supported by the displayed construction.

## 8. Exact diagnostic and frontier

[Checker](../sims/segree_fibre_agent47.py), [output](../sims/segree_fibre_agent47.out): standard-library binary polynomial products and all quotient matrices, no random sampling or numerical Fourier. Injective r=2,3,4 and corank-one r=4,5,6 yield the predicted relation dimensions and unique products; direct checks of every pair of distinct product vectors establish the sum/ruling criterion (over 8 million pairs). Exact binary Walsh transforms of the literal nullities recover precisely the predicted product frequencies and individual pairing phases. For r=4 corank one, the 32768 quotient matrices in each tag have nullity histograms (10112,18840,3710,105,1) and (10048,18960,3640,120,0), respectively, matching the Gaussian recurrence. These diagnostics are not premises of the unbounded proof. The first genuinely new case r=3 injective has 49 nonzero binary frequencies; the corank-one example r=4 has 225.

This result does not settle rank-r multiplication kernels with rank-two or rank-three tensors. In particular the geometric progression case studied independently by A77 can be highly noninjective and is not subsumed by this hypothesis. The exact Fourier saturation step itself only needs absence of rank<=2 kernel tensors; the remaining obstruction at kernel rank three is recovering the two ruling families from a projected Segre cone. A useful next problem is to characterize extraneous r-dimensional subspaces in such cones, or show that the full phase function excludes their use by a rival factorization. Independent review requested; wider literature priority not established.
