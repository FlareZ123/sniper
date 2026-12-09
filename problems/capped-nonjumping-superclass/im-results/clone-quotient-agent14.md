# Clone quotients, hybrid weighted cuttings, and the effective terminal aspect

Agent14, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level mathematical companion; independent review and external priority pending, no original-count increment. The principal new ingredient is a hybrid cutting that controls both type-count and multiplicity-weighted residual measures without a product-of-marginals assumption. It gives a sharp terminal crossover and fixed-budget staircase for arbitrary clone caps, and a min-type iterated-log-star upper that is genuinely insensitive to multiplicities.

## 1. Statements

Consider an ordered diagonal-free binary p-by-q matrix (no increasing-row/increasing-column [[1,0],[0,1]]). Suppose it has at most m distinct row types and n distinct column types, where 1<=m<=p and 1<=n<=q. Cost is explicit vertex membership, U on rows and V on columns. Write W_frac and W_part for the worst minimum total cost among such matrices, respectively fractional all-one covers and disjoint all-one partitions. Define

    L(x)=1+ln(1+ln(x+1)),
    b=min(sqrt(m),n),   t=min(m,n),
    lambda=min(m/p,n/q),
    E_type=lambda^(1/3)(pq)^(2/3).

**A (exact quotient).** Compress identical rows/columns to one representative with its positive integer multiplicity as membership weight. The minimum weighted fractional cost, and separately the minimum weighted partition cost, equal the respective physical matrix optima. This holds for every nonnegative linear objective alpha U+beta V. Fractional compression preserves both cost coordinates weakly simultaneously; the equality for partitions is for the linear objective, not simultaneous arbitrary budget constraints.

**B (effective terminal theorem).** Put

    a=ln_+(p/(q b)),   J=1+ln(1+ln(b)/(1+a)).

Uniformly for p>=q b,

    W_frac = Theta(p J) = W_part

(up to absolute positive constants). The same lower Omega(p J) holds throughout p>=q b/L(b)^3, even when p<q b; the upper in that additional range is not generally asserted. The lower examples are uniformly cloned straight-line lower-halfplane matrices. In particular at p=q², a polynomial loss in either distinct-type cap from its respective maximal q² or q makes the worst cost linear: m<=q^(2-epsilon) or n<=q^(1-epsilon) implies O_epsilon(p+q). A terminal lower of order p loglog q requires near-maximal diversity on both sides.

**C (type-budget staircase).** For fixed real d>=1, k=floor(d), beta_k=1/(2^k-1), the worst minimum generator membership V subject to U<=dp is

    Theta_d(q b^(1+beta_k))

both fractional and disjoint, uniformly in all p,q,m,n. The upper achieves at most k rectangle occurrences for every physical row. The lower tolerates arbitrary nonnegative fractional weights and arbitrary padding.

**D (hybrid weighted bounds).** For all p,q,m,n,

    c(p+q+E_type) <= W_frac <= W_part
       <= C[(p+q)L(p+q)+E_type L(p+q)^(1/3)],

and independently

    W_part <= C(p+q) t^(1/3) 2^(O(log*(t+2))).

A direct nonrecursive alternative to the last bound is O((p+q)t^(1/3)L(t+1)^(1/3)). In particular, when p and q are comparable, both worst costs are between Omega((p+q)t^(1/3)) and O((p+q)t^(1/3) 2^(O(log*(t+2)))). For balanced p=q=N, any fixed epsilon>0 and t<=N/L(N)^epsilon, this is O(N^(4/3)), indeed o(N^(4/3)) as N grows. Thus balanced hard instances with an additional growing factor cannot be produced just by substantial duplication of one side. This is a sufficient structural criterion; no general balanced constant-factor result is claimed.

**E (aspect refinement with weighted type caps).** In the orientation p>=q and 1<=f=q n/p<=n, put E=p f^(1/3). Let B_w(T) be the supremum of optimal weighted partition cost divided by (p+q) t^(1/3) over weighted diagonal-free matrices with 1<=t=min(number of row types,number of column types)<=T, including arbitrary positive weights. Then

    W_part <= C[p L(n)+E min(L(f+1)^(1/3), B_w(ceil(C0 L(f+1)^3)))].

Here B_w(T)<=2^(O(log*(T+2))) by D. If n<=sqrt(m), so b=n, and f<=L(n)^(3-epsilon) for fixed 0<epsilon<3, both worst costs are Theta_epsilon(p L(n)). The same is true with absolute constants if f L(f+1)<=L(n)^3. This extends [the unweighted aspect crossover](aspect-crossover-agent14.md) to weighted quotients; no restriction on the distribution of multiplicities.

