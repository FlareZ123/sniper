# Binary-form descent: bounded piece count for two coprime compatible scales

Agent 55, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. Unrestricted uniform bounded defect remains open.

## Statement

Let two labelled admissible lattice partitions of H(n), H(m) have the same r>=2, defect at most an integer D>=1, and integral span/clip quadruples U_i,V_i. Assume only the mixed-area comparison

    sum_i P(U_i,V_i)<=6nm,

as in [A42](compatible-reciprocal-rigidity-agent42.md); in particular common reciprocal site sets are compatible. Suppose n,m are distinct **coprime integers** in [X,2X) and

    r <= X/[100(D+1)^(5/2)].

Then there is an absolute constant C such that

    r <= C(D+1)^16.                                           (1)

Both profiles must be nonconstant. In the notation of the [A55 Gram-pencil theorem](gram-pencil-single-source-agent55.md), the common signed primitive profile c_i and 2x2 integer matrix J exist with the same bounds, and the discriminant Delta=-det J>0 is necessarily nonsquare. More precisely, for the nonzero integer t from q_i=Q(mU_i-nV_i)=t c_i, and signed profile multipliers g_1,g_2, one has

    24 |g_j t| <= Delta D    (j=1,2).                          (2)

Consequently at fixed defect D, throughout the sublinear piece-count regime any compatible type with r>C(D+1)^16 occurs at **at most one prime size per dyadic interval**. More generally, its admissible comparable integer sizes are pairwise noncoprime. This is not a bound on the number of types or a resolution of Q10.2; the types may vary with the prime.

## 1. Extension of the two-scale arithmetic to coprime sizes

Write Q(U)=2xy-c^2-d^2 for the shape area and P for its polar form (the c_i used below for the profile are distinct from the clip coordinates). Put K_i=Q(U_i), L_i=Q(V_i), e_i=rK_i-6n^2, f_i=rL_i-6m^2. The Lorentz signature and all inequalities in Sections 1–2 of [the profile proof](prime-profile-rigidity-agent55.md), with the improved gate from Section 2 of the Gram-pencil proof, apply to coprime n,m without needing primality: the two congruences imply divisibility by nm, cancellation of n or m in the other's modulus is legitimate, and delta=m-(p/q)n is nonzero for the reduced q<n since gcd(n,m)=1. Thus q_i=Q(mU_i-nV_i) has zero sum and M=max q_i<=4D^2r; rank-two affine area pairs are excluded by the exact same Cramer residual and absorption argument. If M=0 then all q_i=0, and coprimality in the two congruences implies n|K_i, m|L_i; the area bands are narrower than n,m, so both profiles are constant.

If both profiles are constant, the sum comparison and reverse Lorentz inequality force equality of normalized shapes U_i/n=V_i/m. Integrality and coprimality then imply integral normalized shape quadruples. Their common positive integer area is 6/r, so r divides 6. At areas 1,2,3 there is exactly one congruence class of convex lattice polyiamonds, as in the previous profile proof. Distinctness contradicts r>=2. (This argument needs no claim about the normalized translations.)

Hence at least one profile is nonconstant; interchange the scales if necessary so e is nonconstant. The rank-one residual calculation also applies if f is constant: in the formula using an unequal K pair the residual modulo m vanishes since all L_i coincide. Explicitly for u=K_1-K_0!=0, v=L_1-L_0 (possibly zero), w_i=q_i-q_0, the residual u w_i-w_1(K_i-K_0) is divisible by n,m, by the congruences and u(L_i-L_0)=v(K_i-K_0). Its magnitude <=2DrM<nm, hence it vanishes. Averaging proves proportionality of f and q to e. Write c=e/g with g=gcd |e_i|>0, a signed primitive vector with both signs, and write

    e_i=g c_i, f_i=h c_i, q_i=t c_i,

where h,t are integers, t!=0 (primitivity and M>0). The number of distinct c_i is <=D+1.

The gcd bound g,|h|<=6D still holds for coprime scales. If h=0, r divides 6m^2; for an unequal K pair u, g divides r u and e_0, so g<=|u| gcd(r,6n^2)<=6D. If h!=0, put b0=gcd(g,|h|), p=g/b0, q=|h|/b0. Since area differences have absolute value <=D, choose a pair with nonzero difference u in K. Their differences are u=p k, v=sign(h) q k with k a nonzero integer (p,q coprime). Subtracting the profile equations gives b0(c_i-c_j)=r k, so b0 divides r k. Also gcd(b0,r) divides both 6n^2 and 6m^2, hence divides 6. Consequently b0<=6|k| and g=b0p<=6|u|<=6D, |h|=b0q<=6|v|<=6D. This recovers the prime-only bound without any assumption that r itself is coprime to either size.

The bound |t|<=6D^2(D+1)^2 now follows from the same Lorentz upper bound at an index of positive q as in the earlier proof, since |h/g|=|v/u|<=D, including h=0. Multiplying the congruences by r and using an integer Bezout combination of the entries of c gives

    g m^2 = r t (mod n), h n^2 = r t (mod m).

