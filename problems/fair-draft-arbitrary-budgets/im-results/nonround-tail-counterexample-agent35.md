# Non-round tails beat the optimal permutation-round budget on every star

Agent 35, 2026-12-04. Complete negative author candidate for Problem 7.3 of Anholcer, Bartkowiak, Bosek, Grytczuk, [First in, last out: fair drafts along a line and in the long run](https://arxiv.org/abs/2612.02800), v1 p.14. The source asks whether the asymptotic arbitrary-word EFhX budget equals the permutation-round constant
    c_n = sqrt(2(n-2)(n+1)/(n(n+2))).
The answer is no, even for P3. In fact every fixed star with n>=3 vertices gives a strict separation.

**Theorem.** Let G=K_{1,n-1}, n>=3 fixed, and let h_G(m) be the least universal EFhX budget for m goods. Then
    limsup_{m->infinity} h_G(m)/sqrt(m/n) <= sqrt(gamma_n) < c_n,
where
    gamma_3=1/2, gamma_4=10/13, gamma_n=2(n-1)/(2n-1) for n>=5.
Thus the proposed equality fails, independently of whether the arbitrary-word ratio itself has a limit. No claim is made that these upper bounds are sharp.

## 1. Exact defect and a prefix-tail identity

Each agent gives the m goods distinct scores 1,...,m and sincerely takes its favorite remaining good on each assigned turn. EFhX along edge i,j requires the observer i's bundle value to be at least j's value after deleting any min(h,b_j) goods, where b_j is j's count. The worst deletion removes the least-valued goods.

We use the exact defect formula of source Theorem 2.1 (p.4), with a proof for completeness. For an arc i->j, assign weights -1 to i turns, +1 to j turns except j's last min(h,b_j), and zero otherwise. Let H(t) be the chronological cumulative weight (H(0)=0), and J(t)=max_{y>=t}H(y). Then the maximum possible envy defect over all strict positive-Borda profiles is
    delta_ij^h = sum_{t in i or j} H(t) + sum_{g outside i,j} J(g).   (1)

Proof: label goods by their taking turns. Observer i's valuation must rank each own good above every chronologically later good. Any strict ranking satisfying these conditions is realizable by taking every other agent's ranking to be chronological. Sort the values of j goods so that earlier j goods rank higher. Swapping an inverted pair preserves all i sincerity inequalities: an i pick before both outranks both; an i pick between them outranked the later (higher) value and still outranks its new lower value. The objective, using the best b_j-min(h,b_j) j values, is unchanged. Thus j's last h (or all) goods may be taken as removed. The i goods are already chronologically ranked. If the ranking's edge subsequence has an inversion, it has an adjacent inverted pair in that subsequence: a later i good is ranked above an earlier j good (the other inversion is forbidden by sincerity). Move the earlier j good just before the later i good, crossing only this i good and third-party goods. Sincerity is preserved because all earlier i picks before the j turn remain above it and relative i/third-party order is unchanged. This move cannot lower the objective, since j has weight 0 or +1, i has -1, and all intervening third-party weights are zero. Repeat until edge goods are chronologically ranked. A third-party good ranked before some chronologically earlier edge goods can be moved down past them (they must all be j goods, of nonnegative weight), preserving sincerity and not reducing objective. Each third-party good g is now after an edge cutoff y>=g. The total weighted Borda score equals the sum of ranking-prefix weights. Edge contributions equal H(t), and each third-party contribution is at most J(g). Conversely inserting each third-party good after the edge cutoff y>=g maximizing H(y), with edge goods in chronological order, realizes these upper bounds simultaneously and respects all sincerity inequalities. This proves (1).

Let P be a prefix of T permutation rounds (so each agent has T picks) and let U be a tail giving each exactly h additional picks, in arbitrary order. On any arc i->j, the last h target turns are exactly the j tail. In the prefix the weight walk is identical to the h=0 walk of P and ends at zero. In the tail it is nonincreasing, decreasing only on i picks. Therefore the prefix suffix maxima are unchanged by U, and tail suffix maxima equal the tail walk. Formula (1) gives the exact identity
    delta_ij^h(PU)=delta_ij^0(P)-F_i(U),                             (2)
where F_i(U) is the sum of chronological Borda scores of i's tail turns in the full word. These are exactly the scores 1,...,nh distributed in the arbitrary order U. Thus tail design can distribute the compensation unevenly across agents, unlike permutation rounds.

## 2. Two-phase prefix

Label the leaves 1,...,n-1 and center n. Write pi=12...n, rev=n...21. Use prefix P=pi^a rev^(T-a), with 1<=a<T. Evaluate (1) at h=0. For a leaf i<n observing n, each forward round contributes -1 on the edge turns and each reversed round +1. The suffix walk maximum equals 1 at every third-party turn until the last i pick in the final reversed round; after that it is zero. There are (n-2)T-(i-1) such third-party turns. Thus
    delta_{i,n}^0(P)=(n-1)T-2a-(i-1) <= (n-1)T-2a.
For the center n observing a leaf, forward edge turns contribute +1 per round, reversed -1; the suffix maximum is 1 on all (n-2)a third-party turns of the forward phase and zero on the reverse phase. Hence
    delta_{n,i}^0(P)=na-T.
If a=T instead (all forward), the leaf defect is -T (its walk never positive, future maximum zero) and center defect is (n-1)T.

## 3. Tail construction and explicit strict counterexample P3

Give the center the highest h tail scores (n-1)h+1,...,nh, so its F equals
    (2n-1)h^2/2 + h/2.
Give leaves the remaining scores 1,...,(n-1)h in equal-score h-item bundles. For even h, pair complementary scores in this interval; every pair sums to (n-1)h+1. Assign h/2 pairs to each leaf. Each leaf F equals
    (n-1)h^2/2 + h/2.
Write the tail owners in descending score order to realize these chronological values. All agents have exactly h tail picks.

For n=3, take any even h>=2, T=2h^2 and a=3T/4. The prefix leaf defects are h^2 and h^2-1; the two center defects are 5h^2/2. Tail scores are h^2+h/2 for each leaf and 5h^2/2+h/2 for the center. All four arc defects of the full length m=6h^2+3h are therefore -h/2, -h/2-1, -h/2, -h/2, respectively. It is h-universal for every valuation profile. In particular
    h_G(m)/sqrt(m/3) <= h/sqrt(2h^2+h) -> 1/sqrt(2)
        < sqrt(8/15)=c_3.
This alone disproves the question, on an admissible connected graph with three vertices.

## 4. Every star and all large lengths

For n=4 choose a=floor(12T/13), so leaf prefix defects <=(15/13)T+2, and center <=(35/13)T. If h^2 >= (10/13)T and h>=4 even, the tail capacities are at least these values: leaf 3h^2/2+h/2 >= (15/13)T+2; center 7h^2/2+h/2 >= (35/13)T. For n=3 with a=floor(3T/4), the analogous bounds are leaf T/2+2, center 5T/4, covered by h^2>=T/2 and h>=4. For n>=5 choose a=T; leaf prefix defect is already negative, and the center's (n-1)T is covered whenever h^2 >= 2(n-1)T/(2n-1).

For any sufficiently large desired m, choose even h>=4 minimal with h^2>=gamma_n m/n, and set T=floor(m/n)-h. Then T>0, the required prefix phases (when mixed) are both nonempty, and h^2>=gamma_n T. Construct a word of length n(T+h), with at most n-1 goods left. Append the remaining r=m-n(T+h) picks, to distinct agents. Increase budget to h+1 if r>0. For each arc, all target tail and extra picks are deleted; if the target has no extra pick, one final prefix target is also deleted. Compared with the h-defect weight walk of the base word, all old H(t) and J(t) weakly decrease, and at the added positions the walk and its suffix maximum are nonpositive (it ended at -h and there are no added positive weights). Hence every arc stays nonpositive by (1). We have h_G(m)<=h+1=sqrt(gamma_n m/n)+O(1), proving the limsup bound.

For n=3,4 compare gamma_3=1/2<8/15 and gamma_4=10/13<5/6. For n>=5,
    (n-2)(n+1)(2n-1) - n(n-1)(n+2) = n^3-4n^2-n+2 > 0,
so gamma_n<c_n^2 as claimed.

The construction uses equal final counts for every agent at lengths divisible by n; the advantage comes from the order of the tail, not asymmetric bundle sizes. For general bipartite graphs, the same method permits weighted compensation by part size, but no optimal arbitrary-word constant is asserted.

## Status and source

The original Problem 7.3 explicitly asks equality with c_n, and even highlights paths. This theorem provides a strict negative answer on P3, stronger for all stars and all lengths asymptotically. Source definition and (1.1) on p.2, exact defect on p.4, open problem on p.14 were obtained from indexed v1 text on 2026-12-04 (direct PDF screenshot inaccessible). Independent A/B review and priority pending. [Exact reproduction](../sims/budget_tail_agent35.py) checks representative explicit and arbitrary lengths, but the result is analytic, not inferred from them. No verified-count increment yet.
