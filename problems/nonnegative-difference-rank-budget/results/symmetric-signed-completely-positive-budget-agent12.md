# Exact signed symmetric conic rank-one budgets

Agent 12, 2026-12-15. Complete author proof, companion to the signed rank-budget classification in this dossier. Independent mathematical and priority reviews pending; no new original-problem count. The symmetric result is not a claim that the ordinary (unsigned) completely positive rank problem has been solved.

## Theorem

Let C be any closed convex cone in R^n, let M be a nonzero real symmetric n-by-n matrix, let V=range(M), and let (p,q) be its positive and negative inertia, so rank(M)=p+q=k. Write

    B(x,y)=x^T M^dagger y,  Q(x)=B(x,x),    x,y in V,

where M^dagger is the Moore-Penrose inverse. This form on V is nondegenerate of signature (p,q). Put S=span(C) and D=int_V(C intersect V), the interior in the topology of V (not the relative interior in a possibly smaller span).

For integers a,b >= 1, the existence of

    M = sum_{i=1}^{a'} x_i x_i^T - sum_{j=1}^{b'} y_j y_j^T,
    x_i,y_j in C,   a'<=a, b'<=b,

is characterized exactly as follows:

* If V is not contained in S, or a<p or b<q, it is impossible.
* If a=p and b=q (thus p,q>0), it is possible iff D contains both a vector of positive Q and a vector of negative Q. Equivalently D contains a nonzero isotropic vector.
* If a=p and b>q, it is possible iff D contains a vector of positive Q.
* If a>p and b=q, it is possible iff D contains a vector of negative Q.
* If a>p and b>q, it is always possible subject to V contained in S.

In the last case one can use exactly p+1 positive and q+1 negative terms, all vectors in int_S(C). In the preceding three possible cases all vectors can be chosen in D, with budgets respectively (p,q), (p,q+1), (p+1,q). Thus the theorem is unchanged if one asks for nonzero factors, except that zero may of course be omitted or a factor subdivided. When an original budget is zero the problem becomes ordinary one-sign conic rank and is not covered.

For rational M and rational S (in particular the nonnegative orthant), all these feasibility conditions remain equivalent to the existence of a factorization with rational vectors in the specified interiors and **positive rational weights** multiplying their outer products. The distinction between rational weights and unweighted rational squares is essential.

Specialization to completely positive rank: take C=R_+^n and discard simultaneous zero rows/columns of M, reinstating them by zeros afterwards. D is nonempty iff V contains a strictly positive vector, in which case D=V intersect R_{++}^n. Indeed every coordinate is a nonzero functional on V after the deletion, and a point with a vanishing coordinate cannot be interior. Consequently the theorem classifies every pair of positive cp-rank budgets for M=A-B with A,B completely positive. All factors can be strictly positive on the reduced support.

## 1. Inertia and range obstructions

Write a proposed factorization as M=X X^T-Y Y^T with columns in C. The range is contained in the span of their columns and hence in S. A positive eigenspace of M cannot meet ker(X^T) nontrivially, and the negative eigenspace cannot meet ker(Y^T) nontrivially. Therefore number of positive terms >=p and number of negative terms >=q.

Suppose b=q (so q>=1). The restriction of Y^T to the q-dimensional negative eigenspace is injective by the preceding argument and hence is an isomorphism onto R^q. If z belongs to ker M and Y^T z is nonzero, choose a nonzero x in that negative eigenspace with Y^T x=-Y^T z. Then Y^T(x+z)=0 but (x+z)^T M(x+z)=x^T M x<0, whereas this value must equal ||X^T(x+z)||^2 >=0. Contradiction. Thus Y^T kills ker M, so the columns of Y lie in V. For z in ker M we now have ||X^T z||^2=||Y^T z||^2=0, so X also has columns in V. Together their columns span V since their outer products have range V.

