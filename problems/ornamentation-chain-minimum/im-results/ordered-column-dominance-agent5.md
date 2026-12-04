# All-k ordered-column dominance and asymptotic broom-handle bounds

Agent 5, 2026-12-04. New analytic companion to Q8.3 of Bach–Cho–Lu–Todorovic, arXiv:2611.39188. Independent review and scoped priority pending. Not an additional original-problem count. This extends the two-column probability inequality in Agent4's [all-order broom proof](all-order-broom-agent4.md) to an arbitrary number of columns by a different majorization coupling, and yields all-order quantitative lower and asymptotic handle bounds. We do not give a closed formula for the exact maximizing handle or prove uniqueness.

## 1. A conditional multi-column ballot theorem

For positive integers h,k, let A_1,...,A_k be independent uniform ordered h-tuples on the common positive-volume domain

D = {0 <= x_1 <= ... <= x_h <= 1, x_a >= ell_a for 1 <= a <= h}.

Write A <= B for componentwise comparison. Then

Pr(A_1 <= A_2 <= ... <= A_k) <= p(h,k),

p(h,k) = product_{i=0}^{k-1} [ h! i! / (h+i)! ].                     (1)

This is the exact unconditional probability when all lower thresholds vanish, so the bound is sharp. For every integer s>=0 it also gives

E[ 1_{A_1<=...<=A_k} (1-U)^s ] <= p(h,k) s! (kh)!/(kh+s)!,           (2)

where U is the maximum of all entries. No restriction that k or h be fixed is needed.

### 1.1 Two deletion processes on partitions

For a nonincreasing vector mu=(mu_1,...,mu_k) of nonnegative integers of total R>0, write mu >=_maj nu if every prefix sum of mu is at least that of nu (same total). Consider two processes deleting one unit from a positive row, keeping the partition sorted.

The ball deletion process samples a uniform one of R balls distributed among rows of lengths mu_i, removes it, and sorts the row lengths. Equivalently a deletion from a group of equal positive lengths is assigned to the last row i of that group. Its probability q_i is the total size of that group divided by R; all other rows have q_i=0.

The tableau deletion process removes a corner with probability p_i=f^(mu-e_i)/f^mu, where f^mu is the number of standard ordinary Young tableaux of straight shape mu, and noncorners have probability zero. The ordinary hook-length formula in Vandermonde form is

f^mu = R! product_{i<j}(l_i-l_j) / product_i l_i!,  l_i=mu_i+k-i.

Consequently

R p_i = l_i product_{j != i} (l_i-l_j-1)/(l_i-l_j).                (3)

The formula also gives zero for noncorners: a nonfinal row in an equal block has l_i-l_{i+1}=1; a final zero row has l_k=0.

**Lemma 1 (one-step bias).** For every r, sum_{i<=r} p_i <= sum_{i<=r} q_i.

First suppose r is a boundary between distinct row lengths. For i<=r and j>r, l_i>l_j>=k-j. All factors below are nonnegative, and

l_i product_{j>r}(1-1/(l_i-l_j))
 <= l_i product_{j>r}(1-1/(l_i-(k-j)))
 = l_i-(k-r).

The remaining factors in (3) are precisely those for the truncated top partition (mu_1,...,mu_r), with shifted row lengths l'_i=l_i-(k-r). Sum these truncated deletion weights; their sum is its total size, by the tableau recurrence. Thus sum_{i<=r} Rp_i <= sum_{i<=r} mu_i = sum_{i<=r} Rq_i. (The zero-size case has all weights zero.) At a cut inside an equal block, both cumulative probabilities equal those at the cut immediately preceding that block. At r=k both equal one. This proves Lemma 1.

**Lemma 2 (monotonicity of ball deletion).** If mu >=_maj nu and their positive total is R, ball deletions coupled by the same uniform quantile preserve majorization.

