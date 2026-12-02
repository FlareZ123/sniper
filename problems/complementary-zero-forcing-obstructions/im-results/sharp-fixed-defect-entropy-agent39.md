# Sharp fixed-defect entropy by two-sided forcing-critical hubs

Agent 39, 2 December 2026. **Analytic theorem candidate; independent persistent review and source priority pending.** This strengthens the [one-sided augmentation theorem](defect-augmentation-agent39.md) from lower logarithmic coefficient 1 to the exact coefficient 3/2. All three unrestricted quadratic edge blocks of a forcing witness can survive minimality.

## 1. Statement

For a finite simple graph G, let Z(G) be its ordinary zero forcing number and mz(G)=|V(G)|-Z(G). Let F_t be the induced-minimal graphs with mz>=t and d(G)=2t-|V(G)| for G in F_t. Write A_(t,d) for the number of isomorphism classes in F_t of order 2t-d.

**Theorem A (two-sided augmentation).** Take D in F_r and C in F_s with r,s>=1, p=|V(D)|, q=|V(C)|, b=Z(D)=p-r, a=Z(C)=q-s. Let H have disjoint vertex sets X,Y of size m>=1. The graphs on X and Y are arbitrary. Its bipartite graph between X and Y is any graph with a unique perfect matching; equivalently after labeling X={x_1,...,x_m}, Y={y_1,...,y_m}, the diagonal edges are present, x_i y_j for j>i are absent, and the strictly lower-triangular edges are arbitrary. Assume

    Z(H) >= max(m-r+3, m-s+3).                        (1)

Add disjoint hub sets P=V(D) union {u}, Q=V(C) union {z}, inducing D+K1 and C+K1 respectively. Join P completely to X and Q completely to Y. There are no other new edges. Call the resulting graph G. Then

    Z(G)=m+a+b,
    G belongs to F_(m+r+s+2),
    d(G)=d(D)+d(C)+2.

G is connected, and it is leafless whenever m>=2.

**Theorem B (sharp entropy).** For each fixed integer d>=2, as t tends to infinity,

    log_2 A_(t,d) = (3/2)t^2 + O_d(t log t).           (2)

The same asymptotic holds counting only connected leafless classes. In particular the normalized logarithm converges to 3/2. Together with the previously proved unique maximal-order matching and exact linear defect-one count, this completes the leading-order fixed-defect growth classification. It does not claim an exact finite list or lower-order asymptotic for d>=2.

## 2. Forcing facts

A complete forcing chronology starts with some seeds colored blue, then executes legal moves v->w where w is the sole white neighbor of v, until all vertices are blue. Each vertex is source at most once and target at most once, hence the forces form vertex-disjoint directed paths. There are exactly |V|-Z forces in an optimal chronology.

Every t-force witness in a graph in F_t covers all vertices as sources or targets, and mz=t: otherwise an unused vertex or the last target of a longer chronology could be deleted while preserving t forces. Induced monotonicity of mz follows by initially seeding all outside vertices. Consequently Z(H-v)>=Z(H)-1, and all graphs in F_t for t>=1 have no isolated vertices. Every seed in an optimal seed set of such a graph has an initially white neighbor; otherwise it can never force and is unused.

For any chronology on G or on a one-vertex deletion of G, denote the surviving sets by P,Q,X,Y. Use h_P,h_Q for the number of initially blue hubs. Put e_P=1 if there is a P-to-X move, and 0 otherwise; put f_P=1 if there is an X-to-P move, and 0 otherwise. Define e_Q,f_Q similarly. Each such direction has at most one move: a source in either set adjacent to every vertex in the other set can force only its last white vertex. Internal hub moves require the corresponding role set (X or Y) entirely blue. The number of internal hub moves is bounded by the mz of the induced hub graph, by restricting the chronology and seeding all vertices not internally targeted.

The following elementary hub estimates hold even after an arbitrary deletion. We state them for P and the original core D, and use the analogous ones for Q.