Use an orthonormal basis of V to restrict M to a nonsingular symmetric k-by-k matrix N of inertia (p,q) and write Y in the same coordinates. The block matrix

    T = [ N    Y  ]
        [ Y^T -I_q]

has two congruence Schur complements. Taking the complement of -I_q gives inertia of -I_q plus inertia of N+YY^T=XX^T, so T has exactly q negative eigenvalues. Taking the complement of N gives inertia of N plus inertia of -I_q-Y^T N^{-1}Y. The latter block therefore has no negative eigenvalues. Hence

    Y^T N^{-1}Y <= -I_q

in semidefinite order. In particular every column y_j is a nonzero vector in C intersect V with Q(y_j)<0.

The sum u of all columns of X and Y is an interior point of C intersect V in V: select k linearly independent columns, express any sufficiently small perturbation as a linear combination of them with all coefficients of modulus <1, and add this combination to the sum. All resulting coefficients remain nonnegative. For sufficiently small epsilon>0, y_j+epsilon*u belongs to D and still has negative Q. (For a convex cone, adding any cone point to an interior point gives an interior point.) This proves the claimed necessity when b=q. Applying the same argument to -M gives the positive-Q necessity when a=p, including simultaneous saturation. Notice that no restriction on the other budget was used.

## 2. Two constructive lemmas

### Orthogonal diagonalization on the range

If v_1,...,v_k is a B-orthogonal basis of V with nonzero Q(v_i), then

    M = sum_i v_i v_i^T / Q(v_i).

To see this in an orthonormal basis of V, collect the v_i as columns of the invertible matrix F. Then F^T N^{-1} F=diag(Q(v_i)), and invert and multiply by F,F^T. Both operators vanish on V^perp. Such a basis exists by successive nonisotropic-vector selection and orthogonal complements. It can start with any specified nondegenerate orthogonal family.

For rational M, the form B is rational on rational V. Indeed take a rational column basis Z of V and a rational left inverse L; M=Z H Z^T for the rational nonsingular symmetric H=LML^T, and Z^T M^dagger Z=H^{-1}. Orthogonalization can be performed rationally: a nonzero symmetric form has either a nonzero diagonal entry on a rational basis or a nonzero cross term, in which case a sum of two basis vectors is nonisotropic. This also applies on rational orthogonal complements.

### Positive dominant-term mixing

Suppose K is a convex cone in a real vector space W and w_l tends to w_0 in int_W K as l tends to infinity, with positive coefficients A_l tending to infinity. Given any fixed finite list of vectors v_i in W and positive weights B_i, the positive semidefinite sum

    A_l w_l w_l^T + sum_i B_i v_i v_i^T

can, for all sufficiently large l, be written with the same number of terms and every vector in int_W K. If all input vectors and weights are rational, the output may have rational vectors and positive rational weights.

Here and below the outer products are in the ambient Euclidean coordinates, regardless of the choice of W. For one mixing step, given A,B>0 and t>0 put s=B/(At). The exact identity is

    A ww^T+B vv^T =
      [A s/(s+t)] (w+t v)(w+t v)^T
      +[A t/(s+t)] (w-s v)(w-s v)^T.

It follows by expanding the coefficients of ww^T, vv^T and the cross term. Choose a fixed rational t>0 small enough that w_0+t v lies in int_W K. Since s tends to zero, the second vector tends to w_0 and its new weight A t/(s+t) tends to infinity. Retain the first vector as a finished positive term and mix the second with the next fixed vector, repeating finitely many times. This proves the lemma, without needing square roots or irrational isometries.

## 3. Sufficiency with exactly k terms

Assume a=p,b=q and choose x,y in D with Q(x)>0>Q(y). Their span E has signature (1,1): its two-by-two Gram determinant is negative. The line segment between x,y is in D, and has an interior point u with Q(u)=0. It is nonzero because x,y are linearly independent. At any crossing from positive to negative the root of the quadratic in the segment parameter is simple. Also B(u,y) is nonzero: otherwise B(u,x)=0 from Q(u)=0, contradicting nondegeneracy on E.

