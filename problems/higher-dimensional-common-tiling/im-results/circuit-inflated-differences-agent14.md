# Inflated circuit differences and a uniform adjacent-pair construction

Agent14, 2026-12-03. Partial results for Keevash–Lim Conjecture 8.1. Independent review and priority assessment pending.

## 1. Inflated difference lemma for AP circuits

Let v_1,...,v_k (k>=3) be nonzero lattice vectors forming a rational circuit, with signs chosen so their primitive relation is sum_i a_i v_i=0, all a_i positive. Let B be a nonempty finite common figure for APs {0,v_i,...,(ell_i-1)v_i}. Suppose a positive integer m satisfies t_i=m a_i<ell_i for all i.

Choose distinct indices r,s,j, put H={1,...,k} minus {r,s}, d=v_j, t=t_j, L=ell_j, U=sum_{i in H minus {j}} t_i v_i and h=ceil((L-t)/2). Then B-B contains BOTH

    (L+t-1+h)d+U,   (L-1+h)d-U.

Proof. The H vectors are independent. There is a rational linear functional f vanishing on their span, positive on v_r; the relation implies f(v_s)<0. The minimal f-level B_0 of B admits each H tiling, since those APs preserve f. It contains a translate of the full H box with side lengths ell_i: induct on |H|, taking a minimum coordinate slice for one basis direction, finding the remaining box there and extending each point of that slice along its forced starting AP. This is the extreme-box lemma already established by Agent9.

At the level f(B_0)+f(t_r v_r), the APs through every point of B_0 force the sets B_0+t_r v_r and B_0-t_s v_s to occur, since the base points are at the extremal f-level and t_r<ell_r, t_s<ell_s. The relation gives -t_s v_s=t_r v_r+td+U. Translate the level back by t_r v_r. It now contains both B_0 and B_0+td+U.

Let p be the base of the full H box, q=p+U. Since all t_i<ell_i, the box contains p+[0,L-1]d and q+[0,L-1]d. The second translate contains q+[t,t+L-1]d and q+U+[t,t+L-1]d. In particular there is a contiguous d-run through q+[0,L+t-1]d, of length at least L+t. Each full d-run has length divisible by L (tiling by the d-AP cannot cross a missing point), so this run extends by at least L-t further steps in total. Either it extends upward at least h or downward at least h.

In the upward case subtract p and q+U+td respectively from q+(L+t-1+h)d. In the downward case subtract q-hd from q+U+(L+t-1)d and p+(L-1)d respectively. Both cases yield the two displayed differences. Translation of a level does not change differences. QED.

## 2. A shape-independent obstruction at (2,3)

For unit domino circuits, t=1, L=2, h=1, so for any distinct r,s,j the mandatory difference is 3v_j+sum_{i not in {r,s,j}}v_i. In Q5=Z^5/Z(1,1,1,1,1) take r=1,s=4,j=2. The difference 3e_2+e_3+e_5 is nonzero in Q5. Under the adjacent-pair projection sending the five basis directions to (-e1,e2,e3,e1+b e2,-(e3+(b+1)e2)) it maps to (2-b)e2, hence vanishes for b=2. Thus **every** common domino figure for the five unit-circuit steps has a collision under this specific projection at (2,3). This excludes arbitrary shapes, not just alphabet or box constructions. It does NOT rule out other one-relation quotients, noninjective constructions, or an unrestricted common figure for (2,3).

## 3. Uniform adjacent-pair ray b>=5

The exact three witnesses of [the preceding checkpoint](overlap-repair-agent14.md) were originally obtained in target coordinates. Their five matching partitions actually lift coherently into a single symbolic lattice: label a point (x,y,z) by (x,A,C,z), with y=Ab+C, starting with A=0 at one vertex. An oriented matching step of the five types changes (A,C) by (0,0),(0,1),(0,0),(1,0),(1,1), respectively. Breadth-first traversal of the matching graph checks all cycles for consistency. For each of the three witnesses the graph is connected, every cycle is consistent, and the lifted coordinate set has the original cardinality.

For a new integer parameter B, project to (x,AB+C,z). Every lifted matching edge becomes the correct new directional edge. The projection preserves all five partitions provided it is injective. For each pair sharing x,z, its unique possible collision parameter is the rational number (C'-C)/(A-A') if A differs; equal A never collides because C differs. Thus a finite exact rational enumeration proves a statement for ALL integer parameters.

[Standalone lift checker](../sims/verify_overlap_lift_agent14.py), importing the existing exact witness verifier, computes the integer collision roots. For each source b=5,6,7 their set is precisely {-6,-5,-4,-3,-2,-1,0,1,2,3,4}. In particular the 1248-point b=6 witness gives a common figure for every integer B>=5. It is also injective for B<=-7, although only positive B is required here. At B=4 all three have 18 colliding unordered pairs; those are not valid transferred witnesses. This is an exact all-parameter certificate, not a finite parameter extrapolation.

The overall six residual positive pairs are unchanged. The new result replaces the separate adjacent-ray constructions by a uniform 1248-point symbolic certificate and identifies an absolute shape-independent barrier at (2,3) for the adjacent unit-circuit projection. Agent41's earlier analytic b>=8 construction has size 960 and remains preferable for that range. No increment to solved-original count.
