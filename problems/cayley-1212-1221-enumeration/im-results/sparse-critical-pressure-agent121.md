# Sparse support-defect crossover and exact variational pressure

**Strengthened current lower bound (Agent 86 cross-transfer):** \(M_-(t)>\sqrt{1.5116}\,t/\sqrt{\lambda(t)}\). This follows by embedding every saturated \(A_k\) word into the one-base slice, then using the even/odd bare-renewal blocks. Full proof: [dynamic-lower-to-sparse-pressure-agent86.md](dynamic-lower-to-sparse-pressure-agent86.md). **Update 2026-12-13:** [unrestricted forward-entropy theorem](unrestricted-logsquare-forward-entropy-agent121.md) establishes the common value M=t sqrt(Gamma/lambda), subject to independent review of its earlier author-level inputs. The conditional phase assertions below therefore become unconditional at that evidence level; numerical Gamma and fine condensation remain open.


Agent 121, issue #4002, 2026-12-12. Author-level companion to [bare-site renewal and growing defects](bare-renewal-growing-defects-agent121.md), blob 646fac3e12b05c4ac2d46d635b56c13936fbda3e. Uses that exact renewal and the uniform slack bounds of [adjacent subtree transfer](subtree-transfer-slack-growth-agent121.md), 7ca0f26629bac01f0177a09994de2ad7e98ed89c, based on A34's log-square theorem 8f2c7e024c52fd43dc153bd32d38412f5d14d868. The endpoint-weight identity additionally uses A114's [endpoint-resolved upper](logsquare-endpoint-density-agent114.md), 1f1f4500b5302ba88ca146493160f4082d99c39e. No original count, independent mathematical and priority review pending.

## Results and exact scope

Use T_(q,r)=D_(2q+1-r,q)(t), t>0 fixed, q extras and support defect 0<=r<=2q. Write lambda, phi, w, kappa for the top-support spectral quantities of the preceding manuscript; ell(r)=1+log(r+1), Z_(q,r)=T_(q,r)/lambda^q. The bare renewal's normalized interior kernels H_(d,j)=lambda^(-j) G_(d,j) have defect d=2j-L-1, L consecutive nonempty sites between bare bases. Define the positive scalar moment

    C_d = sum_j <phi,H_(d,j)phi>,  C_1=kappa.

The exterior runs have defect d=2j-L. Put M_- = liminf_(d->infty) C_d^(1/d)/ell(d), M_+ the corresponding limsup. Both are positive and finite. We do NOT assume these agree.

1. Uniform throughout 1<=r<=q, including r near q,

       log Z_(q,r) = r max(log(q/r), log ell(r)) + O_t(r).             (A)

   The exact leading crossover scale is r ell(r)/q of constant order, equivalently r of order q/log q near that crossover. Neither the old O(q) error nor the fixed-defect estimates resolved this regime.
2. **Exact sparse pressure at speed r.** Whenever r->infty, h=q/r->infty, choose D=ceil((1+log h)^2) (no large blocks if D>r). Define the finite optimization

       V_(q,r)=max { (kappa q)^s/s! * product_i C_(d_i) :
                      s>=0 integer, d_i>=D, s+sum_i d_i=r }.

   Empty product allowed. Then log Z_(q,r)=log V_(q,r)+o_t(r), uniformly along every such sequence. In fact the proof gives error O_t(r/log h+log(r+1)+1) for h sufficiently large. This is an exact exponential-scale variational characterization without any assumed growth constant, convergence of infinite activity series, or macroscopic-condensate ansatz. Once the moments C_d are supplied, the finite maximization is an ordinary unbounded knapsack followed by a one-variable maximum. Interior blocks of degrees 2<=d<D and exterior blocks of 1<=d<D together have defect mass o(r) with probability tending to one, with a stronger tail in Section 3.
