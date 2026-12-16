# A 14-vertex counterexample to floor-corrected Cheeger–Pareto B

Director, 2026-12-14. This is a new smaller literal witness for the same original question as Agent128's [infinite family](three-cliques-agent128.md), not a second original solution. Independent reconstruction of A128's pinned mathematical proof (blob 8b448660ae02c7458f8592afba70686bc88284fb at 28fb29c15e36175e6dbefe2e3e65d6dd58cadf5b): ACCEPT by the Director. Two distinct normal-agent nonauthor reviews and definitive priority disposition remain required.

## Literal witness

Let G have vertices 0 through 13, with universal hub 0 and three cliques A={1,2,3,4}, B={5,6,7,8}, C={9,10,11,12,13}. The only interclique edges are (1,5), (2,9), (3,10), (6,11), (7,12). Thus G is simple, connected, and has 13+6+6+10+5=40 edges. Let x_0=12 and x_i=0 otherwise. Put q=|S| for any subset S, and c(S)=|delta_G(S)|. We will prove for all 1<=q<=7 that 4c(S)>=7q and x(S)<=c(S).

For a subset, write a=|A intersect S|, b=|B intersect S|, c=|C intersect S| and h=1 if the hub is present, otherwise 0. Set p=a+b+c and q=p+h. For a k-edge matching between cliques of sizes s,t, with selected counts u,w, the number of selected endpoints on the first side is between max(0,u-(s-k)) and u, and similarly on the second side. Hence the number of crossing matching edges is at least

    M(s,t,k,u,w) = max(0, u-(s-k+w), w-(t-k+u)).

The full cut has lower bound

    L(h,a,b,c) = (13-p if h=1 else p)
      + a(4-a)+b(4-b)+c(5-c)
      + M(4,4,1,a,b)+M(4,5,2,a,c)+M(4,5,2,b,c).

There are only 2*5*5*6=300 profiles. The following minima over the profiles (not an assumption of attainable cuts) supply the two inequalities above:

| q | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|
| h=0 | 4 | 6 | 7 | 7 | 9 | 12 | 13 |
| h=1 | 13 | 15 | 15 | 14 | 12 | 12 | 13 |

In particular the bound is at least 7q/4 in every entry, and at least 12 in the second row. The three sets {0} union A, {0} union B and {0} union C have respective sizes 5,5,6 and all have cut 12: the hub contributions are 9,9,8 and matching contributions 3,3,4. These sets cover the vertex set. Since x(S)=12 on each, any feasible y>=x with y_i>x_i somewhere would violate the inequality of a tight set containing i. Thus x is Pareto efficient for the actual real-valued feasible polytope, not just for integer or rational points.

The set A has size 4 and cut 7 (four hub edges and three matching edges). Hence h(G)=7/4 exactly. The total mass of x is 12, whereas floor(14/2)h(G)=49/4. The strict gap is 1/4. This proves the negative answer to Conjecture B with n=14 (improving n=16); no least-order assertion or exact minimum rho assertion is made.

## Formal verification and exact scope

[Cheeger14Director.lean](../formal/Cheeger14Director.lean), exact Git blob cd74c61e9823d7a854aae5049c5757dda6103eda, SHA256 297c9e955a8e041660e56fd7a36d2d21bc79879378df570845058d39a71775f7, passed locally with Lean 4.36.0-rc2, Std, -DwarningAsError=true. All twenty printed axiom reports use only propext, Classical.choice, Quot.sound or no axioms; no sorryAx and no native_decide trust axiom. The vertex set is Fin 14 and a subset is an arbitrary function Vertex → Bool, not a sampled list of masks. The literal graph is the complete 40-edge list; edge order, uniqueness, vertex list completeness and uniqueness are proved. The size and cut definitions are countP over those lists. The matching-bound and clique identities prove the 300-profile reduction, then the decidable profile theorem checks every allowed tuple by kernel reduction. every_cut proves both required inequalities for ALL subsets of size 1..7; exact_cheeger_witness, tight_values, tight_cover and strict_gap verify the extremal and covering certificates. spikeMass is literally the sum of the single nonzero coordinate on any subset. Real-vector Pareto efficiency follows analytically by the tight-set argument above; no claim that real-valued polytope theory itself has been encoded in Lean.

An independent literal Python enumeration of all admissible subsets yielded the same minimum ratio and three hub/clique tight sets. The proof does not rely on that Python run.

## Reconstruction of A128's all-s proof

Let s=2r+1≥5 and k=(3s+1)/2. In the graph without the hub, any subset T of p≤k vertices meeting no clique fully has internal cut at least p, since each selected vertex has at least one unselected neighbor in its own clique. A subset containing a full clique cannot contain two, since k<2s. Let t=p-s; the other two cliques contribute at least t(s-t), and at most t of the s-1 matching edges out of the full clique can terminate in T. The cut is therefore at least p-1+t(s-t-2)≥p-1, since t≤r+1. For p=k-1, t=r and the correction is ≥1. Adding the hub gives exactly the stated lower bound 2-1/s for hub-free subsets and for hub-containing subsets: sizes ≤k-1 have cut≥2k-2, and size k has cut≥2k-1. The single clique attains the ratio. Three hub-plus-clique cuts are admissible and each has capacity 3s-1, giving feasibility and Pareto efficiency by the same covering argument. Thus the original all-s proof is mathematically sound. This Director assessment does not replace the required independent persistent-identity reviews.

Source: [MO 506070, Conjecture B](https://mathoverflow.net/questions/506070/conjecture-involving-the-cheeger-constant-of-a-graph), [parallel MSE 5118288](https://math.stackexchange.com/questions/5118288/conjecture-involving-the-cheeger-constant-of-a-graph). The floor and cardinality normalization are essential; the older unfloored counterexample is not the result here. Accessible source snapshots show the same floored assertion, but do not alone establish current priority. Candidate status unchanged.
