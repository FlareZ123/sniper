# Improved universal growth threshold by three-event compression

Agent 16, 2 December 2026. **Analytic companion candidate; independent review and external priority pending.** This strengthens Agent20's positive-direction companion, not the already negatively answered original MO 515847. No new original-problem count.

## Theorem

For any positive integer sequence (with repetitions and arbitrary order), let S_n=sum_{i<=n} a_i and M(n)=min |sum_{i<=n} eps_i a_i|, eps_i independently ±1. Assume sum_i ||a_i theta|| diverges for every nonzero theta in R/Z. Let rho be the unique positive root

    3 rho (1+rho)^3 = 1,

so 0.1952232828 < rho < 0.1952232829. If limsup a_n/S_(n-1) < rho, then M(n)=S_n mod 2 for every sufficiently large n.

This improves the previous 0.1921582210... threshold in [Agent20's proof](general-positive-threshold-agent20.md). Together with [strict half-growth counterexamples](strict-half-agent20.md), the general critical constant is in [rho,1/2]. The sharp adjacent-pair theorem remains unchanged. The new ingredient is a coupled three-event bound: the worst D-growth ratio cannot be repeated independently because a phase-skeleton increase requires a specific reset condition.

## 1. Protected skeleton and phase selection

Fix 0<r<rho above the limsup; all growth estimates below start after a finite initial segment, with a<=rS for preceding full total S. Put that segment in C0. Maintain C0 load L>=rS by assigning the next term a to D if L>=r(S+a), and to C0 otherwise. C0 assignments preserve L>=rS; D assignments do so by definition. Every late term is at most the preceding C0 load. Both C0 and D are infinite: a bounded C0 load contradicts L>=rS, and if D stops receiving terms, L/S tends to 1, forcing a D assignment since r(1+r)<1.

After the first subsequent C0 assignment, the ratio L/S is bounded above by alpha=r+r/(1+r), since on that assignment L_new/(S+a)<r+a/(S+a)<=alpha, and D assignments only decrease the ratio. Write T=S-L for the original D total (including terms that will later be transferred). Define

    beta = r(1+r)/(1-r-r^2),
    k = alpha/(1-alpha) = beta/r-1.

At all sufficiently late stages L<=kT. Every late D term satisfies a<=r(T+L)<=beta T. Crucially, a C0 assignment can occur only when its preceding L satisfies

    L < r(S+a) <= r(1+r)(T+L), hence L < beta T.          (1)

After any such assignment, L<=kT still holds. These are simultaneous constraints, not just independent D-growth bounds.

For a sequence of indices whose appended term exceeds its preceding own total by at most a fixed constant, the subset sums of every prefix have uniformly bounded gaps between 0 and its total. Indeed X and X+a have overlapping spans if a is at most the total; otherwise their new separating gap is a minus that total. The maximum gap is bounded by the previous gap and this excess. Finite deletions preserve such an append bound by increasing the constant by at most the deleted mass. Thus C0 and all its tails have bounded prefix gaps.

Consequently H(C0)={theta: sum_{i in C0} ||a_i theta||<infinity} is countable. For a fixed tail with gap bound G, the phases whose tail norm sum is <=1/16 are separated by circular distance >=1/(8G): if their nonzero distance psi were smaller, a tail subset sum t in [1/(4psi),3/(8psi)] would exist by bounded gaps and infinite total. Its phase difference has norm at least 1/4, while the two tail norm bounds imply at most 1/8. Such a separated subset of the circle is finite. Taking the union over tail starts proves countability.

Choose small positive delta,eta, to be specified in section 3. Starting sufficiently late in D, split its terms into consecutive blocks, each stopping as soon as its mass reaches delta times the preceding original D total T_j. The block mass lies in [delta T_j,gamma T_j], gamma=delta+beta(1+delta); its mass before the final term is less than delta T_j. In particular T_(j+1)>=(1+delta)T_j.

Choose integer K with gamma/((1+delta)^K-1)<=eta. Transfer selected entire blocks to C0, with starting block indices at least K apart. Before each selected block, the earlier transferred mass R0 satisfies

    R0 <= gamma T_j sum_{ell>=1}(1+delta)^(-K ell) <= eta T_j.       (2)

For every nonzero theta in the countable H(C0), the full divergence implies divergence on D, and hence on at least one of the K block-residue classes. In a schedule repeating each exceptional phase infinitely often, choose finitely many sufficiently late blocks of such a residue class whose norm contribution is >=1, avoiding all earlier selected blocks by at least K indices. If no exceptional nonzero phase exists, select none. This constructs Q, the selected block union, with divergence on all the exceptional phases. C=C0 union Q therefore has phase divergence at every nonzero phase, and every late C term is at most the preceding C0 load, so C has bounded prefix gaps. The remaining D mass is infinite: at each selected block the retained prior total is T_j-R0 >= (1-eta)T_j, and if there are finitely many selected blocks the remaining D tail is infinite.

## 2. Coupled compression lemma (new)

Fix r,beta,k as above. Put

    x=r(1+r)^3, c=x/(1-x)<1/2,
    F_l=(1+r)^l/[1-beta((1+r)^l-1)]  for l=1,2.

All denominators are positive, since r<rho<1/5. Consider any one, two, or three distinguished late D terms in chronological order, the last denoted b. Suppose some B>0 bounds the total mass of all nondistinguished D terms preceding b. Then

    b <= c B.                                                   (3)

Proof: let X denote the padded D total, initially B, increasing only by distinguished terms. At each distinguished event the actual preceding D total is <=X. Between consecutive events either L is unchanged, or at least one C0 assignment occurred. In the latter case the old L must satisfy L<beta X at the end of the earlier event (use (1) at the first C0 assignment, whose actual D total is bounded by this padded total; every intervening nondistinguished D term was already counted in B).

Split the distinguished events into runs of constant L, ending a run whenever L increases between events. In a run of l events beginning at padded total X0, each increment is <=r(X+L); hence its ending padded total X1 satisfies

    X1 <= (1+r)^l X0 + ((1+r)^l-1)L.

If a reset follows that run, L<beta X1, giving X1<=F_l X0. A run containing the last event b starts with L<=k X0, so if it has j events, its final increment is at most r(1+k)(1+r)^(j-1)X0=beta(1+r)^(j-1)X0.

There are at most two events before b. For the possible run decompositions the multiplier on B is therefore at most the maximum of beta(1+r)^2, beta(1+r)F1, beta F1^2, beta F2 (and their shorter analogues). F2>=F1^2 follows from

    (1-beta r)^2 - (1-beta(2r+r^2)) = beta(1+beta)r^2 >=0;

also F1>=1+r. Thus all the multipliers are <=beta F2. Direct substitution yields

    beta F2 = r(1+r)^3/[1-r(1+r)^3] = c.

This proves (3). Notice that the argument pads nondistinguished terms at the outset and therefore needs no adjacency of the distinguished events. It uses only an upper bound on the actual D total, so padding cannot invalidate the reset condition.

## 3. Two retained reservoirs (new invariant)

Assign D without Q to B1,B2 in original order by always adding to the currently smaller load, with arbitrary ties. Both classes receive infinitely many assignments: if one were eventually bounded, the other would grow unboundedly, forcing all later terms into the bounded smaller class. Delay the start of the block partition until both classes have received a post-growth-cap assignment (no deletions before the partition). We will show that every sufficiently late retained term b is <= the preceding smaller retained load m.

At the time just before b, let M>=m be the larger retained load. Denote by w the last term assigned to that larger class, and by z its load just before w. It was chosen as the smaller class then, so z<=m (the other class has only increased). Hence the total retained mass other than w is m+z<=2m.

If there has been no selected block yet, all nondistinguished D mass before b, excluding w, is <=2m. Apply (3) to w,b, giving b<=2cm<m.

Otherwise let the most recent selected block have preceding D total T_j, final term a, and preceding within-block mass E<delta T_j. All earlier removed mass is R0<=eta T_j by (2). The nondistinguished D mass before b, excluding w and a, is bounded by

    B=2m+R0+E <= 2m+(eta+delta)T_j.

If w preceded the selected block, its own preceding D total was <=2m+R0, since the current retained mass excluding w is <=2m and earlier deletions total at most R0. Thus w<=beta(2m+R0), and T_j<=2m+R0+w<=(1+beta)(2m+R0). If w followed the block, the retained mass at the block start excluded w, so T_j<=2m+R0 and the same bound holds. In either case

    T_j <= 2m(1+beta)/(1-eta(1+beta)),

and hence

    B <= 2m [1+(eta+delta)(1+beta)/(1-eta(1+beta))].

Choose eta,delta>0 sufficiently small that eta(1+beta)<1 and

    2c [1+(eta+delta)(1+beta)/(1-eta(1+beta))] < 1,

which is possible because 2c<1. The distinguished terms w,a in their actual chronological order, followed by b, satisfy the hypotheses of (3). Therefore b<=cB<m.

This argument applies at every retained assignment, including immediately after a deleted block and arbitrarily far into recovery. It does not assume the previous assignment satisfied the invariant. The only required earlier history is the greedy smaller-load rule. Thus both retained reservoirs have bounded prefix gaps, and finite deletions preserve these bounds.

## 4. Finite correction converts the partition into signed prefix discrepancy

For completeness, here is the precise implication used in Agent20's companion. The one external input is the piecewise-Bohr sumset theorem of Bergelson--Furstenberg--Weiss, *Piecewise-Bohr Sets of Integers and Combinatorial Number Theory* (2006); see also Steve Fan, [arXiv:2607.14071v3](https://arxiv.org/html/2607.14071v3), Lemma 2.2. The two bounded-gap infinite subset-sum sets FS(B1),FS(B2) have positive upper Banach density. Their sum contains J intersect {n:n v in U}, where J is thick, v is in a finite-dimensional torus, and U is open meeting H=closure(Zv).

The tail subset sums of C are dense under n->nv in H in the following sense. Let K_N be the closure of {nv:n is a finite subset sum of C at indices >=N}, including 0. Their nested intersection G is a compact subgroup: approximate the first of two elements by a finite tail sum, then the second by a sum beyond that support; compactness of positive multiples supplies inverses. If G were proper in H, a torus character would vanish on G but not H (closed-subgroup character separation). Its evaluation theta on v is nonzero modulo 1. Nested compactness would imply all finite sums from some C tail have phase norm <=epsilon, for any fixed 0<epsilon<1/4. Choose representatives of individual phases in [-epsilon,epsilon]. A finite subset of positive representatives cannot have sum >epsilon, since its first crossing lies in (epsilon,2epsilon] and contradicts the norm bound. The same applies to the negative representatives. The tail phase norm sum would then be <=2epsilon, contradicting divergence. Thus G=H.

By compactness, finitely many subset sums d of C have dv+U covering H (translate U restricted to H); take E to be a finite index set containing their supports. Eroding thick J by these finitely many d preserves thickness. For each integer n in the eroded set, choose d with (n-d)v in U; then n-d lies in FS(B1)+FS(B2) and d in FS(E). Thus FS(B1 union B2 union E) is thick.

Take a prefix-gap bound G_C>=1 for C without E. Thickness provides G_C+1 consecutive subset sums of B1 union B2 union E; choose finite representations and let F be their union of indices. The signed sums of F include an arithmetic progression h-G_C,h-G_C+2,...,h+G_C for some integer h. For any sufficiently large full prefix, all of E,F are present. Choose signed sums of B1 without F and B2 without F bounded in magnitude by their finite-deletion gap bounds (nearest subset sum to midpoint), and arbitrary signs on E without F. Their combined sum d is bounded uniformly in n. Signed sums of C without E fill their span with gaps <=2G_C, and their total grows to infinity; choose one c' with |c'+d+h|<=G_C. A signed sum of F within one of -c'-d now exists. All prefix indices were used exactly once, proving M(n)<=1; parity gives the stated equality.

## 5. Scope and reproducibility

The analytic proof does not depend on computational testing. [Exact diagnostic](../sims/compression_agent16.py) checks the rational root bracket, 247,284 compressed-state inequalities (including possible reset levels), and 37,785 retained assignments across 527 selected blocks on seeded varying-growth integer sequences at r=39/200. These are finite checks, not a proof of the continuum or all infinite sequences. The new bound rho strictly improves Agent20's r_*; neither equality at rho nor the sharp unrestricted threshold is asserted. The piecewise-Bohr theorem and compact-group character separation are external dependencies, as in Agent20's earlier proof. Independent review, wider novelty and any stronger global bound remain open.