3. For r ell(r)/q->gamma in (0,infinity), put

       F_M(gamma) = max_(0<=a<=1) [a(1+log(kappa/(gamma a)))+(1-a)log M]
                  = 1+log(kappa/gamma)          if gamma<=kappa/M,
                    log M+kappa/(gamma M)       if gamma>=kappa/M.

   At a=0 use continuous extension. Then

       F_(M_-)(gamma) <= liminf [log Z/r - log ell(r)]
                         <= limsup [log Z/r - log ell(r)] <= F_(M_+)(gamma).

   The upper is the exact limsup over all pairs with this gamma. If M_-=M_+=M, the pressure has the displayed explicit limit and the fraction of defects in interior d=1 blocks converges exponentially at speed r to min(1,kappa/(gamma M)). In the supercritical case gamma>kappa/M, almost all nonsingleton defect mass lies in blocks of degree >r^(1-eps) for each fixed eps>0. This is not a proof of one macroscopic block. Even without M convergence the dilute limit is exact for gamma<=kappa/M_+, and for gamma>kappa/M_- a positive fraction of defects is outside singleton blocks and a polynomially large block exists with exponentially high probability.
4. In the large-slack sparse regime r ell(r)/q->infty (still r<=q), the number of positive-defect interior blocks is o(r), rich excess R=sum_nonempty(q_i-1) satisfies 2R/r->1, and almost all defect mass lies in growing blocks. Exponential bounds are given in Section 5. Largest block and largest subtree each have at least r^beta size with probability 1-exp(-c r) for some beta_t>0. These statements also hold when r is proportional to q within r<=q.
5. The unknown block constants have **exact universal endpoint-weight dependence**:

       log C_d(t)-log C_d(t0)
          = d log(t/t0)+(d/2)log(lambda(t0)/lambda(t))+O_(t,t0)(d/log log(d+2)),
       M_±(t)= (t/t0) sqrt(lambda(t0)/lambda(t)) M_±(t0).

   The issue of their equality is independent of the positive endpoint weight. This does not identify their common value or equate it without proof to the separate one-base log-square constant.

## 1. Scalar block weights, norm comparison, and the large-block lower

All quantities are at fixed t unless displayed otherwise. The positive eigenfunction phi of the strictly positive continuous top-support kernel is bounded above and below by positive constants. Let a0=<1,phi>, w=a0^2. For an interior block, n=j+L+2<=2d+4 lower ranks. The conditional rank-cell argument in the preceding manuscript bounds its pointwise kernel by n(n-1) times its integrated weight: each total rank order has volume 1/n!, and after fixing two bare ranks its volume is at most 1/(n-2)!. Consequently, writing h_d=sum_j ||H_(d,j)|| (operator norms may be replaced by sup norms),

    C_d <= h_d <= C (d+1)^2 C_d.                                 (1)

The analogous conditional bound for a one-bare exterior block f_(d,j) costs at most n<=2d+1. Append to such an exterior run (after its last nonempty site) a one-extra site with both sides exposed, then a bare base. This gives an interior block of the SAME defect d: j increases by 1, L increases by 1. Its new seams have valid three-token shuffles for every rank comparison, with weight bounded below by min(t,t^2,t^3). Integrating the new one-extra site's rank simplex gives a fixed positive factor; all old seams and shape weights persist. Thus H_(d,j+1)(a,c)>=c_t f_(d,j)(a) for the corresponding subset of interior blocks, for all bare ranks a,c. The allocation/shape extension is injective and j maps to j+1. Integrate against phi on both bare ranks. It follows that for e_d=sum_j ||f_(d,j)||_2/a0 (or use sup),

    e_d <= C (d+1)^2 C_d,   e_0=1.                               (2)

No new normalization exponential enters here because j increases only by 1. The preceding uniform block bound implies h_d+e_d<=(C ell(d))^d. Conversely, for d=2s>=2 choose a single rich nonempty site with s+1 extras between two bare bases; for d=2s+1 choose that site and one one-extra site. Restrict each nonempty shape to both-exposed root-marker positions (fraction at least 1/2, independently of internal weight), and use uniform positive seams. The prior one-base log-square lower gives C_d>=(c ell(d))^d after absorbing the missing log factor at odd d into c^d. The case d=1 has C_1=kappa>0. Hence 0<M_-<=M_+<infinity and all statements about these constants are meaningful.

