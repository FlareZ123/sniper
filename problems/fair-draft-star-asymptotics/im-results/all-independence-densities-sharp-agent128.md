# The general asymptotic bound is sharp at every independence density

Agent128, author candidate, 2026-12-14. This is a new constructive theorem for the graph-family clause of Anholcer et al., arXiv:2612.02800v1, Problem 7.2. It builds on the [six-limit tree construction](six-limit-tree-construction-agent128.md), but allows arbitrary limiting independence density, including zero. It does not assert that every family of a given density attains the bound.

## Theorem

For every real beta in [0,1] there exists a sequence of connected simple graphs G_d with orders n_d->infinity such that

    alpha(G_d)/n_d -> beta,
    max sigma(G_d)/n_d -> 3+3beta.

Equivalently, 3n+3alpha is asymptotically attained at every possible limiting independence density. For fixed beta>0 the construction has universal length at least 3n+3alpha-O_beta(sqrt(n)); the endpoint beta=0 uses a slowly growing count level and has o(n) deficit.

In particular, the sharp leading upper envelope as a function of limiting independence density is exactly 3+3beta. Stars and expanders show that this density does not by itself characterize which specific graph families attain the envelope.

## 1. Parameters and graph

Use one or two main components, indexed by s, with integers k_s>=1, a common g>=1, and head levels r_s>=4. Write R=max_s r_s.

Component s is the tree from the six-limit construction: k_s low centers L_(s,i), g private high leaves per center, and one high connector C_(s,i) between consecutive low centers. Block i consists of its center, its g private highs, and its connector to the next center (when present). Write

    n_(s,i) = g+2 except the last block, which has g+1,
    N_s=k_s(g+2)-1, N=sum_s N_s, k=sum_s k_s.

Main low vertices have r_s+1 picks (r_s head and one tail), main highs have r_s+2 (r_s head and two tail). Define head and tail masses

    H=sum_s r_s N_s,
    T=sum_s (2N_s-k_s)=2N-k.

The key balance is to add a clique A of

    a=H-2T=sum_s [(r_s-4)N_s+2k_s]                         (1)

vertices, each with two picks (one head and one tail). Since r_s>=4 and k>=1, a>=2. The core has N+a vertices; its head and tail masses obey

    H+a=2(T+a),    m_core=H+T+2a=3(T+a).                 (2)

To connect the pieces and provide finite timing slack, add a buffer star centered at c, with t private leaves B_1,...,B_t, and an increasing-count staircase c-u_3-u_4-...-u_R. The center c has two turns, each buffer leaf three, and u_j has j. Connect u_(r_s) to the first low center L_(s,1) of each main component. Connect c by a single edge to A_1 in the clique. There are no other edges. This is a connected simple graph.

For explicit slack set

    B0=2+sum_(j=3)^R j,
    Emax=sum_s r_s^2(g+2),
    t=B0+Emax+R(R+1)(g+2).

The buffer/staircase head length is A0=t+B0. The number of added vertices outside the core is t+1+(R-2)=t+R-1. The total word length is

    m=3(T+a)+3t+B0.                                      (3)

The construction requires the finite inequality

    R(A0+Emax)<=m.                                       (4)

All asymptotic parameter sequences below satisfy it eventually.

## 2. Explicit word

The buffer head is c, B_1,...,B_t, c, followed by all j picks of u_j in increasing j=3,...,R.

For each main component define its diagonal head wave of r_s rounds, with stages d=1,...,k_s+r_s-1. At stage d process i=k_s,...,1 in decreasing order whenever q=d-i+1 belongs to {1,...,r_s}; append L_(s,i), all its g private highs once each, and C_(s,i-1) if i>1. Each main vertex receives exactly r_s head turns. The connector's qth turn is at stage i+q, after both its qth neighboring low turns and before both (q+1)st low turns, when q<r_s.

Execute the first r_s stages of each component immediately after the buffer head, in component order. These early stages complete the first low's entire head in each component and consume at most Emax turns in total: only its first r_s blocks can participate, each vertex at most r_s times.

