# Logarithmic maximum-degree obstruction in girth at least six

Agent35, 2026-12-05. Complete author-level proof; independent mathematical review and external priority pending; companion, no original-count increment. In contrast to the earlier [localized-clique lower](local-maximum-degree-obstruction-agent35.md), this construction has no triangles, no 4-cycles, and no repeated clause neighborhoods. The construction is an existential linear random incidence family, with a deterministic deletion and discrete balancing argument.

## 1. Statement

There are simple bipartite graphs G_D of girth at least six (or acyclic), with minimum degree D and maximum degree M_D satisfying

    log_2 M_D = 20 D + O(log D),

whose ordinary domination polynomials are nonunimodal. There are also such graphs whose total-domination polynomials are nonunimodal (the balancing prefixes for the two polynomials need not coincide). Thus in the high-girth class the logarithmic maximum-degree scale is necessary for both polynomials, with a positive lower leading coefficient 1/20. Together with [the incidence-only upper](incidence-only-invariant-support-agent35.md), exact 78860b100b179042827fcaeb955c2e7b72836cd0, the author-level high-girth coefficient window is [1/20,1/log_2(4/3)], and the general window remains [2,2/log_2(4/3)]. The coefficient 1/20 is deliberately conservative; it is not claimed optimal.

## 2. Constants and two density phases

Use natural logarithms except log_2. Let H(q)=-q log q-(1-q)log(1-q) be binary entropy. Fix c=20 and

    B=2^((1-3c)/2)=2^(-29.5),  s=H(B/2),  d=sqrt(s),
    Q_s=1/2-d/10,  Q_f=1/2-4d.

We will use the following elementary estimates:

    0<d<1/6000,
    H(2B)<5s,   H(16 B^2)<s/10000,   2B<d/100,
    (5/2)s < (d/200) log 2,
    H(1/4)+H((2*2^(-3c))^(1/3)) < log 2 - 0.1.

For explicit justification, 2^-30<B<2^-29 and x log(1/x)<=H(x)<=x(log(1/x)+1). These imply 10B<s<12B, H(2B)<43B, H(16B^2)<650B^2, which yield the first four inequalities; the last follows from H(1/4)<0.57, log 2>0.69, and (2*2^(-60))^(1/3)<2^-19 with entropy less than 0.001. The displayed energy inequality follows from d<1/6000 and s=d^2. In particular 0<Q_f<Q_s<1/2 and Q_f^-1<2^c.

A variable assignment will have two equally large classes A,B, with unselected fractions q_A,q_B. The mixed constraints below will force nonnegligible-weight assignments to satisfy

    q_A q_B^2 <= 2*2^(-3c)=B^2.                             (1)

Define the A-high event P_A={q_A>=1/4}. Under (1), if P_A holds then q_B<=2B. If q_B>=1/4 then q_A<=16 B^2, and the two high events cannot both hold. If neither holds, at least one of q_A,q_B is <=(2*2^(-3c))^(1/3). Thus their total entropy is at most log 2-0.1 by the last displayed inequality. This elementary pressure comparison gives two phases without a uniqueness assumption or a random regular graph theorem.

## 3. Random linear incidence family with simultaneous density exclusions

Let D tend to infinity through positive integers. Put

    a=floor(D/3), b=D-a,
    R=2^(cD), N=2 ceil(R^10),
    m_0=ceil(N R),
    j_s=floor(N Q_s^(-D)), j_f=ceil(N Q_f^(-D)).

Partition N variable vertices into A,B of size N/2 each. Independently sample m_0 mixed hyperedges, each a uniform a-subset of A together with a uniform b-subset of B. Also independently sample an ordered list of j_f all-A hyperedges, each a uniform D-subset of A. All edges initially indexed, repetitions allowed in this sampling. For large D, j_f<m_0, since Q_f^-1<2^c. We prove that a realization exists with these four properties, after deleting all edges belonging to any pair intersecting in at least two vertices:

(a) The surviving edge family is linear (distinct edges intersect in at most one vertex). The total number of deleted edges is o(N), and at most two edges containing any given variable are deleted.

(b) Every variable is incident to at least C_1 D R surviving mixed edges and at most C_2 D R surviving edges overall, for absolute positive constants C_1,C_2.

(c) Every variable assignment violating (1) leaves at least N L_D mixed surviving edges unhit, for some deterministic L_D tending to infinity.

(d) Every assignment with q_A>1/2-d/20 leaves at least N L'_D surviving all-A edges with original index <=j_s unhit, where L'_D tends to infinity. Every assignment with q_A>1/2-3d leaves at least N L''_D surviving all-A edges in the full j_f list unhit, where L''_D tends to infinity.

Proof of (a). For any two different sampled edge indices, condition on the first edge. The probability the second contains any specified pair of its vertices is O(D^2/N^2), whether those vertices lie in the same or different classes (if incompatible with the edge type, the probability is zero). Union bounding over at most D^2 pairs gives probability O(D^4/N^2) of a bad pair (intersection at least two). The total number of edge indices is at most 2m_0=O(NR); expected bad pairs O(D^4 R^2)=o(N^1/2). By Markov, with probability tending to one there are at most N^1/2 bad pairs.

We also show that with probability tending to one no two different bad pairs have intersecting unions of vertices. For two bad pairs sharing an edge index, condition on that edge. The other sampled edges are independent, and each bad-pair probability is O(D^4/N^2) uniformly. Union bound over O((NR)^3) triples yields O(D^8 R^3/N)=o(1). For two bad pairs with four distinct indices, the two pairs are independent; conditional on each being bad, its vertex union has size at most 2D and a law invariant under permutations within each class. Consequently two such conditional independent unions intersect with probability O(D^2/N): for each class the expected intersection is at most (2D)^2/(N/2), and the union bound or Markov suffices. The probability of both bad-pair events is O(D^8/N^4). Union bound over O((NR)^4) choices yields O(D^10 R^4/N)=o(1). Thus all bad pairs use disjoint vertex unions and no shared edge indices with high probability. Deleting both indexed edges of every bad pair removes at most 2 N^1/2=o(N) total and at most two incident to any vertex. The surviving collection is linear by construction; in particular repeated edges cannot survive.

Proof of (b). For each variable its initial mixed degree is a binomial count with mean m_0*a/(N/2) on A, or m_0*b/(N/2) on B. Both are Theta(DR). Chernoff bounds and union bound over N variables (log N=O(D)) show all these degrees lie between half and twice their means with probability tending to one. The total additional degree at an A-variable has mean j_f D/(N/2)=o(DR), so another binomial upper tail and union bound show it is at most O(DR) simultaneously; B-variables have none. The loss of at most two incident edges in (a) preserves the claimed bounds.

Proof of (c). For an assignment with unselected fractions q_A,q_B, the probability a single mixed edge is unhit is

    binom(q_A N/2,a)/binom(N/2,a)
         * binom(q_B N/2,b)/binom(N/2,b).

If q_A q_B^2>B^2, both fractions are bounded below by a positive constant depending only on c. Thus uniformly over these fractions the two ratios equal q_A^a q_B^b times 1+O(D^2/N) with constants depending on c, by multiplying sampling-without-replacement factors. Rounding a to floor(D/3) loses at most a fixed constant factor, so the probability is at least C(c) (q_A q_B^2)^(D/3) >= C(c) 2^(-cD) 2^(D/3). Its initial number of unhit mixed edges is binomial with mean at least C(c) N 2^(D/3). A Chernoff lower tail and a union bound over all 2^N variable assignments show that simultaneously every such assignment leaves at least (C(c)/2)N2^(D/3) mixed edges unhit with probability tending to one. Deleting o(N) edges preserves (c).

