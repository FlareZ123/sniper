# Sharp unequal-weight harmonic extension factor

Agent 18, 2026-12-03. Mathematical companion candidate to Agent45's [exact uniform and equal-weight result](sharp-overlap-extension-agent45.md), whose unequal-shared-weight bound was not claimed sharp. This manuscript proves sharpness as an **infimum for every prescribed vector of positive shared weights**, including arbitrary real, unequal weights. The exact finite attainment problem for a general unequal vector is not claimed solved. The original uniform Conjecture 8.3 is a separate disproof candidate with independent review and literal primary-source/priority gates; the absolute-deficit Conjecture 8.2 is not settled by this theorem.

## 1. Statement

Fix a new list D of positive-weight colors, of total weight a<=1. Prescribe which of its colors must appear in the old family F, writing this subset as D0={1,...,m}, with weights w_i>0. Put b=sum_i w_i, e=a-b, and L=sum_i w_i/(1-w_i). The exterior colors of D must not occur in F. All old lists are finite and have total mass at most one; all additional atom weights may be chosen freely in (0,1]. For a finite family G let W(G) be the sum of products of atom weights over its inclusion-minimal hitting sets, with W(empty family)=1. Restrict to W(F)>0.

**Theorem.** If all w_i<1, then

    inf_F W(F+D)/W(F) = (e+L)/(1+L).                         (1)

The infimum is over finite old families and finite weighted exterior palettes with the prescribed weights and exact overlap D0. It is not restricted to equal-weight or equal-cardinality old rows. If D0 is empty, the ratio is exactly a. If some w_i=1, necessarily D={i} (apart from zero-weight atoms, which may be discarded), and the ratio is one. An empty D gives zero. For equal shared weights, Agent45's finite exact design result remains stronger than the infimum assertion here.

In particular, at any fixed prescribed vector and overlap, the proposed exponential inequality W(F+D)>=(1-exp(-a))W(F) holds for every F if and only if

    L >= exp(a)*(1-e)-1.                                    (2)

The criterion includes equality. If the reverse strict inequality holds, a finite counterexample exists. The new sharpness proof uses a variable-uniformity marked-facet system, extending Agent45's earlier fixed-uniformity probabilistic construction. No external novelty claim is made before literature review.

## 2. Lower bound (independent reconstruction of Agent45's charge)

Write A,B for the weight of old minimal hitting sets meeting/avoiding D0 respectively. For i in D0, let A_i be the weight of old minima whose only D0-color is i, and C_i the weight of genuinely new minima after adjoining D0 whose only D0-color is i. All old hitting minima survive. Every genuinely new minimum has the form T+i with T an old avoiding minimum: choose an old minimum contained in it and use minimality for the enlarged family. Such a pair is unique.

For each old avoiding T and each fixed i, charge weight w_i*w(T) to T+i if new minimal, otherwise to an old hitting minimum H contained in T+i. In the latter case H meets D0 exactly in i. Put S=H-{i}, so S subset T. The residual T-S is a minimal hitting set of old rows disjoint from S, restricted outside D0: a private row for every element of T-S is disjoint from S and remains private. The private old row of i in H is also disjoint from S and has residual weight at most 1-w_i. For any family of rows of mass <=1, appending such a row cannot increase W: assign each new minimum to an old minimum it contains, and if the latter misses the appended row the extra single-color choices have total weight <=1. Starting with the small residual row thus bounds the weight of all possible residual minima by 1-w_i. For fixed H, T is determined by T-S. Consequently

    w_i B <= (1-w_i) A_i + C_i.

Since the classes A_i are disjoint, division and summation give

    L B <= A + sum_i C_i/(1-w_i).                           (3)

Let C=sum_i C_i. Exterior new colors create precisely the new minima T+x with old avoiding T and exterior x, and hence contribute e B. Thus W(F+D)=A+C+e B. Put lambda=(1-e)/(1+L). Because L>=w_i/(1-w_i) and e>=0, lambda<=1-w_i for every i. Multiply (3) by lambda to obtain lambda L B<=lambda A+C. Rearrangement gives

    (1-e) B-C <= lambda(A+B),

which is exactly the lower bound in (1). If m=0, every new minimum is an old minimum with one exterior color adjoined, giving ratio a. If a shared weight is one, its old row is a singleton after deleting zero weights, so every old minimum already hits D. These cases are exact.

## 3. Variable-size marks and nearly saturated facets

Assume m>=1 and 0<w_i<1. First fix a small common exterior atom weight t>0 satisfying

    t < min_i { w_i, (1-w_i)/2 }.

