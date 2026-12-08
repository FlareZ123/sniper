# Exact pair-inverse equality for every rank-two spectral perturbation (A88)

**Status.** Author-level theorem for Fornace Problem 4.7, codimension two; exact equality/nonattainment classification for all real spectra having an eigenvalue of multiplicity at least n-2. This extends the two-level analysis to genuine three-level spectra, including a large new equality family. Independent review and external priority are pending. It is not a full classification of x_k for arbitrary spectra and k.

## 1. Statement

Let n >= 4, let L be real symmetric positive definite with eigenvalues t (n-2 copies), t+B_1, t+B_2, where t>0, B_1 and B_2 are nonzero and t+B_i>0. Put K=L^{-1}. The minimum residual trace for selecting n-2 columns of K is

    m(L) = min_{i<j} g_ij,   g_ij = tr(L_{ij,ij}^{-1}).

Its volume-sampling mean is independent of orientation:

    G = (n-1) e_1(L) / e_2(L)
      = (2t+2q)/(t^2+2tq+d_2),
    q = (B_1+B_2)/n,   d_2 = 2 B_1 B_2/(n(n-1)).

Define c=1/G, x=t-c, b=2tc-t^2. When x>0 write w_0=b/(2x). The maximum of m(L) over real orthogonal orientations is x_{n-2}(lambda(K)); the mean G is y_{n-2}(lambda(K)). The following is an exact characterization:

* If B_1 B_2<0, then x_{n-2}=y_{n-2} always.
* If B_1 B_2>0, then x_{n-2}=y_{n-2} if and only if x>0 and

      min(B_1,B_2) <= (n-1)w_0 <= max(B_1,B_2).                 (1)

  If this condition fails the inequality is strict (not merely unattained by a particular orientation).
* For every equality case a single explicit orientation suffices. Order B_1>=B_2 and set w_1=B_1+B_2-(n-1)w_0,

      v^2 = ((n-1)w_0-B_2)(B_1-(n-1)w_0)/(n-1).

  Use the block matrix L=t I+B where

      B = [ w_0 11^T   v 1 ]
          [ v 1^T      w_1 ]                                (2)

  and 1 is the all-one vector of length n-1. All pair inverse traces are then exactly G. The construction also works for the mixed-sign case, where v^2 is automatically positive.

There are simple sharp thresholds in the same-sign cases. Write p>=s>0 for the two positive magnitudes. For the positive update (B_1,B_2)=(p,s), equality holds precisely when

    (p-(n-1)s)t^2 - 2ps t - 2p^2s/(n-1) >= 0.                 (3)

In particular equality is possible for some t>0 iff p/s>n-1, and in that case iff t is at least the unique positive root of (3)'s left-hand side. For the negative update (B_1,B_2)=(-s,-p), t>p, equality holds precisely when

    (p-(n-1)s)t^2 + 2ps t - 2p^2s/(n-1) >= 0.                 (4)

Let R_0=n-3+2/(n-1). If p/s<=R_0, equality is impossible for all t>p. If R_0<p/s<n-1, there is a unique upper root T>p of (4), and equality holds exactly on p<t<=T. If p/s>=n-1, equality holds for all t>p. Thus positive and negative shifts have different contrast transitions. In particular for p=s neither sign has equality, in agreement with the real two-level pair/ETF theorem.

## 2. Conversion to the original objective

For an SPD K and I of size n-2, the residual K-K_:I K_II^{-1} K_I: is zero outside J=I^c and its J block is the Schur complement, equal to (K^{-1})_{JJ}^{-1}. Jacobi's complementary-minor identity gives det K_II=det K det L_JJ. Thus the original volume mean is the det L_JJ-weighted mean of g_ij. Since the trace of the adjugate of a 2-by-2 matrix is its trace, the weighted numerator is sum_{i<j}(L_ii+L_jj)=(n-1)e_1(L), and the denominator is e_2(L). Every weight is strictly positive. Consequently m(L)=G iff every g_ij=G. The orthogonal group is compact and m is continuous, so the worst orientation attains its maximum. It suffices to classify the existence of an orientation with all g_ij equal.

## 3. Necessary equations and signed-minor inertia

Write B=L-tI, w_i=B_ii, D_ij=det B_{ij,ij} for i!=j and D_ii=0. Denote d=B_1 B_2. If all g_ij=G then multiplying by the positive pair determinant gives exactly

    D_ij = (c-t)(w_i+w_j)+b = (h_i+h_j)/2,
    h_i = 2(c-t)w_i+b = b-2x w_i.                            (5)

Conversely (5) for every distinct pair is sufficient. The total off-diagonal sum of D is 2d.

First suppose d>0. Then B is either PSD or NSD of rank two. Write B=epsilon AA^T, epsilon in {+1,-1}, A real n-by-2, rows (u_i,v_i). Thus D_ij=(u_i v_j-u_j v_i)^2>=0. Define l_i=u_i^2+v_i^2, z_i=u_i^2-v_i^2 and y_i=2u_i v_i. Then

    2D=l l^T-z z^T-y y^T,  w=epsilon l,
    w w^T-2D=z z^T+y y^T.                                  (6)

