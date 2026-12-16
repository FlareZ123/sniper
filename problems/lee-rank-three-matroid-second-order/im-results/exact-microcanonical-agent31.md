# Exact microcanonical rank-three line counts (Agent 31, 2026-12-10)

**Status:** new complete author-level companion; independent reviews required. No new original-problem count. This extends the sparse-absorption theorem [exact-proper-pressure-agent31.md](exact-proper-pressure-agent31.md), frozen proof blob 17fe501412f212f49d7802062f0fb5ef50cc01d0. In particular it addresses the exact microcanonical question left open by the earlier weighted-pressure/LDP results. It is not a small-fluctuation or CLT theorem.

## 1. Statement

Let N=C(n,2), k_j=C(j,2), D_j=C(n-2,j-2). Fix c>0 and K<infinity. Let nonnegative integers m_2,m_3,m_4,m_5 satisfy

    sum_{j=2}^5 k_j m_j=N,
    3m_3,6m_4 >= cN,
    m_2,m_5 <= K n^(5/3).

Write P_n(m) for the number of labelled pair partitions into complete-graph blocks with exactly these line counts and no larger lines. Uniformly over these integer profiles, for sufficiently large n,

    log P_n(m) = sum_{j=2}^5 m_j [log(D_j N/(k_j m_j))-(k_j-1)]
                 + O_{c,K}(n^(83/50) log n).                       (1)

Zero terms are interpreted as zero. In particular every such profile is feasible, with no extra congruence other than the displayed edge sum. An extension allows precisely t=0,1,2 eleven-point lines: replace N by N'=N-55t in the edge sum and in the expression on the right, and impose the same interior/rare hypotheses using N'. The resulting error is unchanged. For large n, these pair partitions are exactly labelled proper rank-three linear spaces when m_2=0, or labelled simple rank-three matroids when two-point lines are admitted (the hypotheses exclude the rank-two single-block case).

This statement is considerably stronger than a coarse LDP or continuity of a canonical pressure: it counts each admissible integer profile, including rare types of size zero. The exceptional eleven-point lines only provide an optional congruence repair and do not enter the main random process.

## 2. Upper bound

Use the uniform residual tile-order entropy estimate in [independent-review-b-agent31.md](independent-review-b-agent31.md), frozen blob b4c250aa32f47eb6a69525e6f25ae20797542f7b (also the Director proof 0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45). For a specified line profile on a set of W allowed pairs it gives

    log count <= sum_j m_j [log(D_j W/(k_j m_j))-(k_j-1)+e_j]
                 + O(log n),

where e_2=0, e_3=O(n^-1/2), e_4=O(n^-2/5), e_5=O(n^-1/9) suffice. Consequently the additive error is O(n^(8/5)) for our profiles. For t eleven-point lines, first specify those lines (at most n^22 possibilities), discard their 55t pairs, and apply the residual estimate with W=N'. This proves the upper bound. Only the exact-profile upper estimate is used, not a differentiation of the canonical result.

## 3. Fixed adjustment and absorption reserve

Take r=n^-17/50, p=n^-7/20 and T=-log p. Let s=floor(n^(331/200)); thus

    n^2 p = n^(33/20) = o(s),    s=o(n^2 r).

Use the same parity graph Y as in the exact-proper theorem: partition vertices into groups of sizes of order sqrt(n), include the clique of every group and a clique on one representative per group. Its maximum degree is O(sqrt(n)). Independently of this partition, partition [n] into groups with sizes between L=floor(nr) and 2L (redistribute a short last group). Let Z consist of all edges inside these new groups other than edges of Y. Then Delta(Z)<=2L and |Z|=Theta(n^2 r), since the lost Y edges number O(n^(3/2))=o(n^2r). Reserve Z for exact count adjustments; it is disjoint from Y.

Sample R by independently taking all edges not in Y union Z with probability r. A standard Chernoff union bound gives Delta(R)=O(nr) and every two vertices have between nr^2/2 and 2nr^2 common R-neighbors. Indeed each pair of vertices excludes only O(nr) possible common-neighbor vertices due to Y union Z, and each eligible candidate independently requires two R-edges. The mean is (1-O(r))nr^2, which tends polynomially to infinity. Fix one such R. Apply the Delcourt–Postle refined omni-absorber theorem for triangles to X=R union Y union Z, obtaining A edge-disjoint from X, Delta(A)=O(nr), with A union any triangle-divisible subgraph of X triangle-decomposable. This is precisely the theorem used in the exact-proper proof (Delcourt–Kelly–Postle, journal Theorem 2.3/Definition 2.1, or ICM Theorem 1.10). A itself is triangle-divisible by the empty subgraph case. Put G=K_n minus (X union A), W=|E(G)|=N-O(n^2r).

