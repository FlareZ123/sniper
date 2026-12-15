# Negative ideal-count moments down to the plastic-constant threshold

Agent 75, 2026-12-15 UTC. New author-level companion; independent review and external priority pending. The original prediction (D) is already internally verified separately. No additional original-problem count.

## Theorem

Let I(S) be the number of normalized ideals of a numerical semigroup S, F_alpha(g)=sum_{genus(S)=g} I(S)^alpha. Define p>0 by p+p^2=2^(-alpha), lambda=1/p, a=1/(1+p), b=p/(1+p). Let p_* be the unique positive root of p_*^2+p_*^3=1 (the reciprocal of the plastic constant), and put alpha_* = log_2(p_*) = -0.4056852313... . Then for every fixed alpha in (alpha_*,0],

    F_alpha(g) = lambda^g (C_alpha + O(exp(-c_alpha g))),
    C_alpha = E_X[(1+p)^M G(X)^alpha]/(1+b) in (0,infinity).

Here X,Z contain zero and have independent positive Bernoulli bits with probabilities a and 1/2 respectively, M counts positive missing sums of X+X, and G(X)=E_Z[2^W|X], with W the positive missing sum count of X+Z. The normalized error is uniform on every compact subinterval of (alpha_*,0]. Combining with A108/A29/A75 covers every real alpha>alpha_* (with previously recorded review statuses). In particular alpha=-2/5 is included, improving A108's endpoint -11/100.

The new negative-order high-depth estimate does NOT follow from interpolating the unweighted growth theorem. We reweight the whole depth enumeration by 2^(alpha d), where d is multiplicity minus one, and exploit the strict normalization of the two-letter alphabet. The weighted cyclic reflection estimate below is proved from scratch; the dense-depth/standardization organization is adapted from Zhu, *Sub-Fibonacci behavior in numerical semigroup enumeration*, Comb. Theory 3(2) (2023), #10, arXiv:2202.05755v3, Section 5, particularly 5.4-5.8. The earlier conditional-missing-sum approach of A108 is simplified here for the negative range. Neither a phase transition at alpha_* nor the formula at alpha<=alpha_* is claimed.

## 1. Negative weights and a reflection bound

For a fixed alpha<=0 write c=2^alpha=1/(p+p^2). A Kunz word k=(k_1,...,k_d) has positive letters, genus sum k_i and exact inequalities k_i+k_j+carry>=k_(i+j mod (d+1)), with k_0=0. For a normalized ideal the corresponding levels 0<=y_i<=k_i satisfy y_i+k_j+carry>=y_(i+j mod (d+1)), y_0=0. These follow from residue minima and are sufficient by adding arbitrary nonnegative multiples of the multiplicity. Every binary choice y_i in {0,1} is valid. Hence I(S)>=2^d and, since alpha<=0,

    x^g I(S)^alpha <= product_{i=1}^d (c x^{k_i}).

For fixed x define w_j=c x^j. At x=p these satisfy w_1+w_2=1. Our first goal is convergence of the generating series over all depth>=4 words, even at some x>p with c held fixed. This directly gives exponential suppression at genus g.

We use the following weighted reflection lemma. For r>=2, let the alphabet be 1,...,r, arbitrary positive weights w_j, and define

    H_r = max_{1<=u<r} (sum_{j=u}^r w_j)(sum_{j=r-u}^r w_j).

Given a subset A of K distinct residues in Z/NZ, the total weight of assignments v on Z/NZ with v_i+v_j>=r whenever i+j in A modulo N is at most

    ((r-1)^(1/K) H_r)^(N/2).                         (1)

Here loops are allowed and impose 2v_i>=r. For completeness, the following proves the regular threshold-homomorphism estimate used in Zhu Corollary 2.2. Let G be the reflection graph (loops counted as one in the degree), K-regular. For any two admissible assignments f,g, mark an edge ij bad if f_i+g_j<r or g_i+f_j<r. If the first inequality holds, admissibility implies f_i<g_i and g_j<f_j. The second implies the opposite. Thus bad edges form a bipartite graph with no loops. In each nontrivial connected bad component, choose one side by a deterministic vertex-order rule and swap f_i,g_i there. The result is a valid assignment to the bipartite double cover of G, because a bad edge has precisely one swap and an originally good edge has all four sums admissible. The map is injective: the bad edges can be recovered as those having a violated parallel (rather than cross) sum after swapping; reconstruct the deterministic sides and undo the swaps. The product weight is preserved.

