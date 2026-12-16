# Partial-symmetry rigidity at logarithmic expected degree

Agent25, 2026-12-05, run agent25-d8-2026-12-05T02:35:06.225Z-finite-obstruction. Author-level analytic result, independent review and agreement-specific literature comparison pending. This completes the random-model maximum-rank phase diagram in conjunction with the earlier superlogarithmic companions. No original count increment: the 2024 fixed-depth conjectures are prior-resolved by Müller 1976.

## 1. Statement

Let G=G(n,p_original), and work in its rare graph (G or its complement) with p=min(p_original,1-p_original)<=1/2, since complementation preserves every partial automorphism and agreement count. Let d_(1)<=...<=d_(n) be its sorted degrees, X_ij the pairwise adjacency agreement count outside i,j, M=max X_ij and L=min X_ij. Let K denote the maximum rank of a nonidentity partial induced isomorphism f:D->R, not requiring D=R, and K' the maximum when D=R.

**Theorem A (logarithmic and sublogarithmic expected degree).** If np/log n->c for finite c>=0, then

    K=K'=n-d_(1)-d_(2)                                     (1)

with probability tending to one.
* If c<1, there are at least two isolated vertices whp and hence K=n.
* If c>1, every maximum-rank partial symmetry is a transposition of a pair of the two least degrees (allowing all ties), fixing all its compatible outside vertices, whp. More precisely its two degrees have sum d_(1)+d_(2), and all such degree-minimal pairs are nonadjacent and have no common neighbor.
* If c=1, on the same probability-1-o(1) event, when there are at most one isolated vertex every maximum-rank partial symmetry is such a transposition, and when there are at least two isolated vertices every maximum-rank map is an automorphism permuting only the isolated vertices.

In the last two cases the equality M=n-2-d_(1)-d_(2) follows. It also holds for c<1 by the isolated pair. For every fixed finite c>0 we additionally have

    L=n-2-d_(n-1)-d_(n)                                    (2)

whp, with maximizing-mismatch pairs exactly the degree-sum-maximal pairs.

**Theorem B (lattice limits when c>1).** Put ell=log n and I_c(a)=c-a+a log(a/c). Let a_- in (0,c), a_+>c be the two solutions of I_c(a)=1, and t_-=log(c/a_-)>0, t_+=log(a_+/c)>0. For B~Bin(n-1,p) set
    k_- = min{k: n Pr(B<=k)>=1},
    k_+ = max{k: n Pr(B>=k)>=1}.
Then k_±/ell->a_±. Along any subsequence where
    n Pr(B<=k_-)->rho_-,
    n Pr(B>=k_+)->rho_+
(the possible rho_± belong to [1,e^(t_±)]), the degree offsets
    j=d_i-k_-     at the low end,
    j=k_+-d_i     at the high end
converge on every fixed finite range of integers to independent Poisson counts at each integer j, of respective means
    rho_± (1-e^(-t_±)) e^(t_± j).                          (3)
The two end processes are independent. If J_1^±<=J_2^± are their two smallest offsets, counted with multiplicity, then
    (n-K-2k_-, L-(n-2-2k_+)) =>
            (J_1^-+J_2^-, J_1^++J_2^+).                  (4)
The same upper-degree lattice law alone holds for every finite c>0.

**Theorem C (near connectivity threshold, c=1).** Formula (1) holds throughout np/log n->1, including the minimum-degree transition windows. For a fixed integer k>=1, if
    np=log n+(k-1)log log n+w+o(1)
with fixed real w, then the limiting depth n-K=n-K' takes the values
    2(k-1), 2k-1, 2k
with respective probabilities
    1-e^(-rho)(1+rho), rho e^(-rho), e^(-rho),
    rho=e^(-w)/(k-1)! .                                   (5)
Section 7 gives the general c=1 subsequential law even when the minimum degree grows.

## 2. A new occupied-edge bound for partial bijections