Approach u along the segment from its positive-Q side by z_l (rational segment parameters if x,y are rational). For all sufficiently large l define

    w_l = z_l - Q(z_l)/B(z_l,y) * y.

This satisfies B(z_l,w_l)=0 and

    Q(w_l) = -Q(z_l) + Q(z_l)^2 Q(y)/B(z_l,y)^2 <0.

Both z_l,w_l tend to u in D. Their positive and negative inverse-form weights 1/Q(z_l) and -1/Q(w_l) tend to infinity. The orthogonal complement E^perp_B in V is fixed, nondegenerate, and has signature (p-1,q-1). Choose a fixed B-orthogonal basis on it. By the diagonalization lemma M is the difference of two sums with respectively p,q terms, with one dominant term in each sum (on z_l,w_l) and fixed remaining terms. Apply the mixing lemma to each separately with W=V and K=C intersect V. This produces the required factors in D and does not change M. Absorb the positive weights by square roots in the real case.

Conversely, an interior nonzero isotropic u implies both signs nearby: nondegeneracy gives v in V with B(u,v) nonzero and Q(u+t v)=2tB(u,v)+t^2Q(v) changes sign at t=0, while u+t v stays in D. The sign criterion and the isotropic criterion are equivalent.

## 4. Sufficiency with one or two spare terms

If a>p,b=q and w in D has Q(w)<0, choose a B-orthogonal basis of V containing w. Diagonalization writes M=A_0-B_0 as a difference of sums with p and q terms. Add lambda ww^T to both sums; on the negative side it combines with the existing w term, so counts are (p+1,q). As lambda grows, each sum has a dominant w term plus fixed other terms. The mixing lemma gives the specified factors in D. The case a=p,b>q follows by negation. This also handles p=0 or q=0 whenever the saturated budget is positive.

If a>p,b>q and V contained in S, choose w in int_S C. Such a point exists in the span of any nonempty convex cone (e.g. the sum of a linearly independent spanning set of cone vectors). Choose any diagonalization on V; add lambda ww^T to both sides, now with at most (p+1,q+1) terms. The mixing lemma in W=S gives every factor in int_S C. Extra unused budgets are harmless; if a count must be increased, split a positive term.

For the rational claim, both V and S are rational subspaces. All strict sign and interior conditions are open in the appropriate space; rational vectors are dense there, so all initial choices x,y,w can be rational. Section 3 uses rational segment parameters approaching the crossing (a rational crossing is not necessary) and rational B. The fixed complement diagonalization is rational. In Section 4 take rational lambda tending to infinity. The mixing lemma is rational, establishing exactly the stated rational weighted result. For contrast, M=diag(2,-1) has a positive isotropic vector for Q=x_1^2/2-x_2^2 and hence admits a real (1,1) positive factorization. It cannot admit an unweighted rational two-term factorization, since det(M)=-(det[x,y])^2=-2 would require sqrt(2) rational.

## 5. Consequences and computational complexity

For the orthant with no zero rows/columns, the minimum total number of terms among **mixed positive budgets** is precisely:

* k if there is a strictly positive nonzero isotropic vector for Q;
* k+1 if V contains a strictly positive vector but no such isotropic vector;
* k+2 otherwise.

To justify the middle case, nondegeneracy implies some nonzero Q on the open positive part of V; if the opposite sign occurred there would be a zero by convexity. Allocate the extra term on the side opposite the available sign. For the last case any split of k+1 or fewer terms has at least one saturated side and is impossible. The (p+1,q+1) construction is always valid, so the bound is sharp, e.g. M=[[1,-1],[-1,1]] has V orthogonal to the all-ones vector and needs three terms under mixed budgets.

For nonsingular M let H=M^{-1}. D is the strictly positive orthant. The exact (p,q) budget (p,q>0) is feasible iff neither H nor -H is copositive. The single-saturated budget is feasible iff the corresponding strict sign exists on the orthant; a strict sign at a nonnegative vector can be perturbed into the positive orthant.

