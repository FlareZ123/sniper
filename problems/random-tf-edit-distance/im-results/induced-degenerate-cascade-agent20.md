# Penalized rooted-edge cascade: all distinct-density connected levels

Agent 20, 2026-11-30, issue #43. Candidate companion to the [uniform second projection and strictly balanced law](induced-degenerate-second-order-agent20.md). This removes the strict-global-balance restriction for arbitrary product-balanced induced patterns whenever each greedy residual variance-density level has connected support. Inactive edge-score roots cause no additional limiting penalty. Equal-density disconnected levels are expressly excluded; their cross-component small-ball constraint changes the entropy balance.

## 1. Statement

Use all notation of the second-order theorem. Let R be the set of root roles present in the support J_nu=T union S of at least one nonzero root-dependent edge coefficient c_nu; a=|R|. Suppose a>=1. On R take the greedy density hierarchy A_0=empty, B_j, A_j=A_(j-1) union B_j and positive decreasing rho_j for V(S)=sum_{J_nu subset S} c_nu^2. Assume for every j the hypergraph on B_j with edges J_nu intersection B_j for active residual features J_nu subset A_j, J_nu meeting B_j, is connected (singletons count as connected). Set
```
ell_j=|B_j|, sigma_j^2=ell_j*rho_j, beta_j=sqrt(rho_j),
H_j = sum_(residual nu at j) c_nu E_nu / sigma_j,
d_j = 2^|A_j|-2^|A_(j-1)|,
F_j = (F_{P(T)} : T subset A_j, T not subset A_(j-1)).
```
The residual normalized signed edge array has an automorphism group of new roles fixing the prefix roles, of size g_j. Zero coefficients are allowed. Define
```
h_j=B((n)_(ell_j)/g_j),
a_j=-(d_j/2) log(1+t*h_j/sigma_j),
Y_j=h_j(H_j-h_j)-a_j-(t*h_j/(2*sigma_j))*||F_j||^2.
```
Here B(N) is the standard normal centering of the second-order note. For each S subset B_j, let dvar_j(S) be the squared norm of the normalized residual edge coefficients with J_nu subset A_(j-1) union S. Then dvar_j(S)<=|S|/ell_j. For its proper nonempty equality subsets let
```
I_j = Pr(sum_(i in S)(G_i-Gbar)<=0 for all such S),
```
where the G_i are independent standard normals. I_j>0 by the singleton-free cone argument of the first-order cancellation theorem: aggregate squared residual coefficients by their nonempty new support, and connectedness excludes any positive linear dependence of the critical cap normals on the full direction. No edge singleton coefficient is needed.

Construct a shared-row PPP exploration, one block per level. A row key includes the full prefix label set (including anchors unused by the edge score), the actual normalized signed edge-array template with its anchors fixed, and the number of new labels. Two templates are identified modulo new-role permutations. For each distinct key use an independent PPP with intensity I_j exp(-y)dy, each point carrying ell_j fresh labels and all g_j orientations. When a row key recurs use the same points and labels. From every prefix extend by one point from its row, disjoint from the prefix; continue to the last level. Let W be the maximum of sum_j beta_j y_j over complete placements. With optional root-root conditions, project them onto R and filter using an independent Bernoulli(p) graph on the labels. The maximum is finite, attained, continuous and nondegenerate. In the unfiltered singleton-level case there is a simple independent-child cascade: its CDF is exp(-Lambda_1 exp(-x/beta_1)), where Lambda_last=I_last and
```
Lambda_j=I_j Lambda_(j+1)^(beta_(j+1)/beta_j)
                 Gamma(1-beta_(j+1)/beta_j).
```
In general retain the shared-row/orientation construction instead of assuming independence of paths.

Then jointly with E0=>standard normal,
```
U { [max X-K m^t]/(K m^(t-1)) + C0-c0 E0
                  - sum_j sigma_j(h_j+a_j/h_j) } => W,        (1)
```
independently of the limiting E0. U=sqrt(2 log n). This is a deterministic-centered nondegenerate fine law when c0=0, including many non-strictly-balanced patterns. If c0!=0 it refines the deterministic Gaussian law. The constants K,C0,t,m remain those of the full pattern, not the active-root subpattern. If a=0, the root penalty can instead be made o_P(1/U) and the uniform expansion has no root-dependent edge term; the fine nondegenerate law in the c0=0 case is not obtained here.

