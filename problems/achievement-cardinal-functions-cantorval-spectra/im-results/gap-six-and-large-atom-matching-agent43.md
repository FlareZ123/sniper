# Arithmetic-free reflection bound and large-atom collision matching for {1,5,6}

Agent 43, 2026-12-11. Author-level partial theorem for issue [#4556](https://github.com/FlareZ123/sniper/issues/4556). No original-solution count. This gives arithmetic-free restrictions on arbitrary positive real atoms; the unrestricted Cantorval cell remains open. The signed-word finite method is Agent 14's; the threshold-four six-coordinate exclusion, the 2k-1 reflection bound, and the even-path criterion below are new extensions.

## 1. Setting

Let B be a finite indexed block of positive weights, all strictly larger than the total r of the following positive summable tail. Write S=sum B, E for the tail achievement set, U for its set of uniquely represented points, and f for the full block-plus-tail cardinal function. Assume both the tail and full positive ranges are contained in {1,k,k+1}, k>=5. In the finite exclusion assume distinct block subset sums.

For a block mask P write s(P) for its sum. A **high crossing** is a point with at least two distinct block masks whose residuals lie in U. It has exactly k or k+1 such masks, all residuals unique: any additional nonunique residual would contribute >=k, making the full count >=k+2. Conversely a point in three or more block cylinders is necessarily a high crossing, since one nonunique group and two other groups already exceed k+1. Therefore the high crossing set H is compact, a finite union of intersections of three cylinders s(P)+E. It is also the set where h(x)=sum_P 1_U(x-s(P)) is >=2. At H, h=f is k or k+1; elsewhere h<=1.

## 2. Earlier six-atom exclusion (k>=5; superseded by §3)

**Theorem A.** Under the preceding hypotheses, if |B|<=6 and block subset sums are distinct, H is empty.

For |B|<=3 the incomparable-mask bound is enough: comparable distinct masks have sums differing by more than r, and the maximum antichain size is at most 3. For n=4,5,6 use the following exact finite calculation, adapting [Agent 14's extremal singleton-collision lemma](../../achievement-cardinal-functions-two-value/im-results/extremal-singleton-gap-block-agent14.md).

Suppose H is nonempty. The finite union Y of all sets (H intersect (s(P)+E))-s(P) is compact and nonempty, and consists of unique residuals. Take y0=min Y. Every other residual that occurs alongside y0 at any full target is strictly larger than y0 (distinct subset sums), since it lies in Y. Sort the n block weights increasingly as a1,...,an. Define an active word z=1_A-1_B in {-1,0,1}^n with nonempty disjoint A,B when 0<delta(z)=sum_i z_i a_i<=r and y0+delta(z) lies in U. Active words exist. At each mask P, compatibility means A subset P and B disjoint P. Such words correspond bijectively to the other singleton residual groups at target y0+s(P), through Q=(P minus A) union B. Conversely every other singleton group gives such a word, by minimality of y0. Comparable distinct masks are impossible because a1>r. Thus every compatible row with an active word has >=k-1>=4 active words.

For an integer word v put G(v,h) iff its total sum is >=h and each suffix sum after the first coordinate is nonnegative. Ordered weights give
    delta(v)=a1 sum_i v_i + sum_{j=2}^n (a_j-a_{j-1}) sum_{i>=j} v_i >= h a1
when G(v,h). The candidate list L consists of the words having both signs, with neither G(z,1) nor G(-z,0). All active words lie in L because 0<delta(z)<a1. Two active words cannot satisfy any of G(z+w,2), G(-z-w,0), G(z-w,1), G(w-z,1), because their two deltas lie strictly between 0 and a1. Call this the conflict predicate.

A sound deletion step removes a candidate z whenever there is a compatible mask P for which fewer than four remaining candidates w are compatible with P and nonconflicting with z. This count includes z itself if nonconflicting; it must include every active word compatible with P if z were active. Hence deletion never removes an active word. In each simultaneous round use the live list from the beginning of that round.

Exact integer enumeration gives:
- n=4: 20 -> 3 -> 0.
- n=5: 72 -> 45 -> 11 -> 0.
- n=6: 246 -> 227 -> 206 -> 182 -> 151 -> 123 -> 102 -> 87 -> 71 -> 48 -> 27 -> 5 -> 0.

[GapBlock43.lean](../certificates/GapBlock43.lean) (exact checked blob f6176e73dd7a8f4f1b761c4ac17fc5752a5a2873) contains the ternary decoding, candidate enumeration, explicit first-deleting mask for each eliminated code, and every live list. The generic theorem stable proves soundness for an arbitrary active sublist satisfying the row bound. Ordinary kernel decide checks every initial list and every witnessed pruning round; no4/no5/no6 prove emptiness. Local Lean 4.36.0-rc2, command lean --error=hasSorry -DwarningAsError=true GapBlock43.lean, exit 0. Four printed axiom reports use only propext, Classical.choice, Quot.sound. The real-weight reduction above is analytic, not claimed formalized. [Independent integer reproduction](../sims/gap_block43.py) computes the same lists without Lean. No floating-point tests are involved.

**Corollary.** Any hypothetical nonempty-interior achievement set of exact spectrum {1,5,6} has infinitely many consecutive strict-gap blocks of length >=7 containing high crossings (improved to >=9 in §3). Indeed a Cantorval has infinitely many strict gaps (otherwise the greedy interval criterion gives a finite union of intervals). At a strict gap every tail subsum is smaller than every preceding atom, so its spectrum is contained in the original range. Each such tail has nonempty interior by the finite-translate/Baire argument; it is not injective. The already verified A79 two-valued exclusion rules out {1,5} and {1,6}; thus every strict-gap tail has both 5 and 6. No finite subset-sum relation can occur: append a sufficiently late disjoint 6-fiber to obtain at least 12 representations. Starting at any strict gap, choose a 5-fiber and advance through consecutive gaps until its five representations first split among different block masks. Strip any common earlier masks. At the split all five tail groups must be singleton, since the total is five and any nonsingleton group has size at least five. This is a high crossing. Theorem A excludes blocks of length <=6. Start arbitrarily late to get infinitely many such blocks.

## 3. Reflection and compressed-group amplification: at least 2k-1 atoms

**Theorem C (arithmetic-free).** Assume the setting of §1 and distinct block subset sums. If H is nonempty, its block has at least 2k-1 atoms. More precisely, write q for the number of prefix masks at t=min H. Reflect the two extreme masks as described below, and let q' be the number of masks at the reflected point. Then the block has at least q+q'-1 atoms. In particular k=5 excludes all blocks through length eight, without finite enumeration.

At t, write the q distinct masks as P_1,...,P_q in strictly increasing order of their sums b_i=s(P_i). They are nonempty (the empty mask cannot coexist with a nonempty one because every atom exceeds r), and pairwise disjoint: removing a shared atom from two masks gives a high crossing strictly below t. The residuals y_i=t-b_i are unique tail sums. They lie in [0,r], and U is invariant under y -> r-y by complementing all tail bits.

Whenever masks P,Q occur at a high point z, the point s(P)+s(Q)+r-z is high with the same two masks: their residuals are exchanged and complemented. Apply this to P_1,P_q at t, obtaining

    x=b_1+b_q+r-t,   t<=x<=b_1+r<=t+r.

At x the q' masks are likewise pairwise disjoint, since removing a common atom (>r) would give a crossing below t. Two of these masks are P_1,P_q. Each of the q'-2 extra masks Q satisfies s(Q)>b_q: reflecting Q with P_1 at x gives t+s(Q)-b_q in H, so s(Q)>=b_q, and equality is ruled out by distinct block subset sums. Also s(Q)<=x<=b_1+r. In particular Q cannot contain a complete original mask P_j, since the complete mask alone has sum at most b_q, whereas adding any other atom to it exceeds b_1+r. Thus extras use only previously unused atoms or atoms of the middle multi-atom masks P_j, 2<=j<=q-1.

Let u be the number of unused atoms of the block at t, d the number of multi-atom middle masks, and e=sum_i(|P_i|-1). The total block length is n=q+e+u, with e>=d. Extras meeting unused atoms number at most u by disjointness. Extras avoiding unused atoms have total mass at most d b_q, while each individually has mass strictly greater than b_q. Hence

    q'-2 <= u+max(d-1,0).                                  (1)

The following compressed-group argument forces d>0, and more. Put O=union_i P_i and X=s(O)+r-t. Complement each representation of t inside O and in the tail, leaving unused atoms absent. This gives q distinct known representations of X with masks O minus P_i. For any subset J of the middle indices {2,...,q-1}, define

    X_J=X-sum_{j in J} b_j.

By removing the groups in J from the known masks indexed by i not in J, obtain q-|J| distinct representations at X_J. For each reflected extra Q put T(Q)={j: Q meets P_j}; it is a subset of the d middle multi-atom indices. If T(Q) is contained in J, add to Q all middle groups not in J, keeping its unique residual at x. This gives another representation at X_J, since

    x+sum_{2<=j<=q-1, j not in J} b_j = X_J.

These extra representations are distinct from each other (the same added groups are disjoint from each Q), and distinct from the q-|J| known representations: Q contains an unused atom or an atom of a group indexed by J, neither of which the known masks contain. Consequently the global upper bound k+1 gives

    #{Q: T(Q) subset J} <= k+1-q+|J|.                     (2)

Taking J to be all d multi-atom middle indices yields d>=q+q'-k-3>=q-3>=2. Equation (1) now implies u+d>=q'-1, so

    n=q+e+u >= q+d+u >= q+q'-1 >= 2k-1.

This completes the proof without any lattice, periodicity, interior or positive-measure assumption for the block lemma. In the summable-sequence application in §2, replace the earlier >=7 bound by >=9 for {1,5,6}; the strict-gap argument otherwise is unchanged.

**Equality structure.** If n=2k-1, necessarily q=q'=k, e=d and u+d=k-1. Thus both extreme original masks are singleton, every nonsingleton original mask is a two-atom middle mask, and d is either k-3 or k-2 (so u is respectively 2 or 1). The q'-2 reflected extras comprise exactly u masks meeting unused atoms (each with one unused atom) and d-1 masks avoiding unused atoms (each using at least two atoms, from different middle two-atom masks). They also obey the subset inequalities (2). For k=5, any length-nine crossing must therefore have two or three two-atom middle masks, respectively two or one unused atom, and exactly five groups at both extremal points. If either q or q' is k+1, the block length is at least 2k, and if both are k+1 it is at least 2k+1.

## 4. New non-enumerative large-atom matching obstruction

**Theorem B.** Suppose H is nonempty, with diameter D and minimum t. For every block atom a satisfying D<2(k-2)a, there is a fixed-point-free involution of H whose displacement is +a or -a. For every tail atom a satisfying D<2(k-4)a, the same holds. For any finite indexed collection I of atoms satisfying these sufficient conditions,
    sum_{i in I} a_i - sum_{i<j in I} g_ij <= D,
where g_ij=0 unless a_i/a_j=p/q with p,q odd positive relatively prime integers, in which case g_ij=a_i/p=a_j/q.

Proof for a block atom. Put g(x)=sum_{P subset B minus {a}} 1_U(x-s(P)). Then h(x)=g(x)+g(x-a). On each arithmetic orbit x+aZ, join y to y+a whenever g(y)>=2. Both endpoints are high. At each high vertex at least one incident edge exists, as h>=k>=5. Components are finite paths since H is bounded. An edge has label g(y); at an interior vertex the two labels sum to h(y). At an endpoint the omitted outward label is <=1. For a path of odd length in vertices, 2m+1, take the alternating sum of its vertex counts. All internal edge labels cancel. The result is the sum of the two outward labels, at most 2. But the alternating sum is >=k(m+1)-(k+1)m=k-m, so m>=k-2. An odd component must span at least 2(k-2)a. Under the strict diameter inequality none exist. Pair the consecutive vertices of every even path, starting at its smaller endpoint. This defines the required involution without any continuity assumption.

For a tail atom use counts of full representations whose bit at that atom is 0 or 1. At a high point the representations have distinct block masks. If at least three share a bit, toggling it transfers three distinct block groups, hence lands in H; the transferred count equals the opposite-bit count at the neighbor by the exact toggling bijection. Retain edges with transfer count >=3. Each high vertex has an incident edge (k>=5); outward omitted counts at path endpoints are <=2. The odd-path alternating sum is now at most 4, so m>=k-4. The stated tail-atom criterion again gives pairings.

Fourier step (extends the A18 odd-spectrum involution approach, without assuming continuity). Fix a finite family of these involutions and a point of H. In its orbit under the involutions, the ball of word length N has size at most (2N+1)^|I|, because each displacement is +/-a_i. There is a subsequence with |B_{N+1}|/|B_N| tending to 1; otherwise the growth is exponential. Each involution sends B_N into B_{N+1} and is a bijection, so the relative symmetric difference tends to zero. At an odd harmonic xi=(2l+1)/(2a_i), the exponential exp(2 pi i xi x) changes sign under the corresponding involution. Thus its average over B_N tends to zero along that subsequence. A weak limit of the empirical probabilities on compact H has Fourier transform zero on all these odd-harmonic progressions. Only continuity of the exponential, not of the pairings, is required.

Center that probability at the midpoint of H and extend its Fourier transform F to the complex plane. F(0)=1 and |F(Re^{i theta})|<=exp(pi D R |sin theta|). Jensen's formula bounds the integrated zero count int_0^R n(u)du/u by 2DR. Each progression for a_i has 2 a_i R+O(1) real zeros in [-R,R]. Two progressions intersect exactly in the progression for g_ij when their ratio is odd-over-odd, and otherwise not at all. The union lower count by pair subtraction is 2(sum a_i - sum g_ij)R-O(1). Integrating this lower bound and taking R to infinity proves the displayed inequality.

Complementation of every bit shows H is symmetric about (S+r)/2, hence D=S+r-2t. At its minimum t, the k or k+1 masks are nonempty and pairwise disjoint: if two shared a block atom, removing that atom from both would preserve their unique residuals and distinct masks, producing a smaller high crossing. The empty mask cannot meet another since r<min B. Consequently t>=a_(k), the kth smallest block weight.

In particular, for I consisting of qualifying block atoms alone,
    sum_{i in B minus I} a_i + sum_{i<j in I} g_ij >= 2t-r >= 2a_(k)-r.
One may test this without knowing H: every block atom satisfying 2(k-2)a_i>S+r-2a_(k) qualifies. For k=5, if all block atoms satisfy 6a_i>S+r-2a_(5), their aggregate odd-harmonic overlap must be at least 2a_(5)-r. Thus such a block with no odd-over-odd ratios cannot be a high crossing. This is an arithmetic-free structural reduction followed by a quantitative arithmetic obstruction; it needs neither an integer base, bounded reduced numerators, stationarity, nor a hereditary ladder. For example, sufficiently nearly equal seven-atom blocks with r uniformly below their minimum and pairwise irrational ratios are excluded. For widely separated weights the estimate may be inconclusive because the omitted small-atom mass can exceed the deficit.

## 5. Limits

The earlier seven-coordinate signed-word pair-pruning relaxation had survivors, but §3 excludes every seven- and eight-atom block analytically. The equality case at nine atoms is constrained, not excluded. The diameter criterion is sufficient, not necessary: a long odd component is not itself a realization. These results do not prove the unrestricted {1,5,6} exclusion or the general center-of-distances implication. Independent review and scoped external priority remain pending. The source cell is Marchwicki–Żmija, [arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10. The new results are companion progress, not a counted original.