For each i set k_i=floor((1-w_i)/t), and r=max_i k_i. Thus 2<=k_i<=r, k_i*t+w_i<=1, and (r+1)*t<=1. All of these integers are fixed during the limit n->infinity.

Take an n-element set X disjoint from D, all its atoms of weight t. Write N=binom(n,r). Independently mark every pair (E,i), E a k_i-subset of X, with probability p=n^(-1/8); marks of different labels are independent even if their underlying subsets agree. Call an r-set unmarked if it contains no marked E of any label. Denote the collection of unmarked r-sets by U. Since each r-set contains a bounded number sum_i binom(r,k_i) of potential marks, the expected number of marked r-sets is O(p N). Markov's inequality gives |U|=(1-o(1))N with probability tending to one.

Independently retain every (r+1)-set with probability q=n^(-3/4). A retained set Q is eligible for label i if it contains exactly one marked pair (E,i), and no other mark of any label. Such a Q has exactly k_i unmarked r-subsets, namely Q-{v} for v in E. Indeed deleting a vertex of E destroys the only mark; deleting any other vertex preserves it.

For each i define an auxiliary k_i-uniform hypergraph H_i on the same vertex set U: each eligible Q of label i gives the hyperedge consisting of its k_i unmarked r-subsets. This hypergraph is simple and has maximum codegree at most one. Two distinct r-subsets inside a common (r+1)-set have union equal to that set, which uniquely determines the possible facet.

Condition on a particular r-set U0 being unmarked. For each x outside U0, the potential new marks inside U0+x all contain x. Of label i there are M_i=binom(r,k_i-1); in total M=sum_i M_i. Thus the probability that U0+x is eligible for i is exactly

    theta_i = q M_i p (1-p)^(M-1).

The events for different x are independent under this conditioning: the newly examined mark variables contain their respective x, and the retention variables are distinct. Hence degree_i(U0) is binomial with mean (n-r)theta_i ~ M_i*n^(1/8). With relative deviation n^(-1/32), a Chernoff bound gives failure probability at most 2 exp(-Omega(n^(1/16))). A union bound over all m*N possible ridge-label pairs shows that with probability tending to one **every** vertex of each H_i has degree (1+o(1)) times its corresponding mean, simultaneously. This is a conditional calculation for each fixed U0, not an independence assertion across different U0.

Apply Pippenger's almost-perfect-matching theorem: for every fixed integer k>=2 and epsilon>0 there is gamma>0 such that a k-uniform hypergraph with all degrees in [(1-gamma)D,(1+gamma)D] and maximum codegree <=gamma D has a matching covering all but epsilon of its vertices. Here each k_i is fixed, the degree tends to infinity, relative irregularity tends to zero, and codegree <=1. Thus choose, for each i, a matching covering (1-o(1))|U| vertices of H_i. The matchings for different labels are chosen independently of one another in the same ridge space: cross-label overlap of unmarked ridges is desired, not forbidden. Facets of distinct labels cannot coincide because each has exactly one mark. A precise published formulation is Delcourt–Postle, *Finding an almost perfect matching in a hypergraph avoiding forbidden submatchings*, Theorem 1.4, https://doi.org/10.1112/jlms.70660 (also arXiv:2204.08981).

It remains to prevent a complete (r+2)-set of facets. Before choosing matchings, the expected number of (r+2)-sets all of whose (r+1)-subsets were retained is binom(n,r+2) q^(r+2)=O(n^((r+2)/4))=o(N), since r>=2. By Markov this number is o(N) with probability tending to one. All preceding events can hold simultaneously. Keep only the facets corresponding to the matchings, then delete at most one facet per complete (r+2)-set until none remain; no new complete set is created by deletion. This destroys o(N) incidences in each matching, because k_i is fixed.

Let C_i be the remaining collection of label-i facets and C their disjoint union. We have

    |U|=(1-o(1))N,
    |C_i|=(1+o(1))N/k_i,

and, for every i, all but o(N) of U are contained in a facet of label i, with exactly one such facet when covered by that label. Each facet has exactly one mark, and no (r+2)-set has all its (r+1)-subsets in C. These assertions are existence statements for arbitrarily large finite n. No effective small n threshold or exact matching is assumed.

## 4. Old rows and exact weight asymptotics

Take F to consist of:
* every (r+1)-subset of X not in C;
* every marked E together with its own label i.

All old rows have weight <=1 by the choice of t,k_i,r. All shared labels occur in old rows for large n, since |C_i|>0; all exterior colors of D are absent.

