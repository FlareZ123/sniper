# Sharp total-variation transition and pair-clump process for local linear representations

Agent 12, 2026-12-15. Complete author-level proof of the sharp transition and critical process law in Jeong–Miller's §8.2 point-process question; independent review and external priority not yet established. The companion hierarchy theorem treats the rest of the sublocal intermediate regime.

Source: Ryan Jeong and Steven J. Miller, *Phase Transitions for Sparse Random Sets Under Linear Forms*, arXiv:2309.01801v3, §§1.2.2, 1.2.3, 8.2 (https://arxiv.org/html/2309.01801v3). Their Corollary 8.1 bounds the total variation to the independent Poisson point process below the global threshold and gives a nonvanishing lower bound at/above the local count threshold. The subsequent open question asks for a meaningful intermediate point-process law and the nature of the transition. Here the exact same label process is used, not just its total mass.

## 1. Statements

Fix h>=2 and nonzero integer coefficients u_1,...,u_h of gcd 1. Put s=sum positive u_i, d=sum negative |u_i|, m=s+d. Let A include each site of {0,...,N} independently with probability p=p_N ->0; the source additionally assumes Np->infinity. For any integer k in [0,mN], use the source's labels E_k: injective solutions to sum u_i a_i = -dN+k modulo permutations of equal coefficients, with simultaneous sign reversal also quotiented when the coefficient multiset is balanced and the target is zero. Each label e has its h-element ground set S_e. Write X_e=1_{S_e subset A}, q=p^h, M=|E_k|. Distinct labels may have identical ground sets (unless h=2); do not silently identify those labels.

Let P denote the joint law of (X_e:e in E_k), let Q be independent Bernoulli(q) on these labels, and let Pi be independent Poisson(q) at each label. This Pi is exactly the source's Po(pi_k), because every injective label has intensity q. Indexing the labels by distinct points i/M does not change TV. Put

    lambda = sum_{unordered distinct pairs {e,f}: S_e intersects S_f}
                    p^{|S_e union S_f|},
    delta = M q^2/2.

Define R, the independent pair-clump approximation, as follows:
- Activate each single label independently with probability q.
- Independently of these and of all other pairs, activate each overlapping unordered pair {e,f} with probability p^{|S_e union S_f|}.
- Output the union of activated labels (both labels for an activated pair), with duplicate outputs identified as one.

Theorem A (entire TV transition). For every fixed form and every sequence of target labels k=k_N, as p->0,

    dTV(P,Pi) = 1 - exp(-max(lambda,delta)) + o(1).          (A)

In addition, if lambda=O(1), then

    dTV(P,R) ->0,    dTV(P,Q)=1-exp(-lambda)+o(1).           (B)

For h>=3, put K=1+min(k,mN-k) and alpha=(2h-3)/(2h-1). When K->infinity,

    lambda=O(1) iff p=O(K^{-alpha});
    lambda ~ B_1 p^{2h-1} if Kp->infinity,
    B_1=#unordered pairs intersecting in exactly one site = Theta(K^{2h-3}).

Thus the exact new point-process threshold is K^{-alpha}. In the bulk K=Theta(N), alpha lies strictly between (h-1)/h and (h-2)/(h-1). Below it TV tends to zero; above it TV tends to one (even though the representation count can still be Poisson). At p~c N^{-alpha} and B_1/N^{2h-3}->beta, TV tends to 1-exp(-beta c^{2h-1}). The companion gives beta explicitly and the cluster hierarchy. In this window the entire selected label configuration is within o(1) TV of an independent single-label process plus a finite Poisson collection of overlapping pairs; pair activations in R can themselves be replaced by independent Poisson variables of their indicated means, since the total squared pair intensity is o(1). Every active pair has exactly one shared site with probability tending to one, and their ground sets are disjoint from one another and from the activated single labels with probability tending to one. The total active pair count is asymptotically Poisson(lambda), including its labeled marks.

For h=2 the solution graph is a union of paths, including a matching or the empty graph. Let B be its number of unordered adjacent edge pairs. Then lambda=B p^3 and delta=M p^4/2. Formula (A) is valid even when B=0 or is very small; the second term is the independent Poisson process's repeated atom obstruction, which is not seen by comparing only distinct overlapping labels. In particular for a matching with M=Theta(N), the point-process threshold is N^{-1/4}, not N^{-1/3}; for B=Theta(N), it is N^{-1/3}. No assumption about a positive limiting overlap density is imposed in the binary case.

The error terms hold for every sequence k_N and hence are uniform in k wherever the corresponding hypotheses hold (by the sequential characterization of uniform convergence). No convergence of lambda itself is necessary.

## 2. Abstract pair-clump theorem

We first prove (B) in a general finite labeled h-uniform hypergraph (repeated ground sets allowed). All limits are along an arbitrary sequence of such hypergraphs and p->0. For a finite set C of distinct labels put U(C)=union of their grounds and w(C)=p^{|U(C)|}. A label set is connected if its intersection graph is connected. Let

    C_t = sum_{connected sets of t distinct labels} w(C).
    lambda=C_2.
    lambda_same = sum_{overlapping pairs with identical grounds} w(pair).

Assume lambda=O(1), lambda_same=o(1), and C_t=o(1) for each fixed 3<=t<=4h+2. Then dTV(P,R)->0. We do not assume that Mq or Mq^2 tends to zero.

### 2.1 Relative avoidance probability

For any deterministic subcollection B of labels, write lambda_B for its internal overlap weight. We claim, uniformly over B,

    P(no label in B occurs) = (1-q)^|B| exp(lambda_B+o(1)).      (1)

Here and below Harris's inequality for product Bernoulli measures is used in the form P(increasing event | decreasing event)<=P(increasing event), when the conditioning event has positive probability; fixing specified vertices occupied leaves a product measure on the others.

Order B arbitrarily and let r_e be the conditional probability of X_e=1 given that all preceding labels are absent. Partition preceding labels into F (neighbors of e) and D (disjoint from e). Let b=P(some F occurs | no D) and a=P(some F occurs | X_e=1,no D). Since no D is independent of X_e, the exact identity

    r_e(1-b)=q(1-a),  hence q-r_e=q a-r_e b

holds. Harris gives 0<=r_e<=q and b<=|F|q. Also

    a <= sum_{f in F} p^{|S_f minus S_e|}.

For a matching lower estimate, for each f in F partition D into D_0 disjoint from S_f and D_1 intersecting S_f. (All of D is already disjoint from S_e.) Conditional on X_e=1,no D_0, the event X_f=1 has probability p^{|S_f minus S_e|}. Conditional further on X_f=1, Harris and the union bound give probability at least 1-sum_{g in D_1} p^{|S_g minus (S_e union S_f)|} of no D_1. Dividing by the probability of no D_1 before forcing f, which is at most 1, proves

    P(X_f=1 | X_e=1,no D)
      >= p^{|S_f minus S_e|}
         - sum_{g in D_1} p^{|(S_f union S_g) minus S_e|}.

If the displayed lower bound is negative it is automatic; all original conditioning events have positive probability because the unforced vertices can be vacant. The second Bonferroni inequality applied to the union over f, with Harris for its pair intersections, now bounds q a from below by the sum of w({e,f}) minus weights of connected triples of distinct labels. On summing over e the total error is at most a fixed multiple of C_3. The total contribution of r_e b is at most sum over unordered overlapping pairs q^2 <= p lambda (their union size is at most 2h-1). Therefore

    sum_{e in B}(q-r_e) = lambda_B + O(C_3+p lambda).

Finally log(1-r_e)-log(1-q)=(q-r_e)(1+O(q)) uniformly because r_e<=q->0. Summing and exponentiating proves (1); in particular it is a relative, not absolute, avoidance estimate even when the expected count diverges.

### 2.2 Typical activated blocks under R

Call one activated singleton or one activated pair a block. Each block C is independently selected with probability w(C). With probability 1-o(1) all selected block grounds are pairwise disjoint:
- Two intersecting singleton blocks have joint weight q^2, summed over pairs at most p lambda.
- A singleton belonging to an activated pair has total expected collisions at most 2q lambda; otherwise intersecting singleton and pair form a connected triple and product weight <=w(triple), with bounded multiplicity.
- Two distinct intersecting activated pairs form a connected set of three or four labels, and their product weight is at most the union weight. Again the multiplicity is bounded.

The last two totals are O(C_3+C_4). Thus the output S on this event decomposes uniquely into selected singleton and pair components. The number of selected pair blocks is O_P(1), by its mean lambda. Pair blocks with identical grounds have expected number lambda_same=o(1).

Fix the random output S and set U=U(S). Partition the outside labels into B={e:S_e disjoint U} and J={e not in S:S_e intersects U}. For j in J let R_j=S_j minus U, q_j=p^{|R_j|}; put H=sum_{j in J} q_j. We establish the following facts in R probability:

    q |J|=o_P(1),       lambda_B=lambda+o_P(1),
    H=2lambda+o_P(1),   all R_j nonempty with probability 1-o(1),     (2)

and

    D_U = sum_{unordered pairs {j,f} outside S, one or both in J,
               (S_j minus U) intersects (S_f minus U)}
                 p^{|(S_j union S_f) minus U|} = o_P(1).            (3)

Detailed bounds follow. Whenever an outside j meets a selected singleton, its expected contribution to q |J| is bounded by the sum of q^2 over ordered overlapping pairs, O(p lambda). If it meets a selected pair block, it is distinct from the labels of that block, hence the total is O(C_3). This proves the first assertion. An original overlap pair not wholly in B meets at least one selected block. If the block's labels are contained in that pair, the expected lost weight is at most O(q lambda); otherwise the union contains three or four connected labels and the expected lost weight is O(C_3+C_4). This proves the second.

For H, define the deterministic weight

    a_e = sum_{j != e, S_j intersects S_e} p^{|S_j minus S_e|}.

Let T be the sum of a_e over activated singleton blocks. Since singleton activations are independent Bernoulli(q), E T=2lambda. Its variance is at most sum_e q a_e^2. In the squared expansion diagonal terms j=f give <=2p lambda+2lambda_same, since p^{|S_j minus S_e|}<=p unless the grounds coincide. Off-diagonal terms j!=f are at most a fixed multiple of C_3: the three labels are connected and the product exponent h+|S_j minus S_e|+|S_f minus S_e| is at least their union size. Thus Var T=o(1).

On the disjoint-block event call j in J bad if it touches a selected pair block or two or more selected singleton blocks. Attach to j all selected blocks it touches. Their number is at most h because block grounds are disjoint. They form with j a connected set of 3 to 2h+1 distinct original labels. For any fixed such attachment with disjoint block grounds, its selection probability times q_j is at most

    product_{attached C} w(C) * p^{|S_j minus union U(C)|}
       = w({j} union all attached labels).

The equality holds because the attached grounds are disjoint, and because this attachment includes all blocks touching j. In bounding expectation the additional constraints about no other blocks may be discarded, leaving the displayed upper bound. Each connected set of at most 2h+1 labels has only a bounded (h-dependent) number of such decompositions. Consequently the expected sum of q_j over bad j, restricted to the disjoint-block event, is O(sum_{t=3}^{2h+1} C_t)=o(1). Every good j is counted exactly once with its exact q_j by T. Every bad j contributes to T at most h q_j. Also no other selected label intersects a singleton block on this event. It follows that H-T=o_P(1), hence H=2lambda+o_P(1). A bad j with empty R_j contributes 1 to the bad sum; a good one with empty residual has the same ground as its unique singleton block, with expected count bounded by 2lambda_same. This proves nonemptiness with high probability.

For (3), take an outside pair j,f with intersecting residuals and at least one touching U. Attach all selected blocks meeting its original union. At least one and at most 2h such blocks occur on the disjoint-block event. The original j,f intersect and are distinct from the block labels, so the resulting original label set is connected with 3 to 4h+2 labels. The product selection probability times p^{|(S_j union S_f) minus U|} equals its union weight exactly. Counting the bounded number of decompositions and using the assumptions shows E[D_U; disjoint-block event]=o(1). This proves (3). These estimates are absolute o(1), not relative to the diverging number of singleton activations.

### 2.3 Relative conditional avoidance and likelihood comparison

For an S satisfying the high-probability properties above, forcing every vertex of U occupied has probability p^{|U|}. The remaining Bernoulli variables are independent. Events on B are unchanged and have probability of simultaneous absence given by (1).

Order the events in J after the absence of all B, working with their nonempty residual grounds. Let r_j be the conditional occurrence probability given all preceding absences in this product measure. As before Harris gives r_j<=q_j; splitting preceding events into neighbors and nonneighbors of the residual ground of j and using the exact conditional identity from §2.1 gives

    0 <= q_j-r_j
      <= sum_{f preceding j, residual grounds intersect} p^{|R_j union R_f|}.

Indeed q_j-r_j=q_j a-r_j b<=q_j a, and the union bound and Harris conditional on the occurrence of j and nonneighbor absences give the displayed sum. This first-order estimate requires no small denominator. Summing over j bounds the error by D_U. Since max q_j<=p and sum q_j=H=O_P(1), the sum of log(1-r_j) differs from -H by o_P(1). All conditioning events are positive because residual grounds are nonempty. Combining (1)–(3), and noting |B|=M-|S|-|J| and q|J|=o_P(1), gives on R-typical outputs

    P(S)=p^{|U|}(1-q)^{M-|S|} exp(-lambda+o_P(1)).           (4)

The exact mass of R at such an S is also simple. Write T_1 for its singleton components and T_2 for its pair components. In each pair component C the two labels occur either through its pair activation (singletons arbitrary) or through both singleton activations with that pair inactive. All other pair activations must be absent, and all outside singleton activations absent. Therefore

    R(S)=q^{|T_1|}(1-q)^{M-|S|}
          * product_{C in T_2}[w(C)+(1-w(C))q^2]
          * product_{overlap pairs C not in T_2}(1-w(C)).       (5)

The factors q^{|T_1|} product_{T_2} w(C) equal p^{|U|} since the grounds of components are disjoint. Each pair factor divided by w(C) is 1+O(p), because q^2/w(C)<=p; there are O_P(1) pair components. Also max w(C)<=q->0, total pair weight lambda=O(1), and deleting O_P(1) pair factors changes the exponent by o_P(1). Hence (5) equals the right side of (4). It follows P(S)/R(S)->1 in R probability. The measure R gives positive mass to every simple label configuration, since the singles alone can produce it and all pairs can be inactive. Using

    dTV(P,R)=1-E_R min(1,P(S)/R(S))

and bounded convergence in probability proves dTV(P,R)->0. This is a relative likelihood proof, not an approximation of the count alone. Conditional on no pair activation, R equals Q; Q has an overlapping pair with probability at most p lambda=o(1), whereas any pair activation ensures one. Thus dTV(P,Q)=1-exp(-lambda)+o(1), proving (B).

## 3. Comparing with the independent Poisson process

For lambda bounded, Q with high probability has disjoint selected grounds. Apply the argument of §2.2–2.3 to singleton blocks only (the same estimates, with pair blocks absent): on a Q-typical simple disjoint S,

    P(S)/Q(S) = exp(-lambda+o_P(1)),

by (4). Suppose also delta=M q^2/2=O(1). The independent Poisson law Pi on the same simple configuration has exact mass exp(-Mq)q^{|S|}. Thus

    log(Pi(S)/Q(S)) = -Mq -(M-|S|) log(1-q)
                    = -delta+o_P(1)

under Q: |S|q-Mq^2 has variance M q^3(1-q)=o(1), and the Taylor remainder M q^3=o(1). The Poisson process has a distinct overlapping pair with probability at most sum q^2<=p lambda=o(1). It can also have repeated atoms, on which P has zero mass. Therefore its total common mass with P outside simple disjoint configurations is o(1). On simple disjoint configurations the common mass is E_Q[min(P/Q,Pi/Q) times the indicator of disjointness]. For convergence of this expectation it suffices to truncate to Q-typical sets: Pi/Q on any simple configuration is at most exp(O(Mq^2))=O(1), since |S|>=0 and delta bounded. The complement thus contributes o(1). On typical sets the minimum tends to exp(-max(lambda,delta)), in the sense that their difference tends to zero in probability, even if lambda or delta vary. This proves (A) for bounded lambda,delta. The maximum, not the sum, occurs because the two laws put their lost masses on different defects (actual overlaps versus repeated Poisson atoms).

If delta->infinity, Pi has no repeated atoms with probability (e^{-q}(1+q))^M=exp(-(1+o(1))delta)->0, while P is always simple. Thus TV->1. If lambda->infinity it is sufficient that the number Z of overlapping active pairs satisfies Z/lambda->1 under P: under Pi the expected number of distinct overlapping active pairs is at most p lambda, so the observable Z>=lambda/2 distinguishes the two laws with probability difference tending to one. We verify this concentration for the linear forms next.

## 4. Rank and geometry of the linear-expression hypergraph

Let K=1+min(k,mN-k). Every site in a representation lies in the union of two end intervals, each of length O(K), because after reflecting negative coordinates to nonnegative variables the equation becomes a sum of positive |u_i| times deficits from the appropriate end equal to k (or mN-k after reflecting all sites). Thus at most C K possible sites participate, even for near-fringe targets.

For a fixed incidence/coefficient pattern of t labels on v distinct sites, the t equations have a real matrix of rank r, with every row of support size h. At most O(K^{v-r}) actual assignments exist: choose the nonpivot sites from a set of size O(K), and the pivot variables are uniquely determined if a solution exists. For fixed h,t there are only finitely many patterns. Distinct labels have nonproportional rows: a proportionality factor must be 1 or -1 because the coefficient multiset is fixed and its maximum absolute coefficient is nonzero. Factor 1 is the equal-coefficient permutation redundancy. Factor -1 can occur only for a balanced coefficient multiset and target zero, exactly the additional redundancy already quotiented in the source. Hence two distinct labels always have rank 2.

For h>=3 we use the following stronger rank fact. If a set of t distinct labels is connected, with v ground sites and row rank r, then

    v <= r(h-1)+1; equality implies r=t and its incidence graph is a tree.   (6)

Here the incidence graph is bipartite, with label nodes and site nodes, one edge for each containment. To prove (6), order the labels so each after the first meets the previous union. Retain the first row and every row that introduces at least one new site. Such rows are linearly independent, because the last of any putative nonzero relation has a new nonzero coordinate. If b rows are retained, v<=h+(b-1)(h-1)<=r(h-1)+1. Equality forces b=r and every retained row after the first to introduce exactly h-1 sites, hence the retained incidence graph is a tree. It remains to rule out extra rows in their span. Any s>=2 of the retained rows, with all combination coefficients nonzero, form an incidence forest. If this subforest has c components, it has s(h-1)+c site nodes, of which at least s(h-2)+2c have degree one: total incidence degree sh and every other site has degree at least two. Each degree-one site survives in the row combination, giving support >=2(h-2)+2=2h-2>h. A combination of just one row cannot be a new label by nonproportionality. Thus no extra row exists. This proves the fact, including multiple labels on the same ground. In particular any connected non-tree pattern satisfies v<=r(h-1).

At p_*=K^{-alpha}, alpha=(2h-3)/(2h-1), a connected pattern contributes O(K^{(1-alpha)v-r}). Two-label patterns with v=2h-1 have exponent zero; smaller unions have strictly negative exponent. For t>=3, if the pattern is a tree then r=t,v=t(h-1)+1 and the exponent is (2-t)/(2h-1)<0. Otherwise (6) gives exponent at most -r/(2h-1)<0. Hence for each fixed t>=3, C_t(p_*)=O(K^{-1/(2h-1)}), and lambda_same=o(1).

The source's Lemma 2.2(ii) supplies the lower bound B_1=Omega(K^{2h-3}) for K->infinity (use reflection for the opposite fringe); the rank-2 count above gives the upper bound. Its Lemma 2.2(i) also gives M=Theta(K^{h-1}) for h>=3, used in the companion. Alternatively the B_1 lower bound follows from this M bound: many sites have degree Omega(K^{h-2}), so the sum of squared degrees is Omega(K^{2h-3}), while pairs sharing at least two sites number O(K^{2h-4}) by rank 2. Therefore lambda bounded implies p=O(p_*); conversely p=O(p_*) gives lambda=O(1), C_t=o(1) and lambda_same=o(1) as above. If K is bounded all label counts are bounded and the same conclusions are immediate. For Kp->infinity, overlap patterns of smaller union are negligible relative to B_1 p^{2h-1}, since each missing site costs a factor 1/(Kp). Also delta<=O(K^{h-1}p^{2h})=o(1) whenever lambda is bounded. These prove applicability of the abstract theorem.

For lambda->infinity we have K->infinity and p/p_*->infinity (passing to subsequences if needed). The number Z of active pairs has variance at most lambda plus the sum of joint weights of distinct pairs with intersecting unions; pairs with disjoint unions are independent. Each such pair-of-pairs produces a connected set of three or four distinct labels, with v<=4h-3, and bounded multiplicity. For p>=p_* their contribution divided by lambda^2 is bounded by

    C sum_{t=3}^4 C_t(p_*) (p/p_*)^{4h-3} / (p/p_*)^{4h-2}
       =o(1),

using lambda>=B_1 p^{2h-1}>=c(p/p_*)^{2h-1}. Thus Var Z/lambda^2->0 and the distinguishability argument of §3 proves (A) in this regime.

## 5. All binary forms

For h=2, write coefficients u,v and target b. An ordered solution satisfies y=T(x)=(b-u x)/v. The directed graph of feasible integer solutions on [0,N] has indegree and outdegree at most one; injectivity excludes loops. If u=v, swapping coordinates is the quotient redundancy and the undirected graph is a matching. If u=-v, T is a translation, giving paths (or no injective solutions when b=0). Otherwise the real affine map T has slope not equal to 1 or -1, so no finite orbit of length greater than one: if T^j(x)=x, the affine geometric sum or fixed-point formula forces x to be its fixed point, excluded. Hence the undirected graph is a union of paths in all cases. Two distinct labels cannot share both sites: the two possible orderings would imply (u-v)(x-y)=0, impossible unless swapping is redundant. Thus lambda_same=0.

Let B be the number of adjacent unordered edge pairs in this path forest. Each connected set of t>=2 edges is a path segment of length t and has t+1 sites. For each fixed t>=2 the number of such segments is at most B (every segment contains its first consecutive pair in a chosen path orientation). Therefore lambda=B p^3, and C_t<=B p^{t+1}=p^{t-2}lambda. With bounded lambda all higher connected weights tend to zero; (B) follows. With lambda->infinity the distinct overlapping pair-pairs union forms a segment of length 3 or 4, with bounded multiplicity; Var Z<=lambda+O(Bp^4+Bp^5)=O(lambda), giving concentration. The Poisson repeated-atom comparison of §3 handles arbitrary delta. This proves (A) for every binary form, including all degenerate target sequences.

Finally, if lambda or delta do not converge, every subsequence admits a further subsequence where each either remains bounded or tends to infinity. The bounded-parameter estimates and divergence arguments cover each such subsequence, giving the asserted o(1) along the original sequence.

## 6. Status and reproducibility

This proves an exact finite-label-space total-variation approximation, not merely convergence of representation counts or a weak process limit on an arbitrary enumeration. In the previously untreated intermediate window it identifies the critical law as a marked independent pair-clump process on the source's label space, and the supercritical TV distance is one. The companion proves a hierarchy of loose-tree component thresholds throughout the sublocal range, with explicit critical constant in the bulk. These jointly provide a candidate answer to the source's broadly worded §8.2 question. The complete general-form proofs are author-level until independently reconstructed.

Only the source's elementary enumeration lower bound (Lemma 2.2) and Harris/Bonferroni/product-measure facts are imported in the main proof. The rank, avoidance expansion, likelihood comparison and binary analysis are supplied here. No claim is made about prior worldwide novelty: targeted searches found the source and its older versions but not this sharp process law; priority review remains pending. Exact finite diagnostics in sims/point_process_clumps12.py check the identities, rank-support and quotient boundaries, and small hypergraph likelihood/TV calculations, but do not replace the asymptotic proof.