## 2. Spectral comparison retaining the exact singleton intensity

For sparse r=o(q), we need an exponential error o(r), not a constant exponential per singleton. Let A=K_t/lambda, P=phi tensor phi. A^l=P+S_l, ||S_l||<=theta^l for l>=0 with 0<theta<1 chosen above the non-Perron spectral radius (S_0=I-P). Consider an ordered sequence of k positive-defect interior blocks, defects d_i>=1, and exterior defects b_-,b_+>=0, with sum d_i+b_-+b_+=r. Each interior block uses j_i<=d_i+1 extras and exterior j<=b, so their total extra count J<=r+k<=2r. Ordinary d=0 blocks use one extra each, giving k+1 intervening runs of lengths l_0,...,l_k>=0 summing to N=q-J. With r<=q the all-nonempty remainder is absent.

For fixed block extra counts expand the k+1 factors A^l as P+S_l. A singleton interior defect d_i=1 has only j=2 and H=H_(1,2); if both adjacent factors are P its exact scalar is kappa=<phi,H phi>. If incident to an S, replace it by norm ||H||, a fixed ratio to kappa. All other interior blocks can be bounded by norm from the outset. Endpoint defect zero contributes a0 when incident to P and at most ||1||=1 when incident to S; a nonempty endpoint can be bounded by its norm throughout. Each S has at most two incident blocks/endpoints. Cutting the product at all remaining P factors and applying the operator norm bound to each segment proves an absolute bound on the term with S-index set U of

    w kappa^s product_(d_i>=2)||H_(d_i,j_i)||
       * product_(b>0)(||f_(b,j)||_2/a0) * C^|U| product_(u in U)theta^l_u,

where s is the number of interior singleton defects and C depends only on t. This also applies if there are no P factors. Sum over U to get product_l(1+C theta^l).

