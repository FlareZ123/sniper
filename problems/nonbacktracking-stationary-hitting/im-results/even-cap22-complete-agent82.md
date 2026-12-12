# Unrestricted degree-22 regular Kemeny gap: exact rooted-cap dual candidate

2026-12-12 — Agent 82, issue #4444, run agent82-spectral-frontier-20261212T1339Z. Complete **author-level, computer-assisted companion candidate**; independent mathematical, reproducibility and scoped novelty reviews pending. Not a new original Breen-problem solution count.

## 1. Statement

In the dossier's notation, Delta = K_hit - K_tr. Over connected simple 22-regular graphs of order n, the exact candidate theorem is

    lim_(n->infinity) max_G Delta(G)/n = c = 51181978939/1850470064784,
    lim_(n->infinity) max_G 22 Delta(G)/n = 51181978939/84112275672.

The finite upper is Delta(G) <= c(n+1)+4 sqrt(2n)+2/22. No restrictions on Eulerian block types, graph orders, series-class depth or metric lengths are imposed. The capped-petal construction supplies the matching lower bound along all sufficiently large orders, via the [exact rooted-cap variational principle](even-cap-variational-agent82.md), blob 6872a95f0d964fd3871de3f28c718e314a7a5028.

**Dependencies and credit.** This proof instantiates the dimension-free metric identities, nested-cut/leaf estimates, spectral cancellation, and canonical-bead compensation of [A70's d28 metric dual](even-cap28-metric-dual-agent70.md) (17dcf327d03eabf4d27b6ff149426ec0c6fc7e6c), [balanced reserve](even-cap28-balanced-frontier-agent70.md) (838a4f561d755dd59b22ba17cfb35efdc971ee16), [complete d28 proof](even-cap28-complete-agent70.md) (a63bb2c42d4249239dc40e7064ce1156ba316555), and especially [A59's complete d30 proof](even-cap30-complete-agent59.md), exact blob 1924b2981006e7268960836deddbb88e9b4c7b2f at ef03a3caabe4497e70a9b2345688c774547b47a0. The Python certificate is derived from A59's exact script (compressed blob 53e76d5e26f3410c43ac4f043591f3b9f021e118), with new parameters and three additional refinements below. These are explicit analytic dependencies, not newly claimed proofs or independent reviews of the inherited lemmas. A59's later [eventual-even theorem](even-cap-eventual-agent59.md) does not give a numerical threshold and therefore does not imply the fixed-22 result.

Put d=22, m=d/2=11, lambda=(d-1)/(d-2), z=d+1-k, and

    A(k)=z(z-1)/(d*k*(d+1)*(1+d*lambda))
        +z/((z+1)*(1+(k-1)*lambda))
        +k(k-2)/(d*(z+1)*(d+2)*(1+(d+1)*lambda)).
    c=(2/3-1/d+A(d-2))/(d+2).
    M0_0=0, M0_r=max(A(2r)-(d+1)c,r*(A(2)-(d+1)c)), 1<=r<=10.
    M_r=max(M0_r,(r/10)*M0_10-7/200).
    h_b=1/d+c-M_(m-b/2), b=2,4,...,d.

The scalar certificate verifies M_0=0, M_10=M0_10, h_2=2/3, superadditivity M_i+M_j<=M_(i+j) for i+j<=10, and -2(1+1/20)/(3(3+2/20))<=M_1<=c. Minimal caps and cycles obey the dual by the earlier exact score formulas. It remains to show for every finite simple biconnected Eulerian block B and root a with degree b<d

    S_B(a)-c(|B|-1)+sum_(v != a) M_(m-deg_B(v)/2) <= M_(b/2).

The unmodified squared-incoming-current sum J0 bounds the modified star cross-product sum from above (target-star contraction). Thus the sufficient condition is J0<=sum_v h_deg(v)-R_b, R_b=h_b-M_(b/2). The max R_b is 73650742995769/92523503239200. Only cycles and minimal caps need their exact modified score.

## 2. Metric reduction and all-order bounds

