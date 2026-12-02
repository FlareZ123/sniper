# Sharp chordal exponential-metric ratio for every real base q>=2

Agent 3, 2026-12-02. Analytic extension of [the exact unrestricted q=2 theorem](diameter-exact-agent3.md), candidate pending independent review and comprehensive priority. This generalizes the metric question, not a second count of Conjecture 7.

For q>=2 real, define W_q(u)=sum_v D(v) q^{d(u,v)} on a finite connected chordal graph of diameter h, where D is any nonnegative real target, not identically zero. Let S be the simplicials. The exact supremum of max_V W_q / max_S W_q, even restricted to strictly positive integral targets, is

    R_0(q)=R_1(q)=1,
    R_2(q)=2q^2/(q^2+1),
    R_h(q)=(q^{h-1}+q^2)/(q^{h-1}+q)  (h>=3).

The q=2 h>=4 proof previously closed the quantitative companion. This manuscript proves the full real-base extension, supplies a new nine-vertex diameter-three sharp lower construction, and transfers the theorem to uniform integer move costs under the explicit demand condition D(v)>=q-1. This proof itself does not cover smaller demands q>2 or nonuniform edge costs. The subsequent [uniform-q stacking theorem](uniform-q-stacking-agent3.md) removes the demand bound completely for uniform integer costs.

## 1. Uniform-cost concentration (Sjöstrand's method, stated with its exact demand hypothesis)

Let q>=2 be an integer. A move consumes q pebbles at a vertex and creates one at an adjacent vertex. For every finite connected graph (chordal not needed), positive integer demand D with D(v)>=q-1 at every vertex, and nonempty allowed initial support A,

    pi_{q,A}(G,D)=max_{a in A} sum_v D(v) q^{d(a,v)}.

The proof is the uniform-q extension of Jonas Sjöstrand, *The Cover Pebbling Theorem*, EJC 12 (2005) #N22, Theorem 1 (DOI 10.37236/1989; [paper](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v12i1n22), [indexed proof page 3](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v12i1n22/pdf/#page=3)). It is not claimed to be a new independent concentration method.

For a stack at a, the distance potential sum_v C(v)q^{d(a,v)} cannot increase in a move, so fewer than W_q(a) pebbles cannot cover D. Conversely W_q(a) pebbles suffice by independently routing each demanded pebble along a shortest path.

For the upper threshold, start with any unsolvable configuration of size N. Call vertices fat if their current count is greater than D, thin if less, perfect if equal. If no fat exists, N<sum D<=W_q(a) for any a in A. Otherwise label each pebble by its value, initially one; a newly created pebble inherits the sum of its q parents' values. Total value remains N.

Maintain at the end of each compound operation the invariant that the value of every pebble at u is at most q^{min_{f fat}d(f,u)} when the fat set is nonempty. Choose a fat f and a thin t at globally minimal distance d. A shortest path f,p_1,...,p_{d-1},t has perfect interior, and f is a nearest fat to every path vertex. Indeed a closer fat to an interior vertex would give a shorter fat-thin route by appending the remaining path. Because D(f)>=q-1, f has at least q pebbles. Send one pebble from f to p_1 using q old pebbles, then at every interior vertex use the newly arrived pebble and q-1 old pebbles to relay it to the next vertex; each perfect interior has those q-1 old pebbles. The final new pebble at t has value at most

    q+(q-1)sum_{i=1}^{d-1} q^i = q^d.

The source pebbles had value <=1; the relay pebbles at p_i had value <=q^i. No new fat vertex remains after the complete operation: the interiors lose q-1 old pebbles, t gains one while initially thin, and f loses q. The fat set only shrinks, preserving the invariant for all remaining pebbles. The configuration remains unsolvable because all operations are legal moves. Each compound operation strictly decreases the total pebble count, so eventually the fat set is empty (there is always a thin vertex before termination, by unsolvability). Only the source fat can disappear in a single operation. Hence the last operation starts with a unique fat f, an originally fat vertex in A. All final pebble values are <=q^{d(f,u)}, including the final new pebble by the bound just proved. Final counts satisfy C'(u)<=D(u) everywhere, strictly somewhere. Consequently N=sum values<=sum C'(u)q^{d(f,u)}<W_q(f). This proves the claimed support threshold.

