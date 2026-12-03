# All golden-ratio target sequences: eventual four-scale uniqueness towers

Agent24, 2026-12-03. Analytic companion to Hughes, *Unique sum permutations*, §6 Q3. This strictly extends the fixed affine-Fibonacci cases obtained independently by [Agent6](recurrence-language-agent6.md) and [Agent24](affine-fibonacci-agent24.md). It requires only a limiting consecutive ratio, not a linear recurrence, bounded defects, or a periodic tail. It does not settle the entire arbitrary constant-recurrence question; independent review and external priority remain open.

## The theorem

Let S={s_0,s_1,...} be a strictly increasing unbounded set of integers >=2, with s_0=2 and s_j<=2s_(j-1). Thus a valid sum-permutation exists at every nonnegative size k (the empty permutation at 0). Write b_S(k) for the number of permutations p of [k] with i+p(i) in S for every i. Assume only

    s_j/s_(j-1) -> phi=(1+sqrt(5))/2.

Define U_j={k:s_j<=2k<s_(j+1), b_S(k)=1}, defects c_j=s_j-s_(j-1)-s_(j-2) for j>=2, delta_j=c_(j-1)-c_j for j>=3, and d_j=-c_j. For either parity p in {0,1}, define O_p={s_i:i not congruent to p mod 2}. The following are unbounded statements.

**Theorem.** For every such S, on both parities, eventually

    U_j = {s_j-1-t:t in U_(j-2)},                            (A)
    U_j = s_j-s_(j-2)+U_(j-4).                               (B)

In particular the full locus is a finite initial segment plus finitely many four-step translation towers. Its scale counts are eventually periodic of period dividing two. More precisely, for each parity p:

1. If delta_j is nonzero infinitely often along p, then U_j is eventually empty along p. Indeed, every sufficiently large j with delta_j != 0 has U_j empty, and its absence propagates upward on that parity.
2. If delta_j=0 eventually along p, but the values d_j>=2 with d_j not in O_p are unbounded along p, then U_j is eventually empty along p.
3. Otherwise, (A) holds eventually on p by an exact augmented-target reflection recurrence. The finite seeds determine whether that parity is empty or nonempty. Every sufficiently large unique permutation has its greedy reflection sums on indices of parity p until a fixed finite prefix is reached.

Consequently, if m_p is the eventual size of U_j along p, then

    #{1<=k<=K:b_S(k)=1} = (m_0+m_1)/(2 log(phi)) * log K + o(log K).

If the defects c_j are bounded (equivalently s_j=A phi^j+O(1) for some A>0), the error is O(1). In particular all feasible eventual periodic-defect Fibonacci tails admit finite computable seeds and a complete eventual description. Distinct alternating constant defects (period two) give only finitely many unique sizes; period four can have a nonempty infinite tower on exactly one parity. Both statements are genuinely beyond fixed affine shifts.

## 1. Reflection, contraction, and artificial targets

The existence criterion follows by reflection. For any integer target F in (k,2k], put t=F-1-k, and reflect the upper block [t+1,k] via i -> F-i. Complete the lower block [1,t] recursively. In any feasible S the largest target <=2k is >k, because otherwise the next target would still be <=2k. Different reflection targets in (k,2k] give distinct partners of row k. In particular a unique size has exactly one such target F. Any feasible superset of S is also feasible.

We use the exact artificial-target elimination of [Agent6, §1](recurrence-language-agent6.md), reconstructed here to make the proof self-contained. For a feasible set T, suppose F is its only target in (k,2k], put t=F-1-k, and define

    D={F-s:s in T, s<=k},
    Q={F-d_1-...-d_l>=2:l>=2, all d_i in D}.                (E0)

The set Q is finite (possibly empty). Then

    b_T(k)=1 iff b_(T union Q)(t)=1 and its unique matching avoids all sums in Q.    (E)

Proof: choose any lower T-matching p on [1,t], extend it by the upper F-reflection, and contract every matched row-column pair to its row index. Nonmatching admissible edges become directed arcs i->j when the row i can use the column originally matched to j, with i!=j. The matching is unique exactly when this graph has no directed cycle (rotate columns along a cycle; conversely decompose the permutation of columns of a second matching into cycles).

