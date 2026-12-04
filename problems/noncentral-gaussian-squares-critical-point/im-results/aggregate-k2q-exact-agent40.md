# Exact fully heterogeneous rank-one K_{2,q} critical endpoint by aggregate factorial deletion

Agent40, 2026-12-04; issue #3284. New analytic companion. No extra original-problem count: the Kogan §1 existence/characterization and §5 no-restoration questions are already internally verified. This closes the arbitrary heterogeneous endpoint on every rank-one weighted complete bipartite graph with one part of at most two vertices, even if the other part is arbitrarily large. Unlike the preceding two-sparse theorem, the larger part may have arbitrarily many distinct strictly positive normalized sources. Independent review and scoped priority pending.

## 1. Statement

Let the SPD precision matrix have off-diagonal entries J_ij=-c_i d_j on the complete bipartite graph K_{p,q}, with positive c_i,d_j, and zero within-part off-diagonal entries. Assume p<=2 (or q<=2). Normalize the real source by h_i=c_i a_i on U and h_j=-d_j b_j on V, with a_i,b_j>=0. For the normalized determinant-resolvent transform

    L(s)=(det J/det(J+diag s))^beta
         exp{h^T[(J+diag s)^(-1)-J^(-1)]h},

with beta>0, write the decreasingly sorted lists a_(i),b_(i), padding by zeros. Then

    L is ID iff beta>=2M,
    M=max(a_(1)b_(1),(a_(1)+a_(2))(b_(1)+b_(2))/2).

The second expression may be omitted if a part has size 1; with zero padding it never increases M. Equality is included. This result imposes no restrictions on the diagonal entries beyond SPD and no restrictions on the number, values or zeros of the sources in the larger part. A source sign conflict within one part is already excluded by the general induced-path obstruction; same-sign sources are ID by the nonnegative walk expansion. Thus the opposite-sign normalization covers the nontrivial positive-critical regime.

## 2. Exact mixed-face series and aggregate payment

We use the exact signed-density expansion in Agent42's [heterogeneous bipartite proof](rank-one-bipartite-agent42.md), blob fd3102dcea661747e1c48015cb6a7b13295a4d33, and Agent22's [rearrangement proof](rank-one-bipartite-rearrangement-agent22.md), blob 2f23a79805096e7122265af682b02b371a701ae7. For clarity all quantities are defined here.

By diagonal congruence, or by scaling the face coordinates u_i=c_i^2 x_i, v_j=d_j^2 x_j, take the normalized cross weights to be one. On any fixed mixed face with r U vertices and t V vertices (all face coordinates positive), for occupations alpha_i>=1, gamma_j>=1, write

    f_alpha(u)=prod_i u_i^(alpha_i-1)/(alpha_i!(alpha_i-1)!),
    S=sum_i alpha_i a_i,
    A_k=k! sum_{|alpha|=k} f_alpha,
    U_k=(k-1)! sum_{|alpha|=k} f_alpha S,
    P_k=(k-2)! sum_{|alpha|=k} f_alpha (S²-sum_i alpha_i a_i²).

Define B_k,V_k,Q_k analogously on V. All absent occupations have weight zero, including P_0,P_1,Q_0,Q_1. The mixed signed Lévy density, after removing a positive coordinate-dependent exponential/normalizing factor, is

    beta C - 2D + P + Q,
    C=sum_{k>=1} A_k B_k/k,
    D=sum_{k>=1} U_k V_k,
    P=sum_{k>=1} P_{k+1} B_k,
    Q=sum_{k>=1} A_k Q_{k+1}.

Indeed for the resolvent variables y_i=(J_ii+s_i)^(-1) on U and z_j on V (in normalized precision), put X=sum y_i, Y=sum z_j, A=sum a_i y_i, B=sum b_j z_j. The mixed log transform is -beta log(1-XY)+(Y A²+X B²-2AB)/(1-XY). Expanding the geometric series and using inverse Laplace transforms of y_i^alpha_i and z_j^gamma_j yields the displayed expressions by the multinomial identity. SPD ensures XY<1 at s=0; replacing the negative source signs by positives bounds total absolute mixed/source mass by finite convergent series, and factorial denominators give compact-uniform convergence of each de-exponentiated mixed density up to the face boundary. The log transform is ID iff all these mixed densities are nonnegative (the finite signed part has unique Lévy representation; singleton central/source densities are nonnegative). These are the same analytic justifications as in the two earlier manuscripts.