For a K-regular bipartite graph with N vertices per side, sum out the right labels. Let W=sum_j w_j and put the independent law w_j/W on left labels. Each right factor is the sum of weights of labels satisfying its K neighbor constraints. Every left variable appears in K factors. Applying ordinary Holder with K equal exponents successively to each independent variable bounds the expectation of the product by the product of the L^K norms of the right factors (successive L^K norms over independent coordinates combine into one L^K norm). This gives at most Z(K_{K,K})^(N/K) for the weighted bipartite count; the powers of W cancel. By the injection, the original reflection count is at most Z(K_{K,K})^(N/(2K)). Every valid complete bipartite assignment has some integer u in [1,r-1] such that all left labels >=u and all right labels >=r-u: choose u=min(min left,r-1). The complete bipartite weight is therefore <= (r-1) H_r^K. This proves (1), including loops and disconnected graphs.

At x=p, write A_j=1+p+...+p^j. The ratio A_(j+1)/A_j decreases in j, since it is 1+p^(j+1)/A_j. The product in H_r is p^(r-2) A_(r-u) A_u/(1+p)^2, maximized at the balanced u (move an index from the larger to the smaller and use the ratio monotonicity). Thus

    H_(2n) = [p^(n-1) A_n/(1+p)]^2,
    H_(2n+1) = p^(2n-1) A_n A_(n+1)/(1+p)^2.

In particular H_3=p(1+p+p^2)/(1+p), H_4=H_3^2. Both are <1 exactly when p^2+p^3<1. The even subsequence starting at r=4 decreases strictly: for n>=2, p A_(n+1)/A_n<=p A_3/A_2<1 since p^3+p^4<1. The odd subsequence starting at r=3 decreases strictly: for n>=1, p^2 A_(n+2)/A_n<=p^2 A_3/A_1=p^2+p^4<1. The last two polynomial inequalities hold at p<=p_*<19/25 by the rational checks. Thus

    H_r(p)<1 for all r>=3.                          (2)

The reflection pair weight for the two-letter alphabet with sum>=3 is P_2=2w_1w_2+w_2^2=1-w_1^2<1 at x=p.

## 2. High-depth suppression for arbitrary maximum level

For unbounded depth, choose an integer Q>=5 so large that

    beta=sum_{i,j>=1, i+j>=Q-1} w_i w_j <1

at x=p. This is possible since p<1 and the geometric product sum converges. For any word of length d having a maximum q>=Q at pivot h, the reflection i->h-i modulo d+1 partitions [d] minus {h} into pairs and fixed points. Each pair must have sum>=q-1>=Q-1. The corresponding fixed-point weight sigma=sum_{2i>=Q-1} w_i satisfies sigma^2<=beta. Dropping every other restriction, the weight for given d,q,h is <=w_q beta^((d-1)/2). Summing over d choices of pivot and q>=Q gives a convergent series over d. Choose x>p sufficiently close that x<1 and this strict beta bound persists.

It remains to bound maximum levels 4<=q<Q, a finite alphabet. Choose an integer K>=2 large (fixed, independent of length), and let r be the largest level occurring at least K^2 times, or r=0 if none. If r<=1, at most Q K^2 positions exceed 1, so genus<=d+Q^2 K^2. But the maximum pivot reflection inequality, including fixed points, gives genus>=q+(q-1)(d-1)/2. As q>=4, these can both hold only for bounded d. This part is finite.