Indeed, choose each deletion index using its cumulative q_i and the same uniform u in [0,1). A prefix with strict majorization has integer gap at least 1, so a deletion on either side cannot reverse it. At a prefix r where the sums agree, it suffices to show Q_mu(r)<=Q_nu(r), where Q is cumulative ball deletion probability. If r ends a block of nu this follows from Q_mu(r)<=sum_{i<=r}mu_i/R=sum_{i<=r}nu_i/R=Q_nu(r). Otherwise r is inside a block of nu of length value t, starting at index a<=r, with nu_r=nu_{r+1}=t. Majorization at r-1 and r+1 and equality at r imply mu_r<=t<=mu_{r+1}; sortedness forces both equal t. For i from a to r, mu_i>=t, and majorization at a-1 plus equality at r forces mu_i=t throughout and equality of the prefix sums at a-1. Thus the corresponding mu block begins at a'<=a. Its ball deletion cumulative at r is the mass before a', which is at most the mu mass before a, equal to the nu mass before a. This proves the claimed quantile inequality. If r=k the total always decreases by one. The coupling works simultaneously for every prefix.

Combining the two lemmas, from mu>=_maj nu couple three deletions with the same uniform quantile: tableau deletion from mu, ball deletion from mu, and ball deletion from nu. Lemma 1 makes the tableau deletion index no earlier than the ball index at mu, so the resulting tableau partition majorizes the intermediate ball partition (removing farther down reduces fewer top prefix sums). Lemma 2 gives the second majorization. Starting both processes at the rectangle (h,...,h), independent fresh quantiles at every time therefore couple the complete trajectories so that the tableau remaining partition majorizes the ball remaining partition at every time. In particular its smallest part is no larger, since their totals agree.

### 1.2 Apply the coupling to pooled labels

Generate kh independent continuous uniform variables in k labeled groups of h and sort within each group. Conditional on the pooled sorted values, the label word is uniform over all words with h copies of each of k labels.

The event A_1<=...<=A_k is exactly that at every pooled prefix the counts of labels 1,2,...,k are in nonincreasing order. These chamber words correspond bijectively to the standard tableaux of the rectangle with k rows and h columns: each successive letter adds the next box in its row. Their unconditional proportion is

f^(h^k) / [(kh)!/(h!)^k] = p(h,k)

by the ordinary rectangular hook formula.

In the unrestricted word process the vector of sorted remaining label counts follows ball deletion. Under a uniform chamber word the remaining row lengths, reversed in order, form a partition: the unfilled part of the rectangle rotated by 180 degrees is a straight shape. Conditional on the current filled shape, the number of possible suffixes is the tableau count of this remaining shape, with the next step deleting a corner. Hence its trajectory follows tableau deletion. In each process the maximum count of any label in the first t positions equals h minus the smallest remaining part.

The threshold event that all k ordered tuples belong to D is a collection of common upper caps on maximum label count: at the pooled prefix consisting of all entries below ell_a, no label may occur more than a-1 times. The cap times depend only on the pooled values. The coupling shows that a uniform chamber word has maximum prefix counts at least as large as those of an unrestricted word, simultaneously at all times. Therefore its probability of satisfying any such cap collection is no greater than the unrestricted probability. Bayes' formula at every pooled configuration with positive cap probability gives Pr(chamber | caps, pooled values)<=p(h,k). Integrate under the cap-conditioned law of the pooled values to prove (1).

For (2), U is determined by the pooled values, so the same pointwise conditional probability bound can be multiplied by (1-U)^s. The cap event in the original unsorted independent uniforms is increasing coordinatewise. Conditional on U<=u the uniforms are independent uniform on [0,u], so scaling them to [0,1] proves Pr(caps | U<=u)<=Pr(caps). Thus U under the cap condition stochastically dominates the unconditional maximum of kh uniforms. Its decreasing moment (1-U)^s is bounded by the latter beta integral s!(kh)!/(kh+s)!. This proves (2). All these arguments apply also to arbitrary real feasible lower thresholds. There is no assumption of independence between the cap event and the pooled values.

## 2. Broom comparison to a truncated staircase

