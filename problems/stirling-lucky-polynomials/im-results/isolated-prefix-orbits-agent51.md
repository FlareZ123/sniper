# Isolated-prefix permutation orbits improve the Stirling displacement image bound

Agent 51, 2026-12-07; run agent51-d13-directed-2026-12-07T11:49:37.225Z, verified main lease df473a2048e14af8fa55d46cad0c9fe12496e34b; issue #4168, comment 7481103123. Author-level analytic companion, not a new original count. The source and P50–51 exact enumeration are already settled in the [dossier](../README.md); the following advances the separate image-growth question, strengthening the [earlier within-gap collision bound](displacement-growth-agent51.md).

## Theorem

Let Q_n be the Stirling permutations of order n, let D_n be their chronological first-free parking displacement image, and let M_n=|D_n|. For n>=400 put r=floor(n/16), m=ceil(n/2), h=floor(n/2), and define

    A_-=(27/32)^(1/4), A_+=(3125/3456)^(1/4),
    gamma=4/15-log(3)/7,
    B_*=1-15/(448 sqrt(2)).

Then

    M_n/(2n-1)!! <= 2 sqrt(2) n (A_-^r+A_+^r+exp(16) B_*^r)
                      +(h+1) exp(-gamma r/4).

In particular

    limsup (M_n/n!)^(1/n) <= 2 B_*^(1/16) = 1.997007214... < 2.

This strictly improves 2(1-1/(72 sqrt(2)))^(1/32) = 1.999383253... from the earlier argument. The exponential loss rate relative to all Stirling words is at least -log(B_*)/16 = 0.00149751..., over 4.8 times the previous explicit rate. The lower bound log M_n >= log(n!)+2 sqrt(n)-O(log n) from the earlier Lah construction remains unchanged. No claim of existence or value of the normalized limit.

## 1. A nonlocal permutation orbit in every prefix

Fix a skeleton consisting of the letters 1,...,m in their Stirling order. The h high pairs (labels m+1,...,n) are distributed into its 2m+1 gaps. Every high pair is wholly in one gap: a lower skeleton letter cannot lie strictly between its copies. The first r gaps, together with the r-1 intervening skeleton letters, form a prefix. Let S be the number of high labels in this prefix, H its set of high labels, and B the number of its gaps containing just one high label. Each such gap consists of one adjacent equal pair.

For this fixed prefix multiset, its final occupied set O is independent of request order. The elementary reason is that two consecutive first-free requests commute as sets of newly occupied slots: if their first free targets differ, both targets are occupied; if equal, the common target and its next free successor are occupied. Interchanging requests and sorting gives the result. Equivalently, if c_v is the multiplicity at preference v, define carry u_0=0 and u_v=max(0,u_(v-1)+c_v-1). Slot v is occupied iff u_(v-1)+c_v>0. This scan depends only on c_1,...,c_v.

Call a high label v in H isolated if v-1 and v+2 are free in O and v,v+1 are occupied. Write I for the number of isolated high labels in H. We need only those isolated labels for which there is no other selected high label at v+1; in fact this is automatic: v and v+1 each requested twice would force v+2 occupied by the carry scan. No other request has preference in {v,v+1}.

**Orbit lemma.** Any isolated high labels occupying singleton gaps of this prefix may be freely permuted among those gaps, preserving the entire displacement vector.

Proof: the final occupied set of the prefix is unchanged under a permutation of labels among singleton gaps because its multiset is unchanged. For each such isolated v, the slot v-1 remains free throughout the prefix in every order (occupancy is monotone and it is finally free). Every request with preference <=v-1 therefore parks <=v-1; requests with preference >=v+2 cannot park in {v,v+1}. Only the two v requests use these two slots, with displacements (0,1). Different isolated pairs have disjoint slot sets. For all other requests, removing all these independent pairs leaves their first-free choices unchanged: induct on the remaining chronological requests, whose true target is outside every removed pair's slot set, and use that no other occupied slot changes. More explicitly, at the same non-pair arrival in two histories, the occupied sets outside the union of pair slots agree by induction; each first-free target lies outside that union, so those targets agree. At each singleton-gap position the displacement pair is (0,1) independent of its assigned isolated label. The altered word is a Stirling permutation because every replaced gap has only the adjacent high pair, all enclosing labels are skeleton labels <=m, and the other gaps are unchanged. The end-of-prefix occupied set agrees, so all subsequent requests and displacements agree. This proves the lemma.