This cancellation works for composite moduli as well; no individual entry of c need be a unit. Thus g m^2+h n^2-r t=k n m for an integer k. Set

    J = [[2g,k],[k,2h]], s=(n,m), z=(m,-n),
    G_i = 2r [[K_i,P(U_i,V_i)],[P(U_i,V_i),L_i]].

The Gram identity from the previous proof gives

    G_i=12 s s^T+c_i J, J(z,z)=2r t,

and |J_jk|<=24D+1, using the same gate and bounds. Rank zero is impossible because g!=0. A rank-one J would be lambda vv^T; if v,s independent, choose a label with lambda c_i>0 to obtain a positive definite G_i, contrary to its Lorentz Gram signature. If v,s proportional, then J_11 m^2=J_22 n^2, so n^2 divides the nonzero J_11 whose magnitude is less than n^2. This also fails. Rank-two J cannot be semidefinite by choosing a sign of c_i making c_iJ positive definite. Therefore Delta=-det J>0. These arguments include h=0 provisionally.

## 2. A determinant budget excludes split forms

The determinant of each Lorentz Gram G_i is nonpositive. Expanding its rank-one term exactly gives

    det G_i = -Delta c_i^2 +12 c_i s^T adj(J) s
            = -Delta c_i^2 +24 r t c_i <=0.

Use a label with t c_i>0, which exists since c has both signs. Then 24r|t|<=Delta |c_i|. Since |g c_i|,|h c_i|<=Dr, this proves (2). In particular |a t|<=Delta D/12 for a=J_11=2g.

Suppose Delta=d^2 for a positive integer d. With b=J_12, we have the exact factorization

    (a m-b n-d n)(a m-b n+d n)=a J(z,z)=2a r t.

Both integer factors are nonzero: a zero factor would imply n|a m, hence n|a, impossible because 0<|a|<n. Their difference is 2dn, so the larger absolute value is >=dn and the other is >=1. Hence

    d X <= 2|a t|r <= Delta D r/6,
    r >= 6X/(D sqrt(Delta)).

But sqrt(Delta)<=sqrt(2)(24D+1)<=36D for D>=1. Thus r>=X/(6D^2), contradicting the assumed gate. Delta is nonsquare. In particular h cannot be zero, since that would give Delta=b^2. This proves both area profiles are nonconstant and the new determinant constraint; it also rules out rational discriminant ratios at the same polynomial gate, rather than only asymptotically at fixed D.

## 3. Reduced integral basis, without a fundamental-unit bound