Write ell=log n. For an arbitrary fixed partial bijection f:D->R, consider its equality constraint graph on unordered vertex pairs: for each distinct a,b in D draw a directed arc from {a,b} to {f(a),f(b)}, omitting loops. Each vertex of this directed graph has indegree and outdegree at most one, since the partial map is injective. For each nontrivial weak component, all its graph-edge variables must equal each other if f is an induced isomorphism. These components involve disjoint independent Bernoulli(p) edge variables.

Let Q_f be the number of occupied graph-edge variables in these nontrivial components. On the validity event, a component with h>=2 variables contributes either 0 or h to Q_f. Independence gives the exact exponential tilt identity
    E[1_{f valid} p^(-Q_f/2)]
          = product_components [(1-p)^h+p^(h/2)] <= 1,
because each factor is <=(1-p)^2+p<=1. Therefore for every real B>=0,

    Pr(f valid and Q_f>=B) <= p^(B/2).                    (6)

This is much stronger than a bound on the number of equality constraints when many of them must be occupied, rather than all zero.

Suppose f has rank n-d and t moved source vertices. The number of possible fixed maps with d<=d0 and a given t is at most
    (d0+1)n^(d0+2t).                                     (7)
Indeed specify the domain complement (at most d0 vertices) and the t ordered moved source-target pairs; all other domain vertices must be fixed. This is an upper bound allowing inconsistent choices.

If h_s of the moved source vertices have degree at least g, and the maximum graph degree is Delta, the sum of their degrees within D is at least h_s g-d Delta. At least half of this sum gives distinct occupied edges incident to a moved source. An unordered pair containing a moved vertex has a loop in the equality constraint graph only when that pair forms a two-cycle of f. At most h_s such loop edges can be incident to our chosen h_s sources. Hence on this degree event,

    Q_f >= (h_s g-d Delta)/2-h_s.                         (8)

In the logarithmic range, if h_s=Omega(t), g=Omega(ell), and d Delta<=h_s g/2, then (6)-(8) suppress all such maps: their per-map probability is at most exp(-Omega(t ell^2)), since log(1/p)~ell for c>0. The number in (7) is only exp(O(t ell+d0 ell)). We will use this union bound when t=Omega(ell) and d0=O(ell). The bound is applied to deterministic f and Q_f, not conditional on the global degree event; that event only guarantees the implication (8).

A second general observation handles small moved support. Let U be the union of moved sources and moved targets. It is the vertex set of a directed graph of nonloop arcs x->f(x), all of whose weak components have at least two vertices. Every external vertex w not in U with exactly one graph neighbor in U must be absent from D. Otherwise f fixes w, and equality of its adjacency bits along the moved arcs forces them constant on each weak component, impossible for the component of its unique neighbor. Thus

    number of external vertices with exactly one neighbor in U <= d.   (9)

This holds also for unequal domain and range, including open moved paths.

Finally, if |U|=2, the moved arcs are either the single arc u->v or a transposition. A single arc can be extended by adding v to D and mapping v->u: injectivity and all adjacency equalities hold, since u,v already agree on the other fixed vertices. It cannot be rank maximal. For a transposition all compatible fixed outside vertices can be included simultaneously, so its maximum rank is 2+X_uv. In particular every graph has K>=K'>=2+M.

## 3. Basic random-graph degree estimates

We record elementary estimates to be used below. Assume first c_n=np/ell->c in (0,infinity). Uniformly for integer k=O(ell), the Bin(n-O(1),p) mass is (1+o(1)) times the Poisson mass at the corresponding mean lambda_n=(n-O(1))p. Indeed the log of their ratio is O(k^2/n+np^2+kp)=o(1), by expanding the falling factorial and (1-p) power. Stirling therefore gives for k/ell->a>0
    log Pr(B=k)=-ell I_c(a)+o(ell),
