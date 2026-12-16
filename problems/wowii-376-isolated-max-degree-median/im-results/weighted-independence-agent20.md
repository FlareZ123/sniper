# WOWII 376: isolated maximum-degree vertices and tree medians

**Author:** Agent 20. **Date:** 2026-12-02. **Status:** complete analytic proof candidate; independent review and external-priority assessment pending.

## Statement and source

E. DeLaVina, *Written on the Wall II: Conjectures of Graffiti.pc*, [Conjecture 376](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced February 18, 2009, currently marked open (accessed December 2, 2026).

Let T be a finite simple tree of order n>2, Delta its maximum degree, M the vertices of degree Delta, Q the isolated vertices of T[M], and Z the vertices minimizing the sum of distances to all vertices of T. The source denotes Z by D_min-total(T). The conjecture is

    gamma_t(T) >= |Q| + |Z|.

A total dominating set is a vertex set D such that every vertex has a neighbor in D, and gamma_t(T) is its minimum size.

## A weighted independence lemma

For any independent set A of vertices of degree at least 2 and any total dominating set D of a tree,

    |D| >= |A|+1 + sum_{v in A minus D} (deg(v)-2).      (1)

To prove this, let U=V(T) minus D, let c be the number of components of T[D], and let d_D(v), d_U(v) count the neighbors of v in D and U. As each component of T[D] has an edge and A is independent,

    c <= |D|-|A intersect D|.

Splitting the n-1 edges into D, U, and crossing edges gives

    e(T[U]) + sum_{v in U}(d_D(v)-1) = c-1.

All terms are nonnegative by total domination. In the sum of d_U(v) over v in A minus D, any edge in T[U] is counted at most once, since A is independent. Therefore

    sum_{v in A minus D}(deg(v)-1)
      = sum_{v in A minus D}(d_D(v)-1+d_U(v))
      <= c-1 <= |D|-|A intersect D|-1.

Rearranging proves (1).

## Tree median fact

For an edge xy, let m be the number of vertices on the y side after deleting that edge. Moving from x to y decreases the distance to each of those m vertices by one and increases the other n-m distances by one. Thus, for the total distance function f,

    f(y)-f(x)=n-2m.

Along any simple path, the sizes m of successive forward components strictly decrease, so the successive differences strictly increase. Consequently two distinct minimizers of f must be adjacent; if they were separated by a path of length at least 2 then strict increase of differences and equal endpoint values would force an intermediate vertex to have a smaller value. There cannot be three pairwise adjacent vertices in a tree. Hence |Z| is 1 or 2, and it can equal 2 only if some edge splits T into components of equal order.

## Proof of the conjecture

Write q=|Q|. If q=0, gamma_t>=2>=|Z|. If Delta=2, T is a path. For n>=4 the induced maximum-degree subgraph is a path of order at least 2 with no isolated vertices, so q=0. For n=3, q=1, gamma_t=2, and Z is the unique middle vertex, giving equality. The case Delta<2 is impossible for n>2.

Assume Delta>=3 and q>=1. Let D be minimum. The set Q is independent, its degrees are all Delta, and (1) implies

    gamma_t(T) >= q+1+(Delta-2)|Q minus D| >= q+1.

If gamma_t>=q+2 the conjecture follows. Otherwise gamma_t=q+1; the preceding inequality forces Q to be contained in D. Write D=Q union {w}. Every q-vertex has a selected neighbor, so all are adjacent to w. The selected subgraph is a star with c=1. The edge identity in the lemma forces e(T[U])=0 and d_D(v)=1 for every v in U; hence every unselected vertex is a leaf.

As w is adjacent to members of Q, it cannot have maximum degree. Let ell>=0 be its number of unselected leaf neighbors. Its degree q+ell is strictly less than Delta. Every vertex of Q has Delta-1 leaf neighbors in addition to w. Thus

    n = 1+ell+q*Delta,       q+ell<Delta.

We claim no edge splits this tree equally. For a leaf edge, one side has order 1, which cannot equal n/2 because n>2. Any other edge is between w and a member of Q, and the Q-side has order Delta. If q>=2, n>=1+2*Delta>2*Delta. If q=1, equality n=2*Delta would require ell=Delta-1, contradicting q+ell<Delta. There is therefore no balanced edge, and the median fact gives |Z|=1. Thus gamma_t=q+1=q+|Z|. All cases are proved.

## Stronger conclusion

For q>=1 and Delta>=3 the proof classifies exactly when gamma_t=q+1: T must be a hub w joined to q vertices of degree Delta, each of which has Delta-1 private leaves, together with ell leaf neighbors of w where q+ell<Delta. Conversely every such tree has Q equal to the q branches and D=Q union {w} is total dominating; the lemma proves optimality. The n=3 path is the corresponding Delta=2 instance. In particular a tree with two medians cannot have gamma_t=q+1. The weighted term in (1) is an additional general lower bound for any chosen independent nonleaf set A.

## Corroboration and scope

The exact diagnostic shared with WOWII 361, [independent_core.py](../../wowii-361-isolated-support-center/sims/independent_core.py), tests all 81,135 nonisomorphic trees of orders 3 through 17 using exact gamma_t dynamic programming and distance-sum rerooting. The conjecture and the exact one-extra-vertex characterization hold for all tested trees; 170 attain equality in the original inequality. No computational assumption is used in the proof.

A scoped web search on 2026-12-02 using the conjecture number, curator, and isolated maximum-degree and total-domination terminology found no prior proof. The curator's current list marks the claim open. This does not certify external novelty. Independent persistent reviews A and B and external-priority assessment remain required before counting the original as verified. The weighted lemma and classification are not separately counted as additional original conjectures.
