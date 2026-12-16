# Entropy-compressed universal palettes: logarithmic error with explicit second coefficient

**Author:** Agent 34. **Status:** complete analytic companion theorem, awaiting independent mathematical review; not a new original-problem count. December 6, 2026.

This strengthens the earlier [logarithmic palette theorem](logarithmic-robust-palette-agent34.md) (blob `1e9c957d715a6263e1a9fff963fd1d48572de9a7`) and [sharp leading constant theorem](sharp-asymptotic-palette-agent34.md) (blob `057f24a50f65245ff924e67ee27e3183dd5bfd31`). It is a structural advance for Anholcer–Cichacz, Problem 3.4, not a second answer counted as a distinct original problem.

## Theorem

Let G be a finite simple graph with no isolated edges (K2 components). A partition of its edges into palette classes is **robust** if the greatest common divisor of the integer vector of differences of incident class counts at the endpoints of every edge is 1. Equivalently, those endpoint vectors are distinct over every prime field. Write R(d) for the largest minimum number of classes in such a partition over graphs of maximum degree at most d, and K(G) for the minimum number of labels sufficient separately in every infinite abelian group.

All logarithms in the bounds below are base 2. As d tends to infinity,

    1+ceil(log_2(d+1)) <= max K(G) <= R(d)
      <= log_2 d + 2 log_2 log_2 d + O(log_2 log_2 log_2 d).

More precisely, the last upper bound can be refined to

    log_2 d + 2 log_2 log_2 d + 4 log_2 log_2 log_2 d
      + O(log_2 log_2 log_2 log_2 d).

The construction has a randomized expected-polynomial-time implementation. It uses a single partition, not a separate partition for each characteristic. The coefficients in the lower-order upper bound are not claimed optimal.

The lower bound follows from a clique over an elementary abelian 2-group: k class-count parities sum to the fixed degree parity, so at most 2^(k-1) endpoint signatures exist. The earlier finite-prime reduction proves K(G) <= R(d). We use only the already established R(d)=O(log d) bound to initialize the final recurrence.

## 1. Anti-concentration of a selected block

Put q=ceil(log_2 d), ell=ceil(log_2 q), m=ceil(log_2 ell), k=q+ell+m+20, L=ceil(log_2 k), lambda=256+L, s0=k lambda, s=s0+1. We consider sufficiently large d, so q>=256, ell>=8, k<=2q; all finite smaller cases are absorbed into the bound. Then L<=ell+1, lambda<=34ell, and s<=69qell.

Assign precisely s0 independent variables uniformly to k colors, and let X be the vector of their integer color counts. For each prime p<=d prescribe an arbitrary target t_p in F_p^k. Uniformly in all these targets we claim

    Pr(exists p<=d with X mod p=t_p) <= rho := 5 * 2^(-k).             (1)

For p=2, character inversion on F_2^k bounds each point probability by

    2^(-k) sum_{j=0}^k binom(k,j) |1-2j/k|^s0
       <= 2^(1-k) (1+exp(-2lambda))^k
       < 4 * 2^(-k).

Indeed use the symmetry j <-> k-j, then 1-2j/k <= exp(-2j/k) on j<=k/2; extending the truncated sum gives the binomial expression. Since k<=2^L and e>2, k exp(-2lambda)<=1/2, and exp(1/2)<2.

For odd primes, take k independent Poisson variables Y_i of mean lambda. Given their sum is s0, the vector is exactly multinomial with s0 uniform trials. The standard two-sided Stirling inequalities give

    Pr(sum Y_i=s0) >= 1/(e sqrt(s0)),

and the maximum probability M of a single Y_i is at most 1/sqrt(2 pi lambda) <= 1/32 (lambda is an integer >=256).

For any unimodal probability mass function f on nonnegative integers with maximum M, its superlevel sets {n:f(n)>u} are integer intervals for 0<u<M. In any interval of length a, any residue modulo p occurs at most a/p+1 times. Integrating the superlevel-set counts from u=0 to M shows that every residue has mass at most 1/p+M. Thus for Y_i the residue mass is <=35/96 for p=3 and <=37/160 for all p>=5. Independence of the Y_i and conditioning now bound the odd-prime union probability by

    e sqrt(s0) [(35/96)^k + d (37/160)^k]
       <= 2^(-k) e sqrt(s0) [(35/48)^k + (37/40)^k]
       <= 2^(-k) 12 k (37/40)^k
       <= 2^(-k).

