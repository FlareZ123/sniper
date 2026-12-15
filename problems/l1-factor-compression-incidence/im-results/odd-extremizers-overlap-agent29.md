# Odd-width extremizers: exact biregular cut criterion and non-disjoint sharp examples

Agent 29, 2026-12-15. **Author-level structural companion**, not a new solution to MO177286. The exact universal odd-width factor-compression constant is the A110 minimax theorem (blob `adf96eaf9cef326c4d228de2944f24ca14aff84e`) together with the prior A29 weighted complete-bipartite trace theorem (blob `63fc947c30c900fb863a4a013921fe3373c031d4`). This work resolves the disjoint-support class completely and shows that disjointness is not necessary in the unrestricted extremizer problem. All statements below are exact; the new results still need independent review.

## 1. Parameters and statement

Let m>=2, n=m+1, r=m+n. Let a be the unique parameter in (1,n/m) such that

    alpha=sqrt(2an), beta=sqrt(2m),
    C_L=sqrt((a+1)n), C_R=sqrt((a+1)m),
    S=(m-1)alpha+n C_R=m C_L+(n-1)beta.
    T0=m sqrt(an)+n sqrt(m).

The exact odd-width normalized product optimum is kappa=(S/T0)^2, by the two cited theorems. All compressed factors below have inner width r-1. Entrywise l1 norms are used, not induced matrix norms. For complex inputs the right factor of the original input must be real nonnegative, whereas the compressed factors may be complex. For real original inputs the claims hold with either real or complex compressed factors.

**Theorem A (necessary normal form).** Any sharp original input X,Y with nonzero norm product, r columns of X, r rows of nonnegative Y, and rank(Y)<r can be put by reciprocal column/row rescaling, overall positive scaling and permutation into a model V B with the following properties. Its normalized original norm-product budget is T0^2.

* B is a positively weighted oriented incidence matrix of a bipartite multigraph (zero columns are allowed), with parts L,R of sizes m,n; every L vertex has weighted degree n and every R vertex degree m. Every cut splitting L has capacity >=n.
* The column norms of V are a on L, 1 on R. Two columns in the same part have disjoint row supports. In a row meeting both parts, the two nonzero entries have opposite phases (opposite signs over R). Hence every row of V has at most two nonzero entries.
* The original reciprocal balancing achieves equality in Cauchy's inequality, and the original row dependence has dimension exactly one.

**Theorem B (exact disjoint-support classification).** For any weighted bipartite B with those degrees and any V with those column norms and pairwise disjoint row supports, the minimum norm product of factors of VB is S^2 if and only if every cut splitting L has capacity >=n. In particular this is a complete classification in that subclass, allowing arbitrary graph edge weights, parallel edges, and row/column dimensions.

**Theorem C (robust overlapping examples).** Suppose B meets the degree and cut conditions in Theorem A and V has the stated phase and within-part support conditions. Define

    Delta=C_L-C_R, d_L=alpha-C_L, d_R=C_R-beta,
    eta=min{2m,(a+1)m-4 beta Delta,d_L^2/2,d_R^2/2}.
    omega=sum over shared rows max(modulus of left entry, modulus of right entry).

Here eta>0. If

    omega <= min{eta/(4mn),(a-1)/(4n)},                     (1)

then VB still has minimum compressed norm product S^2, over R and C as applicable. Thus for every odd width r>=5 there are sharp original inputs with both factors entrywise nonnegative and with strictly overlapping supports of two columns of X. The normalized norm-product budget is T0^2, obtained by reciprocal balancing as in Section 5.

These results do not assert that (1) is necessary. Section 6 gives independent upper bounds on possible overlap. A full characterization of the remaining cross-part overlap regime is open.

## 2. Necessity

Write x_i and y_i for original columns and rows. No term can have zero norm, since deleting that term would give ratio <=1<kappa. Balance each term reciprocally so that the two norms coincide, say T p_i with sum p_i=1. Cauchy gives T^2<=||X||_1||Y||_1. Choose any real relation sum w_i y_i=0 on the balanced rows, normalize sum |w_i|=1, put q_i=|w_i|, and separate signs. A110's theorem gives the pivot bound lambda=S/T0 and the unique equality profile, including strictness for incomplete support. Sharpness forces equality in the initial Cauchy bound and in the scalar theorem for every relation. In particular every real relation has full support. If the relation space had dimension >=2, the kernel of any coordinate functional on that space would contain a nonzero vector, a contradiction. Thus the dependence has dimension one.

In the notation of the A110 equality profile, x=sqrt(an/m),

    p_L=x/(mx+n), p_R=1/(mx+n),
    q_L=1/[m(1+x)], q_R=x/[n(1+x)].