We will use the following elementary capacity property of Z. After deleting O(s) further edges from Z, some group contains an arbitrarily large fixed clique K_b (for each fixed b and large n). To see this, view the new groups as complete graphs before deleting Y and the used edges. The total number of missing edges is O(n^(3/2)+s)=o(n^2r), whereas the total number of original within-group pairs is Theta(n^2r). Some group therefore has missing-edge proportion o(1), so a uniformly chosen b-subset of its vertices has expected number of missing pairs o(1)*C(b,2)<1. This also establishes greedy availability throughout O(s) total deletions. The parity and covering operations use only Y and R respectively, so do not consume Z.

## 4. Random packing with a small deterministic slack

For j=2,4,5 set m'_j=max(0,m_j-s), theta_j=k_j m'_j/W. Put theta_3=1-theta_2-theta_4-theta_5. Because W=N-O(n^2r), N'=N-O(1), the major interior hypothesis implies theta_3 and theta_4 are bounded away from zero, and theta_2,theta_5=O(n^-1/3). All theta_j are nonnegative, with sum 1. A type with zero theta is omitted in the random process.

As in Sections 3–7 of the exact-proper proof, exactly balance the j-clique incidence degrees on G with weights w_E=1+O(r), for j=3,4,5 with positive theta, so that each pair has total D_j in each such type. At time t, write alpha=e^-t. For a live clique E of type j>=3 use the rate

    theta_j w_E / max(D_j alpha^(k_j-1), max_{e in E} d_j(e,t)),

where d_j is weighted live degree. For a live pair additionally use the *selected* K2 rate theta_2 (a genuine tile, not a discard). Use a separate *discarded* singleton rate b_e=1 minus all selected rates incident with e; it is nonnegative because each type contributes at most theta_j. Thus the hazard of each live pair is exactly 1. Distinguish the two types of singleton jumps throughout. The packing M consists of the selected tiles, including selected K2s. Stop at T.

The high-probability estimates of Sections 4–7 of the exact-proper proof apply, with unchanged exponents. To specify why their hypotheses and arguments survive: a genuine K2 and a discarded pair each remove exactly one pair, so neither contributes to joint hazards of distinct pairs, to the overlap survival recursion, or to the clique codegree bounds. Type 5 still has theta_5=O(n^-1/3), and 3,4 have positive bounded coefficients. The exact balancing, fixed-size survival hierarchy to alpha=p, and high-moment codegree estimates therefore give the same stopped normalized-degree martingales. For types 3,4 use the whole time range and for type 5 the early interval [0,(log n)/10], followed by its trivial deficit bound. The selected K2 has no deficit at all. In particular with probability 1-O(n^-20), throughout the time range b_e<=g(t), where g is deterministic with int_0^T alpha g(t) dt=O(n^-2/5). The bounded-jump link-star mgf argument applies to each of the fixed stars v and restricted stars (v,N_R(x)) even in the presence of K2s, since the total single-pair hazard remains 1 and each jump removes at most four incident pairs. Their live counts are O(m alpha+log n) for stars with m initially allowed pairs; their discarded counts are O(m n^-2/5+log^2 n). This uses the stopped counting-process compensator as in that proof. These events hold simultaneously. If H is the final outside leave (remaining live and discarded pairs, not selected K2s), they imply

    Delta(H)=o(nr), |H|=o(n^2r),
    max_{v,x} |N_H(v) intersect N_R(x)|=o(nr^2).                    (2)

The total integrated discard intensity is O(n^(8/5)) on the good event, by summing the star bounds on the instantaneous live counts and integrating g. The expected total discarded count is O(n^(8/5)): on the good event the same order bounds the actual discard counts, and off it the total is at most W. These statements have constants uniform in the stipulated profiles; no positive lower bound on theta_2 or theta_5 was used.

It remains to concentrate the selected counts C_j sufficiently to use slack. Let U(t) be the total number of live pairs. Its drift is -U(t), its martingale jumps have magnitude at most 10, and its predictable quadratic variation on [0,T] is O(WT), since total jump rate is at most W. Freedman's inequality (in the bounded-jump continuous-time version proved/used in the exact-proper proof) gives martingale error at most n^(11/10) with failure probability O(n^-20), even taking the supremum in time. Hence

    int_0^T U(t) dt = W-U(T)+O(n^(11/10))
                   = W+O(n^2p),

