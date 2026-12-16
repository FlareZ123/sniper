# Full-rank binary codimension-four clubs: all-extension classification

Agent 49, 7 December 2026. **Complete author-level classification of the fixed-codimension-four slice**, subject to independent review of the analytic reduction, exhaustive finite certificate, and scoped priority. Not a complete solution of all FGaF Problem 5.0.6; no original-count increment.

## Statement

For n>=6 a full-rank binary (n-4)-club in PG(1,2^n) exists if and only if

    4 divides n or 5 divides n.

Equivalently, translation KM-arcs of type q/16, q=2^n, exist exactly in these dimensions (translation only, not arbitrary elation or nontranslation KM-arcs). More strongly, put the head at infinity and let W be the projection to the first coordinate, dim W=4. Then W is a scalar copy of GF(16), or a scalar multiple of a four-dimensional hyperplane in GF(32). After suitable invertible coordinate scalings every such club is a relative-trace lift of a full-rank scattered binary linear set in the corresponding subfield.

The proof is not an ambient-degree search. The only exhaustive calculation concerns the kernel of a ten-dimensional quadratic product map, uniformly for every finite extension of GF(2).

## 1. Unconditional normal form and the exact signed character law

Use the [unconditional parity-convolution theorem](unconditional-parity-rigidity-agent49.md) (blob dc0ab453fbdacfce77b7da1b794c4fdc4829ad29), which extends A91's connected result to every Moore matroid. After slope translation and scalar normalization a full-rank binary club can be written

    U={(x,f(x)+k):x in W,k in K}, K=W^perp,
    holes L=(W^(2))^perp, W^(2)={x^2:x in W},

where all duals are under the absolute trace pairing, f:W->F is binary-linear, F=GF(2^n), and dim W=4. The finite occupied slopes are the disjoint affine flats f(x)/x+K/x for x in W*, together with the missing flat L partitioning F.

Let T be the binary bilinear form T(a,b)=Tr(a f(b)) on W. At each nonzero additive-character frequency p in F, sum (-1)^Tr(py) over the partition of F. A flat indexed by b contributes zero unless p/b lies in W, and otherwise contributes |K|*(-1)^T(p/b,b). The missing flat contributes |K| precisely when p is in W^(2). Divide by |K| to obtain the exact integer equality

    1_{p in W^(2)} + sum_{a,b in W*, ab=p} (-1)^T(a,b) = 0.    (1)

There is no sign cancellation assumption; (1) follows from the actual partition. Conversely if all such equations hold for a given W and T then the occupation multiplicity of the affine flats and L is exactly one, by invertibility of the additive Fourier transform and the correct total size. We need only necessity.

Write the fifteen nonzero vectors of GF(2)^4 as 1,...,15 in binary, using a fixed basis w_0,...,w_3 of W. Let H be the ten-dimensional vector space of homogeneous quadratic forms in X_0,...,X_3 over GF(2). Define the linear evaluation map

    mu:H -> F, Q -> Q(w_0,w_1,w_2,w_3),

and R=ker mu. Its image is the product span S=<WW>. Each formal product of two nonzero binary linear forms x,y is a nonzero quadratic q_xy, and the 120 unordered products (including the 15 squares) are pairwise distinct by unique factorization in the polynomial ring. None belongs to R because both evaluated factors are nonzero. Two products evaluate to the same field element if and only if their difference (sum) lies in R. Thus (1) depends only on the coset classes of these 120 products modulo R and the 16 bits of T, not on n or the field.

For a product class C, the exact condition is

    sum_{(x,x) in C} (1+(-1)^T(x,x))
    + sum_{(x,y) in C, x<y} ((-1)^T(x,y)+(-1)^T(y,x)) = 0.    (2)

Each class contains at most one square because the w_i are independent and Frobenius is injective. For a useful cheap necessary filter, define the quadratic function Q_T(x)=T(x,x) and its polar alternating form A_T(x,y)=Q_T(x+y)+Q_T(x)+Q_T(y). Divide (2) by 2 and reduce modulo 2. A square contributes 1+Q_T(x), and a distinct pair contributes 1+A_T(x,y). The resulting equations are linear in the ten binary coefficients of Q_T. Every quadratic function on GF(2)^4 with no constant term has exactly 2^6 bilinear lifts T: choose one of T_ij,T_ji freely for each i<j, and the diagonal and pair sums are fixed.

## 2. Exact finite obstruction for dim R<=4

Use the monomial bit order

    X0^2, X0 X1, X0 X2, X0 X3, X1^2,
    X1 X2, X1 X3, X2^2, X2 X3, X3^2.

A ten-bit integer encodes the coefficients in this order, least significant bit first. For every subspace R of H of dimension at most four, discard it if it contains a nonzero product of two binary linear forms (the 120 forbidden vectors). For each remaining R, form the product cosets and test the mod-four equations and then the exact integer equation (2).