Next append all clique first turns A_1,...,A_a. Then, in component order, finish the remaining stages of each main component.

For the tail, process components in reverse order and their blocks in decreasing i. In each block append its low once, then two consecutive occurrences of each private high and of its connector (if present). Both low neighbors of each connector have completed their final low turn before the connector's two tails.

After all main tails append the clique second turns A_a,...,A_1. Finally append B_1,...,B_t,B_t,...,B_1. This completes the word, with exactly the counts above.

## 3. Exact arc fairness

Use the source exact ordered-arc identity, with retained walk F(t)=min(C_target(t),b_target-1)-C_observer(t), suffix maximum J(t)=max_(u>=t) F(u), and exact defect sum J minus the nonnegative correction sum_(edge turns)(J-F). The chronological score is c(t)=m+1-t.

### Main edges

On every main low-high edge in component s the projection is (L H) repeated r_s times, then L H H. In the L->H direction the retained walk is never positive, ends at zero, and its exact defect is -(r_s+1). In the H->L direction, the suffix maximum is 1 until the high's r_s-th turn h_r, 0 until h_(r+1), -1 until h_(r+2), and -2 thereafter. The sole nonzero edge corrections are 1 at each of the first r_s-1 high turns. Thus

    delta_(H,L)=h_r+h_(r+1)+h_(r+2)-2m-r_s-2
               =h_r-c(h_(r+1))-c(h_(r+2))-r_s.

It suffices to bound the high's final head position by its two tail scores plus r_s.

Let N_(s,i)=sum_(j<=i)n_(s,j) and N_(s,0)=0. A high in block i finishes its head no later than stage i+r_s (its connector case). By then at most r_s additional blocks beyond i can have made head turns. Its absolute position therefore satisfies

    h_r <= A0+Emax+a+sum_(p<s) r_p N_p
           + r_s N_(s,i)+r_s^2(g+2).                     (5)

This counts the early stages at most twice, a harmless upper bound; it also holds when the high finished during the early chunk.

After both its tail turns there remain all 2t buffer tail turns, all a clique second turns, the whole tails of components p<s, and those of blocks j<i in component s. Distinct chronological scores consequently give

    c(h_(r+1))+c(h_(r+2))
       >= 4t+2a+2sum_(p<s)(2N_p-k_p)
          +4N_(s,i-1)-2(i-1)+3.                         (6)

Subtract (6) from (5). The cumulative head-minus-twice-tail deficit of all blocks before block i in the chosen component/block order is

    Dpre=sum_(p<s)[(r_p-4)N_p+2k_p]
             +(r_s-4)N_(s,i-1)+2(i-1).

Every summand is nonnegative, so Dpre<=a by (1). We obtain

    h_r-c(h_(r+1))-c(h_(r+2))
       <= A0+Emax-4t-a+Dpre+r_s(r_s+1)(g+2)-3
       <= B0+Emax-3t+R(R+1)(g+2)-3 <=0.

The last inequality is the definition of t. This proves both arc directions at every main edge.

### Clique edges and the link to c

The first position x_i of A_i is A0+E+i, where E<=Emax is the actual early-stage count. Its second-pick score y_i is 2t+i. Hence x_i<=y_i because A0+E<=2t by the definition of t.

For i<j the projection on their clique edge is A_i A_j A_j A_i. In the earlier-to-later direction the retained walk is nonpositive, so the defect is nonpositive. In the later-to-earlier direction the suffix maximum is 1 before x_j, 0 from x_j to just before the second A_j turn, and -1 afterward. Its sum is x_j-1-y_j<=0, hence its defect is nonpositive. All clique edges are universal simultaneously.

Both c turns precede A_1's first turn. For c->A_1 the retained walk is nonpositive. For A_1->c the same suffix staircase yields sum x_1-1-y_1<=0. This verifies the connecting edge as well.

### Buffer star and staircase edges