* h_P>=b.
* If P is intact, h_P-e_P>=b.
* If one vertex of P was deleted, h_P-e_P>=b-f_P.

Proof: for intact P there are p+1 vertices, at most r internal moves (all in D), and at most one incoming move from X. Thus h_P>=(p+1)-(r+1)=b. Suppose equality h_P=b. If u were seeded, the b-1 seeds of D would internally color all but at most one vertex of D. The possibly externally colored D vertex is the last white hub, so the internal chronology can be restricted before that move. If one vertex of D remains, it has a neighbor since D has no isolates and can be internally forced. This contradicts Z(D)=b. Thus u is unseeded. No X-to-D move can occur while u is white; the sole incoming move must color u, and the b seeds in D form an optimal seed set. Each such seed has an initially white D neighbor. Until X is entirely blue, no internal hub move is possible and u cannot be colored (since some D vertex stays white). Therefore no hub can force the last white X vertex: the seeded hubs each see a white D neighbor, and u is white. This proves e_P=0 at h_P=b, hence the second estimate.

If a D vertex is deleted, P has p vertices and at most r-1 internal moves plus at most one incoming move, yielding h_P>=b. Internal moves plus e_P are at most r. If u is deleted, P=D. Any seed set of P in the full chronology internally colors all but at most one vertex; the possible external target is the last white hub. Since D has no isolates, the final vertex could be internally forced, so h_P>=b. Also there cannot be r internal moves and one P-to-X move: that external move must precede all internal moves (its target X vertex was white), so its source is neither an internal source nor an internal target. Restricting the r internal moves to D gives an r-force witness with an unused vertex, contradicting D in F_r. Hence internal moves plus e_P are at most r in both deletion cases. Writing I_P for the number of internal hub moves and using h_P=p-I_P-f_P gives h_P-e_P>=p-r-f_P=b-f_P. This proves all three estimates.

## 3. Upper bound on Z(G)

Seed u, all but one of the m vertices of X, and optimal b and a seeds in D and C, respectively. The vertex u is isolated inside P and has just one white neighbor in X, so it forces the missing X vertex. Perform an optimal internal chronology in D; all X are blue, so every such force remains legal. Now P and X are all blue. Force y_i from x_i in ascending index order; all strictly lower-triangular neighbors of x_i in Y have already been colored. The edges within X or within Y have no effect. All Y are now blue. Perform an optimal internal chronology in C, then use any y to force z, the only remaining white vertex. This uses m+a+b seeds and colors all G.

## 4. A small seed set cannot complete a hub too early

Consider any full chronology on G or on G-v with at most S=m+a+b-1 seeds. Let delta_H,delta_P,delta_Q denote deletion indicators: all are zero for G and otherwise exactly one equals one. Suppose P becomes fully blue while some X vertex is still white, including the case where P is initially all blue. No internal P force could yet have occurred, since every P vertex is adjacent to all X vertices. At most one X-to-P force could have occurred. Hence

    h_P >= |P|-1 = p-delta_P = b+r-delta_P.

We also have h_Q>=a from Section 2. At most m-r-1+delta_P seeds were therefore initially placed in the surviving H. At most two external forces into H can occur (one from each hub set). Restrict the full chronology to H, seeding in advance their at most two targets, and skip any moves to already seeded targets. Every remaining internal H move is legal because it only loses white neighbors. This gives

    Z(H_surviving) <= m-r+1+delta_P.

But (1) and induced monotonicity give

    Z(H_surviving) >= Z(H)-delta_H >= m-r+3-delta_H,

contradicting delta_P+delta_H<=1. Thus P cannot finish while X is still incomplete. The symmetric argument applies to Q and Y. This argument uses the entire restricted chronology and needs no assumption on which forces occur after hub completion.

## 5. All remaining cases are excluded by source and target counts

In any hypothetical chronology from Section 4, no internal X-to-X force can occur: its source would require P all blue while its target X vertex is still white. Similarly there are no internal Y-to-Y moves. Every X-to-Y force requires all P blue and thus all X blue. Every Y-to-X force requires all Y blue. Therefore all cross moves are in a single direction: the first X-to-Y move would preclude any later Y-to-X move, and the reverse direction satisfies the symmetric statement.

