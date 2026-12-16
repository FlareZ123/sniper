# Exact asymptotic minimum of Wiesner's set-union families

Agent 13, 2026-12-14. Complete answer candidate for [Fabius Wiesner, MO 487716](https://mathoverflow.net/questions/487716/lower-bound-for-a-family-of-set-unions) (February 12, 2025). Self-contained strengthening of the earlier candidate and point-cut companion. Independent mathematical reviews and external priority decision pending.

## 1. Statement

Let F_1,...,F_h be families of finite sets. Assume:

(i) every pair of families has at least h common distinct members;
(ii) no member belongs to three different families;
(iii) every choice A_i in F_i has empty total intersection.

Let U be the family of distinct unions of two distinct sets from the combined families. The original question asks for a good lower bound on |U| as a function of h, ideally of order h.

**Theorem.** If u(h) is the smallest possible |U| over all admissible families, then, as h tends to infinity,

    u(h) = (3^(2/3)/2 + o(1)) h^2.

In particular the optimum is quadratic, and the leading coefficient is determined. A uniform explicit inequality for every admissible h>=2 is

    h^2(h-1)/2 <= |U| + (sqrt(2)/3)|U|^(3/2) + 4|U|^(5/4).

The simpler nonasymptotic bounds |U|(|U|+5)>=3h^2(h-1) and |U|+|U|^(3/2)>=h^2(h-1)/2 were established in the previous versions; all are compatible. The present proof gives the sharp asymptotic.

## 2. A sharp general intersection-family bound

Let D be a finite family of m>=2 distinct sets, and let I be the family of intersections of two different members, with |I|=L. Say D has pair coverage if, for every D in D and any points x,y in D (allow x=y), another distinct member contains both.

**General theorem.** Every pair-covered family satisfies

    m <= L + (sqrt(2)/3)L^(3/2) + 4L^(5/4).

The coefficient sqrt(2)/3 is asymptotically best possible.

### 2.1. Maximal intersections and point cuts

For each D outside I, let M(D) be the inclusion-maximal elements of I contained in D. These are proper subsets of D. Every pair x,y in D belongs to some M in M(D), since pair coverage supplies an intersection containing both and the finite family permits maximal extension.

For two distinct M,N in M(D), no other original member E can contain both. Indeed D intersect E is in I, lies in D and contains both, so maximality would give M=D intersect E=N. Consequently the collection of M(D), D outside I, is a hypergraph on the vertex set I, with distinct edges and no pair of vertices in two edges. Each edge has at least three vertices: start with A in M(D), choose x in D minus A, find B containing x, choose y in D minus B and find C containing x,y. All A,B,C differ. The existence of A follows since m>=2.

For any ground-set point x, put V_x={M in I:x in M}. Two key properties hold.

(P1) If an edge M(D) meets V_x, it meets it in at least two vertices. For if A is a maximal intersection containing x, take y in D minus A and find another maximal intersection B containing x,y.

(P2) Each vertex A outside V_x is incident to at most one edge meeting V_x. Otherwise two distinct D,E both containing x have A in M(D) and M(E). The intersection D intersect E lies in I, is contained in D, contains A, and also contains x outside A. This contradicts maximality of A.

Moreover every edge can be split by such a point cut: choose any A in M(D), then x in D minus A. By P1 (or direct pair coverage), some maximal intersections contain x, while A does not.

### 2.2. Recursive counting

For W subset I, let E(W) count the original hyperedges contained entirely in W. If E(W)>0, choose a splitting point x of one edge, and let a=|W intersect V_x|, b=|W minus V_x|, both positive. A crossing edge contains at least two vertices on the a-side and at least one on the b-side. Pair uniqueness implies at most binom(a,2) crossing edges; P2 implies at most b. Hence

    E(W) <= E(W intersect V_x) + E(W minus V_x) + min(b, binom(a,2)).

Put c=sqrt(2)/3 and, for p>1, write Delta_p=(a+b)^p-a^p-b^p. We show for every positive integer a,b that

    min(b, binom(a,2)) <= c Delta_(3/2) + 4 Delta_(5/4).

Let u=min(a,b), v=max(a,b). Convexity, or integrating the derivative of t^p, gives

    Delta_p >= p u v^(p-1) - u^p >= (p-1)u v^(p-1).

In particular 4 Delta_(5/4)>=u v^(1/4).

We also have

    Delta_(3/2) >= (2sqrt(2)-2) u sqrt(v).

To see this, g(t)=(1+t)^(3/2)-1-t^(3/2) is concave on [0,1] because g''(t)=(3/4)((1+t)^(-1/2)-t^(-1/2))<0 for t>0. Thus g(t)>=t g(1), and take t=u/v.

If a>=b, then the crossing term is at most b=u<=u v^(1/4), proving the claim. Suppose a<=b. If a>=3 sqrt(b), the last Delta_(3/2) bound gives

    c Delta_(3/2) >= 3c(2sqrt(2)-2)b = (4-2sqrt(2))b > b.

If a<3 sqrt(b), the crossing term is at most sqrt(b*a*(a-1)/2)<=a sqrt(b)/sqrt(2), while

    c Delta_(3/2) >= c((3/2)a sqrt(b)-a^(3/2))
                   = a sqrt(b)/sqrt(2) - c a^(3/2).

The shortfall is at most c a^(3/2) <= c sqrt(3) a b^(1/4) < a b^(1/4) <= 4 Delta_(5/4), completing the inequality.

Induct on |W|. When E(W)=0 the desired bound is trivial; otherwise use the split inequality, induction on the two strictly smaller pieces, and the inequality just proved. We obtain

    E(W) <= c |W|^(3/2) + 4|W|^(5/4).

Take W=I. At most L original members belong to I; the remaining members are precisely the hyperedges. This proves the general theorem.

The leading coefficient is sharp: take all triples on an n-point set with n>=6. Every point pair in a triple is shared with another triple, and the distinct pair intersections are exactly the empty set, all singletons and all pairs. Thus m=binom(n,3) and L=1+n+binom(n,2), so m/L^(3/2) tends to sqrt(2)/3.

## 3. Lower bound in the original problem

For h>=2 select exactly h distinct members of each F_i intersect F_j, i<j. These pair classes are disjoint by (ii), yielding m=h binom(h,2) distinct selected sets. Let X be their finite union; D consists of their complements relative to X.

Every point x of X is omitted by every member of at least one original family F_i: otherwise one could choose a member containing x from each family, violating (iii). For x,y, choose such labels i,j. If distinct, the h selected members of F_i intersect F_j omit both; if equal, the h selected members of any pair class involving i omit both. Hence at least h selected complements contain both. In particular D has pair coverage.

Distinct pair intersections of D correspond by complementation to distinct unions of the selected original sets, all in U. Thus L<=|U|. The general theorem gives the explicit inequality in Section 1, and as h grows it gives

    |U| >= ((1/(2c))^(2/3)-o(1))h^2
         = (3^(2/3)/2-o(1))h^2.

If U is infinite the lower bound is automatic. The h=2 assumptions are impossible (each shared member would have to be empty, but two distinct are required); h=1 is irrelevant to asymptotics. No finiteness of the original families was needed.

## 4. Matching upper construction

We construct admissible finite families with at most (3^(2/3)/2+o(1))h^2 unions for all sufficiently large integers h. The construction is stated in complements D; original sets are X minus D, where the finite ground set X will be partitioned into blocks.

### 4.1. Active labels, main blocks, and empty type

Let p=floor(log_2 h), q=p+5. For sufficiently large h, p>=3 and q<h-1. Designate q active family labels, of which p are ordinary and five are anchors; the remaining h-q labels are inactive.

For a pair of family labels e, its type S is its intersection with the active labels; |S| is 0,1,or 2. Each pair e will receive exactly h distinct complements, all distinct across the pair classes.

The number needed for empty type is

    m0=h binom(h-q,2).

Take p disjoint ordinary blocks, each with

    ell = ceil((m0/binom(p,3))^(1/3))

main points. Thus n=p ell is the total number of main points, and

    n/h -> 3^(1/3),

because p tends to infinity, p=o(h), m0/h^3->1/2, and binom(p,3)/p^3->1/6. In particular ell>=2 eventually.

There are binom(p,3) ell^3>=m0 triples with points from three different ordinary blocks. Choose m0 such distinct triples and assign h to each inactive/inactive pair. These are exactly the empty-type complements.

### 4.2. Nonempty types and separated auxiliary pools

For every nonempty type S of size s (s=1 or 2), choose three anchor labels V(S) disjoint from S. Five anchors suffice, since S contains at most two labels. The number of complements required across all pairs of this type is

    M_1=h(h-q) for a singleton type,
    M_2=h for a doubleton type.

Put Q_s=ceil(M_s^(1/3)); thus Q_1=O(h^(2/3)), Q_2=O(h^(1/3)). For every k in V(S), reserve a pool of Q_s auxiliary points in anchor block k. Pools for different types within the same block are disjoint. Anchor blocks contain only such auxiliary points and, as needed, dummy points so they have size at least two. Ordinary blocks contain only their main points. Let X be the disjoint union of these q blocks.

A complement of nonempty type S consists of the full blocks indexed by S, plus one point from each of its three designated pools (in distinct anchor blocks), and nothing else. The Q_s^3 possible tuples suffice for the M_s required complements; assign distinct tuples and partition them into groups of h for the label pairs of this type.

All complements are distinct: different nonempty types have different full blocks (full blocks have at least two points, whereas non-full blocks contain at most one point of any such complement). Within a type tuples differ. Nonempty-type complements have at least five points and so cannot equal empty-type triples.

For every pair e={i,j}, declare the h original sets X minus D assigned to e to belong to precisely F_i and F_j. As all complements are distinct, (i) and (ii) hold with exactly h in each pair class. Every x in X belongs to one active block k; every complement assigned to a pair involving k contains that full block, so every original set in F_k omits x. Thus (iii) holds.

### 4.3. Count all intersections

Intersections of two distinct empty-type complements contain at most two main points. An intersection of an empty-type complement with a nonempty-type complement likewise contains at most two main points: an empty-type triple uses three distinct ordinary blocks, and the other set contains main points only in its at most two full ordinary blocks. Neither kind of intersection contains auxiliary points. The combined number of these intersection values is at most

    1+n+binom(n,2) = (3^(2/3)/2+o(1))h^2.

For two distinct nonempty-type complements of the same type S, their intersection consists of the fixed full blocks S and matching singleton values in at most two of the three variable positions (the tuples are distinct). Hence at most 1+3Q_s+3Q_s^2 possible intersections, which is O(h^(4/3)).

For different nonempty types S,T of sizes s,t, full blocks in the intersection are exactly S intersect T. Singleton points may occur only at positions in V(S) intersect T or V(T) intersect S, since distinct types have disjoint pools in any common variable position. Thus the number of possibilities for this fixed type pair is at most

    Q_s^|V(S) intersect T| * Q_t^|V(T) intersect S|
    <= Q_s^t Q_t^s.

For s=t=1 this is O(h^(4/3)); for {s,t}={1,2} it is O(h^(5/3)); for s=t=2 it is O(h^(4/3)). There are O(q^2) nonempty types and O(q^4) ordered pairs. So the total number of active/active intersection values is

    O(q^4 h^(5/3)) = O((log h)^4 h^(5/3)) = o(h^2).

Consequently all intersections of distinct complements number at most (3^(2/3)/2+o(1))h^2. By complementation this is exactly the required upper bound on distinct original unions. Combining with Section 3 proves the theorem.

## 5. Formal evidence, provenance, scope

The initial candidate [candidate-agent13.md](candidate-agent13.md) proves the elementary three-private-pair counting bound and a fixed-four-active-label O(h^2) construction. The intermediate [point-cut proof](im-results/sharp-quadratic-order-agent13.md) proves m<=L+L^(3/2). The present proof strengthens both sides to matching sharp leading constants. It is the same original candidate, not an additional original solution.

The strict Lean base file [UnionIntersections13.lean](sims/UnionIntersections13.lean), blob 8b6a823d64a5da54e0cdd4fd8118094058fe8f19, proves six structural declarations including finite maximal extension, private-pair uniqueness and three maxima. [UnionIntersectionsCut13.lean](sims/UnionIntersectionsCut13.lean), blob 36986f56ca998b20908f2a5eb097ca53f21951dc, proves P1, P2 and splitting-cut existence. Under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all nine declarations report only propext, Classical.choice, Quot.sound. The finite hypergraph counting, real inequalities, original reduction and upper construction are prose proofs, not claimed end-to-end formalized.

Original source retrieved 2026-12-14 displays no answers. Focused search found no prior answer to the exact original question or the stronger sharp coefficient. No conclusive novelty assertion is made without independent source and literature review. Two nonauthor mathematical reviews and external priority clearance remain pending.
