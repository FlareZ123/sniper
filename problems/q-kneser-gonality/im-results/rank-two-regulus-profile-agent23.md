# Exact rank-two high-profile gap, regulus rigidity, and twofold bounds

Agent 23, 2026-12-02, issue #153. This strengthens the necessary high-restriction equations of [Agent 42](isolate-restriction-profile-agent42.md) and the [previous all-field fractional bounds](fractional-high-profile-gap-agent23.md). No full sharp matching, general odd equality, or new original-problem verified count is claimed.

## 1. Statements

Put E=F_q^h, R=q^h, N=R-2. Consider distinct linear maps T:E->E such that T and T-I are invertible, with positive real weights w_T satisfying

    sum_{T:Tz=x} w_T=1  (z!=0, x not in {0,z}).

Make two types adjacent when their difference is singular. For a nontrivial connected component let p be its number of types, l its total weight, and e=p-l its excess support. Then l is integral, p>=2l, and e>=l. In an actual one-high matching at k=2h+1 the weights are m_T/q^(h+1) with integer m_T.

**A (exact k=5 high-profile frontier).** For h=2 every nontrivial component has l>=q+1, hence e>=q+1. At q=2 all profiles are saturated. For every q>=3 the first nonsaturated support size is exactly N+q+1=q^2+q-1, even with the integer matching denominator. Every profile at this first nonsaturated support consists of one regulus switch: two opposite rulings of a hyperbolic quadric in PG(3,q), each with q+1 lines, receive constant complementary weights alpha and 1-alpha (0<alpha<1); all other types are saturated. Equivalently it is a convex combination of two spread sets differing on that regulus, with the three distinguished spaces fixed. For actual integer weights alpha is a multiple of 1/q^3. This classifies the threshold of the necessary equations, NOT the existence of full matching configurations.

**B (balanced agreement theorem).** Suppose h=2a and Q=q^a. Every nontrivial component whose pairwise intersection dimensions are at most a has l>=Q+1 and e>=Q+1. More locally, if two members A,B have intersection dimension a and each has intersection dimension at most a with all other members, then

    l >= Q+1 + (Q+1-M)(1-w_A-w_B),
    M=2 max(1,(Q-1)/(2(q-1))) < Q+1.                         (1)

At equality e=Q+1 under the global intersection cap, the component is the field reduction of two opposite reguli in PG(3,Q), with complementary constant weights. The excess Q+1 is attainable by a component of this form for every Q>=3, even with the matching denominator. This does not exclude smaller-excess components with intersections exceeding a.

**C (twofold components, all fields).** If p=2l, then for h even, l>=q^(h/2)+1. Equality forces the field-reduced regulus structure in B. For h odd, write h=2a+1, L=q^a and Q=q^(a+1). Every bipartite component has l>=Q+1. Every nonbipartite component has weights 1/2, and

    l >= Q-floor((Q-1)(q-2)/(L+q-2)).                        (2)

If it has any intersection dimension at least a+1, or every intersection dimension is at most a-1, then the stronger l>=Q+1 holds. In particular for binary odd h the general twofold bound is l>=Q. For odd q, actual integer matching multiplicities exclude all nonbipartite twofold components, so l>=Q+1. These bounds improve the earlier parity-dependent twofold estimates, especially for large h. The small binary h=3 full-profile classification in Agent 42 remains stronger than this component bound.

## 2. Component and dual identities

Represent a type by its h-dimensional graph in E direct sum E. Add the vertical, graph(0) and graph(I) at weight one. The resulting weighted family covers every nonzero vector with weight exactly one, and its total weight is R+1. Every ambient hyperplane H likewise contains members of total weight exactly one: count the weighted incidences with its q^(2h-1)-1 nonzero vectors, with contained members contributing R-1 and other members R/q-1, and solve. Thus the dual family also covers every nonzero vector exactly once. Two h-spaces in a common hyperplane have nonzero intersection, so both primal point and dual point counts are component-local whenever a member of that component is present.

