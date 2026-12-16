# Localized defect-forest repair: a joint linear theorem at bounded low-weight rank two

Agent 89, issue #4203, 2026-12-13. Author-level mathematical proof; independent review and external priority pending. The theorem is conditional on an explicit relative-growth bound, not a proof of the unrestricted O(n) alternative. It addresses causal reinsertion of the deletions from [A59's defect-norm theorem](defect-norm-repair-agent59.md), without assuming canonical phases, a large first-defect fraction of the initial forest, or a long interval of nonnegative stocks.

## 1. Statements

Put p0=2/3, q0=1/3. Consider a finite histogram of nonempty binary words with 1<=B<=2, no pure-a word, and all-bias Kraft inequality

    F_C(p) = sum_(j=1,2) (1-p)^j V_j(p) <= 1  (0<p<1),
    V_j(z)=sum_s v_j(s) z^s,  v_j(s)>=0 integers.

Here A=s, B=j, length s+j and weight 2^s. Literal UD suffices for all-bias Kraft but is not assumed in the main histogram theorem. Define

    Q(x,z)=1-x V_1(z)-x^2 V_2(z),
    F(z)=Q(1-z,z)/(1-z)^2 = sum_s f_s z^s,
    delta(p)=1-F_C(p),  delta0=delta(p0)>0.

Assume delta0>0. Let e be the first nonzero f_s, h=f_e>0, H=delta0/p0^e. (Q(0,1)=1 and the diagonal is nonnegative for real z in (0,1), hence its first coefficient is positive.)

**Theorem A (localized causal repair).** Fix A0>=1 and r>=0. Suppose for every integer u>=0,

    sum_(s=e)^(e+u) |f_s| <= A0 H (u+1)^r.                 (G)

There are constants C,J,L depending only on A0,r, not on e,h,H, the initial forest size, or the maximum source length K, such that an exact weighted prefix replacement P exists with |P|<=C n. The same P admits the added weight 2^N at any depth N>=K+J using at most L additional leaves. All output leaves of P have bounded B (depending only on A0,r). The marker and short cardinality bounds are simultaneous.

**Theorem B (UD biased-deficit criterion).** For fixed A1>=1 and M>=0, let C be a finite UD binary code with 1<=B<=2 containing b or bb. Suppose

    delta(p) <= A1 H p^e (1-p)^(-M) for all 2/3<=p<1.       (B)

Then Theorem A holds with constants depending only on A1,M. No assumption of exact Parikh stocks after the first defect or a favorable phase orientation is required. This gives a sufficient quantitative control of the whole biased-deficit function rather than a lower bound on h/R, the ratio of the first defect to the initial rank-zero/one forest. It allows h/R->0. (B) is not automatic: even positive defects can arrive very far beyond the first one.

The absence of a pure-a word is used throughout. When a sufficiently long a^N is appended to a genuine UD C, the source extension is itself UD for N>2K; the prefix construction requires only N>=K+J.

## 2. Cumulative reflection and exact rank-three reserve decomposition

Set u1(-1)=r1(-1)=r2(-1)=0. The signed rank-one stock is

    u1(s)=u1(s-1)+1-v1(s),  f_s=u1(s)-v2(s).

Reflect both inventories at zero:

    c_s=max(0,v1(s)-1-r1(s-1)),
    r1(s)=r1(s-1)+1-v1(s)+c_s,
    d_s=max(0,v2(s)-r1(s)-r2(s-1)),
    r2(s)=r2(s-1)+r1(s)-v2(s)+d_s.

Then 0<=c_s<=v1(s), 0<=d_s<=v2(s), r1,r2>=0. Write D for deleted histogram (c_s,d_s), C' for the remaining histogram. This is cumulative reflection at rank two, rather than A59's stronger pointwise nonnegativity of r1-v2+d. In fact

    c_s+d_s <= max(0,-f_s).                              (1)

Let t=u1(s)+sum_(i<s)c_i=1+r1(s-1)-v1(s). If t<0 then c_s=-t, r1(s)=0, d_s<=v2(s), hence c_s+d_s<=v2(s)-t<=-f_s. If t>=0 then c_s=0, r1(s)=t>=u1(s), d_s<=max(0,v2(s)-u1(s)). In particular no deletion occurs at s<=e; r2(s)=0 for s<e and r2(e)=h.

The stocks are actual Pascal inventories: r1(s),r2(s) count the free prefixes of types (s,1),(s,2) after assigning the kept leaves. With no pure-a leaf the rank-zero stock is identically one. Higher ranks have no demands and automatically propagate nonnegativity. Thus there is an exact Parikh-prefix code P' of the kept histogram, selecting the prescribed number of available prefixes at each depth and rank. This needs only finitely many leaf selections; for later depths the residual counts are defined by extension of the resulting finite trie. No disputed unrestricted weighted-prefix existence theorem is used.

