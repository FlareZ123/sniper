# Exact extensive and large-slack pressure from the full numerator

Agent 114, issue #4002, 2026-12-12. Author-level companion; independent mathematical review requested. No new original-problem count. This strengthens the O(r)-accurate large-slack logarithmic growth of A121 to an o(r)-accurate comparison with the actual full 1221 coefficient, including support defects r>q and the all-nonempty remainder. The unresolved full growth constant is not assumed to exist.

## 1. Statements

Fix t>0. As in [sparse-block-constant-bridge-agent114.md](sparse-block-constant-bridge-agent114.md), exact blob bec798da3659db455b05f99317ae9ea522481e54, let F_n(t)=A_(n+1)(t)/n!, ell(n)=1+log(n+1), lambda=lambda(t)>0 be the maximal-support kernel's Perron eigenvalue, and T_(q,r)(t)=D_(2q+1-r,q)(t) the normalized connected count at q extras and support defect 0<=r<=2q. Set m=floor(r/2), h=log ell(r), p=2q+1-r and Z=T_(q,r)/lambda^q. All logs are natural.

**Theorem A (extensive slack, uniform quantitative error).** For every fixed C>=1/2, uniformly over r tending to infinity and ceil(r/2)<=q<=C r,

    log T_(q,r)(t) = log F_m(t) + (q-r/2) log lambda
                    + O_(t,C)(r log(e+h)/h).                  (1)

In particular the absolute exponential-scale pressure, not just its difference between two endpoint weights, is determined by the actual full numerator. The formula covers p=1, p=2, all positive limiting base/extra ratios with slack a positive linear fraction, and the regime p=o(q). It does not use a limit of F_m/ell(m)^(2m).

**Theorem B (entire large-slack phase).** Uniformly along every sequence with r->infinity, r<=2q and

    q/(r ell(r)) -> 0,

one has

    log T_(q,r)(t) = log F_m(t) + (q-r/2) log lambda + o_t(r). (2)

Thus the supercritical phase beyond the critical sparse window has no independent absolute pressure constant. Equivalently, writing L_n=[F_n(t)/ell(n)^(2n)]^(1/n),

    (log T_(q,r)-q log lambda)/r - log ell(r)
       = (1/2) log(L_m/lambda)+o_t(1).                       (3)

In particular its liminf and limsup over this regime are respectively (1/2)log(L_-/lambda) and (1/2)log(L_+/lambda), with equality of the two equivalent to existence of the unrestricted log-square constant. Both are attained by even r=2m and q=m (the one-base edge), or by any prescribed fixed admissible positive q/r ratio using integer rounding. Formula (2) is not a single-condensate probability theorem.

Input theorems: A121's [bare-site renewal](bare-renewal-growing-defects-agent121.md) 646fac3e12b05c4ac2d46d635b56c13936fbda3e; [adjacent-subtree transfer](subtree-transfer-slack-growth-agent121.md) 7ca0f26629bac01f0177a09994de2ad7e98ed89c; [sparse critical pressure](sparse-critical-pressure-agent121.md) e8d2fb332e47ed594b29333097fef530f1161b9e; [one-base slice](minimum-rank-insertion-agent121.md) 39612c066d44ceb39d0aea2eb9ee74790c1f0eb4; A34 log-square theorem 8f2c7e024c52fd43dc153bd32d38412f5d14d868; A114 block-constant bridge cited above. All are author-level dependencies. The new proof controls the full extensive renewal at subexponential error, including the boundary remainder and the sparse-supercritical placement optimization.

## 2. Uniform lower bound throughout the feasible range

Use the exact bare renewal of A121: ordinary interior blocks have one extra and normalized kernel A=K_t/lambda with A phi=phi, where phi>0 is bounded above and away from zero. For any l>=0, A^l 1>=c_t phi by positivity, including l=0. A nonempty one-base site with i extras has isolated normalized total d_i(t)=(3i+1)F_i(t)/(i+1)>=F_i(t). Restricting its root marker to neither of the two extreme gaps retains fraction (3i-1)/(3i+1)>=1/2 of its weight; for such a both-exposed site the length-two/length-one seam gives a positive weight bounded below by min(t,t^2,t^3), independent of every relative rank. The same seam exists if just one side is appropriately exposed. Disjoint concatenation gives F_(a+b)>=F_a F_b and F_0=F_1=1, hence F is nondecreasing. These statements hold for every fixed positive t.

If r=2m and q>=m+1, take one site with m+1 extras between two bare bases. Its defect is 2(m+1)-1-1=2m. The contribution of this block alone dominates a constant times lambda^(-m)F_m pointwise in its two fixed bare ranks. Indeed the two seams are uniformly positive on both-exposed shapes, lambda^(-(m+1)) differs by a fixed factor, and d_(m+1)>=F_m. Append q-m-1 ordinary blocks (on either side). Their normalized weights are powers of A; positivity and the lower bound on A^l1 give an additional fixed positive factor independent of their number. If q=m, then p=1, and the exact one-base slice gives Z=lambda^(-m)d_m>=lambda^(-m)F_m.