Replace columns by x_i/w_i and rows by w_i y_i (here x_i denotes the balanced column, not the scalar x). The column norms are T p_i/q_i, the row norms T p_i q_i; their left/right ratios are respectively mx^2/n=a and n/m. The transformed rows sum to zero. Multiply the entire column and row matrices by separate positive constants to obtain column norms a,1 and row norms n,m. This only multiplies both the product matrix and its reference budget by the same scalar: the reference budget, using the equality in Cauchy, is now (sum sqrt(a_i b_i))^2=T0^2, where a_i,b_i are the normalized column and row norms.

For a pivot j, express the product in the basis e_i-e_j, i!=j, of the zero-sum subspace H. The dual rows are the i-th original row. The balanced compressed sum is at most sum_{i!=j} sqrt((a_i+a_j)b_i)=S. Sharpness forces every triangle bound to be equality, i.e. ||V_i-V_j||=a_i+a_j for all i!=j. Consequently any two nonzero entries in a common row have opposite phases. Three entries cannot be pairwise opposite, so a row has at most two.

For distinct anchors i,j in the same part and 0<s<1, use the basis

    u0=e_i-e_j,
    u_l=e_l-(1-s)e_i-s e_j (l outside the anchors);
    f0=s e_i*-(1-s)e_j*, f_l=e_l*.

Direct pairing shows biorthogonality. Since both anchors have the same a_i and b_i, the triangle bounds on sqrt(||V u_k|| ||f_k Z||) sum to exactly the star sum S, where Z is the signed normalized row matrix. If a row of V met the two anchors, their opposite phases would give strict cancellation in V u_l for any other l (that row has no third entry), contradicting sharpness. So same-part supports of V are disjoint. Likewise any column of Z meeting two same-part rows gives strict cancellation in f0 Z, since those two entries have the same sign. Every nonzero column of Z has zero sum and now meets at most one row in each part; it is exactly a positive multiple of e_i-e_j with i in L,j in R. This proves Z=B and the degree condition.

If a cut E splits L, choose anchors i in E intersect L and j in its complement intersect L. Make a spanning tree on the coordinate vertices with central edge i-j and a star of leaves to the anchor on their own side of the cut. This is a coordinate basis, not a requirement that these edges belong to B. The dual of the central vector is the cut indicator; all other duals, up to sign, are singleton coordinate functions. The balanced compressed sum is at most

    S-alpha+sqrt(2a c(E)),

where c(E) is the weighted cut capacity. Thus c(E)<n would contradict sharpness. For any cut not splitting L, one side is a nonempty subset of R, so c(E)=m times its cardinality. Since m>=2 and n=m+1, every cut has capacity >=m; capacity m occurs only for a singleton R cut, and every other cut has capacity >=n. In particular the graph is connected. Necessity did not assume V injective.

## 3. A general complexification principle for l1 embeddings

Let H be a finite-dimensional real vector space, let V:H->R^p be injective, and put A(u)=||Vu||_1, with its usual complex extension. Let D(f)=sum_l |f(b_l)| for a finite set of real vectors b_l in H. If a real operator R:H->H satisfies

    |f(Ru)| <= M A(u) D(f)

for every real u,f, then this bound with the identical M holds for complex u,f.

Proof: Let W=VH and identify a complex functional g on H with a functional on W_C. Write rho for its norm relative to the l1 norm. The case rho=0 is trivial. By finite-dimensional complex Hahn-Banach extend g to F on C^p with ||F||_infty=rho. By compactness, choose z in W_C with ||z||_1=1 and F(z)=rho (rotate z if necessary). Equality in the triangle bound implies z_l=t_l conjugate(v_l) on its support, where t_l>=0, sum t_l=1 and v_l=F_l/rho has modulus 1 wherever t_l>0. For theta in [0,pi], put F_theta=Re(e^{-i theta}F), z_theta=Re(e^{i theta}z) in W, x_l=Re(e^{-i theta}v_l). Then

    ||z_theta||_1=sum t_l |x_l|,
    F_theta(z_theta)=rho sum t_l x_l^2.

The real norm of g_theta=Re(e^{-i theta}g) is therefore at least rho sum t_l |x_l|, by Cauchy's inequality (also if the sum vanishes). Integration gives

    integral_0^pi ||g_theta||_{W*} dtheta >= 2 rho.

Apply this to g=f composed with R. The real hypothesis bounds the integrand by M D(f_theta), whose integral is exactly 2M D(f), since the integral of the absolute real projection of a complex scalar is twice its modulus. Hence rho<=M D(f), which gives the complex inequality. This generalizes the previous diagonal weighted-disk argument; it uses only the l1 norm and real linear maps, not a coordinate-weight assumption.

