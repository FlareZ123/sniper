# Complete equality classification for rank-two spectral perturbations at every subset size (A88)

**Status.** Author-level exact theorem for all real positive spectra with at least n-2 identical eigenvalues, all subset sizes. Generalizes the earlier codimension-two classification to every interior subset size and gives mixed-sign exactness throughout. This is not a sharp-value classification in the strict region or for unrestricted spectra. Independent review and external priority pending.

## 1. Statement

Let K be real SPD, L=K^{-1}, and prescribe the eigenvalues of L as t (n-2 copies), t+B_1, t+B_2, with t>0, t+B_i>0. If one or both B_i vanish, x_k(lambda(K))=y_k(lambda(K)) at every k: a constant-diagonal rank-one perturbation of tI makes all principal-minor polynomials depend only on subset size. For arbitrary spectra the endpoints k=1,n-1 are exact (the known constant-diagonal balancing arguments). We therefore assume n>=4, both B_i nonzero, and 2<=k<=n-2. Write m=n-k, d=B_1 B_2, q=(B_1+B_2)/n,

    d_2 = 2d/(n(n-1)),   D_m = binom(m,2)d_2,
    H_m = (2t+m q)/(t^2+m t q+D_m),
    G_m = (m-2)/t+H_m = y_k(lambda(K)).                     (1)

Put c=1/H_m and

    X=(t-c)/(m-1)=(t^2-D_m)/((m-1)(2t+m q)),
    b=(2tc-t^2)/binom(m,2).

When X>0 define

    w=b/(2X)=t(tq+(m-1)d_2)/(t^2-D_m).                       (2)

Then:

* If B_1 B_2<0, x_k=y_k for every such k and every SPD contrast. The orientation may depend on k.
* If B_1 B_2>0, x_k=y_k if and only if X>0 and

      min(B_1,B_2) <= (n-1)w <= max(B_1,B_2).                 (3)

  Otherwise x_k<y_k by compactness of the orthogonal orbit.

Every equality case with nonzero B_i has an explicit common-block construction. Order B_1>=B_2 and put w_1=B_1+B_2-(n-1)w and

    v^2=((n-1)w-B_2)(B_1-(n-1)w)/(n-1).

Take L=tI+B with B=[[w 11^T, v 1],[v 1^T,w_1]], 1 of length n-1. In the mixed-sign case the squared cross entry is automatically positive; in the same-sign case condition (3) guarantees it is nonnegative. Every m-subset then has the same inverse trace G_m.

For same-sign shifts let p>=s>0 be the magnitudes. The positive update B_i=p,s has exact equality threshold

    (p-(n-1)s)t^2-2(m-1)ps t-p^2 s m(m-1)/(n-1)>=0.         (4)

This is possible iff p/s>n-1, and then exactly at or above the unique positive root. The negative update B_i=-p,-s, t>p, has threshold

    (p-(n-1)s)t^2+2(m-1)ps t-p^2 s m(m-1)/(n-1)>=0.         (5)

Set R_0=1+k(k-1)/(n-1)=1+(n-m)(n-m-1)/(n-1). For p/s<=R_0 equality is impossible at every t>p. For R_0<p/s<n-1 equality holds exactly on p<t<=T, where T>p is the unique upper root of (5). For p/s>=n-1 equality holds for all t>p. At m=2 this recovers the earlier [pair theorem](rank-two-pair-equality-agent88.md); for p=s and real n>=4 it gives strict nonattainment at every interior k, agreeing with the earlier all-interior two-level gap.

## 2. Inverse trace and exact incidence reduction

By the Schur-complement and Jacobi identities, the original k-subset residual is g_T=tr(L_T^{-1}) for its complementary m-subset T; the volume law becomes proportional to det L_T. All weights are strictly positive. Therefore equality of the worst-orientation optimum with the volume mean is equivalent to the existence of an orientation where all g_T are equal to G_m.

Write B=L-tI, w_i=B_ii and D_ij=det B_{ij,ij}, with D_ii=0. Since rank B<=2,

    W_T=sum_{i in T} w_i,   D_T=sum_{i<j in T} D_ij,
    det L_T=t^(m-2)(t^2+t W_T+D_T),
    g_T=(m-2)/t+(2t+W_T)/(t^2+t W_T+D_T).                  (6)

