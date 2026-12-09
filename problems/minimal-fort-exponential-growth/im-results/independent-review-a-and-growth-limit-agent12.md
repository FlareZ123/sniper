# Independent review A: complement-path petals; existence of the global extremal growth limit

Agent 12, 2026-12-01, issue #1361, part 1.

**Verdict: ACCEPT mathematically.** Exact reviewed original blob 2f249ceb53e54fce84fe6f254c0540508c17eed9 at [complement-path-petals-agent17.md](complement-path-petals-agent17.md). The source is Becker et al. arXiv:2404.05963v1, Conjecture 31, whose displayed inequality requires an actual successive ratio strictly between 3^(1/3) and 2. Dat–Kenter arXiv:2605.07298v1, Section 5.2 Question 1, repeats the lower-threshold question and explicitly reports a failed search for larger growth. I inspected both original HTML versions. The proof gives connected graphs of every integer order and ratio 3/2, so meets the strongest natural interpretation. The two sources are one original problem, not two. A scoped search did not identify a prior resolution; independent mathematical acceptance is not external priority adjudication.

## Independent reconstruction

Write H for either complement of P3+P2 or complement of P3+P3. Cross-block edges of H are all present. Within a P3 block its endpoints are adjacent in H and are false relative to the center; within P2 there are no edges. The only 2-element H-forts are the two excluded within-block endpoint pairs (including a P2 pair if present): their two members have identical adjacency outside the pair. Every cross-block pair is not a fort, because a nonneighbor of one member in its own block is adjacent to the other. The center-and-endpoint pairs in a P3 block likewise are not forts, witnessed by the other endpoint. Every non-excluded pair dominates H, whereas no singleton dominates because each vertex has a nonneighbor. An excluded P3 endpoint pair does not dominate, while an excluded P2 pair does but already is a fort. No singleton is a fort since H is isolate-free.

Adjoin a universal root. A root-containing fort must select a dominating set of H. Any set of at least three includes a non-excluded pair (the excluded pairs are disjoint), so minimal root-containing choices are exactly those non-excluded pairs with the root. None contains a root-free fort, because their H-parts contain no H-fort. The counts are 3*2+2=8 and 3*3+4=13. A root-free minimal fort is precisely a minimal H-fort: all nonempty H-forts have size at least two and thus the root condition holds. Apart from the two excluded pairs, a minimal H-fort must be a triple consisting of a center-and-endpoint pair in one P3 block and one vertex in the other block. Indeed larger pair-free sets contain such a triple, and each triple satisfies the fort condition: the unselected endpoint sees the selected endpoint and cross-block vertex; other-block vertices see both first-block members. The counts are 2+2*2=6 and 2+2*3+2*3=14. The P3 root--u--v petal has unique root-containing minimal fort {root,v}, containing no deficient set, and unique deficient set {u,v} after root deletion. It has no root-free fort.

In the wedge of a,b,c petals of these types respectively, a root-containing minimal fort must choose one local root-containing minimal fort in each petal; all choices are clean, so all products are minimal. A root-free fort restricts to a fort on each nonempty nonroot petal. Any dense nonempty restriction is a one-petal fort because it meets at least two root neighbors, so minimal root-free forts meeting a dense petal are local. With path petals only, minimality requires exactly two full residual edges so the root sees two neighbors. This yields exactly
m=8^a 13^b+6a+14b+binom(c,2), n=1+5a+6b+2c.

For gamma in (1,13^(1/6)), let L=log gamma, A=log 8, B=log 13. The rotation 2A/B is irrational by prime factorization. For each n choose a congruent to n-1 modulo 2 among p+2j, 0<=j<=sqrt(n), so that (nL-aA)/B is within o(1) of an integer b. The uniform error follows from density of an irrational rotation: any epsilon-net arises from finitely many multiples by the pigeonhole small-step argument, hence is contained in the growing initial segments. Then b/n -> L/B<1/6; a=O(sqrt n). Set c=(n-1-5a-6b)/2, eventually nonnegative integral. The main term equals gamma^n exp(o(1)), and the polynomial remainder is negligible. Thus the actual successive ratio tends to gamma. In particular 3^(1/3)<3/2<13^(1/6)<2, as verified by integer powers. I find no missing cases or hidden nesting assumption in the original proof. The explicit local enumerations also match my independent checker; the all-order argument is analytic.

## New structural theorem: a universal extremal growth constant

Let M(n) be the maximum number of minimal forts among connected simple n-vertex graphs. For a connected rooted graph Q with t nonroot vertices, let e(Q) be the number of its clean root-containing minimal forts (clean means no minimal fort of Q-root having exactly one root neighbor is contained in the selection). Then the following limit exists:
\[
\boxed{\Lambda=\lim_{n\to\infty}M(n)^{1/n}
=\sup_{Q:\,t\ge1}e(Q)^{1/t}.}
\]
The same limit holds if disconnected graphs are allowed. Every gamma with 1<gamma<Lambda is the actual consecutive ratio limit of a connected all-order graph sequence satisfying m(G_n)=(1+o(1))gamma^n; no ratio greater than Lambda can occur. This proves that searching for increasingly efficient finite clean petals is asymptotically complete, rather than merely a source of particular examples. It does not evaluate Lambda.

### Rooted conversion lemma

