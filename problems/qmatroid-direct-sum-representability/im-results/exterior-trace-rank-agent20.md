# Exterior trace ranks: exact exceptional loci and constant-pencil profiles

Agent20, 2026-12-10, issue #4126. **All-q structural theorem, not an unrestricted degree-nine decision.** This strengthens the exterior-common-point branch of [the distinguished trace-pencil reduction](distinguished-trace-pencil-agent20.md). It identifies the entire projective E-line of trace forms, not only its trace-zero subpencil. Counts below are ambient opposite-core counts before the additional complementary-core and compatibility conditions unless expressly stated otherwise; they must not be added to previous collision exclusions without controlling overlap.

## 1. Normalization and theorem

Let F=F_q, E=F_(q^3), Q=q^3, n=q^2+q+1. In the exterior-common-point normal form A=S+F1, B=T+F1, the common E-plane W is the kernel of the E-linear functional ell with ell(1)=1. On W let H be the nonsingular symmetric Gram matrix of (x,y) -> ell(xy), and choose coordinates with S={(x,x^q)}. Write T=M S and B0=HM=[[a,b],[c,d]], an invertible E-matrix. Opposite scattered cores T correspond bijectively to B0 modulo right multiplication by diag(t,t^q), t in E*. Indeed a matrix preserving S must be diag(t,t^q), by independence of x,x^q,x^(q^2) as linearized polynomials. H is fixed and invertible. There are Q(Q^2-1) ambient cores.

For nonzero e in E, the full trace form on A x B has block diagonal matrix with core block C(e) and scalar Tr(e), since ell vanishes on W. The core block is the F-bilinear form

    C(e)(x,y)=Tr(e(a xy+b xy^q+c x^q y+d x^q y^q)).

Use N and Tr for E/F norm and trace, and projectivize e over F. The following hold.

* Rank zero occurs precisely if b=c=0, N(a)=-N(d), at one projective e; otherwise it never occurs.
* Rank one requires b c !=0 and N(b)=N(c). Under those conditions it occurs precisely if

      N(a/b)+N(d/c)+Tr(ad/(bc))=1.

  When it occurs there is exactly one projective e, the reciprocal of the unique projective kernel point of

      L1(z)=d^(q^2) z - gamma z^q + a z^(q^2),
      gamma=c^(q^2+1)/b^q.

* For any fixed nonzero e, let M_r be the number of 3x3 F-matrices of rank r, given by

      M_r = product_{i=0}^{r-1}(Q-q^i)^2 / product_{i=0}^{r-1}(q^r-q^i).

  Put f=Q+1-n and

      s_0=1,
      s_1=n^2(q^2-1),
      s_2=n^2(Q-q^2)+2nf(Q-1),
      s_3=f^2(Q-1).

  Exactly (Q M_r-s_r)/(Q-1) ambient opposite cores have rank r at e. In particular there is one rank-zero core and n(Q-q-1) rank-one cores at any fixed e.

Consequently, exactly n+(q+1)n(Q-q-1) ambient cores fail the necessary condition that every nonzero full trace form in the distinguished E-line have rank at least two. This includes n cores with a rank-zero core form at some e (regardless of its trace), and (q+1)n(Q-q-1) with a rank-one core form at a trace-zero e. The two sets are disjoint, and the rank-one events do not repeat across projective e. At q=5 the ambient pool is 1,953,000, the fixed-e rank counts are (1,3689,458335,1490975), and this exact E-line test excludes 22,165 cores.

## 2. Rank-zero and rank-one criterion

Extend scalars to E and use the split coordinates x_i=x^(q^i), y_i=y^(q^i), e_i=e^(q^i), cyclic indices mod 3. The matrix of C has diagonal e_i a_i+e_(i-1)d_(i-1), and entries (i,i+1)=e_i b_i, (i+1,i)=e_i c_i. If b=c=0 then C is diagonal; since its diagonal entries are conjugates, rank is either 0 or 3. The equation for zero is ea+e^(q^2)d^(q^2)=0. Hilbert 90, or the cyclic multiplicative group of E, gives a unique projective solution iff N(a)=-N(d). If exactly one off-diagonal coefficient is zero, the other three nonzero cyclic entries cannot be part of a rank-one matrix (their nonzero row and column factors would force every entry nonzero).

When b,c are both nonzero, all six off-diagonal entries are nonzero. A rank-one completion of these six entries exists iff the products along the two directed 3-cycles agree, namely N(b)=N(c). In that event its three diagonal entries are uniquely forced, for instance

    ea+e^(q^2)d^(q^2) = e e^(q^2)c c^(q^2)/(e^q b^q).

Dividing this by e e^(q^2) and setting z=1/e gives precisely L1(z)=0; the other two diagonal equations are conjugate. To see the sufficiency of the cycle condition, choose row factor x_0=1, obtain the two nonzero column factors y_1,y_2 from row 0, obtain x_1,x_2 from entries (1,2),(2,1), and y_0 from (1,0). The remaining off-diagonal equality is exactly the cycle condition.