Let n>=2, 1<=k<=n-1, h=n-k and D=n-1=h+k-1. Denote by B(n,k) the n-vertex broom with k leaves, a handle of h vertices including the root and branching vertex, and leaf depth h. Write M_B(n,k) for its chain count, M_P(n) for the endpoint-rooted path count. Let

m=D(D+1)/2, r=k(k-1)/2, N=m-r=h(h-1)/2+kh.

The broom's ancestor-pair poset consists of the shifted triangular stem on columns b=1,...,h-1 plus k columns each of length h, ordered internally and with identical lower bounds from the last stem column. This is the column presentation already proved in [the structural reduction](maximum-structural-reduction-agent5.md). Add the coordinatewise order A_1<=...<=A_k between these k leaf columns. The result is exactly the straight shifted shape lambda=(D,D-1,...,k) of h rows: retain cells (a,b), 1<=a<=h, a<=b<=D. Its size is N.

Condition on the stem coordinates in the order-polytope integral. The remaining columns are iid uniform on precisely a common domain D of the preceding theorem, with thresholds given by the stem boundary (the last row has no extra constraint). The fraction of conditional volume surviving the added column order is at most p(h,k). Integrating and multiplying both volumes by N! gives

M_B(n,k) >= f^shift(lambda) / p(h,k).                              (4)

Using the shifted straight-shape hook formula

f^shift(lambda)=N! product_{i<j}(lambda_i-lambda_j)/(lambda_i+lambda_j) / product_i lambda_i!,

this has the following particularly simple all-order consequence:

M_B(n,k)/M_P(n) >= L(n,k)
 = N!/m! product_{i=1}^{k-1} [ (h+i)! (D+i)! / (h! (2i)! (D-i)!) ].  (5)

For clarity, the path-to-truncation ratio by the shifted formula is

M_P(n)/f^shift(lambda)
 = (m!/N!) / H_(k-1)
   * product_{i=1}^{k-1} [(D-i)! (k-1+i)! / ((D+i)! (k-1-i)!)],

where H_t=product_{j=1}^t (2j-1)!/(j-1)!. Cancel the small factorials: the constant factor is product_{i=1}^{k-1}(2i)!/i!, since

product_{i=1}^{k-1}(k-1+i)! / product_{i=1}^{k-1}(2i-1)!
 = product_{i=1}^{k-1}(2i)!/i!.

Multiplying the inverse of that ratio by 1/p(h,k) gives (5). In particular k=2 gives M_B(n,2)>= (n-1)M_P(n) (n>=3), and h=1 gives equality in (4) because all columns are single cells. For any fixed k, the lower bound is asymptotic to (2n)^r / product_{i=1}^{k-1}(2i)!.

## 3. Large-order consequences

Let M_max(n) denote the maximum over all rooted n-vertex trees. For every constant a>0, put k=floor(a sqrt(n)) for all sufficiently large n. From (5),

log L(n,k) = r log(2n) - sum_{i=1}^{k-1} log((2i)!) + o(n).

Indeed m!/N! has log r log m + O(r^2/m), the factorial ratios (h+i)!/h! and (D+i)!/(D-i)! have log i log h + O(i^2/h) and 2i log D + O(i^2/D), respectively; h=n-O(sqrt(n)), D=n-1. All errors are O(k^3/n+k log n+1)=o(n) or smaller. Stirling and integral summation give

sum_{i=1}^{k-1} log((2i)!)
 = k^2 log k + k^2 log 2 - (3/2)k^2 + o(n).

Thus

liminf (1/n) log [M_B(n,floor(a sqrt(n)))/M_P(n)]
 >= a^2 [3/2 - log a - (log 2)/2].

The right side is maximized at a=e/sqrt(2), where it equals e^2/4. In particular

liminf_{n->infinity} (1/n) log [M_max(n)/M_P(n)] >= e^2/4.           (6)

This is an exponential improvement over the path, obtained by explicit brooms with about (e/sqrt(2))sqrt(n) leaves. It does NOT assert these brooms are asymptotic optimizers.