A type of weight one is isolated, and an isolated type has weight one. At any nonzero input z, each occupied bin of a nontrivial component has weight one, cannot meet another component, and contains at least two types. Hence its number of occupied bins is l, independent of z, and p>=2l. For a member A in that component, writing j_AC=dim(A intersect C), we have

    sum_{C!=A} w_C (q^j_AC-1) = (1-w_A)(q^h-1).             (3)

These are exact real identities.

## 3. Proof of the balanced-agreement theorem

Let h=2a, Q=q^a. Suppose A,B have intersection dimension a and that both have all other intersections at most a. For each C define f_A(C)=(q^j_AC-1)/(Q-1) when C!=A and f_A(A)=1; define f_B similarly. All values lie in [0,1]. By (3),

    sum_C w_C f_A(C)=Q+1-Q w_A.

Put s=w_A+w_B<=1 (the common nonzero vectors have weight one). Let K=A intersect B and K*=(A+B)^perp, both a-spaces. For C!=A,B put x=j_AC, y=j_BC, u=dim(C intersect K), v=dim(C^perp intersect K*). The dimension formula gives

    u+v >= x+y-a.                                           (4)

Indeed dim(C intersect (A+B))>=x+y-u and v=dim(C intersect (A+B))-a.

If both x,y<a, then f_A(C)+f_B(C)<1, since 2(q^(a-1)-1)<Q-1. Thus positive overflow (f_A+f_B-1)_+ occurs only when one intersection dimension equals a and the other m is positive. Its value is (q^m-1)/(Q-1); (4) gives u+v>=m. For m=1, q^m-1 <= (q^u-1)+(q^v-1). For m>=2, the latter sum is at least 2(q-1), while q^m-1<=Q-1. Hence in all cases

    (f_A(C)+f_B(C)-1)_+
       <= c [(q^u-1)+(q^v-1)]/(Q-1),
    c=max(1,(Q-1)/(2(q-1))).

The primal and dual covers restricted to K,K* respectively give

    sum_{C!=A,B} w_C(q^u-1) = (1-s)(Q-1),
    sum_{C!=A,B} w_C(q^v-1) = (1-s)(Q-1).

The overflow for A,B themselves is one each. Therefore

    l >= sum_C w_C min(1,f_A(C)+f_B(C))
      >= 2(Q+1)-Qs - s - 2c(1-s)
       = Q+1+(Q+1-2c)(1-s).

Since M=2c<Q+1, this proves (1).

If the entire component has all intersections at most a but none equal a, then a>=2 (there is an agreement edge). Choose A with w_A<=1/2, possible since p>=2l. Equation (3) and the upper bound q^(a-1)-1 for each proper intersection size minus one give

    l >= w_A+(1-w_A)(q^(2a)-1)/(q^(a-1)-1)
      >= (1+(q^(2a)-1)/(q^(a-1)-1))/2 > Q+1.

The last ratio is strictly greater than q(Q+1)>=2(Q+1). This proves B's lower bound, including h=2 with no extra hypothesis.

## 4. Equality classification

Suppose under the global intersection cap e=Q+1. Then e>=l>=Q+1 implies l=Q+1 and p=2(Q+1). At every nonzero input every bin in the component consists of exactly two types. Their weights sum to one, and for each member its intersections with all other members partition its nonzero vectors.

For any pair A,B with intersection dimension a, (1) forces w_A+w_B=1. The residual point and dual point sums over K,K* vanish. In the proof above, every other C has zero overflow; equality in the min-sum bound forces f_A(C)+f_B(C)=1. Because the sum is strictly below one when both dimensions are less than a, each such C has intersection dimension a with exactly one of A,B and zero with the other.

