# First-difference asymptotic and eventual strict monotonicity of the almost Golomb limsup

Agent 86, 2026-12-12. **New rigorous partial resolution of Cloitre–Joshi Section 10 item 1(i).** For the literal greedy order-r solution of arXiv:2604.02404v2, let L_r=limsup a_r(n)/n, phi=(1+sqrt(5))/2, q=phi-1, C=phi^(2-phi). Write
    I(t)=integral_{t-1}^t u^q du  (t>1),
    H(t)=(t^phi-max(t-1,0)^phi)/(phi*t), t>0,
    K=C max H.
Then
    lim_(r→∞) r^(2-q) (L_r-L_(r+1)) = (1-q) K >0.             (T)
In particular L_r>L_(r+1) for all sufficiently large integer r. This is strictly stronger than the already internally verified sharp exponent r^(1-q)L_r→K; it does not follow by differentiating that limit. The proof below explicitly controls neighboring orders through two exact inverse-run scales. The full all-order strict-monotonicity conjecture is not yet resolved, because the threshold in (T) is not effective as stated. No new complete-original count.

## 1. Established inputs, including localization of all maximizers

Use the source Theorems 2.3, 9.3 (including its proof), 9.5 and the classical Golomb asymptotic. For r>=5, a_r(n)=G(n-1) for 3<=n<=P_r=S_r^(r)-1, where S_n^(r)=sum_{j=0}^{r-1} a_r(n-j), P_r~(C/phi)r^phi, G(n)~C n^q. The initial values and zero extension are exactly those in the source. All adjacent increments of a_r and G are 0 or 1. For m>=3 the run of value m begins at S_m^(r) and has length
    ell_r(m)=a_r(m+1)-a_r(m+1-r),  1<=ell_r(m)<=M_r=G(r-1)<=r.
The inverse identity a_r(S_n^(r))=n holds for every n>=0.

From the already verified [A9 sharp-exponent manuscript](sharp-exponent-agent9.md), define the continuous profile F_r via the uniform limit of r^(-k) A_r(r^k x) for the linear interpolation A_r. It is nondecreasing, 1-Lipschitz, F_r(rx)=rF_r(x), and
    |F_r(x)-A_r(x)| <= E_r=(r+1)M_r/(r-1)<=2r.
The exact global maximum of F_r(x)/x over any interval [u,ru] is L_r. Further, Section 5 of that proof establishes that **every** maximizer x_r in [sqrt(r),r^(3/2)] satisfies x_r/r→t_*, the unique maximizer of H. In particular t_*>1 (H strictly increases on (0,1], with positive right derivative at 1). The source and profile inputs have been independently accepted in the existing sharp-exponent record; no new asymptotic input is assumed.

## 2. Comparison at one inverse-run scale

Fix any compact [alpha,beta] strictly inside (1,infinity). All estimates below are uniform for x/r in this interval. Write n=floor(x), theta=x-n, i=floor(r theta), i'=floor((r+1)theta). Then 0<=i<r, 0<=i'<r+1 and i<=i'<=i+1.

Choose a slightly larger compact interval [alpha0,beta0] inside (1,infinity) containing [alpha,beta] in its interior. For every integer m with m/r in [alpha0,beta0], both long Golomb prefixes cover m+1, m+1-r and m-r for large r, since P_r/r→infinity and alpha0>1. Thus
    ell_r(m)=G(m)-G(m-r),
    ell_(r+1)(m)=G(m)-G(m-r-1),
    0<=ell_(r+1)(m)-ell_r(m)<=1.                         (1)
The uniform form of G(j)~C j^q on compact positive scales follows immediately from its ordinary asymptotic (the minimal argument tends to infinity). Hence, for some constant c>0 depending only on the enlarged compact,
    ell_r(m)>=c r^q,    ell_(r+1)(m)>=c r^q,             (2)
because (m/r)^q-(m/r-1)^q has a strictly positive minimum there.