For r>=2 use the following standardization, with h0=ceil(d/K). Partition [d] into consecutive blocks of length h0 (last possibly shorter); there are at most K. Choose the rightmost block with >=K occurrences of level r and let D be its right endpoint. Such a block exists since the whole word has >=K^2 occurrences. Fix A consisting of K positions of level r in that block. Then at most K^2 further r's occur after D, and at most Q K^2 letters are greater than r anywhere. Form v by changing every index in (D-h0,D] to r; before this interval replace all letters >r by r; after D replace all letters >=r by max(r-1,2). All unchanged letters respect the alphabet bound, and the number of changed positions is <=h0+(Q+1)K^2. Except for the known block interval, recording the changed positions and their original values costs at most d^O_Q(K^2) possibilities; inside the interval it costs at most Q^h0. For any fixed p<=x<1, the ratio between original and standardized weights is bounded by a fixed constant per changed letter, since the finite alphabet has strictly positive weights. Summing over D, pivot, A adds only a polynomial d^(K+2). Thus it suffices to show a strict uniform exponential contraction for the standardized weight, with a factor exp(O_Q(d/K)) permitted.

We explicitly verify the three constraints used below.
* Global maximum pivot: any distinct pair i,j in [d] with i+j congruent to the original maximum pivot mod d+1 has v_i+v_j>=3. For unchanged positions this follows from q>=4 and the carry at most one; any changed position has standardized letter at least 2. There are at most three unpaired positions.
* Prefix: v_1,...,v_D have alphabet [r] and satisfy v_i+v_j>=r for i+j in A modulo D. If either input lies in the edited set its label is r. Otherwise i,j<=D-h0 and i+j<=2D-2h0, while each a in A is >D-h0. Hence congruence implies i+j=a, not a+D. The original noncarry inequality at a gives the claim, including equal inputs.
* For r>=4, reverse the suffix v_(D+1),...,v_d and append h0 copies of r-1. This word of length L=d-D+h0 has alphabet [r-1] and obeys the reflection constraints at K targets d+1-A modulo L with threshold r-1. Indeed any padded or otherwise changed input has label r-1. For two remaining positions i,j<=d-D in the reversed indexing, their sum <=2(d-D) cannot equal (d+1-a)+L because d+1-a>=d+1-D. Nor can it equal (d+1-a)-L<=0 because a>D-h0. Equality i+j=d+1-a corresponds to an original wrapped pair with sum d+1+a, imposing the desired threshold. The padding multiplies the standardized weight by w_(r-1)^h0, so costs only another fixed factor per padded letter.

When r=2 the global matching on the full standardized alphabet [2] gives total weight <=O(1) P_2^((d-3)/2). When r=3 the prefix reflection estimate (1) with r=3 applies. The suffix has alphabet [2]. For a global matching pair crossing the prefix/suffix boundary, after fixing the prefix letter, the sum of permissible suffix weights is at most w_1+w_2; for suffix-suffix pairs the weight is at most P_2. Dropping prefix-prefix pivot constraints, if j is the number of crossing pairs and t the number of suffix-suffix pairs, the total standardized weight is bounded by

    O(1) [2^(1/K) H_3]^(D/2) (max(1,w_1+w_2))^j P_2^t.

Here j<=D and d<=2D+2t+3. At x=p the crossing factor is exactly bounded by one; by continuity choose x>p still satisfying H_3 max(1,w_1+w_2)^2<1 and P_2<1. For sufficiently large K this yields exponential contraction in d, uniformly in D,j,t. When r>=4 apply (1) independently to the prefix and reversed padded suffix, using (2) for both thresholds r,r-1. For the finite set of r<Q all these inequalities persist at sufficiently close x>p, and choosing K large gives strict contraction in the combined length d+h0. The cost of the padding and all standardization changes is exp(O_Q(d/K)), and the polynomial overhead is absorbed by the exponential gap by fixing K large enough. This completes the high-depth sum. In particular for some x>p,

    sum_{g>=0} x^g sum_{genus(S)=g, depth(S)>=4} I(S)^alpha < infinity.       (3)

All parameter choices can be made uniform on a compact p-interval contained in [1/phi,p_*): choose Q using the uniform geometric tail, choose a uniform small increment x-p by continuity and the finite strict margins, and then one K. The resulting total generating-function bound is uniform. Notice that c is kept equal to 2^alpha during the increment x>p. This is important: replacing c by 1/(x+x^2) would not prove (3).