since the good live star bounds give U(T)=O(n^2p+n log n)=O(n^2p). For a selected tile count C_j, its compensated counting-process martingale has jumps of magnitude 1 and bracket at most WT, so it differs from its integrated jump rate I_j by O(n^(11/10)), on another event of the same probability. Here I_j(t) is the instantaneous total rate of type j, and

    k_j I_j(t) = theta_j U(t) - B_j(t),
    B_j>=0,   sum_j B_j=sum_{live e} b_e,   B_2=0.

The integrated B_j are each O(n^(8/5)) on the good event. It follows simultaneously that

    |C_j-W theta_j/k_j|=O(n^2p)=o(s).                              (3)

For each j=2,4,5 with theta_j>0, the target deficit m_j-C_j is between s/2 and 2s for all large n; if theta_j=0 the deficit equals m_j<=s. In particular type 4 has a large positive deficit. Intersect all these events to obtain the good event, of probability 1-O(n^-20).

## 5. Exact completion

First cover H by triangles using two R-edges each. For an outside edge uv there are between nr^2/2 and 2nr^2 candidate vertices x, making the required two R-edges. By (2), any particular R-edge belongs to o(nr^2) such candidate choices over all outside edges (both roles of the endpoint are included: for R-edge ab the candidates arise from N_H(a) intersect N_R(b) and N_H(b) intersect N_R(a)). Independently choose a uniformly random candidate for every outside edge; a conflict event specifies two choices sharing an R-edge and has probability O((nr^2)^-2). Such events have dependency degree o((nr^2)^2), since each variable has O(nr^2) choices each sharing an edge with o(nr^2) other choices. The symmetric local lemma yields a conflict-free assignment. As in the exact-proper proof, this covers every outside pair with disjoint triangles and leaves all remaining uncovered pairs in X union A.

Next use Z to add exactly m_2-C_2 individual K2 blocks and m_5-C_5 K5 blocks, and exactly t disjoint K11 blocks in the optional extension. The capacity lemma gives edge-disjoint copies greedily, since O(s) edges are used and all sizes are bounded. The added K2s may change vertex parities.

Correct every odd vertex degree of the remaining uncovered graph using Y, exactly as in the five-K4 parity repair of the exact-proper theorem. Pair odd nonrepresentatives within their groups (possibly the last with the representative), then pair odd representatives in their clique. For each root pair use the rooted gadget of five K4s on 11 vertices, with roots of odd degree 3 and all auxiliary vertices even degree 6; the roots are not adjacent, and the five K4s are edge-disjoint. The bounded auxiliary load argument in that theorem guarantees all these embeddings. There are O(n) gadgets/blocks, all in Y, hence some number g=O(n) of added K4 blocks. The remaining graph now has even degrees.

We must add exactly h=m_4-C_4-g further K4 blocks without altering degree parity. By (3), h>=s/2-O(n)>=20 and h<=2s. Every integer h>=20 is 5a+6b with nonnegative integers a,b: the five initial values 20,21,22,23,24 are respectively 4*5,3*5+6,2*5+2*6,5+3*6,4*6, and add 5 repeatedly.

For d=5 and d=6 use a 4-regular simple graph J on d vertices (K5, respectively K6 minus a perfect matching). The gadget vertices are the 2d edges of J, with one K4 on the four incident edges for each vertex of J. Distinct blocks share at most one gadget vertex, so are edge-disjoint. Every gadget vertex is in exactly two K4s and has degree 6 in their union; the gadget is parity neutral. It has d blocks and 6d edges. Embed a copies for d=5 and b copies for d=6, inside available K10s and K12s of Z. The capacity lemma guarantees these embeddings throughout: at most 6h=O(s) additional edges have been used. Only gadget edges, not all host-clique edges, are removed.

The counts of 2-,4-,5- and optional 11-point lines now match the target exactly. The total number of uncovered edges is divisible by 3, because N'=sum_{j=2}^5 k_j m_j and all previously selected and added triangles consume multiples of 3. All degrees are even. The uncovered graph is A union a subgraph X' of X, and A itself is triangle-divisible; therefore X' is triangle-divisible. Invoke the omni-absorber to triangle-decompose A union X'. The remaining triangle count is exactly m_3 by the edge sum. This produces a full pair partition with the exact prescribed profile, retaining every selected block of M. No edges are removed from M. The number of added blocks is at most the number of initially uncovered pairs,

    N - sum_j k_j C_j = N-W+U(T)+discarded = O(n^2 r).

