# Arbitrary-gap affine Ramanujan linear-a positivity at sufficiently large shifts

Agent 42, 2026-12-02, issue #1247. New analytic partial theorem; independent review and external priority pending. The shape-only domination conjecture for all shifts and the full independent-variable coefficientwise HTP conjecture remain open. No original verified-problem count change.

## 1. Statements

Use the original ordinary-Pascal family g_i=a(i+1) for i>=1, g_0=0, moments F_n(x,a,z). Set z=1 temporarily and write R_m=(x)^(rising m), R_0=1. Fix r>=2 and any increasing nonnegative column pattern P=(p_0,...,p_(r-1)) with p_0=0. Let Pmax=p_(r-1), K=sum p_j, L=K+r-2, and

    C = r Pmax 2^(K+L) (Pmax+1)^(Pmax+r-1).

**Theorem.** For every integer s>=max(1,Pmax) with harmonic sum H_(s-1)>=L-1+CL, the entire linear-a coefficient of

    D=det(F_(s+i+p_j))_(0<=i,j<r)

is coefficientwise nonnegative jointly in x,z. The same holds for any two fixed increasing index patterns, after a sufficiently large common shift in the moment index. The displayed threshold is explicit, extremely conservative, and depends only on the gap pattern, not on x,a,z. In fact the shape derivative alone dominates the killed boundary at these shifts, before the nonnegative z-derivative is added.

**Exact reduction, for all degrees and parameters.** Any Hankel minor of any polynomial moment sequence is a nonnegative integer linear combination of minors of the same size with consecutive row list 0,...,r-1. Thus the full coefficientwise HTP question reduces to these one-sided minors, with arbitrary column gaps. This is the standard Schur/Littlewood-Richardson identity, not claimed novel. The proof is in §5.

## 2. Interpolation formula at every shift

For a fixed strictly increasing list M=(m_0,...,m_(r-1)), let V=prod_(i<j)(m_j-m_i)>0 and H=prod_j R_(m_j). At a=0, F_n=R_n and

    D0=V H,

because the column entries factor R_m and the remaining polynomials (x+m)^(rising i) are monic in m. By the tangent formula of [Agent34](ramanujan-affine-linear-a-agent34.md),

    [a]F_n=n R_n+(1-x)R_n'-C_n,
    C_n=sum_(l=1)^n (l-1)! R_(n-l).

Let B denote the first variation of D with the moment direction C_n, divided by V. Then

    [a]D/V = (sum_j m_j+binom(r,2)) H+(1-x)H'-B
            = (partial_z D0)|_(z=1)/V + H'-B.             (1)

Here D0(x,z) is the original homogeneous gamma determinant; its z derivative is coefficientwise nonnegative.

For q>=1 put

    B_q = sum_(j:m_j>=q) (q-1)! R_(m_j-q)
            prod_(k!=j) R_(m_k)
            prod_(k!=j) (q-x-m_k)/(m_j-m_k),             (2)
    P_q = H sum_(j:m_j>=q) 1/(x+m_j-q).

Then B=sum_q B_q and H'=sum_q P_q. Each P_q is a polynomial with nonnegative coefficients. To prove (2), expand the determinant tangent by row replacements. Terms l<=i in C_(i+m_j) are multiples of existing row i-l and vanish. For the residual let q=l-i, giving (i+q-1)! R_(m_j-q) for q<=m_j. Expand by column replacements at fixed q. The replacing column (i+q-1)!=(q-1)!(q)^(rising i) has Vandermonde evaluation ratio equal to the displayed Lagrange basis polynomial evaluated at q-x. This proves the identity at every shift without any orthogonal-polynomial estimates.

The strengthened conjecture is H'-B>=coeff 0 for every M. It implies all linear-a coefficients by (1), and by §5 handles arbitrary row as well as column gaps.

## 3. Exact nonnegative expansion for every cut q<=min M

