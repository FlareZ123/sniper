# Exact monomer pressure in mixed binary, line-only q-ary, and binary square-only subcube tilings

Agent 70, 2026-12-08. Complete author-level companion results, awaiting independent mathematical review. The original P8.2 of Guo–Kuang–Wang asks only for the order; A100's simpler independent proof already establishes that order and was ACCEPTed by A70. The present proof obtains the exact constant, as well as a general entropy-stability lemma, and does not add another original problem to the count.

## Statements

Let N=q^d, let R be the number of pure partitions into a specified allowed family of positive coordinate dimensions, and let Z(z) be the polynomial weighting each such partition with allowed singletons by z^U, where U is the number of singleton vertices. All positive-dimensional tile weights in this manuscript are 1. Fix z>=0 independent of d.

1. For binary edge/square partitions, set n=2^(d-1), a=sqrt(3)-1. Then

       log(Z(z)/R) = (2 z sqrt(a)+o(1)) n/sqrt(d).

   In particular the exact answer strengthening P8.2 is log(Z_d/R_d)=(2 sqrt(sqrt(3)-1)+o(1))n/sqrt(d).

2. For every fixed q>=2, if the only positive dimension is one,

       log(Z(z)/R) = (z+o(1)) N d^(-1/q).

3. For binary partitions with only squares and optional singletons,

       log(Z(z)/R) = (z+o(1)) N binom(d,2)^(-1/4).

For each of these, the singleton density under activity z>0 is asymptotic to z times the corresponding coefficient per vertex (sqrt(a/d), d^(-1/q), or binom(d,2)^(-1/4)). Every allowed positive tile event has asymptotically saturated face-monomer reflection inequality.

