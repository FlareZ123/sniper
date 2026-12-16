# Everywhere-submersive optimal odd-qubit cosine paths

A115, 2026-12-12. **New author-level companion theorem**, distinct from the already internally verified original odd-size cosine question and the sharp support minimum. No new original-problem count. Exact mathematical proof and finite certificates; independent reviews requested.

## Theorem

For every odd n>=5 there exists a straight-line normalized Boolean phase perturbation of the source EJM with the sharp minimum support (11 at n=5,7 and 15 at n>=9), following the exact signed cosine law from the EJM to its 1-uniform endpoint, such that the signed phase-to-Bloch Jacobian has full rank 3n **at every point of the closed path**, including the zero-radius endpoint. In particular at every path point the local sheet of fixed signed proportionality of all 3n Bloch components is a smooth manifold of dimension 2^n-3n, and the common **signed** scale is a submersion on this sheet. At the endpoint the 1-uniform locus locally has dimension 2^n-1-3n. The unsigned radius is proportional to the absolute value of the signed scale and is not differentiable at zero; we do not assert smoothness of the entire union of sign sheets there.

The source is Pauwels–Gisin arXiv:2607.16020v2, Eq. (2), Section IV.C. The previously independently reviewed exact Pauli/circuit table and character criterion are in [A115 review](review-optimal-support-agent115.md), exact 19e737d83a192aa190a22fd1f9689a60fbcb4e30. The sharp lower bound for normalized Boolean support is independently reconstructed there (A25 classification exact 2284b5e275daf06b554cae31263e5556a736196b).

## 1. Exact construction, all odd n>=9

Use bit vectors over F2, addition XOR; e_j denotes unit coordinate, T_j=e_j+...+e_n. Put E=span(e_1,e_(n-1),e_n), a,b,c the three boundary bits in this order; C=E minus its two points with a=b=1. The internal word has length L=n-3, even >=6. Let w0 be the alternating internal word starting 0 and ending 1, w1 its internal complement, and u=w0+w1 the all-ones internal word (boundary bits zero). Define the 16-point set

  T = C union (w0+(E minus {0,e_n}))
        union {w1+e_1+e_(n-1), w1+e_1+e_(n-1)+e_n}
        union {u,u+e_n}.

Use support S=T minus {0}, so s=1_S and s(0)=0. The path adds theta*s to the gauge phases with theta=pi*tau/2. All odd shifts belong to C; T is invariant under e_n. For odd row (d,b) the exact criterion is d in T and sum_{z in T} chi_b(z)=0; for even row it is d not in T and sum_{z in T:z+d not in T} chi_b(z)=0. Every internal projection of an even shift is either an endpoint singleton or an adjacent pair; no difference of internal words in {0,w0,w1,u} has either shape. Thus all even shifts are absent, all even pairs unmatched. Every odd character containing e_n and every even Y character balances by the e_n invariance. The two remaining odd chars e_1,e_(n-1) each have eight ones (2 in C,4 in w0+...,2 in the w1 slice). Each internal X compares adjacent bits: eight points have equal bits (C and u slices), eight unequal (w0,w1). At the first boundary X the mismatch counts in the four slices are 2,4,0,2; at the last boundary X they are 2,2,2,2. Thus all exact criteria hold. By the sharp lower bound, |S|=15 is minimal.

## 2. Derivative formula

Let p(z), z!=0 be the independent real phase variables in radians, p(0)=0. Normalize each Bloch component by its nonzero baseline EJM value, including its sign. Write the derivative row at p=theta*s as a function of its column z!=0. From the exact exceptional pair and the ordinary signed sine/cosine pair formula (differentiate at real phases), the odd row has coefficient -sin(theta) at z=d, and at other z coefficient chi_b(z)*cos(theta*(s(z)-s(z+d))). The even row has coefficient -1 at z=d, and at other z coefficient chi_b(z)*sin(theta*(s(z)-s(z+d))). The odd row is therefore the character plus a correction supported in T union (T+d); even rows are supported in that same union. The correction at d is 1-sin(theta) for odd rows, since chi_b(d)=-1. These formulas are the actual normalized source-circuit Jacobian; no rank assumption or numerical differentiation enters.

## 3. Full rank for odd n>=9

Let U=E+span(w0,w1), dim U=5. Each odd d is in E, so each odd correction is supported in U. For j=2..n-1 write d_j=e_(j-1)+e_j for the X shift; the Y shift differs by e_n. Because T is invariant under e_n, all non-character terms in a row relation are supported on B=U union over j of (T+d_j). Hence |B|<=32+16(n-2)=16n. If a real linear combination of rows vanishes on all z!=0, its grouped Fourier character part g vanishes outside B (0 in B).

Pass to suffix coordinates q_j=sum_{k>=j} z_k mod 2, v_j=(-1)^q_j. The distinct odd characters are T_1,...,T_n,e_1,e_(n-1), with only duplicate pairs (Y_1,Z_2) and (X_n,Z_(n-1)). Consequently
  g(q)=sum_j c_j v_j + A*v_1*v_2 + B'*v_(n-1)*v_n.