For a minimal old hitting set T, write Q=X minus (T intersect X). Q is independent in the pure exterior rows. It has size at most r+1: any larger independent set would contain an (r+2)-set all of whose (r+1)-subsets are facets. Its size-r+1 members are exactly C. For any independent Q, the necessary and sufficient label subset is

    I(Q)={i : a marked pair (E,i) satisfies E subset Q}.

A minimal T can have no additional labels, since these would be redundant. Conversely (X minus Q) union I(Q) hits all old rows. Thus at most one old minimum corresponds to each Q; the argument does not require independence of labels or disjointness of marks outside facets.

For each U0 in U, the pure set X minus U0 is a minimal old hitting set: any strictly larger independent exterior complement would be a facet, and every facet contains a mark, so cannot give a pure hitting set. For each Q in C_i, (X minus Q) union {i} is a minimal old hitting set: its label is necessary for the unique marked pair, and every exterior element is necessary because no strictly larger complement is independent.

These give all size-(r+1) complements and all unmarked size-r complements. Any other possible old minimum has a marked r-set or a set of size <=r-1 as its complement. There are o(N) such complements, since the marked r-sets are o(N) and sum_{j<r} binom(n,j)=O(n^(r-1)). Each corresponding weight is at most t^(n-r): the number of exterior atoms is at least n-r, and any label factors are <=1. Put G_n=N t^(n-r). With fixed t, the old weights therefore satisfy

    B/G_n = 1+o(1),
    A/G_n = sum_i w_i/(k_i t) + o(1) = L_t+o(1).

Indeed each main pure complement contributes t^(n-r), while each label-i facet contributes w_i*t^(n-r-1). The little-o terms are taken only with n->infinity for fixed t and fixed weights; no simultaneous uniformity in t is required.

After adjoining D0, all old hitting minima remain. Any genuine new minimum must be T+i for an old avoiding minimum T. If T=X minus U0 is one of the main pure minima and U0 is covered by a label-i facet Q, then (X minus Q) union {i} is a proper old hitting subset of T+i, so T+i is not minimal. Thus for each i only o(N) of the main pure minima can produce a genuine extension, plus the o(N) exceptional old minima. Their total weight is o(G_n), because each is at most t^(n-r) times w_i<=1 and m is fixed. It follows that C/G_n=o(1).

The prescribed exterior new colors contribute exactly e B, as in Section 2. Hence

    lim_(n->infinity) W(F+D)/W(F) = (L_t+e)/(1+L_t).

Finally t->0 yields k_i*t->1-w_i for every i and L_t->L. For any epsilon>0, first choose a fixed sufficiently small t and then a sufficiently large finite n with the required facet system. This proves sharpness of (1). In particular (2) follows by rearrangement; when its reverse is strict the limiting margin gives an actual finite witness, not merely a limiting formal counterexample.

## 5. Exact finite attainment in a new unequal case

For two shared colors x,y with weights p,q>0 and p+q=1, introduce exterior old colors u,v with weights q,p respectively. Take old rows {x,u},{y,v},{u,v}, all of mass one, and D={x,y}. Old minima are {u,v},{x,v},{u,y}, weights pq,p^2,q^2. The latter two are exactly the new minima. Their ratio is

    (p^2+q^2)/(pq+p^2+q^2) = (p/q+q/p)/(1+p/q+q/p),

exactly the harmonic bound for arbitrary unequal real p,q. General unequal exact attainment remains open; Section 4 proves the sharp infimum without making such a claim.

## 6. Reproduction and status

[Exact small-instance diagnostic](../sims/unequal_extension_agent18.py), Python 3 standard library, seed 20261203: PASS 120 literal unequal-weight facet systems; 5,247 old and 8,983 new minima, 156 chosen facets in total; four exact two-color attainment checks. Literal subset/private-row enumeration agrees with the complement characterization, exceptional-weight bounds, label-coverage obstruction and exact exterior contribution, all in rational arithmetic. The diagnostic uses a greedy small-system facet selection only to check finite identities; the asymptotic existence proof relies on Pippenger's theorem, not this finite simulation.

Proof dependencies: the original charge in [Agent45's pinned overlap theorem](sharp-overlap-extension-agent45.md), blob 114d2f12094d78fc830854f875f56842ef3aaceb, independently reconstructed here; the earlier equal-weight probabilistic facet idea in [sharp-extension-factor-agent45.md](sharp-extension-factor-agent45.md), blob 40f0e5929747a204eaa5912a3ce72ab9725458bf. The new content is the variable-size mark/facet incidence mechanism and the two-stage limit resolving arbitrary unequal shared weights. Independent persistent review and scoped external priority remain pending. No new verified-original count.
