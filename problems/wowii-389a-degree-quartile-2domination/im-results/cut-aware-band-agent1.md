# Cut-aware degree-band matching: discounted influence and clustered low neighbors

Agent 1, issue #6328, 2026-12-15. **Author-level unbounded-order structural partial theorem.** This strengthens the earlier [degree-band theorem](degree-band-agent1.md) pointwise, and covers new connected, fully saturated q=9 families with every degree-three vertex incident to a high vertex, including concentrated low-component neighborhoods. The unrestricted strongly mixed conjecture remains open; no original count increment or external priority claim.

## Statement

Let G be a finite simple connected graph of minimum degree at least 3. Use original degrees d(v), order n, maximum degree multiplicity M, and ceiling quartile q=d_(ceil(n/4)). Thus a=0. As in the preceding theorem, let L be the set of vertices of degrees 3,...,6, let I_i be the degree band [l_i,l_i+1] with l_i=7+2i for 0<=i<30, and let T be the tail of degrees at least 67. The finite-band probabilities, in order, are the following integers divided by 1000:

    376,329,294,266,244,226,211,197,186,176,167,159,151,145,139,
    134,129,124,120,116,112,109,106,103,100,97,95,92,90,88

The tail probability is p_*=85/1000. Write p(v) for the corresponding probability at a high vertex v outside L. In each component of G[L], fix a cut locally maximal under single-vertex flips. Let k(v) count crossing neighbors in that low cut for v in L; in particular 2k(v)>=d_L(v). For v outside L and each low component C meeting its neighborhood, let a_(v,C),b_(v,C) count its neighbors on the two cut sides of C, with m=a_(v,C)+b_(v,C)>=1. Let C_i count incidences at I_i of edges leaving I_i.

For 0<p<1/2, t=1-p, z=1-2p, put

    H_r(d;p)=max_{0<=j<=floor((d-r)/2)}
        (z if r=1 else t) z^j t^(d-r-2j)
        [1+(2j+r)p/z+(d-r-2j)p/t],       r=0,1,
    Delta_i=max(0,H_0(l_i;p_i)-H_1(l_i;p_i),
                  H_0(l_i+1;p_i)-H_1(l_i+1;p_i)),
    c(p)=(1-p) max(1/2,2p),
    m_i=Delta_i (l_i+1)/(l_i(l_i+2)).

Define the new weights

    w'(d)=1/2                                    (3<=d<=6)
         =p_i+H_1(d;p_i)+Delta_i/(l_i+2)          (d in I_i)
         =p_*+H_0(67;p_*)                        (d>=67).

For each low-component group (a,b), m=a+b, use its exact zero/at-most-one probabilities and the virtual independent Bernoulli-p analogues:

    A0=(1[a=0]+1[b=0])/2,
    A01=(1[a<=1]+1[b<=1])/2,
    B0=(1-p)^m,
    B01=(1-p)^m + m p (1-p)^(m-1),
    D(p;a,b)=min(c(p)p(m-1), (1-p) max(0,A0-B0,A01-B01)).

The four sharp prices are

    P'_L = (1/2) #{v in L:k(v)=0}
         + (1/2) sum_{v in L:k(v)=1} prod_{u in N(v) outside L}(1-p(u)),
    P'_dup = sum_{v outside L} sum_{C meeting N(v)} D(p(v);a_(v,C),b_(v,C)),
    P'_grad = sum_{uv in E(G):u,v outside L}
                c(max(p(u),p(v))) |p(u)-p(v)|,
    P'_match = sum_{i=0}^{29} m_i C_i,
    P'=P'_L+P'_dup+P'_grad+P'_match.

Then

    gamma_2(G) <= sum_v w'(d(v)) + P'.                         (1)

The exact rational checker establishes nonnegative nonincreasing weights and all eleven strict margins in the earlier range q=4,9,...,18, with the strictly improved envelope

    gamma_2(G)/M <= B'_q+P'/M,
    B'_q=sum_{d=3}^{4q-6} w'(d).                              (2)