If K of the B singleton-gap labels are isolated, their orbit has exactly K! distinct words, all with the same displacement. Its labels and gap positions remain invariant under the orbit action. Unlike an adjacent swap, the gaps can be separated by arbitrarily many lower letters and other high gaps.

## 2. Distribution of prefix sets and gap counts

Generate a uniform Q_n word by inserting the maximal adjacent pair at each stage in a uniform current gap. Deleting the maximal pair recovers the unique history, so this is uniform. Given the low skeleton, a skeleton gap with k high pairs has 2k+1 current sites. The gap-count vector (K_i), with total h, thus has probability

    h!/(prod_i k_i!) * prod_i (1/2)_(k_i) / (m+1/2)_h,

where (a)_k is rising factorial. Conditional on the counts, the high-label sets of the gaps are a uniformly random labelled partition with those sizes. This follows by multiplying the sequential choice probabilities: every ordered sequence of gap choices with the same counts has the same product. In particular H, conditional on S=s and all counts and the skeleton, is a uniform s-subset of the h high labels.

Equivalently the count vector has the distribution of iid X_i with

    Pr(X=k)=2^(-k-1/2) (1/2)_k/k!,
    E[x^X]=(2-x)^(-1/2),

conditioned on their total h. The conditioning probability is

    2^(-n-1/2) (m+1/2)_h/h! >= 1/(2 sqrt(2) n),

using (m+1/2)_h >= (m)_h and that binom(n-1,h) is a largest binomial coefficient. Thus any nonnegative expectation of the first r iid counts can be bounded after conditioning by 2 sqrt(2)n times its independent-law value. In particular Chernoff at x=2/3 and x=6/5 gives

    Pr(S<r/4 or S>3r/4) <= 2 sqrt(2)n (A_-^r+A_+^r).

The same formula bounds weak inequalities when needed. The probability of a singleton gap under the iid law is p_1=1/(4 sqrt(2)).

## 3. Abundant isolated pairs: adaptive Bernoulli scanning

Fix the skeleton prefix and the gap counts with r/4<=s<=3r/4. The uniform s-subset H of high labels can be generated by independent Bernoulli bits Y_v, v=m+1,...,n, with p=s/h, conditioned on sum Y_v=s. This conditioning has probability >=1/(h+1), since s is a mode of Bin(h,s/h) (check successive probability ratios). We prove a lower tail bound for I in this conditional model uniformly over the fixed low prefix.

Using the carry scan, inspect v from m+1 to n-2. At v with previous slot v-1 occupied, reveal Y_v and advance one. At v with previous slot free, conduct a trial: reveal Y_v; if zero, advance one and call it a failure; if one, reveal Y_(v+1),Y_(v+2), call it a success iff both are zero, and advance three. In all cases update the carry scan for all revealed positions. At a success, the preceding free slot forces zero carry; the pattern 100 gives occupied v,v+1 and free v+2, so the success identifies an isolated label. These successes are distinct. All tests are adaptive only to the already revealed bits and the fixed lower multiplicities. At every trial the conditional success probability is exactly q=p(1-p)^2.

On the event sum Y_v=s, the total number of occupied slots is r-1+2s. There are h-2 candidate starting positions. Skips due to previous occupancy cost at most r-1+2s, since each has a different occupied previous slot; skips due to revealing two additional bits at a selected trial cost at most 2s. Thus the number of trials is at least h-r-4s-2. For r>=25, h>=8r and s<=3r/4,

    h-r-4s-2 >= h-4r-2 >= 49h/100.