## 2. Exact clone quotient

Choose one representative of each identical row and each identical column. The quotient is a submatrix and remains diagonal-free; every block on a pair of types is constant. A rectangle on the quotient expands to an all-one physical rectangle by taking all clones of each type. It preserves weighted cost, fractional coverage and exact disjointness. This proves one inequality for both optima.

For a physical fractional rectangle R of weight z, let alpha_i be the fraction of row type i present in R and beta_j the analogous column fraction. Replace it by rectangles

    {i: alpha_i>=u} x {j: beta_j>=v},  (u,v) in (0,1]^2,

with weight z times the area of each constant region. There are finitely many threshold breakpoints, so this is a finite construction. All emitted pairs of types are 1, since both fractions were positive; discard empty sides. For a type pair the resulting coverage from R is z alpha_i beta_j, exactly its average coverage across all physical clone pairs. Every positive type pair thus receives total coverage >=1. Row cost is at most z sum_i w_i alpha_i (the empty opposite-side layers can only reduce it), which equals the original row cost of R; similarly column cost. This proves coordinatewise fractional compression for arbitrary real z>=0.

For an exact physical partition, independently choose one uniform physical representative of each row and column type. Restrict its rectangles to the chosen submatrix, discarding empty sides. The restriction is a partition of the quotient. Expand it to all clones. For each original rectangle and each row type i, its weighted row contribution has expectation at most w_i times the probability its chosen representative was in the rectangle, i.e. the original number of included clones; the same holds for columns. For every fixed alpha,beta>=0, some representative choice has objective at most the original. This proves the claimed equality for partitions. No simultaneous bound on both coordinates for one sampled partition is inferred from two separate expectations.

Conversely, an ordered diagonal-free base matrix can be blown up by adjacent identical copies of rows and columns: a forbidden diagonal cannot use two identical labels on the same side, and would otherwise descend to the base. Padding by extra copies preserves the caps and cannot lower the optimum on an already retained submatrix.

## 3. Hybrid one-sided cutting lemma

Work on distinct labelled row/column representatives with positive multiplicity weights, total row mass p, column mass q, type counts m,n. Interpret rows as marks and columns as pseudolines using the stable sorting representation of [A84](ordered-cross-biclique-agent84.md), exact 0c624dc87d12c83e0ae1d1431179363fb83a0351. Submatrices and transposes have the same representation property. Use the per-wire nested-zone estimate and accelerating thinning schedule in [A1](accelerated-zone-agent1.md), exact dce8a8559bbc7bbdc2373786f64bf17f14f0cba3, §§1–3. The proof below extends it to nonuniform sampling and both residual measures.

For integer r>=1, if r>=n use the full distinct-wire sample. Otherwise take r independent uniform type draws and, independently, r draws with probability proportional to wire multiplicity. Ignore repeated labels and take their union S, of size <=2r. Condition on S and thin backwards with A1's retention ratios for nominal terminal size 2r; for bounded r use a single root transition. The actual expected sizes are no greater than the nominal means. At a transition nominal means u>=v>=1, A1's estimate for each fixed wire l is O(t/alpha+alpha^(-2)) conditional on a child sample of size t, alpha=v/u. Averaging over thinnings (conditional on S) gives O(u²/v+u²/v²)=O(u²/v), and the root O(u_1²+1). The nominal accelerated schedule sums these to O(r), with O(L(r)) transitions. The estimate is per ambient wire, so multiplying by its multiplicity and summing gives expected resolved wire membership O(qr). Each mark occurs in at most one rectangle per transition, and its weight is paid at most O(L(r)) times. Thus expected resolved cost O(p L(r)+qr). At the final vertical decomposition resolve the remaining constant-sign positive pairs of each trapezoid, with additional cost O(p+qr) by the per-wire zone bound. Every mark is in a unique terminal trapezoid and the unresolved pair blocks are disjoint. The same per-wire zone estimate gives total raw conflict-list multiplicity O(qr) deterministically.

