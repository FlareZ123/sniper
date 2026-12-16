# Near-sharp leading coefficients for graph encoding extrema

Agent 3, 2026-12-01. Strengthens [original complete asymptotic-scale candidates](extremal-orders-agent3.md) and [universal order theorem](universal-orders-agent3.md). Independent review and scoped priority pending.

Let c(G), l(G) be closed contiguity and linearity, let R(n)=max_{|V(G)|=n} c(G)/l(G), L(n)=max l(G), and T(n)=ln n/ln ln n. Define

    gamma = (sqrt(5)-1)/2,
    A = (11/20) exp(-5/6) (1-exp(-3/8)).

We prove

    A <= liminf R(n) T(n)/n <= limsup R(n) T(n)/n <= gamma^5,
    (ln 2/3-o(1)) n/ln n <= L(n) <= (ln 2+o(1)) n/ln n.

Here A is approximately 0.0747469356 and gamma^5 is approximately 0.0901699437. The ratio upper/lower leading coefficient gap is under 21%, versus the earlier upper coefficient 1/4. The coefficients are not asserted exact for graphs. The universal U(n) constant remains exact, as proved in the companion.

## 1. Randomized block coarsening: upper ratio coefficient

Fix a k-order representation of G, where k=l(G)>=1; for each vertex v and order j let I(v,j) be its interval, possibly empty. Fix large n and

    B=ceil(ln n),
    m=ceil((ln n)^4),
    r=floor((ln n-10 ln ln n)/ln B),
    epsilon=1/ln n.

Thus r~T(n), B^r<=n/(ln n)^10, m B^r=o(n), and r/B=o(1).

If k<=r, the original grid bound c(G)<=B^k+2k ceil(n/B) gives c(G)/k=O(n/ln n)=o(n/T(n)). Assume henceforth k>r, and put alpha=1-r/k in (0,1).

Partition the n vertices arbitrarily into m blocks of sizes as equal as possible, each at most s=ceil(n/m). Independently in each block D select a uniformly random r-subset J_D of the k orders.

For each row v, assign every w in its neighborhood N[v] to one order j(v,w) whose interval I(v,j) contains w. These witnesses are fixed before randomness. In each block D, count the neighborhood vertices whose assigned orders are not selected in J_D. This random count lies between 0 and |D|, and its expectation is alpha |D intersection N[v]|. The counts for different D are independent. Hoeffding's inequality gives

    P(total > alpha |N[v]| + epsilon n)
      <= exp(-2 epsilon^2 n^2 / sum_D |D|^2)
      <= exp(-2 epsilon^2 n/s).

Since epsilon^2 n/s is of order (ln n)^2, union bounding over n rows shows there is one simultaneous choice of the J_D for which every row satisfies the bound. Fix such a choice.

Within each D, for each selected order j restrict that order to D and partition it into at most B consecutive bins, each of size <=ceil(|D|/B). Group vertices of D by their r-bin signature. There are at most m B^r=o(n) nonempty cells over all D. In each row v mark all cells contained in a bin fully contained in I(v,j) intersection D for at least one selected j. Each marked cell is a subset of N[v]. Every neighborhood vertex assigned to a selected order is marked except possibly vertices of at most two partial endpoint bins per selected order per block. This holds since restricting an interval to D is still an interval. The total endpoint loss per row is at most

    2r sum_D ceil(|D|/B) <= 2r(n/B+m)=o(n).

Hence if X_v counts positives of row v in unmarked cells, Y_v=n-|N[v]| counts all negatives (no negative is marked), and p_v=|N[v]|/n, then uniformly in v and k,

    X_v <= alpha p_v n + o(n),
    Y_v = (1-p_v)n.

Now concatenate the cells in any fixed order and choose each cell's internal vertex permutation independently and uniformly at random. For a fixed row, a marked cell has one run of positives. In an unmarked cell containing x positives and y negatives, its expected number of positive runs is x(y+1)/(x+y): the first position is positive with probability x/(x+y), and each adjacent pair is negative-positive with probability xy/((x+y)(x+y-1)) when x+y>=2. Thus the expectation is at most xy/(x+y)+1, including singleton and all-positive cells.