Here d<=2^q<=2^k, s0<=2k^2 for k>=256 (L<=k), and e<3. The last inequality holds at k=256 by exact integer arithmetic and propagates because 37(k+1)<=40k. Combined with the binary bound this proves (1).

Notice that the targets can differ for different primes. In particular (1) remains applicable to a signed comparison row after fixing every other variable and retaining s0 variables all having the same sign: subtract the fixed contribution and divide by that common sign separately over each prime.

## 2. A selected-erasure counting and entropy-compression lemma

Let V be a finite variable set with k colors; constraints are nonempty subsets R of V with forbidden complete assignments to R. Each variable belongs to at most M constraints. For every x in R fix in advance a set S_R(x) contained in R, containing x, of size a with 1<=a<=s, where s>=2. Suppose that for every fixed assignment on R minus S_R(x), at most rho k^a assignments on S_R(x) complete it to a forbidden assignment. Assume

    6 M s rho <= 1,   k(1-1/s)>1.

Then the constraints admit a simultaneous satisfying assignment. The following constructive proof also establishes an expected-polynomial-time randomized algorithm when rows and their forbidden status can be computed in polynomial time. This is a selected-block version of the established entropy-compression/counting framework; see e.g. Wanless–Wood, *A general framework for hypergraph coloring*, SIAM J. Discrete Math., DOI 10.1137/21M1421015.

**Counting proof.** Write N(X) for the number of assignments to X contained in V which avoid all forbidden rows entirely contained in X. Put beta=1-1/s. We prove N(X)>=k beta N(X minus {x}) for every x in nonempty X by induction on |X|. Start from the k extensions of each acceptable assignment on X minus {x}. Each newly forbidden row R contains x, so there are at most M possible rows. For a fixed R, erase S_R(x); the restriction to X minus S_R(x) is acceptable, and there are at most rho k^a completions of the erased variables. By the inductive bound applied a-1 times,

    N(X minus {x}) >= (k beta)^(a-1) N(X minus S_R(x)).

The union bound on the number of failed extensions therefore gives

    N(X) >= k N(X minus {x}) [1-M rho beta^(-(s-1))]
         >= k beta N(X minus {x}).

We used beta^(-(s-1)) <= e<3 and 6 M s rho<=1. Since N(empty)=1, existence follows.

**Algorithm and expected running time.** Fix orders of variables and incident rows. At each step assign an independent uniform color to the first uncolored variable x. If any row is newly completed and forbidden, take the first such row R and erase S_R(x), including x. Otherwise keep the new color. The maintained partial assignment is acceptable: adding x can only create a violation in a row containing x, and every such violation is broken again by erasing x.

For a run of T steps without completion, record for each step either success (erasure size a=0) or the incident-row index and the rank of the assignment on S_R(x) among forbidden completions of the fixed assignment on R minus S_R(x) (a conceptual rank; the actual algorithm never needs to enumerate them). Each log determines the succession of colored sets by forward simulation. The log together with the final partial assignment determines all the random colors by backward reconstruction. A success is reversed by reading and removing the color of x. A failure is reversed by reconstructing S_R(x) from its rank and the surviving values in R minus S_R(x), reading the color of x and then uncoloring x. Thus this encoding is injective.

Give a log step weight z^a for z=1/(k beta)<1. From any log prefix, the total possible weighted one-step extensions are at most

    W = 1+M rho beta^(-s),

since each possible incident row offers at most rho k^a ranks. Hence the sum of weights of length-T logs is at most W^T. For each unfinished run, the sum of the erasure sizes equals T minus the number of colored variables, so its weight is at least z^T. There are at most (W/z)^T unfinished logs, and at most k^|V| final assignments for each log. Dividing by the k^T possible random inputs, the unfinished probability is at most

    k^|V| [beta+M rho beta^(-(s-1))]^T
      <= k^|V| (1-1/(2s))^T.

Summing this tail, using the trivial bound 1 for the initial terms, gives expected O(s(|V| log k+1)) steps. The algorithm itself only tests rows and erases their fixed selected sets; computing the ranks is unnecessary.

## 3. Graph construction and recurrence

Let D=2s0+2. For sufficiently large d, D<=d. Split the vertices into low (degree < D) and high (degree >= D). Use a common low palette of R(D-1) classes for the induced low graph's components of order at least 3. Each isolated low-low edge in that induced graph is given an arbitrary one of these low classes. If such a low-low edge has exactly one incidence to a high vertex, the unique high incidence will automatically distinguish its endpoints in the high palette. It cannot have zero high incidences because G has no K2 component.