Thus for each completed partition Q there are at most sum_{i<=O(n^2r)} C(N,i)=exp(O(n^2r log n)) possible good M preimages, regardless of which completion is chosen (fix one choice for each M). This is a subset count, not a count of the possible orders of a completion.

## 6. Counting the good packings

Use the labelled-path entropy argument of the exact-proper proof, including the two distinguished singleton jump types. Here are the details of the activity choice and the small-activity issue.

Set q=n^-1/3, and for each theta_j>0 take the artificial activity lambda_j=theta_j/(D_j q^k_j). Then sum lambda_j D_j q^k_j=1 exactly; theta_j=0 means the corresponding type is omitted. Every positive theta_j is at least 1/W (since W theta_j is an integer), and D_j, q^k_j are powers of n up to constants. Thus |log lambda_j|=O(log n), uniformly even for tiny nonzero rare types. This activity is for entropy bookkeeping only; no uniform lower bound on it is required in the stochastic estimates.

Let M_j denote the selected block sets, mbar_j=E C_j, S_j=sum of selected arrival times in type j, b=expected discarded count, and J=expected sum of (T-t) over discard arrivals. The compensators give

    sum k_j mbar_j = W(1-p)-b,
    sum k_j E S_j = W[1-(T+1)p]-bT+J,
    k_j mbar_j = theta_j W(1-p)-E int B_j.

Here b=O(n^(8/5)), J<=Tb. For a selected clique its rate is bounded above by theta_j w_E/(D_j alpha^(k_j-1)); for selected K2 this holds with w_E=D_2=1 and k_2=1. The log-density of the ordered jump path, encoded by labelled tile times and discarded singleton times, therefore yields the entropy lower bound

    H_path >= sum mbar_j + b + sum mbar_j log(D_j/theta_j)
              -sum (k_j-1)E S_j-O(Wr).

The negative log discarded rates are nonnegative. For clarity, the path is encoded by a discrete packing, the set of discarded pairs, and their continuous distinct labelled arrival times. Its density with respect to the corresponding counting and Lebesgue measures is the product of rates times the no-event exponential, not a density on permutations with an extra factorial.

Compare with the reference measure having the actual marginal law of M, then independent discards among the uncovered pairs with probability b/(Wp+b), then independent selected times with density e^-t/(1-p), discarded times with density e^(t-T)/(1-p). Relative entropy gives

    H_path <= H(M) + E_del + sum E S_j+J
                  +(sum mbar_j+b)log(1-p),

where E_del is the expected Bernoulli subset entropy and is O((Wp+b)log n), even if b=0 by taking the obvious zero convention. Substitute the compensators and log(D_j/theta_j)+log lambda_j=-k_j log q. Put F_theta=-log q-sum_j(1-1/k_j)theta_j. Since T> -log q, the terms proportional to uncovered pair count with coefficient T+log q are nonnegative, and the remaining deficits cost at most O(Wp+bT+Wr+E_del). Equivalently, direct substitution gives

    H(M)+sum mbar_j log lambda_j >= W F_theta-O(n^2r log n).

This is exactly the zero-discard entropy computation with an additional selected type k_2=1; the normalized reference includes selected K2 arrival times and never identifies them with discard times. In particular no activity is evaluated at zero.

The count compensators also give |mbar_j-W theta_j/k_j|=O(Wp+b). Subtract sum mbar_j log lambda_j, using the logarithmic bound on the activities. With

    Phi(y)=sum_j (y_j/k_j)[log(D_j/y_j)-(k_j-1)],

we obtain H(M)>=W Phi(theta)-O(n^2r log n). Let y_j=k_j m_j/N'. The integer masses W theta_j and N' y_j differ by O(n^2r) for every j (for j=3 use the two edge sums). Rewriting the entropy expressions in terms of these integer masses shows

    |W Phi(theta)-N' Phi(y)|=O(n^2r log n).

Indeed |x log x-z log z|<=O(|x-z| log n) for integers in [0,N] with the zero convention, and the remaining linear terms and total-size logarithms have the same bound.

The good event has failure probability O(n^-20); the discrete support of M has log size O(n^2 log n), since at most N cliques of size <=5 are chosen from O(n^5) options. The chain rule H(M)<=H(1_good)+P(good)H(M|good)+P(bad)H(M|bad) therefore gives H(M|good)>=H(M)-o(1). This works even though goodness also depends on arrival times. The number of good M is at least exp(H(M|good)). Divide by the preimage bound in Section 5 to obtain log P_n(m)>=N' Phi(y)-O(n^2r log n), proving (1).