For a matrix V as in the theorem, each row can be rotated by a unit scalar so all its entries are real, without changing any norms or compression costs. Thus the principle applies to its actual norm when V is injective.

## 4. Trace certificate with an explicit uniform overlap allowance

Put A_*(u)=sum_i a_i |u_i| on H, D(f)=||fB||_1. Define the real operator T by its eigenvalues alpha on the left-supported zero-sum subspace, beta on the right-supported zero-sum subspace, gamma on the remaining direction 1_L/m-1_R/n, where

    gamma=m C_L-(m-1)alpha=n C_R-(n-1)beta.

Then trace_H(T)=S. The conditions on cuts proved in Section 2 are the only graph properties needed in the old complete-bipartite argument; we repeat and strengthen the exact atom bounds here.

For e=e_i-e_j and a nontrivial cut indicator f_E, put c=c(E), z=f_E(e), tau=f_E(Te), K=(a_i+a_j)c. The degrees imply c<=mn. For i,j on the same side, Te is alpha e or beta e. In the cross case i in L,j in R,

    Te=alpha e_i-beta e_j-d_L 1_L-d_R 1_R.

It has entries C_L at i,-C_R at j, and other entries negative with sum -Delta. If z!=0, reverse signs to z=1 (take absolute values of tau in the original orientation). Then beta<=tau<=sqrt(K). For a same-left pair, this uses c>=n; for a same-right pair c>=m. For a cross pair, tau in [C_R,C_L]; if c=m the cut isolates the right endpoint and tau=C_R, otherwise c>=n. If z=0, tau=0 in a same-part pair and |tau|<=Delta in a cross pair.

For 0<=ell<=beta the slack

    s_ij=K-4ell |f_E((T-ell I)e)|

is nonnegative. For separating atoms it is >=(tau-2ell)^2 after the sign reversal, from K>=tau^2. For nonseparating atoms it is >=2m for same-part and >=(a+1)m-4beta Delta for cross-part. Indeed Delta(C_L+C_R)=a+1 and C_L+C_R>2beta, so 4beta Delta<2(a+1)<=m(a+1). Both d_L,d_R are strictly positive because a>1, proving eta>0.

Here is the key strengthened bound: if i,j belong to opposite parts and k is distinct from both, then

    s_ik+s_jk>=eta.                                      (2)

If either is nonseparating this follows from its positive slack alone. Otherwise, if k in L, the two sign-normalized tau values are alpha and a value <=C_L, so their difference is at least d_L. If k in R they are beta and a value >=C_R, giving difference at least d_R. The sum of the two squared deviations from 2ell is at least half the squared difference. This proves (2) uniformly in ell and E. Also for the identity operator define

    sI_ij=K-beta^2 |z|.

Every such slack is nonnegative, and every cross pair has slack >=(a-1)m. Consequently sI_ik+sI_jk>=(a-1)m when i,j belong to opposite parts.

We now absorb overlap. For real u let P_L,P_R,N_L,N_R denote positive and negative absolute masses in each part, and M_mix=min(P_L,P_R)+min(N_L,N_R). The phase and support assumptions give

    0<=A_*(u)-||Vu||_1
      =2 sum_{shared rows whose two coordinates have same sign}
           min(A_row |u_i|,B_row |u_j|)
      <=2 omega M_mix.                                  (3)

Here A_row,B_row are the two entry moduli; a zero coordinate contributes zero. The inequality follows because the contribution of any shared row with same-sign coordinates is at most its maximum entry modulus times the corresponding minimum of total class masses.

Write u as a transport sum of e_i-e_k from positive to negative coordinates. If u!=0, the positive and negative mass each total P>0. Choose the independent transport weights u_i^+ u_k^-/P. This realizes A_* exactly as the sum of atom norm costs. For any fixed negative k, pair the opposite-part positive source masses in amount min(P_L,P_R), and apply (2) to each matched unit, using nonnegative slack on residual masses. Summation over k, with its negative mass divided by P, yields total transport slack >=eta min(P_L,P_R). The same proof with source/target interchanged gives >=eta min(N_L,N_R) (slacks are unchanged by reversal). Hence total slack >=eta M_mix/2. For the identity slack the identical argument gives >=(a-1)m M_mix/2.

Multiplying (3) by c<=mn, condition (1) ensures that the removed norm is at most either slack allowance, respectively. Triangle inequality in the transport sum gives

    4ell |f_E((T-ell I)u)| <= ||Vu||_1 c(E),
    beta^2 |f_E(u)| <= ||Vu||_1 c(E).                    (4)