In particular rank(D)<=3, D has at most two strictly negative eigenvalues, and rank(w w^T-2D)<=2. For every vector a whose coordinates sum to zero, (5) implies

    a^T D a = -sum_i h_i a_i^2.                              (7)

If p_+ entries h_i are strictly positive, the subspace supported on those coordinates with sum zero has dimension p_+-1. By (6)-(7), p_+<=3. Since all pair sums h_i+h_j are nonnegative, any strictly negative h_i would force every other h_j strictly positive. For n>=5 this is impossible.

The case n=4 with one negative h_i requires a separate argument. All four h_i are then nonzero. Let H=sum_i h_i. If a is in ker D, write S=sum_i a_i and T=sum_i h_i a_i. Equation (5) gives a_i=S/2+T/(2h_i). Summing this and its h_i multiples at n=4 yields S=2S+(T/2)sum_i 1/h_i and T=(H/2)S+2T. Therefore T=-(H/2)S; if S=0 then T=0 and a=0. It follows that nullity(D)<=1, and by rank(D)<=3 it is exactly one. For nonzero a in ker D we must have w^T a=0: otherwise Z=w w^T-2D satisfies Za=(w^T a)w, so w lies in range Z, and D=(w w^T-Z)/2 would have range in range Z of dimension <=2, a contradiction. Taking the inner product of h=b 1-2xw with a now gives T=bS, hence H=-2b. Also H=2d/(n-1)>0 by summing (5). For positive B_i, b>0, impossible. For negative B_i, x>0, b<0, and H=4b-2x sum_i w_i=-2b implies sum_i w_i=3b/x=6w_0, equivalently w_0=2q/3.

To exclude this last relation, set q_0=-q>0, u=t/q_0, v=d_2/q_0^2. Directly from G,

    x=(t^2-d_2)/(2(t+q)),
    b=t(tq+d_2)/(t+q),
    w_0=t(tq+d_2)/(t^2-d_2).                                (8)

For negative B_i, t>max(|B_i|) and n>=4 imply t^2>d_2 and tq+d_2<0; also t+q>0. With n=4, v<=2/3 by AM-GM. The equation w_0=2q/3 would give u^2-3vu+2v=0; its discriminant v(9v-8) is strictly negative. This is impossible. Thus for every n>=4 in the same-sign case, all h_i>=0 and at least one h_i=0. The sign of b is that of B_i, as in (8). For positive B_i if x<=0, all h_i=b-2x w_i>0, contradicting p_+<=3. For negative B_i we already have x>0. So x>0 and w_0 is well defined, nonzero, and of the same sign as B_i.

## 4. Classifying the remaining row configurations

Still d>0. Write e_i=w_0-w_i=h_i/(2x)>=0 and choose an index with e_i=0. Its row in A has squared norm H_0=|w_0|>0. Rotate the two-dimensional Gram factor so that this row is (sqrt(H_0),0). Equation (5) becomes D_ij=x(e_i+e_j). In particular all rows with e_i=0 are collinear with the chosen row. For any e_i>0, comparing the pair with the chosen row gives

    v_i^2 = x e_i/H_0 >0,
    u_i^2 = H_0 - C v_i^2,
    C = 1+w_0/x >0.                                         (9)

Here the sign of B was included in w_i=epsilon(u_i^2+v_i^2)=w_0-e_i. Positivity of C follows from

    w_0+x=(b+2x^2)/(2x)=(c^2+x^2)/(2x)>0.

For two positive e_i,e_j the relation D_ij=x(e_i+e_j)=H_0(v_i^2+v_j^2) and (9) give

    u_i u_j = -C v_i v_j.                                    (10)

Hence at most two e_i can be positive: three real nonzero ratios u_i/v_i cannot have all three pairwise products negative. At least one e_i is positive since d>0. Summing (5) over pairs gives

    E := sum_i e_i = d/((n-1)x) = n w_0-(B_1+B_2)>0.          (11)

If only one e_i is positive, (9) implies E<=H_0^2/(x C)=w_0^2/(x+w_0). If two are positive, squaring (10), substituting (9) and cancelling C^2 v_i^2 v_j^2 yields H_0=C(v_i^2+v_j^2), so E=w_0^2/(x+w_0) exactly. Thus in all cases

    w_0^2-(x+w_0)E >= 0.                                    (12)

Since w_1=w_0-E by (11), the left side equals w_0 w_1-d/(n-1). Multiplying by n-1 and factoring with the two eigenvalues shows

    (n-1)(w_0^2-(x+w_0)E)
      = ((n-1)w_0-B_2)(B_1-(n-1)w_0).                       (13)

With B_1>=B_2 this proves necessity of (1). Notice that the proof does not assume distinct positive magnitudes, or nonzero rows before establishing their norms, and covers n=4.