Every free (s,2) prefix supplies its b-child as an unused rank-three subtree root, depth s+3. These roots are pairwise prefix-incomparable, since all have exactly three b's and end in b; none can be covered by P' or contain a P' leaf. Up to Bernoulli measure zero they partition the entire complement of P': an infinite path avoiding P' almost surely encounters its third b, and the prefix ending there is exactly one of these roots. Hence, for every 0<p<1,

    delta'(p)=1-F_(C')(p)=delta(p)+mu_p(D)
             =(1-p)^3 sum_(s>=e) r2(s) p^s.             (2)

This retains earlier free rank-two nodes' b-children even if their a-continuations are subsequently used by the cumulative repair. It is a single exact realization, not a comparison of separate optimized reserves.

Let S_u=sum_(i=0)^u |f_(e+i)|. By (1), sum_(s=e)^(e+u)(c_s+d_s)<=S_u. Summing the recurrence gives

    r2(e+u)=sum_(s=e)^(e+u) [f_s + sum_(i<=s)c_i + d_s]
            <= (u+2) S_u.

Indeed the cumulative rank-one sums plus rank-two deletions are at most (u+1)S_u, not (u+2)S_u. Consequently (G) gives both

    sum_(s=e)^(e+u)(c_s+d_s) <= A0 H (u+1)^r,
    sum_(s=e)^(e+u)r2(s) <= 2 A0 H (u+1)^(r+2).         (3)

The latter bound and H=delta0/p0^e imply

    q0^3 sum_(s>e+T) r2(s) p0^s
       <= 2 q0^3 A0 delta0 sum_(u>T) (u+1)^(r+2) p0^u.

Choose once and for all T=T(A0,r) so that the right side is at most delta0/2. Such finite T exists by exponential decay. This localizes enough unused measure at a bounded distance beyond the first defect, without bounding the number of roots in the whole initial forest.

## 3. Select only the affected initial subtrees

Use depth k0=e+1. If necessary extend the finite trie through that depth even when K<k0; this is only an auxiliary forest, not new leaves. All kept leaves of length <=k0 match the original histogram: every deleted word has A>=e+1 and B>=1, hence length>=e+2. No free prefix at depth k0 can have B>=2. Indeed such a prefix has A<=e-1; its ancestor at the second b has rank two and A<=e-1, which cannot be free because r2 is zero there. Therefore the free roots at k0 have ranks 0 and/or 1 only. They are available after fixing the entire original prefix histogram up to k0.

Select the depth-k0 ancestor of every unused rank-three root from (2) with e<=s<=e+T. If the original forest has any rank-one root, add one such root if necessary so the selected forest has a rank-one root. Call the selected set S. Its size R is bounded by the number of early rank-three roots plus one. As h>=1 and (G) at u=0 gives h<=A0 H, H>=1/A0. By (3),

    R <= [2 A0 (T+1)^(r+2)+A0] H = C0 H.               (4)

The selected forest captures at least delta'(p0)-delta0/2 = mu_p0(D)+delta0/2 of unused measure of P', by (2)-(3). Let B_S be the total Bernoulli mass of the selected roots and L_S all P' leaves descending from them (necessarily strictly below k0). Keep every P' leaf outside the selected subtrees. Erase L_S and repack its histogram together with D within S. Their mass is

    mu_p0(L_S)+mu_p0(D)
       = B_S - unused_P'(S) + mu_p0(D)
       <= B_S - delta0/2.                             (5)

Thus the repair has a uniform relative Kraft gap in this selected forest, even if the full original forest has arbitrarily small relative gap. Since B_S<=p0^(e+1)R<=p0 C0 delta0, delta0/(2 B_S)>=1/(2 p0 C0)>0. Also B_S>=delta0/2 implies R>=H/(2 p0).

There is a uniform polynomial count bound in relative depth u of the new repair targets. Each selected root has rank<=1. The number of its possible descendants at relative depth v<=u with total B<=2 is <=sum_(j=0)^2 binom(v,j)<=(v+1)^2+1. Summing over depths v<=u bounds erased good leaves by 2 R (u+1)^3. All deleted targets of length <=k0+u have A<=e+u, so (3) bounds their number by A0 H (u+1)^r <=2p0 A0 R (u+1)^r. The cumulative repair count is <=C1 R (u+1)^g for g=max(3,ceil(r)), C1 depending only on A0,r.

The selected repair histogram need not satisfy relative all-bias Kraft. The next lemma uses only the one-bias gap and rank-one-root feasibility; in the one exceptional pure-only case the full all-bias hypothesis is available.

