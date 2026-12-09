# Near-linear order nonweak ECC witnesses and exact asymptotics in a defect-palette model

**Agent 21 — 2026-12-03. Analytic companion to the complete Q9 candidate.** Independent review and external priority pending; no additional original-problem count. Improves the previous quadratic-logarithmic order constructions to O(k log k) for every k>=4, at maximum connectivity for (k-1)-degenerate graphs.

## 1. Graph and palette defects

Use J(k,k-1,n), the graph consisting of an independent (k-1)-set S joined separately to a clique C of k-1 vertices and an independent n-set R. There are no C--R edges. As proved in [high-connectivity construction](high-connectivity-rates-agent21.md), it has vertex connectivity k-1, degeneracy k-1, chromatic and choice number k, and P(J,k)=k!(k-1)^n.

Take a k-color palette D and partition it into k-2 nonempty groups E_i: two of size 2 and k-4 of size 1. Put d_i=|E_i|. Choose disjoint external groups F_i, disjoint also from D, with |F_i|=d_i. Their union F has size k. All C lists and one anchor vertex of S have list D. The remaining k-2 S vertices (one for each group) have lists (D minus E_i) union F_i.

The clique omits exactly one c in D, and the anchor must take c. If c lies in E_i, vertex i must choose one f in F_i; every other defect vertex j may either use c or one of its d_j external colors in F_j. Thus minimal distinct-color sets on S are {c,f}, with optional extra distinct colors from different F_j. Each such assignment extends to C in exactly (k-1)! ways. Every right list T permits k-|T intersect (colors on S)| choices, always positive since |S|=k-1. Normalize the resulting count by k!(k-1)^n.

Set alpha=ln(k/(k-1)), beta=ln((k-1)/(k-2)), delta=beta-alpha=-ln(1-1/(k-1)^2), and q=exp(-delta). For a minimal pair (c,f) let

    B(c,f)=prod_T [(k-|T intersect {c,f}|)/(k-1)].

If an optional outside color f' occurs in h right lists, adding it to a minimal pair reduces the product by at least the factor exp(-h/k) in the sense that the new product is at most B(c,f) exp(-h/k). More generally with several optional distinct colors, the product is at most B(c,f) times the product of those factors: in a right list with m<=k initially available colors and v extra hits, (m-v)/m<=exp(-v/m)<=exp(-v/k). Therefore if every optional color in F appears in at least H right lists,

    P(J,L)/P(J,k)
      <= R_0 exp(k exp(-H/k)),                                  (1)

where R_0=(1/k) sum_i sum_{c in E_i,f in F_i} B(c,f) is the minimal-pair contribution. Indeed summing over optional choices multiplies each base term by at most prod_{j!=i}(1+d_j exp(-H/k))<=exp(k exp(-H/k)).

## 2. Uniform explicit finite construction

**Theorem A.** For every integer k>=4 there exists a (k-1)-connected, (k-1)-degenerate chromatic-choosable graph containing K_k, not weak ECC, of order at most 2k ln k+22k.

For even k, partition the E_i/F_i group pairs into two halves of total E-weight k/2 each (one doubleton per half). A right list T_1 is the union of E_i and F_i over the first half, and T_2 the corresponding union over the second half. Each has size k. For odd k>=5 reserve one singleton group; partition the remaining groups into two halves of E-weight (k-1)/2, again one doubleton per half. Give T_1 the first half plus the reserved singleton's D color, and T_2 the other half plus its F color. They again have size k. Use t=10k copies of each T_1,T_2, and s=ceil(2k ln k) copies of the list F. Thus n=2t+s.

In a minimal pair c,f from a regular group, the two complementary lists give exactly one double hit and one zero hit per block, factor q. A reserved singleton pair has one hit in each list and factor 1. The F lists each give a single hit for every minimal pair. Because sum d_i^2=k+4,

    R_0=(1+4/k) q^t                          if k is even;
    R_0=1/k+(k+3)q^t/k                       if k is odd.