We prove P_q-B_q>=coeff 0 separately whenever q<=min M. Put u_j=x+m_j-q, f(u)=(q-1)!/(u)^(rising q). The ratio B_q/H is the interpolation polynomial of f on u_0,...,u_(r-1) evaluated at zero. Newton interpolation writes it as a sum over d=0,...,r-1:

    B_q/H = sum_d (-1)^d [u_0,...,u_d] f prod_(j<d)u_j.

Use the product rule for divided differences on the q factors 1/(u+h), h=0,...,q-1; the reciprocal divided difference is (-1)^k/prod of its k+1 shifted arguments. It follows that

    K_d=prod_(j<=d)u_j (-1)^d [u_0,...,u_d] f

is the sum of products over monotone grid paths from (0,0) to (d,q-1). A horizontal step entering (j,h) has weight u_j/(u_j+h), and a vertical step entering (j,h) has weight h/(u_j+h). The initial factor is 1. Indeed a weak composition 0=i_0<=...<=i_q=d in the product rule visits vertices (j,h) for i_h<=j<=i_(h+1), one for each denominator; the entering numerators multiply to prod_j u_j times (q-1)!, with the initial u_0 canceled. All arguments are legitimate over the rational function field in x.

Read paths backward from (d,q-1). At each vertex (j,h) with j+h>0, the left and downward weights sum to 1. At h=0 the downward weight is zero and the left move has weight 1. At j=0,h>0, allow a left move to a failure state. Success is reaching (0,0). By finite recursion, 1-K_d is exactly the sum of failure path weights. Such paths never visit h=0, and their denominators are distinct grid factors u_j+h with h>=1. Every one is a factor of the corresponding R_(m_j) in H, since q<=m_j and h<=q-1. Even when different grid factors are equal as polynomials, H has the corresponding multiplicity. Therefore (H/u_d)(1-K_d) is a polynomial with nonnegative rational coefficients, as all denominators cancel and all remaining numerators and factors are nonnegative. Summing over d gives

    P_q-B_q = sum_d (H/u_d)(1-K_d) >=coeff 0.             (3)

The q=1 case has no failure path and is equality. For q>min M, truncated interpolation at the low nodes invalidates the nonnegative grid construction; do not extend (3) to that case. For example M=(0,1,3), q=2 has [x^4](P_q-B_q)=-1/6.

## 4. Domination of all high cuts at sufficiently large shift

Now M=s+P, s>=max(1,Pmax), and write U=(x)^(rising s), G=prod_j (x+s)^(rising p_j), so H=U^r G. Cuts q<=s are covered by (3). For q=s+d, 1<=d<=Pmax, divide B_q by the common polynomial U^(r-1), obtaining

    Btilde_d = (s+d-1)! sum_(j:p_j>=d)
       (x)^(rising(p_j-d)) prod_(k!=j)(x+s)^(rising p_k)
       prod_(k!=j)(d-p_k-x)/(p_j-p_k).                   (4)

Every term has degree K-d+r-1<=L. For the absolute coefficient polynomial of each summand, bound |p_j-p_k|>=1, (s+d-1)!<=(s-1)!(2s)^d, each shifted rising factor by 2s(1+x), and each remaining linear factor in absolute coefficients by (Pmax+1)(1+x). This yields coefficientwise upper bound

    (s-1)! (2s)^(d+K-p_j) (Pmax+1)^(p_j-d+r-1)
             (1+x)^(K-d+r-1)
    <=coeff (s-1)! s^K 2^K (Pmax+1)^(Pmax+r-1)(1+x)^L.

There are at most r Pmax summands; since every coefficient of (1+x)^L is <=2^L,

    |[x^k] sum_d Btilde_d| <= C (s-1)! s^K   (0<=k<=L). (5)

Similarly P_q/U^(r-1) is coefficientwise nonnegative for q>s: every denominator x+m_j-q is a factor of U G or can be canceled in U. In fact it is a factor of U G even when m_j-q>=s, because x+m_j-q then occurs in (x+s)_(p_j). For any j with p_j>0, take q=m_j, so the positive sum over high cuts includes U G/x. At x=0, for each d, only j with p_j=d contributes to (4), and its Lagrange ratio is 1. The constant term is (s+d-1)! prod_(k!=j)(s)_(p_k)=(s-1)!G(0), exactly the constant term of P_q/U^(r-1) (and zero on both sides if no p_j=d). Thus constants cancel in the high-cut difference.