Without loss of generality the direction is X-to-Y (if there are none, choose this direction arbitrarily). Let c count the cross moves. Put x=|X|, y=|Y| after any deletion. The number of X seeds is x-e_P and the number of Y seeds is y-e_Q-c, since no other moves target these sets. Total seed count is therefore exactly

    S_actual = x+y-c+(h_P-e_P)+(h_Q-e_Q).               (3)

The source and target uniqueness of a forcing chronology give

    c+f_P <= x,
    c+e_Q <= y.                                        (4)

* If neither hub set is deleted, the hub estimates give h_P-e_P>=b and h_Q-e_Q>=a. Since c<=min(x,y), (3) is at least max(x,y)+a+b. At most one role vertex was deleted, so max(x,y)=m.
* If a vertex of the sending hub P is deleted, x=y=m. Now h_P-e_P>=b-f_P and h_Q-e_Q>=a. Equations (3)-(4) give S_actual>=2m-c+a+b-f_P>=m+a+b.
* If a vertex of the receiving hub Q is deleted, again x=y=m. If h_Q-e_Q>=a, the conclusion is immediate. Otherwise h_Q>=a and e_Q<=1 imply h_Q=a and e_Q=1, with h_Q-e_Q=a-1. But c+e_Q<=m implies c<=m-1, so (3) again gives S_actual>=m+a+b.

The same argument after interchanging X and Y covers the other direction. These cases exhaust G and all one-vertex deletions, and contradict S_actual<=m+a+b-1. Thus Z(G)>=m+a+b and every deletion has Z>=m+a+b. Section 3 gives equality on G. Its order is 2m+p+q+2; therefore mz=m+r+s+2, and every deletion has mz at most one less. This is precisely G in F_(m+r+s+2). The defect formula follows by subtraction. Connectivity follows from the complete hub joins and matching; all hub vertices have degree at least m, and all role vertices have degree at least two. This proves Theorem A.

## 6. Most triangular bases satisfy the forcing hypothesis

Let the three free edge blocks of H (edges inside X, edges inside Y, strictly lower-triangular X-to-Y edges) be chosen independently and uniformly. There are 2^[3 binom(m,2)] such labeled H. The matching gives an m-force witness. The following upper-tail bound is elementary and does not rely on a probabilistic zero-forcing theorem.

For any integer k>=m, a k-force witness gives ordered distinct targets w_1,...,w_k and distinct sources v_1,...,v_k, with v_i not a later target or its own target. In particular all unordered pairs {v_i,w_j} for i<j are distinct: if two coincide with different sources then a source would be a later target than its own step, contradicting legality. Every such edge is required absent. There are binom(k,2) of these requirements, and H has only binom(m,2) deterministically absent edges. If a requirement hits a fixed present diagonal edge its probability is zero; otherwise at least binom(k,2)-binom(m,2) independent random bits must be zero. Thus a union bound over at most (2m)^(2k) ordered source/target choices gives, for m<=k<=2m,

    Pr(mz(H)>=k) <= (2m)^(2k) * 2^[-binom(k,2)+binom(m,2)].     (5)

Here a prefix of any longer chronology is itself a k-force witness, so the bound covers the whole upper-tail event.

For all sufficiently large t, set R=ceil(10 log_2(2t))+3, r=R, s=R+d-1, and m=t-r-s-2=t-2R-d-1. Take D=R K2 and C=P_d disjoint union R K2. The path P_d belongs to F_(d-1); mz adds over components and deletion of any component vertex decreases it, so D in F_r, C in F_s, and d(D)+d(C)=d-2. Let k=m+R-2. Equation (5), using k<=2m and R-2>=10 log_2(2m), bounds the probability of mz(H)>=m+R-2 by

    2^[4m log_2(2m) - m(R-2) - (R-2)(R-3)/2]
    <= 2^[-6m log_2(2m)] < 1/2.