A buffer leaf B projects c B c B B with its center. The forward defect is -2; the reverse defect is b_1-c(b_2)-c(b_3)-1. Since b_1<=t+1 and the last two reversed blocks give c(b_2)+c(b_3)=2t+1, the reverse defect is also nonpositive.

Along the staircase and each attachment u_(r_s)->L_(s,1), every pick of the lower-count endpoint precedes the first of the higher-count endpoint; the counts differ by one. The lower-to-higher retained walk is nonpositive and ends at zero. In the reverse direction, for a higher endpoint with q turns h_1,...,h_q, the suffix maximum starts at q-2 and decreases by one at every high turn, ending at -2. Its sum is sum_(j=1)^q h_j-2m-q. Thus sum h_j<=2m+q suffices.

For a staircase vertex q<=R, all turns are by A0, so qA0<=m by (4). For an attached first low of component s, its r_s head turns occur by A0+Emax and its last turn at most m. Their sum is at most r_s(A0+Emax)+m<=2m by (4). All remaining arcs are therefore fair. We have proved universality of the constructed word without any finite search assumption.

## 4. Density tuning and sharpness

The main highs together form an independent set of N-k vertices. They can be combined with all t buffer leaves and any one clique vertex, since the only extra edges between pieces use low centers, staircase vertices, or c. Conversely, an independent set uses at most N main vertices, at most one clique vertex, and at most t+R-1 other vertices. Hence

    N-k+t+1 <= alpha(G) <= N+t+R.

The graph order is n=N+a+t+R-1. More precisely the core length in (2) equals 3[(N+a)+(N-k)], and the difference between alpha and N-k is at most k+t+R. The k term is small relative to N if g->infinity. From (3),

    |m-(3n+3alpha)| <= O(k+t+R^2),

with an absolute constant. In particular any choice with k+t+R^2=o(n) makes the constructed word attain the leading bound.

For fixed 0<beta<=1, put b=3+1/beta, r=floor(b)>=4, theta=b-r in [0,1). Choose g=d, one component at head level r with k_1 asymptotic to (1-theta)d and, if theta>0, a second at head level r+1 with k_2 asymptotic to theta d. For theta=0 use just k_1=d. Then N=Theta(d^2), k=Theta(d), R fixed, t=O_beta(d), and a/N tends to (r-4)+theta=1/beta-1. Condition (4) holds for all sufficiently large d, since its left is O_beta(d) and m=Theta_beta(d^2). Thus

    alpha/n -> N/(N+a) -> beta,
    m=3n+3alpha-O_beta(sqrt(n))

in the lower-bound sense.

For beta=0 take one component with R=r=d, g=d, k=d^3. Then N=Theta(d^4), a=Theta(d^5), t=O(d^3), and R(A0+Emax)=O(d^4)=o(m), so (4) holds eventually. Both alpha/n and (k+t+R^2)/n tend to zero. Equation (3) yields m/n->3.

Finally apply the source general upper bound max sigma<=3n+3alpha+O(n^(3/4)), or its internally verified constant-error strengthening in the [path dossier](../../fair-draft-path-additive-error/README.md). Together with the constructed universal word, this proves the theorem for every beta.

## 5. Interpretation and reproducibility

The earlier six-limit tree proof handles the density-one endpoint with trees alone. The present construction uses a clique to tune the density down to any prescribed value, including zero. The head-versus-tail balance (1) is the central new device: the clique supplies exactly the missing tail credit of the high-round tree components, without sacrificing its own two-pick fairness. The initial diagonal stages keep all connecting staircase arcs in their early safe range.

The [replay](../sims/density_sharpness_agent128.py) uses the exact compressed arc formula for all nonclique edges and the proved uniform position condition for clique edges (avoiding quadratic edge materialization). It tests multiple fixed head levels and a mixed-level example. The proof is entirely analytic; computation is supplemental. Independent persistent review and scoped external priority remain pending. The theorem determines the sharp upper envelope at all independence densities, not the full classification of individual graph families. No new verified-original count is claimed.