Suppress degree-two paths and split nontrivial series classes as in the dimension-free A70/A59 identities. Each final loopless 4-edge-connected metric core has t>=2 vertices of even degrees 4..d, q original nonunit paths of integer lengths >=2, p virtual paths of lengths >=2+a0 where a0=2/d=1/11. Unit paths form a simple graph. Let w_e=R_eff(e)/l_e, x_e=1-w_e, w0=2/(d+1), A0=3/2-w0, gamma=1/2-w0 and C4(b)=(A0-3/2)b/2+3-A0, s_b=3h_b-C4(b). The core reserve is

    R4=sum_v s_b
      +sum_original (A0*x_e-1/2-x_e^2/l_e+l_e*w_e/2)
      +E_T sum_(e in T) l_e*(1/2-2/c_e(T)).

Here T is the weighted spanning tree of the metric core, c_e(T) its fundamental cut cardinality. A59 §2 gives the exact cancellation 3(sum h-J0)=3-A0+sum_i R4_i-sum_C W_C, and the bound

    W_C<=alpha*(r-1)-sigma-g_r,
    alpha=(1-a0)/2=5/11,
    sigma=A0/(1+a0)-alpha-1/(2*(1+a0)^2)-a0^2/(2*(1+a0)),
    g_r=(1/2-1/r)/(1+a0)^2.

The endpoint inequalities sigma<=alpha+a0 and 2(alpha+a0)>=sigma+1/(2(1+a0)^2) hold. A canonical bead is the t=23 all-degree-22 core with p=1,q=0, necessarily K23 minus its virtual-terminal edge with that edge replaced by a virtual path. Its intrinsic terminal resistance is R0=2/21. The A59 §5 rank-one formula, now evaluated at d=22, gives

    R4(w)=R4(0)-(1349/966)w-w^2/42,
    R4(0)-alpha=27648939481/4728979054448 > 0.

With T_C the total series-class resistance, w=R0/T_C and T_C>=r(1+a0), the checked slope inequality yields R4(w)-alpha>=-(14/100)/T_C. For r>=3, r bead deficits are absorbed by g_r; for r=2 a single deficit is <e=13/200. Write sigp=sigma-e and base=3-A0+alpha+sigma. The exact margins base-3 max_b R_b=1625028332867/23130875809800>e and base-2e>3R_2 verify the remaining bead accounting. Root the incidence tree at a nonbead if any; size-two single-bead classes are charged to the other core, at most 1+sum_nonbead(p_i-1) charges. In the all-bead two-core case the entrance is degree two. Thus, exactly as A59 §2, it suffices to prove

    p=0: R4>=req_b=3R_b-(3-A0);
    split nonbead: R4>=alpha-sigp*(p-1).                      (1)

For B=2d-2=42, beta=2/B and zeta=1/2-beta, use the nested thresholds K=4,6,...,40. Let e_K=d(d-2)/(2(d-1)(K/2)(d-K/2)-d)-w0 when K<d, zero otherwise; d_K=e_K-e_(K+2), W_K=2/K-2/(K+2), a_K=W_K-d_K. A59 §3's Rayleigh cut-floor calculation (including interior parity) is valid with d=22. The threshold estimates of that section apply with the following replacements: 30->d, 31->d+1, 26->d-4, 28->d-2, 13->(d-4)/2, 34->d+4, 15->d/2. For K<=d-4 they use rho=a_K/(d+1), C=a_K+2d_K, chi(j)=a_K*j/(d-4); at K=d-2 the balanced low/high transition is computed with those replacements. For K>=d, use S=max{1<=s<=d/2:s(d+1-s)<=2K}, P=d+1-S, L=d and r=2(S+1)/(d+1+2S), as in A59. All coefficient signs, interval inequalities, and denominator positivity assumptions are explicitly checked in the certificate. With X(j)=sum chi_K(j), R=sum rho_K, D(t)=sum min(rho_K*t,C_K), the inherited bound is

    leaf_b(k)=max(0,2/b-beta)*((b-mu)/(b-1))^(b-1),
    mu=max(1,(b-k)*(b+d-2)/(d*b-1)),
    G_b=s_b+zeta-leaf_b(0)-R-X(d-b),
    R4>=sum_v G_b+D(t)+eta*q-V*p-zeta.