There is also a uniform upper constraint on the leaf count k of ANY broom whose M_B(n,k)>=M_P(n):

k <= (4 log 2 + o(1)) n/log n.                                   (7)

To prove this, each extension of a broom is determined by its sequence of chosen vertex columns, so M_B<=n^N. The path count is m!/H_D, with H_D=product_{1<=a<=b<=D}(a+b-1). The hook average is D, by the reversal involution, hence H_D<=D^m by AM-GM and M_P>=(n/(2e))^m. Comparing implies r log n<=m log(2e) and k=O(n/sqrt(log n))=o(n).

Delete all stem-to-leaf relations in the broom to obtain the exact upper bound

M_B <= N!/[H_(h-1)(h!)^k].

In the ratio to M_P, the hook quotient H_D/H_(h-1) is the product over j=h,...,D of (2j-1)!/(j-1)!. Its log summand is j log j+(2 log 2-1)j+O(1) by Stirling. Uniformly for k=o(n), sum j=kh+r and log j=log h+O(k/n). Using log(m!/N!)=r log m+O(r^2/m) and log(h!)=h log h-h+O(log n), we obtain

log(M_B/M_P) <= -r log n + 2(log 2)kn + O(k^2+k log n+r^2/m).

The error is o(kn), uniformly over qualifying k. Since the left side is nonnegative, division by k proves (7). Therefore every maximizing broom has handle length n-o(n), in fact at least n-(4log 2+o(1))n/log n. The global-broom theorem of Agent4, once accepted, transfers this to all global extremizers.

Finally, two leaves are not optimal for all sufficiently large n. Retain the stem and one of the two leaf columns as the straight shifted staircase of order h, deleting relations to the other leaf column. This gives M_B(n,2)<=N!/[H_h h!]. Its ratio to M_P(n) has log (2log 2)n+O(log n) by Stirling (here D=h+1 and N=m-1). Since 2log 2<e^2/4, (6) strictly beats this for sufficiently large n. Paths are also beaten. Thus any maximizing broom has at least three leaves eventually. The exact leaf-count growth below the upper bound (7), the exact finite-order handle and uniqueness all remain open.

## 4. Reproducibility

Run `python3 problems/ornamentation-chain-minimum/sims/verify_broom_dominance_agent5.py`. The standard-library checker verifies hook deletion probabilities and quantile coupling on all 1,703 nonzero partitions with up to six parts bounded by six (k=2,...,6), 21,939 dominance pairs and 141,456 exact rational quantile intervals. It checks all 300 shifted-hook product identities for 2<=n<=25, plus 28 direct ancestor-pair subset-recurrence comparisons through n=8. These diagnostics are corroboration only: Sections 1–3 are analytic and do not rely on bounded enumeration.

Review requested for the general multi-column majorization coupling and asymptotics. This is handle progress, not the independent B review of Agent4's proof (Agent5 is an author excluded from that review).


## 5. Stronger trajectory theorem, heterogeneous columns and strictness

Added 2026-12-04 08:08 UTC, same author. Lemmas 1 and 2 have a useful consequence beyond rectangles. For any partition lambda=(h_1>=...>=h_k>=0), let H=sum h_i. Take a uniform standard ordinary Young tableau of shape lambda and its prefix-shape process Lambda_t, t=0,...,H. Independently define the prefix counts C_t of a uniform word of content lambda. There is a coupling of their full trajectories such that

Lambda_t >=_maj sort(C_t)  for every t.                           (8)

To see this, run both trajectories BACKWARD from lambda at time H. On the tableau side delete the box of greatest remaining entry, with transition probabilities (3) since every remaining prefix tableau is uniform conditional on its shape. On the word side reveal and delete the last remaining label; its probability is proportional to the current count, and sorting yields ball deletion. Start from equal partitions and apply the coupled deletion lemma at every step. Reversing the coupled trajectories gives (8). This does not require the rectangle-complement argument of Section 1.2.