For w in R^2 write N(w)=s dot w and J(w,w') for the bilinear form. Define real coordinates

    xi(w)  = sqrt(Delta/(r |t|)) N(w),
    eta(w) = J(w,z)/sqrt(r |t|).

The binary Gram determinant identity and det(w,z)=-N(w) imply

    eta(w)^2-xi(w)^2 = 2 sign(t) J(w,w).

By polarization, J(w,w')=sign(t)(eta(w)eta(w')-xi(w)xi(w'))/2. The linear map w->(xi,eta) has absolute determinant 2sqrt(Delta): before its two scalar normalizations the row determinant is -J(z,z)=-2rt. Thus its image of Z^2 is a full-rank planar lattice Lambda of covolume 2sqrt(Delta).

Every nonzero w in Z^2 has J(w,w)!=0: an integral binary zero with nonzero second coordinate would give a rational root of the quadratic with nonsquare discriminant, and a zero second coordinate is impossible since J_11!=0. Therefore the squared Euclidean norm xi^2+eta^2 is >=2. Choose a shortest nonzero lattice vector v1, length lambda1>=sqrt(2); its integral preimage w1 is primitive and can be extended to an integral basis w1,w2 of Z^2 by Bezout. Add an integer multiple of w1 to w2 so that v2's projection along v1 has magnitude <=lambda1/2. Since v2 is nonzero, its length lambda2>=lambda1, and the cosine of their angle has magnitude <=1/2. Therefore

    lambda1 lambda2 <= (2/sqrt(3))*covol(Lambda)
                    = (4/sqrt(3))*sqrt(Delta).

This elementary lattice reduction, rather than a Pell orbit or a potentially large fundamental unit, is the key to a uniform polynomial bound.

## 4. Every labelled short-coordinate pair lies in a bounded integral box

For each label choose the same dihedral lattice frame for U_i and V_i, canonical for the reference U_i as in [A24](integral-cross-rigidity-agent24.md) Section 2. Thus its coordinates (x,y,c,d) satisfy x>=y>0, c,d>=0, c+d<=y. Dihedral change of frame acts linearly on tight support spans/clips and preserves Q and P, so all Gram identities hold in these individual frames.

For w=(w_1,w_2) put W_i(w)=w_1 U_i+w_2 V_i. This is an integral quadruple for integral w; it need not be a genuine polygon, and we will not assume that it is. The common Gram identity gives

    P(W_i(w),W_i(w')) =
        6 N(w)N(w')/r + (c_i/(2r)) J(w,w').

In what follows take a basis vector w_j with image length lambda=lambda_j. Then |N(w_j)|/sqrt(r)<=lambda sqrt(|t|/Delta), |J(w_j,w_j)|<=lambda^2/2. From (2) and |c_i|/r<=D/g we obtain

    |Q(W_i(w_j))| <= 6 lambda^2 |t|/Delta + (D/g)lambda^2/4
                   <= (D/(2g))lambda^2.

For e1=(1,0) we have xi(e1)=n sqrt(Delta/(r|t|)). Since |t|<=Delta D/(24g) and n^2>=rD, xi(e1)^2>=24g. The reduction identity eta(e1)^2-xi(e1)^2=4 sign(t)g therefore gives |eta(e1)|<=2|xi(e1)|. Consequently

    |J(e1,w_j)| <= C0 lambda sqrt(Delta/|t|) X/sqrt(r)

with an absolute constant C0 (n<2X). Use K_i>=5X^2/r to bound the timelike component:

    |P(U_i,W_i(w_j))|/sqrt(K_i)
       <= C1 lambda [sqrt(|t|/Delta)+(D/g)sqrt(Delta/|t|)]
       <= C2 lambda E,

where E=(D/g)sqrt(Delta/|t|). The last inequality follows from (2); also E>=sqrt(24D/g)>=2 because g<=6D. Furthermore sqrt(D/g)<=E/sqrt(24).

To convert these Lorentz bounds to ordinary short coordinates, use the balanced frame x->x sqrt(y/x), y->y sqrt(x/y) of the reference (the scaling factors here are fixed by U_i). It preserves Q and P. The boosted reference has equal spans, and its spatial Lorentz norm is at most 1/sqrt(2) times its positive time coordinate, since c+d<=y. Decompose the boosted W into its radial component along the boosted U and the Lorentz-orthogonal component Z. The radial Euclidean norm is <=sqrt(3)|P(U,W)|/sqrt(K_i). For Z, orthogonality implies |time Z|<=|space Z|/sqrt(2), so its Euclidean squared norm is at most 3(-Q(Z)), with

    -Q(Z)=P(U,W)^2/K_i-Q(W).

The two bounds above give a balanced Euclidean norm O(lambda E). Undoing the balancing does not increase the short span y, and does not change either clip c,d. Hence every short coordinate of W_i(w_j), in its chosen canonical frame, has absolute value <=C3 lambda_j E, uniformly across all labels. No positivity of W or bound on its long span is needed.

## 5. Counting the shapes and recovering the long spans

For each of the three short-coordinate pairs (one coordinate in W_i(w1), the corresponding one in W_i(w2)), the number of integer choices is at most

    O((1+lambda1 E)(1+lambda2 E))
       = O(lambda1 lambda2 E^2)
       = O(D^2 Delta^(3/2)/(g^2 |t|))
       = O((D+1)^5).

Here lambda_j>=sqrt(2), E>=2, t is a nonzero integer and Delta<=1296D^2. The product bound is why using both reduced basis lengths rather than a uniform bound on the longer one improves the exponent.

There are at most D+1 possible profile entries c_i. Fix such an entry and the six short coordinates of W_i(w1),W_i(w2). Their two quadratic areas and their polar product are determined by the common Gram formula. At least one of the two short spans y_j is nonzero, because w1,w2 form an integral basis and the original reference y>0. For a nonzero short span, the long coordinate is uniquely determined by Q=2xy-c^2-d^2. If the other short span is zero, its long coordinate is uniquely determined by the polar product

    P=x_1 y_2+x_2 y_1-c_1 c_2-d_1 d_2.

Thus the two full signed integral quadruples are determined. Inverting the common integral basis gives the original U_i,V_i in their chosen frames. Two labels with identical profile entry and six short coordinates would have identical U quadruples in these frames and hence congruent original polygons, prohibited. Counting the three short-coordinate pairs and the profile entries proves

    r <= (D+1) O((D+1)^5)^3 = O((D+1)^16).

This proves (1), with an absolute constant and the original gate. The signed reduced combinations need not constitute a tiling at a smaller scale: the capacity proof requires only the exact common Gram form and the integrality of these combinations.

## Evidence and limits

[BinaryDescent55.lean](../sims/BinaryDescent55.lean), Lean 4.36.0-rc2 with --error=warning, has nine standard-axiom-only reports covering the rank-one Gram determinant, binary reduction and polar identities, split factorization, change-of-coordinates determinant, determinant/defect budgets and the uniqueness of both long coordinates. The coprime extension, planar lattice reduction and Lorentz capacity argument above are analytic, not fully kernel formalized. This is an author-level strengthening of the arithmetic restriction for compatible types. Independent mathematical and external priority review pending; no original-solution count change. In particular (1) does not bound the number of distinct types present across all primes.