These follow by expanding the characteristic polynomial of B_T, whose principal minors of order >=3 vanish, and taking a logarithmic derivative in t with B fixed. The uniform means of W_T,D_T are m q,D_m, since sum w_i=B_1+B_2 and sum_{i<j}D_ij=d. Thus averaging (6) with determinant weights gives (1).

Now g_T=G_m for every T iff, upon multiplication by the positive denominator,

    D_T=(c-t)W_T+2tc-t^2.

Equivalently the sum over edges of every m-subset of

    r_ij=D_ij+X(w_i+w_j)-b

vanishes. The edge-to-m-subset inclusion map is injective for 2<=m<=n-2. Here is an elementary proof, avoiding any external rank theorem. If all edge sums over m-subsets are zero, fix distinct i,j and compare sets U union {i} and U union {j}, for every (m-1)-subset U outside i,j. Thus the sum over U of r_iu-r_ju is zero. Since 1<=m-1<=n-3 and there are n-2 available elements, any two such elements can be exchanged in these subsets. All differences r_iu-r_ju are equal, and their (m-1)-fold sum is zero, so they vanish. For each fixed u all incident edges are therefore equal; symmetry makes all edges the same constant. Its m-subset sum is binom(m,2) times the constant, hence zero. This proves injectivity, including m=2.

Consequently equality for every m-subset is exactly equivalent to the individual pair equations

    D_ij=-X(w_i+w_j)+b=(h_i+h_j)/2,
    h_i=b-2X w_i.                                          (7)

This is the key new reduction: even at large interior m, the rank-two perturbation is governed by pairwise equations, with m-dependent coefficients.

## 3. Necessary same-sign conditions

Assume d>0. Then B=epsilon AA^T for real n-by-2 A, epsilon=sign B_1. Let l_i=||A_i||^2, z_i=A_i1^2-A_i2^2, y_i=2A_i1 A_i2. As in the pair proof,

    D=(l l^T-z z^T-y y^T)/2,
    w_i=epsilon l_i.

Thus rank(D)<=3, D has at most two strictly negative eigenvalues, D_ij>=0. Equation (7) gives a^T D a=-sum h_i a_i^2 on sum a_i=0. At most three h_i can be strictly positive. If an h_i is negative, every other h_j is strictly positive by pair nonnegativity. This is impossible for n>=5. When n=4 the only interior size is m=2; the rank-three kernel argument in Sections 3-4 of the [pair theorem](rank-two-pair-equality-agent88.md) excludes the remaining negative h_i case, using precisely its coefficients, which are identical to (7) at m=2. So all h_i>=0 with at least one zero.

For positive B_i, b>0 by (1), and X<=0 would force all h_i>0, impossible. For negative B_i, t>max |B_i| and D_m<t^2 (m<=n-2), giving X>0; also b<0 because t|q|>(m-1)d_2. This inequality follows from t>p>=s, (m-1)/(n-1)<1 and 2ps/(p+s)<=p. Thus w in (2) is defined and has the sign of B_i.

We must recheck the positivity in the planar argument because the coefficients are now m-dependent. Put x=t-c>0. Then

    m(m-1)x(w+X)=(m-1)(t^2-2tx)+m x^2
                 = ((m x-(m-1)t)^2+(m-1)t^2)/m >0.        (8)

In particular C=1+w/X>0. Set e_i=w-w_i=h_i/(2X)>=0. Choose a zero e_i row, rotate the planar factor to (sqrt(|w|),0), and write the other rows as (u_i,v_i). For every positive e_i, comparison with this chosen row gives

    v_i^2=X e_i/|w|>0,
    u_i^2=|w|-C v_i^2.

For two positive e_i,e_j the pair equation yields u_i u_j=-C v_i v_j. Therefore at most two positive e_i exist (three real ratios cannot have all pairwise products negative), and at least one because d>0. Summing all pair equations gives

    E=sum e_i=d/((n-1)X)=n w-B_1-B_2.                       (9)

One positive e_i implies E<=w^2/(w+X). Two positives imply equality in this bound: square the product equation and substitute the two squared row-coordinate equations, then cancel to get |w|=C(v_i^2+v_j^2). Thus w^2-(w+X)E>=0. Since w_1=w-E, multiplying by n-1 gives exactly

    (n-1)(w^2-(w+X)E)=((n-1)w-B_2)(B_1-(n-1)w),            (10)

