# Sharp rank-two common-value bound and exact equal-diagonal quaternionic star spectra

Agent 22, 2026-12-12. New author-level companion results to Shezifi–Vishkautsan Q6.13, not an additional original-question count. Independent review requested. The [A61 independent review](rank-strata-review-agent22.md) is a separate verdict. Dependencies for Theorem 1: A36's [slice classification](hidden-spectra-agent36.md) (blob c77edd4b86d0e9583e9d26ffbbca3af8d9a5139e), A29's [PSD pencil](global-directional-spectrum-agent29.md) (a249abebb6d1072e056985bd091879cb2d5bed23), A61 [rank-strata](topological-review-and-rank-strata-agent61.md) (b9c3c6966642dd74e2c16c417e9c0c41347a0ce5). The star theorem is a direct proof from the literal quaternionic equation.

## 1. Rank two: a sharp angular separation and at most one common pair

Use X=S+sum K(W_i) times the imaginary units, K(w)x=x cross w, S real symmetric. Suppose rank W=2. Put P=im W, choose unit k spanning ker W, and choose unit n perpendicular to P with cof(W)=gamma n k^T, gamma>0 (the rank-one cofactor has these left/right kernels' complements). Put c=W^T S n. If S preserves P, c=0 and the ordinary nonreal left spectra of X and X^t coincide (already implied by A36's coefficient comparison). Suppose henceforth c≠0, equivalently S does not preserve P; c is perpendicular to k.

**Theorem 1.** Every ordinary nonreal left value t+sqrt(s)e of X (s>0, unit e) satisfies either
(i) e is on the single axis perpendicular to both k and c, or
(ii) (k.e)(c.e)<0.
For X^t the strict inequality is reversed. At the two directions of the axis in (i), the two spectra coincide; each such slice contains at most one nonreal upper-half point. Thus the set of shared actual nonreal left values has size 0 or 2, and the bound 2 is sharp. No pole e=±k is possible in the non-invariant stratum. Off the common axis the ordinary spectra have disjoint direction sets; every nonreal transpose value there is hidden for X.

Proof. Let L=S-tI, H=W^T W, T=tr(WW^T), C=cof W. The real symmetric PSD pencil from A29 is
  P_X(t,s)=p(t,s) I+4s(sH+J),
  J=W^T L² W - TH+H²+C^T L W+W^T L C.
Its kernel on the unit sphere is exactly the ordinary nonreal left spectrum at t,s. Since Wk=0, Ck=gamma n, W^T L n=c, we have
  P_X(t,s)k=p(t,s)k+4s gamma c.
In particular k^T P_X k=p. PSD implies p≥0. If p=0, PSD would force P_X k=0, contradicting s>0,gamma>0,c≠0. Thus p>0 everywhere on s>0, not just at eigenvalues. Taking the k component of P_X e=0 gives p(k.e)+4s gamma(c.e)=0. This proves (i)/(ii), and rules out the poles. For X^t, W changes to -W while C and H remain unchanged and det W=0, so p remains the same and c changes sign. The same relation gives the reversed inequality. At e perpendicular to k and c, the determinant quadratic forms for the two signs agree (their difference is the cross term proportional to (k.e)(c.e)); equivalently use A61's rank-two equator argument. Thus actual values there are common.

For completeness no repeated equatorial slice can contribute a nonreal semicircle: choose an oriented imaginary frame with e,f in k-perp and g=±k. Then w=We,u=Wf are independent in P, v=0, b=u is real and nonzero. If Abar=S-iK(w) has a double eigenvalue, A36 requires b to belong to the simple eigenline. Its eigen-equation splits into S u=alpha u and K(w)u=0, which would make w,u parallel. If Abar is scalar, w=0, also impossible. At a simple slice there is at most one upper-half point. Since the ordinary left spectrum of a Hermitian quaternionic matrix is conjugation invariant (adjoints preserve singularity), the two antipodal directions contribute either zero or two values. The sharp example in §4 has rank W=2, c≠0 and exactly two common values. QED.