Every real f modulo constants is a nonnegative sum of cut indicators from its ordered distinct levels, with exact edgewise coarea cost D(f). Thus (4) holds with any f and D(f) in place of f_E,c(E). Since omega<1 (use (a-1)/(4n) and a<n/m), every column has some exclusive nonzero row: its total modulus is at least 1, but its sum in shared rows is at most omega. V is injective. Section 3 now extends both inequalities to complex u,f.

The rank of VB is r-1 because B spans H and V is injective. Any factorization of width r-1 corresponds to a basis u_k of H and its dual f_k, with columns V u_k and rows f_k B; this follows from equality of column spaces and full rank. Set K_k=||Vu_k||_1 D(f_k). The product of norms is at least (sum sqrt(K_k))^2, with equality achievable by reciprocal rescaling of basis pairs. It suffices to consider sum sqrt(K_k)<=S. From (4) for I, sqrt(K_k)>=beta. Also S<=r beta (because C_L<=n beta/m), so each sqrt(K_k)<=2beta. Taking ell_k=sqrt(K_k)/2 in (4) yields

    Re f_k(Tu_k)<=ell_k+K_k/(4ell_k)=sqrt(K_k).

Summing gives S=trace_H(T)<=sum sqrt(K_k). Conversely star bases achieve S because all pair differences have the full sum of their column norms and singleton row norms equal the degrees. Thus the exact minimum is S^2. This proves Theorem C; taking omega=0 proves sufficiency of Theorem B. The double-star argument proves necessity of Theorem B.

## 5. Literal nonnegative overlapping sharp inputs

Choose B to be the unit-weight K_{m,n} incidence matrix. Select i in L and j in R. Fix a positive epsilon strictly smaller than the right side of (1). In r+1 output rows, give each V column its own private row with entry +a_i on L and -a_i on R, except reduce the magnitudes of i,j by epsilon. In the extra row put +epsilon at i,-epsilon at j. Then V has column norms a,1, overlap omega=epsilon, and all prescribed signs. Let J be diagonal with +1 on L and -1 on R, and D0=diag(sqrt(b_i/a_i)). Set

    X=V J D0, Y=D0^{-1} J B.

Both original matrices are entrywise nonnegative, XY=VB, ||X||_1=||Y||_1=T0 and rank(Y)=r-1. Their outer dimensions are r+1 and mn>=r+1. The minimum compressed product is S^2 by Theorem C. No disjoint-support hypothesis can therefore characterize all sharp odd-width original inputs. This construction also establishes attainability for real original inputs when complex compressed factors are permitted.

## 6. Necessary quantitative bounds on cross overlap

For any sharp normalized model, take anchors i in L,j in R and let h(s)=sum_{rows shared by these two columns} min((1-s) A_row,s B_row). Use the two-anchor interpolation in Section 2. Outside-anchor column norms are exactly their triangle bounds less 2h(s): other shared rows meet the outside column and an anchor with coefficients of opposite sign, hence do not cancel. The central column has norm a+1, and its dual row norm is s n+(1-s)m=m+s, since the two anchor rows of B have opposite signs. Thus the balanced compressed sum for this basis is

    F(s)=sqrt((a+1)(m+s))
       +(m-1)sqrt(n(2a-(a-1)s-2h(s)))
       +(n-1)sqrt(m(a+1-(a-1)s-2h(s))).

Sharpness requires F(s)>=S for every 0<=s<=1; F(0)=F(1)=S. This is an explicit family of necessary tests, not asserted sufficient. With O_R=sum B_row and O_L=sum A_row over the shared rows of this anchor pair, finite row count gives h'(0+)=O_R and h'(1-)=-O_L. Define

    K0=(m-1)n/alpha+(n-1)m/C_R,
    K1=(m-1)n/C_L+(n-1)m/beta.

The one-sided derivative inequalities F'(0+)>=0 and F'(1-)<=0 give

    O_R <= (a+1)/(2 C_R K0)-(a-1)/2,
    O_L <= (a-1)/2-(a+1)/(2 C_L K1).

Both right sides are strictly positive: with h=0, F is strictly concave with equal endpoints and hence has strictly positive left and strictly negative right derivative. These necessary upper allowances and the uniform sufficient allowance (1) leave a genuine remaining quantitative frontier.

## 7. Verification status

The new arguments are analytic. The supplementary Lean file `sims/OddExtremizerOverlap29.lean` checks rational algebra underlying the slack, mixing and absorption bounds; `sims/odd-extremizer-overlap29.py` is a finite numerical regression, not a proof of universal inequalities. Independent review is requested, especially of the complexification and the overlap slack aggregation. No additional original-problem count or external-priority claim is made.