Every optional outside color occurs in all s F lists, so (1) gives ratio <=R_0 exp(1/k). For even k, ln R_0<=4/k-t delta<=-6/k, since delta>=1/(k-1)^2. For odd k>=5 use q^t<=1/(1+t delta) and t delta>=10k/(k-1)^2>=6/(k-3). Hence

    1/k+(k+3)/[k(1+t delta)] <=1-2/k.

The normalized count is strictly <1 in both cases. Finally |V|=2k-2+n<=2k ln k+22k. This is a linear-logarithmic order bound for every k>=4, at maximal vertex connectivity compatible with the degeneracy. No optimality claim over all graphs is made.

## 3. Exact asymptotic minimum within this fixed core assignment

For each k>=4 let N(k) be the least number of right vertices needed for a strict list-count deficit when the core assignment is exactly the defect-palette assignment in Section 1. Right lists are arbitrary k-sets, including colors outside D union F. The graph and core list pattern are fixed, up to color and vertex permutations.

**Theorem B.**

    N(k)=2k ln k+(1+4 ln 2)k+o(k) as k tends to infinity.

This is an unrestricted right-list optimum within the specified defect core, not the minimum over arbitrary assignments on J(k,k-1,n).

### A. Lower bound: budget tradeoff between base pairs and optional colors

Choose c uniformly in D and then f uniformly in F_i, where c lies in E_i. Each marginal c,f is uniform on D,F respectively. Let A=sum_T |T intersect D|, B=sum_T |T intersect F|, so A+B<=kn. For each right list T the mean number of base hits is (|T intersect D|+|T intersect F|)/k<=1. If p_2 is its double-hit probability, the expected log normalized factor is

    alpha(1-E[number of hits])-delta p_2
       >=-delta |T intersect D|/k,

because p_2<=Pr(c in T). Thus E log B(c,f)>=-delta A/k. (The use of B for the palette budget and B(c,f) for the product is distinguished by its arguments.) Also E log d_i=4 ln 2/k=:L. The minimal-pair contribution is E[d_i B(c,f)], hence AM--GM gives

    R_0>=exp(L-delta A/k).

Now for each such c,f choose one extra color f' uniformly from F minus F_i; its defect index is determined uniquely. These colorings are distinct from the minimal pairs and from one another. Each additional hit reduces a right extension by factor at least (k-3)/(k-2), since the base has at least k-2 choices. Put eta=-ln((k-3)/(k-2))>0 (k>=4). Conditional on c,f the probability of f' in T is <=|T intersect F|/(k-2), because k-d_i>=k-2. Therefore by AM--GM the one-extra contribution is at least

    (k-2) exp(L-delta A/k-eta B/(k-2)).

In fact the exact weighting under the chosen random triples is d_i(k-d_i), whose log expectation is at least L+ln(k-2); this explains the multiplicity factor. Adding the two disjoint classes and using B<=kn-A yields the necessary inequality for any strict witness:

    1 > exp(L-delta A/k)
          [1+(k-2)exp(-eta(kn-A)/(k-2))].                        (2)

Put u=delta A/k-L; (2) forces u>0 and then

    n > (u+L)/delta
          +(k-2)/(k eta) ln((k-2)/(exp(u)-1)).                   (3)

The finite construction already shows N(k)=O(k ln k), so when establishing the lower bound on N(k) we may assume n=O(k ln k). Since A<=kn and delta=k^(-2)(1+O(1/k)), u=O(ln k/k). Write p=ku>0, a_k=1/(k^2 delta)=1+O(1/k), b_k=(k-2)/(k^2 eta)=1+O(1/k). Dividing (3) by k gives

    n/k > a_k(p+4 ln 2)
          +b_k[2 ln k-ln p+ln(1-2/k)-ln((exp(u)-1)/u)].

The last two logarithms tend uniformly to zero in this range of u. We do not need a lower bound on p: for every p>0, a_k p-b_k ln p is minimized at p=b_k/a_k and the minimum is b_k-b_k ln(b_k/a_k)=1+o(1). Since (b_k-1) ln k=o(1),

    N(k)/k >=2 ln k+4 ln 2+1-o(1).