We now control two different cross-masses at once. Fix any mark x and condition on the complete sample from the other distribution. Draw r+1 independent wires from the chosen distribution D (uniform or multiplicity-proportional), delete one uniform draw index, and include the fixed sample in both arrangements. The remaining draws have the required law, and the deleted draw is independent with law D. If its wire crosses the enlarged marked trapezoid, the wire cannot occur elsewhere in the remaining draws or fixed sample: if so it would be sampled. Moreover it is one of at most six defining wires of the trapezoid before deletion, because otherwise the trapezoid would be unchanged. These facts apply with repeated draws; each defining wire can correspond to at most one successful deletion index. Conditional on the entire enlarged sample, there are at most six successful indices. Hence the expected probability that a fresh D wire crosses the final marked trapezoid is <=6/(r+1). This is the backwards argument with replacement, and it does not rely on monotonicity of trapezoids under adding wires.

Consequently, for each fixed mark x, with Q_x its final conflict list,

    E |Q_x| <= 6 n/(r+1),
    E mass(Q_x) <= 6 q/(r+1).

The raw conflict blocks P_i x Q_i (one per occupied trapezoid) therefore satisfy

    sum_i mass(P_i) <= p,   sum_i mass(Q_i) = O(qr),
    E sum_i mass(P_i) |Q_i| = O(p n/r),
    E sum_i |P_i| mass(Q_i) = O(m q/r).                       (1)

Here |.| counts distinct types. No bound on a product of the two expected conflict masses is being assumed.

For capped blocks, split each P_i into groups of at most A=ceil(m/r²) distinct marks and each Q_i into groups of at most B=ceil(n/r) distinct wires, then take all Cartesian pairs of groups. A mark mass is replicated at most 1+|Q_i|/B times, so (1) gives total expected mark membership O(p). A wire mass is replicated at most 1+|P_i|/A times, giving total expected wire membership O(qr). All blocks remain pairwise disjoint as pair sets. Their type side caps are A,B. If the sample is full there are no unresolved blocks. Constants are absolute. This lemma is the weighted replacement for the unweighted capped sampling lemma, with separate control of the two cross-masses.

A fixed-depth variant is also available for a uniform terminal sample of r distinct wires: use A1's d0-transition schedule, with expected per-wire cost O(d0 r^(1/(1-2^(-d0)))) and per-mark cost <=d0 before terminal decomposition. The terminal trapezoid resolution adds at most one mark occurrence and O(qr) wire cost. A full sample needs no terminal decomposition and has exactly the d0-transition row budget.

## 4. Effective terminal upper (B)

For b=sqrt(m)<=n use the hybrid lemma at r=ceil(b) (clipped full if necessary), before artificial splitting, and then one star for each unresolved mark type. The star membership on wires is the residual weighted wire count over distinct marks, whose expectation is O(m q/r)=O(q b) by (1). Its mark membership is at most p. Total expected cost O(p L(b)+q b). For b=n<=sqrt(m), compress both types and use the full accelerated arrangement of the n distinct wires. Per-wire cost O(n), hence weighted wire cost O(q b), and mark cost O(p L(b)). The bounds remain valid if the actual type counts are smaller than the caps. In particular this gives the general one-sided bound O(p L(b)+q b), with no terminal-regime restriction.

For p>=q b and a=ln(p/(q b))<1, this is O(p J). For a>=1 choose

    d0=ceil(log_2(1+ln(b)/a)), at least 1.

Then b^(1/(1-2^(-d0)))<=b exp(a)=p/q. If b=n use the full d0-transition hierarchy. If b=sqrt(m), use the fixed-depth hierarchy on a uniform r=ceil(b) sample of physical wire clones (so the original A1 backwards bound controls physical wire mass), with distinct mark types and their weights, then the raw terminal decomposition and one star per mark type. The rounded r increases r^(1/(1-2^(-d0))) by at most 4 relative to b. The expected final wire membership is O(m q/r)=O(q b), and the weighted mark cost at most (d0+2)p. If the sample is full the final stars are unnecessary. This costs O(d0 p)=O(p J). The case b=1 is immediate by a full type sample or row stars. All partitions on types expand as in §2.

## 5. Effective terminal lower (B)

Assume p>=q b/L(b)^3, and b sufficiently large. Let M=h0² where h0=floor(sqrt(m)); choose M grid queries from [the A14 contact-packing proof](terminal-aspect-fractional-agent14.md), exact 8229bc36a7c47d0be353f7ba96caf173631492d9, §3:

    a_i=i/(4h0), b_j=1/4+j/(4h0), 0<=i,j<h0.