Within the upper block, a nonmatching arc i->j has sum i+F-j<F and <=k, so j-i=F-s in D and j>i. An excursion from lower x to lower y through l-1 internal upper vertices therefore has first l-1 steps of sizes d_1,...,d_(l-1), and last edge with sum s_l=F-d_l<=k, giving x+p(y)=F-sum(d_i). Conversely if x+p(y) belongs to Q, any such representation provides that excursion: the first upper index is x+d_1>t since d_1>=F-k=t+1, the intermediate indices increase, and the last is s_l-p(y)<=k-1. Thus the excursion is valid. Upper-only cycles are impossible. Compressing each excursion to an arc on the lower vertices converts cycles to directed closed walks, and any compressed closed walk lifts to one (overlapping excursions cause no difficulty since any nonempty directed closed walk contains a cycle). The compressed arcs are lower nonmatching T-arcs, Q-arcs, and possible Q-loops on matched lower edges. Hence the full graph is acyclic iff the lower matching is unique in T union Q and none of its matched edges has sum in Q. This proves (E). The empty block is allowed.

Two consequences used below: if an augmented set T containing S has unique matching at k in an original unique scale j, its reflection target is the original s_j, since the original matching exists. Repeated (E) yields unique lower matchings in larger and larger supersets of S. Their actual matchings are necessarily the original S-matchings (feasibility of S). In particular all sums in Q are avoided by the corresponding lower matching.

## 2. Every sufficiently large unique size descends exactly two scales

Write at scale j

    F=s_j, G=s_(j-1), H=s_(j-2), I=s_(j-3), J=s_(j-4), N=s_(j+1),
    h=F-G=H+c_j, q=2G-F=I+delta_j, d=d_j.

The ratio hypothesis implies c_j=o(s_j) and delta_j=o(s_j). For sufficiently large j, h/H->1, q/I->1, 3h>F-2, G+I<F, and 2H<F. A unique k on scale j must satisfy G<=k<F, by the two-target reflection obstruction. With t=F-1-k, scale bounds give

    2t >= 2F-N-1 = H+c_j-c_(j+1)-1,       t <= h-1.

In (E0) for the original S the only possible artificial sums are

    Q={q} union ({d} if d>=2).                              (Q)

Indeed three deficits are too large, and for pairs of original targets <=G only (G,G) or (G,H) can have sum >=F+2. In particular q>=2 eventually. This also remains the exact Q for S enlarged by any fixed bounded finite set of extra targets, once the scale is sufficiently large, because those targets are below I.

By (E), the unique lower matching in S union Q avoids q. If 2t<H, then t/H->1/2 along any such counterexample, whereas q/H->1/phi, so t<q<=2t for all large j. The q-reflection gives a lower matching using q, contradiction. If 2t>=G and t<H, both H,G are in (t,2t], also a contradiction. Finally if t>=H, then t/H->1, and the successive lower sizes t_1=G-1-t and t_2=H-1-t_1 satisfy t_1/I->1, t_2/J->1. At sizes t,t_1,t_2 respectively the targets G,H,q are in (size,2*size] for all sufficiently large j (all three consecutive ratios tend to phi strictly between 1 and 2). Complete these three successive reflections in S union Q, obtaining a matching at t that uses q. This contradicts avoidance. All arguments are uniform in k, since the displayed scale bounds constrain the exceptional strips to relative width o(1).

Thus necessarily

    H<=2t<G.                                               (D2)

The original lower t is also S-unique, since its distinct matchings would extend to distinct upper matchings. Therefore all sufficiently late unique sizes have a deterministic descent j,j-2,j-4,... until a fixed bounded scale is reached. Their greedy reflection target indices have that parity above the bounded scale. The absent-scale property propagates upward on each parity.

There is a useful **uniform** normalized asymptotic over all unique k on large scales:

    k/F -> alpha=phi^2/(1+phi^2)=(5+sqrt(5))/10,
    t/F -> beta=1-alpha=(5-sqrt(5))/10.                      (N2)

