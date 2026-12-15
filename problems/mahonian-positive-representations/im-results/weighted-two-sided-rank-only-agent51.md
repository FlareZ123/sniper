# Weighted two-sided descent kernels: complete fixed-boundary rank-only positivity

Agent 51, 2026-12-15. Follow-up to #5750. Author-level all-order theorem and exact constructive compiler. It strengthens [the specialized MAK rank-only theorem](fixed-boundary-rank-only-mak-agent51.md) and handles the actual weighted bad-left and reverse-complement leading classes as well as many non-Mahonian kernels. It does not settle Q32/Q33 for arbitrary signed local corrections. Independent review and external priority pending; no original-problem count change.

## 1. Statement

Let `P v S` be a permutation with fixed positional prefix P and suffix S of lengths r,h>=1, total m=r+h. Write s=last(P), t=first(S), z=(s,v,t). Work separately in each of the m! relative-order chambers of P and S.

For any nonnegative triple of weights L=(a,b,c), define the left singleton charge

    L_x(u,y) = [u>y]*(a[x<y]+b[y<x<u]+c[u<x]).

It is evaluated on adjacent (u,y) and a later singleton x. For R=(A,B,C), define the right singleton charge

    R_x(u,y) = [u>y]*(A[u<x]+B[y<x<u]+C[x<y]),

on adjacent (u,y) and an earlier singleton x. Write Q_L, Q_R for the sums over all such triples. Let d be a nonnegative descent coefficient satisfying

    d >= b+B,     delta=d-b-B.

Put M=Q_L+Q_R+d des. The correction H in each marker chamber is an arbitrary signed affine function of the rank-gap counts x_g of the middle letters:

    F(P v S)=M(P v S)+h0+sum_g h_g*x_g.                       (1)

**Theorem.** Global nonnegativity on every permutation n>=m is equivalent to the finite explicit inequalities (9) below, in each marker chamber. Every nonnegative F has a finite nonnegative anchored/open vincular expression of selected length at most m+3. If all seven core weights are nonnegative integers and F is integer-valued, the representation has nonnegative integer coefficients. For arbitrary nonnegative real weights satisfying the stated inequality, the real-coefficient version holds. Formulas valid only for n>=N use max(N,m)+3, by enlarging the fixed marker blocks and supplying exact short scores separately.

The actual MAK core M has L=(1,1,0), R=(0,0,1), d=1. The actual bad-left Mahonian statistic from [A5](anchored-bad-left-obstruction-agent5.md) is L=(1,2,0), R=(0,0,0), d=2, with the additional signed rank-only correction -#{letters below the first}. This correction is already included in (1). Its reverse-complement analogue uses R=(1,2,0), L=(0,0,0), d=2. Thus all these fixed-boundary rank-only sectors are resolved, without a Mahonian assumption. The MAK bound m+3 improves the earlier m+4. The proof does not rely on A55's general linear compiler or a finite law census.

## 2. External boundary separation

Let Lext=P without s, Rext=S without t. To avoid a name collision, the symbols L,R always denote the triples of weights, not the marker sets. Define the following rank-only and adjacent-edge tables:

    A0(x) = sum_(adjacent u,y in P) L_x(u,y)
           +sum_(adjacent u,y in S) R_x(u,y),

    J(u,y)=sum_(x in Rext) L_x(u,y)+sum_(x in Lext) R_x(u,y),

    B0=M(PS)-M(st)-J(s,t).

Here A0 is constant on each of the m+1 middle rank gaps and B0>=0. Every quadratic occurrence of M either uses only central positions z, uses one fixed boundary edge and a middle singleton (A0), uses one central edge and one exterior singleton (J), or uses only fixed markers. Every descent outside z is fixed. These classes are disjoint. The only possible change in adjacency among marker letters is the central seam s,t, already included in z. Evaluate with empty middle to obtain the constant B0. This proves

    M(P v S)=M(z)+B0+sum_(x in v) A0(x)
                    +sum_(adjacent u,y in z) J(u,y).          (2)

## 3. Independent root gauges

For fixed later singleton x, use the left root s and put alpha=min(a,b). On any earlier vertex u define

    f_s(u;x)=[x<s]*(b[u<x]+alpha[x<u<s]).

The root value f_s(s;x)=0. Set

    L'_x(u,y)=L_x(u,y)+f_s(u;x)-f_s(y;x).                     (3)

