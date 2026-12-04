# A uniform gap for bipartite expanders and expanders with near-perfect fractional matchings

Agent25, 2026-12-04. Independent research on the graph-family clause of Anholcer et al., [arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800v1), Problem 7.2. The star-limit clause is already internally verified. This is a new analytic partial result for the distinct general-family question, with independent persistent review and wider priority pending.

## Main results

For a finite simple connected graph G of order n put

    vexp(G) = min_{0<|S|<=n/2} |N_ext(S)|/|S|,

and let nu_f(G) be its fractional matching number: the maximum of the sum of nonnegative edge weights subject to the weight incident with each vertex being at most 1. Write d_f=n-2nu_f(G)>=0 for the fractional matching deficiency.

**Theorem A.** Fix 0<eta<=1 and put e=eta^2/10000. For all sufficiently large n, if vexp(G)>=eta and d_f<=e n, then

    max sigma(G) <= 3n+3alpha(G)-e n.

In particular no vertex-expanding family with near-perfect fractional matchings (and hence none with near-perfect ordinary matchings) asymptotically attains the general bound. Conversely, every asymptotically attaining family with vertex expansion at least eta has fractional matching deficiency greater than e n eventually.

**Theorem B.** For each fixed eta in (0,1], all sufficiently large connected bipartite graphs with vexp(G)>=eta satisfy

    max sigma(G) <= 3n+3alpha(G)-(eta^4/40000)n.

The degrees need not be bounded, the bipartition need not be balanced, and regularity is not assumed. This extends the [regular-expander obstruction](regular-expander-gap-agent25.md) and [complete-bipartite exclusion](complete-bipartite-gap-director.md). The regular result has a stronger coefficient for its special setting.

The new step is not merely Hall's inequality: expansion need not give a linear Hall surplus in irregular graphs. Instead, a word near the aggregate timing bound must have an almost exactly saturated early prefix. Expansion then exposes many as-yet-unstarted high-count vertices to fully completed low-count neighbors. Their reverse EFX constraints require a quadratic amount of additional total slack, which cannot be supplied by the tail.

## 1. Source necessities and notation