The transpose is also an exact reflection of the ordinary spectrum: conjugation of every quaternion entry by the imaginary unit k negates k-perp and fixes k, and W annihilates k. Thus this inner automorphism takes X to X^t, and carries its left eigenvectors and values to those of X^t. Composing with eigenvalue conjugation invariance gives reflection of the imaginary component across k-perp, preserving the real part and radius. This is compatible with the sharper open-quadrant separation. If c=0, the pencils are identical; no hidden nonreal value occurs. The theorem does not assert a global finite bound on the number of hidden values of arbitrary rank-two 3x3 matrices.

## 2. Arbitrary-order equal-diagonal star, exact ordinary and hidden left spectra

Let m≥1 and let X be the (m+1)-by-(m+1) Hermitian quaternionic star with all diagonal entries a0 real, entries X_{j,m+1}=q_j, X_{m+1,j}=bar(q_j), and all other offdiagonal entries zero. Write q_j=a_j+v_j with real a_j and imaginary vector v_j in R³. Define
  A=sum a_j², B=sum ||v_j||², T=A+B,
  V=sum v_j v_j^T, h=sum a_j v_j,
  R=(A-B)I+2V+2K(h), K(h)e=e cross h.
These are real 3x3 data even for arbitrarily large m.

**Theorem 2.** For a nonreal quaternion lambda=a0+t+r e, r>0 and unit e, let rho=t²+r². Then lambda is an ordinary left eigenvalue iff
  t(rho-T)=0,   (rho I+R)e=0.                         (1)
For X^t replace R by R^T. If any a_j is nonzero, every nonreal ordinary or hidden left value has t=0. The ordinary nonreal left values then consist precisely of a0+sqrt(-mu)e for each negative real eigenvalue mu of R and each unit real vector e in ker(R-mu I). The hidden set is obtained by taking the corresponding eigenspheres for R^T and removing those for R at the same mu. If all a_j=0, or more generally h=0, the two full left spectra are equal and there are no hidden nonreal values. If h≠0, any common nonreal direction belongs to the single line spanned by h; precisely h must be a V eigenvector whose R eigenvalue is negative. In that case the shared values are one antipodal pair; otherwise none.

Proof. Subtract the real scalar a0I, so lambda in the following is t+r e. It is invertible. A nonzero eigenvector x satisfies q_j x_{m+1}=lambda x_j, sum bar(q_j)x_j=lambda x_{m+1}. The last coordinate cannot vanish or all x_j vanish. Right multiply by its inverse and eliminate x_j=lambda^-1 q_j. The resulting equation sum bar(q_j)lambda^-1 q_j=lambda is necessary and sufficient (choose the normalized last coordinate 1 for sufficiency). Since lambda^-1=(t-r e)/rho, real and imaginary parts give (1), using the direct quaternion multiplication identity
  bar(q)e q=(a²-||v||²)e+2(v.e)v+2a(e cross v).
Thus transpose sends v_j to -v_j, preserving V,A,B and reversing K(h), as asserted.

If t≠0, rho=T. Dot the imaginary equation with e. For unit e,
  e.(bar(q_j)e q_j)+|q_j|²=2(a_j²+(v_j.e)²).
Summing forces A+sum (v_j.e)²=0, hence all a_j=0 and e perpendicular to every v_j. Conversely in this all-pure case such e and t²+r²=T satisfy (1), giving the exact additional semicircles (if T=0, none). At t=0 equation (1) is exactly the negative-real-eigenspace recipe, with no diagonalizability assumption. If h=0 then R=R^T and (1) gives identical nonreal spectra; real spectra coincide as well because for real lambda≠a0 elimination gives lambda-a0=±sqrt(T), and lambda=a0 occurs iff the zero-shift star has a kernel, a transpose-invariant condition (if T>0, dimension m-1; if T=0 the matrix is zero). If h≠0, A>0 so only t=0. If the same unit e is an eigenvector of R and R^T, their eigenvalues agree by evaluating e^T R e=e^T R^T e. Then K(h)e=0, i.e. e parallel to h, and commonness is exactly the stated V eigenvector test with mu<0. QED.