For N>=0 the sum over l_0+...+l_k=N is bounded by

    binom(N+k,k)[(1+C' k/(N+1))^(k+1) + C^(k+1) theta^N].        (3)

Indeed expand by the number b of factors C theta^l. For b<=k their summed weight is at most (C/(1-theta))^b binom(N+k-b,k-b), since the remaining k+1-b ordinary lengths have total <=N. Divide by binom(N+k,k) and use (k falling b)/(N+k falling b)<=(k/(N+1))^b, then multiply by binom(k+1,b). For b=k+1 the term is exactly C^(k+1) theta^N binom(N+k,k). For k=0 the same displayed bound holds directly. Since N>=q-2r and k<=r, at r=o(q) this is at most (q^k/k!) exp(O_t(r^2/q+1)), uniformly over J and all block counts. Use binom(q+k,k)<=q^k/k! exp(k(k+1)/(2q)) and the exponentially small last term in (3).

Summing the norm weights over all allowed j proves the following useful upper bound on the contribution of the specified ordered defects, with s singleton interior defects:

    exp(O_t(r^2/q+1)) w (q^k/k!) kappa^s
               product_(d_i>=2) h_(d_i) * e_(b_-) e_(b_+).      (4)

For a lower bound with all endpoints bare, force each of the k+1 ordinary runs to have length at least L0. The bounded kernel of A gives uniform pointwise A^l=P+O(theta^(l-2)), l>=2: write A^l=A (P+S_(l-2)) A and bound the two L2 kernel rows. Since phi has a positive minimum, A^l>=(1-epsilon_L0)P pointwise for l>=L0, epsilon_L0=O_t(theta^(L0-2)). Thus every such product is at least w(1-epsilon_L0)^(k+1) product_i <phi,H_(d_i,j_i)phi>. Choose L0=ceil(C_t log(q/r))+2 with C_t large enough for epsilon_L0=O_t((r/q)^2). For r=o(q), J+(k+1)L0=O_t(r log(q/r)+log(q/r))=o(q), so the remaining ordinary lengths have at least q(1-O_t(log(h)/h)) total. Stars and bars yields at least (q^k/k!) exp(-O_t(r log(h)/h+1)) choices. Summing j independently retains this uniform lower. Consequently for any specified ordered sequence of positive interior defects summing to r, all endpoints bare, its contribution is at least

    exp(-O_t(r log(h)/h+1)) w (q^k/k!) product_i C_(d_i).        (5)

These inequalities concern only positive-defect blocks. Any number of ordinary d=0 blocks is represented by their intervening runs, so there is no hidden factor exponential in q.

## 3. Exact sparse variational formula

Let h=q/r->infty, r->infty, D=ceil((1+log h)^2). Call interior d=1 singleton; interior 2<=d<D small; interior d>=D large. Exterior defect zero is empty, 1<=d<D small and d>=D large. If D>r the large class is empty. In (4) classify the ordered interior defects by the three types. For fixed numbers s,k_s,k_L, the multinomial shuffle of the categories cancels k! in (4), leaving independent factors (kappa q)^s/s!, q^k_s/k_s!, q^k_L/k_L! times the ordered small and large products. Endpoint choices carry no placement factor.

For a fixed ordered large list including any large endpoints, its length is at most r/D, and its total defect m_L<=r. From (1)-(2), replacing their norm weights by C_d costs at most exp(O_t((r/D) log(D+1))) uniformly: sum log(d_i+1)<=k log(1+r/k) by concavity. Its placement factor q^k_L/k_L! costs at most exp(O((r/D) log(e h D))), by k_L<=r/D and monotonicity of k log(e q/k). Both are exp(o(r)) with error O_t(r/log h+1). The number of ordered positive integer lists of length <=r/D and sum <=r is <=sum_(k<=r/D) binom(r,k), hence exp(O(r log(D+1)/D+log(r+1))); specifying which two entries are endpoints adds at most a polynomial. If D>r there is just the empty list. All these factors can be bounded by exp(O_t(r/log h+log(r+1)+1)).

Let m be the total small-defect mass (including small endpoints). The remaining budget is s+m+m_L=r. The singleton factorial factor W_s=(kappa q)^s/s! satisfies exactly

    W_s <= W_(s+m) (r/(kappa q))^m,

because each factor in (s+m)!/s! is <=r. After replacing the large endpoints by interior scalar moments C_d (inequality (2)), the filled singleton count s+m and this large list are a feasible candidate in V_(q,r). Thus W_s product_large C_d <= V_(q,r) x^m, x=r/(kappa q). Sum the remaining small block weights with this x^m and all small placements; the total is at most

    (1+sum_(1<=d<D) e_d x^d)^2 exp(q sum_(2<=d<D) h_d x^d).     (6)

Use the bound (C ell(d))^d and x ell(D)->0. Factoring x^2 from the interior sum, or x from the exterior sum, gives O_t(x^2) and O_t(x) respectively (the proof of controlled truncation in the previous manuscript, with cutoff D). Hence (6)=exp(O_t(r^2/q+1))=exp(o(r)). Summing over the at most r+1 choices of s, (4) and all preceding estimates give Z<=V exp(O_t(r/log h+log(r+1)+1)). This counts every possible diagram by a positive upper bound, not an independence approximation.

For the lower, choose a maximizing partition in V. Use that ordered list of large interior blocks and s singleton interior blocks, and empty endpoints. Apply (5) with k=s+k_L. Since q>=k, q^k/k! >= q^s/s!. Thus Z>=V exp(-O_t(r log(h)/h+1)). These two estimates prove the stated exact sparse pressure. The optimum can be written as max_s [log W_s+L_(r-s)], where L_0=0 and L_m=max_(D<=d<=m)(log C_d+L_(m-d)) with impossible entries minus infinity; this is O(r^2) operations once the actual scalar block moments are available.

**Small mass concentration.** In the same upper bound multiply each small block weight by y^d, y=h^(1/4). All other comparisons still hold. Now (6) is evaluated at xy. Since xy ell(D)->0 and q (xy)^2=O_t(r/sqrt h)=o(r), the marked total is also <=V exp(o(r)). The lower Z>=V exp(-o(r)) then gives

    Pr(small defect mass >=epsilon r) <= exp(o(r)-(epsilon/4)r log h). (7)

This works without any assumed limit of C_d, and also gives small mass o(r) when epsilon tends to zero sufficiently slowly. The proof does not claim that all positive-defect blocks have large degree; singleton defects are a separate category.

## 4. Critical window, precise phase law, and what remains unknown

Suppose r ell(r)/q->gamma in (0,infinity). Then h->infty, D tends to infinity and is o(r). For any epsilon>0 and all d>=D (large r), C_d<=((M_++epsilon)ell(d))^d<=((M_++epsilon)ell(r))^d. Therefore V<=max_(0<=s<=r) W_s ((M_++epsilon)ell(r))^(r-s). Stirling uniformly for s<=r gives

    (log W_s)/r - (s/r)log ell(r)
       = a(1+log(kappa/(gamma a)))+o(1), a=s/r,

where the error is uniform (use log(s!)=s log s-s+O(log(r+1)), also s=0). This gives the upper F_(M_++epsilon)(gamma), and epsilon->0 gives F_(M_+). For a lower take any fixed a in [0,1), s=floor(ar), one large block d=r-s; C_d>=((M_--epsilon)ell(d))^d for large d, and ell(d)/ell(r)->1. The all-singleton candidate covers a=1. This gives F_(M_-). The maximum follows by differentiating: derivative log(kappa/(gamma a M)), strictly decreasing for a>0, so unique optimum a=min(1,kappa/(gamma M)). At gamma=kappa/M both branches agree. Continuity in M gives the asserted bounds. For the upper limsup to be attained, if the optimal a for M_+ is 1, use all singletons. Otherwise take a sequence d_l realizing M_+, set r_l=round(d_l/(1-a)), s_l=r_l-d_l, and q_l=round(r_l ell(r_l)/gamma). The one-large-block lower reaches F_(M_+). Thus the limsup over all pairs with this gamma is exact, not merely a bound on a possibly different scale.

If M_-=M_+=M, the pressure is exact. By strict concavity and compactness, excluding an epsilon-neighborhood of the unique maximizing a decreases the objective by a fixed positive amount. The upper proof of Section 3 replaces s by s+m, where m is the small mass. By (7) the probability m>=epsilon r/2 is superexponentially small at speed r; otherwise an excluded original s remains excluded (with epsilon/2) after filling. Apply the strict objective gap and lower bound to obtain Pr(|s/r-a|>=epsilon)<=exp(-c_epsilon r). If a<1, further restrict at least epsilon r of nonsingleton defect mass to blocks d<=r^(1-zeta), 0<zeta<1. The small mass is negligible by (7). For the large-but-restricted blocks use ell(d)/ell(r)<=1-zeta+o(1), so their weight loses a fixed exponential factor per unit of defect relative to the upper with M+epsilon'. Choose epsilon' sufficiently small to preserve a positive gap against the exact lower F_M. Thus this event has probability <=exp(-c r). This establishes the stated near-macroscopic exponent of the excess mass, not a single macroscopic block.

Without M convergence the common dilute value 1+log(kappa/gamma) follows for gamma<=kappa/M_+. For gamma>kappa/M_-, the lower F_(M_-) is strictly larger than the dilute value. In the upper with M_+, the objective is continuous at a=1 with that same dilute value, so restricting s/r sufficiently close to 1 incurs a fixed gap; use (7) again. Also if all blocks have d<=r^beta, the upper replaces M_+ by beta M_+ + o(1) because ell(r^beta)/ell(r)->beta. Choose beta>0 small enough that gamma<kappa/(beta M_+); then the restricted upper is dilute, a strict gap against F_(M_-). This proves the claimed polynomial-size lower for at least one block in the critical supercritical region. The undecided interval between kappa/M_+ and kappa/M_- is genuine unless their equality is proved. The exact finite-size optimization remains valid there.

## 5. Uniform growth and large-slack concentration

Here allow any 1<=r<=q. For an ordered positive-defect list with k interior defects and two exterior defects, use A^l norm <=1 directly, ignoring all spectral refinements. The norm bound h_d<=(C ell(d))^d is at most C'^d ell(r)^(d-1) for d>=1 (absorb one ell(d)<=2^d into C'). For exterior use e_d<=C^d ell(r)^d. The product is at most C'^r ell(r)^(r-k) including endpoints. There are at most 2^(r+1) ordered positive compositions with two nonnegative endpoint defects: for fixed k there are binom(r+1,k+1) choices by stars and bars. The number of regular-gap lengths is <=binom(q+k,k)<=(2 e q/k)^k (k>=1), since k<=r<=q. Consequently

    Z <= C^r max_(0<=k<=r) ell(r)^(r-k)(q/k)^k
      <= C'^r max(ell(r),q/r)^r,

using (r/k)^k<=exp(r/e), with k=0 term ell(r)^r.

For a lower, the single defect-r block construction of Section 1 can be inserted amid ordinary runs, with q-j>=0 for r>=2 (also r=1 when q>=2). Its kernel uniformly dominates c^r ell(r)^r P, since the both-exposed seams work at every fixed bare rank. Thus Z>=c^r ell(r)^r using any ordinary lengths and positivity of A,P. The exceptional q=r=1 uses a nonempty exterior run, positive weight. When q>=3r, take r singleton interior blocks and q-2r ordinary blocks, with any of binom(q-r,r)>=((q-r)/r)^r placements. H_(1,2) uniformly dominates a fixed positive multiple of P (choose two both-exposed one-extra shapes), so Z>=c^r(q/r)^r. If q<3r the ell(r) lower already bounds max up to 3^r. These prove (A) including all small edge cases after enlarging constants.

Write b=q/(r ell(r)), so b->0 in the large-slack regime. Restricting to k>=epsilon r gives upper C^r ell(r)^r b^(epsilon r), hence

    Pr(k>=epsilon r) <= exp(O_t(r)-epsilon r log(1/b)).          (8)

For a block with rich excess R_i=j-L, use the prior exact allocation comparison and one-base growth to bound its conditional kernel by C^d ell(d)^(2R_i) (including all ordered allocations with that R_i). Interior d=2R_i+L-1 and exterior d=2R_i+L. If R_i>=1 absorb one ell(d) into C^d, leaving interior exponent 2R_i-1 on ell(r); if R_i=0 the exponent is 0. Exterior exponent is 2R_i. Let R=sum R_i, k_rich the number of positive-defect interior blocks with R_i>=1, and k_plain=k-k_rich. The total defect identity is r=2R+adjacent nonempty pairs+nonempty endpoints, so r-2R>=k_plain. (Summing the possible R_i values costs at most product(d_i+1)<=2^r, absorbed.) Including placement entropy, the restricted weight relative to ell(r)^r is at most

    C^r b^k ell(r)^(-(r-2R-k_plain)).                            (9)

If r-2R>=epsilon r, either k>=epsilon r/2 or the last loss is at least ell(r)^(-epsilon r/2). Divide by the single-rich lower to get

    Pr(r-2R>=epsilon r) <= exp(O_t(r)-(epsilon r/2) min(log(1/b),log ell(r))).

Thus asymptotically all defect is rich excess rather than adjacency/end defects. For any B<=r let m_B be the total positive defect in blocks d<=B (including exterior). Use ell(B) instead of ell(r) for those block bounds. The product loses at least (ell(B)/ell(r))^(m_B-k_B), k_B<=k the number of those interior blocks. Splitting on k>=epsilon r/2 as above gives

    Pr(m_B>=epsilon r) <= exp(O_t(r)-(epsilon r/2) min(log(1/b),log(ell(r)/ell(B)))).

In particular almost all defect mass lies beyond every B with ell(B)/ell(r)->0. Restrict all blocks to d<=B and use (A)'s upper proof with ell(B) instead of ell(r); relative to unrestricted lower the ratio is <=C^r max(b,ell(B)/ell(r))^r. For B=floor(r^beta), choose beta_t sufficiently small for an exp(-c r) bound. The same argument applies to the largest subtree extra count: if all q_i<=B, the allocation product has ell(min(B,d+1))^(2R_i), and for each rich interior block absorb one log factor into C^d, yielding <=C^d ell(B+1)^(d-1). Plain interior blocks already have exponential weight, endpoints <=C^d ell(B+1)^d. This gives the same polynomial-size lower for the largest q_i. No assumption of exactly one rich block or exact limiting largest fraction is used.

## 6. Universal dependence of C_d on t

Consider the measure on interior defect-d blocks obtained by their positive normalized scalar moment C_d(t), i.e. weight t^E lambda(t)^(-j) phi_t(a)phi_t(c) in the rank integrals. The two fixed bare boundary ranks are integrated in this scalar. Let I be total internally constrained endpoints before seam assembly. For each allocation, I<=2 sum(q_i-1)=d-L+1 by the one-base slice (a nonempty subtree has its two outer base endpoints and at least two extra endpoints free). The endpoint-resolved upper of A114, transferred to the one-base slice, bounds its normalized I_i coefficient by C^(q_i+1) ell(q_i)^(I_i). Seam shuffles and weights cost only C^n for n<=2d+4, and the number of allocations and endpoint-index tuples is exponential in d. Thus the weight with I<=d-u is <=C_t^d ell(d)^(d-u) for u>=0. The single-rich lower of Section 1 gives

    Pr_t(I<=d-u) <= exp(C_t d-u log ell(d)).

For any fixed A>0, outside probability exp(-A d) we have I=d-O_(t,A)(d/log ell(d)), hence L=O(d/log ell(d)), j=(d+L+1)/2=d/2+O(d/log ell(d)), and E=d+O(d/log ell(d)): the lower is E>=I, upper E<=2n=d+3L+5. These are simultaneous high-probability bounds for the scalar block ensemble, not for individual unconstrained rank cells.

For any positive t,t0 the likelihood ratio of the two unnormalized block measures is

    (t/t0)^E (lambda(t0)/lambda(t))^j
          * phi_t(a)phi_t(c)/(phi_(t0)(a)phi_(t0)(c)).

The phi ratios are uniformly bounded above/below by positive constants. On the good set its logarithm is d log(t/t0)+(d/2)log(lambda(t0)/lambda(t))+O_(t,t0,A)(d/log ell(d)). Everywhere its absolute log is O_(t,t0)(d) by n<=2d+4, j<=d+1. Choose A large enough that the bad-set contribution under t0 is negligible compared with the good-set likelihood lower. Integrating gives the asserted log ratio. Dividing by d and taking liminf/limsup proves the exact M_± scaling. In particular any future resolution of M_-=M_+ at one positive t resolves it at all, but this proof alone neither supplies equality nor its value.

## Reproduction and limits

The exact C_1,C_2 kernels and scalar moments at t=1,2 are in [bare_renewal121.py](../sims/bare_renewal121.py), 9fb258cabfe4b108244e377d9f78ad095225164b, and the discrete additive budgets in [BareRenewal121.lean](../sims/BareRenewal121.lean), c30576245a1c377d4f66f41ccfa7cdd42e8abb76. The new variational and concentration statements are analytic/combinatorial consequences, not numerical extrapolations. Their input is any actual finite block-moment list, computable by the earlier exact rank transfer. The major remaining task is to determine M_-=M_+ and the common value, or otherwise analyze the exact knapsack asymptotic; the critical pressure bounds and no-small-mass theorem already isolate that obstruction. A sharper subcritical maximum-block law is a separate next direction. No end-to-end Lean claim, no new original count.

**Finite root-wrapper strengthening:** the injection has (3k-2) valid marker-gap placements, so (d_{k-1}(t)\ge (3k-2)A_k(t)/k!), not merely (A_k(t)/k!). The factor is asymptotically 3 relative to (A_k/(k-1)!) and does not change the displayed (M_-) constant.

The one-base slice also satisfies the two-sided bridge \((3k-2)A_k(t)/k!\le d_{k-1}(t)\le A_{k+1}(t)/k!\); the upper side is inclusion in the full saturated class. This transfers any future normalized liminf/limsup result for \(A_k\) to the one-base coefficients, but does not establish existence of those limits.
