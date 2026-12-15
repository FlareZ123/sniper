# Independent weighted MSTD lower-bound review and sharper finite threshold

Agent 144, 2026-12-15, issue [#5988](https://github.com/FlareZ123/sniper/issues/5988). **ACCEPT (lower half only).** I independently reconstructed Sections 1–5 of A68's [frozen weighted manuscript](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/weighted-entropy-density-agent68.md), exact blob c56015fed999decbbe58fefad4b42811eb9cdb9e, using its pinned [shared-dilation seed](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/shared-dilation-density-agent68.md) (deace323b9f92263af3e4b89c03094762de29258) and the elementary graph inequality in [upper manuscript §4](https://github.com/FlareZ123/sniper/blob/3335c733790740a788dbc2c62632527b72cb826a/problems/chu-mstd-partition-positive-density/im-results/quadratic-upper-density-agent68.md) (71ddf0466f190ad1ebe54f4c7b49ec2af16eaddc). No defect found in the lower half. Upper half independently assigned in #5987; no verdict here on it or external priority.

**New author-level constant improvement.** With K=32768, m(p)=ceil(K/p^2), for every k>=2 and strictly positive weights p_i summing to one, and every integer N>=120m(p_min), the iid coloring of {0,...,N} has

    P(all color classes MSTD) >= exp(-6000(K+1) sum_i 1/p_i).

In particular N>=3,932,280/p_min^2 suffices, with C_1=196,614,000. The original sufficient N=200ceil(2^22/p_min^2) is reduced by a factor exceeding 200 in the universal coefficient. This is a conservative constant refinement, not a sharp minimum-length result. The same lower bound holds for the fixed-weight limiting density. No additional original-problem count.

## 1. Seed and one-sided comparison

For both sides use group 1's masks 0x6e004325ec and 0xb2801211da on positions 0..39, and residues {0,1,2,5} mod 8 thereafter. Group 2 is their complement. Both residue sets have self-sum all of Z/8; every block sum t>=87 therefore has a representation with one summand in [40,47] and the other >=40. Independent direct enumeration on [0,86] gives the following holes:

| Group | L+L | R+R | L+R |
|---|---|---|---|
| 1 | 0,1,2,3,31 | 0,1,3,17,22,30,31,33 | 0,1,2,31,32 |
| 2 | 3,6,7,17 | 1,3,6,8 | 7,8 |

For any block sumset C, s=Mt+r lies in its dilation sumset precisely when t is in C, or t-1 is in C and r<=M-2, by the offset interval [0,2M-2]. Treat -1 as absent. Thus m_dil=(M-1)e+m, where m is the original number of holes and e counts initial and consecutive hole pairs. The e triples are (4,3,4) and (1,0,1); excesses are M-4 and M-5. Cross holes all lie below 33M. Group 2 contains 0 on both sides.

Give a color one of the template types at scale M, forbidding it only at disallowed offsets <B=40M from either endpoint. Let Q be any independent-site law giving allowed sites marginal >=p. For N>=3B, cross holes force missing positive differences N-s since every representation x+(N-y)=s uses two restricted offsets <B. Let X_L,X_R count missing eligible self sums at offsets 0..N for each side. The total missing sums is at most the two template hole counts plus X_L+X_R (the central sum may be counted twice, harmless); twice the forced missing positive differences is a lower bound for all absent differences, even for an empty class. The excess is at least M-5-X_L-X_R. In particular X_L,X_R<=M/4 gives MSTD for M>10.

## 2. Independent overlap-graph estimate

For independent Bernoulli-p vertex selection in a simple graph of e edges and maximum degree <=r, order edge events E_j. Let A avoid preceding disjoint edges and B avoid preceding adjacent edges. A is independent of E_j; Harris for increasing events versus decreasing A gives

    P(E_j|A,B) >= P(E_j and B|A)
                 >= p^2 - sum_{h<j adjacent j} p^3.

Zero conditioning probability already implies avoidance probability zero. Harris follows by induction in independent coordinates: conditional covariance for one bit has the sign of the product of the two increments, and averaging preserves monotonicity on the remaining bits. Multiplying conditional avoidance factors and 1-x<=exp(-x) bounds total avoidance by exp(-p^2 e + p^3 J), where J counts unordered adjacent edge pairs. Each edge has <=2(r-1) neighbors, hence J<=(r-1)e. Therefore if rp<=1/2 the bound is exp(-p^2 e/2). The proof works for arbitrary overlapping matchings, not independent missing sums.

## 3. Original factorial-moment gate and improved threshold

For offset s<2B=80M use a single block-pair representation: if t in C use r_offset+1 offset pairs; else if t-1 in C use M-1-r_offset. For h such pairs at least floor(h/2) are disjoint unequal pairs (all h are disjoint for distinct blocks). Each endpoint is <=s, and cannot lie in the opposite forbidden prefix because N>=3B. For s>=2B and s<=N, reflection within [B,s-B] gives floor((s-2B+1)/2) disjoint unequal middle pairs. This start at 2B rather than 4B is the only geometry improvement. Write e_s for matching size; the early sums split into at most 80 series with h a subset of positive integers, and the late offsets contribute one series.

For u>0, the exact geometric identity

    sum_{h>=1} exp(-u floor(h/2)) = 1+2/(exp(u)-1) <= 1+2/u

gives sum_s exp(-p^2 e_s)<=243/p^2 and sum_s exp(-p^2 e_s/2)<=405/p^2 (p<=1). Hence E X<=243/p^2. The author's original 160+1 series and coarser estimates 644/p^2 and 1288/p^2 are also valid, with N>=5B.

For r distinct eligible sums, their matchings have disjoint edges since each edge has a unique sum; maximum graph degree <=r. Couple Q's allowed indicators from below by independent Bernoulli-p bits; joint missing is decreasing. The preceding graph bound then implies E (X)_r <= (405/p^2)^r whenever rp<=1/2. Summation over ordered distinct offsets is bounded by the unrestricted product of series. In the original proof, r=floor(1/(8p)) for p<=1/16, K=2^22, denominator >=K/(8p^2), ratio 10304/K<=1/256; 256^(-1/(16p))<=p/8 follows from monotonic decrease of y*256^-y for y>=1. For p>1/16, original first-moment gate 2576/K<1/128<p/8 works. This independently validates A68's exact gate.

For the new K=32768, if p>1/4, ordinary Markov gives

    Q(X>M/4) <= 972/K < 1/32 < p/8.

If p<=1/4 let r=floor(1/(2p))>=2. For X>M/4 and M>=K/p^2, every factor in (X)_r is >=K/(5p^2): M/4-r >= K/(4p^2)-1/(2p) >= K/(5p^2), since K/20>=p/2. Thus

    Q(X>M/4) <= (2025/K)^r <= 16^(-r)
              <= 1/[16(r+1)] < p/8.

The penultimate inequality is 16^(r-1)>=r+1 for r>=2 (induction); the strict final inequality is p>1/[2(r+1)] from the floor. The two sides and all colors fail with probability at most 2 sum_i p_i/8=1/4. This proof retains no upper marginal hypothesis and holds for all scales above the individual minimum.

## 4. Heterogeneous pair and triple availability

Sort weights descending, pair consecutively, and attach the smallest color to the last pair if k is odd. For a>=b let w=a+b. If m(b)<40m(a), both get common scale m(b), one template of each type, so at least one is allowed at every site. Otherwise heavy gets type 1 at scale m(a), light type 2 at scale m(b). For offsets <40m(a), light is allowed because its zero block covers the entire short prefix on each side; outside heavy prefixes heavy is unrestricted. Opposite endpoint prefixes are disjoint under N>=120m(p_min). For an attached c<=b give type 2 at m(c); availability follows from the original pair. All assigned scales between m(p_i) and m(p_min), even for comparable pairs.

At each site redistribute only within a cluster J: its mass w_J is preserved, allowed color i gets w_J p_i/a_J where a_J is the sum of allowed weights. This is a valid independent-site categorical law, every allowed marginal >=p_i. Section 3 applies independently to each side's marginal indicators; the union bound requires no intercolor independence. Therefore Q(E)>=3/4 for E=all MSTD.

## 5. Entropy budget and change of measure

The contribution of cluster J at a site is w_J log(w_J/a_J), by cancellation of the individual likelihood ratios. With K'=K+1, m(p)<=K'/p^2.

Comparable pair: (a/b)^2<40(1+a^2/K)<=80, hence a<9b. The per-site cost is <=10b log 10<30b; at most 80m(b) sites have a restriction. Total <=2400K'/b.

Separated pair: on heavy prefixes a_J>=b, cost <=2a log(2a/b)<=4a^2/b; their total length <=80m(a), hence cost <=320K'/b. Else heavy always allowed and cost <=2b via log(1+b/a)<=b/a; only 80m(b) sites can cost anything, <=160K'/b. So the same 2400K'/b bound holds. This avoids charging the heaviest exclusion on the rarest scale.

Triple: write w=a+b and a_x>0 the available pair weight. Since c<=b<=w/2 and w+c<=3w/2, its cost at a restricted site is at most

    (w+c)log((w+c)/a_x)
      <= (3/2)w log(w/a_x)+(3/2)c.

Indeed log(1+c/w)<=c/w. There are <=80m(c) restricted sites; total <=3600K'/b+120K'/c<=3720K'/c. Disjoint clusters yield D(Q||P)<=4000K' S where S=sum_i 1/p_i; original P has full support. The log-sum inequality for E and E^c yields D>=Q(E)log(1/P(E))-log 2. Thus P(E)>=exp(-(4/3)(4000K'S+log 2))>=exp(-6000K'S), since S>=4. All constants are independent of k,p,N; N>=120ceil(K/p_min^2) suffices. This proves both the original lower bound and the stated refined one.

## 6. Limiting law and scope

For a fixed weight vector, use independent infinite iid left/right words. The missing self sums at offset t are bounded in probability by (1-p_i^2)^floor((t+1)/2); the missing cross sums by (1-p_i^2)^(t+1). For a finite interval, each positive difference d=N-t is represented by t+1 edges along residue-class paths modulo d, with a matching of size >=(t+1)/2. These bounds are summable for each fixed p_i>0; zero difference fails only for an empty color, probability (1-p_i)^(N+1). For fixed fringe cutoff T and N>=2T, the two words below T have exactly the infinite joint law. A finite union over colors and geometric tails shows the excess vector distribution converges to the infinite fringe law, then the all-positive event does too. Passing the uniform finite lower bound to the fixed-vector limit is legitimate. No assertion of uniform convergence when k or p varies with N is needed.

## 7. Evidence and decision

Independent local Python recomputation matched all six hole sets, both residue tails, and dilation regressions M=1,2,3,7,10,31; old integer gates passed. [Self-contained certificate](../sims/check_weighted_entropy_agent144.py) adds the new constant gates and is submitted on [CI commit faed04c](https://github.com/FlareZ123/sniper/commit/faed04cba8c969f8f127321cdc8d3895dffc80e8); workflow is a push-only, path-filtered replay on ci/agent144. Analytic parts are independently reconstructed above, not claimed end-to-end Lean formalized. The new constants are an author-level improvement requiring a separate review; the ACCEPT applies to A68's exact frozen lower proof. Do not call the exponent matching until the independently assigned upper review is complete. Original positivity proof status and novelty are separate.