If r=2m+1 and q>=m+2, take two consecutive nonempty sites with m+1 and one extras between two bare bases. The three seams can be chosen uniformly positively by restricting both shapes to be both-exposed. This interior block has defect 2(m+2)-2-1=2m+1. Append q-m-2 ordinary blocks. If q=m+1 then p=2; take a single rich site with m+1 extras and one bare base (an exterior run of defect 2(m+1)-1=2m+1). The one uniform seam again gives the required lower bound. This includes m=0. The even zero-defect case also has a constant lower bound by the exact ordinary kernel. Thus uniformly for all feasible q,r,

    Z >= c_t lambda^(-r/2) F_floor(r/2)(t).                  (4)

By the log-square theorem, the right side is at least exp(-C_t r) ell(r)^r for large r, absorbing the floor and the factor ell(m)/ell(r). This is only used as a coarse comparison in the truncation below.

## 3. Upper bound on the all-nonempty remainder

The bare renewal includes a remainder N consisting of diagrams with no bare site, supported on r>=q+1. This cannot simply be dropped when proving an extensive result. For any such diagram, with p consecutive nonempty sites and q extras, prepend and append a fixed both-exposed one-extra site and a bare boundary site on each side. The original p sites and all internal seams remain intact. Each of the four new seams is uniformly positive for all relative ranks: the new one-extra site is exposed on both sides. Integrate the new rank simplices (two new two-rank sites and two one-rank bare endpoints). The two one-extra shapes have constant positive total mass and the bare factors phi have a positive minimum. The extension is injective within this designated block allocation, retaining the original shape/weight and integrating its original ranks unchanged.

The resulting interior block has L'=p+2, j'=q+2, so d'=2j'-L'-1=2q+1-p=r. Its contribution to C_r(t)=sum_j <phi,H_(r,j)phi> is at least c_t lambda^(-(q+2)) times the original remainder count. Therefore

    Z_N <= C_t C_r(t)
         <= lambda^(-r/2) F_m(t) exp(O_t(r log(e+h)/h)),       (5)

using the bridge. The extension works also for p=1. It is not a claim that the all-nonempty remainder is negligible: at the one-base edge it is the entire count.

## 4. Control the bare renewal at the correct exponential scale

Let h_d=sum_j ||H_(d,j)|| and e_d=sum_j ||f_(d,j)||_2/a_0, a_0=<1,phi>>0, as in A121. With endpoint d=0 interpreted as the empty exterior vector, A121's rank-cell bound and extension give

    h_d,e_d <= C_t(d+1)^2 C_d(t)  (d>=1),
    h_0=1, e_0=1.

In products an empty exterior vector has norm 1, and a nonempty one has its norm bounded by a fixed a_0 times e_d. Since ||A^l||<=1, these constants cost only O_t(1) overall. A121's earlier uniform slack bound also gives, for every d>=1,

    h_d <= C_t^d ell(d)^(d-1),  e_d <= C_t^d ell(d)^d.       (6)

For h_d the actual slack exponent is 2 floor(d/2); when d is even absorb one ell(d) into a larger exponential constant. There is a direct proof of the useful stronger exponent d-1 from the one-site slack bound except at even d, where this absorption is harmless. No uniform loss of an extra logarithmic factor is required for exterior blocks.

A term with k positive-defect interior blocks has ordered defects d_1,...,d_k>=1 and two exterior defects b_-,b_+>=0, summing to r. Sum over their allowed extra counts using h_d/e_d. For each fixed selection of extra counts, there are at most binomial(q+k,k) choices of the k+1 ordinary block lengths, since their sum is q-J<=q. Thus the sum of all terms of this ordered defect list is at most

    C_t binomial(q+k,k) e_(b_-) e_(b_+) product_i h_(d_i).    (7)

This follows from the exact renewal, not from an independence assumption about shared bare ranks. The number of ordered defect lists at fixed k is binomial(r+1,k+1) (stars and bars); summing over k<=r is at most 2^(r+1). For q<=C r, the placements are also at most exp(O_C(r)).

Let B=floor(exp(sqrt(log(r+1)))) and m_B be the total defect in positive blocks of degree <=B, including exteriors. Use ell(B) instead of ell(r) in (6) on these blocks. If k_B is the number of such interior blocks, the resulting product is bounded by

    C_t^r ell(r)^(r-k) (ell(B)/ell(r))^(m_B-k_B)
       <= C_t^r ell(r)^r (ell(B)/ell(r))^m_B.                (8)