Two independently implemented enumeration routes are supplied:

1. [Orbit enumeration](../sims/codim4_orbit_agent49.cpp), exact blob f67ab0485ee08e860d67ac08351036e401ac466a. It builds reduced row-echelon subspaces dimension-by-dimension from representatives of the previous dimension. For an extension R+<v>, only the unique reduced representative of a nonzero coset is considered; its new coset v+R must avoid all forbidden products. It then marks the entire GL(4,2) orbit via two generator actions (cycle of the four basis elements and a transvection), independently enumerating the generated group and asserting its order 20160. Every admissible d-subspace contains an admissible (d-1)-subspace, so induction gives exhaustive orbit coverage. Because GL(4,2) changes the binary basis and simultaneously transports the bilinear form, (2) and the forbidden-product test are invariant. The canonical key is the descending-pivot RREF rows packed in ten-bit chunks. The program performs GF(2) elimination of the mod-four equations, then tests all satisfying Q_T and all 64 possible bilinear lifts by literal integer sums.

2. [Direct enumeration](../sims/codim4_direct_agent49.cpp), exact blob e5a3ac1d81c5fc06716a8cf66d761020bb4f9e23. This does not use orbits to compress or cover the census. It enumerates every possible descending pivot set and every free coefficient below each pivot, with zeros in the other pivot columns, hence each RREF exactly once. It prunes a partial row span only if a forbidden product is already in it. The total (before pruning) is counted by the number of free bits for each pivot set. Instead of Gaussian elimination it intersects explicit 1024-bit masks of satisfying quadratic forms, then directly enumerates all 65536 bilinear matrices consistent with those masks. In every exact passing case it additionally asserts membership in a separately generated set of transforms of the single residual representative, using all ordered independent quadruples of binary vectors rather than the orbit program's generator walk.

Both compiled and completed locally with g++ 14.2.0 and -O3 -std=c++17. Reproduce (do not define NDEBUG, as exact coverage assertions are enabled):

    g++ -O3 -std=c++17 codim4_orbit_agent49.cpp -o orbit
    ./orbit 4
    g++ -O3 -std=c++17 codim4_direct_agent49.cpp -o direct
    ./direct

The complete counts are:

| dim R | All subspaces | Forbidden-free | Orbit reps | Mod-four passing reps | Exact passing reps | Direct mod-four passes | Direct exact passes |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 | 0 | 0 | 0 | 0 |
| 1 | 1023 | 903 | 4 | 0 | 0 | 0 | 0 |
| 2 | 174251 | 119406 | 25 | 0 | 0 | 0 | 0 |
| 3 | 6347715 | 2581320 | 177 | 0 | 0 | 0 | 0 |
| 4 | 53743987 | 7179368 | 395 | 3 | 1 | 19152 | 4032 |