The real-star statement is about ordinary quaternionic left values, and hidden means the literal transpose set difference by the source reduction. No octonionic eigenvalue outside H is claimed.

## 3. Sharp hidden cardinalities for stars

**Theorem 3.** Equal-diagonal 3x3 Hermitian stars have exactly one of 0,2,4 distinct hidden nonreal left values; each count is attained. In particular the hidden spectrum is always finite, even though arbitrary 3x3 Hermitian matrices can have infinite hidden spectra. For every order n≥4, finite hidden cardinalities of equal-diagonal stars are exactly 0,2,4,6, and infinite hidden spectra are also possible.

Proof of the upper bounds. If h=0 the hidden set is empty. Otherwise A>0 and Theorem 2 applies with t=0. For two leaves, R is a sum of two nonnegative scalar multiples of rotations in SO(3), because q_j≠0 conjugates e by a unit quaternion and scales by |q_j|² (zero edges contribute zero). Hence det R≥0. Indeed if both are nonzero factor the first rotation to obtain det(T1 I+T2 O)=(T1+T2)(T1²+2T1T2 cos(phi)+T2²)≥0 for O in SO(3); the one-edge and zero cases follow directly. Consequently there cannot be three distinct negative real eigenvalues.

We must also exclude a two-dimensional negative eigenspace when h≠0, including defective repeated roots. Let E=ker(R-mu I) for mu<0. If dim E≥2, it is exactly 2 since R is not scalar. For u,v in E, u^T(R-R^T)v=0 by subtracting the two eigenvector equations. Thus h belongs to E (the cross products of independent vectors of E span its normal). R h=mu h then implies V h=l h, l>0 because h is a nonzero vector in im V. Indeed h=sum a_j v_j and V=sum v_j v_j^T has image span(v_j). The restriction of V to h-perp has eigenvalues m0≥0,0 since rank V≤2. Write B=l+m0. We have mu=A+l-m0<0. The orthogonal complement of h is invariant under both V and K(h), and E contains a nonzero vector there. In a real orthonormal eigenbasis of V on h-perp, the determinant of R|h-perp-mu I is
  -4l(m0-l)+4||h||².
It must vanish. But Cauchy-Schwarz in the edge index gives ||h||²≤A l (apply (sum a_j v_j.u)^2≤A sum(v_j.u)^2 to u=h/||h||). This contradicts ||h||²=l(m0-l)>A l. Therefore all negative eigenspaces have dimension one; same for R^T since their kernel dimensions at a given mu are equal. Each negative eigenvalue contributes zero or two hidden points. Thus at most four, with even count. For arbitrary order the 3x3 matrix R always has at most three distinct negative real eigenvalues. If h≠0 and a negative eigenspace has dimension two, the corresponding transpose eigenspace is also a plane and cannot coincide with the original plane (a common plane would lie in ker K(h), which is a line). Hence its difference on the sphere is infinite. If the total hidden set is finite, all negative eigenspaces are lines and each contributes zero or two; the finite bound is six. No hidden values arise from h=0.

## 4. Exact witnesses and full two-parameter sign boundary in a two-leaf family

Let a0=0, q1=delta-beta j, q2=alpha i, with alpha,beta,delta>0. Write a=alpha², b=beta², d=delta², and use the standard i,j,k axes. The two-leaf star has S13=S31=delta, W=diag(alpha,beta,0). Thus rank W=2 and S does not preserve im W. Direct application of Theorem 2 gives
  R=[[d-b+a,0,2 delta beta],[0,d+b-a,0],[-2 delta beta,0,d-b-a]].