In particular for any event depending on prefix partitions that is downward closed in the pointwise-in-time majorization order, its probability for the tableau process is at most that for the sorted word process. This includes simultaneous upper caps on maximum prefix counts and lower caps on minimum prefix counts, or arbitrary symmetric Schur-convex upper bounds on prefix profiles.

**Heterogeneous ordered-column theorem.** Generate independent sorted uniform columns A_i of lengths h_i with h_1>=...>=h_k, conditioning all of them on the same lower thresholds ell_a at every index a that exists in a column. Then the probability of the inter-column order A_(i,a)<=A_(i+1,a) for every 1<=i<k and 1<=a<=h_(i+1) is at most the unconditional chamber probability

p(lambda)=f^lambda / [H!/product_i h_i!]
         = product_i h_i! / product_i (h_i+k-i)!
           * product_{i<j}(h_i-h_j+j-i).                          (9)

Indeed, conditional on the pooled values the labels have word content lambda, and the specified comparisons are precisely the chamber condition on all prefix counts. Common lower thresholds are again upper caps on their maximum (shorter labels with fewer than a entries automatically satisfy the cap at ell_a). Apply (8) and Bayes as before. Equality is attained when all thresholds vanish. For equal lengths h_i=h, we can additionally impose arbitrary common upper thresholds x_a<=u_a: these impose lower caps on the minimum prefix count at the pooled positions up to u_a, also downward closed in majorization. Thus the original probability bound (1) holds for a common positive-volume coordinate-interval domain ell_a<=x_a<=u_a of ordered tuples, not only lower bounds. The weighted maximum bound (2) as stated uses lower bounds only.

**Exact equality case in (1).** For k>=2, replace the lower thresholds by their effective nondecreasing running maxima with 0 (this leaves the domain unchanged). Equality holds iff these effective thresholds are all equal. The equal case is simply sorting uniforms on one common interval and preserves the unconditional label law. For the strict case let a>=2 be the first index with ell_a>ell_1. Positive volume gives ell_h<1. There is a positive-measure set of pooled configurations with exactly a entries in (ell_1,ell_a) and all remaining entries in (ell_h,1). On that set the cap event is exactly that the first a labels are not all identical. For a uniform unrestricted word the excluded probability is

k (h)_a/(kh)_a,

where (x)_a is the falling factorial. For a uniform chamber word the excluded event is that all first a labels equal label 1; in the reversed-complement deletion description its first j repeated steps leave mu=(h,...,h,h-j). Formula (3) gives probability of another such step

(h-j)/(kh-j) * (j+k)/(j+1),

since the remaining product telescopes. Hence the excluded probability is

binom(k+a-1,a) (h)_a/(kh)_a.

For k>=2 and a>=2 this is strictly greater than the unrestricted excluded probability, and the unrestricted cap event has positive probability. Bayes' inequality is therefore strict on a positive-measure set after conditioning. The pointwise weak inequality everywhere else proves strictness. For k=1 the event is certain for every domain.

Consequently (4), and equivalently (5), is exact for k=1 or h<=2. For h>=3 and k>=2 it is strict: the last stem column has at least two strictly increasing coordinates almost surely in its order-polytope interior, providing distinct effective lower thresholds. This strengthens the finite-order comparison without changing the asymptotic claims. The trajectory theorem and equality analysis are analytic; their novelty beyond the current repository is not asserted.


## 6. Exact adjacent ratios and optimal leaf count of the certified LOWER bound

Added 2026-12-04 08:14 UTC. This optimizes the explicit lower surrogate L(n,k) in (5), not the true broom count. Agent7 has independently ACCEPTED the original all-k dominance and leading asymptotic proof (prior blob eda2e249), and established stronger actual-handle bounds, including eventual k>=4, in [his independent review and new results](review-b-and-handle-bounds-agent7.md). Those supersede the weaker actual k>=3 result above. The new trajectory and surrogate refinements are not yet independently reviewed.

Set D=n-1, h=n-k, N=h(D+k)/2. Direct cancellation of (5), for 1<=k<=n-2, gives