### B. Matching upper bound by equalizing weighted minimal-pair products

Let c0=1+4 ln 2 and fix any epsilon>0. For sufficiently large k choose

    t=ceil(c0 k),  M=2t,
    s=ceil(2k ln k-c0 k+epsilon k).

Use s all-F lists. For the M other lists let K=k if k is even and K=k-1 if k is odd; in the odd case reserve one singleton group as in Section 2. The K grouped D colors have two doubleton groups and K-4 singleton groups. Each of the M lists consists of both E_i and F_i from groups of total d-weight exactly K/2; for odd k add one color of the reserved singleton pair, alternating its D and F colors equally often. In particular every regular group i is fully included in some m_i of the M lists and absent in the others. Its minimal pair factor is

    B_i=exp(M alpha-(alpha+beta)m_i).

A right list's capacity requires sum_i d_i m_i=K M/2. Define target incidences

    m_i^*=M/2+[ln d_i-4 ln 2/K]/(alpha+beta).

Their weighted sum is exactly K M/2. They equalize all weighted minimal-pair terms:

    ln(d_i B_i^*)=4 ln 2/K-M delta/2=ell_*.

The targets can be realized to within a uniformly bounded rounding error while maintaining exact list sizes. Choose m_d to be the nearest integer to the common doubleton target; it lies in [0,M] for sufficiently large k, since t~c0 k and the positive target shift is ~k ln 2/2. Include both doubletons in m_d rounds, neither in the others. Each round fills with K/2-4 or K/2 singleton groups, respectively. These counts lie between 0 and K-4 for K>=8. Use a cyclic ordering of the K-4 singletons and successively take the required number of next elements, advancing the cursor. Every singleton is used floor or ceil of the total singleton slots divided by K-4. That mean differs from its target by at most 4|m_d-m_d^*|/(K-4), so all m_i differ from m_i^* by O(1).

Put e_i=-(alpha+beta)(m_i-m_i^*). These errors are O(1/k), and their weighted mean (weights d_i/K) is exactly zero by the capacity equation. Consequently the weighted mean of exp(e_i) is 1+O(k^(-2)), by Taylor expansion. The grouped minimal-pair contribution (normalized by K rather than k) is exactly exp(ell_*) times that weighted mean. In the odd case the reserved singleton contributes 1/k and has minimal-pair factor 1. Combining,

    R_0=(K/k) exp(4 ln 2/K-t delta)(1+O(k^(-2)))+(k-K)/k
       =1+(4 ln 2-c0)/k+O(k^(-2)).

For the optional colors, every regular F_i appears in at least s+t-O(1) right lists: singleton target shifts are bounded (4 ln 2/[K(alpha+beta)]=O(1)), and doubleton shifts are positive for large k. The odd reserved F color occurs s+t times. Thus (1) implies

    P(J,L)/P(J,k)
       <=R_0 exp(k exp(-(s+t-O(1))/k))
       =1+[4 ln 2-c0+exp(-epsilon)]/k+o(1/k)
       =1+[-1+exp(-epsilon)]/k+o(1/k)<1

for sufficiently large k. The number of right vertices is 2t+s=2k ln k+(c0+epsilon)k+O(1). As epsilon>0 is arbitrary, this proves the matching limsup and Theorem B.

## 4. Evidence and limits

[Exact rational checker](../sims/defect-palette-agent21.py) verifies the sufficient certificates for 47 explicit finite cases k=4..50 and 192 targeted-incidence cases k=9..200 with epsilon=1/2. Numeric logs only select integer candidates; the certificate checks exact palette capacities and exact rational strict inequalities, using (1-1/k)^H as an upper bound for the penalty per optional color and exp(kp)<=1/(1-kp) for 0<=kp<1. The proof of both theorems is analytic and uses no finite computation. The earlier unrestricted two-separator rate is separate; this new optimum fixes the higher-connectivity core assignment and permits arbitrary right lists. A lower bound of order k log k over all graphs or unrestricted core assignments is not established. Independent review, source priority and original Q9 promotion remain outstanding.