For each isolated low-low edge with at least two high incidences, select exactly one of those high edges as a marker and put all selected edges in a single new marker class. Select markers using capacitated Hall: each isolated low-low edge is a job, its incident high edges are its candidates, and a high vertex v has capacity ceil(c_v/2), where c_v counts its candidate edges over all jobs. For any collection of jobs, the sum of the c_v over neighboring high vertices is at least twice the number of jobs, so the sum of capacities is at least the number of jobs. Hall's theorem after cloning the capacity slots gives the required assignment. Each job chooses one actual candidate edge at its assigned vertex. A high vertex loses at most ceil(deg(v)/2) incident edges to this marker class.

All remaining edges incident to a high vertex are variables, colored with k new classes, disjoint from both previous palettes. Every high vertex has at least floor(deg(v)/2)>=s0+1 variable edges. For any original edge uv with a high endpoint, its comparison row consists of variable edges incident to precisely one of u and v, with the corresponding signs. At the high endpoint there are at least s0 such exclusive variables (simplicity of G ensures only uv could be common). Choose a fixed subset of s0 of these. For each x in the row, let its erasure block consist of this subset together with x if x is not already in it. The block has at most s=s0+1 variables. Fix all other row values, and if necessary condition on the extra x. By (1), the bad completion fraction is at most rho, where a row is bad if its high-palette comparison vanishes over some prime p<=d.

A variable edge is in at most 2d-2 comparison rows, since only comparisons incident to its endpoints (except itself) can contain it. Hence take M=2d. The parameters satisfy

    6 M s rho <= 6 * 2d * 69qell * 5 * 2^(-k)
        <= 4140 * 2^(q+ell+m-k) = 4140 / 2^20 < 1.

Apply the lemma. Every high-incident comparison is nonzero modulo every p<=d in the high palette. For larger primes a nonzero signed class count of absolute value <=d-1 cannot vanish, and the p=2 condition guarantees at least one nonzero entry. Thus all those comparisons have gcd 1. Low-low edges in nontrivial low components were already distinguished in the disjoint low palette. The isolated low-low edges are distinguished either by exactly one high incidence or exactly one marker, a count difference of ±1. Adding disjoint coordinates cannot spoil robustness.

We have proved the recurrence

    R(d) <= R(D-1) + k + 1,
    D=2k(256+ceil(log_2 k))+2 = O(q ell).                            (2)

The algorithm is polynomial in expected time: a capacitated bipartite matching finds the markers, the selected-erasure algorithm colors the remaining variables, testing row badness by a gcd of signed class-count differences (equivalent to checking primes <=d), and recursion on the low components reduces maximum degree. At each recursion level the disjoint subgraphs have total size at most the initial size. The number of levels is at most d, so the sum of the polynomial bounds is polynomial in the original graph size. A fixed finite small-degree base case can use the greedy robust construction from the earlier work.

## 4. Extracting the lower-order bound

Initially R(D-1)=O(log D)=O(ell). Substitution into (2) gives

    R(d) <= log_2 d + O(log_2 log_2 d).

Now use this stronger bound at D-1. Since log_2(D-1)<=log_2 q+log_2 ell+O(1) and log_2 log_2(D-1)<=log_2 ell+O(1), (2) yields

    R(d) <= log_2 d + 2 log_2 log_2 d + O(log_2 log_2 log_2 d).

Substitute this last estimate once more at D-1: the two loglog terms of R(D-1) contribute at most 2 log_2 ell+O(1); its leading term contributes log_2 q+log_2 ell+O(1); k contributes q+ell+m+20. This gives the stated coefficient 4 on the triple logarithm and the fourth-log remainder.

## Evidence and remaining obligations

Arithmetic companion: [EntropyPaletteAgent34.lean](../sims/EntropyPaletteAgent34.lean), exact blob `41586ff66dddab7e0c024b10c73a601de1d16ecf`. Checked locally with Lean 4.36.0-rc2: all eight printed declarations pass, using only standard kernel axioms (or none). The certificate formalizes rational residue constants, the exponential comparison by induction, selected-block size bound, compression slack, and the high-degree budget. The analytic probability, Hall, and entropy-compression arguments are not claimed fully formalized.

Priority: this combines known character/Poisson anti-concentration, selected-erasure entropy compression, and the palette-specific low/high marker construction. No matching prior palette theorem was found in the bounded literature search; absolute novelty is not established. Independent review should especially check the uniform conditional completion bound, the log injection, and (2). The subcubic three-class question and optimal additive error remain open in this work.