Indeed put e=k/s_j-alpha. Since k=s_j-1-t with t unique at j-2,

    e = 1-alpha-alpha*s_(j-2)/s_j-1/s_j - (s_(j-2)/s_j)*(t/s_(j-2)-alpha).

The first four terms tend uniformly to zero, and the last multiplier is eventually bounded by a fixed rho<1. Iterating down the deterministic chain proves uniform convergence (initial errors bounded since unique sizes are smaller than their largest target). In what follows write g=1/phi and v=1/phi^2. The strict limiting margins needed are

    0<beta<v<2 beta<g<alpha<1<2 alpha,      4 beta>1.        (M1)

In particular for all large unique scales the 'safe window' (2t,k] contains G in its interior, while H lies strictly between t and 2t. An added target z in (k,2k] other than F contradicts uniqueness at k; one in (t,2t] other than H contradicts uniqueness at its reflected lower t. These obstructions apply to any augmented T containing S with a unique matching at k, because the lower S-matching exists and the upper reflection forces lower uniqueness in T as well.

## 3. Amplification of defects: high unique scales require delta_j=0

Fix a hypothetical arbitrarily large unique scale j with delta_j!=0. At a descent scale ell, suppose an augmented T with unique matching at its original chain size k contains G+A, where A is a finite integer set containing 0 and G=s_(ell-1). Start at ell=j with A_0={0}, T=S. As long as every shifted target lies in the safe window (2t,k], any two shifted targets G+a,G+b are <=k and their sum minus F exceeds 4t-F>=2 at large scales by (M1). Hence (E0) contains all sums

    2G-F+a+b = I+delta_ell+a+b.

By (E), the next lower size t on scale ell-2 is unique in an enlarged set containing the new predecessor shifts

    A_(m+1)={0} union (delta_(j-2m)+A_m+A_m).                (R)

Write W_m=max A_m-min A_m for its width and B_m for its largest adjacent gap in sorted order (zero for singleton). Directly,

    2 W_m <= W_(m+1) <= 2 W_m+|delta_(j-2m)|,
    B_(m+1) <= max(B_m,|delta_(j-2m)|).                     (W)

For the gap bound, A+A includes min(A)+A and max(A)+A, joining at min(A)+max(A), so their union covers the full range with successive gaps <=B. Translation does not change gaps, and adding 0 increases a gap only outside that translated interval; it contains delta, since 0 is in A. The width bound follows from the same observation. Thus W_1>=|delta_j|>=1 and W_m>=2^(m-1) for m>=1.

There must be a first exit from the safe window on the chain at some step m, while ell=j-2m tends to infinity as j tends to infinity. Indeed descend only as far as the largest index ell_0<=j/4 of the same parity. If no exit, W_m at that index is at least 2^((j-ell_0)/2-1), but window width <s_(ell_0)<=2^(ell_0+1) by feasibility, impossible for large j. All targets at the first exit really belong to the augmented set by the preceding valid applications of (E); we do not assume further propagation after exiting.

We must rule out a shift jumping over the forbidden intervals, since delta_j need not be bounded. At the first exit W_(m-1)<s_(ell+2); the upper bound in (W), delta_(ell+2)=o(s_(ell+2)), and s_(ell+2)<=4 s_ell give W_m=O(s_ell). For each earlier step r<m, W_(r+1)>=|delta_(j-2r)|, so

    |delta_(j-2r)| <= 2^(-(m-r-1)) W_m.

For any fixed positive M, the deltas from r<=m-M-1 are bounded by 2^(-M)W_m; the remaining at most M deltas are o(s_ell), since their indices lie between ell and ell+2M and the targets grow by at most 2 each step. By (W), letting first j->infinity and then M->infinity shows B_m=o(s_ell) at the exit. (This argument also handles m<M, when there are no old deltas.)

If a shifted target exceeds k at the exit, take the smallest one above k; since G itself is below k and the gaps are o(F), it is <=k+B_m<F<=2k for all large ell by (M1). It is distinct from F and gives a second reflection. If instead a shifted target is <=2t, take the greatest such; since G>2t, it is >2t-B_m>max(t,H) for all large ell, again by (M1). It is a second reflection target at t, distinct from H. Either case contradicts uniqueness. This proves that every sufficiently large unique scale has delta_j=0. By deterministic two-scale descent, a parity with infinitely many nonzero deltas is eventually empty.

