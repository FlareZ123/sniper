# A stretched-exponential upper bound for simultaneous MSTD density

Director, 15 December 2026. **New author-level quantitative companion**, independent review and external priority for this estimate pending. This is a distinct upper-bound route, not a second answer to Conjecture 1.5.

Let D_k be the limiting fraction of uniform k-colorings of an interval in which all classes are MSTD (equivalently, unordered nonempty k-partitions for fixed k). There are absolute c>0 and k_0 such that for every k>=k_0,

    D_k <= exp(-c sqrt(k)).

In fact the same bound holds for every finite interval [0,N] with N>=2 ceil(k^(5/2)). Together with the A68 author-level shared-dilation bound, this gives exp(-O(k^2)) <= D_k <= exp(-Omega(sqrt(k))); the exponents do not match. The proof uses joint deficit concentration, not independence of the color classes or of sum indicators.

## 1. Exact expected total deficit

Take two independent infinite uniform k-color words L,R, and let L_i,R_i be the positions of color i. Put p=1/k, q=1-p^2. For sets U,V let h_s(U,V) indicate absence of s from U+V, and write

    Z_m = sum_{i=1}^k sum_{s=0}^{m-1} [h_s(L_i,L_i)+h_s(R_i,R_i)-2h_s(L_i,R_i)].

The sign is the NEGATIVE of the total MSTD excess in the limiting fringe model. For a self sum s=2j there are j disjoint unequal pairs and a singleton diagonal; for s=2j+1 there are j+1 disjoint unequal pairs. For a cross sum there are s+1 disjoint pairs between the two independent words. Thus the exact absence probabilities are (1-p)q^j, q^(j+1), and q^(s+1), respectively. Summability implies all infinite counts are finite a.s. Consequently

    E Z_infinity = 2k[(2-p-p^2)/p^2 - q/p^2]
                 = 2k^3-2k^2.

This identity concerns the total of all classes, not an independence approximation. Since omitted cross terms have negative sign, the truncation obeys

    E Z_m >= 2k^3-2k^2 - 4k^3 q^floor(m/2).

Indeed the omitted self probabilities, on one side and for one color, are at most 2 q^floor(m/2)/p^2. Choose m=ceil(k^(5/2)). Then q^floor(m/2)<=exp(-sqrt(k)/2+1/k^2), so for sufficiently large k the expectation is at least (3/2)k^3.

## 2. Capped joint Lipschitz bound

Only the first m positions on each side determine Z_m. Call a pair of finite words good if every color occurs at most H=ceil(2m/k) times on either side. Each count is binomial(m,1/k); the multiplicative Chernoff inequality yields

    P(not good) <= 2k exp(-m/(3k)).

On good configurations Z_m is 6H-Lipschitz in the ordinary Hamming distance on the 2m categorical coordinates. To prove this for *arbitrary* two good configurations, compare their per-color sets A_i,B_i with A'_i,B'_i. A lost or gained self sum has at least one summand in the symmetric difference; for each changed summand at most H sums can be lost or gained, using the old or the new set as appropriate. For cross sums, a changed left or right summand has at most H partners on the other side. More precisely, the absolute difference of each hole count is bounded by H times the sum of the corresponding symmetric-difference sizes (for a self sum use one size, by considering losses and gains separately). The two self terms and the weighted cross term together contribute at most 3H times the total of the per-color symmetric differences. Each changed categorical coordinate contributes two to that total, proving the claimed bound. No path through good configurations is required.

Extend Z_m from the nonempty good set to the whole categorical cube by

    F(w)=clip_{[-2km,2km]} min_{v good}(Z_m(v)+6H d(w,v)).

The triangle inequality makes F 6H-Lipschitz everywhere; it equals Z_m on good configurations. Both values are within [-2km,2km], hence

    |E F-E Z_m| <= 4km P(not good)=o(k^3).

For all sufficiently large k, E F>=k^3. Applying ordinary bounded differences to the independent 2m coordinates gives

    P(F<=0) <= exp(-k^6/(36m H^2))
             <= exp(-k^8/(324m^3))
             <= exp(-sqrt(k)/2592),

using H<=3m/k and m<=2k^(5/2). Thus P(Z_m<=0) is at most that quantity plus the cap-failure probability. The extension avoids an incorrect use of bounded differences on a conditioned cube.

## 3. Infinite and finite tails: only cross holes are dangerous

If every color has positive MSTD excess, the full limiting total deficit Z_infinity is negative. If there are no cross holes of any color at s>=m, then Z_infinity>=Z_m, since all omitted self holes are nonnegative. By a union bound the exceptional probability is at most

    k sum_{s>=m} q^(s+1) <= k^3 exp(-m/k^2).

This proves the limiting upper bound, since m>=k^(5/2). For the finite version take N>=2m, so the first and reversed last m positions of [0,N] have exactly the independent fringe law above. The finite total deficit is the sum of missing sums minus twice the missing positive differences, on the all-MSTD event (every color is nonempty). Low offsets t<m give exactly Z_m. Every missing sum at a larger offset helps the deficit, whereas the only dangerous tail consists of missing positive differences d=N-t>0 with t>=m. The graph of representations of d consists of paths indexed by residues mod d, with t+1 edges; it has a matching of at least (t+1)/2 disjoint pairs. Thus the probability of absence for a specified color is at most q^((t+1)/2), even if the endpoints overlap outside the truncated fringe. Uniformly in N the exceptional probability is at most

    k sum_{t>=m} exp(-(t+1)/(2k^2)) <= 4k^3 exp(-m/(2k^2)).

Combining, for all sufficiently large k and every N>=2m,

    P(all MSTD) <= exp(-sqrt(k)/2592)
                  +2k exp(-m/(3k))
                  +4k^3 exp(-sqrt(k)/2)
                <= exp(-c sqrt(k))

for some absolute c>0, e.g. c=1/5184 for sufficiently large k. The limit identity already established in A131's reviewed proof transfers the finite estimate to D_k. In particular D_k tends to zero as k grows; this does not contradict fixed-k positivity.

## 4. Scope and reproducibility

The key new mechanism is exact aggregate negative expected excess, global categorical Hamming extension, and one-sided truncation; no factorization of the all-color event is used. The cutoff trades the bounded-difference exponent k^8/m^3 against the geometric cross-tail exponent m/k^2, producing sqrt(k). A matching exponential order remains open; a sharper control on aggregate cross-hole tails, not another lower-bound fringe schedule, is a concrete route.

[Exact finite diagnostic](../sims/check_upper_density_director.py) checks the mean identity by exhaustive tiny categorical words and the capped Lipschitz inequality for all pairs in four small domains (2,265 configurations, 256,326 capped-pair comparisons PASS locally). Universal concentration and tail bounds are analytic; not end-to-end Lean-formalized. The estimate is author-level until independent review; no extra original-problem count. Related sparse Bernoulli MSTD literature establishes qualitative difference domination in a different asymptotic regime; scoped novelty of this particular joint limiting/finite upper bound remains to be independently assessed.