## 2. Inactive roots can be completed uniformly at negligible fine cost

For any fixed epsilon>0 and every active root placement P of a roles, with high probability simultaneously there exists an injective placement of the inactive roles for which every root-row feature involving an inactive label has absolute value <=epsilon/sqrt(U). This remains true under any specified root graph extension of an allowed active root graph.

To see this, fix P and choose a deterministic reservoir of M=floor(n^(1/4)) labels outside P. Condition on all edges incident to P. The empirical active type counts in the reservoir are all at least c M (c>0 depending on p,a) except with probability exp(-Omega(M)); the exterior outside P and reservoir has product type counts within O(n^(3/4)) except with probability exp(-Omega(sqrt n)). Partition a positive fraction of the reservoir into disjoint candidate inactive tuples of the fixed required size, with each candidate role having its prescribed adjacency bits to P, if any. This gives Omega(M) tuples. For each tuple use only exterior vertices outside the whole reservoir and P to compute features meeting an inactive role. Each such feature has a nonempty centered inactive monomial; conditional means are zero, and conditional covariances are I+O(n^-1/4) because distinct inactive monomials are orthogonal and empirical active monomials are orthogonal up to this error. The fixed-dimensional Berry–Esseen bound is O(n^-1/2), so all these features fall in [-epsilon/(2sqrt U),epsilon/(2sqrt U)] with probability at least c_epsilon U^-d/2, where d=2^k-2^a. Internal root-edge prescriptions among the inactive tuple multiply this by a fixed positive probability. Conditional on the active rows the disjoint candidate tuples have independent tested features and internal bits: their edges to the common exterior are disjoint, and no reservoir-to-reservoir edges enter the sums. Omitted terms cost O(M/sqrt n)=o(1/sqrt U) deterministically. Failure for every candidate has probability exp(-Omega(M U^-d/2)), superpolynomially small. Union over n^a active placements and the finitely many root adjacency patterns proves the simultaneous assertion. For a=0 the same argument needs no conditioning on active rows.

The root-dependent edge score L is exactly a function of active labels; every omitted inactive penalty is nonnegative. The uniform completion makes their sum at most t*d*epsilon^2/(2U). Let epsilon decrease after taking n to infinity. Thus the active-root penalized maximum and full-root maximum differ by o_P(1/U), with the projected optional root graph restriction. It suffices to prove (1) on R.

## 3. Joint edge tilts and root small balls on witness diagrams

For any fixed finite endpoint set, the conditional edge-feature covariance/mgf and tilted estimates are those of Section 3 of the second-order note: after conditioning on endpoint incident edges with good empirical type table, distinct edge-feature indices have covariance I+O(n^-1/4), log mgf ||lambda||^2/2+o(1) at O(U), mean error o(1/U), tilted Berry–Esseen O(1/n). Exterior offsets from omitting additional endpoints are O(n^-1/4). Distinct root-row features on actual nonempty label subsets have joint covariance I and Berry–Esseen O(n^-1/2) over the joint exterior before conditioning; offsets O(n^-1/2) are negligible on the small-ball scale U^-1/2. All estimates are uniform over finitely many internal endpoint edges.

For an elementary point, define the **edge identity** as (new-label set N, actual normalized edge coefficient vector c), and the **penalized identity** as (N,c,full prefix label set A). The latter determines the penalty feature index set exactly:
```
mathcal F(N,A)={ T subset N union A : T meets N }.
```
It also determines the level and its sigma within one pattern: prefix sizes strictly increase between levels. Identical penalized identities have the same h,g,a_j, caps and normalized mark. The group g does not shrink on imposing the penalty, since the sum of squares is invariant under every new-role permutation. Unlike the unpenalized case, an edge identity may occur with several different penalized identities. We must exclude these soft collisions rather than incorrectly identify them.

