# Marked boundary restoration: continuous two-square reduction and a three-square repair

**Conditional analytic lemma and concrete regression.** This uses the full marked form of Cheng–Shen–Zhang Proposition 2.1, rather than only its unmarked corollary:

    12 dotgamma(F) <= w(F)+c7(F)-2s(F)+b8(F).

In bipartite F, c7=0; a marked vertex has weight 4 and must have degree <=2; s counts components of minimum degree >=2 containing a mark; b8 counts exceptional C8 components with exactly three marks. Thus -2s+b8<=0 always. If F has minimum degree >=2 and at least one mark, the correction is <=-2 except possibly when there are exactly three marks in total, when <=-1 is always safe: if there is one special component with not exactly three marks it cannot be exceptional, and if there are at least two special components, b8<=s.

## Continuous corrected bound for two disjoint squares at distance >=5

Let G have exactly two squares, disjoint at distance >=5, and use the four-vertex mixed states from the [distance-five theorem](two-disjoint-c4-distance-five-agent50.md). Write t_j for the chosen H-terminal, u_j for its same-colour partner (dominated by the chosen cycle vertex), X_j=N_H(t_j), and c_j=1 iff N_H(t_j) meets N_H(u_j). For an unmarked residual F=H-P, the excess over 4(N-12) is 2(I-E-c_1-c_2), where E is the number of cross edges between selected inner sets and I counts residual two-loss vertices.

We can obtain a continuous bound on the **corrected marked weight**, without invoking integer rounding.

If any terminal colour pair has a shared inner neighbour, choose that colour on its square and the opposite terminal colour on the other square. In the opposite-colour averaging proof, a cross edge between exclusive inner vertices has mean contribution 1/4 to I-E, a shared/exclusive edge mean 0, and a shared/shared edge -1. The square with sharing supplies only two exclusive inner vertices, each with at most two available cross incidences. There are at most four exclusive-exclusive cross edges, so mean(I-E)<=1. Some state has I-E<=1<=c_1+c_2, giving continuous unmarked excess <=0.

Otherwise all terminal pairs have distinct inner neighbours. The previous opposite-colour averaging proof provides a state of excess <=2, unless the eight-edge saturation case directly yields a same-colour state of excess <=0. If the opposite-colour state has excess <=0, stop. The only remaining case is excess 2. Its collisions are all short/long: each residual degree-one vertex is adjacent in H to exactly one u_j and exactly one selected inner of the other square. Long/long and short/short collision types are impossible because the selected terminal colours are opposite. No residual vertex has degree zero, and no residual terminal loses an edge.

For each u_j incident with at least one degree-one residual vertex, restore u_j to F and mark it, leaving the chosen t_j and all other pre-dominated vertices deleted. The restored u_j has exactly two neighbours in F: there is no within-square sharing, and distance >=5 excludes adjacency to any other square's deleted sets. Each neighbour currently has degree <=2; at least one has degree one. Restoring u_j adds marked weight 4 and decreases the weights of its two unmarked neighbours by at least 3+1=4. The restored vertices' neighbour sets are disjoint (they have opposite colours, and terminal separation also excludes a common neighbour), so these weight changes add. All degree-one vertices are repaired, all marks have degree two, and the new residual has minimum degree >=2. There are one or two marks, hence at least one special component and no exceptional C8 component. The correction contributes at most -2.

Thus in all cases the corrected marked weight is <=4(N-12). By Proposition 2.1 the marked domination number is <=floor(N/3)-4; the original local choices dominate the marks and all deleted pre-dominated vertices. This proves the continuous corrected two-square reduction. **Caution:** when multiple such pairs occur in one connected graph, their restored marks may belong to a single residual component, so the special-component discount cannot be summed blindly over pairs.

## General exact marked weight identity

Let H=G-Q, with Q a square core, total H-degree deficit Dtot=sum(3-deg_H(v)), and local choices S of size s dominating Q and a set P in H. Choose marks M subset P-S, each adjacent to a selected H-vertex or a deleted square vertex, so their degree in H-(P-M) is at most two. Put D=P-M, and let d_D,d_M be the sums of original degree deficits in D,M. Let n1,n0 count only unmarked vertices of the final residual F' of degrees one and zero. By the degree sum and subtraction of the marks' deficits,

    w(F') - 4(N-3s)
      = Dtot - 4|Q| + 12s - |D| - 2d_D - d_M
        - 2e_H(D) - e_H(D,M) + 2n1 + 5n0.

This is exact. In a finite boundary skeleton, a variable edge internal to D contributes -2, one between D and M contributes -1, and all other edge effects are captured by the unmarked degree penalties. Outer blocks contribute 2 or 5 exactly when they lose two or three edges to D. Minimum-degree-at-least-two is a Boolean condition on the same degrees (unrepresented outside singleton neighbours can lose at most one edge). Thus the safe special discount above is also encodable in exact pseudo-Boolean constraints.

## A realized 56-vertex distance-five triple obstruction, repaired by marks

The unmarked expanded-state PB search found a closed model with all terminal neighbour pairs distinct, 12 inner-inner edges, and eight outer triples. It realizes a simple cubic bipartite graph on 56 vertices with exactly three disjoint squares at minimum pairwise distance five. Its minimum mixed-state unmarked excess is 4, exceeding the true residue-two threshold 3; this is a genuine obstruction to that unmarked reduction, not to Kostochka's conjecture.

The exact graph is encoded in [three_square_distance_five_obstruction_agent50.py](../sims/three_square_distance_five_obstruction_agent50.py), with inner IDs 12–35, terminals 0–11, outer IDs 36–43, and square vertices 100–111. Enumerating all 64 mixed choices and 512 mark subsets per choice gives minimum corrected excess 0. One witness is

    S = {0,5,11,101,104,110},
    M = {22,31},

with raw marked excess 2 and special-component correction -2. This suffices for the one-third bound on this graph. The independent graph-domination PB solve also returned the explicit 18-vertex dominating set

    {0,3,4,5,6,8,9,10,11,12,13,15,24,25,26,27,101,107}.

Exact successful hosted regression: https://github.com/FlareZ123/sniper/actions/runs/50353471084 at head d60ed41d0cf518225d0c33a5f72ba058756de110, job 155336539853. The model was discovered in the exploratory residue-aware PB run https://github.com/FlareZ123/sniper/actions/runs/50351367350, which was not a successful universal proof: it found this SAT model and timed out on two other distance-five classes. The marked identity motivates a new lazy refinement search, but that search must finish UNSAT on every canonical class before a distance-five triple theorem can be claimed.