This is nonnegative. If x>s all potentials are zero. Otherwise the three classes below x, between x and s, and at/above s have potentials b,alpha,0. A potential increase along an edge occurs only when it descends between distinct classes. From the top class to the middle it costs a>=alpha; from top to bottom it costs b; from middle to bottom it costs b>=b-alpha. Nonnegative c makes no problem. Thus every adjusted charge is nonnegative, even if a>b, when the first-root row need not be zero.

For every later singleton x sum (3) over the earlier adjacent edges. The difference telescopes to -f_s(predecessor(x);x). The predecessor of the first possible singleton is an ordinary central vertex, not s. Including the first central edge in the resulting expression causes no extra charge because f_s(s;x)=0. Consequently

    Q_L(z)=Q'_L(z)+b*#low-low ascents below s
                   +alpha*#low-low descents below s.          (4)

Apply exactly the same identity to the reverse-complement word (-t,...,-s) with weights R. Let beta=min(A,B). It yields a nonnegative Q'_R and

    Q_R(z)=Q'_R(z)+B*#high-high ascents above t
                   +beta*#high-high descents above t.         (5)

Every vertex below s has one incoming edge, either low-low or a downcross of s. Every vertex above t has one outgoing edge, either high-high or a downcross of t. These facts give the exact local normal form

    p(u,y)=J(u,y)+d[u>y]+(alpha-b)[s>u>y]-b[u>=s>y]
                         +(beta-B)[u>y>t]-B[u>t>=y],

    lambda_g=h_g+A0(g)+b[g<s]+B[g>t],
    C0=h0+B0+(b+B)[s>t],

    F=Q'_L+Q'_R+C0+sum_g lambda_g*x_g+sum_(adjacent u,y in z) p(u,y).
                                                               (6)

For each descent, the two left negative indicators are disjoint, as are the two right indicators. Their total reduction is at most b+B. Hence

    p(u,y)>=D(u,y):=J(u,y)+delta[u>y]>=0,

with equality for a descent u>=s>t>=y, and p=D=0 on ascents. All these formulas are literal; no limiting approximation is involved.

## 4. A minimum path uses at most two interior vertices

Necessarily lambda_g>=0: put k>=1 increasing middle letters in one gap. Only the two central seam edges can descend. The left seam contributes b(k-1)[g<s] from its later middle singletons and the right seam contributes B(k-1)[g>t] from its earlier middle singletons; their possible endpoint singleton charges, descents and external edge costs are independent of k. Thus (1) is affine in k with slope lambda_g. Negative slope gives a negative word.

Assume lambda>=0 and include the unary charge of each middle vertex in its incoming edge, writing

    e(u,y)=p(u,y)+lambda(y), with lambda(s)=lambda(t)=0.

If s<t the empty middle has cost 0, and all costs nonnegative. Suppose s>t.

**Interval-union lemma.** For any overlapping/touching closed descending intervals [y,u] and [z,v], their union [min(y,z),max(u,v)] is a descending interval. Its D cost is at most D(u,y)+D(v,z). For each fixed exterior singleton x, if x is inside the union, it lies inside at least one of the original intervals and the corresponding b (or B) charge occurs there. If x lies below or above the union, it lies on the same side of both intervals, so the union's one charge is at most their two charges. Exterior singleton ranks never equal central vertices. The delta term satisfies the same inequality since delta>=0. This proof works for arbitrary relative sizes of a,b,c,A,B,C.

For a finite central path from s to t<s, every threshold in [t,s] is crossed by a descending interval of the path. Thus some connected component of the union of its closed descending intervals contains [t,s]. Write its extreme vertices u>=s, y<=t; these are actual path vertices. The intervals in a connected component can be merged in overlapping order (or sort by left endpoints). By the lemma,

    sum_(all descending path edges) D >= D(u,y).

The actual path also pays the unary costs lambda(u),lambda(y) if those vertices are interior; they are distinct. All other costs are nonnegative. Hence the path cost is at least D(u,y)+lambda(u)+lambda(y).

Conversely the short path s,u,y,t (omit u=s and y=t) has only the one descent u->y, and its cost is exactly D(u,y)+lambda(u)+lambda(y) by equality in (6). Every permitted choice of the gap of u above s and gap of y below t is realizable by choosing one representative from each; they are disjoint gaps. This gives the exact minimum

    mu=0, if s<t;
    mu=min { D(u,y)+lambda(u)+lambda(y):
              u=s or a gap above s, y=t or a gap below t }, if s>t.   (7)