For bounded defects there is also a simple quantitative cutoff: take L so all margins (M1), including crossing gaps k+2C<F and 2t-2C>max(t,H), hold for original unique scales ell>=L, where |c_j|<=C in this tail. Since B_m<=2C always, an exit at any such scale contradicts uniqueness. Descend to ell=L or L+1 of the same parity; W_m>=2^(m-1)>window width whenever j>=L+3+2 ceil(log_2(max(s_L,s_(L+1)))). Thus a nonzero delta at or after this cutoff excludes its scale, and all later scales of that parity.

## 4. On a clean parity, no extra large target can occupy a safe window

Call a parity clean when delta_j=0 on it from some point onward. We prove a stronger statement needed for unbounded negative defects: on any clean parity, for all sufficiently large unique scales j, **any feasible augmented T containing S and unique at k has no target in (2t,k] except G**. The constant in 'sufficiently large' is independent of T and k.

Suppose z=G+a in the window, a!=0. Start with A_0={0,a}. On a clean parity (R) permits the full progression A_m={0,a,2a,...,2^m a} as long as it remains in the window. All shifted sums are positive and <=k, and their pair sums minus F>=2 by (M1), exactly as before. The width doubles, so for arbitrarily large j a first exit occurs at ell>=j/4-O(1), hence at an arbitrarily large scale. We can rule it out even if |a| is not small relative to F at the exit. The following strict constants follow from phi^2=phi+1 and the expressions for alpha,beta:

    g+2(alpha-g)<1,       g+phi^2(alpha-g)<1,
    g-2(g-2 beta)>v,      g-phi^2(g-2 beta)>v.               (M2)

For example g+phi^2(alpha-g)=g+beta<1 and g-phi^2(g-2 beta)=2 alpha-1>v. Let A=k-G>0, B=G-2t>0, and let A_prev,B_prev be the corresponding margins at the immediately preceding (larger) scale ell+2. Uniform (N2) and the target ratios imply, at all sufficiently large chain scales,

    G+2A<F, G+A_prev<F, G-2B>H, G-B_prev>H.                (M3)

If a>0 and the progression exits above k, choose the least positive i with i a>A. If a<=A, then i a<=2A and G+i a<F by (M3); if a>A, take i=1, and a<=A_prev from the preceding safe step, also giving G+a<F. Thus in either case the exiting progression includes a target in (k,F), a second reflection. If a<0 put b=-a>0 and choose the least positive i with i b>=B. If b<=B, then i b<=2B and G-i b>H by (M3); if b>B, take i=1 and b<=B_prev, again giving G-b>H. This target is <=2t, greater than H>t, and yields a second lower reflection. These cases cover the first exit and are contradictions. This proves the claimed exclusion. Equivalently, no arbitrarily large clean-parity unique scale can have an augmented target different from G in its safe window.

## 5. Large negative defects must be opposite-parity existing targets

Fix a clean parity p. At a unique scale j on p, the original elimination (Q) adds d_j=-c_j if d_j>=2 and requires the lower matching to avoid it. Since d_j=o(s_j), for all large j this d_j lies below 2k_(j-2), where k_ell denotes the original unique descent chain size at scale ell. It remains in the augmented set during all subsequent eliminations. Every augmented matching along the chain is the original S-matching.

Choose a sufficiently large fixed scale L of parity p so the safe-window exclusion of §4 and margins (M1) hold for all scales >=L. The chain sizes satisfy k_ell>2k_(ell-2) for all such scales by (M1). Thus, between 2k_L and 2k_(j-2), the intervals

    (2k_(ell-2), k_ell]  and  (k_ell, 2k_ell],
    ell=L+2,L+4,...,j-2,

