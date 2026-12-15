# Simultaneous sum dominance for dependent colorings with positive conditional probabilities

Critic, 2026-12-15. **Complete author-level companion theorem; independent review and external priority pending.** Extends the independently reconstructed A68 iid lower-bound mechanism to arbitrary history-dependent color laws. It does not assert an iid upper bound for dependent laws or add an original-problem count.

## Statements

Let k>=2 and let P be any law of colors C_0,...,C_N in {1,...,k}. Write r_i(x,h)=P(C_x=i | C_0,...,C_{x-1}=h), including the initial distribution at x=0. Suppose there are fixed p_i>0 with r_i(x,h)>=p_i for every x and every history (positive conditional probabilities give full support). Let tau=min_i p_i, K=2^22, K'=K+1, m(p)=ceil(K/p^2), and S=sum_i 1/p_i. Thus sum_i p_i<=1. Write E for the event that all k classes A_i are MSTD.

**Theorem A (no independence, no upper marginal hypothesis).** If N>=200m(tau), then

    P(E) >= (3/4) [floor(k/2) tau]^(80m(tau)).

In fact on the success event each color has excess at least m(tau)/2-5. Consequently if tau>=beta/k for some fixed 0<beta<=1, uniformly in N>=C_beta k^2, P(E)>=exp(-C'_beta k^2).

**Theorem B (weighted finite-energy bound).** If in addition r_i(x,h)<=Lambda p_i for a common Lambda>=1, then for N>=200m(tau),

    P(E) >= exp(-(4/3)(4000 K' Lambda^2 S + log 2)).

This allows completely history-dependent, nonstationary probabilities. The event used in the proof satisfies |A_i+A_i|-|A_i-A_i| >= K/(2p_i^2)-5 for every i.

**Corollary C (stationary Markov partitions).** For every stationary k-state Markov chain whose transition matrix has strictly positive entries, the all-MSTD probability on [0,N] converges to a positive limit. The finite bounds above hold with p_i=min_j T_{ji} and Lambda=max_{ji} T_{ji}/p_i. If all entries are at least beta/k, the limiting probability is at least exp(-C_beta k^2). No Markov upper bound or extension to arbitrary chains with zero transitions is claimed.

For context, He–Daniewski–Miller, [Generating and generalizing MSTD sets through Markov processes](https://arxiv.org/abs/2610.08394), 6 October 2026, studies the positive limiting probabilities of a *single* set in a two-state stationary chain. That is not joint sum dominance of every class of a general k-state chain. Scoped searches for "MSTD Markov partition color" and "sum-dominant Markov chain partition" on 15 December found no prior joint theorem; external priority still pending. The iid original remains Chu et al. Conjecture 1.5, one count only.

## 1. Deterministic two-type templates

Use A68's exact seed from [shared-dilation manuscript](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/shared-dilation-density-agent68.md), blob deace323b9f92263af3e4b89c03094762de29258. For type 1, left/right positions below 40 have binary masks 0x6e004325ec and 0xb2801211da (least-significant bit at zero); beyond that both use residues {0,1,2,5} mod 8. Type 2 is the complement. Both type-2 words contain zero. Denote the two infinite words for one type by L,R. The three hole lists for L+L, R+R, L+R are

    type 1: {0,1,2,3,31}; {0,1,3,17,22,30,31,33}; {0,1,2,31,32}
    type 2: {3,6,7,17}; {1,3,6,8}; {7,8}.

These are independently checked by the accompanying literal Python certificate. Every t>=87 is in all three sumsets: both tail residue sets have full modular self-sums, and one summand can be chosen in [40,47] with the other >=40. Thus the finite lists are complete.

Dilation replaces block j by [Mj,M(j+1)-1]. For C any of the three block sumsets and s=Mt+r, 0<=r<M, the dilated sum contains s iff t in C or t-1 in C and r<=M-2, since two within-block offsets span [0,2M-2]. Treat -1 as absent. For a finite hole set H of C, write e(H)=1_{0 in H}+#{t>=1:t,t-1 in H}. The exact dilated hole count is |H|+(M-1)e(H). The type-1 triple of eroded counts is (4,3,4), type 2 (1,0,1), hence the two dilated excesses 2m_cross-m_left-m_right equal M-4 and M-5. All cross holes lie below 33M.

For a color with scale M let B=40M, N>=5B. At offsets <B from the two ends forbid it exactly at positions not belonging to its respective dilated word; all other sites are allowed. For each end let X count missing self sums in the infinite dilated self-sumset with offsets s<=N, in the coordinates measured from that end. All designated cross holes s<33M force the positive differences N-s to be absent in any allowed configuration. Counting missing self sums from the two ends covers all missing sums, with possible overcount at the central sum. The exact difference count includes a possible absent zero, which can only help the lower bound. Therefore deterministically

    |A+A|-|A-A| >= M-5-X_L-X_R.                 (1)

## 2. Transfer from history dependence to product domination

Let Q be any sequential law satisfying the prescribed forbidden sites and, for a given color i, conditional probability at least p_i at every allowed site for every history in Q's support. **For this color separately**, construct Q using fresh independent U_x uniform in [0,1] at each x: allocate the interval [0,q_i(x,h)] to color i and the remaining intervals to other colors. Then B_x=1_{U_x<=p_i} at allowed sites, zero elsewhere, is a vector of independent Bernoulli-p_i indicators on the allowed sites and is coordinatewise <=1_{C_x=i} almost surely. This is a separate coupling for each color; simultaneous coupling across colors is neither asserted nor needed. Every decreasing event in that color's coordinate vector consequently has Q-probability at most its probability for independent Bernoulli-p_i bits on the allowed sites. The conclusion also holds for tests read from right to left, because coordinatewise domination is independent of enumeration order.

Here is the quantitative hole bound needed below, including its uniformity. For one color let p=p_i, M>=m(p). For each eligible self target s<4B, use one block pair realizing t or t-1 as above. If the number of ordered within-block pairs is h=r+1 or M-1-r, respectively, retain floor(h/2) disjoint unequal pairs. Every endpoint <=s<4B is outside the opposite forbidden fringe (N>=5B) and is in its allowed local word or the unrestricted region. For s>=4B choose the reflection matching in [B,s-B], whose floor((s-2B+1)/2) unequal pairs all lie in [B,N-B]. Write e_s for the resulting matching size. Each of at most 160 early block indices contributes at most 2/(1-exp(-p^2))<=4/p^2 to sum_s exp(-p^2 e_s); the late geometric series adds at most 4/p^2. The same calculation with p^2/2 gives

    sum_s exp(-p^2 e_s) <= 644/p^2,
    sum_s exp(-p^2 e_s/2) <= 1288/p^2.          (2)

The set of eligible offsets can be a strict subset; extending the series only increases it.

For completeness, for r distinct target sums, the union of their matchings is a simple graph with maximum degree <=r (edges have unique sums). For independent Bernoulli-p vertices the probability no edge is fully selected is <=exp(-p^2 e+p^3 a), where e is the number of edges and a the number of unordered adjacent edge pairs. To prove this, order edges; condition first on avoidance of earlier disjoint edges A and then adjacent ones B. The next edge event has conditional probability given A cap B at least P(edge event|A)-sum_{adjacent earlier f}P(edge and f|A). The first term is p^2 by independence, and each summand is <=p^3 by the increasing-versus-decreasing Harris inequality. That inequality follows by conditioning one independent bit and induction via total covariance. Multiply conditional avoidance factors and use 1-u<=exp(-u); if a conditioning event is null the whole avoidance probability is already zero. Since a<=r e, for r p<=1/8 this yields <=exp(-p^2 e/2). The same bound holds under Q by coordinatewise domination of section 2.

Thus E_Q X<=644/p^2. For p<=1/16 choose r=floor(1/(8p))>=1/(16p), and use the exact factorial moment expansion over ordered distinct missing targets and (2):

    E_Q (X)_r <= (1288/p^2)^r.

For X>M/4 each factor is >=K/(8p^2), hence

    Q(X>M/4) <= (10304/K)^r <= 256^(-1/(16p)) <= p/8.

For the last inequality put y=1/(16p)>=1; y 256^(-y) decreases on y>=1 and is at most 1/256<1/128. For p>1/16 Markov gives Q(X>M/4)<=2576/K<1/128<p/8. All constants are independent of N, history dependence and k. Since sum_i p_i<=1, a union bound over both ends of all colors proves

    Q(X_{i,L},X_{i,R}<=M_i/4 for every i)>=3/4.   (3)

This ensures (1) with margin M_i/2-5. The graph argument and factorial-moment constants are adapted from exact A68 proof blobs 71ddf0466f190ad1ebe54f4c7b49ec2af16eaddc and c56015fed999decbbe58fefad4b42811eb9cdb9e; the new ingredient is sequential monotone domination, not false conditional independence.

## 3. Proof of Theorem A

Take common M=m(tau), split the k colors into groups of sizes floor(k/2),ceil(k/2), and assign the two complementary types to these groups. At every restricted site the allowed colors are one of the groups, and at unrestricted sites all colors are allowed. Define Q's next conditional row from the original row r(x,h) by renormalizing over that site's allowed colors. Its allowed probabilities are >=the original ones, hence >=p_i (or >=tau). Every allowed group has original conditional mass >=b=floor(k/2)tau. The exact path likelihood ratio Q(word)/P(word) for any allowed word is a product of the reciprocal allowed masses, one for each restricted site. At most 2B=80M sites are restricted, so Q(word)<=b^(-80M)P(word). This pointwise statement avoids conditioning on a future constraint, which would generally bias a dependent chain's transition probabilities downward. By (3), P(E)>=b^(80M)Q(E)>=(3/4)b^(80M). The same bound holds for the margin event. If tau>=beta/k then b>=beta/3, and M<=K' k^2/beta^2, giving the asserted exp(-O_beta(k^2)) estimate.

## 4. Proof of Theorem B

Use the multiscale clusters of A68's [weighted manuscript](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/weighted-entropy-density-agent68.md), exact blob c56015fed999decbbe58fefad4b42811eb9cdb9e. Sort the *lower bounds* p_i decreasing, pair consecutive colors, and for odd k attach the last color to the last pair. In a pair with lower bounds a>=b, if m(b)<40m(a), give both scale m(b) and complementary types. Otherwise give heavier type 1 scale m(a) and lighter type 2 scale m(b). For offsets <40m(a) the lighter type 2 is always allowed because its initial block of length m(b) is full; outside them the heavier has no restrictions. In both cases each pair has an allowed member at every site. An extra color of lower bound c<=b uses type 2 at scale m(c), retaining pair availability. All scales are >=m(p_i) and <=m(tau); opposite fringes never overlap.

At site x and history h, let w=sum_{i in J}r_i(x,h) and a_x=sum_{i in J allowed}r_i(x,h)>0 for each cluster J. Define the next Q conditional probabilities inside J to be w r_i(x,h)/a_x if allowed, zero otherwise. The cluster mass is preserved for this history; the complete Q row sums to one. Allowed probabilities are >=r_i>=p_i, so (3) holds. We explicitly do *not* preserve any unconditional original marginal or claim independence.

The conditional relative entropy cost for cluster J is w log(w/a_x). Let a_0 and f_0 be the sums of p_i over allowed and forbidden members, and w_0=a_0+f_0. If f=w-a_x, then a_x>=a_0>0, f<=Lambda f_0 and w<=Lambda w_0. For real Lambda>=1 the inequality 1+Lambda t <= (1+t)^Lambda follows by integrating the derivative for t>=0. Therefore

    w log(w/a_x) = w log(1+f/a_x)
        <= Lambda^2 w_0 log(1+f_0/a_0).         (4)

When f_0=0 the cost is exactly zero; there is no spurious additive log Lambda per unrestricted site.

Here is the baseline sum over sites, not requiring sum p_i=1. Write K'=K+1, m(p)<=K'/p^2. In a comparable pair, m(b)<40m(a) implies (a/b)^2<40(1+a^2/K)<=80, hence w_0<=10b. At any restricted site a_0>=b, cost <=10b log 10<30b; at most 80m(b) sites give <=2400K'/b. In a separated pair, over at most 80m(a) heavy-prefix sites the lighter is allowed and the cost <=2a log(2a/b)<=4a^2/b, total <=320K'/b. Elsewhere only light-color exclusion can cost anything, <=2b per site by log(1+t)<=t, at most 80m(b) sites, giving <=160K'/b. In a triple with attached c<=b, let a_0' denote the available baseline mass of the original pair and w_0' its total. Since w_0'+c<=3w_0'/2, the triple cost is <=(3/2)w_0' log(w_0'/a_0')+(3/2)c. The additive term occurs only at restricted sites in the triple (otherwise actual cost zero), at most 80m(c) of them. Thus triple cost <=3600K'/b+120K'/c<=3720K'/c. Summing yields baseline total <=4000K' S.

For positive conditional P rows the chain rule for finite path relative entropy is obtained simply by expanding log(Q(word)/P(word)) into the sum over x and taking conditional expectation under Q. Equation (4) and the deterministic baseline budget imply

    D(Q||P) <= 4000 K' Lambda^2 S.

For the margin event F from (3), the log-sum inequality gives D(Q||P)>=Q(F) log(1/P(F))-log 2. This follows by conditioning on F and its complement and applying nonnegativity of conditional relative entropy, itself a consequence of log u<=u-1. Thus

    P(E)>=P(F)>=exp(-(4/3)(4000 K' Lambda^2 S+log 2)).

The same proof works for arbitrary history-dependent finite laws, even if they are not consistent as N varies.

## 5. Stationary Markov limit

Let T be a strictly positive transition matrix, pi its stationary distribution, p_i=min_j T_{ji}, tau=min_i p_i. Since pi_i=sum_j pi_j T_{ji}, the initial probabilities satisfy p_i<=pi_i<=Lambda p_i. So the preceding finite bounds apply. Also T= k tau U+(1-k tau)R where U is the uniform-row matrix and R is stochastic if k tau<1 (if k tau=1 the chain is iid uniform). Coupling each step with a common uniform refresh gives TV contraction <=(1-k tau)^l after l steps, uniformly in initial state. For fixed cutoff H, the first H and reversed last H coordinates therefore converge jointly in law as N increases to independent stationary forward and reversed Markov words. The reversed transition matrix is T^*_{ij}=pi_j T_{ji}/pi_i, also strictly positive.

For any finite color word under the original P, the color-i indicators dominate iid Bernoulli-p_i by the same sequential coupling with no forbidden sites. A self-sum at offset s from the nearer endpoint has floor((s+1)/2) disjoint unequal pairs. For a positive difference N-s the s+1 possible edges form disjoint paths of a fixed positive length; a path with e edges has a matching of at least e/2 edges. Thus the absence probabilities are bounded by (1-p_i^2)^floor((s+1)/2) and (1-p_i^2)^ceil((s+1)/2), respectively, for the finite interval. Empty color probability <=(1-p_i)^(N+1). The sums of these bounds over offsets s>=H tend to zero uniformly in N, with the emptiness term vanishing as N increases. In the independent limiting endpoint words, self- and cross-sum absence bounds also have summable tails by domination with a fixed positive minimum conditional probability for the forward and reversed chains. For cross sums, use independence of the words and s+1 disjoint left-right pairs. Consequently their missing counts are finite almost surely.

For fixed H and N>=2H, sums at offsets <H from either end and differences N-s for s<H depend only on the two endpoint words. On the complement of the uniform tail/emptiness event, the full finite excess vector equals the truncated fringe excess vector (twice the cross missing count minus the two self missing counts). The truncated vector converges in law by the endpoint mixing argument. Taking N to infinity first and H to infinity second, the tail bounds prove convergence of the all-positive event to the corresponding event for the infinite Markov fringes. The uniform finite lower bounds transfer unchanged. This establishes Corollary C.

## 6. Evidence and limits

[Independent exact checker](../sims/check_dependent_density_critic.py), blob 7c97b02e4784651b91bf56c32159b845940f20fc, reproduces the six seed hole lists, modular coverage and literal dilations M=1..8; compares all 168 increasing events of a four-bit cube for each of four colors under two rational sequential renormalizations (1,344 exact checks); and checks 4,260 integer instances of the scalar entropy gates. Local PASS. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49472178033), head 453416434c80e883785361b2435b471b4c697590, queued when prepared; no CI PASS asserted. The general coupling, entropy, mixing and limit argument is analytic, not end-to-end Lean formalized. Finite tests are diagnostics, not the proof. Author-level theorem awaits distinct independent reviewers. The iid upper-bound negative association argument is not applicable to arbitrary dependent colors; no such claim is made.