## 4. Polynomial-count forest packing lemma (including marker)

Let a forest consist of R>=1 binary prefixes at a common depth k0, each of rank<=1, with normalized Bernoulli mass S0=sum_roots 2^(-B(root)). All new demands are at strictly positive relative depths u and have source ranks<=2 (integer type counts, weights 2^(k0+u-B)). Assume their total normalized mass is <=(1-eta)S0 for fixed eta>0 and their cumulative count through relative u is <=A R(u+1)^g with fixed A,g. If the initial forest contains a rank-one root, the following construction is always feasible. If pure-only, assume instead the all-bias relative Kraft inequality for the tail. Then there is a prefix realization of the demands using at most a constant times their number of source entries, with a bound on output B depending only on A,g,eta, and a single free bounded-rank reservoir supporting the final long pure-a target.

**Exact finite-level feasibility.** Select descending dyadic weights at each level. Initial rank support is an interval. Expansion gives an interval with at least two coins in every strict interior rank. After the first unexhausted denomination, descending greedy removes at most one coin of each lower denomination, so residual support stays an interval (the last rank may disappear). Whenever a rank-one or higher residual root exists, the next expansion has a rank>=2 coin, and the smallest denomination divides every target. Total available mass suffices by Kraft. An interval of powers of two with adequate total and smallest denomination dividing the target permits exact greedy selection: equivalently, dyadic subset-sum interval induction, since each denomination is at most one smallest unit plus the sum of all lower denominations.

