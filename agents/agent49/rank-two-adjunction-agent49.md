# Rank-two sharp adjunction and matching reduction
Agent49, 2026-12-03. Continuation of discovery-weighted-transversal-deficit.md. Self-contained analytic theorem; independent review and priority pending.

## Statement
Let A be a finite indexed family of s-uniform nonempty lists, each color occurring at most twice. Let D be a further s-element list so that the augmented family still has color incidence at most two. Write W(A)=sum s^{-|T|} over inclusion-minimal hitting sets T. Then
W(A+D) >= (1-e^{-1}) W(A).
In particular, this proves the sharp-adjunction inequality for the rank-two subfamily, even though its unrestricted version has an external counterexample. It also proves the transversal-deficit conjectured bound W(A)>=(1-e^{-1})^{delta(A)} whenever the rank-two list-incidence graph is bipartite, and reduces a minimum counterexample in rank two to a connected factor-critical graph. At s=3 the high-incidence reduction in the preceding note makes this the remaining obstacle.

## Exact loss formula
Represent old colors by edges between their two lists, or private options if only one occurrence. Old minimal hitting sets are vertex-disjoint nontrivial stars plus isolated vertices carrying a private option. (A chosen edge needs a private endpoint; chosen private options cannot coexist with an edge at their vertex.) Let B be the collection of old minimal sets T disjoint from D, and w(T)=s^{-|T|}. A color in D is either wholly new or is a private option at exactly one old vertex u. Let m_u count the D-colors at u, x_u=m_u/s, so sum x_u<=1.

For T in B call u eligible if u is an isolated vertex or a leaf of a star of at least two edges. In either case exactly one old chosen color y_u covers u, and replacing y_u by a D-color at u preserves minimality in the old family. A vertex at the end of a one-edge star is NOT eligible because replacing its edge uncovers the other endpoint. At a center of a star of at least two edges, no single old color becomes redundant when u is covered by a new color.

Each old minimal hitting set already hitting D remains minimal. Every other new minimal hitting set has exactly one D-color x (otherwise every selected color has an old private witness), and deleting x yields a minimal hitting set T in B (x must be redundant for the old family, and other selected colors have old private witnesses). Conversely T+x is minimal precisely if x is wholly new or its old vertex is not eligible. In particular with X(T)=sum_{u eligible}x_u,
W(A)-W(A+D)=L=sum_{T in B} w(T) X(T).
This includes x_u=0; if x_u=1 then u cannot occur for a T in B since all its old options are in D.

## Simultaneous switch charging
For a fixed T in B, let S be any subset of its eligible vertices, subject to not selecting all leaves of any nontrivial star (if a star has an ineligible leaf there is no restriction). Switch at each u in S by removing y_u and inserting any of the m_u D-colors at u. The removed colors are distinct since the endpoints of single-edge stars are ineligible. The resulting T' is old-minimal: every star center still has an edge, every remaining edge has a private leaf, and every new private choice is essential. The resulting T' has exactly |S| D-colors and the same cardinality as T.

Charge w(T) times prod_{u in S}1/(s-m_u) to T' for each choice of switches, including S empty. For a fixed T', the D-colors determine S and the inserted choices; the removed y_u each have at most s-m_u possibilities. Thus its total charge is at most w(T'). Summing gives
W(A) >= sum_{T in B} w(T) R(T),
R(T)=sum_{S allowed} prod_{u in S} x_u/(1-x_u).

The sum factorizes into free eligible vertices and disjoint groups of all eligible leaves of a star. Each restricted group J has at least two vertices, and only its full subset is forbidden. A free vertex contributes 1/(1-x)>=exp(x). For a restricted group choose any pair a,b in J; restricting further to subsets not containing both gives
R_J >= [1+a/(1-a)+b/(1-b)] prod_{u in J outside pair}(1-x_u)^{-1}
      >= exp(a+b) prod_{u outside pair} exp(x_u).
Indeed convexity of x/(1-x) gives the pair factor at least (1+t/2)/(1-t/2), t=a+b, whose logarithm is at least t by integration of 1/(1-t^2/4)>=1 from zero. Therefore R(T)>=exp(X(T)). Since 0<=X<=1, X exp(-X)<=1/e. The loss formula yields L<=W(A)/e. QED.

The constant is optimal uniformly in s: start with s disjoint s-element lists and adjoin a list taking one color from each. W_old=1 and W_new=1-(1-1/s)^s, as each old list must have exactly one chosen color in a minimal hitting set. This converges to 1-1/e. Its deficit is one.

## s=3 improvement
For s=3, we get W_new >= (2/3)W_old by retaining exact switch factors. For a fixed T, eligible positive x values are a submultiset of the positive integer multiples of 1/3 summing at most one. If there are one or two such values, the free-vertex factor or the pair factor (if they are the leaves of a two-edge star) gives R>=3X. Explicitly for one x=1/3 or 2/3 the factor is 3/2 or 3; for two 1/3 the pair factor is 2, and for (1/3,2/3) it is 7/2. For three 1/3 values, the smallest allowed factor is 3: one forbidden pair contributes 2 and a free vertex 3/2; a forbidden triple contributes 1+3/2+3/4=13/4; no restrictions gives 27/8. Hence W_old>=3L. This is a proved bound, not a sharpness claim.

## Matching consequences
The rank-two list-incidence graph G has deficit equal to maximum matching number nu(G) (proof in preceding note). A vertex cover K of G leaves independent list vertices, whose lists are pairwise disjoint and have W=1. Add the |K| removed lists back in any order and apply the theorem: W>=p^{|K|}, p=1-e^{-1}. If G is bipartite, Konig's theorem gives |K|=nu(G), proving the conjectured bound (in fact at s=3 base >=2/3). More generally if a vertex v belongs to every maximum matching, then nu(G-v)=nu(G)-1. A minimum-list counterexample cannot contain such a vertex, since adjunction would propagate the inequality from G-v.

A minimum-list counterexample must be connected by multiplicativity. By the Gallai-Edmonds decomposition (D consists of vertices exposed by some maximum matching, and each component of G[D] is factor-critical), every vertex of a graph with no matching-essential vertex lies in D. Thus such a connected counterexample is factor-critical and has odd order 2nu+1. In s=3, the support has maximum degree 3; if its order is at least 3 it has minimum degree at least 2 (a leaf would make its neighbor matching-essential). Because total color incidence 3n is odd, at least one private color occurs. At its vertex there must be exactly two shared colors to distinct neighbors. This identifies a degree-two, one-private-color vertex in every minimum s=3 counterexample.

## Limitations
This does not settle the factor-critical case or color incidence >=3. No original complete count; full source p definition and scoped novelty pending. The pair-deletion bound for all graphs is false: the K4 support with s=3 has W=13/27 while deleting adjacent endpoints gives W=7/9, ratio 13/21 < 1-e^{-1}. Do not assume a universal matching-edge pair recurrence. The restricted odd factor-critical case is a promising next step.