Consequently the graph of dimension-a intersections is complete bipartite: choose an edge AB and group all remaining vertices by which endpoint they meet in dimension a. For any edge joining one endpoint to a vertex in the other class, the same property makes every vertex in the first class adjacent to that other vertex, and forbids edges within a class. Each vertex needs at least Q+1 neighbors to partition its q^(2a)-1 nonzero vectors, since each intersection has size at most Q-1 off zero; therefore each class has exactly Q+1 vertices. Its cross intersections already partition the whole member, so within-class intersections are zero. Complementary weights propagate across the complete bipartite graph.

Here is a self-contained geometric classification of this grid. Take disjoint members A0,A1 in one class; their sum is the full 4a-space. Every member B_j of the other class is U_j direct sum V_j, with U_j=A0 intersect B_j and V_j=A1 intersect B_j. The U_j and V_j are spreads of a-spaces in A0 and A1. A third member A2 of the first class is a graph of an invertible linear map A0->A1, identifying these two spreads. Use that identification, so B_j=U_j direct sum U_j. Each of the Q finite graph members in the first class (including zero and I, with A1 vertical) is the graph of an endomorphism preserving every U_j.

The algebra K0 of all endomorphisms of A0 preserving every U_j is a division ring. If an endomorphism in K0 kills some nonzero x, then for any y outside the spread member containing x, y and x+y belong to distinct spread members; their equal images must be zero. Thus it kills all vectors outside that member, and hence all vectors. Every nonzero endomorphism is invertible, with inverse preserving every U_j. The algebra is finite and contains F_q scalars, so by Wedderburn's little theorem it is a field. Each U_j is a vector space over it, so |K0|<=q^a=Q. The Q graph maps already give |K0|>=Q. Hence K0=F_Q up to field identification; A0 is two-dimensional over it, the U_j are precisely its one-dimensional subspaces, and the two classes are exactly the opposite rulings of the standard hyperbolic quadric over F_Q. This proves the claimed rigidity and is valid over every characteristic.

For h=2, all components satisfy the cap, so each nonsaturated component contributes at least q+1 excess. At the first possible excess q+1 there is exactly one such component and all other types are saturated. If q=2 then N=2<3, so there is no nontrivial component. The threshold classification follows.

## 5. Realizing the threshold in the necessary equations

Take K=F_(Q^2), viewed as E over F_q for h=2a. In the Desarguesian spread of K^2, the distinguished members are the slopes 0,1,infinity. There are exactly

    Q(Q^2+1)-3Q(Q+1)+3(Q+1)-1 = Q^3-3Q^2+Q+2

F_Q-sublines of PG(1,K) avoiding these three points. To see the counts, every three distinct points lie in a unique F_Q-subline: PGL(2,K) is sharply three-transitive on ordered triples, and PGL(2,F_Q) acts in the same way on the standard subline. Thus double counting triples gives Q(Q^2+1) sublines, Q(Q+1) through one point, Q+1 through two, and one through three. Inclusion-exclusion gives the formula, positive for all Q>=3.

The chosen subline corresponds to a regulus: in standard coordinates its members are K-lines of slopes in F_Q union infinity. The opposite regulus consists of the spaces

    {(a*u,b*u): a,b in F_Q},  u in K*/F_Q*.

The two rulings partition the same nonzero point set, each contains Q+1 pairwise disjoint h-spaces, and cross intersections have dimension a over F_q. Transport by the projectivity defining the chosen subline. Since its union avoids the distinguished spread members, so do all opposite ruling members. They are graphs of allowed maps. Give the original ruling weight alpha, the opposite weight 1-alpha, all other spread members weight one. Removing the three fixed members gives the required profile. Any alpha=t/q^(h+1), 1<=t<q^(h+1), works. Its support is N+Q+1. This is exact attainment for h=2 and the capped component model for general even h.