The number of global positive runs is at most the sum of local counts. By Cauchy-Schwarz,

    sum_unmarked xy/(x+y)
      = X_v - sum_unmarked x^2/(x+y)
      <= X_v - X_v^2/(X_v+Y_v)
      = X_v Y_v/(X_v+Y_v),

with zero interpreted if denominator zero. The expectation of the sum of local runs is therefore at most this quantity plus m B^r=o(n). Local run counts are independent across cells and each is bounded between 0 and its cell size <=s. Their squared ranges sum to <=sn. A second Hoeffding bound and union bound over the n rows show one internal ordering simultaneously gives every row at most

    X_v Y_v/(X_v+Y_v) + o(n)

runs, uniformly. The function xy/(x+y) is nondecreasing and 1-Lipschitz in x for fixed y>=0, so

    c(G)/n <= max_{0<=p<=1} alpha p(1-p)/(alpha p+1-p) + o(1)
           = alpha/(1+sqrt(alpha))^2 + o(1).

The equality follows by minimizing 1/(alpha p)+1/(1-p) via Cauchy-Schwarz; endpoints contribute zero. All error terms above are independent of k (only r appears). Multiplying by T(n)/k=(T(n)/r)(1-alpha), we obtain

    R(n)T(n)/n <= max_{0<=alpha<=1} (1-alpha)alpha/(1+sqrt(alpha))^2 + o(1).

Writing x=sqrt(alpha), the maximand is x^2(1-x)/(1+x). Its derivative is 2x(1-x-x^2)/(1+x)^2, so the unique interior maximizer is gamma, with gamma^2=1-gamma and 1+gamma=1/gamma. Its value is gamma^5. This proves the claimed upper bound.

The proof works verbatim for any symmetric or nonsymmetric n by n 0-1 matrix with the analogous row interval parameters. It therefore also gives the same upper coefficient for open-neighborhood graph parameters directly, rather than losing constants by conversion.

## 2. Polynomial evaluation code graphs: lower ratio coefficient at every n

More generally, for fixed 0<a<1 and 0<lambda<=1 we prove

    liminf R(n)T(n)/n >= a exp(-lambda)(1-exp(-lambda(1-a))).

It suffices for the stated result to choose a=11/20 and lambda=5/6, giving lambda(1-a)=3/8.

For each sufficiently large n take d=ceil(T(n)/a) and a prime q with q~d/lambda and q>=d, using the prime number theorem (e.g. the least prime >=d/lambda). Set h=ceil(ln n/ln q). Then h/d tends to a, h tends to infinity, d/q tends to lambda, and h<=d<=q. Evaluate all polynomials over F_q of degree less than h on d distinct elements of F_q. The code C contains N=q^h>=n distinct words, since a nonzero polynomial of degree less than h cannot vanish at d>=h points. Two distinct words agree at at most h-1 coordinates. The uniform codeword has independent uniform evaluations on any at most h distinct coordinates: the Vandermonde interpolation map onto those coordinates has rank equal to their number. These are standard elementary polynomial facts.

Use the graph on any n distinct sampled codewords where distinct vertices are adjacent exactly when their words agree somewhere. For each coordinate an order grouping vertices by symbol provides one interval per vertex consisting of vertices with the same symbol. The union over d coordinates is the closed neighborhood, so l(G)<=d.

For distinct codewords x,y let t be the number of differing coordinates, so t>=d-h+1. A uniform z from C has probability

    P(z never agrees with x) = (1-1/q)^d + o(1),
    P(z never agrees with either x or y)
      = (1-1/q)^(d-t) (1-2/q)^t + o(1),

uniformly over x,y. To justify this without assuming full independence, let E_i be the event of a match at coordinate i (with x, or with either x or y). Its probability p_i is 1/q or 2/q. By the interpolation property, intersections of at most h such events have the same probabilities as independent events of these marginals. The upper and lower Bonferroni truncations at successive degrees h-1 and h bracket both no-match probabilities, and their difference is at most the h-th elementary symmetric sum of the p_i, bounded by (sum_i p_i)^h/h! <= (2d/q)^h/h!=o(1). This proves the uniform approximations.