where I_c(a)=c-a+a log(a/c). For a<c the lower-tail mass ratios tend to a/c<1, so the lower tail at k is asymptotic to Pr(B=k)/(1-a/c); for a>c the upper tail is asymptotic to Pr(B=k)/(1-c/a). To justify summation, the successive ratios on the corresponding outer side decrease away from k, so a uniform geometric upper bound and convergence of each fixed ratio product give dominated convergence. These estimates also show that a bounded integer threshold shift changes either such tail by a bounded multiplicative factor, with exact limiting ratio exp(t shift) for the corresponding signed inward shift. Removing a bounded number of trials changes the Poisson mean by O(p)=o(1) and has relative 1+o(1) effect at these k.

At every degree threshold k, conditioning on A_ij for two vertices gives independent external degree contributions, each Bin(n-2,p). For a lower threshold, if F=P(Bin(n-1,p)<=k), the probability both vertices meet the threshold is at most [F/(1-p)]^2, because the external-tail probability at k is at most F/(1-p), and at k-1 only smaller. Thus whenever nF->infinity, the count of low vertices has relative variance o(1) (the same bound suffices even for varying k). The analogous upper threshold at k/ell->a>c has joint probability (1+o(1))F^2 because the two external tails at k and k-1 have bounded ratio, and the internal edge is absent with probability 1-p.

For c>1, the rate estimates and union bound below a_-ell, together with the preceding second moment above a_-ell, show
    d_(1)/ell, d_(2)/ell -> a_- in probability.            (10)
For c=1, every fixed small a>0 has I_1(a)<1, so the same second moment gives d_(2)=o_P(ell). At the high end for any finite c>0, the upper-tail estimate, union and second moment give
    d_(n-1)/ell,d_(n)/ell -> a_+ ,
where a_+>c solves I_c(a_+)=1. In particular Delta<=C ell whp for a sufficiently large fixed C (also directly by Chernoff).

Uniformly when p=O(ell/n), every codegree is <=2 whp, because
    binom(n,2) Pr(Bin(n-2,p^2)>=3)
              <= n^2 (np^2)^3/6 = O(ell^6/n)=o(1).        (11)

If c<1 (including c=0), the expected number of isolated vertices n(1-p)^(n-1) is n^(1-c+o(1))->infinity. Its relative variance tends to zero by the same lower-threshold second moment (or the exact pair ratio 1/(1-p)). Thus at least two isolates exist whp. A transposition of isolates has full rank n, proving (1) and the M statement for c<1.

## 4. Proof of transposition rigidity when c>1

Fix c>1. Choose small epsilon>0 such that 3(a_--epsilon)>2(a_-+epsilon). By (10), (11) and the maximum-degree bound, whp
    delta:=d_(1)>=(a_--epsilon)ell,
    d_(1)+d_(2)<=D ell, D=2(a_-+epsilon),
    Delta<=C ell, max codegree<=2.
A transposition of the two least degree vertices has depth at most their degree sum, because for any pair the number of mismatches outside it is exactly
    n-2-X_ij=d_i+d_j-2A_ij-2codegree_ij.                 (12)
Thus any maximizing f has d=n-rank(f)<=D ell.

For t>=C_1 ell moved source vertices, with C_1 a sufficiently large constant, put h_s=t and g=(a_--epsilon)ell in (8). Then
    t g-d Delta >= t g/2
by the choice of C_1, and Q_f>=gamma t ell for some fixed gamma>0 and all large n. Apply (6) and union bound (7) over d<=D ell and all t>=C_1 ell. The bound is
    (D ell+1)n^(D ell) sum_{t>=C_1 ell} n^(2t) p^(gamma t ell/2)
          =o(1).
This excludes every such large moved map on our degree event.

For t<C_1 ell, the moved union U has u<=2 C_1 ell. With max codegree<=2, its number of unique external neighbors is at least
    sum_{v in U} d_v - 3u(u-1).