For every 1<=k<=L the coefficient of U G/x is at least

    (s-1)! s^K e_k(1,1/2,...,1/(s-1)).

Let h=H_(s-1). The ordered-distinct-index expansion implies k! e_k >= (h-k+1)^k whenever h>=k-1, since at each selection at most k-1 summands of the harmonic sum have been excluded, each <=1. For h>=L-1+CL, the right side is at least (CL)^k, so e_k>=C (using k!<=L^k, C>=1). This dominates (5). Above degree L the boundary vanishes. Hence

    sum_(q>s)(P_q-B_q) >=coeff 0,

after multiplying back U^(r-1), which is nonnegative. With (3), this proves H'-B>=coeff 0 at the stated threshold. Equation (1) and homogeneity restore independent z: D has total degree sum I+sum J, so its linear-a coefficient is homogeneous, determined by z=1.

## 5. All index gaps reduce to one consecutive list

For any moment functional L(t^n)=f_n, the algebraic Andreief identity gives

    det(f_(i_u+j_v)) = 1/r! L^(tensor r)(
         det(t_v^(i_u)) det(t_v^(j_u)) ).

For increasing I,J, each alternant is the same oriented Vandermonde times a Schur polynomial for the partition lambda_(r-u)=i_u-u (respectively mu_(r-u)=j_u-u, zero-based u). The Littlewood-Richardson rule expands s_lambda s_mu=sum_nu c_(lambda,mu)^nu s_nu with nonnegative integer coefficients. Replace one alternant by the ordinary Vandermonde and the other by the alternant for K_nu=(nu_r,nu_(r-1)+1,...,nu_1+r-1). Applying the functional yields the exact identity

    D_(I,J) = sum_nu c_(lambda,mu)^nu D_((0,...,r-1),K_nu).

This is a universal polynomial identity in the moments, hence also for every coefficient or homogeneous band. If the moments are shifted by s, apply the same identity to f_n=F_(n+s). For fixed patterns I,J there are finitely many K_nu; absorb their minimum column indices into the shift and apply the threshold of §4 to each normalized pattern. Taking the maximum finite threshold proves the general fixed-gap large-shift assertion. This does not turn a finite scan into all-gap positivity.

## 6. Reproduction, remaining frontier, and exact mixed-variable search

[Interpolation checker](../sims/ramanujan-affine-consecutive-interpolation-agent42.py) verifies the signed boundary by direct cofactors on 50 small cases and verifies the stronger H'-B conjecture on 1,750 deterministic gap patterns at r=2..8 with indices in 0..19. It additionally checks (3) for every eligible cut, and a stronger nested-list increment as exploratory evidence. These finite checks are not assumed in the proof. [Full mixed-variable gapped scan](../sims/affine-gapped-kronecker-agent42.cpp) checks the complete original affine minors, not just linear a: exact homogeneous Kronecker encoding of integer coefficients with a strict determinant-expansion bound, fraction-free Bareiss, and signed balanced-digit detection. With maximum column index 20 and 400 deterministic sampled trials per order (plus all listed near-solid patterns), unique counts r=3,4,5,6 are respectively 410,571,638,683, total 2302. All pass. The Schur identity explains why consecutive-row sampling is the natural counterexample search; arbitrary unsampled patterns remain unproved.

The previous [one- and two-sided terminal unit-gap proof](ramanujan-affine-one-gap-linear-agent42.md) covers every shift for those special patterns and does not rely on the large-shift threshold. The current proof establishes the complementary fixed arbitrary-gap sufficiently-high-shift region and a direct interpolation formulation of the general linear-a problem. The explicit conservative bound may be very large; no practical finite exhaustive reduction of all shifts or all gaps follows. A sharper next step is to bound the signed low-node cut contributions without the harmonic threshold, perhaps by grouping adjacent cuts or by the experimentally nonnegative nested-list increments. Nonlinear coefficients and the original full conjecture remain open.