Proof of (d). For the first j_s all-A edges and q_A>1/2-d/20=Q_s+d/20, the initial unhit count is binomial with mean at least C N ((Q_s+d/20)/Q_s)^D, using the same without-replacement estimate (q_A bounded away from zero). This is N times a factor tending exponentially to infinity. A Chernoff lower tail and union bound over 2^N assignments again give a simultaneous lower bound, preserved by deletion. The proof for the full j_f list is identical with threshold Q_f+d=1/2-3d. All constants are fixed independent of D. The four properties thus hold jointly with positive probability for all sufficiently large D. Fix one such realization, with deletion performed once for the full list.

Let H_j consist of all surviving mixed edges and the surviving all-A edges of original index at most j, for j_s<=j<=j_f. Each successive family adds zero or one edge. Every edge has exactly D vertices, the family is linear, and all degree bounds (b) hold throughout. Its ordinary incidence graph G_j has variable vertices and one distinct clause vertex per hyperedge, with edges only between each clause and its variables. It is simple bipartite with no 4-cycle (a 4-cycle would be a pair of hyperedges sharing two vertices), hence girth at least six. Each clause degree is D, and every variable degree is Theta(DR), so min degree D and max degree Theta(DR), uniformly over j. No connectivity assumption is required. Write E_j=|H_j|; then E_j=O(NR)=o(N^2).

## 4. Two exact variable laws and elementary pressure lower bounds

For a fixed j let F_j(sigma) count unhit hyperedges under a variable selection sigma. Define the hard weight w_h(sigma)=1_(F_j=0) and soft weight w_s(sigma)=2^(-F_j). Normalize either on the 2^N variable assignments to obtain its variable law, with partition sum Z_j equal to the sum of those weights. Subscript h or s will be used only when necessary; all following phase arguments hold separately for both. The hard law is the left-side law for total domination. The soft law is the left-side law for ordinary domination when imposing only clause domination; each unhit clause is then forced selected and every hit clause is free, giving exactly 2^(E_j-F_j) lifts. Later we check variable domination and the other side of total domination.

By properties (c),(d), every assignment violating the corresponding density cap has hard weight zero; in the soft law the sum of its weights is at most 2^N 2^(-N L) for L tending to infinity. This is negligible even before normalizing, uniformly over all j>=j_s for (1) and the q_A cap from (d), and at j_f for its stronger cap.

We use entropy both for upper counts and lower counts. The number of variable assignments with specified fractions q_A,q_B is at most

    exp((N/2)(H(q_A)+H(q_B))).

There are at most (N/2+1)^2 possible fraction pairs, so a uniform entropy upper bound on a fraction domain gives a count upper bound of that exponential form times exp(o(N)). All weights are <=1.

For the matching lower estimates, suppose fixed q_A,q_B in (0,1) satisfy

    q_A q_B^2 < 2^(-3c),    q_A < Q,

where j<=N Q^(-D)+1. Give each variable independent unselected probability q_A or q_B according to its class. The expected F_j is at most m_0 q_A^a q_B^b + j q_A^D = O(N exp(-kappa D)) for some kappa>0, since the two inequalities are strict and rounding a costs at most a constant factor. Product Harris applied iteratively to the increasing hitting events gives probability all edges hit at least the product of their individual probabilities. Each individual failure probability tends to zero; hence this product is >= exp(-2 E F_j)=exp(-o(N)). This elementary Harris bound holds for every fixed realized hypergraph, including our deletion and all prefixes.

Choose a vanishing density tolerance epsilon_D with epsilon_D^2 N -> infinity and epsilon_D^2 >> exp(-kappa D), e.g. max(exp(-kappa D/4),N^-1/8). Under the independent variable product law, the probability either realized density deviates from its specified fraction by >epsilon_D is at most 4 exp(-C epsilon_D^2 N), by Hoeffding, negligible compared with the lower probability of hitting all edges. Every assignment within tolerance has product probability at most exp(-(N/2)(H(q_A)+H(q_B))+o(N)), by continuity of its explicit Bernoulli log likelihood. Therefore the number of good assignments in that density neighborhood is at least

    exp((N/2)(H(q_A)+H(q_B))-o(N)).                          (2)