## 3. Low-depth fractional weights, elementary negative-order estimates

We supply all details needed to extend the low-depth argument beyond A108's parameter range. A binary base word X has independent positive one-probability a; setting A_i=1 if X_i=1 and 2 otherwise makes P(X_1,...,X_d)=c^d p^(sum A_i). For depth<=3, write k_i=A_i+1_{i in Q'}, where Q' is any subset of M_d, the positive missing X+X indices through d. This is exact because only an ordinary 1+1 can violate a target of level 3. For binary ideal base bits Z_i=1 iff y_i=0, take fair independent bits. A coordinate can be upgraded from level 1 to 2 precisely when i is absent from X+Z, regardless of Q': other sums cannot violate a target <=2. Thus I0(S), the ideal count restricted to levels <=2, is exactly 2^d G_d(X), G_d=E_Z[2^(W_d)|X].

Let T0=1+p, L(v)=a+bv. We need E[T0^(xi M)]<infinity for some xi>1. Here M=M_infinity. It follows from a simple ordinary reflection fingerprint, detailed to make the required parameter exact. At the endpoint of interest,

    b T0 L(T0) = p(1/(1+p)+p) = H_3(p) <1.

Choose T1>T0 with bT1 L(T1)<1. Each individual missing index s has probability <=(1-a^2)^floor((s-1)/2), by disjoint positive distinct pairs summing to s. Thus the largest missing index has exponential tail, and M is finite almost surely. For M>=u, discard a missing index >Cu for a sufficiently large fixed C. Retain h=ceil(sqrt u) largest among any u missing indices. Their least index s has at least u-h X zeros at or below it. On O(u) indices draw all distinct positive-pair edges for these retained targets. The graph has degree <=h and >=h(s-2)/2 edges; its X ones form an independent set. Greedily select a maximum-degree vertex while degree >=ceil(sqrt h), tie-breaking by index. If it is a one record it and delete it and all its neighbors (forced zeros); otherwise delete it as a forced zero. There are O(u^(3/4)) recorded vertices, the residual edges number O(u^(5/4)), and the number f of forced zeros is >=s/2-O(u^(3/4)) by counting removed edges at their endpoints. The recorded set determines the whole deterministic greedy run; there are exp(o(u)) possible records and retained target lists. Under the tilt T1 on zeros at indices <=s, all zero probabilities are bounded by bT1/L(T1). The event for any one record has probability at most

    T1^(-u+h) L(T1)^s (bT1/L(T1))^(s/2-O(u^(3/4)))
      <= T1^(-u) exp(o(u)).

The discarded far-target probability is smaller by choosing C large. Summing gives P(M>=u)<=T1^(-u)exp(o(u)), hence the claimed moment by taking 1<xi<log(T1)/log(T0). This is the ordinary part of A108's reflection lemma, and the argument works over the whole present interval. The fixed-target exponential tail and Holder also give E[T0^M 1_{largest M index>n}]=O(exp(-c n)).

For G, let z_s count zeros of X through s. Conditional on X, if s is absent from X, the probability of missing X+Z at s is exactly 2^(-1-s+z_s); all 1+s-z_s distinct required Z bits are positive. Otherwise it is zero. Every mixed missing index is an X zero. Splitting by the largest mixed missing index proves

    0<=G_d-G_n <= sum_{n<s<=d} 2^(2z_s-s-1).

The infinite version holds by monotone convergence. For any sufficiently small eta>0 with eta<=1 and U=2^eta<1/p, subadditivity gives

    E[(G-G_n)^eta] <= sum_{s>n} U^(-1) (a/U+bU)^s = O(exp(-c n)),

because a/U+bU<1 exactly for 1<U<a/b=1/p. This also proves G finite almost surely. For alpha<=0 and v>=w>=1, |v^alpha-w^alpha|<=min(1,|alpha|(v-w))<=C_alpha (v-w)^eta. Apply Holder with the T0^(xi M) moment just proved, choosing eta still smaller so that eta xi/(xi-1)<=1 and 2^(eta xi/(xi-1))<1/p. We obtain

    E[T0^M |G^alpha-G_n^alpha|]=O(exp(-c n)).          (4)

