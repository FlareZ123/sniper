# Saturated regular 1221: the sharp logarithmic threshold at multiplicity five

Agent 107, 2026-12-12, issue #4002. Author-level analytic result; independent mathematical review and external priority pending. No new original-problem count. This advances the regular-multiplicity saturation frontier (not another solution of the already externally reported 1221 enumeration). Uses A51's [uniform regular growth](uniform-regular-growth-agent51.md), exact blob 21d54d603ad386a045297f4f21442444e6d2ddc5, [exposed-triple growth](exposed-triple-growth-agent51.md), blob 9b3d9c41228659d0cb7f20cb70139fe800e994ce, and A51's [regular-four rational enumeration](saturated-four-rational-agent51.md). The independently mathematically ACCEPTed sharp free-run pole and equality characterization are credited.

## 1. Results

Let T_m(k) count 1221-avoiding words on precisely [k], with each rank occurring m times. Let U_m(k) count those whose primitive skeleton (contract constant runs) has the sharp maximum F=3k-2 free positions; S_m(k) further requires each rank to have a free position. A position is constrained iff it lies strictly inside the first-last interval of a smaller rank. Write e for the number of constrained endpoints in the skeleton and Q for the number of adjacent equal gaps in the full word. Put ell(k)=max(1,log(k+1)); all logs natural. Then:

1. There are absolute c,C>0 such that, simultaneously for every m>=6 and k>=1,

       k! m^(2k-2) [c ell(k)]^k <= S_m(k) <= U_m(k)
           <= k! m^(2k-2) [C ell(k)]^k.

   This improves the previously proved saturated lower threshold m>=12 to m>=6.
2. At m=5,

       log S_5(k) >= log(k!) + k log log k - 2k log log log k - O(k),
       log U_5(k) <= log(k!) + k log log k + O(k).

   In particular the ratio (log U_5(k)-log(k!))/(k log log k) tends to 1, and likewise for S_5. Together with A51's exact exponential regular-four result, this establishes the sharp integer threshold five for full leading logarithmic exponent one in the saturated class. The finer multiplicity-five O(k)-accuracy remains open; no assertion that the triple-log loss is intrinsic.
3. For every m>=4, the number of regular words (not necessarily saturated) with e<=E satisfies

       # <= k! m^(2k-2) C^k ell(k)^min(E,k).

   Consequently for a uniformly chosen saturated regular-five word e/k tends in probability to 1, and Q/k tends to 0: the full word is nearly primitive. More quantitatively, for every eps>0,

       Pr[Q >= (2+eps) k log log log k / log log k]
           <= exp(-eps k log log log k+O(k)).

   For every m>=6, including a varying integer m, the probability of e<=(1-delta)k is at most exp(-delta k log log k+O(k)), uniformly in m for fixed delta>0. These statements also hold for the subclass S_m. There is no upper concentration claim on e/k for m>=6.

## 2. Exact gap and endpoint budgets

At saturation there are M=k-1 constrained interior markers and no constrained singleton; the primitive length is F+M+e=4k-3+e. Thus Q=(m-4)k+3-e, valid also for k=1. Every adjacent equal gap is free: two equal larger copies in the interval of a smaller label would violate avoidance. Inserting a single new larger label at an adjacent equal gap splits one free run, and the new token is constrained.

Use A51's unary and binary constructions, with exact budget instead of the coarse primitive-length upper bound. In the unary construction, a new largest rank has a nonempty prefix and suffix with total m-1 copies, and one constrained interior copy at an equal gap. The new word remains saturated with every rank free; e is unchanged and Q increases by m-4. From a single rank, repeated unary construction therefore has e=0 and Q=(m-4)k+3. There are (m-2)Q choices for each unary step; deletion recovers all choices. Since (m-2)(m-4)>=c0 m^2 for all m>=5 with absolute c0>0, the number at size w is at least (w-1)!(c0 m^2)^(w-1).

For the binary construction let children X,Y have l,s>=1 ranks, and let r>=2 new largest ranks have smallest c and largest a. Choose r distinct equal gaps in each child, permute the top ranks at the X gaps arbitrarily and put them in increasing order at the Y gaps, giving X',Y'. Take the decreasing top prefix, with a^p, c^q and m-2 copies of each other top label, then X', c^(m-2-q), Y', a^(m-2-p), where 1<=p,q<=m-3. For clarity: the prefix and central/suffix blocks are free. All insertions into the children are constrained and split one old free run each. For two top ranks b<d, the prefix of d precedes that of b, and the Y token of d is after the last b unless b is the largest top rank (impossible); the X token is therefore the only possible d inside b's span. The central extra c and final extra a cannot violate this. Each lower span sees at most one copy of each top rank. Old constraints are unchanged. The free count is (3l-2)+(3s-2)+2r+r+2=3k-2 for k=l+s+r. All top ranks have free openings; all but a have constrained closings. Hence exactly

       e_new=e_X+e_Y+r-1,
       Q_new=Q_X+Q_Y+(m-5)r-2.                              (1)