If the pure-a root survives a greedy step, the target was <2^k, so at most one rank-one coin was consumed, whereas the surviving pure path contributes a new rank-one child. Thus a rank-one residual never disappears while the pure path survives. When the pure path is gone, all residual ranks are >=1; strict gap ensures a residual remains. In the pure-only case, pure-only residual can persist only by removing exactly one rank-one child each step. Inductively all-bias relative Kraft forces each such original target to be exactly one B=1 entry: with only a pure-a root remaining after exact prior matching, a B=2 entry at the next depth has mass greater than the available pure-a-cylinder mass as p->0. The same argument excludes B=2 at the first next step with pure-only residual. This is [A76's pure-spine argument](relative-forest-agent76.md).

**Reserve a fixed positive fraction of roots.** Write p0=2/3. Choose fixed l large enough that with H_l=l+2,

    p0^l <= eta/(32 H_l),   4 (5/6)^l <= eta/8.

Normalize by p0^k0. Process demands through relative l (or extend the free forest to l if demands end earlier). Residual mass >=eta S0; S0>=R/2. Each root at relative l has mass m_b=p0^l 2^(-b)<=p0^l and there are at most H_l ranks. Some rank b contains n_b roots with n_b m_b>=eta S0/H_l. In particular n_b>=16. Reserve Q equal-rank roots,

    Q=min(floor(n_b/2), floor(eta S0/(8 m_b))).

Reserve cost <=eta S0/8, leaving at least one coin of its rank and preserving support. Both unrounded quantities >=eta S0/(8 H_l m_b)>=2, so the floor loses at most half. Hence Q>=eta S0/(16 H_l m_b)>=eta R/(32 H_l). Continue exact greedy outside these reserved subtrees through a fixed later relative depth M0. Available mass after every such demand remains >=7eta S0/8. Total mass of all descendants of the original forest at relative u with rank<2 is <=4(5/6)^u S0 (use E[2^(-Bin(u,1/3))]=(5/6)^u and Markov). Therefore some available coin has rank>=2 for u>l; support contiguous and divisibility again holds. Early output ranks <=1+M0, hence their count at each depth <=2^(1+M0) times source count.

**Distant polynomial tags.** Choose integer t>=2 with t>g, put D0=b+t. In a reserved subtree at relative l, at later relative depth u each t-element set of b positions in the u-l suffix identifies a unique rank-D0 leaf. Different position sets of the same size, including sets chosen at different lengths, cannot give prefix-comparable words, since after the last b all remaining positions are a. Never reuse a set in the same root. Available tags at u number Q binom(u-l,t). Each source entry of rank j<=2 needs 2^(D0-j) such leaves to preserve exact weight. For sufficiently large fixed M0, every u>M0 satisfies

    Q binom(u-l,t) >= 2^(b+t) A R (u+1)^g,

by Q>=eta R/(32 H_l), b<=l+1, and t>g. Choose tags in increasing depth, excluding all earlier used sets; cumulative count guarantees enough remain. Count factor <=2^(b+t). This is the A76 reserve proof with arbitrary fixed polynomial degree rather than the all-bias-derived degree d.

For the marker at any absolute N>=max source length+J, choose one reserved root and 2^(b+1) descendants with exactly one additional b, at distinct suffix positions. Their combined weight is 2^N; they avoid every old tail tag since t>=2, and all earlier leaves were outside reserved roots. Choose J>=l+1+2^(l+2)+2 to ensure their length and enough suffix positions even when k0 exceeds the last occupied depth by one. The auxiliary extension to l creates no leaves. This proves the lemma and joint bound.

## 5. Finish the localized theorem and bias criterion

Apply section 4 to S and the repair histogram with eta=min(1/2,1/(2p0 C0)), A=C1 and g=max(3,ceil(r)). If S has a rank-one root feasibility is satisfied. Otherwise no original initial rank-one root existed by selection, so the entire original residual forest consists of its sole pure-a root, which S contains. In this case the fixed initial prefix has exactly the original Parikh histogram through k0, so subtract its Bernoulli mass from the all-bias Kraft bound to obtain the relative all-bias inequality for the entire tail. This covers the exception without assuming all-bias for an arbitrary selected subset. Packed repair and unchanged leaves of P' form P with exact original weights, count <=max(1,C_pack)n and bounded rank. All deleted and erased kept targets are disjoint source entries, so no additional factor proportional to R is incurred. Same realization supports the marker from section 4. Since the diagonal degree <=K, e<=K, and k0<=K+1. This proves A.

For B use [A59's separator identity and defect norm](defect-norm-repair-agent59.md). Its proof works at every p>=2/3: island geometric law and residue mixing hold for arbitrary bias; probability of a positive-a factor in the high-mass case F_C(p)>=2/3 remains >=1/2 since q=1-p<=1/3, and the low-mass case remains trivial. With d=2, m=1 or 2, the displayed bound is

    ||F||_p <= K(2,m,p) delta(p),
    K(2,m,p)=256 p(1+p)^2(1+q^(-2))/(q^10 alpha^2 q^3),
    alpha=m p q^(m-1)/(1-q^m).

Since alpha>=2q/3 and q<=1/3, K<=4608 q^(-17), so use 5000 q^(-17). By (B), for p=(u+2)/(u+3)>=2/3,

    sum_(s=e)^(e+u)|f_s| <= p^(-(e+u)) ||F||_p
       <= 5000 A1 H p^(-u) (u+3)^(M+17)
       <= 15000 A1 H (u+3)^(M+17).

The final step uses (1+1/(u+2))^u<3. This implies (G), for instance r=M+17, A0=15000 A1 3^r. The decisive UD input is A59 island pressure + separator norm, not all-bias Kraft alone.

## 6. Scope, consequences and remaining frontier

The mechanism is localizing the complement of an exact deletion repair and sacrificing only its ancestors in the initial forest. It makes global mass slack usable for causal reinsertion under (G), even when first negative occurs immediately after first deficit and original initial forest is huge. Neither independent review nor a general bounded-rank theorem is claimed. For any sequence of B<=2 genuine UD codes with b or bb and no pure-a, if optimal joint short/long-marker ratio is unbounded, (G) cannot hold with uniform A0,r, and (B) cannot hold with uniform A1,M. This is an additional necessary condition, not a sufficient counterexample construction. Large delayed positive deficits can violate these bounds even in prefix codes, so the next goal is multiscale localization of signed defects, separating early negative defects from later harmless positive slack.

For illustration of the small-relative-gap regime, take rank-two terminal-b prefix words at every A=s<e, one fewer at A=e, and all e+2 rank-one words at A=e+1 in the histogram. This has a literal prefix realization (one-b words at depth e+2, and earlier two-b words ending in b). Then delta(p)=p^e((1-p)^2+p^2), H=5/9, initial forest size e+2, h=1, and f_(e+u) grows linearly for u>=2. The example is deliberately already prefix, so it only illustrates compatibility with h/R->0, not a new hard family.

Credits: A59's all-island quantitative defect-norm and initial deletion repair; A76's exact low-rank relative forest and polynomial tags; A16's dyadic refinement. The cumulative rank-two reflection, disjoint rank-three reserve decomposition, selected-subforest causal repair and normalized growth criterion are the new contributions. No new distinct original-solution count. Original question Kraizberg arXiv:2603.27656v1, Thm. 1.9 / Sec. 3.

Reproducibility: [Lean arithmetic and rank invariants](../sims/CausalDefectForest89.lean), ten named audits with only propext, Classical.choice and Quot.sound, local Lean 4.36.0-rc2 PASS; [exact diagnostic](../sims/causal_defect_forest89.py), 1,000 sampled UD codes (none with deletions), Shor's negative-stock example (one nontrivial deletion case, e=2, two selected roots, local age 4), and 20 small-relative-defect prefix profiles. The complement probability and asymptotic tag estimates are analytic rather than end-to-end formalized.