For 3<=j<=n-2, flipping q_j changes g by +/-2*c_j. If c_j!=0, at least one of every pair has nonzero g, so support size >=2^(n-1)>16n, contradiction for n>=9. Thus g depends only on the four boundary suffix bits q_1,q_2,q_(n-1),q_n.

Every assignment of those four bits has a point outside B. To see it, project U in q coordinates to q_2,...,q_(n-1). The projected E is generated by the all-ones word, and the two w projections have last bit q_(n-1)=0. Thus there are at most eight projected centers, at most four with any specified last bit. Adding d_j changes just q_j. The projected B lies within Hamming distance one of the centers. For fixed q_2,q_(n-1), at most four centers match both; each of those contributes at most n-3 points, other centers at most one. Hence there are at most 4(n-2) covered words, whereas that fiber has 2^(n-4)>4(n-2) words. Fixing q_1,q_n arbitrarily retains an uncovered point. This proves g=0 on the whole cube, and all grouped coefficients vanish by independence of distinct characters.

Now the noncharacter relation isolates each even pair in the coset U+d_j. These cosets are distinct and disjoint from U. Indeed the internal parts p_j of d_j are distinct endpoint singletons or adjacent pairs. For j!=k, p_j+p_k is nonzero and of weight at most four, not u (weight>=6). If the two masks overlap the sum has weight at most two, not w0,w1; if disjoint and of weight >=3 it contains an adjacent pair, again not w0,w1. This exhausts possibilities. At columns d_j and d_j+e_n the two remaining coefficients from the X,Y pair form the matrix with rows (-1,-sin(theta)) and (sin(theta),-1): the exceptional derivative is -1, the other derivative uses s(e_n)=1, s(d_j)=s(d_j+e_n)=0 and chi_{b_Y}(d_j)=-1 (even Y character at its shift is +1 and at e_n is -1). Its determinant is 1+sin(theta)^2>0. All even row coefficients vanish.

Only the two duplicate odd differences L_(Y_1)-L_(Z_2) and L_(X_n)-L_(Z_(n-1)) remain. Z shifts by e_n preserve membership of T, so there is no nonexceptional cosine correction for those rows. If theta>0, at z=u+e_1 the first difference has nonzero (cos(theta)-1)*chi, whereas the second is zero; at z=u+e_(n-1) the roles reverse. Indeed the u slice contains just boundary (a,b)=(0,0) with c free, and the two relevant odd shifts toggle a and b separately. Neither test column is exceptional. At theta=0 the two differences have distinct nonzero exceptional-delta coefficients at e_1+e_n and e_(n-1), respectively. Thus the original linear relation is trivial throughout the closed interval. Full rank 3n follows.

## 4. Small odd sizes n=5,7

Use the already independently verified supports in little-endian integer codes:
  S5={1,5,8,13,14,16,17,21,24,29,30},
  S7={1,13,32,42,43,64,65,77,96,106,107}.
These are sharp size 11. Substitute t=tan(theta/2), multiply each row of the exact derivative matrix by 1+t^2. Every entry is an integer polynomial of degree at most two. The two square minors at the following columns (z codes, row order X,Y,Z per qubit) suffice:

n=5:
  [1,2,3,4,5,6,7,8,9,12,16,17,19,22,28]
  [1,2,3,4,5,6,7,8,9,10,11,12,13,14,16]
n=7:
  [1,2,3,4,5,6,7,8,12,16,24,32,33,48,64,65,67,70,76,88,112]
  [1,2,3,4,5,6,7,8,10,11,12,13,16,17,21,32,33,34,38,42,64]

Exact polynomial determinants D1,D2 have degrees (30,27) and (42,35), respectively. Their monic rational gcd is (1+t^2)^4 and (1+t^2)^6, respectively. An integer polynomial Bezout identity A*D1+B*D2=K*(1+t^2)^e with K>0 is verified exactly (e=4,6 respectively). Thus the minors cannot both vanish at any real t, in particular 0<=t<=1. Full rank follows, including the endpoint.

## 5. Certificates and scope

Reproduce the exact small-size determinants, gcds, and Bezout identities with the attached Python/SymPy checker (uses integer polynomial arithmetic, not numerical ranks). Its other checks are diagnostics: sparse exact cosine checks at every odd n=7..101, direct source-circuit Laurent checks n=7,9,11, and selected exact modular ranks n=9,11. The unbounded conclusion is the proof in Sections 1–3, not an extrapolation from tests.

The strict Lean certificate supplies the actual integer numerator matrices for the two small sizes, polynomial coefficient lists, Bezout identities, determinant evaluations and arithmetic bounds. The remaining analytic Jacobian/complex Hilbert space, interpolation and implicit-function bridges are explicit mathematics, not an end-to-end Lean claim. See the dossier for exact certificate filenames, blobs and completed check counts. The rank theorem is a new companion requiring independent review; source originality and verified count of the already solved odd cosine question are unchanged.