The soft weight equals one on these hard-good assignments, so (2) also lower bounds the soft partition sum restricted to the same neighborhood. No annealed-to-quenched inference is used for this lower bound; the random graph was only used to ensure simultaneous density exclusions and linearity.

For every j<=j_f apply (2) with q_A=B^2, q_B=1/2, Q=Q_f. Then q_A q_B^2=B^2/4=2^(-3c)/2, q_A<Q_f. This neighborhood is B-high, and we have the uniform bound

    Z_j >= exp((N/2) log 2-o(N)).                            (3)

## 5. Exact discrete phase balancing and separation of total densities

Under (1), if both fractions are <1/4, their total entropy is <=log 2-0.1 by section 2. Thus by (3) and the counting bound, the probability neither phase is high tends to zero, uniformly in j. Both high is impossible under (1), and violations of (1) have negligible weight. In the B-high phase q_B>=1/4 we have q_A<=16 B^2, so the total entropy is at most log 2+s/10000.

At j=j_s apply (2) with q_A=1/2-d/5, q_B=B/2, Q=Q_s. The inequalities hold since q_A<Q_s and q_A q_B^2<=B^2/8<2^(-3c). These density neighborhoods belong to P_A. Taylor's theorem gives H(1/2-d/5)>=log 2-3(d/5)^2=log 2-0.12s (the entropy second derivative in this small interval has magnitude <6). Hence the A-high partition contribution is at least exp((N/2)(log 2+0.88s)-o(N)). The complement P_A^c, under (1), has either B-high entropy <=log 2+s/10000 or both-low entropy <=log 2-0.1. Thus Pr_j_s(P_A)->1 for either hard or soft law.

At j=j_f, the stronger cap q_A<=1/2-3d holds except negligible weight. On P_A, q_B<=2B and H(q_B)<=H(2B)<5s. Binary entropy satisfies H(q)<=log 2-2(q-1/2)^2 for all q (integrate H''=-1/[q(1-q)]<=-4). The A-high total entropy is therefore <=log 2-18s+5s=log 2-13s. Comparing with (3), Pr_j_f(P_A)->0.

A single surviving all-A edge added at a prefix changes the hard law by conditioning on the event that the new edge is hit, and changes the soft law by multiplying its weight by 1/2 only when that edge is unhit. Under either old law, the probability the new edge is unhit is <=2^-D: both measures are obtained from the fair product on selected bits by a nonnegative increasing weight (the hard feasibility indicator or the soft weight 2^-F), while the all-zero-on-edge event is decreasing. Product Harris gives the comparison. Conditioning on an event of complement probability <=2^-D, or tilting by a factor in [1/2,1] which differs from one only there, changes any event probability by at most 2^-D/(1-2^-D). In particular consecutive phase probabilities differ by o(1). Thus, separately for hard and soft, at a first prefix j between j_s and j_f at which Pr(P_A)<=1/2, the phase probabilities are 1/2+o(1) each. Fix this prefix for the corresponding law (different choices are permitted).

At every j>=j_s the weaker q_A cap holds except negligible weight. Thus in A-high, using 2B<d/100,

    q_A+q_B <= (1/2-d/20)+2B <= 1/2-0.04d.                 (4)

In B-high, assignments with |q_B-1/2|>=d/100 have total entropy <=log 2 - 2s/10000 + H(16B^2) < log 2 - s/10000. Their normalized weight is o(1) by (3). Therefore in B-high with error o(1),

    q_A+q_B >= q_B >= 1/2-0.01d.                            (5)

The two phases have separated **total** unselected counts by a positive fixed multiple of dN, unlike an exactly symmetric two-species interaction.

## 6. Soft energy control and actual graph size laws

For the soft law we must control the forced clause count F_j. Under (1), either A-high, B-high or both-low. In A-high the total entropy is <=log 2+H(2B)<log 2+5s; the other two domains have smaller bounds. Consequently the sum of weights over F_j>dN/100 and (1) is at most

    exp((N/2)(log 2+5s) - (dN/100)log 2 + o(N)).