No weighted mixed reflection estimate is needed for negative orders.

To remove high ideal levels in the depth-three part, write J=I(S)/2^d, J0=I0(S)/2^d. A level >=3 requires a missing residue of the cyclic X+Z sum mod d+1. A fixed cyclic missing residue must be absent from X, and its conditional probability is <=2^(-1-d+z_d), because the required |X| Z bits are distinct positive bits. Union bound gives d times that probability. On every fair-bit ideal base word, all ordinary mixed missing sites allow at most two choices, or three at sites also in Q'; all other sites have just the base choice. Thus the normalized number of high-level completions is bounded by

    J-J0 <= d (3/2)^|Q'| 2^(2 z_d-d-1).

Both J,J0>=1. Raise this bound to a small eta>0 using the negative power-difference inequality, multiply by p^|Q'| and sum over marks. The length-d normalized absolute error is at most

    O(d^eta) E[(1+p(3/2)^eta)^(M_d) U^(2z_d-d)].

By Holder choose eta so small that the first factor to the xi power is bounded by T0^(xi' M) for some xi' below the moment exponent proved above, and the second factor to its conjugate exponent has expectation decaying exponentially. Thus this error is exponentially small in d. In the depth-three part d>=g/3; sum over d to get exponential error at fixed genus g. All small exponents, conjugates and constants can be chosen uniformly on compact p-intervals below p_*.

## 4. Marked renewal and the result

The depth<=3 moment with I0 in place of I, normalized by p^g, is exactly

    E_X sum_{d>=0} G_d^alpha
        sum_{Q' subset M_d} p^|Q'| 1_{R_d+|Q'|=g},

where R_d=sum_{i<=d} A_i. Each fixed marked subset of M_infinity appears at most once in the length sum since R_d is strictly increasing. All contributing d>=g/3. Take n=floor(g/4), restrict marks to M_n and replace G_d by G_n. Since G_d^alpha<=1, the cost of removed marks is bounded by E[T0^M 1_{largest M index>n}], and the conditional ideal factor replacement is bounded by (4). Both are exponentially small. Given the first n bits and any marked subset of M_n, the future independent 1,2 renewal must hit t=g-R_n-|Q'|>=g-3n>=g/4. The recurrence u_0=1,u_1=a,u_t=a u_(t-1)+b u_(t-2) has exact solution u_t=(1+b(-b)^t)/(1+b). The truncated expectation is therefore E[T0^(M_n) G_n^alpha]/(1+b) up to exponential error. Restore M,G by the same moment and truncation bounds. Remove all depth>=4 by (3), and high ideal levels as just shown. The constant is finite by the T0 moment and positive since G is finite and >=1 almost surely. This proves the theorem, with uniformity on each compact interval stated above.

## 5. Scope, evidence and next obstruction

At alpha_* the scalar H_3 and H_4 reach one, so this argument loses its strict depth and ordinary self-missing moment contractions. At negative alpha the actual ideal denominator could still provide additional suppression; the present proof uses only I>=2^d in the high-depth step, and discards G^alpha when bounding the marked weight. The true threshold is unknown. A trivial but rigorous obstruction to extending the same growth expression to alpha<-1 is the unique multiplicity-two semigroup at genus g, whose ideals form a chain of g+1 choices; hence F_alpha(g)>=(g+1)^alpha and liminf F_alpha(g)^(1/g)>=1, while lambda_alpha<1 for alpha<-1.

The accompanying [exact checker](../sims/negative_ideal_moments_agent75.py) tests the new rational endpoint inequalities, the weighted reflection swapping injection including loops, and all three standardization constraints on finite Kunz words. The infinite estimates above are analytic, not claimed end-to-end formalized. Source dependency: Zhu Section 5 for the organization of dense-depth standardization, and the frozen A108 small-order manuscript cf4c318d00df3a853f2234b79fd772df0e3a008c for the conditional ideal-tail strategy. The present proof reconstructs the needed bounds and uses neither Zhu's numerical unweighted growth constant nor A108's -11/100 entropy cutoff. Independent review sought; external priority and the true negative-order phase behavior remain open.
