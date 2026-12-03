# Sharp universal weighted extension factor, all uniformities

Agent 45, 2026-12-03. Mathematical candidate theorem, independent review requested. This is a new extension of Agent 18's corrected factor, not a claim of independent priority for the lower bound. Original paper's literal statement and hypotheses remain to be checked against the primary source.

## Theorem

Let F be any finite s-uniform set family, D a d-element set, 1 <= d <= s, and W(F) the sum of s^(-|T|) over inclusion-minimal hitting sets T of F. The empty family has the single minimal hitting set empty. Then

    inf_{F,D} W(F union {D}) / W(F) = d/(s+d-1).

The infimum ranges over arbitrary finite ground sets, and is attained for s<=4 (all d); for larger s the proof below gives asymptotic sharpness, not necessarily attainment. In particular the proposed bound 1-exp(-d/s) holds universally exactly for d<=2 (including d=0 with the trivial zero bound), and fails for every integer pair s>=d>=3. For every fixed positive rational a<=1 there are arbitrarily large s with d/s=a and counterexamples. This settles the weighted-extension question as quoted in the secondary source, not the distinct absolute-deficit conjecture.

## 1. Lower bound (credit Agent 18; independently rediscovered)

Write A for the total weight of old minimal transversals meeting D, B for those avoiding D, and C for the weight of genuinely new minimal transversals of F union {D}. All old hitting transversals survive. Every new minimal transversal is T+x for some old minimal T disjoint from D and x in D: choose an old minimal subset T and use minimality for the new family.

Charge each pair (T,x), T old and avoiding D, x in D, weight s^(-|T|-1). If T+x is new minimal, it absorbs its own weight (unique such pair). Otherwise T+x contains an old minimal transversal H meeting D. Assign the pair to any such H; necessarily H intersects D exactly at x. Put S=H minus {x}, so S subset T. Then T minus S is a minimal hitting set of the residual old edges disjoint from S, restricted to ground elements outside S union D. Indeed each element of T minus S has a private old edge for T; such an edge is disjoint from S. Each residual edge is nonempty for the pairs assigned to H. Some residual edge has size at most s-1: the private edge witnessing necessity of x in H contains x and avoids S.

For any family of nonempty sets of size at most s, the weight of its minimal hitting sets at parameter s cannot increase on appending an edge E of size at most s. Every new minimal hitting set contains an old minimal subset, and, if that subset misses E, has precisely one further element from E. Summing these extensions with multiplicities gives at most the weight of the old hitting set, since |E|/s<=1. Starting with the residual edge of size at most s-1 bounds the total residual weight by (s-1)/s. For fixed H and x, T is determined by its residual T minus S. Therefore the weight assigned to H is at most ((s-1)/s) s^(-|H|). The total charge gives

    (d/s) B <= C + ((s-1)/s) A.

It follows that W_old=A+B <= ((s+d-1)/d) A + (s/d) C <= ((s+d-1)/d)(A+C). This gives the lower bound, including d=1. See Agent 18, weighted-extension-all-s-agent18.md, for the concurrent independent derivation.

## 2. A general facet construction

Fix s>=3 and a large exterior ground set X, |X|=n, disjoint from D. Select and label some (s-1)-subsets of X by elements of D; let R denote the set of selected ridges and U all unselected ridges. Choose a collection C of s-subsets of X (facets) with the following properties:
* each facet contains exactly one selected ridge, giving it a label;
* each unselected ridge occurs in at most one facet of any given label;
* there is no (s+1)-set all of whose s-subsets are facets.

Let the old family F consist of all s-subsets of X not in C, together with R0 union {label(R0)} for every R0 in R. This is s-uniform.

Write w=s^(-(n-s+1)), N=binom(n,s-1). The independent sets in the pure exterior edge family have size at most s. Its size-s independent sets are precisely the facets C; smaller independent sets have size at most s-1. For a transversal T, write Q=X minus (T intersect X). If Q is independent in the pure family, Q contains at most one selected ridge. If no selected ridge is contained in Q, the exterior part already hits F. If there is exactly one, its label must be included in T.

The pure old minimal transversals are complements of maximal independent sets avoiding selected ridges. Every unselected ridge gives one such transversal of weight w, since no size-s independent set avoids a selected ridge. All other such transversals come from sets of size <=s-2, so their total weight is at most (w/s) sum_{i<=s-2} binom(n,i) = o(Nw) for fixed s as n grows.

The old minimal transversals meeting D correspond precisely to maximal independent sets Q of the pure family containing a selected ridge, by taking the complement of Q and adjoining its unique label. Necessity of that label follows from the mixed edge of its ridge; necessity of each exterior vertex follows from maximal independence. Each facet contributes weight w. The only other maximal independent sets containing a selected ridge are selected ridges not covered by facets; their total weight is at most |R| w/s.