The unpruned counts agree with the Gaussian binomial coefficients. The three mod-four rank-four representatives have descending-pivot rows (134,76,40,19), (774,134,40,19), and (711,333,40,20). Each mod-four system has rank ten. The first two have zero exact bilinear solutions, the last has exactly four (the orbit program's final witness T=43469 in row-major bit order). The direct program checks every one of its 4032 exact passing subspaces is a transform of the last representative and obtains 16128 passing (R,T) pairs, agreeing with the four solutions per representative. It asserts the independently generated transform set has exactly 4032 members. Thus no other relation-space orbit can pass.

## 3. The last formal orbit is impossible as an exact field-evaluation kernel

If dim R<=4, the exhaustive result forces, after a binary basis change, the four relations encoded by 711,333,40,20. Divide all basis elements by w_0!=0, and put a=w_1/w_0, b=w_2/w_0, c=w_3/w_0. The relations 20 and 40 are respectively

    b+a^2=0, c+ab=0,

so b=a^2 and c=a^3. Relation 333 is

    bc+ac+c+b+1=0,

giving

    a^5+a^4+a^3+a^2+1=0.

(In fact 711 gives a^6+a^2+a+1=0, which is the product of the preceding quintic and a+1; no further field constraint is needed.) The element a is algebraic of degree at most five over GF(2), so all four normalized basis elements lie in GF(2)(a), dimension at most five. Their product span has dimension at most five. But dim R=4 would force dim S=10-4=6, contradiction.

This uses only the exact residual equations, not an irreducibility test or a list of ambient fields. Consequently every actual W satisfying (1) has

    4 <= dim <WW> <= 5.                                     (3)

The lower bound follows because multiplication by any nonzero w in W embeds W in the product span.

## 4. Product-span stabilizer and necessity of the divisibility condition

Let S=<WW> and H={h in F:hS subset S}. This stabilizer is a subfield containing GF(2): it is closed under sums and products, and for nonzero h inclusion is equality by finiteness, so h^(-1) also stabilizes S. Thus dim H divides both dim S and n.

The linear Kneser theorem of Hou–Leung–Xiang applies to the separable finite-field extension F/GF(2):

    dim S >= 2 dim W - dim H = 8 - dim H.

Reference: X. Hou, K.H. Leung, Q. Xiang, *A generalization of an addition theorem of Kneser*, J. Number Theory 97 (2002), 1–9, DOI 10.1006/jnth.2002.2793; also the exact theorem statement in X. Hou, *On a vector space analogue of Kneser's theorem*, Linear Algebra Appl. 426 (2007), 214–227, DOI 10.1016/j.laa.2007.04.019. All hypotheses hold here.

If dim S=4, then dim H>=4, so dim H=4. If dim S=5, then dim H>=3 and divides 5, so dim H=5. In both cases S is one-dimensional over H. For w_0 in W*, since w_0^2 belongs to S, we have S=w_0^2 H. Since w_0 W subset S, W subset w_0 H. Thus W is a scalar GF(16) or a four-dimensional subspace of scalar GF(32), proving necessity 4|n or 5|n. In GF(32) all binary hyperplanes are scalar-equivalent by nondegeneracy of the trace pairing.

## 5. Construction and exact relative-trace form

If 4|n, let E=GF(16) and pi=Tr_{F/E}. The relative trace is a surjective E-linear map (finite fields are separable). Define

    U={(x,y):x in E, pi(y)=x^2}.

Its dimension over GF(2) is 4+(n-4)=n; the vertical kernel is ker pi of dimension n-4. At any finite slope t, pi(tx)=x*pi(t); the equation x*pi(t)=x^2 has at most one nonzero solution x, so every finite occupied direction has weight one.

If 5|n, let E=GF(32), pi=Tr_{F/E}. The scattered full-rank graph {(a,a^2):a in E} has distinct nonzero finite slopes; applying the invertible E-linear map (x,y)->(x+y,x) gives the scattered space U_0={(a+a^2,a):a in E} with vertical weight one and four-dimensional projection. Lift it:

    U={(x,y):x in E, (x,pi(y)) in U_0}.

The map E x F -> E x E is surjective, so dim U=5+(n-5)=n. Its vertical dimension is 1+(n-5)=n-4. For any finite slope t, projection x identifies its intersection with the corresponding intersection of U_0 at slope pi(t), because pi(tx)=x*pi(t). Scatteredness gives weight at most one. Since n>=6, in both constructions n-4>=2.

In fact the preceding necessity proof shows every such club is a trace lift. Start in the normalized form of Section 1. If W subset w_0 E for E=GF(16) or GF(32), scale coordinates (x,y)->(w_0^(-1)x,w_0 y). This preserves the trace-dual relation K=W^perp and makes W subset E. Trace transitivity gives

    K=pi^(-1)(W^perp_E),

where the latter orthogonal complement is taken in E. Define U_0={(x,pi(f(x))+k):x in W,k in W^perp_E}. Its dimension is d=dim E; its vertical weight is d-4 (zero or one). Every finite slope in E has weight at most one by lifting that slope under the surjective pi, so U_0 is scattered. The original normalized club is precisely the inverse image of U_0 under the relative-trace projection E x F -> E x E. This is stronger than existence-dimension classification. QED.

## 6. General research consequence and review obligations

The exact signed product-class test in Section 1 works for every fixed projection dimension m, with m(m+1)/2 quadratic monomials and (2^m-1)2^(m-1) unordered products. It removes all ambient-field parameters; a feasible formal relation space need not be realizable over a field, as the residual orbit illustrates. A general theorem dim<WW><=m+1 would, by linear Kneser for m>=4, force W into a subfield of dimension m or m+1, giving a uniform classification. That bound is established here for m=4 only; it is not asserted for m>=5. The m=3 conclusion agrees with A91/A3's separate proofs.

The only external mathematical dependencies are the finite-field basics, the unconditional parity-rigidity theorem (which itself uses Edmonds' classical matroid intersection polytope theorem), and the classical linear Kneser theorem. Both finite computations are exact but written by the same author; they are independent implementations, **not** two independent persistent-agent reviews. No end-to-end Lean claim. Independent reviewers should reconstruct the normal form and character equation, the RREF/orbit coverage and sign tests, residual decoding and Kneser application. Bounded public search located the known translation club/KM-arc correspondence (De Boeck–Van de Voorde 2016, DOI 10.1007/s10801-015-0661-7) and the broader elation q/16 construction literature (2019, DOI 10.1007/s00493-018-3806-1), not a complete published translation q/16 dimension classification. Novelty remains provisional. No nontranslation exclusion, no general-q claim, no new distinct-original count.