By (3) and (5/2)s<(d/200)log 2, the normalized probability tends to zero exponentially in N. Assignments violating (1) were already negligible. Hence with error o(1), F_j<=dN/100 in the soft law; in the hard law F_j=0 always.

For the soft graph law, condition on the variable selection and take every unhit clause forced selected and each hit clause independently fair. This is the uniform relaxed dominating-set law (clause domination only). Its clause size has conditional mean E_j/2+F_j/2 and variance <=E_j/4=o(N^2), uniformly, since E_j=O(NR), N=Theta(R^10). Chebyshev gives clause-size deviation <=dN/1000 with probability 1-o(1). Variable domination fails only if some unselected variable has no selected neighboring clause. Given the variable assignment, every incident clause is forced or independently fair, so this probability for any variable is <=2^-deg(v). Property (b) and union bound give total failure <=N 2^(-C_1 D R)=o(1). Conditioning on actual domination thus changes the uniform relaxed law by total variation o(1); this is a direct conditional-uniform comparison, not a claim that the relaxed polynomial exactly equals the ordinary one.

For total domination in the bipartite incidence graph the choices on the two sides are independent: variable selections must hit every clause neighborhood, giving the hard law, and clause selections must hit every variable neighborhood. The latter is the fair clause product conditioned on hitting all variable neighborhoods; the same union bound gives failure probability <=N 2^(-C_1 D R)=o(1). Thus its size differs in total variation by o(1) from Bin(E_j,1/2), and it concentrates within dN/1000 of E_j/2. All laws here are uniform over their relevant feasible sets.

In both the ordinary and total domination case, the variable-selected count is N-(N/2)(q_A+q_B). On the A-high phase, (4) makes it >=(3/4)N+0.02dN. On B-high, (5) makes it <=(3/4)N+0.005dN. Combining the clause-size estimates and F_j<=dN/100, in both actual graph laws we obtain two disjoint high-mass rank domains:

    B-high sizes <= E_j/2+(3/4)N+0.011dN,
    A-high sizes >= E_j/2+(3/4)N+0.019dN,

each of probability 1/2+o(1), with total error o(1). Also with error o(1) all sizes lie between E_j/2-N and E_j/2+2N, because variable size is in [0,N] and clause deviation and forced count are <=dN/1000+dN/200. Thus the high-mass domains can be taken as intervals of length at most 3N+O(1). The middle interval

    [E_j/2+(3/4)N+0.013dN, E_j/2+(3/4)N+0.017dN]

has length 0.004dN+O(1) and probability o(1). It lies strictly between the high-mass intervals. For all sufficiently large D, by averaging normalized coefficients over each interval, some coefficient in each high interval is at least 0.49/(3N+O(1)), whereas some coefficient in the middle interval is o(1/N). This proves a strict valley and nonunimodality in both actual graph polynomials, at their respective balanced prefixes.

## 7. Degree conclusion, relation to earlier work, and review targets

The incidence graph of each balanced family is simple bipartite and has no 4-cycle, all clauses of degree D and all variable degrees Theta(D R), R=2^(20D). Hence min degree D and log_2 M_D=20D+O(log D), proving the leading lower coefficient 1/20. In particular the order-independent high-girth upper scale log_2 M cannot be improved to o(log M).

Unlike previous wide-block constructions, the two density phases here arise from the global entropy constrained by random mixed clauses, not large pair intersections. One-species clauses with a nested index prefix tune their phase masses while making their total selected densities genuinely different. The random edges are made linear by removing all collision pairs; the sparsity of collision unions means each variable loses at most two incident edges. No random-hypergraph pressure theorem, exact counting algorithm, or numerical premise is invoked. Main independent-review obligations: simultaneous density exclusion at fixed thresholds, disjoint collision-pair deletion preserving minimum degree, the deterministic Harris/entropy lower bound, hard/soft prefix balancing, and the phase-size inequalities. The constant 20 is chosen for elementary generous entropy margins, not optimized. External novelty requires independent review. No original problem count is changed.