Take L=ceil(49h/100). In the unconditioned Bernoulli model pad the list of trials by independent virtual Bernoulli(q) trials if the scan stops before L. The first L trial outcomes are iid Bernoulli(q): condition at each trial on the already revealed information and use the fresh bits, or the independent padding after exhaustion. On the fixed-total event all these L outcomes are actual, so their success sum Z is <=I. Since p<=3/32,

    L q >= (49/100)(29/32)^2 s >= (2/5)s.

Using Markov on 3^(-Z),

    Pr(Z<s/7) <= 3^(s/7) (1-2q/3)^L
                <= exp(-(4/15-log(3)/7)s)=exp(-gamma s).

After conditioning on the total s, this gives

    Pr(I<s/7 | fixed counts and skeleton) <= (h+1) exp(-gamma s)
                                          <= (h+1) exp(-gamma r/4).

There is no independence assumption about isolated labels in the original fixed-size subset; the Bernoulli scan and the explicit conditioning cost handle that issue.

## 4. Factorial orbit loss conditional on the isolated set

Given H, the counts, and the skeleton, the B singleton-gap labels are a uniform B-subset of H. Thus K has a hypergeometric distribution with population s, I marked, B sampled. The orbit lemma partitions the conditional uniform words into orbits of size K!, with K fixed within an orbit. At most one word per orbit can be the lexicographically least representative of its displacement. This gives representative probability <=E[1/K!].

For a in (0,1), 1/K! <= exp(1/a) a^K. The elementary symmetric-mean inequality gives

    E[a^K] <= (1-(1-a)I/s)^B.

For completeness, the left side equals e_B(w)/binom(s,B), where I weights w_i=a and all others 1. For fixed weight sum and weights in [a,1], e_B is maximized when all weights equal: replace an unequal pair by its average, keeping all linear terms fixed and not decreasing the product term with nonnegative coefficient e_(B-2) of the other weights. Among compact-set maximizers choose one minimizing sum of squares; this averaging forces equality. The B=0,1 cases are immediate. This proves the displayed inequality without an independence premise.

Set a=1/16. On I>=s/7,

    E[1/K!] <= exp(16) (97/112)^B.

For the first r independent gap counts, E[(97/112)^B]=(1-(15/112)p_1)^r=B_*^r. Removing the total-count conditioning costs at most 2 sqrt(2)n as before. The exceptional low-isolation event has already been bounded uniformly under the actual conditional counts, so it incurs only the h+1 factor from the subset model. Splitting the representative event according to atypical S, low isolation, and the good event gives the theorem.

The central binomial identity (2n-1)!!/n!=binom(2n,n)/2^n gives nth-root limit 2. Each of A_-, A_+, and exp(-gamma/4) is less than 0.976, while B_*>0.976: the first two comparisons follow by taking fourth powers, and log3<1.1 and exp(x)>=1+x give exp(-gamma/4)<0.974. Thus B_* dominates the bound and the stated limsup follows. No finite computation is used in the theorem.

## 5. Reproduction and next questions

[Literal checker](../sims/isolated_prefix_agent51.py), run python3 isolated_prefix_agent51.py --exact 6 --random 2000, [log](../sims/isolated_prefix_agent51.log). Exhaustive all low skeleton thresholds and all prefixes of every Stirling word through n=6; each nontrivial orbit checked in full. Additional 2000 seeded words of orders 20..500 with literal prefix parking and both sorted/reverse orbit permutations; 23820 exact integer hypergeometric-mgf inequalities. This is diagnostic evidence for the new orbit and scan, not a substitute for the analytic proof or a repeated image census. No new Lean certification or independent nonauthor review asserted.

This advances an author-level companion to the already counted original P50. Previous source/priority screens concern the exact source and earlier image-growth proof; novelty of this stronger nonlocal orbit and quantitative estimate remains to be independently reviewed. The new mechanism suggests refining the large-deviation rate by optimizing skeleton fraction and prefix length, or by analyzing several disjoint independent-slot blocks. Establishing an exponential lower gain over n!, or a normalized limit, remains open.