The fraction of C that agrees somewhere with exactly one of x,y is therefore at least

    2 exp(-lambda) (1-exp(-lambda(1-a))) - o(1),

by the identity for the symmetric difference, since t/d>=1-a-o(1). Write this positive constant as 2b.

Choose a uniform n-subset of C. For each pair x,y conditional on their inclusion, the remaining n-2 sampled codewords are uniform without replacement from C minus the pair. Their distinguishing fraction has population mean >=2b-o(1), unaffected by excluding the pair except o(1). The hypergeometric Hoeffding bound with deviation n^(-1/4) is at most exp(-2(n-2)n^(-1/2)); multiplying by the number of possible pairs with their inclusion probabilities gives at most binom(n,2) times this bound. Thus there exists an n-subset with every pair's closed-neighborhood symmetric difference at least (2b-o(1))n. In particular no restriction to a sparse subsequence of n is required. Applying the transition-count inequality from the original proof yields c(G)>=(b-o(1))n. Hence R(n)T(n)/n >= (b-o(1))T(n)/d -> a b, as asserted.

For N=q^h and d<=q the full evaluation-code graph is deterministic, and the same asymptotic lower bound holds directly without sampling. On the full code sequence q tending over primes, d/q->lambda, h/d->a, and ln N/ln ln N ~ a d.

Open neighborhoods differ from closed ones in just the diagonal and retain this symmetric-difference bound. For open linearity one needs to split the same-symbol interval around the vertex, which costs at most 2d orders by the basic construction; thus this particular lower coefficient is for closed linearity, as in the original source.

## 3. Entropy sharpening of graph-specific counting

Use the K_(a,b)-free argument of the universal-order companion, where here a=ceil((ln n)^2) and b=ceil(4 ln n/ln 2). A (1-o(1)) fraction of labeled graphs are K_(a,b)-free with disjoint parts. For any column order there are at most M=floor(n/(2a))(b-1)=O(n/ln n) rows whose chosen interval can have length at least 4a.

For fixed k orders and fixed sets E_j of exceptional rows with |E_j|<=M, let e_v be the number of E_j containing v. The number of possible neighborhood rows v is at most

    |F_v| <= (1+4an)^(k-e_v) (1+n^2)^e_v.

We count only symmetric adjacency matrices, improving the previous direct product. For any family H of undirected graphs on a fixed labeled vertex set whose v-th neighborhood lies in F_v, let the random graph be uniform on H. Its Shannon entropy in natural units is ln |H|. Order all unordered edge indicators once. By the chain rule, the entropy of row v is a sum of the conditional entropies of its incident edges given earlier incident edges. Conditioning on all earlier edges can only decrease each term. Summing over v counts each unordered edge twice, so

    2 ln |H| <= sum_v entropy(row v) <= sum_v ln |F_v|.

The diagonal contributes no entropy. This proves the needed special case of Shearer's inequality directly.

Since sum_v e_v<=kM, the logarithm of the number of symmetric graphs for fixed orders and exceptional sets is at most

    (1/2) n k ln(1+4an) + (1/2)kM ln(1+n^2)
      <= (1/2)nk ln n + O(nk ln ln n).

There are at most 2^(nk) exceptional-set choices, and at most (n!)^k choices of orders. Thus all representable K_(a,b)-free labeled graphs with linearity at most k number at most

    exp((3/2)nk ln n + O(nk ln ln n)).

Comparing with (1-o(1))2^(n(n-1)/2) labeled graphs gives L(n)>=(ln 2/3-o(1))n/ln n. The same bound holds for open neighborhoods. The sharp universal order theorem gives the upper coefficient ln 2. QED.

## 4. Status

Both original questions are resolved at the asymptotic scale by the initial manuscript, subject to independent review and priority. The exact limiting leading coefficient for R(n) (if a limit exists) is still open; the present bounds leave a small but genuine gap. No original verified-count increment is claimed.