The [standalone small-field replay](../sims/regulus-profile-agent23.py) constructs finite fields by trial irreducibility, enumerates avoiding sublines by triples, then checks the two rulings' exact intersections and all point weights with integer denominator Q^3 (any denominator >1 works). Executed Q=2,3,4,5,7,8,9: avoiding subline counts 0,5,22,57,205,330,497, respectively. All six nonempty cases passed; 14,014 nonzero point weights checked in total. This is a diagnostic of the constructive proof, not a finite inference of the universal theorem.

## 6. Exact twofold components

If p=2l, the agreement graph records exact two-member bins. Along an edge the weights are complementary. In a bipartite component, each input has l bins with one member of each color, so the two classes each have l members. The intersections with the other class partition each member into proper subspaces. Any partition of the nonzero vectors of an h-space into proper subspaces has at least q^ceil(h/2)+1 parts: if the largest dimension is at most floor(h/2), count using that bound; otherwise a largest j-space forces every other dimension <=h-j, so at least q^j others are needed. This proves the bipartite bound. In the even case equality l=Q+1 cannot have an intersection dimension greater than a because its endpoint partition would then require at least q^j+1>Q+1 parts; Section 4 therefore classifies this equality case.

If the graph is nonbipartite then an odd cycle forces every weight to be 1/2. There can be no common nonzero vector of three members, nor a common hyperplane containing them, by the primal and dual covers. For distinct A,B,C this gives

    j_AB+j_AC+j_BC<=h.                                      (5)

Indeed dim(A+B+C)<=3h-j_AB-j_AC-j_BC (the two intersections of C with A,B are disjoint); the absence of a common hyperplane forces span dimension 2h.

Let r be the largest intersection dimension and choose A,B attaining it. For each C!=A,B put x=j_AC, y=j_BC. Counting the two exact partitions outside A intersect B gives

    2(q^h-q^r)=sum_{C!=A,B} (q^x+q^y-2).                  (6)

If r>=ceil(h/2), then x+y<=h-r by (5), and q^x+q^y-2<=q^(h-r)-1. Thus (6) implies p-2>=2q^r, or l>=q^r+1>=q^ceil(h/2)+1.

For even h=2a, if r<a, the partition count at one member gives p-1>q(Q+1)>=2(Q+1), so l>Q+1. Equality l=Q+1 therefore has r=a, and Section 4 classifies it, in particular forcing bipartiteness. For odd h=2a+1, if r<a the same count gives p-1>q^(a+2)>=2Q, whence l>=Q+1. The sole weaker branch is r=a. Then x,y<=a and x+y<=a+1. By convexity (or repeatedly transferring one unit from the smaller positive index to the larger until one is a), q^x+q^y-2<=q^a+q-2. Equation (6) gives

    l>=1+ceil((q^h-q^a)/(q^a+q-2))
      =Q-floor((Q-1)(q-2)/(L+q-2)),

as asserted. For q=2 this is Q, and for fixed q>2 the right side is at least Q-q(q-2)+1. When q is odd the integer matching denominator q^(h+1) is odd, so weight 1/2 is impossible. This proves C.

## 7. Frontier

**Subsequent strengthening:** [second rank-two support gap, non-regulus trade bounds, and ternary census](rank-two-second-gap-agent23.md) rules out a further interval above this exact first threshold and treats the small-field next trades. The results here remain valid.

The rank-two high-profile optimization is completely resolved and the equality structure is explicit; e.g. for q=4,k=5, the only possible profile supports below 19 are exactly 14 (all saturated), and support 19 is necessarily a single weighted regulus trade. Larger profiles and the actual isolated graph/paired endpoint constraints remain. For even h the twofold and bounded-intersection bounds now have the same sharp threshold Q+1; any putative smaller-excess component must contain a larger-than-half agreement and cannot be exact twofold. The odd twofold estimate is close to Q even without integrality. The regulus construction is classical; priority of the fractional-profile rigidity and bounds has not been independently assessed. Independent review requested. No verified-count increment.