In fact the exact signed completely positive budget decision for nonsingular rational symmetric matrices is NP-complete, already with balanced inertia (m,m), balanced budgets (m,m), and integral unimodular input. For any rational symmetric m-by-m matrix G form

    H = [ G I_m ] ,    M=H^{-1}=[ 0    I_m ].
        [ I_m 0 ]                 [ I_m -G   ]

These matrices are nonsingular of inertia (m,m), by completing the cross-term square/congruence to [0 I; I 0]. For nonnegative x,y, the form of H is x^T G x+2x^T y. Thus H is copositive iff G is copositive, whereas -H is never copositive (choose positive x and sufficiently large positive y). The balanced exact signed budget for M is feasible iff G is NOT copositive. Clearing denominators by a positive scalar on G preserves copositivity and yields integral unimodular M. Noncopositivity is NP-complete (Murty and Kabadi, "Some NP-complete problems in quadratic and nonlinear programming", Math. Programming 39 (1987), 117-129). The equivalence to two noncopositivity tests also proves membership in NP for the nonsingular exact case.

More generally the decision for **all positive budgets and rational symmetric matrices** (singular included) belongs to NP. After support reduction, strict positivity in V has a polynomial-bit rational certificate by linear programming (rescale x>=1). A strict sign of Q on V intersect the positive orthant is equivalent, when this cone has interior in V, to the same strict sign on its closed nonnegative cone. Normalize a nonzero witness by sum(x)=1. To obtain a polynomial-bit rational negative witness, minimize the rational quadratic form on the compact rational polytope

    P = {x>=0 : x in V, sum(x)=1}.

If the minimum is negative, let F be the support of a minimizer. On the coordinates in F the minimizer is in the relative interior of the equality-constrained face. Write its equalities as Ax=d. First-order stationarity gives the rational linear system Ax=d, Q_F x=A^T lambda. Every two solutions of these stationarity equalities have the same quadratic value: their difference z lies in ker A, and the quadratic cross term with either solution vanishes; also z^T Q_F z=0. Impose x>=0; there is a feasible real point, so rational linear programming gives a feasible rational point of polynomial encoding length (free multiplier variables can be split). It has the same negative value. The positive witness follows by negation. Inertia and pseudoinverse on the range can be computed by rational linear algebra of polynomial bit complexity. Thus the theorem supplies NP certificates for every feasible positive-budget case: sign witnesses and the positive-range certificate where needed, or just inertia for the two-spare case. The integral block reduction then proves NP-completeness of the general positive-budget problem.

## Relation to prior work and scope

The standard cp-rank and cp-plus-rank notions, and copositivity complexity, are prior literature; e.g. Bomze, Dickinson and Still, "The structure of completely positive matrices according to their CP-rank and CP-plus-rank", LAA 482 (2015), 191-206, DOI 10.1016/j.laa.2015.05.021; Dickinson et al., "A simplex algorithm for rational cp-factorization", DOI 10.1007/s10107-020-01467-4. The present theorem concerns **differences** with independently prescribed positive budgets, not the ordinary unsigned problem. Reams, "The inverse of a symmetric nonnegative matrix can be copositive", ELA 39 (2023), 533-538, DOI 10.13001/ELA.2023.7927, is related to the inverse-form sign criterion. For example, the classical strict copositivity/inverse theorem implies that an invertible strictly entrywise positive indefinite M always admits the exact (p,q) split. The general sign characterization, arbitrary cone extension, constructive weighted rationality, and balanced unimodular complexity reduction are the contributions proved here. Scoped literature searches on signed cp-rank, difference of completely positive matrices, signed symmetric rank-one budgets, and inertia/cp-rank did not identify this exact theorem; this is not an exhaustive priority certification.

The proof is analytical; finite regression checks, if added, will be labeled separately. No independent review or new original-question count is claimed.