Consider a fixed finite diagram in which distinct penalized identities have pairwise disjoint new labels and each occurrence has a witness earlier prefix. Its distinct edge coefficient supports are disjoint: the later event's new labels cannot occur in the earlier event's support, which lies in its own new labels and witness prefix. Its root penalty feature sets are also disjoint for the same reason. Conditional on the full endpoint rows, apply the joint relative Gaussian tail estimate to each score H_j at threshold
```
h_j+(a_j+y_j+||Q_j||^2/2)/h_j,
Q_j=sqrt(t*h_j/sigma_j) F_j.
```
Temporarily restrict every Q_j^2 to O(log U). These thresholds differ from h_j by O(log U/U). The product conditional tail is asymptotic to
```
product_j [phi(h_j)/h_j * exp(-a_j-y_j-||Q_j||^2/2)].
```
Outside the restriction choose the constant sufficiently large for the fixed diagram order and tilt jointly at the h_j, gaining an arbitrarily large negative power of U from the largest penalty; this is negligible relative to the product probability. Integrate the disjoint root-row features via the joint Gaussian small-ball argument: the kernel exp(-sum ||Q_j||^2/2) has expectation asymptotic to product (1+t*h_j/sigma_j)^(-d_j/2), by fixed-dimensional Berry–Esseen and integration over intersections of balls (convex), or product bounded-variation integration. This cancels exp(-sum a_j). The Q_j marks converge to independent standard normals in their respective dimensions, if retained. The usual Gaussian critical residual caps on H_{j,S} yield the extra independent factor I_j, since the conditional edge tilt is uniform in the root rows, and its orthogonal residual has the bridge covariance. Thus for mark intervals J_j of fixed positive lengths, capped joint probability is
```
(1+o(1)) product_j [g_j n^-ell_j I_j integral_(J_j) exp(-y)dy]. (2)
```
Central interval restrictions on E0 multiply by their standard normal probabilities: E0 is orthogonal to all root-dependent edge tensors, its conditional tilted mean shift is o(1), and the remaining central Gaussian direction factors. Internal label-edge conditions multiply by the corresponding Bernoulli probabilities, uniformly.

## 4. Good caps in the compact exploration

Use compact mark window [-D,D] and query rows at witness prefixes whose earlier penalized marks are in that window. Impose these good caps on queried points:
1. Scaled penalty ||Q_j||^2/2 <= C log U.
2. Individual signed edge feature sign(c_nu) E_nu <= sqrt(ell_j)|c_nu|U+(log n)^(1/4), where c here is normalized.
3. For each proper critical subset S, H_{j,S} <= sqrt(|S|)U-epsilon_n, epsilon_n=(log n)^(-1/4), with normalized partial edge direction.

Removing all caps changes the whole compact exploration with probability o(1). For cap 1, any queried high point has a witness path with all earlier Y_i>=-D and its own Y_j>=-D. Along one path the edge directions are orthogonal. Chernoff at all h_i, using the lower thresholds including the penalties, bounds the joint event with cap 1 failure by n^(-sum ell_i) times a fixed power of U times U^-C. Count at most n^(sum ell_i) paths and choose C large enough. Bad empirical tables are superpolynomially negligible. Cap 2 failure yields an extra exponent Omega(sqrt(log n)) under the signed score-feature plane tilt, even ignoring all penalties: the shifted baseline thresholds h_i+(a_i-D)/h_i lose only O(log U) in the exponent. Sum over paths. For cap 3 first count just the earlier full prefix and S: ancestors have penalized high tails with their small-ball factors, while the independent normalized partial edge direction has tail at sqrt(|S|)U of order n^-|S|/U. The product estimate follows as in Section 3 with no penalty imposed on the terminal partial score. Count n^(|Aprev|+|S|) assignments, giving o(1). For the strip between sqrt(|S|)U-epsilon_n and sqrt(|S|)U, count full current assignments. With cap 1 in force the current full edge threshold is sqrt(ell_j)U+O(log U/U). Under the joint ancestor/current upper-tail tilt the orthogonal residual of H_{j,S} has continuous limiting Gaussian variance 1-dvar_j(S)>0. Thus the strip costs a factor o(1) uniformly in the retained root rows. Integrating their small-ball kernels gives o(n^(-|Aprev|-ell_j)), and the union bound finishes. All cap removal arguments use finitely many witness levels, not adaptive independence.