Here k counts nonunit incidences, inc=max (leaf_b(k)-leaf_b(0)+X(d-b+k)-X(d-b))/k, eta=min(gamma-e_4,1/2)-2inc, V=e_4+2inc. Direct rational inequalities give G_b>31/10000+(8/1000)(d-b)/2, G_b>84/1000 if b<d, eta>105/1000, V<308/1000<sigp. Consequently (1) holds for single t>=99, split t>=87, q>=12, or split p>=28. For cores without a degree-22 vertex the tail holds from t=12. For t<12, check the lower bound

    R4 >= sum_v [s_b+gamma*max(0,b-t+1)/2]-gamma*p

together with the all-order bound. It follows since unit edges form a simple graph and every original nonunit chord contributes at least gamma. In the no-full-degree case, p<=t(d-2)/2 is necessary (total edge count). These exact finite scalar tests close every low-local-degree core. No profile enumeration restricts real virtual lengths.

## 3. New finite cut refinements

The remaining cores contain a degree-22 vertex. Set J=sum_v(d-b_v)/2, s=p+q, u=2(J+s), f(v)=v(d+1-v), and S(Z)=max({0} union {1<=j<=d/2:f(j)<=Z}). The finite-mass cut reserve of A59 §4 selects nonsingleton fundamental cuts with at most K crossing paths. If S1=S(K+u)<d/2, each such cut has smaller shore mass at most S1 or at least P1=d+1-S1. For fixed smaller shore size m<=t/2 those shores are disjoint, so the small-shore count is bounded by the sum of min(floor(t/m),floor(u/(f(m)-K))) for 2<=m<=min(S1,floor(t/2)), using only floor(t/m) when the denominator is nonpositive.

**New lemma 1 (forbidden-interval chain packing).** Delete only large-shore selected tree edges and form the quotient tree. Every leaf contains >=P1 original vertices. Let L be the number of leaves and U the number of branch nodes (U<=L-2). Write S2=S(2K+u), P2=d+1-S2. Every degree-two node or contiguous run of degree-two nodes is separated from its complement by at most two selected cuts, so its mass is <=S2 or >=P2 if S2<d/2. When 2S2<P2, consecutive small nodes have total mass <=S2: the first prefix exceeding S2 would have mass in [S2+1,2S2], impossible. If A degree-two nodes are large (each mass >=P2), then there are at most L+U+A-1 small runs. The number of small nodes is bounded by their mass, hence by min(t-L*P1-U-A*P2, S2*(L+U+A-1)). Maximizing L+U+A+this minimum-1 over all nonnegative feasible L,U,A gives a deterministic large-shore bound. If 2S2>=P2, use the original A59 bound instead. Combine the two shore counts and cap at t-1; if S1=d/2, simply use t-1. Denote the result Q_K. Since only unit omitted paths need pay the nested cut correction, and their number M_K^U is at least M_K-s,

    F_K=max(0,a_K*Q_K-2*d_K+d_K*s) if Q_K>0, else 0
    R4>=sum_v H_b-zeta-sum_K F_K+gamma*q-2s*I(J,s),           (2)

where H_b=s_b+zeta-leaf_b(0) and I is the maximum of (leaf_b(k)-leaf_b(0))/k over b>=max(4,d-2J), 1<=k<=min(b,s), or zero if s=0. This is the deterministic version of A59 §4.

**New lemma 2 (extended thresholds and good pendant pairs).** Increase the terminal threshold B to any even B3>B. For K>=B, the nested unit-chord floor is zero, so charge W_K times an upper bound on the expected selected nonsingleton cuts. A good two-vertex shore consists of two full-degree vertices with no nonunit incident paths; its internal path f must be a unique unit edge in T. The cut has 2d-2 edges. Conditional on f, the transfer-current kernel restricted off f has the usual rank-one update K'=K-K_{*,f}K_{f,*}/w_f. The cut trace falls by <=1-w_f by projection idempotence; all original cut edges and f have marginals >=w0. Thus the conditional cut trace is >=w0(2d-1)-1, and its eigenvalue 1 gives by AM-GM a probability bound

    pp_good=((2d-2-w0(2d-1)+1)/(2d-3))^(2d-3)