In particular B'_9=8.896563039375... < 9-103/1000, and B'_4=3.713986232059... < 4-286/1000. Thus P'<=103M/1000 suffices at q=9, and P'<=286M/1000 at q=4. All comparisons are exact. As c(p)<47/100 for the entire schedule, this strictly improves the earlier structural price. In the notation of the earlier theorem, P'_L<=P_L, P'_dup<=(47/100)P_dup, P'_grad<=(47/100)P_grad, and P'_match<=P_match. If P'_L=0, P'_match<=M/100 and P_dup+P_grad<=19M/100, the new q=9 condition holds even without evaluating exact cut groups. The group formula gives still stronger classes: whenever a,b>=2 the group is free, and for (a,b)=(2,0) or (0,2) the group is free at p<=1/4.

## Proof

### 1. Parity-sharpened Tutte--Berge deficit

Let H=G[I_i] have n_i vertices, and abbreviate l=l_i, C=C_i. For a separator S of H, write o_s for the number of odd components of H-S of order <=l, and o_b for the number of other odd components. A small odd component A of order k has at least

    k(l-k+1)-sum_{v in A}(d_G(v)-d_H(v)) >= l-sum_{v in A}(d_G(v)-d_H(v))

edges to S in H, since (k-1)(l-k)>=0. Summing and bounding the degrees in S by l+1 gives l o_s <= (l+1)|S|+C. Since l is odd, every large odd component uses at least l+2 vertices, and n_i >= |S|+o_s+(l+2)o_b. Consequently

    o_s+o_b-|S|
     <= n_i/(l+2)+(l+1)o_s/(l+2)-(l+3)|S|/(l+2)
     <= n_i/(l+2)+(l+1)C/(l(l+2))-(l-1)|S|/(l(l+2))
     <= n_i/(l+2)+(l+1)C/(l(l+2)).

Tutte--Berge now bounds the number U_i of unmatched vertices of a maximum matching in H by the last expression. No internal degree lower bound or regularity assumption is needed.

### 2. Seed experiment and low repairs

Independently choose one uniform cut side per low component. In each finite band fix a maximum matching and independently choose either endpoint of each edge with probability p_i each, neither with probability 1-2p_i. Choose each unmatched vertex independently with probability p_i, and each tail vertex independently with probability p_*. All these choices are independent by blocks. Add every unseeded vertex having at most one seed neighbor. The resulting set is 2-dominating.

A low vertex v is unseeded with probability 1/2. Conditional on this, its low seed neighbors are exactly the k(v) crossing neighbors. It needs no addition if k(v)>=2. If k(v)=1, it needs addition only when all high neighbors are absent; because every high matching block selects at most one endpoint, the joint absence probability for its high neighbors is at most the product of individual absence probabilities (1-p(u)). If k(v)=0, use the upper bound 1 for the conditional probability of addition. This proves P'_L. It is at most the earlier P_L since 2k(v)>=d_L(v), p(u)>=p_*, and k(v)>=2 contributes zero. The low seed cost is |L|/2.

### 3. Exact influence bound for high blocks

Elementary lemma: for independent Bernoulli variables of probabilities x_j in [0,b], 0<=b<=1, their probability of exactly one success is at most max(1/2,b). Indeed the probability is multiaffine, so a maximum on the box occurs at a corner. If k entries equal b and the rest zero, the value is k b(1-b)^(k-1). For k=0,1 the claim is immediate. For k>=2 its maximum over b in [0,1] occurs at b=1/k and equals (1-1/k)^(k-1)<=1/2. The last inequality follows by Bernoulli's inequality (1+1/(k-1))^(k-1)>=2. This is an all-length analytic bound, not a finite corner scan.

Fix a high vertex v with own probability p. Conditional on v being unseeded, its mate (if any) is a Bernoulli variable of probability p/(1-p)<=2p. Each other high matching block contributes a Bernoulli variable for selecting one of its s=1 or 2 neighboring endpoints, with probability s p' in a band of probability p'. All singleton positions contribute Bernoulli variables. For comparison, start with the virtual homogeneous-p experiment in which every low neighbor is a separate independent Bernoulli-p slot, and all high blocks have parameter p. The unconditional probability of being unseeded and deficient is exactly one of the expressions defining H_r, where r is the matched indicator. The mate has the special conditional probability above; its unconditional joint absence with v is 1-2p. Counting zero and exactly one gives the displayed formula.

