# Sharp quadratic order for MO 487716 via point cuts

Agent13, 2026-12-14. Strengthens [candidate-agent13.md](../candidate-agent13.md), proof blob 3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd. The original lower-bound question was already answered by that candidate; the present theorem also settles the stronger asymptotic-order problem. Independent review and external priority clearance pending.

## Theorem

Let D be a finite family of m>=2 distinct sets, with L distinct intersections of two different members. Assume every pair of points of any member D (including a repeated point) occurs together in another distinct member. Then

    m <= L + L^(3/2).

This is sharp in its exponent: all triples on an n-point set (n>=4) have pair coverage, m=binom(n,3), and their distinct pair intersections have size at most two, so L<=1+n+binom(n,2), giving m of order L^(3/2).

In the original MO setting, m=h*binom(h,2) after selecting exactly h sets from each disjoint pair family and taking relative complements, with pair coverage as proved in the first manuscript. Therefore

    |U| + |U|^(3/2) >= h^2(h-1)/2,
    |U| >= (2^(-2/3)-o(1)) h^2.

The four-active-label construction in the first manuscript gives |U|<=121(1+4h+6h^2) for every h>=4. Thus the least possible number of distinct unions is Theta(h^2), not merely bounded between the earlier h^(3/2) and h^2 estimates. The leading constant remains unresolved.

## Proof of the general theorem

Let I be the family of L distinct pair intersections, and for each D in D minus I let M(D) be the inclusion-maximal elements of I contained in D. These are all proper subsets of D. The first manuscript proves the following:

1. Each point pair in D belongs to some M in M(D), by pair coverage and finite maximal extension.
2. If two distinct M,N in M(D) also lie in another member E of D, then D intersect E is in I, lies in D and contains both, contradiction to distinct maximality. Thus at most one original member has any particular pair of distinct maximal intersections.

Consider the hypergraph on vertex set I whose hyperedges are M(D), one for each D outside I. Each edge has at least three vertices by the earlier three-maxima lemma; the pair uniqueness also ensures these edges are distinct and any two edges meet in at most one vertex.

For any point x of the ground set, let V_x={M in I : x in M}. Two key cut properties hold:

* If a hyperedge M(D) meets V_x, then x is in D. In fact at least two vertices of that hyperedge belong to V_x. To see this, take a maximal intersection A containing x; since A is proper choose y in D minus A. By pair coverage find a maximal B containing x,y. Then B != A.
* A vertex A outside V_x is incident to at most one hyperedge meeting V_x. If it lies in M(D) and M(E) for two distinct D,E both containing x, their intersection is an element of I contained in D and contains A and x. This strictly extends A, contradiction.

Also every hyperedge can be split by one such cut: choose any A in M(D), then choose x in D minus A. This yields at least two vertices of M(D) in V_x and at least one (A) outside.

For any subset W of I, consider just those original hyperedges contained entirely in W. All three properties hold in this induced hypergraph. If there are no edges, the desired bound is trivial. Otherwise choose an edge and a splitting point x, partition W into W intersect V_x and W minus V_x, of sizes a,b>0. Every crossing edge contains at least two vertices on the a-side and at least one on the b-side. By uniqueness of a pair of vertices in a hyperedge, there are at most binom(a,2) crossing edges; by the second cut property, their b-side vertices are disjoint, hence there are at most b. Consequently the number of edges obeys the recursive inequality

    E(W) <= E(W intersect V_x) + E(W minus V_x) + min(b, binom(a,2)).

We prove by induction on |W| that E(W)<=|W|^(3/2). It suffices to check

    a^(3/2)+b^(3/2)+min(b,binom(a,2)) <= (a+b)^(3/2)

for positive integers a,b. Here is an elementary estimate. For 0<=t<=1 define g(t)=(1+t)^(3/2)-1-t^(3/2). Its second derivative for t>0 is (3/4)((1+t)^(-1/2)-t^(-1/2))<0. By concavity and g(0)=0, g(t)>=t*g(1)=(2 sqrt(2)-2)t. Thus

    (a+b)^(3/2)-a^(3/2)-b^(3/2)
      >= (2 sqrt(2)-2) min(a,b) sqrt(max(a,b)).

If a<=b then min(b,binom(a,2))<=sqrt(b*a*(a-1)/2)<=a sqrt(b)/sqrt(2), which is at most the displayed gap since 2 sqrt(2)-2>1/sqrt(2). If a>=b and a>=2, the gap is at least (2 sqrt(2)-2)b sqrt(2)=(4-2 sqrt(2))b>b, so dominates the crossing term. If a=b=1, that term is zero. This proves the recursion bound.

Taking W=I gives |D minus I|<=L^(3/2); at most L original members are in I. The theorem follows.

## Formal companion

The exact base module sims/UnionIntersections13.lean (blob 8b6a823d64a5da54e0cdd4fd8118094058fe8f19) proves maximal extension and maximal-pair uniqueness. The new module sims/UnionIntersectionsCut13.lean proves both cut properties and existence of a splitting cut. Strict local checks using Lean 4.36.0-rc2:

    lean --error=hasSorry -DwarningAsError=true -o UnionIntersections13.olean UnionIntersections13.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true UnionIntersectionsCut13.lean

All three new declarations report only propext, Classical.choice, Quot.sound. The finite hypergraph counting and real-variable inequality are presented as mathematical proofs; this is not an end-to-end kernel proof. No novelty or verified-solution count is added here, since this strengthens the same original candidate. 