## 5. Explicit equality construction and mixed-sign case

For either sign pattern, whenever x>0 and the right side of (13) is nonnegative, use (2) with v the nonnegative square root. In the orthonormal basis consisting of 1/sqrt(n-1) on the first block and the last coordinate, the remaining two eigenvalues of B are those of

    [ (n-1)w_0        sqrt(n-1) v ]
    [ sqrt(n-1) v     w_1        ].

Its trace is B_1+B_2 and determinant is B_1 B_2 by (13); the other n-2 eigenvalues are zero. Thus L has exactly the prescribed SPD spectrum. All pairs in the first block have det B_pair=0 and satisfy (5), because b=2x w_0. A pair involving the last coordinate has det B_pair=d/(n-1)=x(w_0-w_1), and satisfies (5) by (11). The algebraic identity (11) follows directly from (8) even without the equality assumption: n w_0-(B_1+B_2)=n d_2(t+q)/(t^2-d_2)=d/((n-1)x). So all g_ij equal G.

When d<0, t+q>0 by SPD, and (8) makes x>0. The signed quantity E=d/((n-1)x) is strictly negative. As w_0+x>0, w_0^2-(x+w_0)E>0. Consequently (13) holds strictly and the same construction always exists. This proves the mixed-sign assertion without needing any necessity argument for indefinite B.

## 6. Reduction to the sharp scalar transition inequalities

For a positive update p>=s>0, q=(p+s)/n, d_2=2ps/(n(n-1)). When x>0 we have t^2>d_2 and w_0=q+d_2(t+q)/(t^2-d_2)>q; thus (n-1)w_0>s. The sole remaining interval condition is (n-1)w_0<=p. Multiplication by n(t^2-d_2)>0 and substitution of (8) gives exactly (3). Conversely if (3) holds, its quadratic leading coefficient p-(n-1)s must be positive, and its unique positive root lies strictly beyond sqrt(d_2), since at t=sqrt(d_2) the inequality (n-1)t(tq+d_2)<=p(t^2-d_2) is false. Thus (3) already implies x>0. The polynomial has one positive and one negative root, proving the positive threshold.

For the negative update put q_0=(p+s)/n, d_2 as above, h_0=-w_0=t(t q_0-d_2)/(t^2-d_2)>0, t>p. Here x>0 automatically. The interval condition is s<=(n-1)h_0<=p. The lower inequality is strict: the numerator of (n-1)h_0-s is

    ((n-1)q_0-s)t^2-(n-1)d_2 t+s d_2.

The coefficient ((n-1)q_0-s)>0, and its product with p minus (n-1)d_2 is p((n-1)p-3s)/n>=0, since n>=4. Hence this numerator is positive for t>p. The upper inequality reduces to (4). Write A=p-(n-1)s. When A>=0, the left side is positive for t>p. When A<0, the polynomial is strictly concave, tends to -infinity at infinity, and its value at p is p^2(p-(n-3+2/(n-1))s). If this is nonpositive then its derivative at p, 2p(p-(n-2)s), is negative, so it remains negative on t>p. Otherwise concavity gives exactly one root above p, and it is nonnegative on the claimed interval. This proves all transition statements.

## 7. Examples and relation to prior work

* n=4, positive shifts p=4,s=1: equality holds for t at least the positive root of t^2-8t-32/3=0. For t=20, the explicit block gives a genuine three-level spectrum with equality. For t=1 equality is impossible.
* n=5, negative shifts p=3,s=1: R_0=5/2, so equality holds for 3<t<=3+3/sqrt(2) (root of -t^2+6t-9/2). At t=4 it holds; at t=10 the inequality is strict.
* n=6, mixed shifts B_1=3,B_2=-1, t=2: equality holds by (2). In fact every mixed-sign perturbation has equality, irrespective of contrast.

The n=3 case is excluded because selecting n-2=1 is an endpoint, already known exact for arbitrary spectra. At p=s the real ETF obstruction of the earlier two-level analysis gives strictness; the new equations recover that and describe all unequal exceptional eigenvalues. The source problem is Amsel et al., arXiv:2602.05394v1, Sec. 4.2 (Fornace Problem 4.7). The Schur complement, Cauchy-Binet/Gram factor and inertia arguments are classical; the new claim is this exact classification and construction for the spectrum-only Nyström objective. A scoped search did not identify this threshold theorem; independent source/priority review remains necessary. The theorem covers all rank-two perturbations of the inverse matrix, not all SPD spectra, nor the general interior-k sharp value.

[Exact rational checker](../sims/rank_two_pair_equality_agent88.py) PASS: 13884 parameter cases, 5770 explicit equality witnesses (positive 7488/1306, negative 2652/720, mixed 3744/3744). [Lean scalar checks](../sims/RankTwoCompound88.lean) 12 standard-only kernel PASS, shared with the compound theorem; the rank/inertia argument is mathematical, not fully formalized.