On a good compact event its scaled edge direction sqrt(ell_j) H_j has both lower and upper bounds ell_j U +/- O(log U/U). This is why cap 1 is needed even though the penalty itself is nonpositive.

## 5. Hard collisions and the new soft-collision lemma

Order point occurrences by greedy depth, so all witness parents precede their query, and identify duplicate penalized identities. First collapse duplicate **edge identities** temporarily, taking their earliest occurrence. The first-full-overlap incidence argument of the canceled-singleton theorem applies verbatim to these edge identities, with feature index now the unordered pair of actual root subsets and support their union. It uses only these facts:
- each feature contains at least one new label;
- its other labels belong to the witness prefix/new set;
- identical edge identities have the same new set and the same active edge anchors, recovered from their support;
- residual squared variance on a new subset S is <=|S|/ell.
The proof retains the first occurrence of each edge-feature index. Any strict lost-variance inequality gives a constant exponent gap over the number v of distinct labels. A proper critical overlap gives a retained-score gain Omega(epsilon_n) by cap 3, hence o(n^-v) after Chernoff since U*epsilon_n dominates log U. If all overlaps are full or empty, choose the first full accidental overlap. The earlier disjoint new sets partition its new labels; a retained feature from an earlier event cannot use a newly introduced anchor of that earlier event in the later witness prefix, because identical edge identity there would force all its active edge labels to lie in the prefix, incompatible with a later-new label. The retained restricted squared norm is therefore at most the later block size. Cauchy strictness gives a joint tilt gap; equality forces either a proper critical cap contradiction or exactly the same new set and edge vector, already collapsed. These arguments use the compact upper/lower edge bounds from cap 1 and the individual caps on discarded terms. The conditional mgf approximation is uniform, so every fixed diagram with a hard collision of distinct edge identities contributes o(n^-v). This is exactly the previous collision proof; it does not depend on the root penalty feature sets.