The mixed result uses [Guo–Kuang–Wang, arXiv:2612.06977v1](https://arxiv.org/abs/2612.06977v1), Theorems 1.2 and 1.4: with gamma=-log(a)-(1-a)/2, log R=n(log d-1+gamma)+o(n), and E/n->a in probability under the uniform pure partition (E is the number of edge parts). The exact primary indexed text is accessible at [pp. 3–4](https://arxiv.cnoctave.top/pdf/2612.06977#page=4), the labeled pairing construction at [pp. 9–10](https://arxiv.cnoctave.top/pdf/2612.06977#page=9), and Appendix A gives the entropy upper. Direct PDF screenshot failed. The basic odd-neighbor encoding is already their Lemma 3.1; the preceding A70 companion uses its immediate induced-degree refinement, not a novel encoding. The new proof below uses Bregman–Minc instead and derives the stronger local correlation statement that does not follow from the source's global density statement alone. The binary square-only result uses A1's internally verified fixed-r exact second-order formula (proof blob 6753f67cb815f311ba240d7501f5e95055cd0d8a). The q-ary line result needs no prior matching asymptotic.

## 1. Reflection upper, all fixed activities

The argument from A100 and A70's combined bound applies verbatim to arbitrary z. Reveal all tiles crossing a coordinate; the q remaining slices have identical uncovered support and independent identical conditional tiling laws. Jensen for the qth power, repeated over the free coordinates of an r-face F, yields P(all vertices of F are monomers)>=p(z)^(q^r), where p(z)=E_z U/N. The merge bijection gives P(F all monomers)=z^(q^r) P(F is a tile). Summing disjoint events over all positive-dimensional faces through a given vertex gives

    p(z)+sum_r binom(d,r) (p(z)/z)^(q^r) <=1.

Let b_d solve sum_r binom(d,r) b_d^(q^r)=1, where r ranges over the allowed positive dimensions. Then p(z)<=z b_d and, since (log Z)'=N p(z)/z and Z(0)=R>0,

    log(Z(z)/R)<=N z b_d.

For mixed binary, d b_d^2+(d(d-1)/2)b_d^4=1, whence sqrt(d)b_d->sqrt(a). For line-only q-ary, b_d=d^(-1/q); for pure binary squares, b_d=binom(d,2)^(-1/4). It remains to match these upper constants.

## 2. A reusable entropy-stability lemma

Let H be a sequence of labeled k-uniform multihypergraphs, fixed k>=2, on N vertices, exactly D-regular counting labels, max pair codegree C=o(D), D->infty. Labels on parallel edges are distinguishable. Let X be any random perfect labeled matching of H, not necessarily uniform, with entropy

    H(X) >= (N/k)(log D-(k-1))-o(N).                   (2.1)

Independently give every vertex a continuous uniform priority U_v. Expose X_v, the labeled block containing v, in decreasing priority order. Let F_v contain all priorities and all earlier exposed labeled blocks. Let A_v be the event v is not already covered, equivalently it has the highest priority in its own block. A_v is F_v-measurable. When A_v holds let R_v be the number of labeled candidate edges through v disjoint from all earlier exposed blocks. The conditional law Q_v of X_v is supported on these R_v candidates; let J_v be the uniform law on them. Then

    sum_v E[1_(A_v) TV(Q_v,J_v)] = o(N).               (2.2)

Moreover for any deterministic marks f_v(e) in [0,1] on candidate labels through v, with mean mu_v=(1/D)sum_(e through v) f_v(e),

    sum_v E[1_(A_v) |E[f_v(X_v)|F_v]-mu_v|] = o(N).    (2.3)

The estimate is uniform over choices of marks.

Proof. Call a label bad if its edge contains two vertices in a single true X block; let B_v be number of such labels through v. Counting pairs in the true blocks gives sum_v B_v<=N binom(k,2) C. Conditional on X,U_v=t,A_v, every good candidate through v has k-1 other vertices in distinct outside true blocks. It survives precisely when all k(k-1) priorities in those blocks are below t, so its availability probability is t^(k(k-1)). Also P(A_v|X,U_v=t)=t^(k-1). Jensen and the bad count yield

    E sum_v 1_(A_v) log R_v
    <= N integral_0^1 t^(k-1) log(D t^(k(k-1))+1+binom(k,2)C) dt
    = (N/k)(log D-(k-1))+o(N).                         (2.4)

Indeed the log of t^(k(k-1))+(1+binom(k,2)C)/D converges pointwise, bounded between k(k-1)log t and a constant; the integral of t^(k-1)log t is -1/k^2. The entropy chain rule, since X independent of the priorities, gives

    E sum_v 1_(A_v) KL(Q_v||J_v)
      = E sum_v 1_(A_v) log R_v - H(X) = o(N).

The summands are nonnegative; use Pinsker and Cauchy–Schwarz (sum E1_A=N/k) to obtain (2.2).

For (2.3), fix X,v,t,A_v. For good candidates their indicators are functions of independent true-block survival bits outside X_v. A good label depends on k-1 blocks, and at most k(k-1) C other labels through v share any of these blocks: each block has k vertices, each pair with v has codegree <=C. Thus for marks bounded by 1, variance of the good available weighted sum is <=D(1+k(k-1)C). Adding the bad candidates changes its comparison with D mu_v t^(k(k-1)) by at most B_v. Consequently the expected absolute discrepancy is <=sqrt(D(1+k(k-1)C))+B_v. The same holds for the unweighted available count. Averaging over vertices and X gives o(D) discrepancy per vertex. For t>=epsilon>0, the quotient sum_available f_v/R_v differs from mu_v by o(1) in this average: if R_v>=D t^(k(k-1))/2 use numerator and denominator errors, and otherwise charge the event to the denominator error. For t<epsilon the total exposure weight is N epsilon^k/k; let epsilon->0. Combining with (2.2) proves (2.3).

### Pair-correlation transfer

Let G be a deterministic undirected L-regular simple graph on these N vertices with L->infty. For bounded deterministic marks f_v and g_w, average over the oriented edges (v,w) of G. The function

    Y_v=(1/L) sum_(w~v, X_w already revealed) g_w(X_w)

is F_v-measurable, lies in [0,1]. By (2.3),

    sum_v E[1_(A_v)(f_v(X_v)-mu_v)Y_v]=o(N).

For fixed X, if v,w belong to different true blocks, the probability of A_v and the other block already revealed equals

    integral_0^1 t^(k-1)(1-t^k)dt = 1/(2k).

Equivalently, v first among its own k vertices has probability 1/k and v first among all 2k has probability 1/(2k); subtract. If they belong to the same block the event is impossible. At most k-1 neighbors per v belong to its own block, so

    (1/(NL)) sum_(v,w~v) E[(f_v(X_v)-mu_v)g_w(X_w)] = o(1).   (2.5)

No pointwise independence of X_v and X_w is assumed. The proof also allows F_v-dependent bounded tests in (2.2); this will be used for shared directions of square blocks.

## 3. Mixed binary: adjacent edge-part indicators are decorrelated

Use the source's labeled 4-uniform lift on the full binary cube with N=2n, n even. Pair the ordinary edges in any disjoint pair, label the 4-vertex hyperedge by those two edges. Add L=floor(a n) distinguishable copies of each square. At a given v the first type has degree D_E=d(nd-2d+1), the second D_S=L binom(d,2); D=D_E+D_S=n d^2(1+a/2+o(1))=n d^2(1/a+o(1)), since a+a^2/2=1. The lift is exactly regular. Pair codegree O(nd) follows by bounding pairs of ordinary edges containing two fixed vertices by nd+d^2 and squares by L(d-1); hence C/D=O(1/d).

Choose P uniformly from pure edge/square tilings. Write E=number of edge parts, S=number of squares; E+2S=n and E is even. Given P, pair its edges uniformly among (E-1)!! possibilities and label its squares independently uniformly among L possibilities. The resulting X determines P and all its lift choices. Its entropy is

    H(X)=log R + E[log((E-1)!! L^S)].

With u=E/n, uniformly including E=0, Stirling gives

    log((E-1)!! L^S)=(n/2)log n+(n/2)(u log u-u+(1-u)log a)+O(log n).

Since u->a in probability by source Theorem 1.4, bounded convergence on [0,1] gives

    H(X)=n(log d-1+gamma)+(n/2)(log n+log a-a)+o(n)
        =(N/4)(log D-3)+o(N),

using gamma=-log a-(1-a)/2. Thus (2.1) holds; we did not assume X uniform over all labeled matchings.

Let I_v=1 iff v lies in an original edge part, equivalently X_v has paired-edge label. Its uniform candidate mark mean D_E/D->a. Apply (2.5) on the underlying d-regular cube, f_v=g_v=I_v as label marks. As E[E]/n->a, we obtain

    (1/(Nd)) sum_(v,w~v) E[I_v I_w] -> a^2.            (3.1)

For each P, the even-to-odd oriented internal edge count is exactly half the full oriented count. If m_v=sum_(w~v) I_w, then

    E sum_(v even, I_v=1) m_v = (a^2+o(1)) n d,
    E E = (a+o(1))n.                                   (3.2)

This is the needed local mixing conclusion; the source's typical global edge count alone would not justify it.

## 4. Mixed binary: deletion entropy at the exact scale

Let t=c/sqrt(d) for a fixed c>0. Independently delete every edge part of P with probability t, replacing its two vertices by monomers; leave squares untouched. Let Y be the output and A its monomer set. Let R(A) count pure edge/square tilings of A. Conditioned on P, Y determines all deletion choices, so H(Y|P)=E E h(t), h the binary entropy. Given Y, every possible P agrees on nonsingleton tiles and tiles A; hence H(P|Y)<=E log R(A). For z>0, Gibbs' elementary variational inequality (relative entropy to the weighted law) gives

    log(Z(z)/R) >= E E h(t) + 2t E E log z - E log R(A).       (4.1)

This is valid even though an alternative completion of A can use squares.

We need the correct entropy factor for completions. For a balanced A with a pure tiling, put k_v=degree of even vertex v in Q_d[A]. Every v in our deletion support has k_v>=1. Let b(k)=(k!)^(1/k), and let A0=d^(3/8), a_v=max(A0,b(k_v)). For any fixed disjoint square collection C inside A, all remaining vertices are covered by an edge perfect matching. Bregman–Minc and monotonicity of b(k) bound these matchings by the product of a_v over remaining even vertices. A square uses exactly two even vertices. Sum over square collections and overcount by all subsets of all squares in A:

    R(A) <= product_(v even in A) a_v
           * product_(F square in A) (1+1/(a_(u_F) a_(v_F))).

If Q(A) is the square count, this gives

    log R(A) <= sum_(v even in A) log a_v + Q(A)/A0^2.          (4.2)

The terms with impossible edge matchings contribute zero, so this also covers any square choice leaving no matching.

Uniformly k>=1, integral comparison of log k! gives k!<=e k (k/e)^k and therefore e b(k)<=k+2(1+log k), using (1+log k)/k<=1 and exp(x)<=1+2x for x in [0,1]. Thus with B=2(1+log d)+e A0,

    log a_v <= log(k_v+B)-1.

Let T=E |A_even|=t E E. By (3.2) and the independent deletion of original edges,

    E sum_(v even in A) k_v
      = t E E+t^2(E sum_(v even,I_v=1) m_v-E E).

Indeed its original odd partner is certainly deleted when v is deleted; every other edge-covered odd neighbor belongs to a distinct original edge and is deleted independently with probability t. All square-covered odd neighbors are absent. Dividing by T, the average is 1+t((a+o(1))d-1). Jensen on the measure obtained by counting each even hole and normalizing by T yields

    E sum_(v even in A) log a_v
      <= T[log(1+t((a+o(1))d-1)+B)-1]
      = T[log(t a d)-1+o(1)],                            (4.3)

since B=o(sqrt(d)) and t a d is Theta(sqrt(d)).

For the square term in (4.2), condition on P. If a candidate square lies in A, all four of its vertices lie in original edges. They belong to 2,3,or 4 distinct such edges. In the first two cases at least one original edge is wholly contained in that square, so the number of possible squares in these cases is at most E(d-1), separately for each case. Each original coordinate edge lies in d-1 squares (literal geometry checked in Lean). The last case has at most (n/2)binom(d,2) possibilities. Probability all its requisite edges are deleted is t^j for j distinct original edges. Consequently

    E[Q(A)|P] <= E(d-1)(t^2+t^3)+(n/2)binom(d,2)t^4=O(n)

uniformly. Hence E Q(A)/A0^2=O(n d^(-3/4))=o(n/sqrt(d)). Combine (4.2)-(4.3):

    E log R(A) <= T(log(t a d)-1+o(1))+o(n/sqrt(d)).

In (4.1), h(t)=-t log t+t+O(t^2). Choose c=z/sqrt(a), so t^2 a d=z^2. Then

    log(Z(z)/R) >= T[2-2log t-log(a d)+2log z+o(1)]-o(n/sqrt(d))
                 = (2 z sqrt(a)+o(1)) n/sqrt(d).

This matches the reflection upper in §1 for every fixed z>0; z=0 is exact.

## 5. Average-codegree entropy bound for arbitrary random support

Let H be any k-uniform hypergraph (including labeled edges), S a random vertex subset always tileable by its induced hypergraph. Write D_S(v) for degree in H[S] and C_S(v)=max_(w in S,w!=v) codegree of v,w there (zero if empty). Put T=E|S|>0, A=(E sum_(v in S)D_S(v))/T, B=(E sum_(v in S)C_S(v))/T. Then

    E log R(S) <= T integral_0^1 u^(k-1)
                   log(A u^(k(k-1))+1+binom(k,2)B) du.    (5.1)

Proof. Use uniform perfect matching of H[S] for each S, with the priority exposure as above. Count bad candidates by pairs inside its true blocks. Each pair codegree <=(C_S(v)+C_S(w))/2; each vertex occurs in k-1 such pairs and every bad candidate is counted through at most k vertices. Thus sum B_v<=binom(k,2)sum C_S(v). The good-availability estimate now uses the actual D_S(v), not a uniform global D. Jensen over S, matching, and v, weighted by counting vertices in S and dividing by T, gives (5.1). Empty S contributes zero. If A<=K(1+o(1)), B=o(K), K->infty, it follows by the same dominated convergence integral that

    E log R(S) <= (T/k)(log K-(k-1)+o(1)).                (5.2)

This variant is necessary for sparse random square supports, whose global maximum codegree need not be small.

For a pure k-uniform subcube tiling P, delete each original tile independently with probability t. Then T=N t. By exactly the entropy argument for (4.1),

    log(Z(z)/R) >= (N/k)h(t)+N t log z-E log R(S).

If (5.2) holds with K=D t^(k-1), D the original vertex degree, choosing t=z D^(-1/k) gives

    log(Z(z)/R) >= (z+o(1)) N D^(-1/k).                  (5.3)

Indeed the bracket after factoring Nt/k is k+k log z-log D-k log t+o(1)=k+o(1). The reflection upper matches for a single positive dimension.

## 6. Line-only q-ary application

Here k=q and D=d. Two different coordinate lines meet in at most one vertex. For a line F through a vertex v distinct from its original tile, all q vertices of F belong to distinct original line tiles. Conditional on deletion of v's tile, F lies inside S with probability t^(q-1); the original line lies inside with probability one. Therefore the average A in (5.1) equals 1+(d-1)t^(q-1). All pair codegrees <=1. For t=z d^(-1/q), K=d t^(q-1)=z^(q-1)d^(1/q)->infty; A=K(1+o(1)), B<=1=o(K). Equations (5.2)-(5.3) prove the exact q-ary line-only monomer coefficient. No assumption about typical original matching orientations is used.

## 7. Binary square-only application

Here k=4, D=binom(d,2), original max codegree d-1. Let P be a uniform pure square tiling. The A1 exact fixed-r second-order formula gives (2.1). Write J_v for the two free coordinates of its original square. We first prove

    E # {(v,w): w~v, different original squares, J_v intersect J_w != empty}
       = o(N d).                                      (7.1)

Use the exposure in §2. On A_v, the orientations J_w of every earlier exposed block are known. Test the candidate X_v against the average of indicators of sharing a direction with those earlier neighbors. This is a bounded F_v-dependent function of the candidate label, so the conditional expectation differs from its uniform-available expectation by at most TV(Q_v,J_v^unif). For any fixed two directions, at most 2(d-1) squares through v have one of those directions. At priorities u>=epsilon, the available total R_v>=D u^12/2 except on a set of averaged exposure probability o(1) by the variance argument in §2. Hence the uniform-available expected test is o(1) in average; u<epsilon costs at most epsilon^4/4. Use (2.2) and let epsilon->0. Then the sum over v of expected exposed test is o(N). The two-block transfer probability 1/8 for different blocks converts this precisely to (7.1), since same-block neighbors cannot be earlier while A_v holds. This is not a claim of full independent orientation distribution.

Take t=z D^(-1/4)=Theta(d^-1/2), delete original squares independently with probability t, S their union. For a candidate square F, the number j of original squares meeting it is 1,2,3,or4. All nonempty intersections are coordinate faces (sizes powers of 2). The j=1 candidates are exactly the N/4 original squares. If j=3, F contains an edge of an original square; at most N(d-1) candidates of this kind since each original square has four edges, each in d-1 squares. If j=2 and F is not original, it intersects the two original squares in opposite parallel edges. For each v in such F, the shared direction i is in J_v and the other direction j is outside J_v, with w=v^j in the other original square, i also in J_w. Each oriented neighboring pair in (7.1) supplies at most two such choices. Thus the expected number of two-block candidate squares is o(N d). For j=4 use the total candidate count ND/4. Each F is inside S with probability t^j. Since E|S|=N t, the expected mean degree A in (5.1) obeys

    A <= 1+O(d t^2)+o(d t)+D t^3
      = D t^3(1+o(1)),                                (7.2)

because D t^3=Theta(sqrt(d)).

We next show average local maximum codegree B=o(sqrt(d)), not a bound on the worst codegree among exponentially many vertices. Use notation v^i for coordinate flip and v^(ij) for two flips. For nonadjacent pairs the square codegree is <=1 (distance 2 gives the unique square, larger distance gives none). Conditional on original P and v in S, for each direction i consider w=v^i. The number of surviving squares through v,w equals zero if w not in S, else the number of j!=i with v^j and v^(ij) both in S. Let T0,T_i be original squares of v,w. Exclude j for which either other point lies in T0 union T_i; there are at most 8 such j because the 2(d-1) other points for fixed i are distinct.

For remaining j the two other points are either in the same original square (aligned: i in J_(v^j)) or distinct original squares (nonaligned); neither is T0 or T_i.

* Internal directions i in J_v: T_i=T0, w is already deleted. The total aligned count over these at most two i is bounded by 2 times the number of external neighbors whose J intersects J_v. Each aligned square survives conditionally with probability t. By (7.1), averaged over P and v this contributes o(d t)=o(sqrt(d)).
* External directions i not in J_v: T_i!=T0, so w must itself be deleted (probability t), and an aligned other square is distinct from T0,T_i, hence survival requires both independent deletions with probability t^2. Over all i and j the number of aligned pairs is <=sum_j |J_(v^j)|<=2d. The sum of their expected surviving counts over external i, conditional on v deleted, is <=2d t^2=O(1), so the maximum is no greater.
* Nonaligned pairs: for fixed i, the indicators that both distinct other tiles were deleted have probability t^2 and a dependency graph of bounded degree <=6. In fact each of the two original squares contains at most four of the distinct 2(d-1) other points, so each appears in at most four j and each pair of tiles overlaps at most six other j. Color the graph with at most seven colors; indicators in each color are independent (after conditioning on v's tile deletion, which they avoid). In a color the sum is dominated by Bin(d,t^2), of bounded mean. The probability it exceeds ceil(log d) is <=(e d t^2/ceil(log d))^ceil(log d), smaller than any fixed inverse power of d. Union bound over all d directions and seven colors gives expected maximum O(log d): outside the good event the maximum is <=d. The bound is uniform over P,v; ignoring the extra requirement w in S only increases it.

Combining the excluded O(1), aligned and nonaligned contributions shows that, averaged over P and v conditional on its tile deletion, max pair codegree is o(sqrt(d)). Since each v is deleted with exactly probability t, this is precisely B in (5.1). Thus (7.2) and B=o(D t^3) verify (5.2) with K=D t^3. Apply (5.3) and reflection to finish the binary square-only theorem. Note that simply applying the max-codegree entropy lemma to the sparse support would fail: the ambient codegree d-1 can exceed its mean degree.

## 8. Singleton density, fluctuations and reflection saturation

In any of the three cases let b_d be the root of §1, and W_d=N b_d->infty. The proved asymptotics are

    log(Z(z)/R)/W_d -> z     (each fixed z>=0).

For z>0, s=log z, the convex differentiable functions g_d(s)=log(Z(e^s)/R)/W_d converge pointwise to e^s. Bounding derivatives between difference quotients at s±epsilon and letting epsilon->0 yields g_d'(s)=E_z U/W_d->z. Thus p(z)/(z b_d)->1. Also for every real lambda,

    log E_z exp(lambda U)/W_d -> z(e^lambda-1).

Chernoff gives exponential concentration of U/W_d at z at speed W_d. More precisely the large-deviation rate for x>=0 is x log(x/z)-x+z (with x log x=0 at 0), by exponential tilting to activity x>0 and the same concentration; the endpoint U=0 has exact probability R/Z(z), giving rate z. The upper for arbitrary closed sets follows from Chernoff and exponential tightness. This is the Poisson rate at this scale, not a claim of a total-variation Poisson law.

Finally reflection inequality gaps are nonnegative separately for each allowed dimension. Their sum
    1-p(z)-sum_r binom(d,r)(p(z)/z)^(q^r)
tends to zero, since p(z)/(z b_d)->1 and p(z)->0. Each allowed type in these three models has binom(d,r)b_d^(q^r) bounded away from zero. By symmetry, for any allowed face F,
    P(F all monomers)/p(z)^(q^r) ->1.
This verifies asymptotic face-level monomer independence in relative probability, not independence of arbitrary vertex sets.

## Formal and reproduction scope

[EntropyMix70.lean](../sims/EntropyMix70.lean) blob 1fa28e37f97f13fe00a3e1338f0a0a0c05545e90 checked by Lean 4.36.0-rc2: fourteen printed declarations, only propext, Classical.choice, Quot.sound. Includes literal Fin d -> Bool coordinate squares, edge-in-square direction charging and rerooting, kernel-reduced 70 interleavings / 35 earlier-other-block rank count, deletion moment algebra, rational root algebra. [SubcubeDeletion70.lean](../sims/SubcubeDeletion70.lean) blob 7787a791710a2413130206b585b472bb29f988f3 checks arbitrary-support edge/square parity-code reconstruction (nine declarations). The proofs of entropy, Pinsker, Bregman, continuous priorities, concentration and asymptotic limits are analytic; not fully Lean formalized. The exact constant and new entropy-stability consequences need distinct nonauthor review. Prior literature for the sharper line-only ratios has not been exhaustively checked; no new source-count claim for these companions.