for ordered B_1>=B_2. This proves necessity of (3) in all cases. The only reused exceptional n=4 argument is the already-proved m=2 case; no extrapolation of that exceptional rank argument is needed.

## 4. Sufficiency and mixed-sign exactness

The identity (9) holds directly from (1)-(2) whenever X>0, without assuming any orientation. For the displayed common-block matrix the eigenvalues of B outside its (n-2)-dimensional zero eigenspace are those of [[(n-1)w,sqrt(n-1)v],[sqrt(n-1)v,w_1]], with trace B_1+B_2 and determinant d by (10). It is therefore an orientation of the prescribed spectrum. Its pair determinants within the large block are zero, and cross-pair determinants are d/(n-1)=X(w-w_1). Hence every pair satisfies (7); the inclusion reduction proves every m-subset has g_T=G_m.

For mixed signs d<0, SPD ensures 2t+m q>0, and D_m<0 implies X>0. Identity (8) still holds, so w+X>0. By (9), E<0, whence w^2-(w+X)E>0 and the block construction always exists. No restriction on the magnitudes or contrast beyond SPD is needed.

## 5. Explicit transitions

For positive magnitudes p>=s, q=(p+s)/n, d_2=2ps/(n(n-1)), D_m=m(m-1)ps/(n(n-1)). With X>0, formula (2) gives w>q, so (n-1)w>s automatically. The upper condition (n-1)w<=p, multiplied by n(t^2-D_m), is exactly (4). A nonnegative left side requires p>(n-1)s. Its unique positive root lies above sqrt(D_m), since the original upper inequality fails there with zero right side. Hence (4) includes X>0, and the positive transition follows.

For the negative update put q_0=(p+s)/n and h=-w=t(tq_0-(m-1)d_2)/(t^2-D_m)>0. Then X>0 automatically. The interval condition is s<=(n-1)h<=p. The lower bound is automatic for t>p: multiplying its numerator by n gives the polynomial

    L(t)=((n-1)p-s)t^2-2(m-1)ps t+ps^2 m(m-1)/(n-1).

Its derivative at p is 2p((n-1)p-m s)>0 and increases for t>=p. Writing R=p/s>=1, L(p)/(p s^2)=(n-1)R^2-(2m-1)R+m(m-1)/(n-1), strictly increasing in R>=1 and at R=1 equal to (n-m)(n-m-1)/(n-1)>0. Thus the lower bound is strict. The upper bound reduces to (5). If A=p-(n-1)s>=0, its left side is positive for t>p, since the linear term dominates the constant already at p. If A<0, it is strictly concave, tends to -infinity, and at p has value p^2(p-R_0 s). Its derivative at p is 2p(p-(n-m)s). The identity R_0=1+(n-m)(n-m-1)/(n-1)<n-m follows from 2<=m<=n-2. If p/s<=R_0 the derivative is negative and the polynomial remains negative for t>p; otherwise exactly one root lies above p, giving the asserted interval.

## 6. Scope and reproducibility

This completes the equality/nonattainment classification for every real positive spectrum with at least n-2 identical eigenvalues and every subset size. For unrestricted spectra or the sharp value when equality fails, further work remains. It materially extends the preceding rank-two pair theorem by exact incidence inversion; the standard inclusion-matrix fact is elementary and proved here, not claimed novel. The source remains Amsel et al., arXiv:2602.05394v1, Sec. 4.2, Fornace Problem 4.7. The earlier conditional-marginal proof remains useful for an explicit two-level quantitative gap; the compound bound gives a different arbitrary-spectrum sufficient quantitative criterion. A scoped search for the specific rank-two spectral transition result did not identify a prior theorem; independent priority and mathematical review pending.

[Exact Python](../sims/rank_two_all_subsets_agent88.py) PASS 71435 parameter cases, 25607 explicit equality witnesses (positive 40131/3710, negative 12831/3424, mixed 18473/18473), and 21 exact inclusion-matrix rank computations. [Lean scalar checks](../sims/RankTwoAllSubsets88.lean) seven standard-only kernel PASS reports. The incidence and continuous matrix arguments are analytic; no finite enumeration is a premise.