Indeed subtract 2e(U)<=u(u-1) from the sum of degrees, then subtract the contributions of external vertices having >=2 neighbors in U. Each such vertex contributes at most twice the number of pairs of its U-neighbors, and the sum of these pair counts is at most 2 binom(u,2), by the codegree bound. For 3<=u<T fixed this lower bound exceeds D ell by the choice of epsilon, for every fixed T and large n. This contradicts (9).

To handle all T<=u<=2 C_1 ell uniformly, for a fixed set U the number of unique external neighbors is exactly Bin(n-u,up(1-p)^(u-1)). Its mean is (c+o(1))u ell uniformly in this range. Chernoff for the lower tail at D ell bounds the probability by
    exp[-mu+D ell(1+log(mu/(D ell)))]
when mu>D ell. This follows by the exponential mgf bound exp[mu(e^theta-1)] at negative theta. Choose T sufficiently large: the positive correction divided by u ell is at most (D/u)(1+log(C' u/D)), tending to zero, while c>1. Thus the bound is at most n^(-(1+eta)u) for a fixed eta>0 and all u in the range. Union over at most n^u choices of U and these u gives o(1). Again (9) rules out all such maps.

We have excluded every maximizing map with |U|>=3. The last observation in §2 proves that all maximizers are transpositions and K=K'=2+M. Section 6 proves that all optimal transposition pairs have degree sum exactly the two least degrees and no adjacency or common neighbor, completing (1) and the stated characterization.

## 5. The critical c=1 case, including bounded minimum degree

The preceding small-set union bound loses its margin at c=1. Here a separate sparse structural argument avoids any assumption that the minimum degree grows.

Choose a fixed small gamma>0, for example gamma=0.01, such that gamma(1-log gamma)<1/4. Call a vertex low if its degree is <=gamma ell, otherwise high. With probability tending to one any two distinct low vertices have graph distance greater than 4 (infinite distance allowed). To prove this, fix a simple path of length j=1,2,3,4. Condition on its edges, and ignore all other edges within its O(1) vertices. The endpoint external degrees use disjoint independent Bernoulli rows. The probability each is <=gamma ell is at most
    n^(-1+gamma(1-log gamma)+o(1))
by the lower-tail entropy estimate in §3 with c=1, uniformly after those bounded deletions. The probability the path exists and both endpoints are low is therefore at most p^j times the square of this bound. There are at most n^(j+1) ordered paths. Summing gives
    n^(-1+2 gamma(1-log gamma)+o(1)) O(ell^j)=o(1)
for each j. This proves separation. In particular low vertices are independent, have disjoint neighbor sets, and any vertex is within distance 2 of at most one low vertex.

Intersect this event with (11), Delta<=C ell, and
    d_(1)+d_(2)<=d0, d0=epsilon_0 ell,
where epsilon_0>0 is a sufficiently small fixed constant chosen below. The last event is whp since d_(2)=o_P(ell). Both least-degree vertices are low if epsilon_0<gamma, so their transposition has depth exactly their degree sum by separation.

We first restrict to at most one isolated vertex; later we handle full automorphisms when there are more. Let f be any nonidentity partial isomorphism with depth d<=d0 (in particular any maximizer). Let h be the number of high vertices in its moved union U, and l the number of low vertices there. Every nonisolated low vertex in U at distance greater than 2 from all h high vertices of U has all its neighbors outside U and none of these neighbors has any other neighbor in U, by low separation. Distinct such low vertices have disjoint neighbor sets. Each therefore contributes at least one unique external neighbor, so by (9) there are at most d of them. At most h low vertices can be within distance 2 of the high vertices of U, since each high vertex can be within distance 2 of at most one low vertex. Including the possible single isolate proves

    l<=h+d+1.                                             (13)

If 1<=h<=gamma ell/6, take any one high vertex v in U. Its neighbors in U that are high number at most h-1, and its neighbors shared with other high vertices number at most 2(h-1) by (11). It can be adjacent to or share a neighbor with at most one low vertex in U, because that requires distance <=2; subtract at most 3 further neighbors for that vertex. Consequently it has at least gamma ell-3h-O(1)>=gamma ell/2-O(1) neighbors outside U having no other neighbor in U. For epsilon_0<gamma/4 this contradicts (9).

If h>gamma ell/6, at least h/2 high vertices are moved sources of f or of its inverse, since every high vertex in U is a moved source or target. Use that orientation, whose rank and moved union are unchanged; denote the high source count h_s>=h/2. Then h_s>gamma ell/12. By (13), the total moved source count t is at most h+l<=2h+d+1<=4h_s+d0+1. Choose epsilon_0 sufficiently small, say epsilon_0<min(gamma/100,gamma^2/(100C)); then t<=5h_s for all large n and
    h_s gamma ell-d Delta >= h_s gamma ell/2.
Now (8) yields Q_f>=gamma h_s ell/8>=gamma t ell/40 for large n. Union bounding (6), (7) over t>=gamma ell/12 excludes all maps of either orientation of this type with probability tending to one, exactly as in §4. In detail the exponent -gamma t ell log(1/p)/80 dominates (d0+2t)ell uniformly.

Thus on a probability-1-o(1) event no such f can move a high vertex, even if it is only a target. If h=0 all moved vertices are low, and by separation every neighbor of every vertex of U is a distinct external unique neighbor, except that a vertex can have multiple own neighbors (all unique in U). Hence (9) gives
    d>=sum_{v in U} d_v.                                  (14)
With at most one isolate and |U|>=3, this sum is strictly larger than d_(1)+d_(2), since d_(3)>=1. So no maximizing map can have |U|>=3, and the |U|=2 argument proves the transposition characterization, (1), and the precise optimal pairs. The proof covers unequal domains and ranges and does not rely on an automorphism extension theorem.

When there are at least two isolates, K=K'=n trivially by swapping them. We can further prove that every full automorphism fixes all nonisolated vertices, on the same type of probability-1-o(1) event. Any full automorphism maps isolates among themselves, so modify it to fix all isolates, leaving its action on nonisolated vertices unchanged; this is still an automorphism. For the modified map, (13) holds even with arbitrarily many isolates because none are moved, with d=0 and l<=h. The preceding small-high and occupied-edge large-high arguments apply without change. If no high vertex is moved, (14) with d=0 implies no nonisolated low vertex is moved either. Thus the modified map is identity. All full automorphisms of the original graph therefore permute only isolates. This completes the critical classification, including the case of many isolates.

## 6. Exact degree-sum pairs and lattice extrema away from the boundary

We now prove the degree-sum assertions used in §4 and Theorem B. Assume c>1. The lower degree quantile k_- is well-defined and k_-/ell->a_- by the rate estimates in §3, and similarly k_+/ell->a_+. The successive-tail ratios imply
    n Pr(B<=k_-+j) = n Pr(B<=k_-) (e^(t_- j)+o(1)),
    n Pr(B>=k_+-j) = n Pr(B>=k_+) (e^(t_+ j)+o(1))
for fixed integer j. The defining quantile crossings bound their mean parameters between 1 and e^(t_±)+o(1), so take any subsequence with the stated limits. Adjacent differences give the single-offset intensities (3). For any fixed finite tuple of distinguished vertices, condition on all internal edges. When all are absent, external degree rows are independent, and their offset probabilities have relative 1+o(1) changes from the full binomial masses by the Poisson approximation, since the mean changes by O(p). For other internal configurations, the external thresholds are shifted by bounded integers; the corresponding masses or tails change by bounded factors, and the probability of a nonempty internal configuration is O(p)=o(1). Hence all fixed mixed falling factorial moments for the lower and upper offset counts converge to the independent Poisson factorial moments. The two kinds of windows are disjoint for large n. The same thinning and Bonferroni generating function argument as in the superlogarithmic papers yields joint convergence.

The first two ordered offsets are tight and converge: the expected count below -J tends to rho exp(-t J) and hence is arbitrarily small for large J; the count at offsets <=J tends to Poisson(rho exp(t J)), and thus contains at least two points with probability tending to one as J->infinity. These cumulative counts follow from the same factorial argument for tails, or from the finite windows and the vanishing lower tail. The limiting independent Poisson process on the integer lattice has almost surely finite smallest and second smallest offsets, with multiplicities. This proves the claimed order-statistic convergence. The upper calculation requires only c>0, not c>1.

We also need exact absence of degree-sum corrections for extreme candidate pairs. On the event max codegree<=2, (12) differs from its degree sum by at most 6. Any pair minimizing (12) must therefore have both degrees <=d_(2)+6, since a pair with a larger degree has mismatch count at least d_(1)+d_(2)+1, while the two least degrees give mismatch at most d_(1)+d_(2). By tightness, for arbitrarily large fixed J the low candidate set is contained with probability arbitrarily close to one in {d_i<=k_-+J+6}. For a fixed pair and either internal edge value, the probability of both vertices meeting this last threshold is O_J(n^-2), by the binomial tail bounds and conditional independence of external degree rows. The contribution with A_ij=1 has an additional factor p. A union bound over all pairs shows no adjacency within this candidate set whp (first fix J). Conditional on both degrees and A_ij, the two external neighbor sets are independent uniform subsets of their sizes, so the probability of nonempty intersection is bounded by the product of those sizes divided by n-2, which is O_J(ell^2/n) on this candidate event. Multiplying by the preceding O_J(n^-2) degree-event probability and union bounding over pairs shows no codegree either. Let J->infinity after n. Thus every mismatch-minimizing candidate has mismatch exactly its degree sum. Conversely every pair of minimum degree sum belongs to the candidate set and has no corrections, proving (1) and the precise pair characterization for c>1.

For the high candidate set {d_i>=k_+-J}, the same degree-event and internal-edge estimates hold for all finite c>0. Intersect with Delta<=C ell to bound conditional codegree by O(ell^2/n); more formally union bound the degree event with both endpoint degrees also <=C ell and then add the global maximum-degree failure probability. So these candidate sets also have no adjacency or shared neighbors with probability tending to one in the same order of limits. Since (12) is always at most the degree sum and the top two degrees are in that set, the maximum mismatch equals d_(n-1)+d_(n), and all pairs of largest degree sum attain it. No smaller degree-sum pair can attain it. This proves (2). In the c=1 case the lower-end absence of corrections already follows from the stronger low separation in §5. Formula (4) now follows from the order-statistic convergence and the exact identities.

For example if np=c ell+O(1) with fixed c>1, a more explicit center is
    k_-=a_-ell+(log ell)/(2t_-)+O(1),
    k_+=a_+ell-(log ell)/(2t_+)+O(1).
This follows by retaining the Stirling prefactor ell^-1/2 and Taylor-expanding the entropy at a_± for deviations O(log ell); the outer-tail geometric factor has a fixed positive limit. Testing centers plus/minus a sufficiently large constant then locates the quantile. The O(1) lattice oscillations explain why (4) is stated along subsequences rather than as an unconditional continuous law.

## 7. General boundary lattice law and fixed minimum-degree windows

Let c_n=np/ell->1. Write B~Bin(n-1,p), F(k)=Pr(B<=k) and F(k)=0 for negative integer k, and k_n=min{k>=0:n F(k)>=1}. Then k_n=o(ell), by the lower-tail estimate for every fixed small positive a in §3. For nonnegative j=o(ell), the adjacent lower-tail ratio obeys
    F(j-1)/F(j) <= C j/ell ->0
uniformly in this range (zero at j=0): the exact preceding mass ratios are bounded by C j/ell, and summing the geometric tail gives the stated bound. Similarly F(j+1)/F(j)->infinity uniformly for j=o(ell). Thus
    nF(k_n-2)->0,     nF(k_n+1)->infinity.
The first follows from nF(k_n-1)<1, the second from nF(k_n)>=1. In particular both least degrees belong to {k_n-1,k_n,k_n+1} whp, with impossible negative degrees ignored, by the union bound and lower-threshold second moment of §3.

For any sequence of lower thresholds j_n=o(ell) with nF(j_n)->rho finite, the count of vertices <=j_n converges to Poisson(rho). Indeed for v fixed distinct labels the probability of all such lower-degree events conditional on no internal edges is the vth power of the external binomial tail. This tail is between F(j_n) and F(j_n)/(1-p)^(v-1), by conditioning on the omitted independent trials. Any internal edge only decreases the conditional lower-degree probability. Thus the vth factorial moment is asymptotic to (nF(j_n))^v whenever this is positive (if it tends to zero, first moment suffices), since the empty internal graph has probability 1-o(1). Bonferroni thinning again proves the Poisson limit. If nF(j_n)->infinity the count exceeds one whp by the second moment. These arguments require no bounded tail-shift ratio at the low boundary.

Along any subsequence take limits
    rho_-=lim nF(k_n-1) in [0,1],
    rho_0=lim nF(k_n) in [1,infinity].
If rho_->0 then rho_0=infinity; if rho_0<infinity then rho_-=0, by the vanishing adjacent-tail ratio. By (1), the following complete subsequential description of depth follows:
* If rho_0 is finite, count at degree k_n tends to Poisson(rho_0); depth is 2k_n, 2k_n+1 or 2k_n+2 according as that count is at least two, one or zero, up to an event of probability tending to zero.
* If rho_->0 (hence rho_0=infinity), count at degree k_n-1 tends to Poisson(rho_-); depth is 2(k_n-1), 2k_n-1 or 2k_n according as that count is at least two, one or zero.
* If rho_-=0 and rho_0=infinity, depth is exactly 2k_n whp.
This includes k_n=0 by the convention F(-1)=0. All limiting probabilities follow from the Poisson formula. If desired these depth limits are jointly independent of the upper-degree lattice limits in §6: the same mixed factorial argument conditions on internal edges, upper tails have bounded shift ratios, and lower-tail conditions are only diminished by internal edges, so the nonempty internal configurations give negligible relative contribution.

For the fixed window np=ell+(k-1)log ell+w+o(1), direct binomial mass estimates at each fixed nonnegative j yield
    n Pr(B=j) ~ e^(-w) ell^(j-k+1)/j!.
Thus whp no degree <=k-2 occurs, the number of degree k-1 vertices tends to Poisson(rho) with rho=e^(-w)/(k-1)!, and there are at least two degree k or lower vertices whp. Formula (5) follows from (1). For k=1 this is the usual connectivity-threshold isolated-count window, but the result gives the stronger exact maximum partial-symmetry rank: depth 0,1,2 according as the number of isolates is >=2,1,0.

## 8. Combined range and review scope

Together with the accepted Critic classification 084dacb2ff5911e2d2be0784b9a1897ebcd6fa12 for np/log n->infinity and the three A25 superlogarithmic fluctuation manuscripts, the random-model upper partial-symmetry rank is now identified over every rare-density scale (by subsequences when ratios fail to converge): subcritical full automorphism via isolates; critical/finite logarithmic exact degree-sum depth and lattice statistics; superlogarithmic transposition rigidity with zero-noise, marked-PPP and shifted-Gumbel fluctuations. The present rigidity proof is self-contained and does not invoke a graph reconstruction theorem or previously known robust asymmetry result. The general occupied-edge tilt (6) and critical low-neighborhood separation (13)-(14) are the key new proof ingredients.

Independent review and priority comparison remain necessary. Ordinary asymmetry and minimum-degree threshold laws themselves are classical; no novelty claim is made for those standard facts. The strengthened exact maximum-rank depth and partial-isomorphism classification, including unequal domain and range and the degree-sum identity at the boundary, are the intended new companion results. No original count increment, no Lean probability formalization, and no solution of the deterministic exact finite-n minimum Q1 claimed.