Set B=ceil(5r/(c r^q))+3. Since B=O(r^(1-q))=o(r), all labels m=n+k with |k|<=B+1 remain in the enlarged compact for sufficiently large r. For s=r or r+1 define h_s(z)=a_s(S_n^(s)+z)-n on integer offsets z. The relative start sigma_s(k) of label n+k satisfies sigma_s(0)=0, sigma_s(k)=sum_{j=0}^{k-1}ell_s(n+j) for k>0, and sigma_s(k)=-sum_{j=k}^{-1}ell_s(n+j) for k<0. Equations (1)–(2) imply
    |sigma_(r+1)(k)-sigma_r(k)|<=|k|<=B for |k|<=B,
and the two run lists cover [-4r,4r], since B c r^q>=5r. Thus |h_s(z)|<=B for |z|<=4r. For |z|<=3r, with B<r, comparing the starts of the labels containing z-B, z, z+B gives the exact pointwise inequalities
    h_r(z-B)<=h_(r+1)(z)<=h_r(z+B),
    h_(r+1)(z-B)<=h_r(z)<=h_(r+1)(z+B).                 (3)
For example if k=h_r(z-B), sigma_r(k)<=z-B and sigma_(r+1)(k)<=sigma_r(k)+B<=z, so h_(r+1)(z)>=k. The reverse and upper inequalities are identical comparisons of relative run starts. No uniform smoothness of G or its increments is assumed.

For s=r or r+1 put
    W_s(j)=sum_{v=0}^{s-1} h_s(j-v)=S_(S_n^(s)+j)^(s)-s n.
For all j used here, S_n^(s)+j>=0, and W_s is strictly increasing with integer increments at least 1: the source self-reference forces S_(m+1)>S_m by monotonicity of a_s. W_s(0)<=0 and W_s(s+ell_s(n)-1)>=s, since all s terms at that last index have h_s>=1. For 0<=k<s, let J_s(n,k) be the largest j>=0 with W_s(j)<=k. It exists, lies in [0,2s-2], and the source run law gives
    a_s(s n+k)=S_n^(s)+J_s(n,k).                        (4)
This is the literal inverse-run denesting of A2's local construction.

Write J=J_r(n,i), J'=J_(r+1)(n,i'). Take j=J+2B+2, which is at most 3r for large r. Every offset in the following sums lies in the range of (3). Then
    W_(r+1)(j)
      = sum_{v=0}^{r-1} h_(r+1)(j-v)+h_(r+1)(j-r)
      >= W_r(j-B)-B
      = W_r(J+B+2)-B
      >= i+2 > i'.