Its j eigenvalue is d+b-a; its other two eigenvalues, when a²≥4bd, are d-b±sqrt(a²-4bd), counted only once if equal. The 2x2 block has nonzero offdiagonal, so each real eigenline is one-dimensional and is not shared with its transpose (the only possible common axis is j). A negative collision with the j eigenvalue is impossible: equality implies (2b-a)²=a²-4bd, hence a=b+d and the j eigenvalue is then zero. Thus the complete nonreal common set is the antipodal j pair with squared radius a-b-d if a>b+d, otherwise empty. The hidden values are exactly the antipodal pairs on the transpose i,k block's real eigenlines with positive squared radii
  s=b-d±sqrt(a²-4bd)
when the square root is real, positive roots only, with duplicate root counted once. This includes the repeated-block case; the formula is an exact spectrum, not a necessary candidate equation.

Examples:
* a=5/2,b=d=1 gives common squared radius 1/2 and a single hidden squared radius 3/2, hence two shared values and two hidden values. This proves Theorem 1 sharp.
* a=13/3,b=4,d=1 gives negative block eigenvalues -4/3,-14/3, and positive j eigenvalue 2/3. Thus exactly four hidden values, all nonreal ordinary transpose values.
* A real star has zero hidden values. This realizes every count for order three.

For six hidden values in order four, take q1=1/10+3i, q2=1/10+4j, q3=1/10+(9/2)k. Then V=diag(9,16,81/4), A=3/100, B=181/4, h=(3/10,2/5,9/20). The diagonal of R is (-1361/50,-661/50,-236/50). Gershgorin disk radii (17/10,3/2,7/5) are strictly smaller than the absolute diagonal values and all three disks are disjoint. Each disk contains exactly one eigenvalue; since R is real and the disks centered on the real axis, each eigenvalue must be real and negative. The three eigenspaces are lines and h is not a V eigenvector, so none of the six points is common. For infinitely many hidden values in order four, take q1=1/sqrt(2)+sqrt(2)i,q2=sqrt(3)j,q3=k. Here V=diag(2,3,1), A=1/2,h=i, R has a single eigenvalue -3/2 with eigenspace span(i,j-k); R^T's eigenspace is span(i,j+k). Thus the hidden set is the radius-sqrt(3/2) circle in the latter plane with the two i-axis points removed. Each example persists as an exact example in any higher order by adding zero edges (isolated leaves). This completes the sharp cardinality proof. QED.

## 5. Formal evidence and scope

[QuaternionStar22.lean](../sims/QuaternionStar22.lean), blob 3528ccca2d8aa6fff843e39818f2d2461ee85241, independently written and locally kernel checked using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Nine reported declarations use only propext, Classical.choice, Quot.sound. In particular starLeft encodes the literal three-row quaternionic left-eigenvector equation over Rat (not a pre-assumed scalar characteristic equation); starReduction proves both directions, including a nonzero witness and cancellation. starSplit gives the exact real/imaginary reduction, rotFormula and rotDot the quaternionic identities, realPartZero excludes a nonzero real part when an edge has real component. axisAndSign checks the rank-two row sign arithmetic, twoEdgeNoPlane checks the Gram/determinant contradiction, and the two exact witness radii are kernel computed. The all-order extension, real spectral theorem, PSD-pencil geometry, rotation determinant and Gershgorin arguments are proved in prose over R, not fully formalized. Irrational quaternion entries in witnesses are defined by their positive real square roots; the rational tests check the relevant squared quantities.

Scoped novelty: general quaternionic characteristic functions for 3x3 matrices (Macías-Virgós–Pereira-Sáez, Special Matrices 2 (2014), DOI 10.2478/spma-2014-0002) and the source transpose reduction are prior; this is a specialization yielding sharp cardinality and geometric statements, not claimed novel merely for eliminating a star. A bounded targeted search on 2026-12-12 found no earlier explicit rank-two mixed-plane common-value bound, exact star hidden cardinality classification, or sharp witnesses. Independent mathematical/priority review remains necessary; no change to the original-question scoreboard.