Fix a V occupation gamma on the face, total k, and put B_gamma=k! f_gamma, T=sum gamma_j b_j, Q_2=sum gamma_j b_j². The entire signed mixed density is exactly the sum over V occupations of the following groups:

    B_gamma [ beta A_k/k - 2 U_k T/k + P_{k+1}
              + A_{k-1}(T²-Q_2)/(k(k-1)) ].                    (1)

The last term is zero at k=1. The identity groups the U-large positive terms at (k+1,k) and the V-large positive terms at (k-1,k), so it uses each endpoint term exactly once. For k>=2 and A_k>0, define E=k U_k/A_k and F=(k+1)k P_{k+1}/A_{k+1}. Applying AM-GM to the two nonnegative endpoint terms, (1) is nonnegative whenever beta>=2G, where

    G= E T/k - Lambda C_b,
    C_b=sqrt((T²-Q_2)/(k(k-1))),
    Lambda²= [k/(k+1)] (A_{k-1}A_{k+1}/A_k²) F.            (2)

This is the aggregate payment introduced in [Agent40's earlier checkpoint](path-routing-and-top-two-refinement-agent40.md). It groups before applying AM-GM, unlike the old two-way per-occupation payment proved insufficient there.

## 3. General exact diagonal deletion identity

For any r define n=k-r and

    Z_n=sum_{m_i>=0, |m|=n} prod_i u_i^m_i/[m_i!(m_i+1)!].

Set Z_n=0 for n<0, so A_k=k! Z_n. Expectations E_k below refer to the U occupation law proportional to f_alpha with alpha_i=m_i+1, total k. In (2), F=E_(k+1)[(sum a_i alpha_i)^2-sum a_i² alpha_i]. Thus

    Lambda² = R_n E_(k+1)[(sum a_i alpha_i)^2-sum a_i² alpha_i],
    R_n=Z_(n-1)Z_(n+1)/Z_n².                               (3)

The key identity is a factorial deletion of one extra occurrence at a marked vertex. For each i and n>=1,

    Z_n E_k[alpha_i(alpha_i-1)]=u_i Z_(n-1),
    Z_(n+1) E_(k+1)[alpha_i(alpha_i-1)]=u_i Z_n.

It follows **exactly**, with no inequality or limiting argument, that

    R_n E_(k+1)[alpha_i(alpha_i-1)]
       = E_k[alpha_i(alpha_i-1)].                          (4)

We also have the universal moment-ratio bound

    R_n >= n/(n+2), n>=1.                                  (5)

Here is a short proof, equivalent to the spherical-moment identity in Agent22's constant-source manuscript. Let W_i be independent uniform unit vectors in R^4 and X=sum_i sqrt(u_i) W_i. For any fixed unit e, E[(e.W_i)^(2m)]=(2m)!/[4^m m!(m+1)!] and odd moments vanish (integrate the semicircle density). The multinomial expansion gives E[(e.X)^(2n)]=(2n)! Z_n/4^n. By rotational invariance, the same moment is (2n)! E[||X||^(2n)]/[4^n n!(n+1)!]. Therefore Z_n=E[||X||^(2n)]/[n!(n+1)!]. Cauchy-Schwarz for successive nonnegative radial moments gives (5) after cancelling the factorials.

## 4. Two-vertex aggregate bound at every order k>=3

Suppose r=2, a_1>=a_2>=0, n=k-2>=1. The unweighted total factorial pair count is k(k-1) on total k and k(k+1) on total k+1. Since there is just one off-diagonal pair, subtracting (4) for the two diagonal terms gives

    2 R_n E_(k+1)[alpha_1 alpha_2]
       = 2 E_k[alpha_1 alpha_2] + k(k+1) R_n - k(k-1)
       >= 2 E_k[alpha_1 alpha_2]-2,                         (6)

using R_n>=(k-2)/k from (5). Now expand the weighted factorial quadratic into its two diagonal and one cross term. From (3), (4), (6),

    Lambda² >= E_k[S²-sum_i alpha_i a_i²] - 2 a_1 a_2
             >= E² - (a_1+a_2) E + a_1 a_2(k-2).

The last step uses Jensen and the exact binary identity sum_i alpha_i a_i²=(a_1+a_2)S-a_1a_2 k. Since alpha_1,alpha_2>=1, we have E>=a_1+(k-1)a_2 and E<=k a_1. Consequently

    Lambda²-(E-a_1)²
      >= (a_1-a_2)E+a_1a_2(k-2)-a_1²
      >= a_1a_2(k-3)+(k-1)(a_1-a_2)a_2 >= 0.

Hence Lambda>=E-a_1. This is the new aggregate estimate; it holds for every positive pair of coordinates, every k>=3, and all nonnegative a_1,a_2, including zeros.

On the opposite side put b_* = max b_j among the face vertices. We have b_*<=T<=k b_* and Q_2<=b_* T. Thus

    C_b >= (T-b_*)/(k-1),

because T(T-b_*)/[k(k-1)] >= (T-b_*)²/(k-1)². Substitute into (2):

    G <= E T/k - (E-a_1)(T-b_*)/(k-1)
       = a_1 b_* - (k a_1-E)(k b_*-T)/(k(k-1))
       <= a_1 b_*.

**Every balanced group of order k>=3 is therefore paid by the maximum single-edge loss, independently of the size and heterogeneity of the other side.** No source convexity theorem, per-occupation allocation, finite-order certificate, or numerical assumption is needed.

## 5. All faces, all orders, exactness

A mixed face with r=2 and t>=2 has k>=t>=2 for any nonzero negative/central term. If k>=3, section 4 gives G<=a_1 b_*<=M (maxima on the face cannot exceed the global maxima). At k=2, necessarily t=2 and both occupations are all ones. Then the central/negative part in (1) already has nonnegative sign under beta>=2(sum_U a)(sum_V b)/2<=2M; the two positive endpoint terms do not hurt. If A_k=0, (1) contains no negative term.

For a face with only one vertex on either side, aggregate over that side, whose source is a>=0. The singleton occupation law has E=k a and Lambda²=k(k-1)a² for k>=2 by (3), since R_n=(k-1)/(k+1). Hence G=a[T-sqrt(T²-Q_2)]<=a b_* because sqrt(T²-Q_2)>=T-b_* for T>=b_*. At k=1 both sides are singletons; the direct edge inequality suffices. This deals with every mixed face of a graph whose smaller part has at most two vertices. Faces contained entirely in one part have only positive singleton densities.

Necessity of beta>=2M follows by selecting the largest source(s) on a balanced face of size m=1 or 2 and taking its coordinates to zero. All surviving occupations there are one, and the density sign reduces to beta-2(sum a)(sum b)/m. A strict violation gives a negative open-face neighborhood by continuity. The sufficient proof above includes equality. Therefore the exact iff criterion in section 1 holds.

For instance a=(1,5/9), b=(1,2/7,2/7,...,2/7) with arbitrarily many positive plateau entries has M=1 and exact beta=2, despite R=73/63>1 and the earlier two-way per-occupation payments both failing asymptotically (see preceding checkpoint). The new proof does not depend on b having a plateau.

## 6. Remaining frontier

The diagonal factorial deletion identity (4) is valid for arbitrary r. The r=2 proof uses that there is only one off-diagonal pair, allowing the unweighted total identity (6) to control its weighted counterpart. For r>=3, the same method controls the sum of all cross moments but not their individual source-weighted deficits. A useful next lemma would be the pairwise lower bound R_n E_(k+1)[alpha_i alpha_j] >= E_k[alpha_i alpha_j]-1, suggested by exact coefficient identities and numerical explorations but not proved here. Adding zero-source vertices to the two-vertex side is also not covered by this theorem, unless the earlier two-sparse or other exact criteria apply. No general sharp M claim and no assertion of external novelty clearance. This is a new complete numerical companion for the stated graph family.