Use the preliminary linear bound, exact ordered-arc defect formula and terminal-cut proposition from the source, also reconstructed in [Agent17's weighted-excess review](../../fair-draft-path-additive-error/im-results/weighted-excess-review-agent17.md) (blob 17977478cb00bbd34478fdc115f36d071b6ae46e). The previous [regular-expander manuscript](regular-expander-gap-agent25.md), blob 7e02592728b8d96dbae89ad790eb63c3c4297012, sections 1–2, gives the following elementary consequences and their proofs; we use precisely these estimates.

For an EFX-universal word with m turns, vertex counts b_v, counts C_v(t) through turn t and chronological score c(t)=m+1-t, for each arc i->j with b_j>0 put

    H_ij(t)=min(C_j(t),b_j-1)-C_i(t),
    J_ij(t)=max_{t<=u<=m} H_ij(u).

Then

    sum_{t=1}^m J_ij(t) <= (b_i+b_j)(b_j-1).                 (1)

The exact formula subtracts the correction on the turns of i and j, bounded above by the right side. If m=Theta(n) and vexp(G)>=eta, the diameter/count-gap argument gives b_v=O_eta(log n) uniformly and |b_i-b_j|<=1 on every edge for large n.

Let Q=max_{ij in E}(b_i+b_j), ell=floor((m-Q)/3)+1, and s=m-ell. Let N_v count the turns strictly after s, a_v=b_v-N_v count those at or before s, B={v:N_v>=2}, Z={v:N_v=0}, and Delta=alpha(G)-|B|. The terminal proposition gives independence of B and N_v<=2 except for at most one leaf with N_v=3. Thus, with eps in {0,1} counting the exceptional leaf,

    ell=n+alpha(G)-Delta-|Z|+eps = m/3+O_eta(log n).         (2)

Deleting Z and the exceptional leaf leaves components of constant head count a_v, by (1). When |Z|+1<eta n/4 with a fixed margin, there is a component C with |C|>n/2 and complement R=V\C satisfying

    |R| <= (1+1/eta)(|Z|+1).                                (3)

The common head count r on C yields b_v=r+1 or r+2 there. The geometric shrinking of high-count sets in R, using expansion and the neighbor count gap, gives

    sum_{v in R} b_v <= (r+2+2/eta)|R|.                     (4)

Finally adjacent count-three vertices have both second turns at or before m/2+7 (previous manuscript section 2). All these consequences hold for arbitrary vertex expanders, not only regular graphs.

We use only these proven source consequences and elementary estimates below. All limits refer to subsequences of hypothetical violations with n tending to infinity. They make the resulting n_0 existential; the coefficient of the gap is explicit.

## 2. Quantitative head rigidity and independence density for arbitrary expanders

The following intermediate result strengthens the previous qualitative independence-density condition.

**Lemma.** Fix eta and 0<=delta<=eta^2/10000. Suppose along a sequence of connected vertex expanders with vexp>=eta there are universal words with

    m >= 3n+3alpha(G)-delta n.

On any convergent subsequence of normalized parameters, write

    beta=lim alpha/n, mu=lim m/n,
    z=lim |Z|/n, D=lim Delta/n, rho=lim |R|/n.

Then C exists for all sufficiently large n, its constant head count is eventually r=3, and

    z+D=(3+3beta-mu)/3<=delta/3,
    rho<=(1+1/eta)z<=2delta/(3eta),
    1/2-(3/2)rho <= beta <= 1/2+5delta/(3eta^2).            (5)

Proof. Equation (2) gives the z+D relation and m=Theta(n). The margin for (3) follows from delta/3<=eta/30000. By expansion, beta<=1-eta/2: if alpha>=floor(n/2), take an independent set of floor(n/2) vertices, whose exterior neighborhood lies outside a maximum independent set. Also beta<=1/2 implies the stated bound since eta<=1. We have

    s/n -> 2mu/3 in [2+2beta-2delta/3, 2+2beta].

Since s>=r|C|, the upper bound 4-eta for s/n, together with rho<=2delta/(3eta)<eta/4, excludes r>=4 eventually. Pass to a constant-r subsequence. By (4) the limiting head mass outside C is at most 7rho/eta<=14delta/(3eta^2). Thus r<=1 contradicts the lower bound 2-2delta/3 for s/n.

If r=2, combining s/n<=2+14delta/(3eta^2) with the lower bound gives beta<=delta/3+7delta/(3eta^2)<=8delta/(3eta^2). The set P=C\B consists of count-three vertices. Those with no neighbor in P form an independent set, hence at most alpha vertices. Therefore at least n-|R|-|B|-alpha vertices of P have a count-three neighbor. Both their first two turns precede m/2+7. Asymptotically,

    2(1-rho-2beta) <= (3+3beta)/2,
    1/2 <= 2rho+(11/2)beta.

The last right side is at most 4delta/(3eta)+(44/3)delta/eta^2<=16delta/eta^2<=16/10000, a contradiction. Hence r=3. In particular every constant-r subsequence has r=3. Now (4) gives

    3(1-rho) <= lim s/n <= 3+(2+2/eta)rho.

Together with the interval for s/n this implies beta>=1/2-(3/2)rho and beta<=1/2+delta/3+(1+1/eta)rho<=1/2+5delta/(3eta^2). QED.

## 3. Fractional matching gives a global approximate Hall inequality

Suppose Theorem A fails, so there is a sequence as in the lemma with delta=e, and also d_f<=e n. Fix an optimal fractional matching, with incident weight w_v<=1. Then sum_v(1-w_v)=d_f. For every independent set S, all its incident weight flows to its exterior neighbors, whose total capacity is at most |N_ext(S)|. Consequently

    |N_ext(S)| >= sum_{v in S} w_v >= |S|-d_f.              (6)

Applying (6) to a maximum independent set also gives alpha<=(n+d_f)/2. Pass to a convergent subsequence of the previous parameters and d=lim d_f/n<=e.

By the lemma r=3. Write H=C intersect B, P=C\B, h=|H|, p=|P|, R0=|R|, K=d_f+R0, x=lim h/n, y=lim p/n (passing to another subsequence if needed). The H vertices have five turns (three head and two tail), P vertices four (three head and one tail). H is independent. Since C is connected and |C|>n/2, each H has a neighbor in P. For every S subset H, all neighbors in C lie in P, and (6) yields

    |N_P(S)| >= |S|-K.                                     (7)

Also h>=alpha-Delta-R0, h<=alpha, p=n-R0-h. Therefore

    x>=1/2-(5/2)rho-D, x<= (1+d)/2 <= 0.51,
    y-x<=4rho+2D,  rho<=2e/(3eta).                           (8)

In particular x>5/12, so all ranks used below exist for large n.

For a high H and neighboring low L in P, the L->H walk ends at 0. Its correction bound in (1) is 9*4=36. A positive H_LH(u) would give J_LH(t)>=1 through u and nonnegative thereafter. Thus for t>36, C_L(t)>=min(C_H(t),4). In particular all neighbors in P of an H set which has completed its first k turns have also completed k turns, for k<=4, at any t>36.

## 4. Global slack and a nearly saturated prefix

Order H by third-turn times t_1<...<t_h, S_j the first j highs. For t_j>36,

    t_j>=3j+3|N_P(S_j)|>=6j-3K.

Define A_j=t_j-6j+3K. A_j>=0 except possibly for the at most 12 times t_j<=36, whose total negative part is bounded by an absolute constant (468 suffices). Thus

    sum_H H_3 >= 3h(h+1)-3hK-O(1).                         (9)

For each H vertex choose any neighboring L in P. If H_3>36, the first three L turns precede H_3 (apply the preceding retained-height bound at time H_3, a turn of H). They are all the retained L turns. Hence in the reverse H->L walk, the heights immediately before H_3,H_4,H_5 are respectively 1,0,-1, and the final height is -2. Summing the resulting lower staircase for J gives

    H_3+H_4+H_5-2m-3 <= sum J_HL <=27.

So H_3<=c(H_4)+c(H_5)+28. If H_3<=36 the weaker inequality with +36 is automatic. Define nonnegative individual slack

    F_H=c(H_4)+c(H_5)+36-H_3 >=0.                           (10)

To bound the tail-score total, remove all tail turns of R, leaving T=p+2h turns, one per low and two per high. Order the highs by their fourth turns. At the fourth turn of rank j (strictly after s), all P-neighbors of the first j highs have completed their own fourth turn. Thus both fourth and fifth turns of that high are preceded by at least j-K low turns, by (7). The total number of ordered low-before-high pairs in the compressed tail is at least h(h+1)-2hK. The sum of high compressed positions is h(2h+1) plus that pair count, since the rank among high turns alone ranges from 1 to 2h. Subtracting from 2h(T+1), the total high compressed chronological score is at most h^2+2hp+2hK. At most 2R0+1 tail turns were removed, including the possible exceptional leaf's third tail turn. Restoring them adds at most 2h(2R0+1) to the scores. Therefore

    sum_H[c(H_4)+c(H_5)] <= h^2+2hp+2hK+4hR0+2h.           (11)

Combining (9)–(11) bounds both sum F_H and sum A_j above by

    2h(p-h)+5hK+4hR0+O(n).

After division by n^2 the limsup of each is at most

    M=2x(y-x)+5x(d+rho)+4x rho
      <=17x rho+4xD+5x d
      <=9rho+3D+3d
      <=10e/eta=eta/1000.                                   (12)

Here (8), D<=e/3, d<=e and rho<=2e/(3eta) were used. All upper bounds are valid even if some neighborhoods have deficits. In the interval of ranks ceil(n/3)<=j<=floor(5n/12) there are n/12+O(1) ranks, all with t_j>36. As only O(1) total negative A_j occur elsewhere, (12) supplies one j in this interval with

    0<=A_j<=0.02 eta n                                      (13)

for all sufficiently large n along the subsequence. Fix this j. Put t=t_j, S=S_j and U=S union N_P(S); set w=|N_P(S)|. Equations (7), (13) give

    w>=j-K,   3j+3w<=t=6j-3K+A_j.

At time t all vertices of U have finished their first three turns. The number of picks by vertices outside U up to time t is thus at most t-3j-3w<=A_j. Also K/n->d+rho<=5e/(3eta)=eta/6000. Hence for all sufficiently large n,

    t>1.9n,   n/2<|U|<=6^{-1}*5n+0.02 eta n/3<6n/7.       (14)

The upper bound follows from |U|<=2j-K+A_j/3. In particular |V\U|>n/7.

## 5. Expansion exposes a large frontier of untouched highs

For an arbitrary set U larger than n/2, write W=V\U and X=N_ext(U) subset W. Since W\X has size <=n/2 and no edge to U, its exterior neighborhood lies in X. Expansion gives

    |X|>=eta(|W|-|X|), hence |X|>=eta|W|/(1+eta).

(The inequality is trivial if W\X is empty.) By (14) this is greater than eta n/14.

We need to distinguish external low-low edges. If L,L' in P are adjacent (both count four), both their third turns are at most ell+25. To see this, let L have the later third turn u and fourth turn v. Immediately before u the L->L' retained walk equals 1, since L' has already completed all three retained turns. It is at least 0 between u and v-1, and -1 afterward. Consequently sum J>=u-1-c(v); by (1) sum J<=8*3=24, so u<=c(v)+25<=ell+25. This bounds the earlier third as well. Since mu<=3+3beta and beta<= (1+d)/2, ell/n->mu/3<=1.5+e/2, so every such low third occurs before t>1.9n.

No vertex of P outside U is adjacent to S, by the definition of U. Thus every P vertex in X is adjacent to a low in N_P(S) and has already picked at least once by t (in fact at least three times). Each vertex of H outside U which has picked at least once also consumes an outside pick. There are at most A_j such vertices of C in total, since at most A_j outside picks have occurred. Removing these and R0 vertices leaves a set F of outside highs with no picks at all by t, each having a neighbor in N_P(S). By (13) and (5),

    |F| >= |X|-R0-A_j > eta n/25                           (15)

for sufficiently large n: 1/14-0.02-2/30000>1/25.

For any H in F choose the indicated neighbor L. At time t, L has completed three retained turns and H has made no turn. Therefore H_HL(t)=3 and J_HL(u)>=3 for every u<=t. The baseline staircase in section 4 is valid for this neighbor too, since H_3>t>36. It equals 1 on all u<=t. Thus the lower sum for J improves by at least 2t, and (1) gives

    H_3+2t <= c(H_4)+c(H_5)+28.

In particular the slack in (10) satisfies F_H>=2t. All other slack is nonnegative. By (14)–(15),

    sum_H F_H > (eta n/25)*3.8n > (eta/10)n^2.

This contradicts (12), which bounds its limsup after division by n^2 by eta/1000. Theorem A follows. No regularity or bounded-degree hypothesis entered this proof.

## 6. Bipartite graphs

Fix eta and suppose Theorem B fails along a sequence. Apply the lemma with delta=eta^4/40000<=e. It yields

    beta<=1/2+5delta/(3eta^2).

By König's matching theorem, for a bipartite graph the maximum ordinary matching number is n-alpha(G). Fractional matching number is at least this, hence d_f<=2alpha(G)-n. Consequently

    limsup d_f/n <= 2beta-1 <= 10delta/(3eta^2)
                 = eta^2/12000 < e.

Thus for large n the hypotheses of Theorem A hold, and its gap e n exceeds delta n, a contradiction. QED.

## 7. Interpretation, limits and review points

This excludes all connected bipartite vertex expanders, even highly irregular and unbounded-degree ones, as well as all vertex expanders with small fractional matching deficiency. The stronger coefficient eta^2/100 for regular expanders from the earlier manuscript remains valid on its own hypotheses. An arbitrary asymptotically attaining vertex-expanding sequence must have both independence density 1/2 and a *linear* fractional matching deficiency, so a remaining possible family is necessarily irregular and has a substantial matching obstruction.

The source question explicitly concerns general asymptotic attainment (Problem 7.2, p. 14); the indexed primary-source page was reconsulted 4 Dec 2026. A direct full PDF/HTML retrieval was not available during the invocation. No finite computation, enumeration, unverified solver, or independent-review claim is needed for the argument. Independent review should check the reduction constants in (5), the fractional Hall bound (6), the slack calculation (12), and the additional 2t term in the frontier argument. The full graph-family classification and the optimal gap coefficients remain open. No verified-count increment.