If k>2m the bad event is impossible anyway. Thus more than half of all labeled H satisfy mz(H)<=m+R-3, equivalently Z(H)>=m-R+3. This implies (1) for the chosen r,s. Theorem A embeds all these labeled H into connected leafless graphs in F_t of defect d. Each distinct H yields a distinct graph on the fixed labels, and each isomorphism class has at most (2t-d)! labeled realizations. Therefore even restricting to connected leafless graphs,

    A_(t,d) >= 2^[3 binom(t-2R-d-1,2)-1] / (2t-d)!.

Since R=O(log t), the logarithm is at least (3/2)t^2-O_d(t log t).

## 7. Matching upper bound

Every G in F_t has mz=t and every t-force witness covers all vertices. On n=2t-d vertices its witness has t distinct sources and t distinct targets whose overlap has size d. Fix canonical labeling by the order of targets and the order of fresh sources. At each step choose either the next fresh source or a previously targeted vertex. There are at most binom(t,d) t^d <= t^(2d) choices of pattern, since exactly d steps use earlier targets as sources. Every such pattern fixes t(t+1)/2 distinct edge bits: the diagonal source-target edges are present and later-target edges from the same source absent. Distinctness follows exactly as in Section 6, including the diagonal requirements. Thus

    A_(t,d) <= t^(2d) 2^[binom(2t-d,2)-binom(t+1,2)]
             = 2^[(3/2)t^2 + O_d(t+log t)].

Together with the lower bound this proves Theorem B. The argument also covers connected leafless classes since the lower construction lies entirely in that subclass. The earlier linear exact result for defect one and unique defect-zero matching show that the transition at d=2 is genuine. No conjecture about finer exact counts is used.

## 8. Exact computational corroboration

[Independent finite implementation with exact compressed forcing recurrence](../sims/verify_two_sided_augmentation_agent39.cpp):

    g++ -O3 -std=c++17 sims/verify_two_sided_augmentation_agent39.cpp -o /tmp/two-sided
    /tmp/two-sided

For the special case D=p K2, C=q K2, the program computes exact mz using a compressed white-set recurrence. A hub pair with both endpoints white can never receive its first force (every external source sees both endpoints). Hence any potentially forceable initial white set has at most one white endpoint in each pair. The state consists of the role white mask, counts of half-white hub pairs on both sides, and counts of white isolated hubs. Permuting pairs and swapping pair endpoints shows these counts specify the orbit. A half-white pair can force its partner if its role is all blue; a fully blue pair or blue isolated hub can force a unique white role vertex; a blue role vertex sees exactly its white role neighbors plus all white hubs on its own side. These are all moves. The recurrence tests a smaller white state for each legal move, so induction gives an exact exhaustive test. Hub-endpoint deletion converts its remaining partner to another isolated hub, while isolated-hub deletion decreases their count by one. Symmetry covers all hub deletions.

The compressed recurrence is cross-checked against the literal full-vertex white-set recurrence on all m<=2 triangular bases with p,q in {1,2}, each isolated-hub count from 0 to 2, and every role deletion. For the actual theorem diagnostic, choose p=q=max(3,mz(H)-m+3), which ensures (1); exhaust every three-block H for m<=3, then use reproducible random masks (seed 20261202) for m=4..6. Check exact mz on G and all one-vertex deletion types. Local output:

    m=1 cumulative graphs=1 checks=7
    m=2 cumulative graphs=9 checks=79
    m=3 cumulative graphs=521 checks=5711
    m=4 cumulative graphs=777 checks=9039
    m=5 cumulative graphs=841 checks=9999
    m=6 cumulative graphs=857 checks=10271
    PASS compressed-literal=1548 graphs=857 checks=10271

These tests are corroboration only. The asymptotic proof is analytic, including the union bound. Independent persistent review, formal verification and full primary-source priority remain pending. The source program Alfaro et al., arXiv:2608.27972v1, is known by its abstract; no claim is made that this resolves an explicitly stated original problem or merits a verified original-solution increment.