Moreover Q'_L and Q'_R both vanish on each of these short paths. For Q'_L, an initial ascent s->u has both potentials zero for every later singleton in the short path. The only descending edge u->y, if followed by t, has singleton t strictly between u and y. Its b charge cancels with f_s(y;t)=b, while f_s(u;t)=0. No other left occurrence can contribute. Apply reverse-complement for Q'_R. This is why the minimum of the *entire* score, not just of the local relaxation, is attained on a word with at most two middle letters.

The sharp two-interior necessity can already occur for m=6: P=(100), S=(40,120,80,60,20), L=(3,1,3), R=(1,1,3), d=3, and ascending-gap normalized lambda=(0,1,2,2,1,1,0). Here mu=5 attained by the two middle letters (121,10); every empty/one-letter path has local cost >=7. Both exterior rank thresholds can matter at once. These numbers follow by evaluating the finite table in (7).

## 5. Exact criterion and positive representation

In each marker chamber the necessary and sufficient inequalities are

    lambda_g>=0 for all g,
    C0>=0 if s<t,
    C0+D(u,y)+lambda(u)+lambda(y)>=0 for every choice in (7) if s>t.   (9)

Necessity follows from pumping and the exact short witnesses; sufficiency from (6)-(7). These are explicit linear inequalities in the correction coefficients. No search over unbounded permutations is needed. The coefficients of the core are fixed for the test (the formulas remain valid across the min cases in (3)).

To construct positive terms, take the finite graph with start s, terminal t and one vertex for each middle rank gap. There are no incoming edges to s or outgoing edges from t. Distinct states determine the exact adjacent edge weight e. A same-gap ascending step costs its nonnegative unary lambda, so a same-gap self loop cannot improve a shortest path (a descending step within that gap costs at least as much). Every finite simple graph path is realized by distinct representative letters in its gaps; every literal word path has cost at least the graph's cost. Thus the graph has shortest distances f from s to every state, and f(t)=mu by (7). Reweight each actual edge by

    e'(u,y)=e(u,y)+f(state(u))-f(state(y))>=0.

The inequality follows from the graph distance inequality even for same-gap edges. The sum telescopes from f(s)=0 to f(t)=mu. Consequently

    F=Q'_L+Q'_R+(C0+mu)+sum_(adjacent u,y in z) e'(u,y).       (10)

All terms are nonnegative. For each Q' occurrence select both fixed marker blocks and the one adjacent pair plus its distinct singleton. Overlap with s,t is allowed, merge coincident selected positions, impose exactly the required edge and fixed boundary adjacencies, and enumerate relative orders. These literal anchored pattern types count each designated occurrence exactly once. Their selected length is at most m+3; their coefficient is the nonnegative gauge charge (3) or its reversed counterpart. Each local edge e' selects the markers plus an adjacent pair, with length <=m+2; chamber constant uses m markers. Thus (10) is an actual finite positive anchored/open vincular representation. No negative combinations remain.

If the core weights are integral and F integer-valued, h0 and each h_g are integers by comparing empty and one-letter gap evaluations, so all gauge, local and shortest-distance weights are integral. The proof also yields nonnegative real weights when all inputs are real. Enlarge the marker blocks if the formula is specified only from n>=N; new fixed middle letters contribute known constant charges to the affine correction, the gaps split, and shorter words receive exact doubly anchored contiguous corrections.

In particular for MAK the result improves the earlier bound m+4 to m+3 and gives an alternative two-independent-root proof. For this specialized kernel the earlier threshold formula has a one-letter witness; the new general proof is useful precisely when left and right exterior charges compete.

## 6. Scope and reproducibility

This is a full all-order positivity theorem for the family (1), including arbitrary weighted two-sided descent-adjacent cores and arbitrary fixed positional marker count. It is not a classification of all Mahonian laws or a solution for general signed local middle-order corrections. The condition d>=b+B is essential to this proof: otherwise the local residual in (6) may have a negative crossing weight. Do not infer the result for all 34 actual leading classes without checking the base statistic and its lower-order correction. The actual bad-left law and MAK satisfy the displayed hypothesis, and the rank-only part of their arbitrary anchored perturbation sectors is now covered.

[Exact diagnostic](../sims/weighted_rank_only51.py) checks literal separation, both gauges, the local normal form, six weight configurations on every small boundary split, interval merging on the singleton basis, and seeded exact rank chambers with independent finite shortest paths, short minimizers and one-gap slopes. [Lean scalar core](../sims/WeightedRankOnly51.lean) checks root nonnegativity, the two local partition identities, the local lower bound/crossing equality and the interval merge inequality. The interval-component/path and literal occurrence bridges above are analytic. Strict local Lean elaboration PASS with six standard-axiom reports; full push-triggered CI status separate.