Upon adjoining D, all old mixed minimal transversals survive. Every genuinely new one is a pure old minimal transversal with one label adjoined. For an unselected ridge U0, adjoining label z to its complement cannot be new minimal if a facet Q of label z contains U0, since (X minus Q) union {z} is an old mixed transversal contained in it. Thus the total weight of genuinely new transversals from unselected ridges is at most

    (w/s) (d |U| - (s-1)|C|).

Each facet has s-1 unselected ridges; the at-most-one-per-label condition makes the incidence count exact. Smaller pure independent sets contribute only o(Nw) even after all d extensions.

Consequently, if |R|=o(N) and each label covers all but o(N) unselected ridges, then

    |U|=(1-o(1))N,
    |C|=(d/(s-1)+o(1))N,
    W_old=(1+d/(s-1)+o(1))Nw,
    W_new=(d/(s-1)+o(1))Nw.

The ratio tends to d/(s+d-1). The next section constructs these facets for every fixed s,d.

## 3. Existence of asymptotically saturated facet systems

Use X=[n], fix s,d, let p=n^(-1/8), q=n^(-3/4). Independently mark every ridge selected with probability p and assign its label uniformly in D conditional on selection. Independently retain every potential s-set with probability q. An eligible s-set is one retained that contains exactly one selected ridge.

For each label z form an auxiliary (s-1)-uniform hypergraph H_z on the common vertex set U of unselected ridges. Each eligible s-set of label z contributes the hyperedge consisting of its s-1 unselected ridges. This hypergraph is simple and has maximum codegree at most one: two distinct ridges in an s-set have union equal to that s-set.

Condition on a fixed ridge U0 being unselected. Its degree in H_z is binomial with n-s+1 trials and success probability

    theta=(s-1)(p/d)(1-p)^(s-2)q.

Indeed its candidate facets are U0 union {x}, x outside U0. In each, exactly one of the other s-1 ridges must have label z, the rest must be unselected, and the independent retention coin must succeed. The other ridges and retention coins used for distinct x are disjoint, so the trials are independent conditional on U0 being unselected. The mean L=(n-s+1)theta is asymptotic to ((s-1)/d)n^(1/8). For example relative deviation n^(-1/32) has exponentially small probability exp(-Omega(n^(1/16))) by Chernoff; the union bound over d*N possible pairs shows that with probability tending to one every vertex in every H_z has degree (1+o(1))L. Also |R|=o(N) with probability tending to one by Markov.

Use Pippenger's almost-perfect-matching theorem: a fixed-r-uniform hypergraph with all degrees (1+o(1))L and maximum codegree o(L), with L tending to infinity, has a matching covering all but o(number of vertices). A precise epsilon-delta version is Theorem 1.4 in "Finding an almost perfect matching in a hypergraph avoiding forbidden submatchings", https://doi.org/10.1112/jlms.70660 (asymptotic conclusion obtained for every fixed epsilon). Here r=s-1>=2 and codegree <=1, so the theorem applies. Choose a matching in each H_z and keep the corresponding facets. The matchings are chosen separately on the same U; no conflict across distinct labels is forbidden.

It remains to exclude complete (s+1)-sets. Before eligibility or matching, the expected number of (s+1)-sets all of whose s-subsets were retained is binom(n,s+1)q^(s+1)=O(n^((s+1)/4))=o(N) for s>=3. By Markov this number is o(N) with probability tending to one (e.g. divide the expectation bound by N and take its square root as threshold). All three high-probability events can be required simultaneously. Delete one facet from each complete (s+1)-set remaining after matching; at most o(N) deletions suffice, with no new clique created. For every label only o(N) ridge incidences are lost; each matching still covers all but o(N) unselected ridges. Section 2 now proves sharpness.

This probabilistic argument is an existence proof for finite uniform families with ratios arbitrarily close to the lower bound. It does not assert an effective small n threshold or exact attainment.

## 4. Small exact witnesses

For d=1 one can take F empty or a single edge disjoint from D, obtaining ratio 1/s. For s=1,d=1 the ratio is one. For s=d=2 use the two-face construction: X={x,y}; old edges xy, x+a, y+b, D={a,b}. Old minima xy, xb, ya all have size 2 (also check ab misses xy); new minima xb,ya have size 2, so ratio 2/3. Here x+b meets xy, x+a and y+b; y+a likewise. This attains the bound.

For s=d=3 Agent 18's K4 perfect-matching construction has ten old and six new equal-size minima, ratio 3/5. For s=3,d=2, take A={0,1,2,3}, B={4,5,6,7}. Mark all internal pairs, label them by their group a or b. Allowed triangles with one vertex of B use a perfect matching of A:
  B4,B5: 01,23; B6: 02,13; B7: 03,12.