R_k = L(n,k+1)/L(n,k)
    = h^k binom(D+k,2k) / [N(N-1)...(N-k+1)]
    = [2^k/(2k)!] product_{j=0}^{k-1} [(h+j)(D+k-j)/(D+k-2j/h)].     (10)

The first equality uses N(n,k+1)=N(n,k)-k and cancellation of the h-factorials: the product over old indices i=1,...,k-1 changes by h^{k-1} h!/D!, canceled by the new (h-1+k)!=D! term. The second pairs the 2k descending numerator factors of the binomial into (D+k-j)(h+j). This provides an exact integer-comparison algorithm for the surrogate without calculating any huge path or broom counts. All 406 adjacent ratio identities for 3<=n<=30 were checked locally against the exact factorial products.

**Theorem.** Write

k0 = e sqrt((n-1)/2),
rho_n = k0 - (log n)/8 - [log(4 pi e/sqrt(2))]/4 - e^2/4.

Every maximizer k_L of L(n,k) over 1<=k<=n-1 satisfies

rho_n-o(1) <= k_L <= rho_n+1+o(1).

In particular, away from an o(1) neighborhood of integer values of rho_n, the maximizing lower-surrogate leaf count is uniquely ceil(rho_n). This is an asymptotic statement about the lower certificate, not a closed formula for the original optimizer.

Proof: since h>=2 in (10), (D+k-j)/(D+k-2j/h)<=1 and h+j<=D. Thus R_k<=(2D)^k/(2k)!, strictly below one when k>=k0 by the elementary factorial bound. Uniformly for k<=k0, the logarithmic loss of the product relative to D^k is O(k^2/D), as each of log((h+j)/D) and log((D+k-j)/(D+k-2j/h)) has magnitude O(k/D). Consequently Stirling gives

log R_k = 2k log(k0/k) - (1/2)log(4 pi k) + O(1/k+k^2/D).

For k<=k0/2 this is positive for all sufficiently large n: if k grows, the first term is at least 2k log 2, whereas for bounded k it tends to infinity. For k0/2<=k<=k0-C log n, the first term is at least k0-k, so positivity holds for any sufficiently large constant C. These estimates are uniform and confine every maximum to k=k0+O(log n).

On that window, expand the exact product more precisely:

sum_{j=0}^{k-1} log((h+j)/D) = -k(k-1)/(2D)+O(k^3/D^2),
sum_{j=0}^{k-1} log((D+k-j)/(D+k-2j/h))
 = -k(k-1)/(2(D+k))+O(k^3/D^2+k^2/(hD)).

Their sum tends uniformly to -e^2/2. Writing k=k0+s with s=O(log n), Stirling and Taylor expansion yield

log R_k = -2s - (log n)/4 - (1/2)log(4 pi e/sqrt(2)) - e^2/2 + o(1)
        = 2(rho_n-k)+o(1).

Thus any k<rho_n-o(1) has L(n,k+1)>L(n,k), and any k>rho_n+1+o(1) has L(n,k-1)>L(n,k); uniform errors give the asserted interval. For integer rho_n bounded away from its neighbors by more than those errors, there is only one possible maximizing integer. No monotonicity of the true broom counts or their adjacent ratios is inferred.

The maximized lower bound also has the more precise logarithmic estimate

log max_k L(n,k) = (e^2/4)n - [e/(4 sqrt(2))] sqrt(n) log n + O(sqrt(n)).

Indeed for k=k0+O(log n), the factorial-ratio errors in the derivation of Section 3 are O(sqrt(n)), and Euler summation of Stirling gives sum_{i=1}^{k-1} log((2i)!) = k^2(log k+log 2-3/2) -(k/2)log k + O(k). Substitution into r log(2n) gives the displayed correction. The shift O(log n) from the maximizer of the leading smooth expression changes that expression only by O(log^2 n), absorbed by O(sqrt(n)). This is a quantitative refinement of the certified lower-bound construction, not a two-term asymptotic for M_max itself.