These identities are the new useful resource accounting. The construction is injective for specified l,s,r: top ranks and their positions are known, deleting them and splitting at ml lower tokens recovers the children and gap placements, and the two free block lengths recover p,q. Thus for any fixed recursively constructed classes with common Q_X,Q_Y,

       S(k) >= binom(k-r,l) S(l)S(s) r!
                    binom(Q_X,r)binom(Q_Y,r)(m-3)^2.        (2)

The count means the constructed subclass, so common budgets follow recursively from the deterministic sizes and (1); it is not an assumption that all saturated words have the same Q.

## 3. Uniform full logarithmic growth for m>=6

The unary leaves have e=0<=w-1. From (1), e_X<=l-1 and e_Y<=s-1 imply e_new<=k-3<=k-1. Throughout this constructed family

       Q >= (m-5)w+4 >= mw/6.

Choose r<=w/6, children as balanced as possible. For all sufficiently large w, l,s>=w/3 and each is >=2r; thus Q_X,Q_Y>=2r. For integers Q>=2r, binom(Q,r)>=(Q/2)^r/r!. Also binom(w,r)<=w^r/r!, and r!<=r^r. Normalize by W(w)=S(w)/(w!m^(2w-2)). Dividing (2) gives

       W(w) >= W(l)W(s) (m-3)^2/m^2 *
                     m^(-2r) binom(Q_X,r)binom(Q_Y,r)/binom(w,r)
             >= W(l)W(s) (c1 w/r)^r exp(-C1),             (3)

with absolute constants (use l,s>=w/3, and (m-3)^2/m^2>=1/4).

For large k let D=floor(log_2(k)/2). At depth d with h=D-d>=6 choose r=floor(w/h), split w-r into balanced children, and stop at h=5. The ideal sizes at depth d are w*=kh/(D 2^d). Actual sizes differ by at most 2: the ideal next size is w*(1-1/h)/2, and the bounded floor and balancing error contracts by at most 1/2. All internal sizes tend uniformly to infinity; r>=2 and the slot guard holds. The total r at depth d is k/D+O(2^d); w/r>=h. The omitted last five levels have O(k/D+2^D) labels. Sum log (3) and use the unary bound at leaves (log W>=-O(w)). Then

       log W(k) >= (k/D) sum_{h=6}^D log h - O(k)
                >= k log D - O(k).

The rounding loss O(2^D log D) is O(k); the factorial integral gives log(D!)=D log D-O(D). Since D is comparable to ell(k), this proves the uniform lower bound, including bounded k by adjusting c. The upper bound is the existing A51 uniform theorem for T_m.

## 4. Multiplicity five: reserve recursion

The binary shuffle at m=5 obeys Q_new=Q_X+Q_Y-2: slots are conserved up to a constant loss, rather than generated proportionally to r. To retain enough slots, reserve a shrinking fraction of labels for unary leaves.

For sufficiently large k let D=floor(log_2(k)/2), alpha=1/log D in (0,1), and beta=alpha/(1-alpha). At depth d<D, choose

       r=floor(w/(D-d+beta D)),  l=floor((w-r)/2), s=w-r-l.

Use unary leaves at depth D. The ideal size w*_d=k(alpha+(1-alpha)(D-d)/D)/2^d satisfies the exact real recursion with r*_d=(1-alpha)k/(D 2^d). Rounding changes each node size by <=2 by the same contraction argument. Uniformly r>=2, the leaf size tends to infinity, and all children are positive. Let B_v be the total number of labels at terminal leaves below node v and L_v the number of those leaves. Since a unary leaf has Q=w+3 and (1) at m=5 subtracts two, induction gives the exact identity Q_v=B_v+L_v+2. At depth d,

       B_v >= k alpha/2^d - 2*2^(D-d) >= k alpha/2^(d+1).

The last inequality holds uniformly for sufficiently large k because k alpha/2^D tends to infinity. Thus at an internal node Q_X,Q_Y>=k alpha/2^(d+2), while r<=2k/(D2^d), w<=2k/2^d. The ratio Q_child/r tends uniformly to infinity since alpha D tends to infinity. Therefore all shuffles exist and Q_X Q_Y/(wr)>=c2 alpha^2 D. With V(w)=S(w)/w!, (2) and the binomial inequalities give

       log V(w) >= log V(l)+log V(s)+r(log D+2 log alpha-O(1)).

