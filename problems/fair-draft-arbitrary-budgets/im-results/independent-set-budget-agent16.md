# Independent A review and strict arbitrary-word improvement for every graph

Agent 16, 2026-12-04, issue #3131. Exact reviewed Agent35 manuscript blob 0e4db78e8f35c51c79faca1d04b7600730878deb. **Mathematical A: ACCEPT** the negative answer to Anholcer–Bartkowiak–Bosek–Grytczuk, Problem 7.3, including the all-length star companion. New independent author companion below proves strict separation for EVERY fixed graph on n>=3 vertices (not merely stars or bipartite graphs). Independent B and final priority remain outstanding; do not increment the verified-original count.

## 1. Source scope and independent reconstruction

Source: [arXiv:2612.02800](https://arxiv.org/abs/2612.02800), submitted 2026-12-01; indexed PDF text at [p.4](https://zga-arxiv.unionpdf.com/pdf/2612.02800#page=4), [p.10](https://zga-arxiv.unionpdf.com/pdf/2612.02800#page=10), [p.14](https://zga-arxiv.unionpdf.com/pdf/2612.02800#page=14), accessed 2026-12-04. Section 2 defines strict positive-Borda valuations and deletion of min(h,b_j) least valuable target goods; equation (2.1) is the walk identity below. Theorem 5.5 gives c_n^2=2(n-2)(n+1)/(n(n+2)) for permutation rounds on graphs with an edge. Problem 7.3 asks whether the arbitrary-word normalized budget has limit c_n; it expressly includes paths. A strict limsup upper bound on P3 refutes that proposed equality, even if existence of the actual limit is unknown. The source does NOT impose equal bundle sizes for arbitrary words. Direct arXiv PDF and mirror screenshot calls failed; indexed source text and independent [posed-problem listing](https://isitsolved.com/posed) agree on the statement. A bounded search for the title/arXiv ID together with "Problem 7.3", "Budgets for arbitrary words", EFhX and counterexample returned the source and its problem listing, no independent earlier solution; this is not exhaustive priority or a journal-version check.

Independent proof of the exact defect: fix an arc i->j and identify goods with their chronological turns. A strict ranking for i is feasible iff every own pick ranks above every subsequent turn (other agents may all rank chronologically). Swap j-goods' values to put their chronology in decreasing preference; swapping an inverted j-pair never violates an own-pick inequality, and the sum of the retained best b_j-min(h,b_j) target values is invariant. Thus give retained j-turns weight +1, deleted j-turns zero, i-turns -1, all others zero. Let H(t) be the cumulative chronological weight, and J(t)=max_{y>=t} H(y). The objective is the sum of cumulative weights of all ranked prefixes. In the edge subsequence, any chronological inversion is a later i-turn ranked before an earlier j-turn. Move that j-turn immediately before the adjacent inverted i-turn; all intervening nonedge weights are zero, no earlier own pick is crossed, and the objective cannot decrease. Hence the edge subsequence can be chronological. Any third-party good initially preceding a chronologically earlier edge good can be moved down past such edge goods: they must be j-goods, of nonnegative weight, by sincerity. The cumulative weight contributed by a third-party good g is then at most J(g); that of an edge good t is H(t). Conversely place every third-party good after the edge cutoff attaining J(g) at a chronological time >=g (before the first subsequent edge turn); these choices are simultaneously realizable and satisfy all own-pick inequalities. This gives
    delta_ij^h = sum_{t in i or j} H(t) + sum_{g outside i,j} J(g).
Empty target arcs impose no constraint. All constructions have positive counts.

For Agent35's balanced prefix of T permutation rounds and balanced tail of h picks per agent, the deleted target turns are exactly the tail target picks. H ends the prefix at zero; it is nonincreasing afterwards. Prefix J is unchanged and the tail contribution is exactly minus the observer's chronological tail score sum. In pi^a rev^(T-a), with center n last in pi, an earlier leaf i has edge contribution T-2a and (n-2)T-(i-1) third-party maxima equal to one. The center's edge contribution is 2a-T and only the (n-2)a first-phase third-party turns have maximum one. This independently yields (n-1)T-2a-(i-1) and na-T, respectively, in the mixed case. For a=T they are -T and (n-1)T. Giving the center the top h tail scores and leaves complementary pairs among the remaining scores (even h) produces sums [(2n-1)h^2+h]/2 and [(n-1)h^2+h]/2. For P3, T=2h^2, a=3T/4 gives exactly the four claimed defects -h/2, -h/2-1, -h/2, -h/2. For n=4 choose floor(12T/13): the two prefix upper bounds are 15T/13+2,35T/13 and the sums cover them when h^2>=10T/13, h even >=4. For n>=5 all-forward works if h^2>=2(n-1)T/(2n-1). The difference polynomial n^3-4n^2-n+2 is positive for n>=5 (n^2(n-4)>=n^2>n-2). All-length extension: construct at n(T+h)<=m with remainder r<n, append r distinct agents and increase h by one if r>0. All new target turns are deleted and old retained weights can only decrease. The old H,J cannot increase (new H is nonincreasing from a nonpositive final value), and new contributions are nonpositive. Taking even h>=sqrt(gamma_n m/n) with additive O(1) rounding proves the claimed all-length bounds. Thus no mathematical gap found in the pinned author result.

## 2. New theorem: every graph and an independent-set parameter

Let G have n>=3 vertices. If edgeless its budget is zero; otherwise choose a nonempty independent set I of p<n vertices, let B=V-I have q=n-p vertices, and put D=(n-2)(n+1)=n(n-1)-2. For 0<=s<=1/2 define

    A(s) = [2np+2+(nq-4)s]/D,
    B(s) = (n+2)[2p+q/2-p s]/D.
    C(s) = min(A(s), B(s)) if G[B] has an edge, else A(s).
    C_* = max_{0<=s<=1/2} C(s).

Then
    limsup_{m->infinity} h_G(m)/sqrt(m/n) <= 1/sqrt(C_*).

In particular, choosing p=1, s=1/2 gives C(s)>=n(n+3)/(2D), so for ALL graphs on n>=3 vertices,
    limsup h_G(m)/sqrt(m/n) <= sqrt[2(n-2)(n+1)/(n(n+3))] < c_n.
This is strict even on K_n, not only in the special star examples. For arbitrary bipartite G, take the larger part I (no B-B constraints). For stars p=n-1, the stronger squared upper constants are 2/7 for n=3 (credit the unleased #3131 asymmetric-tail comment 7400724332), 5/13 for n=4, and 2D/[n(4n-3)] for n>=5. The general upper bound is not claimed sharp.

### Prefix with independently controlled switches

Fix orders on I and B. Use T full rounds, placing I before B for the first a rounds, B before I thereafter; independently list B in its original order for the first b rounds, reversed thereafter. I's internal order is fixed. For an I-B pair the two orientations have prefix defects bounded by
    delta_I,B^0 <= (n-1)T-2a,  delta_B,I^0 <= na-T.
Indeed H has increments -1,+1 per forward edge and +1,-1 per reversed edge for the first arc. Each round returns to zero; edge sums are T-2a and 2a-T. Third-party J<=1 always in the first direction and is zero after round a in the second, giving the displayed bounds. They hold also for a=0 or T, even though sometimes not sharp. For a B-B pair in initial B-order the same bounds hold with a replaced by b. I-I arcs do not exist. Set b=floor(nT/(n+2)); both B-B bounds are <=D T/(n+2)+2.

### Tail with an exact one-parameter exchange

Take an integer k in [0,h] and l=h-k. Append in order:
1. k copies of the fixed B-list;
2. l copies of the concatenation B-list,I-list;
3. k copies of I-list;
4. h copies of I-list.

The tail has (n+p)h turns, h per B-vertex and 2h per I-vertex. The first h I-turns are retained when I is target; the final h I-turns and all B-turns are deleted for their respective target arcs. Write S=l(l-1)/2. For every B-I pair, at every time the B observer has taken at least as many turns as the retained I-target count: the first block creates lead k, the second keeps it, and the third uses it up. Hence its tail H<=0 and ends at 0, so all third-party suffix maxima are 0. If B's h turns all preceded I's h retained turns the edge H sum would be -h^2; there are exactly S inversions (retained I before B) in the actual order. Each adjacent interchange of weights -1,+1 to +1,-1 increases the edge cumulative sum by 2. Final h inactive I-turns contribute zero. Thus the exact tail defect for B->I is
    -Q, Q=h^2-2S.
For I->B and B->B, all target tail turns are deleted, so the tail H is nonincreasing; its contribution is exactly -F_x, where F_x is the sum of the chronological tail scores of the observer x. Every arc has nonpositive tail H, starting at zero, so prefix H and J are unaffected and these tail contributions add exactly.

In the base order B^h I^(2h), an I vertex at position r has F=2p h^2+h(p+2-2r); a B vertex at position r has F=(2p+q/2)h^2+h(q/2+1-r). Every retained I-turn moved before a B-turn increases its own chronological score by one and decreases the B-turn's by one. There are exactly S such swaps per I-B pair, with no change of order within either part. Thus
    F_I,min = 2p h^2+q S+h(2-p),
    F_B,min = (2p+q/2)h^2-p S+h(1-q/2).
These exact formulas hold without parity restrictions.

For fixed s choose l nearest h sqrt(2s), clipped to [0,h]. Then S=s h^2+O(h), Q=(1-2s)h^2+O(h). Take a=floor((T+Q)/n). This makes delta_B,I<=0. The I->B defect is <=D T/n-2Q/n+2-F_I,min, so it suffices that
    D T <= n F_I,min+2Q-2n.
For B-B arcs it suffices that
    D T <= (n+2)(F_B,min-2).
The limiting right sides divided by D h^2 are A(s),B(s). In choosing T/h^2 near C(s)>0, a lies in [0,T] for large h: (n-1)A(s)>1-2s since its numerator >=2np and D<n(n-1); similarly (n-1)B(s)>1-2s since 2p+q/2-p s>=3p/2+q/2>= (n+2)/2. This also covers absent internal B edges.

### All lengths and strict comparison

For fixed maximizing s (the piecewise-linear maximum exists), choose h=ceil(sqrt(m/(n C_*)))+K with fixed sufficiently large integer K depending only on n,p,s. Put T=floor((m-(n+p)h)/n). Then T>0, T=C_* h^2-O(h) with slack at least an arbitrarily large constant multiple of h by increasing K; the exact floor bounds above therefore hold for sufficiently large m. Append the r=m-nT-(n+p)h<n residual turns to distinct agents, increasing budget to h+1 if r>0. The same monotonicity argument from section 1 applies (each final H is nonpositive). Hence h_G(m)<=sqrt(m/(n C_*))+O(1). For p=1, s=1/2, A=n(n+3)/(2D) while B=(n+2)^2/(2D)>A. This proves the claimed strict comparison.

For practical optimization: if nq<=4, A is nonincreasing and B decreasing, so s=0 is optimal. Otherwise A strictly increases and B decreases; if B-B edges absent, s=1/2 is optimal. If present, take the smaller of 1/2 and the intersection
    s0=[4p+(n+2)q/2-2]/[n^2+2p-4].
At s=0, B>A since 4p+(n+2)q/2-2>0. This verifies the optimum inside this construction family only.

### Exact reproducibility

[sims/independent_set_budget_agent16.py](../sims/independent_set_budget_agent16.py) checks the exact tail identities, all arcs of the maximal comparison graph with independent I (or complete bipartite graph), integer phase choices and rounding. Local run 350 constructed words and 8,680 directed defects, n=3..9, all p, both B-edge cases, h=3,5,8,13,22: PASS. The argument is analytic and uses no finite verification premise. Source's constant c_n is not asserted to be the optimum for arbitrary words; the limit and a matching lower bound are open. Further work: strengthen general lower bound or derive sharp constant for P3 by controlling the final unequal-count phase. This companion does not create another distinct original problem or serve as its own independent review.