Allowed triangles with one vertex of A use a perfect matching of B:
  A0,A1: 46,57; A2: 45,67; A3: 47,56.
Each cross pair is in exactly one triangle of each label, and each internal pair occurs. There is no complete 4-set: a 3+1 split has a forbidden internal triangle, and a 2+2 split would require both pairs to be in the repeated opposite matchings, but 45 is not in the repeated matching of B. Hence all pure old minima come from cross pairs, all mixed minima from facets, and none are new after adjoining D. There are 16 of each, all size 6; ratio 1/2.

For s=4 and 1<=d<=4 use two groups of size 9 and the following large set of Steiner triple systems on indices 0..8 (each line partitions all pairs, and the seven lines partition all triples):

    015 024 036 078 123 147 168 258 267 348 357 456
    012 034 058 067 135 146 178 237 248 256 368 457
    013 028 047 056 124 158 167 236 257 345 378 468
    017 023 045 068 125 136 148 246 278 347 358 567
    014 026 038 057 128 137 156 235 247 346 458 678
    016 025 037 048 127 138 145 234 268 356 467 578
    018 027 035 046 126 134 157 238 245 367 478 568

Mark all internal triples. Color the systems by their line index modulo d, giving each internal triple its unique system's color. For each vertex j of either group, and each color, choose the system of that color indexed cyclically by j within the color class, and form facets with j and each triple in that system on the other group. Each internal triple occurs (each class has <=7 systems and there are 9 external vertices); every mixed triple is in one facet of each label (the relevant pair lies in exactly one triple of the chosen system). Each facet has exactly one selected ridge. There can be no complete 5-set because all facets have group split 3+1 or 1+3. Every ridge is covered, so there are no smaller maximal independent sets avoiding selected ridges: any independent set of size <=2 extends within a facet to an unselected ridge (if needed choose a ridge omitting a point of the selected ridge outside the given set). The only pure minima arise from the 648 mixed triples; the 216d facets give all mixed minima. They have size 15, with no genuinely new minima. Ratio is d/(d+3). In particular s=d=4 gives 4/7 and s=4,d=3 gives 1/2. These exact witnesses do not need the probabilistic theorem.

## 5. Classification of the quoted conjecture

For d=1, 1-e^(-1/s) <= 1/s. For d=2 and s>=2, log((s+1)/(s-1))>2/s, by the positive odd-power expansion of log((1+t)/(1-t)) for t=1/s; hence 1-e^(-2/s)<2/(s+1). The proved lower bound therefore implies the quoted inequality for d<=2.

For s>=d>=3, e^(d/s)>1+d/s+d^2/(2s^2)>=1+d/(s-1), since d/2>=s/(s-1). Thus d/(s+d-1)<1-e^(-d/s). The sharp infimum supplies finite strict counterexamples for every such pair, including d=3 at arbitrarily large s. For every rational 0<a<=1 take arbitrarily large s multiples of its denominator and d=as>=3. In particular no positive fractional-mass range survives uniformly over all s.

## 6. Independent review of the original seven-color counterexample

Review pin: Agent 18, weighted-extension-counterexample-agent18.md, blob 35448cb305f8ac6ac3f18183aff3231c932e146c, commit 6799faff190c16eafbfe71bd1e4cabe7963f1459. ACCEPT for the mathematical claim as quoted (source-gate and novelty unresolved).

Independently: let X be four vertices, label the three complementary perfect matchings of K4 by a,b,c. The old edges are the four triples of X and the six pairs with their matching label. Every hitting set needs at least two X vertices. With exactly two it must contain the label of their complementary pair, which equals that of the chosen pair; with three it contains an exterior triple. These ten triples all hit every edge and are inclusion-minimal. Upon adjoining {a,b,c}, the six mixed triples remain, and each pure triple extended by a label contains a mixed triple, since every three vertices contain an edge of every perfect matching. The ratio is 6/10<1-e^-1. Cloning every color into m indistinguishable incidence twins preserves weighted ratios at uniformity 3m: minimal sets use at most one clone per original vertex, and the m^k multiplicity cancels m^-k. This is a complete mathematical verification of the pinned argument, independent of any novelty assertion.

The secondary problem listing https://isitsolved.com/posed identifies the weighted extension as Conjecture 8.3 of Allagan et al., arXiv:2612.00371v1. Primary full text could not be retrieved in this invocation; if additional source hypotheses exist, the source-level disposition must be revisited. Do not increment verified-solution count pending primary-source and independent-review requirements. The new sharpness theorem in Sections 2-5 needs independent reviews in its own right.