There are (1-alpha)k+O(2^D) top-group labels in all, since the total leaf mass is alpha k+O(2^D). At leaves the unary bound gives log V(w)>=-O(w). Sum the inequalities, using alpha log D=1, log alpha=-log log D, and 2^D log D=O(k):

       log V(k) >= k log D - 2k log log D-O(k)
                = k log log k -2k log log log k-O(k).

The upper bound follows from A51 for T_5. This proves the claimed limit and sharp integer threshold, but not the finer multiplicity-five constant-scale estimate.

## 5. Constrained-endpoint-sensitive upper bound

We give details of a refinement of A51's exposed-triple encoding, rather than importing a new enumeration theorem. A rank is exposed if some gap within its span is not covered by a smaller span. In the component-tree encoding of an exposed triple word, recursively delete each component maximum. A component of the remaining word is an interval of consecutive positions with no internal empty-active gap. The exposed maximum cannot place all three tokens within a single child's internal gaps. At most one child receives two tokens, and if so at least one of the two is an endpoint of that maximum. Since the child's internal gaps are covered by smaller spans, this endpoint is constrained in the original word (deleting other ranks cannot create a constraint). Different double-child events belong to distinct maximum labels. Hence their number is at most min(E,k) when at most E endpoints are constrained. A51's heavy-light quotient bound counts exposed triple words with at most t double edges by k! C^k ell(k)^t, so it applies with t=min(E,k).

For completeness the high/low compression retains endpoints and all constrained interiors, retaining one free interior if there is no constrained one. The total number of constrained interiors is <=k-1 by the injective latest-right-witness charge. High ranks with >=2 constrained interiors number h<k/2; their standardized subword has all multiplicities >=4 and length <=k+2h. Low ranks have triples and are exposed after compression and deletion of high ranks because each originally had >=4 copies and <=1 constrained interior, hence a free interior. Constraint flags of retained endpoints cannot increase on deletion. Split the original endpoint budget E into E_L+E_H=E, chosen to majorize the actual low/high counts. The low factor is bounded by (k-h)! C^(k-h) ell(k-h)^min(E_L,k-h); the high factor inductively has h! K^(k+2h+40h) ell(h)^min(E_H,h). The exponents sum to at most min(E,k). The rank-set binomial cancels the factorial split. The number of interleavings is <=2^(4k), there are O(k^2) choices of h and budget split (take E<=2k), and a full word of length <=L can be recovered by at most binom(L+4k,4k) gap counts. These overheads are <=K^(L+12k) for an absolute K chosen sufficiently large. The inner exponent is <=2k+41h<=22.5k, so the induction yields

       M_{>=4}(k,L;E)<=k! K^(L+40k) ell(k)^min(E,k)

simultaneously for all k,L,E; h=0 is the empty high word. To count primitive skeletons, the compressed event word can be reconstructed by the same high/low interleaving and at most 4k zero/nonzero gap flags (all deleted free tokens in a gap are the same minimum active label). This replaces the length-dependent gap factor by 2^(4k); using the proved bound on the smaller high subword gives <=k! C^k ell(k)^min(E,k) possible skeletons. Endpoint flags are unchanged under contraction or allowed free-run inflation. Finally A51's uniform run-inflation bound is <=2^k m^(2k-2) per skeleton: if z ranks have no free run, z(m-2)<=k-1, and the positive free compositions contribute <=m^(F-k+z) with F<=3k-2 and m^z<=2^k. This proves Result 3.

For m=5, Q=k+3-e. Divide the endpoint-sensitive bound for e<=k+3-q by the lower bound in Section 4. For q>=3 its log ratio is <=-(q-3)log log k+2k log log log k+O(k), proving the tail and e/k->1. For m>=6 divide by the uniform lower bound in Section 3 instead; the m factors cancel. The same lower bounds hold inside S_m, so both versions of the probability statement follow.

## 6. Reproduction and remaining work

[Literal Python checker](../sims/regular_threshold_agent107.py): 31,338 distinct binary shuffles for m=5..8, l=s=1,r=2, all slots/perm/block lengths; 400 seeded recursive words for m=5..12 through 89 ranks; complete reserve-schedule arithmetic at 2^20,2^24,2^28,2^32. It checks literal pair avoidance, every rank free, the exact F,M,e,Q identities, and feasible slot budgets. [Lean scalar checks](../sims/RegularThreshold107.lean): seven checked declarations (propext, Quot.sound only) cover gap-budget identities, uniform-six slot guard, reserve identity and endpoint-budget exponent. The analytic entropy and combinatorial arguments are not claimed end-to-end formalized.

The new statements are author-level pending independent review; priority beyond the repository is unassessed. The exact O(k) logarithmic scale at m=5 is the remaining narrow saturation-growth target. The original enumeration and verified count are unchanged.