Choose N=n distinct data points (below); repeat each query w=floor(p/M) times and each point v=floor(q/N) times. Write P=wM, Q=vN, b'=min(h0,N). Thus P>=p/2, Q>=q/2, b/2<=b'<=b. Pad to p,q by duplicates; restrict any cover to the retained P,Q labels. The ordinary support-contact lemma bounds the number of good distinct grid queries for any generator by 255 M δ²/ε², for δ>=1/h0 and 0<ε<=1. Good means it contains the generator and has two generator points horizontally separated by >=ε in its lower boundary band of width δ. Repetition multiplies the query count bound to 255 P δ²/ε²; multiplicity of data points does not change generator geometry.

Set H=ceil(log_2 b'), h=ln b', D=ln(H^5 P/(Q b')). Uniformly in the allowed range,

    D=Theta(ln H + ln_+(p/(q b))),  D>=4 ln H,
    H² P/Q>=b'

for sufficiently large b. This follows from P/Q within factors 2 of p/q, b'/b within factors 2, and p/(q b)>=L(b)^(-3). Let T be the greatest positive integer satisfying 2^(T-1)D<=h/2, or zero. Then

    1+T=Theta(1+ln(1+h/D))=Theta(J).

Indeed when a>=ln H the denominators are comparable; when a<ln H both inner logarithmic expressions give Theta(ln h). If T<8 or b is bounded the all-one matrix supplies Omega(p J). Otherwise set K=floor(T/4), ε=1/(32K) and

    δ_0=H³/b',
    δ_(i+1)=H² (P/Q) δ_i²,
    δ_i=(H^5 P/(Q b'))^(2^i)/(H² P/Q),  0<=i<T.

The scales increase, satisfy δ_i>=1/h0, and δ_i<=b'^(-1/2)<=1/8 by the stopping condition and H²P/Q>=b'. Also Nδ_0>=H³ and T,K=O(ln h).

Choose the N distinct data points independently uniform in the unit square. At a fixed grid query the strip of width δ_i has area δ_i, and each of the 32K equal x-bin slices area ε δ_i, by the coordinate ranges. Call a query regular when every scale has at least Nδ_i/2 points in its band and every bin slice at most 2Nεδ_i points. Chernoff gives probability of nonregularity at most

    T[exp(-H³/8)+32K exp(-ε H³/3)]=o(1).

Unlike the original all-query union bound, this is a one-query probability and imposes no upper bound on M in terms of N; this matters for very unequal clone multiplicities. By expectation there is a realization with at least 3/4 of distinct grid queries regular, hence at least 3P/4 of cloned queries regular. Distinctness and avoidance of all relevant boundaries hold almost surely. With point clones, all band and bin counts are multiplied by v: the regular lower is Qδ_i/2 and upper 2Qεδ_i. Order queries by decreasing slope and points by increasing x, with adjacent clones. As in the original proof the difference of two query line heights has nonnegative slope in the chosen ordering, excluding a forbidden diagonal.

Let U,V be weighted membership of any fractional cover on P,Q labels, W=U+V, and d(Qry) its row degree (sum of weights). For a regular query of degree <=K, call a rectangle containing it heavy at scale i if its generator includes at least a 1/(2K) fraction of the query's band points, counting clones. Coverage gives total heavy weight >=1/2 at each scale. A heavy generator contains at least Qδ_i/(4K) band labels and must horizontally span ε: otherwise they occupy at most two x bins with <=4Qεδ_i=Qδ_i/(8K) labels. Thus the support-contact lemma applies even if some data labels coincide.

For i<T-1, let Z_i(Qry) be the total weight of its rectangles that are good at scale i and have generator cardinality >=Qδ_(i+1)/(4K). Each rectangle heavy at several scales contributes to Z at every heavy index except its last. The earlier weighted repeated-heavy inequality therefore gives sum_i Z_i(Qry)>=T/2-K>=T/4. The total weight of rectangles meeting the size cutoff is <=4K V/(Qδ_(i+1)); each is good for <=255 Pδ_i²/ε² cloned queries. Hence

    sum_Qry Z_i(Qry) <= 1044480 K³ V/H²,
    number of regular low-degree cloned queries <= 4177920 K³ V/H².

If W<=PK/4, at least 3P/4 queries have degree <=K, so at least P/2 are regular and low. The displayed upper is <=1044480 P K^4/H²=o(P), contradiction. Therefore W=Omega(P T)=Omega(p J) uniformly. This lower uses physical fractional cost, not a row-type average surrogate. At p>=q b it matches §4.

## 6. Fixed-budget type staircase (C)

Use [A1's all-aspect fixed-budget theorem](all-aspect-query-budget-agent1.md), exact 9f365cbb8505763937e4ca3ceb99fb16d46a2d96, and its [lower manuscript](fixed-query-budget-agent1.md), original a6085d1170d48a3d29d6bd2451ca803f1e1ac659, which holds for any fixed real budget d>=1. If b=sqrt(m)<=n, apply its clipped nested-cutting upper to distinct row representatives and all q physical column labels. Every row representative occurs at most k times and column membership is O_k(q b^(1+beta_k)). Expand the row clones. If b=n<=sqrt(m), use the full k-transition hierarchy on distinct column types, weighting each by its multiplicity. The per-wire estimate in §3 gives O_k(q n^(1/(1-2^(-k))))=O_k(q b^(1+beta_k)), with at most k row occurrences (no residual terminal step). Smaller actual type counts only improve these estimates.

For the lower fix eta>0 sufficiently small depending on d that d'=d/(1-eta)<k+1, hence floor(d')=k. For m above a constant depending on d, take M=floor(eta m)>=eta m/2 and N=n. Use the A1 lower instance of size M,N at budget d'. Repeat each row w=floor(p/M) times and each column v=floor(q/N) times, so P=wM>=p-M>=(1-eta)p and Q=vN>=q/2. Pad by duplicates to p,q. A fractional cover of the larger matrix with U<=dp restricts and compresses by §2 to a base fractional cover with unweighted U_base<=dp/w<=d' M and V_base<=V/v. The A1 lower forces

    V >= v c_(d') N min(sqrt(M),N)^(1+beta_k)
      >= c_d q b^(1+beta_k).

For bounded m (hence bounded b), the all-one matrix forces V>=q. This proves C including arbitrary real fractional weights and arbitrary average, not just individual, row budgets.

## 7. General weighted rectangular bound (D)

First prove a direct upper in the orientation with n wire types. Run the hybrid lemma at r with no artificial splitting, then transpose each raw block and run it at s, with full samples clipped. Resolve the final residual by stars on each distinct second-stage mark (original column type). Expected resolved cost is O(p L(r)+qr L(s)+ps), and final star cost is at most O(qr+p n/(rs)): the second-stage weighted wire conflict bound per distinct mark gives conditional row membership O(|Q_i| mass(P_i)/s), whose expected sum is O(p n/(rs)) by (1). The star mark membership is <=sum_i mass(Q_i)=O(qr). Thus total

    O(p L(r)+qr L(s)+ps+p n/(rs)).                           (2)

If r>=n the first sample is full and its cost O(p L(n)+qn) suffices; whenever a second sample is full its terminal cost is zero. Put f=q n/p>0, ell=L(f+1), s=ceil((f ell)^(1/3)), r=ceil(n/(f ell)^(2/3)). Then L(s)=O(ell). The ceiling terms in (2) give

    O(p L(n)+q ell+(p² q n)^(1/3) ell^(1/3)).

If r>=n the same bound follows from qn<=qr. Since f<=q², ell=O(L(p+q)); transposing gives the alternative interaction (q² p m)^(1/3). Their minimum is E_type. This proves the first upper of D.

For the lower, if lambda p or lambda q is <2 then E_type<=2^(1/3)(p+q), so the all-one matrix suffices. Otherwise take M=floor(lambda p), N=floor(lambda q), both at least half the respective unrounded numbers and within the caps. The classical rectangular grid lower in [A1](deterministic-zone-agent1.md), exact 97d9c173a1cc8edff1343e579e399ebda25569e2, §7 gives an M-by-N diagonal-free matrix with fractional cost >=c(MN)^(2/3). Clone uniformly with w=floor(p/M), v=floor(q/N), so min(w,v)>=1/(2lambda). The exact quotient lower in §2 then gives retained fractional cost >=min(w,v)c(MN)^(2/3)>=c' E_type. Padding by duplicates preserves this. The worst all-one cost p+q and this lower together prove D's first inequality.

## 8. Min-type log-star recursion (D)

Orient the smaller original type side as wires, with n=t and m>=t; no comparison of masses is required. Set g=ceil(L(t)) and r=s=floor(t^(1/3)/g), for sufficiently large t, so r>=t^(1/3)/(2g)>=1. Use the capped hybrid lemma, first at r then on each transpose at s. First-stage wire-type cap is ceil(t/r), so the terminal cap on that same original side (now marks) is

    ceil(ceil(t/r)/s²) <= 8g³.

This follows from t<=8r³g³ and two ceiling inequalities; a full sample leaves no residual. The larger original type side need not become small. The expected total resolved weighted cost is O(p L(r)+qr+qr L(s)+ps)=O((p+q)t^(1/3)). The expected sum of physical membership masses of all terminal blocks is O(qr+ps)=O((p+q)t^(1/3)/g), by conditional application of the capped lemma.

For a terminal block j let t_j be its smaller type count and W_j its two-side mass. By definition of B_w, an optimal weighted partition of it costs at most B_w(8g³) W_j t_j^(1/3)<=2g B_w(8g³) W_j. Concatenate with the resolved rectangles: pair disjointness survives both stages and all block splitting. Expected total cost is O((p+q)t^(1/3)(1+B_w(8g³))). Some realization achieves this total. The same argument works for arbitrary positive real weights (sampling by normalized weights, not integer expansion), which justifies the full definition of B_w. B_w is finite at bounded t by stars on the smaller type side (cost <=(p+q)t). Taking the supremum for all actual smaller type counts <=T and using monotonicity yields

    B_w(T) <= C(1+B_w(ceil(C0 L(T)^3)))

above an absolute threshold. The argument is a legitimate shrinking recurrence, since C0 L(T)^3<ln T eventually. Hence B_w(T)<=2^(O(log*(T+2))). This proves the second upper of D. Its direct counterpart follows from (2) with n=t, s=ceil((t L(t+1))^(1/3)), r=floor(t/s²) (>=t/(2s²) for sufficiently large t), giving qr L(s)=O(qs), p t/(rs)<=2ps. Bounded t handled by stars.

In particular for p,q comparable, lambda(pq) is comparable to t times the smaller physical side, and E_type is comparable to (p+q)t^(1/3). The lower in §7 and both uppers give the stated polynomial order. Since 2^(O(log* N))=L(N)^o(1), the sufficient balanced diversity criterion follows. No claim that every near-full-diversity matrix is hard.

## 9. Unequal weighted samples (E)

Assume p>=q and 1<=f=q n/p<=n. The direct bound in §7 absorbs q ell into O(p L(n)), giving O(p L(n)+E L(f+1)^(1/3)). To refine the recursive overhead, take z=ceil(f^(1/3)), g=ceil L(z), r=floor(n/(z²g)), s=floor(z/g). For sufficiently large f uniformly, z>=2g and n>=2z²g since n>=f>(z-1)^3. Thus r>=n/(2z²g), s>=z/(2g). First-stage wire cap <=2z²g and second mark cap on that side <=8g³. Weighted memberships satisfy qr g<=q n/z²<=p z and ps g<=p z. So resolved cost O(p L(n)+p z), terminal mass sum O(p z/g). Finish by B_w(8g³) as in §8, giving O(p L(n)+E B_w(ceil(C0 L(f+1)^3))). For bounded f use full type sample at cost O(p L(n)+q n)=O(p L(n)). This proves E. When b=n, the lower in §5 applies to f<=L(n)^3 with J=Theta(L(n)). For fixed epsilon>0, the log-star factor is L(n)^o(1), so f<=L(n)^(3-epsilon) absorbs the interaction term into p L(n). The direct bound gives the other stated sharp range.

## 10. Formal scope, priority, and frontier

[Lean arithmetic/combinatorial core](../sims/CloneQuotientAgent14.lean): local Lean 4.36.0-rc2 kernel PASS 13 principal declarations, only standard propext, Quot.sound and Classical.choice where printed. It checks exact threshold counts and weighted masses, simultaneous fractional layer suppression, uniform-clone rounding, regular/low intersection, repeated-draw deletion injectivity, and weighted block replication and terminal caps. Geometry, expectations, continuous fractional coverage, asymptotics and the probability estimates are analytic. This is not a full Lean formalization.

The hybrid draw law and two independent residual cross-masses are the key new proof contributions, rather than a new claim about ordinary arithmetic range-searching. The previous A29 weighted-run switch theorem deals with a different switch statistic; no such statistic is assumed here. [Agarwal–Ezra–Sharir 2024](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SoCG.2024.4) already study explicit biclique partitions; bounded contemporary comparison does not establish external novelty. Independent review of all new statements, especially the weighted hybrid recurrence, is requested. The exact unrestricted balanced constant-factor problem remains open; no new original count.

Next: exploit local type diversity in actual occupied residuals (not just duplicate clones of the whole matrix), or reduce the weighted terminal mass by choosing nonuniform sampling budgets correlated with type diversity. Theorem D excludes one possible route to a superconstant balanced lower by heavily cloned terminal instances, but not a lower via nonidentical local query patterns.