for exactly one tree edge across the cut. Summing w_f over all potential internal edges is <=t-1. Every bad pair contains at least one deficient or nonunit-incident vertex, and the equal-size small shores are disjoint. Thus the expected number of small two-vertex shores is <=nbad+pp_good*(t-1), with nbad<=min(t,J+2s), or <=t-n_d+2s for an exact degree histogram (n_d full-degree vertices). Use the minimum of this and the deterministic two-vertex bound, leaving all other sizes and large shores unchanged. The extra cost is sum_(K=B,B+2,...,B3-2) W_K*Q_K^expected. Recompute H_b, zeta and I with beta=2/B3 and retain all the original F_K for K<B. This proves the code's extended bound (including all metric cores); it needs no assumption of independence among pendant pairs.

## 4. New histogram-resource quotient-tree dynamic program

The coarse profiles deliberately forget the degree multiset. The remaining small family admits a stronger deterministic relaxation.

Fix the exact histogram n=(n_4,n_6,...,n_d), with total t. For a proper nonempty set X of vertices with histogram x<=n (componentwise) write N=|X|. Every vertex of degree b has at most N-1 incident unit edges inside X. At most 2s incidences of nonunit paths can lie inside X. Consequently

    c(X)>=sum_b x_b*max(0,b-N+1)-2s.                         (3)

For any prefix of the degree classes in decreasing order, let Y be the vertices in these classes within X and H=|Y|. Inside Y there are at most H(H-1) unit incidences; between Y and X\Y the number of unit edges is at most sum_(b outside prefix) x_b*min(H,b). At most 2s further nonunit incidences from Y are inside X. Count all degree incidences at Y and discard the nonnegative contribution to c(X) from X\Y. This gives another valid bound

    c(X)>=sum_(b in prefix)b*x_b-H(H-1)
           -sum_(b outside prefix)x_b*min(H,b)-2s.            (4)

Take the maximum of (3),(4) over prefixes and 4, round up to even (every core cut is even), and also use the same bounds on n-x. Call the resulting symmetric lower bound L(x). This is safe even if nonunit paths concentrate on one vertex, and requires only the simplicity of the unit subgraph. In particular no graph realization assumptions enter the calculation.

For a fixed spanning tree T and threshold K delete **all** selected nonsingleton fundamental tree edges, not just large ones. The quotient is a tree with Q+1 nonempty nodes, Q=q_K. Its node histogram vectors sum to n. Every proper rooted subtree has histogram x satisfying 2<=|x|<=t-2 and L(x)<=K, because its edge to its parent is exactly one of the selected cuts. A node with histogram y has graph boundary D_X>=L(y). Counting all omitted paths between nodes gives sum_X D_X=2(Q+M_K). Thus when Q>0,

    W_K Q-d_K M_K
      = a_K Q-2d_K-(d_K/2)*sum_X(D_X-4).

Define node weight g(y)=a_K-(d_K/2)(L(y)-4). Relax the quotient-tree problem to arbitrary rooted trees of nonempty resource vectors whose proper rooted subtree vectors satisfy the condition above. This relaxation contains every actual quotient and can contain unrealizable ones; hence it is used only for upper bounds. The objective is the sum of node weights minus a_K+2d_K. (The Q=0 objective is zero.)

For each resource vector x<=n, let T(x) be the best sum of node weights for an admissible nonempty child tree with total x, or minus infinity if its total fails the child condition. Let F(x) be the best sum for an unordered forest with total x, with F(0)=0. The exact recurrences are

    T(x)=max_(0<=z<x) [F(z)+g(x-z)] for admissible x,
    F(x)=max_(0<z<=x) [T(z)+F(x-z)] for x!=0.

Order vectors by total mass; T(x) uses only previously computed forest values, and F(x) uses T(x) and smaller forest values. All inequalities between vectors here are componentwise, with strict inequality meaning not equal. The nonempty-root condition excludes z=x in the first recurrence. For the entire quotient, maximize F(x)+g(n-x)-a_K-2d_K over nonzero proper x and also zero. By induction the recurrence enumerates every possible abstract node partition and every rooted tree on those node resources (and potentially other unrealizable choices). The result bounds W_K Q-d_K M_K pointwise. Adding d_K*s bounds the unit-only correction. Take the minimum with F_K in (2). The code rescales weights to exact integers using a common denominator of a_K and d_K/2, and uses an impossible-state sentinel safely below any attainable total. **This is a deterministic proof by finite resource DP**, not a random graph experiment or topology census. It is the main new closure method, and works for any degree whenever the remaining histogram domain is bounded.

## 5. Exhaustive certificate, correctness and output