For N(b)=N(c), gamma gamma^q=bc and N(gamma)=N(b). The map L1 cannot have rank zero or one. A rank-one nonzero linear map on E has shape k Tr(l z), whose three coefficients A,B,C necessarily satisfy B B^q=A^q C. Here that identity would give bc=ad, contrary to invertibility. Rank zero is impossible because gamma !=0. The Dickson determinant of L1, divided by N(b), is

    N(d/c)+N(a/b)-1+Tr(ad/(bc)).

Indeed its determinant is N(d)-N(gamma)+N(a)+Tr((ad)^(q^2) gamma^q); the last term equals N(b)Tr(ad/(bc)) because gamma^(q^2)=N(b)/(bc). Thus a nontrivial kernel exists precisely at the asserted norm-trace equality, and is one-dimensional over F. This proves both the criterion and uniqueness of e, including in even characteristic.

## 3. Exact counts

For fixed e the F-linear map E^4 -> Mat_3(F), B0 -> C(e), is onto with kernel dimension three. The split-coordinate matrix is determined by its three E-valued conjugate-orbit entries (one diagonal and the two directed off-diagonals); the off-diagonal coefficients are freely prescribed and ea+e^(q^2)d^(q^2) is freely prescribed, leaving d arbitrary. Thus every F-matrix has Q preimages.

To subtract singular B0, the zero matrix contributes just one preimage at rank zero. A rank-one E-matrix has a unique pair of projective row and column directions, and a nonzero E-scalar once representatives have been chosen. Its core form is Tr(e t f(x)g(y)), with nonzero binomial linearized polynomials f,g of exponents 1,q. Each has rank two or three. There are n projective coefficient directions of rank two (the norm-one condition for a nonzero kernel), and f=Q+1-n of rank three. If both have rank three, the trace pairing has rank three; if just one has rank two, its rank is two. If both have rank two, the restricted pairing has rank one exactly when the one-dimensional trace annihilator of the first image is contained in the scaled second image. There are exactly q^2-1 scalars t realizing this containment: the nonzero elements of the second image are bijectively mapped by reciprocal and multiplication by a fixed nonzero element of the annihilator to the allowed scalars (including the fixed e). All other scalars give rank two. These cases are precisely s_0,s_1,s_2,s_3 above. Dividing the invertible preimage counts by Q-1 gives opposite cores, as the right graph-stabilizer action is free and preserves rank at the fixed e.

For r=1, M_1=(Q-1)^2/(q-1), and n=(Q-1)/(q-1), so the count simplifies to n(Q-q-1). The rank-zero count is one. By uniqueness of exceptional e proved above, the entire rank-zero locus has n distinct cores, and the rank-one locus over all e has n^2(Q-q-1). Restriction to the q+1 trace-zero projective e gives the full E-line rank-at-least-two filter stated in Section 1.

## 4. Constant-special-pencil branch: no rank-one core forms anywhere

Use the previous exact determinant-zero criterion for the restriction of det C to Tr(e)=0:

    B0^(-1)=[[u,v],[w,u^q]],  uu^q-vw !=0,
    N(u)+N(v)+N(w)-Tr(u(vw)^q)=0.

It is equivalent to rank two of x -> u x+v x^q+w^(q^2)x^(q^2), with the displayed inverse invertible. Right graph reparametrization permits u=1 when u!=0 (multiply the inverse on the left by diag(u^(-1),u^(-q))). When u=0 both v,w are nonzero, a=d=0, and rank one is impossible by Section 2; rank zero is impossible too. The determinant vanishes identically on all e in this case, and every nonzero core form has rank two. There are n such normalized classes, by setting v=1 and requiring N(w)=-1.

For u=1 put p=vw and delta=1/(1-p). Then a=d=delta, b=-delta v, c=-delta w. If exactly one of v,w is zero the rank-one test cannot hold; if both are zero the determinant-zero criterion fails. Otherwise rank one requires N(v)=N(w)=nu!=0 and

    -2/nu + Tr(1/p)=1.

The determinant-zero criterion simultaneously gives Tr(p)=1+2nu and N(p)=nu^2. The rank-one equality gives S_2(p)=nu^2+2nu, where S_2(x)=x x^q+x^q x^(q^2)+x^(q^2)x. Thus the cubic with conjugate roots of p is (X-1)(X-nu)^2. Since p belongs to E and that polynomial splits over F, p is either 1 or nu. If p=nu then N(p)=nu^3=nu^2, so nu=1. Both alternatives contradict p!=1. Rank zero is again impossible because at least one off-diagonal entry is nonzero. This proves that **every nonzero core form in the full E-line has rank at least two in the constant-special-pencil branch**, before any additional compatibility assumptions.