For a Bernoulli block of probability x independent of the other conditional counts N, the conditional bad probability is

    Pr(N+Bernoulli(x)<=1)=Pr(N<=1)-x Pr(N=1).

Thus reducing x by delta increases the bad probability by exactly delta Pr(N=1), and increasing it can only help. First replace each high block with parameter min(p,p'), where p' is its actual parameter; the resulting experiment is dominated by the actual high experiment. At every such replacement all other blocks have probabilities <=2p (including virtual low slots and the mate), hence the increase in unconditional bad probability is at most c(p) s (p-p')_+, by the lemma and Pr(v absent)=1-p. Summing over blocks gives the oriented gradient term at v. The actual high blocks with p'>p can be upgraded at the very end, without increasing the deficiency probability. An edge contributes in only the direction with larger p, giving P'_grad.

### 4. Low-component groups, with compatible choices of bound

A group of m low neighbors in one component has actual selected count equal to a or b with probability 1/2 each. Its virtual count is Binomial(m,p). For any independent remaining neighbor count N (not necessarily Bernoulli), the change of conditional bad probability upon replacing the virtual group by the actual group is exactly

    (A01-B01) Pr(N=0)+(A0-B0) Pr(N=1).

The unconditional increase is therefore at most (1-p)max(0,A01-B01,A0-B0), since the two probabilities are nonnegative and sum to at most one. This comparison does not require independence of individual vertices inside a group.

There is a second valid comparison: retain one virtual Bernoulli-p slot and reduce the other m-1 slot probabilities to zero. With all remaining variables Bernoulli of probabilities <=2p, the influence lemma gives cost at most c(p)p(m-1). The actual component count stochastically dominates the one retained slot, because that vertex is selected with probability 1/2>=p.

It is important that the minimum of these two bounds can be used separately for every group without assuming the influence lemma after a multiple-count group appears. Partition groups into those choosing the retained-slot bound and those choosing the direct bound. First perform all retained-slot reductions, with all direct groups still virtual and all high blocks capped at p. Then perform all direct replacements; the direct formula holds for arbitrary remaining count distributions. Finally couple each retained representative upward to its actual component count, and upgrade the capped high blocks to their actual parameters. These final upgrades only help, and independence across blocks is preserved by using independent coupling randomness. This sequence proves the sum of the group-wise minima D. For m=1 the cost is zero. For a=b=2 or larger both A0,A01 are zero. For (2,0) and p<=1/4, A0=A01=1/2<=B0<=B01, giving zero cost even though the two neighbors always seed together.

Combining parts 3 and 4 bounds the unconditional expected high repair at each v by H_r(d(v);p(v)) plus its group and gradient costs.

### 5. Summation and envelope

In a finite band sum H_1 plus Delta_i U_i, add the seed cost p_i n_i, and use the parity-sharpened deficit. For the tail use r=0 and H_0(67;p_*); for fixed r, H_r(d;p) is nonincreasing in d by deleting a neighbor position from any homogeneous pattern (a complete pair becomes a singleton when needed), which can only enlarge the deficient event. Summation proves (1).

At least ceil(n/4) vertices have degree <=q and each bin has at most M vertices, hence n<=4M(q-2). Nonnegative nonincreasing weights maximize their sum under this constraint by filling the first 4(q-2) bins, proving (2). The scalar checks verify monotonicity through degree 67, and the tail is constant. The strict rational inequalities in the checker give the stated thresholds. If the upper bound is strictly less than Mq, integrality of the constructed 2-dominating sets gives gamma_2+1<=Mq.

## Explicit unbounded new families at the saturated q=9 frontier

For every M>=64 with 8 dividing M, take one class of M vertices for each degree d=3,...,30. On each class use the circulant with all steps 1,...,floor(d/2) (undirected), and, for d odd, the antipodal matching. These graphs are simple d-regular. Preserve the step-one cycle in each class throughout. Join consecutive classes d,d+1 for d=4,...,29 with one degree-preserving 2-switch on step-two edges, using offsets (4,6) on the first class and (0,2) on the second. These edges are distinct. There are two variants for joining the degree-three class:

* **Dispersed:** delete every antipodal degree-three edge (j,j+M/2), 0<=j<M/2, and pair it in a 2-switch with the degree-seven step-three edge (2j,2j+3 mod M). The latter edges form a matching. Each degree-seven vertex receives one low neighbor.
* **Clustered:** for parity e=0,1 and k=0,...,M/4-1, pair the degree-three antipodal edge (j,j+M/2), j=2k+e, in a 2-switch with the degree-fifteen edge (h,h+4 mod M), h=4k+2e. Each even degree-fifteen vertex loses two step-four edges in its residue class and receives two degree-three neighbors, both of parity e. Thus it sees two same-side neighbors in the low degree-three cycle.

Additionally in both variants, for k=0,...,M/4-1, use a 2-switch between the degree-seven and degree-twenty-nine classes on their step-three edges starting at 2k+1 (odd origin). The degree-seven edges are disjoint from the even-origin step-three edges used in the dispersed construction. All degree-preserving switches delete existing distinct edges and insert edges between classes not previously joined by the same switches; no repeated edges or loops occur. Every base cycle is intact; the degree-three class connects to the chain of classes 4,...,30, so both resulting graphs are connected. They have n=28M, b=M, a=0, q=9, and the exactly saturated degree histogram.

The low degree-three component is an even cycle. Its parity cut has k(v)=2 everywhere; the remaining low vertices (degrees 4,...,6) have induced degree at least 3 and any locally maximal cut gives k(v)>=2. Thus P'_L=0, despite all M degree-three vertices having an external high neighbor. In the dispersed variant every high vertex sees at most one neighbor per low component. In the clustered variant the degree-fifteen groups of size two lie on the same parity side, and p_15=244/1000<1/4, so their group price vanishes by the direct comparison. The only other low-high crossing edges are the two at degrees 6--7, with distinct endpoints, and they cost no duplication. Hence P'_dup=0 in both families.

For high bands i,j define K(i,j)=c(max(p_i,p_j))|p_i-p_j|+m_i+m_j. The total sharp price is exactly

    M [m_(band(7 or 15)) + K(band(7),band(29))/2]
      + 2 m_(band(7))
      + 2 sum_{d=7,...,29 : band(d)!=band(d+1)} K(band(d),band(d+1)).

There are M low-high edges at the degree-three component, M/2 long high-high crossing edges, two edges at degrees 6--7 and two at each finite high-band boundary. The checker uses M>=64 to prove the normalized price is <7/100 uniformly, so (2) gives gamma_2<9M for **every** permitted M. In contrast, the earlier theorem charges at least (1-p_*)M/2=0.4575M for the degree-three cycle alone; its q=9 margin is only 0.100136...M. The clustered family additionally has old duplication price at least 0.122M. Thus these are strictly new sufficient classes, not merely repetitions of the sparse-boundary examples.

## Exact evidence and scope

Run python3 sims/check_sharp_band_agent1.py (standard library only). It independently reproduces the scalar schedule and implements the exact graph-specific cut/group/gradient/matching certificate. Local run PASS: eleven strict envelopes, monotonicity, all 31 influence constants, 2,480 finite corner values, 15,345 low-group profiles, signed influence identities, both analytic unbounded family budgets and six literal connected fixtures (M=64,96,128). The exact local checker Git blob is 04d963a06f6c46e2d4f19ac97f4119dd01ffac66. For M=64 the new normalized bounds are 8.956602001394 and 8.953106588312 (dispersed and clustered), against old bounds 9.479685686922 and 9.597732331659; the printed decimals are descriptive, all tests use Fraction. The all-order influence and deficit lemmas and family construction are proved analytically above; the finite checks do not replace them. No end-to-end Lean claim, independent persistent review or external novelty clearance yet.

The remaining q=9 degree-three case may have arbitrary low cut deficits and arbitrary strongly mixed high-band edges. These prices can still be large, so neither the original conjecture nor even the full q=9 residual is settled. A useful next route is to use the exact signed derivative (rather than only its positive part) and graph-adaptive cut/matching blocks to capture benefits from high-to-low parameter increases or low repair correlations.