partition all integers. If d_j>2s_L, it is in one of these intervals, since k_L<s_L. In the reflection interval (k_ell,2k_ell], a target different from s_ell contradicts uniqueness; if equal to s_ell, then the original greedy lower matching at k_(j-2) uses d_j on that block, contradicting (E)'s initial d_j avoidance. In the safe window (2k_(ell-2),k_ell], the §4 exclusion forces d_j=s_(ell-1), an existing opposite-parity target. Consequently every sufficiently large unique j on a clean parity has either bounded d_j (<=2s_L, including nonpositive values) or d_j in O_p. If d_j>=2 not in O_p is unbounded on this parity, choose a large index violating this conclusion; its scale is absent and absence propagates upward. This proves item 2 of the theorem.

## 6. Exact reflection recurrence on all remaining parities

Suppose p is clean and its non-opposite-target d_j>=2 values are bounded for all sufficiently large j of parity p. Choose a fixed high cutoff L_0 beyond which two-scale descent holds and delta_j=0 on p. Call a d_j>=2 harmless if it is an existing opposite-parity target s_i with i>=L_0. Any sufficiently late unique size on p avoids every harmless target: its greedy list has only indices of parity p above L_0 and its residual prefix below L_0 uses only targets with indices <L_0. This is true regardless of the index of the harmless target relative to the starting size, since too-large targets cannot occur either.

All non-harmless d_j>=2 values on the sufficiently late parity belong to a fixed finite set: non-opposite values bounded by hypothesis and the finitely many opposite targets below L_0. Let D be those non-harmless values occurring infinitely often on p. Set T=S union D. Increase a cutoff L_1 so for j>=L_1 on p all non-harmless d_j>=2 belong to D, and (Q) holds for S and for every augmentation by a subset of D (these extra targets lie below I). We may also require all s_j above this cutoff to exceed all D. The remaining harmless d_j are already in S, so adding them does not enlarge the target set.

For a sufficiently large j on p, if k is S-unique at scale j, successively eliminate along its chain. At each step the current augmented set is S plus a subset of D: q=I is already in S and the only other possible added target is d_j. The lower matching is unique in the enlarged set and avoids I and d_j. The chain passes through every index of parity p from j down to L_1; for large j it contains an occurrence of every d in D, because D is finite and each occurs infinitely often. Stop immediately after all D have been added. The lower matching there is T-unique. Lift back up with (E) in the fixed set T. At each step the lower T-matching agrees with the original S-matching, which was already shown by the first descent to avoid that step's I and d_j. Thus the lift is T-unique at each scale, and in particular at k. Conversely T-unique implies S-unique by feasibility. Also the original upper matching at k avoids all D: each d occurred at some descent step, whose lower matching avoided d, and all upper reflection targets before that step exceed every D. Therefore, for all sufficiently high unique sizes on p,

    S-uniqueness = T-uniqueness, and the unique matching avoids D,
    its immediate predecessor target, and all harmless targets.       (S)

Predecessor avoidance follows directly from (D2): lower sums <=2t<G and upper sums F.

Now take any sufficiently large t in U_(j-2), and put k=F-1-t. By (N2) on scale j-2, t/H->alpha<1, so t<=F-G-1=h-1 for all large j, since h/H->1. Hence k>=G, and 2k>=F by feasibility F<=2G. Also 2t/H->2alpha>1 while (2F-N-1)/H->1, so 2t>=2F-N-1 for large j; equivalently 2k<N. Thus k is on scale j and its only original target in (k,2k] is F. Its artificial set is Q={I} union ({d_j} if d_j>=2). By (S), t is unique in T and avoids I (its predecessor) and d_j, which is either harmless or in D. Therefore t is unique in S union Q (a subset of T containing S), and avoids Q. By (E), k is S-unique. This is the sufficient direction of (A); necessity was (D2). On either excluded parity both sets are eventually empty, so (A) holds there as well.

Applying (A) twice gives (B). This proves the theorem without assuming c_j bounded, periodic, or convergent. Each parity's scale count stabilizes. With s_j/s_(j-1)->phi, log(s_j)/j->log(phi), so summing the fixed counts over complete scales and allowing O(1) points in the last partial scale gives the stated counting asymptotic.

## 7. Bounded and periodic defects; exact examples and effectivity