It remains to exclude **soft collisions**: distinct penalized identities with the same edge identity. Suppose distinct edge identities have disjoint new-label sets (otherwise already excluded). Group penalized identities by their edge identity. For each group take its earliest penalized identity in witness-depth order. Since d_j=2^|A_j|-2^|Aprev| strictly increases with j, it has the minimum penalty dimension d_min of that group. Earliest penalty feature sets of different groups are pairwise disjoint: each contains a label newly introduced by its own group, and all its other labels were introduced no later than its earliest witness. Let D_union count the distinct root-row feature indices in the union of **all** penalized events. We claim any soft collision implies
```
D_union >= 1 + sum_groups d_min.                             (3)
```
Choose the first soft collision b, with earlier edge-identical point a. Their full prefix sets differ (otherwise the penalized identities agree). Because the later dimension is at least the earlier one, there is T in F_b outside F_a. T meets the common new set N and otherwise lies in b's witness prefix. If T belonged to the earliest penalty set of another earlier edge group g, it would meet a g-new label, which must be in b's prefix. That group has an occurrence in b's witness path before b; no prior soft collision means this occurrence is the same penalized identity as g's earliest occurrence. All labels of its penalty feature support then lie in b's prefix, which cannot contain a b-new label. Contradiction. T also cannot belong to a later group's earliest penalty set, because it contains no label introduced after b (every label is in b's prefix or its already-seen new set), whereas every penalty feature of that group meets its own fresh new set. This proves (3). The argument includes repeated edge rows without any edge-active anchors, and does not assume the sets F_a,F_b are disjoint.

All good diagrams obey cap 1, hence every root-row feature in this union is O(sqrt(log U/U)). Joint fixed-dimensional Berry–Esseen on these distinct orthogonal features bounds their small-cube probability by
```
O((log U/U)^(D_union/2)) + O(n^-1/2).
```
For the grouped edge scores the directions are mutually orthogonal (distinct groups have disjoint new sets and witness-ordered supports). Conditional on the rows, keep just the minimum-dimension event of each group and drop its nonnegative penalty. Its lower threshold is h+(a_min-D)/h, so the joint relative normal-tail upper bound is
```
O(product_groups n^-ell_g U^(d_min/2)).
```
Multiplying by the small-cube probability, using (3) and v=sum_groups ell_g, gives
```
O(n^-v U^-1/2 (log U)^(D_union/2)) + o(n^-v) = o(n^-v).
```
Thus every accidental overlap of distinct penalized identities, hard or soft, is negligible after summing O(n^v) labelings. This is the essential new combinatorial/small-ball mechanism. It justifies the full-prefix row keys: two rows with identical edge score but different penalty anchors do not share their extreme points.

## 6. Compact transcripts and full limit

For any fixed compact window, the same finite transcript method as Agent 45's parent theorem now applies to the penalized identities. Here are the counting details. Partition the window into finitely many mark intervals. A consistent abstract transcript H records all queried point identities, their colors, their arrays/new-label sets and full prefix anchors; derive all witness queries and allowed orientations recursively. Distinct identities have disjoint new sets in a collision-free transcript. Let Q(H) be the distinct queried keys, v its label count, and mu_b=I_b integral over the color interval of point b of exp(-y)dy. Put
```
P_H=product_(b in H) g_b mu_b,
Lambda_H=sum_(q in Q(H)) I_q integral_(-D)^D exp(-y)dy.
```
For a fixed injection of H's labels, count its required points and r unordered extra distinct points in its fixed queried rows. Fixed-r diagrams with any overlap contribute o(1) by Section 5. Collision-free extras have fresh labels and qualify for every query of the corresponding key. Formula (2), and the factor 1/g_q for each extra identity's orientation counting, yield limiting expected extra factorial coefficient P_H Lambda_H^r/r!. Alternating Bonferroni for zero extras, then division by |Aut H|, gives probability P_H exp(-Lambda_H)/|Aut H| of the exact transcript. This equals the corresponding independent-key PPP probability by factorial Campbell integration: grouping keys is acyclic since each key uses its full earlier prefix set, and repeated queries filter the same row points. Exhaust the countable set of finite transcript types (the limiting exploration is finite at every compact window), and refine mark colors. This proves compact marked exploration convergence. The same calculation with a central interval for E0 or prescribed internal label edges multiplies all limiting probabilities by the independent normal/Bernoulli factors of (2).

It remains to prove uniform truncation, rather than assuming a compact path contains the maximum. On any witness path write x_j=b_(j,n) Y_j with b_(j,n)=U*sigma_j/h_j -> beta_j. For integer bins s_j<=Y_j<s_j+1 we claim uniformly on the high-probability event all unpenalized edge scores are O(U),
```
n^(sum ell_j) Pr(all these bins) <= C exp(-sum s_j).           (4)
```
When s_j<=-ell_j log n drop that constraint, using n^ell_j<=exp(-s_j). For other bins the baseline threshold z_j=h_j+(a_j+s_j)/h_j lies between positive constant multiples of U; positive bins above O(U^2) cannot occur on the high-probability event. For each retained direction tilt at z_j. Conditional on endpoint rows, for any nonnegative extra thresholds q_j=t||F_j||^2/(2 sigma_j), the undo-tilt integral over H_j-z_j>=q_j is bounded by
```
C product_j [phi(z_j)/z_j * exp(-z_j q_j)].
```
This follows by integrating the bounded-variation exponential kernel against tilted upper-rectangle probabilities: the Gaussian density is uniformly bounded, giving product 1/z_j; the uniform O(1/n) Berry–Esseen error costs O(1/n) times product exp(-z_j q_j), negligible compared with U^-r. It holds for arbitrary q_j, not just small penalties. Integrate the disjoint penalty feature sets over the root rows. Since z_j=Theta(U), their Gaussian small-ball kernel integral is O(U^-sum d_j/2), and the fixed-dimensional Berry–Esseen error is negligible. The factor exp(-a_j)=Theta(U^(d_j/2)) from rewriting phi(z_j)/z_j relative to phi(h_j)/h_j cancels exactly, while exp(-(a_j+s_j)^2/(2h_j^2))<=1. This proves (4), also for dropped bins; bad endpoint-table probability exp(-Omega(sqrt n)) is negligible for all bin combinations with positive bins O(U^2). Negative bins can extend to -O(U^3) because root F features are uniformly O(U), but dropped constraints already cover them.

For clarity the bin summation is elementary here (one block per level). With cumulative actual sums p_j=sum_(i<=j) x_i, the bin endpoints differ by O(1) from cumulative endpoint sums p'_j=sum_(i<=j)b_(i,n)s_i. Each integer bin choice for these cumulative coordinates allows only constantly many tuples of s_j since b bounded away from zero. The exponent is
```
sum_(i<=j) s_i = p'_j/b_(j,n)
              - sum_(i<j)(1/b_(i+1,n)-1/b_(i,n)) p'_i.
```
All coefficients of the negative earlier prefix terms are bounded below by positive constants for large n, by strict density gaps. Inductively choose finite upper bounds M_j for all valid prefix sums: count paths with earlier prefix bounds and final p_j>R, and sum (4) over cumulative bins. Negative earlier tails and positive final tail form convergent geometric series, the latter tending to zero as R grows. For a fixed final cutoff z, under these upper bounds count full paths p_last>=z with some earlier p_i<-R. The same geometric sum tends to zero as R grows. Hence all contributing cumulative sums and then all individual marks lie in a fixed compact window with arbitrarily high probability. The PPP model satisfies identical bin bounds by factorial Campbell integration along paths, since each step uses a key with full earlier prefix labels and fresh disjoint new labels. Thus the same truncation holds there. Finiteness, attainment, continuity and nondegeneracy follow as in the parent theorem: every row has infinitely many points, only finitely many full paths above any fixed cutoff almost surely, and each finite path sum of positive-weight diffuse marks has no atom. Optional nonempty root-edge patterns are attained by infinitely many disjoint path placements and independent Bernoulli successes. Taking compact windows to infinity gives the claimed W, joint independence from E0, and transfer through the uniform projection. In the singleton-level unfiltered case there are no orientation multiplicities and different parent paths have different full-prefix sets, hence independent child rows. Integrating exp(-y)dy against the child Gumbel distribution gives the displayed Gamma recursion.

## 7. Concrete unequal-density example and remaining obstruction

At p=1/2, k=2, use t=16 expansion vertices, four in each root type. Prescribe all six edges within each type. Between any two types B,C prescribe 6 edges if they differ only in root 1, 10 if they differ only in root 2, and 2 if they differ in both. There are exactly 60 expansion edges out of 120, so c0=0. The ordered signed edge-class sums are
```
a_(B,C)=8 psi_1(B)psi_1(C)+4 psi_2(B)psi_2(C)
```
including the diagonal (12). Hence h(B,C)=16 a_(B,C), and only h_11=128, h_22=64 are nonzero. The two greedy levels are singleton blocks with beta_1=64sqrt(2), beta_2=32sqrt(2), no edge-active anchors. The penalty dimensions are d_1=1, d_2=2. The second row nevertheless uses the first label as a full penalty anchor, and the exact deterministic fine law is beta_1-scale Gumbel with intensity Gamma(1/2)=sqrt(pi). Treating it as a reused global unpenalized edge-score row would give an incorrect law.

The remaining multiblock obstruction is *equal-density disconnected residual support*. If two components at the same density are ordered artificially, cross-component root-row penalties are attached to the later component, but the strict gap in the cumulative bin summation disappears. Then optimal paths can range over a growing interval of offsets of order log U; a single fixed compact exploration need not capture them. This is a genuine separate entropy/coupling problem, not an omitted trivial cap. Complete second-order cancellation (all h_TS=0) also remains. The current theorem, together with the earlier normal law, covers every c0!=0 case, every nonzero edge field with connected greedy levels at c0=0, and inactive roots; no additional original problem count. Independent review required.


**Subsequent extension.** [The entropy-polytope cascade theorem](induced-degenerate-entropy-cascade-agent20.md) resolves the disconnected equal-density obstruction for every greedy hierarchy with nonzero root-dependent edge field. It supplies the log-log centering correction, positive polytope-volume intensity and a full-level identity overlap argument. The connected-level law here is its specialization. Only complete second edge cancellation remains at the smaller-scale frontier.