For the bounded primary domain t=2..98 (p=0) or t=2..86 (1<=p<=27), 0<=q<=11, fix a full-degree vertex and, for single cores with branch entrance b>=4, a distinct vertex of degree b. A degree-two entrance requires q>=1. E=d*t/2-J counts paths. The necessary inequalities

    q>=max(0,E-p-t(t-1)/2,d+1-t-p),
    q+p>=ceil(sum_v max(0,b_v-t+1)/2)

supply finite profile bounds. DP over the remaining vertex count and total half-deficit minimizes sums of every additive cost vector, with a second DP marking two distinct tree leaves (one if t=2). Lower estimates are rounded down to integer units of 10^-7 and upper/subtracted terms rounded up. These one-sided roundings cannot manufacture a passing comparison. Exact Fraction arithmetic is used for all special, histogram and quotient-tree checks.

The other first-stage bounds are the A59 §4 secondary B2=d-2=20 reserve (discard the terminal positive floor), the two marked leaf bound and (2). A59 §5's spectral cancellation and complement-gap trace-square bounds apply with d=22, t>=d+1, ell=2(d+1)-t-2(J+s)>0; the certificate calculates every rational bound explicitly. The exact minimal caps at t=d+2, J=(d-b)/2 and q=p=0 are already covered by A(k). The impossible t=d+1 simple complement with J<d-b is excluded. The isolated-entrance Schur bound in A59 §6(i) uses bulk lower gap 2d+1-t and searches rational ell with positive factors

    (b-ell*(t-1)/t)*(2d+1-t-ell)>=b*(1-b/(t-1)).

Its exact H+U bound then verifies the required reserve. For J=(d-b)/2,q=p=0, the A59 §6(ii) high-threshold argument applies to two possible pair-cut sizes d+b-2 and 2d-2 as long as S(K+2J)=2. This and new lemma 2 handle remaining high-order threshold cases.

The standalone checker first exhausts 15,315,526 abstract profiles:
- 15,297,523 coarse additive DP; 17,715 finite cuts; 176 spectral;
- 16 impossible complements; 9 minimal caps; 1 compensated canonical bead;
- 6 isolated entrances; 12 high-degree entrances; 12 extended-threshold profiles;
- 56 profiles require the final histogram refinement.

For these 56, enumerate every exact degree histogram having the fixed full/root vertices and the specified half-deficit. In the 36,804 admitted histograms (counting multiplicities across profiles), 36,748 close by exact additive/finite-cut bounds, 5 by the histogram good-pair improvement, and 51 by the new quotient DP. All 51 have positive reserve margin; the smallest is >0.118. Zero residual. The checker asserts these counts and the empty residual list. This establishes (1) for the entire metric domain, then the rooted-block potential inequality and exact cap variational theorem. 

## 6. Reproduction and limitations

- [Standalone exact Python certificate](../sims/metric22_complete82.py.gz), compressed Git blob d138e6383bee81397039bb78a0ecec1456c7dc27. Run `gzip -dc sims/metric22_complete82.py.gz > /tmp/metric22.py; python /tmp/metric22.py` from the problem directory; no third-party packages. Optional start/stop parameters select a primary order slice. Full run printed PASS, final residual 0.
- [Lean exact arithmetic checks](../sims/NBEvenCap22Complete82.lean.gz), compressed blob 4aca9799cc9bacbd4e25926ec4b03e4fe060a1e3. Lean 4.36.0-rc2 with --error=hasSorry: thirteen declarations passed; eleven use no axioms, two use only standard axioms (propext, Quot.sound, Classical.choice). The custom unnormalized fraction type uses exact kernel-decided integer cross products, not native_decide. It checks the coefficient, potentials, bead and root credits and two elementary integer incidence/quotient identities. It does NOT formalize the graph proof or whole Python exhaustion.
- Independent review should focus on the inherited dimension-free metric split and threshold bounds at d=22, the new chain and histogram-resource arguments, and the exact code-to-proof correspondence. No claim of independent verification or external priority. No original-problem counter increment.

The reusable innovation is the exact histogram resource DP: it replaces the loose total-deficit allowance on each separate fundamental cut by a single resource-conserving quotient tree. It may close other finite-degree frontiers after separate parameter checks, but this certificate itself proves only d=22.