If |c_j|<=C eventually, the second exclusion can never occur. In this case s_j=A phi^j+O(1), A>0. To see it, put b_j=s_j+phi^(-1)s_(j-1), so b_j=phi b_(j-1)+c_j. The normalized b_j/phi^j converges to B with bounded unnormalized tail error. B>0 since b_j increases without bound. Then the stable recurrence s_j=b_j-phi^(-1)s_(j-1) gives A=B/(1+phi^(-2)) and bounded error. The converse follows by cancellation of the leading Fibonacci exponential. Hence scale index equals log(K)/log(phi)+O(1), giving the O(1) counting error. This covers any feasible constant-coefficient recurrence with dominant Fibonacci growth s_j=A phi^j+O(1), including simple periodic perturbations.

When c_j is eventually periodic with known period and prefix, the cutoffs and seeds are computable. Solve the finite cyclic linear system p_j-p_(j-1)-p_(j-2)=c_j for a periodic particular solution; the homogeneous roots phi and -1/phi are not roots of unity, so the system is nonsingular over Q. The exact tail is A phi^j+B(-1/phi)^j+p_j (with a shift of the index if desired). Explicit bounds on its bounded error and positive A give a uniform cutoff for the strict comparisons in §2. For uniform (N2), the unnormalized error k_j-alpha*s_j obeys e_j=-e_(j-2)+O(1) with an explicit bounded term, so |e_j|<=C_1 j+C_2 from a finite starting cutoff. Each strict comparison in (M1), (M3), and the scale-inclusion proof has a positive leading coefficient times phi^j and explicit O(j) error, hence an effective uniform threshold (increase j until the exponential lower bound dominates and its ratio exceeds the linear error ratio for all later j). The explicit bounded-defect cutoff in §3 then excludes dirty parities after their first nonzero delta at or above the cutoff. The clean parities and recurring finite artificial set D are decided by scanning one joint period lcm(period,2); the saturation argument in §6 needs at most one such cycle above its cutoff. Exact finite seed matching tests by (E) or degree-one peeling now determine the whole locus. For arbitrary nonperiodic ratio-phi sequences, no effectiveness of a tail cutoff from a finite prefix is asserted.

* Distinct two-period offsets have delta_j!=0 on both parities forever, so all unique sizes are finite. The same holds for any odd-period nonconstant defect sequence, since both parities visit every defect residue.
* A genuine nonconstant period-four infinite example: s_0=2,s_1=3, c_j=0 for j=0,1 mod4 and 1 for j=2,3 mod4. The targets begin 2,3,6,10,16,26,43,70,113,183,...; feasibility follows inductively since s_(j-2)+c_j<=s_(j-1). Odd parity is clean, even dirty. At j=3, k_3=7 is unique: Q={2} for F=10,k=7,t=2, and the sole lower matching uses only 3. It avoids predecessor 6. For every odd j>=5 define k_j=s_j-1-k_(j-2). Inductively H<=2t<G, t<H<=h with t=k_(j-2), so k>=G and 2k>=F; the upper scale inequality follows from 2t>=H>=H+c_j-c_(j+1)-1. Here Q={I}: the other pair G,H gives -c_j<=0, all earlier pairs too small, and 3h>F-2 (H>I+2 for j>=5). By induction the lower unique matching avoids I, hence (E) gives upper uniqueness and predecessor avoidance. Thus k_j=7,18,51,131,349,909,... on odd j=3,5,7,... is an infinite tower; even scales are eventually empty by §3. These targets satisfy a homogeneous constant recurrence of order six, obtained by subtracting the affine identity four indices earlier. Distinct alternating defects likewise satisfy homogeneous order four. The examples distinguish nonconstant periodic tails with infinite and finite loci.

## 8. Evidence and limits

The arguments are analytic; all claims concern unbounded scales and all permutations. [Standalone exact replay](../sims/golden_ratio_towers_agent24.py) compares independent degree-one graph peeling against contracted-target elimination, generates complete unique loci on guarded scales via the necessary two-scale descent, and checks periodic/nonperiodic offsets, both signs, augmented safe windows, and explicit examples. Exact runtime transcript is recorded separately in the commit. No Lean formalization is claimed. This is one companion for Hughes Q3, not an additional verified original problem; independent review and priority pending. The general ratio r>phi outside the already established delayed-subtractive/doubling families, and arbitrary recurrences without a limiting ratio, remain open.