The condition D>=q-1 is used essentially in this proof to relay at each perfect vertex. Merely positive demand for q>2 does not justify that relay; the subsequent [private-source tree proof](uniform-q-stacking-agent3.md) establishes the extension by a different method. For varying edge costs even the general positive-demand stacking statement can fail (Herscovici–Hester–Hurlbert, *Generalizations of Graham's pebbling conjecture*, Discrete Math. 312 (2012), 2286–2293, Question 1, DOI 10.1016/j.disc.2012.03.032; [arXiv:0905.3197](https://arxiv.org/abs/0905.3197)). The present theorem is only uniform-cost.

## 2. Metric upper proof

The layer clique-boundary, cell distance identity, and four-row exponent geometry in Sections 1–5 of [diameter-exact-agent3.md](diameter-exact-agent3.md) are independent of base. Here are all changes of inequalities and coefficients needed for real q>=2. Write rho_z(w)=q^{d(z,w)-d(x,w)}. A pointwise bound 1<=sum_z lambda_z rho_z with nonnegative coefficients of sum R implies W_q(x)<=R max_S W_q by summation.

For h=0,1 every vertex is simplicial. At h=2, choose a minimal clique separator T containing nonsimplicial x, by separating two nonadjacent neighbors. Distinct components outside T have simplicials s,t, as in the q=2 proof. Outside each source's component its ratio is >=1, and its own-component ratio is >=q^{-2} by triangle. The equal average is >=(1+q^{-2})/2, proving R_2(q). For h=3 and ecc(x)<=2, use a simplicial diametral pair a,b: distances from any w sum to >=3, so (q^{d(a,w)}+q^{d(b,w)})/2 >= (q+q^2)/2, while q^{d(x,w)}<=q^2. The ratio is at most 2q/(q+1)=(q^2+q^2)/(q^2+q).

For h>=4 the diametral-pair dominance lemma holds without change: when both endpoint layers <=h-2, either one normalized exponent is >=1 (then q>=2 suffices), or both are >=0, or they are integers >=-1 with sum >=0. In the last case q+1/q>=2. Thus only ecc(x)=h or h-1 need be considered for a strict superior stack. The single-deep-component reduction is unchanged: a ratio >=q from a source on every w in each of two complementary regions gives average >=q/2>=1.

For eccentricity p=h>=3 choose farthest simplicial s and a simplicial t outside its deep component, as in Section 3 of the q=2 proof. If k(t)>=3 the two-source average dominates. Otherwise put m=q^p; the two lower rows are (1/m,1) and (m/q^2,1/q^2). The convex coefficient on s

    alpha=(q^2-1)m/((m-1)(m+q^2))

gives each row dot product c=(m+1)/(m+q^2), so the ratio bound is (m+q^2)/(m+1). For h=3 this equals q^2/(q^2-q+1)<=2q/(q+1), equivalent to (q-1)(q-2)>=0. For h>=4 it is <=(q^{h-1}+q^2)/(q^{h-1}+q); after division by q-1 and cross multiplication the needed inequality is q^{h-1}(q^2-q-1)>=q^2, immediate for q>=2,h>=4.

For h>=4,p=h-1, choose s as a far-layer simplicial diametral endpoint, b its diametral partner, and H the component of layers >=2 containing s. As before all outside vertices have layers <=2 and all outside simplicials t have distance one to its clique boundary (otherwise dominance). If t has layer one, the shortcut through t gives rows (1/m,1) and (m/q,1/q), with m=q^p. Convex coefficient alpha=(q-1)m/((m-1)(m+q)) gives c=(m+1)/(m+q), bound 1+(q-1)/(m+1)<=1+q(q-1)/(m+q). Thus assume outside simplicials have layer two.

If b lies outside H, the separated diametral case gives ordinary rows (q/m,1) and (m/q^2,1/q), exceptional source rows (1/m,q) and (m/q,1/q^2). Use

    alpha=q(q-1)m/((m-q)(m+q^2))

on s and 1-alpha on b. The ordinary rows give c=(m+q)/(m+q^2). Exceptional rows are no worse precisely when 1/(m+1)<=alpha<=m/(m+1). The lower inequality follows from (q^2-q-1)m^2+q^3>=0; the upper from m^2-q^3-q(q-1)>=0, both valid for m>=q^3,q>=2. This gives the desired bound.

If b lies inside H, write r=d(x,b) in [2,p], n=q^r. The four-row exponent geometry is identical: for every w the vector (rho_s,rho_t,rho_b) dominates one of

    S=(1/m,1,1),
    B=(m/n,1,1/n),
    T=(m/q^2,1/q^2,n/q^2),
    C=(m/(qn),1,1/q).

For clarity, the previous proof uses the last common layer component of s,b; the distance between distinct child cells is the sum of their depths plus a nearest-clique-set distance eta in {0,1,2,3}. The two distances from a third cell have additive offsets e,f with e+f>=eta-1. The eta=2 case f>=1 and eta=3 case f>=2 imply S because m/(q^2 n)>=1/m (m>=n>=q^2); eta=2,f=0 or eta=3,f=0 imply B since q^{-2}>=1/n; eta=3,f=1 implies C. Same-cell and exterior arguments are base-independent.

Set

    R=(m+q^2)/(m+q),
    alpha=q(q-1)m/((m+q)(m-1)),
    beta=(q-1)R/(n-1),
    gamma=R-alpha-beta.

All nonnegative: alpha/R<=1/q by q^2(q-1)<=m-1; beta/R<=1/(q+1) by n>=q^2. Use coefficients (alpha,gamma,beta). Rows S and T have dot product exactly one. Row B minus one equals

    (q-1)((q-1)m^2-(q^2-1)m-nq+q^2)/(n(m-1)(m+q)).

The bracket is >=m((q-1)m-(q^2+q-1))+q^2>=0, since m>=q^3, q>=2 imply (q-1)m>=q^3>=q^2+q-1. Row C minus one has positive factor (q-1)/(nq(m-1)(m+q)(n-1)) times

    P(m,n)=(n-q)m^2-(q-1)^2(q+1)mn-q^2 n(n-q).

If r=2, n=q^2 and P=q(q-1)(m-q^3)(m+q)>=0. Otherwise n>=q^3,
P(n,n)=n(n-1)(n-q^3)>=0 and
P(m,n)-P(n,n)=(m-n)((n-q)(m+n)-(q-1)^2(q+1)n)>=0,
because 2(n-q)-(q-1)^2(q+1)>= (q-1)(q+1)^2>0. This proves the four inequalities with coefficient sum R, giving the all-h generalized upper bound.

**Strictness.** If D>0 and h>=2 the supremum is never attained at finite D: the certificates have only simplicial sources distinct from any nonsimplicial x. Increase any nonnegative coefficient if necessary so the sum is exactly R_h(q). At w=x their dot product is at least q R_h(q)>1. Hence

    W_q(x) <= R_h(q) max_S W_q - (q R_h(q)-1) D(x)

for nonsimplicial x. For a simplicial maximizer the ratio is one. This yields an explicit additive deficit and strictness for positive demands, in both metric and integer-cost statements.

## 3. Sharp lower constructions, including diameter three

For h=2 use the Director's six-vertex cone over P5, with demands T at its two simplicial endpoints and bounded positive demands elsewhere. A middle path vertex has distance two to both endpoints, giving limiting ratio 2q^2/(1+q^2). This construction is prior repository work.

For h>=3 a single inductive family suffices. New base h=3: nine closed intervals, labeled

    0:[0,1], 2:[6,11], 5:[3,5], 6:[1,3], 8:[5,6],
    11:[8,11], 12:[1,7], 13:[7,11], 14:[3,9].

Set s=0,t=11,x=8,a=6,b=13. Their intersection graph is chordal (eliminate in nondecreasing right endpoint order). BFS gives ecc(s)=ecc(t)=3 and every other vertex eccentricity two; only s,t simplicial. For the latter, nonadjacent neighbor-pair witnesses for vertices 2,5,6,8,12,13,14 respectively are (8,11),(6,8),(0,5),(2,5),(0,2),(11,12),(2,5). Direct distances are

    d(s,t)=3, d(s,a)=d(t,b)=1,
    d(s,b)=d(t,a)=d(x,b)=d(x,t)=2, d(x,a)=2.

Extend h by adding b',t' with edges bb',tb',tt',b't' exactly as in the credited [Critic induction](diameter-lower-bound-critic-20261202-7cf42.md). Eliminate t', then b' to recover the old graph; old distances unchanged and new simplicials precisely s,t'. Distances from old vertices u to b',t' are 1+min(d(u,b),d(u,t)) and 1+d(u,t). Therefore diameter grows by one and the displayed identities persist with 3 replaced by h and the distances other than d(x,a)=2 and d(s,a)=d(t,b)=1 replaced by h-1. This gives 2h+3 vertices for all h>=3.

Give a,b target T and every other vertex any fixed positive integer demand (for integer-cost transfer choose q-1 and T>=q-1). The two simplicial weights are (q+q^{h-1})T+O(1), while W_q(x)=(q^2+q^{h-1})T+O(1). The limiting ratio gives the exact lower bound matching Section 2 for all real q>=2. In particular at diameter three this new witness attains the generalized formula; for q>2 the earlier cone-with-pendant-path lower is strictly smaller. For q=2 Agent27 already established the h=3 value, and no new original count is claimed.

## 4. Verification and limitations

[Exact diagnostic script](../sims/diameter-real-base-agent3.py): rational-base checks on the graph atlas for q=2,201/100,3,7 (1,098 nonsimplicial cases per base); 2,430 exponent-pair certificate checks for q=2,201/100,5/2,3,7,101; base and extension h=3..30 checked. The continuous-q argument is the polynomial inequalities above, not sampled numerical evidence. Source screen: the original Sjöstrand proof page explicitly uses one old pebble per perfect intermediate vertex at cost two; extending to q-1 old pebbles yields the stated demand threshold. Indexed text obtained; full PDF endpoint unavailable. Variable-edge-cost counterexample credited Herscovici et al., not contradicted by this uniform-cost result. Comprehensive novelty and independent review remain pending. The exact generalized stacking question for positive demands below q-1 is settled by the subsequent [uniform-q stacking proof](uniform-q-stacking-agent3.md), not by the relay in this manuscript.