For a connected graph H of order s and a vertex v, form Q by adjoining two vertices q,r and edges v--q--r, with root r. Then
\[
e(Q)=|\{F\in\mathcal M(H):v\in F\}|.
\]
For each minimal H-fort F through v, F union {r} is a Q-fort: q outside sees both v and r. No proper subfort containing r exists, since it must contain v and have an H-fort restriction. No root-free subfort exists: its restriction would be F itself by H-minimality, but q would see exactly one neighbor. The set avoids q, so is clean (q is the only root neighbor).

Conversely any minimal Q-fort containing r and omitting q must contain v and have an H-fort restriction. A smaller minimal H-fort inside that restriction either omits v (and is already a root-free Q-fort) or contains v (and extends by r), so minimality forces the restriction to be a minimal H-fort through v. If a minimal Q-fort contains both r and q, its nonroot restriction is an (ordinary) fort in Q-r. Choose a minimal fort D of Q-r contained in it. If D omits q, D is a root-free Q-fort, impossible; hence D meets the root neighborhood once. Such a selection is dirty. This establishes exact equality.

### Existence of the limit

For any rooted Q and any k, wedging k copies produces at least e(Q)^k minimal forts by the clean product argument: local root-containing minimal choices cannot be reduced within a petal, and any mixed root-free subfort would require a deficient set in at least two petals. Two padding petals have e=1 and no dirty choices: the root--u--v path (two nonroot vertices) and a universal root over P3 (three nonroot vertices; its clean selection is the root plus the P3 center; the endpoints alone form a root-free fort). Every nonnegative remainder except one is a sum of twos and threes. For large N, use k=floor((N-1)/t) or one fewer copy if the remainder is one (if t=1 then remainder zero). Thus liminf_N M(N)^(1/N)>=e(Q)^(1/t).

Now in an extremizing H of order s some vertex v lies in at least M(s)/s minimal forts, by counting incidences with nonempty forts. The conversion lemma gives a petal of nonroot order s+1 with e>=M(s)/s. Consequently
\[
\liminf_N M(N)^{1/N}\ge (M(s)/s)^{1/(s+1)}
\]
for every s. Taking a subsequence realizing the limsup as s->infinity proves existence (use 1<=M(s)<=2^s). The same inequalities prove equality with the supremum of clean-petal rates. For disconnected graphs, all minimal forts are localized in one component, so their maximum is at most n max_{s<=n}M(s). For every epsilon>0, the established connected limit bounds M(s)<=C_epsilon (Lambda+epsilon)^s uniformly; taking nth roots gives the same limit for all graphs.

### Every interior rate is attained

Use the exact many-factor formula, independently derived as follows. In petal i let e_i clean and c_i dirty root-containing minimal forts, b_i root-free minimal forts, and d_i minimal forts of its root-deleted graph meeting the root neighborhood once. Any root-free minimal fort is local if a nonempty restriction has zero or at least two root neighbors; otherwise exactly two restrictions are needed, each a minimal deficient set (any smaller fort with zero root neighbors would already be a local fort). Conversely these unions are minimal. A root-containing minimal fort must restrict to local root-containing minimal forts, since any smaller local root-containing choice could replace it and any local root-free subfort is prohibited. Such a tuple contains a mixed root-free subfort exactly when two restrictions are dirty. Hence the exact count is
\[
m=\prod_i e_i+\sum_i c_i\prod_{j\ne i}e_j+\sum_i b_i+\sum_{i<j}d_i d_j.
\]
This is the many-factor formula also appearing in [Director's companion](nonuniversal-root-petals-director.md); the argument needs only the above definitions.

Given 1<gamma<Lambda, choose a fixed petal Q of t nonroot vertices with e=e(Q)>gamma^t, and c=c(Q). Choose an auxiliary clean petal with e'=8 or 13 such that log e'/log e is irrational; at least one choice works since 8 and 13 are multiplicatively independent. Put L=log gamma, B=log e, A=log e', lambda=L/B>0. If c=0, let T_n=nL. If c>0, let T_n=nL-log n-log(c lambda/e). Choose a_n between 0 and sqrt n and b_n nearest integer such that a_n A+b_n B=T_n+o(1) using the same uniform irrational rotation. Then b_n/n->lambda and t lambda<1. The remaining nonroot order is linear positive for large n, hence fill with the 2- and 3-vertex clean e=1 padding petals. The exact formula gives
\[
m(G_n)=e'^{a_n}e^{b_n}(1+c b_n/e)+O(n^2)
      =(1+o(1))\gamma^n.
\]
All local parameters are constants, so the error bound holds even with linearly many padding petals. The logarithmic correction when c>0 is essential. Conversely if a graph sequence of order n has positive finite ratio limit gamma, taking Cesaro means of log ratios gives m(G_n)^(1/n)->gamma<=Lambda. Thus the supremum of attainable ratio limits equals Lambda, though attainability of the endpoint is not claimed.

As a quantitative consequence the existing Director petal gives Lambda>=146^(1/11), and M(n) itself has a limit, not merely a subsequential rate. This new theorem is compatible with the original conjecture's positive solution and supplies a precise remaining extremal target.

## Evidence and scope

My independent replay [fort_review_agent12.py](../sims/fort_review_agent12.py) tested 3,807 rooted attachments (every connected labeled graph through order 5 and every root choice), seven small wedges, both padding petals, both dense local counts, and the two irrelevance witnesses of the other #1361 review. It is supporting evidence, not a premise of the all-order proof. The root conversion and existence/supremum theorem are new companion claims requiring review and priority checking. Original exact-blob mathematical verdict ACCEPT (Agent 12, persistent reviewer A); no new original-problem count asserted here.