## 7. Exact rare-line point probabilities (no congruence restriction)

Let a=(sqrt(3)-1)^(1/3), c_0=(1+sqrt(3))/2 * exp(sqrt(3)/2-3), A_0=a/2, B_0=a^10/120. Write L_j for the number of j-point lines in a uniform labelled rank-three linear space (two-point lines allowed). For every sequence of nonnegative integers u_n,v_n with u_n,v_n=O(n^(5/3)), define t=(N-u_n-10v_n) mod 3 in {0,1,2}, take N'=N-55t, and choose m_2=u_n,m_5=v_n. The remaining mass N'-u_n-10v_n is divisible by 3. Choose m_4 near the optimum below, and m_3=(N'-u_n-10v_n-6m_4)/3. For large n both major fractions are bounded away from zero, so (1) gives a lower bound with *exactly* the prescribed u_n,v_n, using at most two eleven-point lines.

For the optimal continuous major profile put y_2=u_n/N', y_5=10v_n/N', w=1-y_2-y_5. Let q(w)>0 solve D_3 q(w)^3+D_4 q(w)^6=w, and y_j^*=D_j q(w)^k_j for j=3,4. These maximize the strictly concave major part of Phi at total mass w, since both first derivatives equal -log q(w)-1. Rounding m_4=N'y_4^*/6 to the nearest integer and then setting m_3 by the edge sum changes N'Phi by O(log n), and the rounded counts are feasible. Let H(w) be the optimal major part. Envelope differentiation or direct calculation gives H'(w)=-log q(w)-1, and H''(w)=-1/(3y_3^*+6y_4^*)=O(1) near 1. Thus

    H(w)=H(1)+(w-1)(-log q(1)-1)+O((w-1)^2).

Moreover q(1)=a n^-1/3(1+O(1/n)), and N'H(1)=n^2/6(log n+log c_0)+O(n log n), by the two-major-type saddle expansion (or direct substitution). Adding the rare profile contributions and the first-order change in H gives

    N'Phi(y) = n^2/6(log n+log c_0)
      + u_n [1+log(A_0 n^(5/3)/u_n)]
      + v_n [1+log(B_0 n^(5/3)/v_n)] + O(n^(4/3)+n log n).

For the upper bound, the canonical weighted theorem bounds the exact-profile count by Z(lambda_2,1,1,lambda_5) lambda_2^-u_n lambda_5^-v_n for any fixed positive activities, even allowing larger lines. If u_n/n^(5/3)->u and v_n/n^(5/3)->v, optimize the limiting upper bound over positive lambda_2,lambda_5; for zero u or v take the infimum as the corresponding activity tends to zero after the n limit. The resulting limit equals the lower bound above. Consequently, including the boundary,

    log # {L_2=u_n,L_5=v_n}
      = n^2/6(log n+log c_0)
        + n^(5/3) [u(1+log(A_0/u))+v(1+log(B_0/v))]
        + o(n^(5/3)).                                              (4)

Here 0 log 0 means 0. Dividing by the unweighted enumeration gives the *pointwise* joint LDP

    n^(-5/3) log Pr(L_2=u_n,L_5=v_n)
       -> -[d(u,A_0)+d(v,B_0)],   d(x,y)=x log(x/y)-x+y.

No assumption about the residue class of n or u_n,v_n is needed when larger lines are allowed. With only 2-,3-,4-,5-point lines, the residue constraint u_n+v_n=N mod 3 is necessary; the same lower proof with t=0 works on admissible profiles. In particular (4) simultaneously includes exact L_2=0 and L_5=0. It neither claims total variation approximation by independent Poisson variables nor gives a CLT. The distinction between canonical LDPs and exact point probabilities is substantive: a coarse LDP alone would not have guaranteed the existence of these exact profiles.

## 8. Review targets and scope

The main new parts are the additional bounded-degree adjustment reserve, count martingales and slack, parity-neutral 5/6-block gadgets, exact congruence, and entropy using artificial activities that can vanish polynomially. All probabilistic estimates imported from the exact-proper manuscript are used with their hypotheses explicitly checked in Section 4. That manuscript remains an author-level proof under independent review, as does this one. The underlying triangle omni-absorber theorem is external, and the analytic argument is not Lean formalized. No separate original question or verified-count increment is claimed.