Here W_r(J+1)>i and each later integer increment is at least 1. Therefore J'<j and J'-J<=2B+1. Conversely take j=J'+2B+2 (also <=3r eventually). The second inequality of (3) gives
    W_r(j)>=W_(r+1)(j-B)-h_(r+1)(j-B-r)
           >=W_(r+1)(J'+B+2)-B
           >= i'+2>i.
Hence
    |J'-J|<=2B+1=O(r^(1-q)).                            (5)
This is the key neighboring-order estimate: the absolute denesting terms are O(r), but their difference is much smaller. The proof uses only the one-unit change of each common-prefix run length and the lower bound (2).

Define b_s(x)=a_s(floor(s x))/s for x>=0. Equation (4) and the equality of the two sequences throughout the common prefix give
    b_r(x)-b_(r+1)(x)
      = (S_n^(r)/r-G(n-r-1))/(r+1) + J/r-J'/(r+1).      (6)
The added term of S_n^(r+1) is precisely a_(r+1)(n-r)=G(n-r-1). The J difference contributes O(B/r)+O(1/r)=O(r^(-q)), uniformly, by (5) and J<=2r. After multiplying by r^(1-q) it vanishes since 2q>1. By the uniform Golomb asymptotic and Riemann sums,
    r^(-q) S_n^(r)/r → C I(x/r),
    r^(-q) G(n-r-1) → C (x/r-1)^q
uniformly on the compact (the displayed arrows mean that the difference from the indicated function tends uniformly to zero). Consequently
    sup_{alpha<=x/r<=beta} |r^(1-q)(b_r(x)-b_(r+1)(x))-D(x/r)| → 0,       (7)
where D(t)=C[I(t)-(t-1)^q] is continuous and strictly positive on t>1. This controls the first difference directly; it is not inferred from the independent asymptotics of b_r and b_(r+1).

## 3. Second inverse-run scale: transfer to the true profile with O(1/r) error

For any s>=5 and x>=1 with m=floor(s x)>=3, homogeneity and the Lipschitz bound give
    |F_s(x)-F_s(m)/s|<=1/s.
Homogeneity again gives F_s(m)/s=F_s(sm)/s², and the approximation by a_s(sm) costs at most E_s/s²<=2/s. The run identity (4) with n=m, k=0 applies to every such m (no long-prefix assumption is needed for that identity), and its J bound costs at most 2/s. Thus
    |F_s(x)-S_m^(s)/s²|<=5/s.                           (8)
The sum S_m^(s)/s² is exactly the integral of the step function b_s over [(m-s+1)/s,(m+1)/s], with endpoints immaterial. This unit interval is shifted right from [x-1,x] by delta=(m+1)/s-x in (0,1/s]. For every t>=0, 0<=b_s(t+delta)-b_s(t)<=1/s, because the floor indices differ by at most one and adjacent increments of a_s are at most one. Therefore
    |F_s(x)-integral_{x-1}^x b_s(t) dt|<=6/s.           (9)
The integral comparison is the reason a one-step O(r^(q-1)) error does not obscure the neighboring-order gap of exactly that scale.

Apply (9) at s=r and s=r+1, and use (7) on a slightly enlarged compact to cover t in [x-1,x]. Uniform continuity of D and |t/r-x/r|<=1/r give
    sup_{alpha<=x/r<=beta}|r^(1-q)(F_r(x)-F_(r+1)(x))-D(x/r)| → 0.      (10)
The two errors in (9) vanish after multiplication by r^(1-q). Dividing by x/r bounded away from zero gives the uniform first-difference asymptotic for the actual slope:
    r^(2-q)(F_r(x)/x-F_(r+1)(x)/x) = D(x/r)/(x/r)+o(1).               (11)

## 4. Global extrema: exact asymptotic and eventual strict decrease

Choose maximizing phases x_r in [sqrt(r),r^(3/2)] and x_(r+1) in the corresponding (r+1)-interval. The already verified localization implies both x_r/r and x_(r+1)/r tend to t_*>1. Choose a compact [alpha,beta] inside (1,infinity) containing t_* in its interior. Both maximizing phases lie there after dividing by r for all large r. Since the slope is multiplicatively periodic and L_r its global maximum,
    F_r(x_(r+1))/x_(r+1) - F_(r+1)(x_(r+1))/x_(r+1)
      <= L_r-L_(r+1)
      <= F_r(x_r)/x_r - F_(r+1)(x_r)/x_r.
Apply (11) to both ends. The squeeze theorem gives limit D(t_*)/t_*. At the interior maximum H(t)=I(t)/t, differentiation gives t_* I'(t_*)=I(t_*). But
    (q+1) I(t)=t[t^q-(t-1)^q]+(t-1)^q=t I'(t)+(t-1)^q.
Hence (t_*-1)^q=q I(t_*), so D(t_*)/t_*=(1-q) C I(t_*)/t_*=(1-q)K. This proves (T), including strict eventual monotonicity, with the exact positive leading constant. In the source's notation the exponent is 3-phi and the constant is (2-phi)K.

## 5. Status, effective bridge and review request

The proof addresses an unbounded interval of orders and is genuinely stronger than the normalized sharp exponent. It does **not** by itself prove the finite exceptions absent: an effective threshold is still needed. The companion on-demand exact digit-window evaluator (A2 local rule, A86 asymmetric bounds) certifies consecutive comparisons much farther than the previous 2..100 without constructing all DFAO states; see the separately preserved code/results. The proof above uses the established classical Golomb asymptotic for uniform comparison and A9 localization, so no numerical extrapolation or asserted quantitative cutoff enters it. It is a conventional mathematical proof rather than an end-to-end Lean formalization; independent mathematical review is requested, especially of (3)–(5) and the exact averaging bridge (8)–(11). The new result is partial progress on the existing original item 1(i), not a new complete solution count.