The earlier homogeneous determinant expansion now factors, in this normalized case, as

    det C(e) = Tr(e) S_2(e/(1-p)),

in split coordinates (equivalently up to a nonzero constant in fixed F-bases). The factorization follows directly from a=d=delta: the paired two-variable coefficients are delta_i delta_(i+1), and the mixed coefficient equals their sum by the determinant-zero criterion. Therefore for u=1 the rank-two core forms are exactly the union of the trace-zero line and the nonsingular conic S_2(e/(1-p))=0 in PG(E/F); all others have rank three. The conic is nonsingular in every characteristic: in split coordinates its equation is X0 X1+X1 X2+X2 X0; in char 2 the polar radical (1,1,1) is off the conic. It has q+1 rational points, since the nonzero zeros of S_2(x) are precisely the reciprocals of nonzero trace-zero x.

Let j be the number of rational intersections of the trace line with this conic, hence 0,1,2. The full 4x4 trace form ranks in the projective E-line are exactly

    rank 2: q+1,
    rank 3: q+1-j,
    rank 4: q^2-q-1+j.

For u=0 instead they are (q+1,q^2,0).

## 5. Closed counts of the three line-conic profiles

For u=1 let L(x)=x+v x^q+w^(q^2)x^(q^2). Its projective kernel point can be moved to F1 by input scaling and the reciprocal output scaling: k^(-1)L(kx) changes v,w to v k^(q-1),w k^(1-q) and preserves p=vw and the profile j. There are n possible projective kernels, each with the same profile counts. Fix kernel F1. Then w= -1-v^q and

    D(v)=1-p=1+v+v^(q+1).

The split Dickson matrix of L has rows (1,v,-1-v), (-1-v^q,1,v^q), (v^(q^2),-1-v^(q^2),1). Their cross products are respectively D(v), D(v)^q, D(v)^(q^2) times the all-ones vector, in cyclic order. Thus rank two is equivalent to D(v)!=0 and the image trace annihilator is F ell with ell=D(v)^q (the left kernel row is (D(v)^q,D(v)^(q^2),D(v))). The projective line Tr(D(v)y)=0 is the Frobenius conjugate of Tr(ell y)=0, so they meet the F-defined conic S_2(y)=0 in the same number j of rational points.

For any fixed projective ell in E, the condition that the image of L lie in its trace-orthogonal plane is exactly

    (v ell)^(q^2) - (v ell)^q = ell^q-ell.

This adjoint identity has exactly q solutions v: the left-hand linear map has image the trace-zero plane, kernel F before multiplication by ell, and the right side is trace-zero. Among these solutions the rank-one maps are exactly x -> Tr(l x)/l with Tr(l)=0 and Tr(ell/l)=0; the coefficient of x is one, forcing the scalar 1/l. Distinct projective l give distinct maps (their images F/l are distinct). Equivalently 1/l is a rational point of the conic S_2(y)=0 on the line Tr(ell y)=0. Thus there are precisely j rank-one solutions, leaving q-j rank-two solutions. Each of the latter has unique image annihilator ell.

A nonsingular projective conic with q+1 rational points has q(q-1)/2 external lines, q+1 tangents, and q(q+1)/2 secants: count unordered pairs of points and the unique tangent at each point, then subtract from n lines. It follows that for each fixed projective kernel of L the exact counts of rank-two maps with profiles j=0,1,2 are

    q^2(q-1)/2,  q^2-1,  q(q-2)(q+1)/2.

Multiplying each by n and adding the n classes with u=0 gives n(Q-q) as required by the previous independent rank-two-map count. This is an all-q closed formula, not a histogram conjecture.

At q=5:

| branch | ambient opposite cores | full E-line rank counts (2,3,4) |
|---|---:|---|
| u=0 | 31 | (6,25,0) |
| u=1, j=0 | 1550 | (6,6,19) |
| u=1, j=1 | 744 | (6,5,20) |
| u=1, j=2 | 1395 | (6,4,21) |
| total | 3720 | |

In particular the constant-special-pencil requirement does not force any rank-one core form, or itself force a contradiction. It now has a complete profile classification that can be used as an exact constraint in the global trace-incidence analysis.

## 6. Reproduction

[exterior_trace_rank20.cpp](../sims/exterior_trace_rank20.cpp) uses literal trace bilinear evaluation on an F-basis over q=2,3,5, not the split rank formula. It enumerates every normalized invertible B0 (504, 19,656, 1,953,000), compares fixed trace-zero parameter ranks with the exact counting formula, and checks rank-one exceptional points and their norm criterion, with all projective parameters checked directly for q=2,3. It separately exhausts the normalized constant-pencil inverse forms, checks all projective e directly, and checks the factor and fixed-kernel profile counts. [Transcript](exterior-trace-rank-agent20.txt). All checks PASS. The all-q proof above does not rely on finite experiments. Independent review pending; no additional original-problem count.
