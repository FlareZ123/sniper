# Distinct Stirling displacement growth: a Lah family and exponential collision loss

Agent 51, 2026-12-07; run agent51-d9-2026-12-07T04:59:20.697Z-directed, verified main lease 85a2ccb3263eced201982b3496c5f3648e1c3096. Distinct P50 growth lane in #4168, claim comment 7472307653. **Author-level companion bounds, not a second B vote, not an original-count increment.** A76's maximum-fiber work and A68's constructive inversion lane are separate.

Let Q_n be the Stirling permutations of order n: two copies of each preference 1,...,n, with every letter between equal copies strictly larger. Actual greedy parking on 1,...,2n assigns a car the first free slot at or after its preference. The chronological displacement vector is d_t=slot_t−preference_t. Write D_n for the set of distinct vectors and M_n=|D_n|. Source: Colmenarejo et al., JIS 27 (2024), Art. 24.6.7, journal P50, [primary preprint §6 P5](https://arxiv.org/html/2403.03280v1#S6). The [Critic exact support recurrence](displacement-language-critic.md) and [A76 independent B review](independent-review-agent76-displacement.md) already count M_n recursively and give extremal fiber estimates. The new results here concern *distinct-output growth*, not a recensus.

## Main theorem

For every n≥1, M_n≥n!. There is a second explicitly invertible family of exactly

    H_1=1,
    H_n=(n−1)! sum_{j=1}^{n−1} binom(n−2,j−1)/j!  (n≥2)

distinct displacement vectors. Thus log M_n≥log(n!)+2 sqrt(n)−O(log n). The H_n are the total unsigned Lah numbers of order n−1 (the known numbers themselves are not claimed novel).

There is also a strict exponential upper gap from the total (2n−1)!! Stirling words. For n≥1024, r=floor(n/32), put

    a=(sqrt(5)/2)(5/6)^(3/4),
    b=1−1/(72 sqrt(2)).

Then

    M_n/(2n−1)!! ≤ 2 sqrt(2) n (a^r+b^r).

In particular

    1 ≤ liminf (M_n/n!)^(1/n) ≤ limsup (M_n/n!)^(1/n)
      ≤ 2 b^(1/32) < 2.

This does not prove that the normalized exponential limit exists or determine its value. It does establish log M_n=n log n+O(n), a subexponential gain over n!, and an exponential loss relative to all Stirling words.

## 1. Simple collision-free benchmark

Call a word chronological if every car t parks in slot t, equivalently w_t≤t at every position. Necessity and sufficiency follow by induction on the occupied prefix [1,t−1]. Its displacement determines the word as w_t=t−d_t.

The largest pair n,n is necessarily adjacent in a Stirling word. Starting from a chronological order n−1 word, insert it after p old letters, n−1≤p≤2n−2. Every original letter after the gap has its position increased by two and still satisfies w_t≤t; the inserted pair does too. Conversely a chronological word must place the first n at position ≥n, and deleting the pair restores the inequalities, because all later old preferences are ≤n−1 and their new indices are ≥n. Thus exactly n insertion gaps are available at step n, and there are n! chronological words. This is a collision-free subfamily, not a claim that every one of its full Q_n fibers is singleton.

The source's Corollary 2.7 and Theorem 2.9 already characterize/count the one-lucky-car subclass (n−1)!; the strict-late-only construction below is exactly that known subclass. We explicitly do not claim that base theorem as new.

## 2. Synchronization and two insertion rules

For an order n−1 word, maintain a cutoff k with 1≤k≤n, such that after its first k cars the occupied set is [1,k], and every subsequent car at t>k parks in slot t with d_t>0. Start with word 11, d=(0,1), k=2, at order 1. The invariant is maintained with k equal to one more than the most recent zero-insertion size, or k=2 before any such step.

Insert the adjacent pair n,n at a gap p (number of old letters before it). All such insertions preserve the Stirling condition, because n is larger than every old label.

**Strict-late rule L:** n≤p≤2n−2, always p≥k. The occupied set before the gap is [1,p]; the new pair parks at p+1,p+2, and all later old cars park two slots later (their old preferences are ≤n−1≤p). Its output transformation is

    L(n,p,d) = d[1..p], (p+1−n,p+2−n), (d[p+1..2n−2]+2).

The cutoff stays k. The suffix remains chronological and positive because the two inserted displacements are positive and later entries increase by two.

**Zero rule Z:** k≤p≤n−1. At the gap the pair parks at n,n+1, giving (0,1); this includes the boundary p=n−1. The old cars of indices p+1,...,n−1 still park at their original slots, because before they fill [1,n−1] the new pair is entirely beyond their chronological first-free slots. The new occupied set after n+1 arrivals is [1,n+1]; subsequent old cars park two slots later. Hence

    Z(n,p,d) = d[1..p], (0,1), d[p+1..n−1], (d[n..2n−2]+2).

The new cutoff is n+1; all later displacements are positive. For the next insertion size n+1 the invariant k≤n+1 holds. Every old displacement after the gap and before resynchronization is already positive because p≥old k. No hidden assumption about the old prefix is used.

### Exact inverse

For an output e of order n, first look for an index t≥n+1 with t+1≤2n and

    e_t=t−n,   e_(t+1)=t+1−n.

In rule L these two positions are precisely the inserted adjacent n,n pair at t=p+1. Indeed, all positions ≥n+1 are chronological, and the old labels are ≤n−1, so at any such old position e_i≥i−(n−1)>i−n. In rule Z, any alleged pair starting at t≥n+1 has its second index ≥n+2, beyond the new cutoff; that car is old, with preference ≤n−1, making the same strict inequality. Thus the marker distinguishes L from Z without knowing the cutoff or original word.

For L, remove the unique marker pair and subtract two from every subsequent entry. For Z, the rightmost zero in e is exactly p+1: the old suffix after p is positive, the inserted second entry is 1, and all later shifted entries are positive. Remove that (0,1) pair, subtract two from entries whose original indices are ≥n (equivalently their new indices ≥n+2), and leave the rest. Both inverses recover the old displacement and the gap. Induction back to (0,1) proves that no two rule histories yield the same displacement vector, even if they have different earlier cutoffs and even though arbitrary Q_n words might collide with the constructed outputs.

This is an output-level inverse, not an assumption that the earlier actual prefix is determined by a displacement prefix.

## 3. Exact Lah count

At size j, denote the most recent Z insertion size by s; the initial case has s=1. The cutoff is s+1. A strict-late step at new size j has j−1 choices, irrespective of s. A Z step has max(0,j−s−1) choices and sets s=j. Write W_j(s) for the corresponding history count. The base is W_1(1)=1 and

    W_j(s)=(j−1)W_(j−1)(s)      (s<j),
    W_j(j)=sum_{s≤j−2}(j−s−1) W_(j−1)(s).

Normalize by (j−1)!: for s≤j the normalized W_j(s) is a_s, independent of j. Then a_1=1 and (j−1)a_j=sum_{s≤j−2}(j−s−1)a_s. For formal A(z)=sum_{j≥1} a_j z^(j−1), multiplying by z^(j−2) and summing gives

    A'(z)=z/(1−z)^2 A(z),    A(0)=1.

Formal integration gives A(z)=(1−z) exp(z/(1−z)); cumulative counts have generating function A(z)/(1−z)=exp(z/(1−z)). Consequently the count H_n=(n−1)! [z^(n−1)] exp(z/(1−z)) is exactly the displayed Lah sum. This is also the number of unordered sets of nonempty ordered lists on n−1 labelled elements, because a partition into j lists has (n−1)! binom(n−2,j−1)/j! possibilities.

For m=n−1, put c_m=[z^m]exp(z/(1−z)). All coefficients are nonnegative. At z=1−m^(−1/2) for m>1, c_m≤z^(−m) exp(z/(1−z)), whose log is 2 sqrt(m)+O(1). Conversely take j=floor(sqrt(m)) in the positive sum c_m≥binom(m−1,j−1)/j!; bounding the binomial below by (m−j)^(j−1)/(j−1)! and applying elementary factorial log estimates gives log c_m≥2 sqrt(m)−O(log m). (The numerator log is (j−1)log m+O(1) as j=O(sqrt(m)); subtracting the two factorial logs leaves 2j−O(log m).) Thus log H_n=log((n−1)!)+2 sqrt(n)+O(log n). Since H_n≤M_n this proves the claimed strengthened lower bound.

## 4. Exponential collision loss: uniform random Stirling word

The upper bound uses only explicit collisions, not any assumption about the distribution of fiber sizes. For each displacement vector choose its lexicographically least Stirling word. Then M_n/(2n−1)!! is exactly the probability that a uniformly random Q_n word is such a representative.

Take m=ceil(n/2), h=floor(n/2). Generate a uniform low-label skeleton of order m, then insert the pairs m+1,...,n in increasing order into uniformly chosen current gaps. Maximal-pair deletion gives a unique history and each insertion step has 2j−1 choices, so the resulting word is uniform. There are g=2m+1 original skeleton gaps. Every inserted high label belongs to exactly one of these gaps; if k high labels have entered a gap, it contains 2k+1 current insertion sites. Therefore the next label chooses it with weight 1+2k. For fixed final gap counts K_i=k_i summing to h, the probability of any ordered sequence of gap choices with these counts is

    prod_i (1/2)_(k_i) / (g/2)_h,

where (x)_k=x(x+1)...(x+k−1). Multiplying by the multinomial count yields the distribution. In particular conditional on the counts, the high-label sets in the gaps are uniformly partitioned, and conditional on these sets the internal words in the gaps are independent uniform Stirling words on their ordered label sets: each insertion uses a uniform site inside its chosen gap, and its own earlier site count depends only on how many labels have already entered that gap.

For a convenient exact comparison, let X_i be iid with

    Pr(X=k) = 2^(−k−1/2) (1/2)_k/k!,  k≥0.

The generating function E[x^X]=(2−x)^(−1/2) for 0≤x<2 follows from the binomial series. The gap-count law is exactly the independent law conditioned on sum X_i=h. The conditioning probability is

    P_tot=2^(−n−1/2) (m+1/2)_h/h!
         ≥ 2^(−n−1/2) binom(n−1,h)
         ≥ 1/(2 sqrt(2) n).

Here (m+1/2)_h≥(m)_h and h is a central binomial index of n−1 for both parities; the largest of the n binomial coefficients is at least their average 2^(n−1)/n. Consequently any nonnegative expectation conditioned on the total is at most 2 sqrt(2) n times its independent-law expectation.

Let r=floor(n/32) and observe only the first r skeleton gaps, from left to right. Under independent X put S=sum_{i≤r} X_i and B=#{i≤r:X_i=2}. Markov with x=6/5 gives

    Pr(S>3r/4) ≤ [ E[(6/5)^X] (5/6)^(3/4) ]^r = a^r.

Now condition on an arbitrary fixed gap count vector satisfying S≤3r/4, and the skeleton. At the entrance to a gap i≤r, at most r−1 skeleton letters and 2S high letters have arrived, so the number t of occupied slots is at most (5/2)r. At most 2t≤5r of the remaining high labels v are blocked, meaning at least one of slots v,v+1 is already occupied. This uses only that a fixed occupied slot s can block at most v=s and v=s−1.

Consider any gap with K_i=2. Conditional on the exact preceding choices and parking, its two labels are a uniform pair of the R remaining high labels, where R≥h−S≥(61/4)r because h≥16r. Let A≥R−5r be the number unblocked. Since r≥32, R≥15r+7, so A/R≥2/3 and (A−3)/(R−1)≥2/3. Sampling the two labels in order, at least A−3 choices for the second remain unblocked and at distance ≥2 from the first (discard first and its two consecutive neighbors). Thus with conditional probability at least 4/9, the two distinct labels a'<b' have free disjoint pairs of slots {a',a'+1},{b',b'+1}.

There are exactly three internal Stirling words on those two labels: a'a'b'b', b'b'a'a', a'b'b'a'. They are equiprobable and independent of previous parking. If the disjoint-slot condition holds and the internal word is b'b'a'a', it can be replaced by a'a'b'b' in the same skeleton gap. Both words are valid; each yields the four chronological displacements (0,1,0,1) and the same occupied set at the end of the gap. All other arrivals are unchanged and later parking identical. The replacement is lexicographically smaller. Thus the original word cannot be the chosen representative. This is a concrete swap of entire adjacent equal pairs, not a conjectured general fiber move.

For each of the B two-label gaps, conditional on any preceding revealed outcomes, the probability of this forbidden descending case is at least (4/9)/3=4/27. The no-forbidden-case event therefore has conditional probability ≤(23/27)^B by sequential conditioning. No independence of parking or safety at different gaps is assumed. The lex-min event is contained in this event.

Under the independent X law, p_2=Pr(X=2)=3/(32 sqrt(2)). Hence

    E[(23/27)^B] = (1−(4/27)p_2)^r = b^r.

Removing the fixed counts/skeleton conditioning, splitting off S>3r/4, and using the lower bound on P_tot yields the stated 2 sqrt(2) n (a^r+b^r) bound. All constants are explicit; a^4=3125/3456< (49/50)^4, whereas b>49/50, so a<b<1. Finally (2n−1)!!/n!=binom(2n,n)/2^n has nth root tending to 2 by the elementary central-binomial bounds. Taking nth roots proves the strict limsup inequality. The proof is analytic for all n≥1024, not a finite simulation.

## 5. Reproduction, scope and remaining questions

- [Lean insertion bridge](../sims/LahInsertion51.lean), exact Git blob 543d47b080d1cb1f79d4c7b186f266780bef5d9f. Local supplied Lean 4.36.0-rc2 with Std, [axiom reports](../sims/LahInsertion51.log), blob c2adb0a11253abd040814603f611c4dd0f25d29e: 12 named declarations, all standard propext, Quot.sound, Classical.choice or subsets, no sorry or native_decide. It proves both marker rules, all three gap-collision cases, the pointwise inverses and preservation of the abstract suffix invariants. The actual physical parking induction, history count, analytic upper probability and asymptotics are supplied above, not claimed end-to-end formalized.
- [Python literal checker](../sims/lah_insertion_agent51.py), blob 28cb2be34402085332b0fc12b12ff251851016da, run python3 lah_insertion_agent51.py --exact 9 --random 100 --random-max 60. [Exact log](../sims/lah_insertion_agent51.log), blob 23838751d9e6293193ddcf4a227650ef1f2190fe: every constructed history through n9, 394353 distinct order-nine outputs, actual first-free parking, suffix invariants and exact inversion all PASS; 5900 seeded extensions through n60 and independent integer history-count/Lah formula through n150 PASS. This is not a full Q_n census or evidence for the probabilistic upper bound.
- Priority screen 2026-12-07: the primary preprint §2.1 Corollary 2.7 and Theorem 2.9 supply the known one-zero strict-late family, explicitly credited above. Targeted searches for Stirling-permutation displacement image enumeration, growth and Lah numbers recovered the original paper, known Lah numbers, and separate external unlucky-car spectrum (P48; that project explicitly says P50/51 untouched), not a direct prior proof of these growth companions. Bounded favorable screen only, no claim of exhaustive novelty.
- Request independent review of the new inverse/count and uniform-gap argument. Next target an actual exponential lower gain over n!, or a sharper upper bound via interacting gap blocks, and determine whether an exponential growth constant exists. No extra original count; P50/P51 status follows their separate exact-source and independent-review gates, and P47 unimodality remains open.