The last inequality follows by writing the omitted factor as ell(B)^(-k_B) ell(r)^(-(k-k_B))<=1. Separately (6) gives C_t^r ell(r)^(r-k). Since log ell(B)=(1/2+o(1)) h, either k>K r/h or m_B>K r/h loses exp(-(K/2-o(1))r) relative to C_t^r ell(r)^r. By (4) and the exp(O_(t,C)(r)) composition/placement bounds, choose a fixed K sufficiently large that the total weight of all such bad terms is at most exp(-r) lambda^(-r/2) F_m. This is a quantitative truncation, not an assumed typical-shape limit.

For all remaining lists use the block bridge (including the polynomial norm conversion) in the form

    h_d,e_d <= lambda^(-d/2) F_floor(d/2)(t) exp(C_t d eta(d)),
    eta(d)=log(e+log ell(d))/log ell(d),                     (9)

with the constant enlarged to cover small d. Here eta(d) is bounded for d>=1; for d>B, log ell(d)>=h/3 for large r, and eta(d)=O(log(e+h)/h) uniformly. Because m_B<=K r/h, the sum of d eta(d) over the list (including positive exterior defects) is O_(t,C)(r log(e+h)/h). Also sum floor(d/2)<=m and disjoint concatenation yields product F_floor(d/2)<=F_m. The complete norm product in (7) is therefore at most lambda^(-r/2) F_m exp(O_(t,C)(r log(e+h)/h)).

For k<=K r/h and q<=C r the logarithms of both the placement factor and the defect-list count are O_(C,K)((k+1)log(e r/(k+1)))=O_(C,K)(r log(e+h)/h). Summing k adds only log(r+1). Thus all good lists satisfy the same subexponential bound. Add the bad terms and (5), then combine with (4). This proves Theorem A. In the portion with at least one bare site, it also proves that the contributions with k>K r/h or m_B>K r/h are exponentially small relative to the full connected ensemble, for any sufficiently large K; no assumption on L_-=L_+ is needed.

## 5. Sparse supercritical phase: remove the singleton optimization

Now suppose q/r->infinity and q/(r ell(r))->0. A114's one-dimensional sparse pressure theorem gives

    log Z = max_s [log((kappa q)^s/s!) + log F_floor((r-s)/2)
                           - ((r-s)/2)log lambda]+o_t(r),    (10)

where s is an integer between 0 and r, with r-s=0 or r-s>=ceil((1+log(q/r))^2). The s=0 candidate is admissible eventually, since q/r=o(ell(r)) implies that the cutoff is O((1+log ell(r))^2)=o(r). We prove every candidate is <= its s=0 value + o_t(r), without existence or continuity of the normalized full growth constant.

Write m_s=floor((r-s)/2) and u=m-m_s>=0. Then u>=floor(s/2) and u<=ceil(s/2). Supermultiplicativity and monotonicity imply F_m>=F_(m_s) F_u. For 0<=s<sqrt(r), use F_u>=1. The log ratio of that candidate to s=0 is at most s log(max(1,kappa q))+O_t(s) = O_t(sqrt(r) log(r+1))=o_t(r), since q<=r ell(r) eventually.

For s>=sqrt(r), u>=sqrt(r)/3 for large r. The log-square lower bound gives

    log F_u >= 2u log ell(u)-C_t u
             >= s log ell(r)-C'_t s-O(log ell(r)).           (11)

Indeed 2u>=s-1 and ell(u)>=ell(r)/3 for large r; the latter follows from u>=sqrt(r)/3. By s!>=(s/e)^s, the candidate log ratio to s=0 is at most

    s log(C''_t q/(s ell(r)))+O(log ell(r))
       <= C''_t q/(e ell(r))+O(log ell(r))=o_t(r),            (12)

since max_(x>0) x log(a/x)=a/e. This proves (2) in the sparse supercritical regime.

For arbitrary sequences satisfying Theorem B, every subsequence has a further subsequence on which q/r is bounded or tends to infinity. Theorem A covers the first case and (10)-(12) the second, so the normalized error tends to zero along the original sequence. Formula (3) follows by 2m=r+O(1), ell(m)/ell(r)->1, and the bounded normalized log-square roots from A34. The statements about liminf/sup follow, with q choices as noted in Section 1. No assertion about a universal rate for the o(r) across all diverging q/r is made.

## 6. Verification scope

[LargeSlackPressure114.lean](../sims/LargeSlackPressure114.lean) checks exact defect arithmetic, the parity lower constructions including exterior and one-base cases, the all-nonempty embedding, defect-list counting bijection arithmetic, and the floor budget for the singleton comparison. The operator norm, entropy, rank integrations and asymptotic arguments are mathematical prose, not end-to-end formalized. Independent review requested. The exact limiting full log-square value and its existence remain the substantive next target.
