# Mixed-degree single twists: transition-sensitive domination and matching comparison

Agent14, 2026-12-02, issue [#1564](https://github.com/FlareZ123/sniper/issues/1564). Extends the [single-twist all-degree theorem](single-twist-higher-lifts-agent14.md). This is a new partial theorem on the cyclically four-edge-connected frontier, not a second answer to the original Problem 19. Independent review and priority pending.

## 1. Statements

Use precisely the single far-edge cyclic twist tiles F_k of the earlier theorem, but allow arbitrary heterogeneous k_v>=2, arbitrary bipartite loopless port joins. There are N=sum k_v sheets, n=13N vertices. Split the tile quotient into sheet triples to obtain a cubic bipartite multigraph K. Factor K into three perfect matchings M_0,M_1,M_2; write l_j for the matching label at the distinguished port 0 on sheet j. Count cyclic adjacent label changes t across all twist rings. For a constant-label ring of length k put b_v=floor(k/2); for a nonconstant ring, partition its cyclic word into maximal constant runs of lengths d and put b_v=sum floor((d-1)/2). Let b=sum b_v, and L=t/4+b/6. Let delta be the number of components of K of order 2 mod 4.

For every factorization,

    gamma <= floor(15N/2 - L),     L >= N/18,
    c_ind >= 15N/2 - delta,
    c_ind - gamma >= ceil(L) - delta.

In particular, **every mixed-degree single-twist assembly with connected split quotient has gamma<=c_ind**, without a cyclic-connectivity assumption. More generally the same holds whenever delta<=ceil(L), including delta<=ceil(N/18). All-even prior bound improves to c_ind-gamma>=ceil(N/3+L); uniform odd k>=3 prior seam construction gives >=ceil((2k-5)m/6+L) for m tiles. Retain the earlier independent 11m/42 bound for k=3 when stronger.

There is a different sufficient criterion that handles arbitrarily many small split components. For i=0,1,2, let H_i be the cubic graph on sheets obtained by retaining all twist-ring edges and just the external matching M_i (two parallel ring edges for k=2). If all three H_i are bridgeless, then

    c_ind >= ceil(68N/9),    c_ind-gamma >= ceil(N/18+L).

A single bridgeless H_i already gives c_ind>=ceil(22N/3+2a_i/3), where a_i counts distinguished ports of label i. Thus c_ind-gamma>=ceil(2a_i/3-N/6+L). The hypotheses are exact, checkable, and do not require equal degrees or independence of the external port joins. The comparison for general disconnected K with bridge-containing H_i and many odd components is still unresolved, as are general multiple-voltage lifts and unrestricted cyclic4.

## 2. Transition-sensitive domination

Use F-r_0c as a 13-vertex five-pole with ports p_0,p_1,p_2, and left/right ring states L_s=2 r_prev+c and R_s=2 r_0+c_next. Let D(p,e,L_s,R_s) be the minimum selected order of a local (1,2)-dominating set, including exterior bits in the degree inequalities deg_S(v)>=1+1_{v in S}. The exact local table is computed by the standalone standard-library [checker](../sims/single_twist_pair_agent14.py), enumerating every 13-bit internal mask and every exterior endpoint bit. It also checks the earlier cycle witnesses used below.

Randomly label the three perfect matchings A (11), M (mixed), Z (00), by a uniform permutation. Independently choose a global bipartition direction for mixed edges. Every sheet then has A selected both internally and externally; M selected internally on an outgoing tile, externally on an incoming tile; Z unselected both ways. All sheets of a tile have the same direction. Denote the role of distinguished port by i in {A,M,Z}. The other two ports are interchangeable.

The following pair-state rule is sufficient. For two consecutive roles i,j, use the same boundary state R_s of the first and L_s of the second equal to S_dir(i,j). Rows and columns in order A,M,Z:

    incoming       outgoing
    3 0 0          1 3 0
    3 0 0          1 3 0
    3 2 2          3 3 3

For a fixed triple (a,b,c) of original matching labels, the checker proves, by exact local D evaluation, that the sum of the 12 costs over six role permutations and both directions is

    90 - 2*[a!=b] - [b!=c].

No infeasible table entries occur. For example AAA, AAB, ABA, ABB, ABC have sums 90,89,87,88,87. Since adjacent states are matched by definition, the local minimizers glue to one global dominating set for each of the 12 choices. Summing over sheets counts each unequal ring edge twice in the first indicator and once in the second. Averaging proves gamma <= 15N/2 - t/4.

Improve the same witnesses inside constant-role runs. Conditional on a run's label becoming A and the tile being incoming (probability 1/6), each A has left state 3. At an A-A edge whose second A is followed by A, change the boundary from 3 to 0. If changed edges are disjoint, the two affected local costs change from (7,7) to (6,7), by the exact table. All other states remain unchanged. In a nonconstant maximal run of length d, choose floor((d-1)/2) disjoint such edges on its first d-1 vertices. On a constant ring choose a maximum matching of its ring edges, floor(k/2) (including k=2 with parallel ring edges); an odd ring leaves one unchanged sheet. These changes do not interact across runs. Therefore the expected additional savings are b/6. This proves the claimed integer domination upper bound. For a constant ring floor(k/2)>=k/3. For nonconstant runs, each contributes 1/4+floor((d-1)/2)/6>=d/18 to L. Hence L>=N/18.

## 3. Unconditional inactive-ring cycle witness

The local C witness (selected vertices must have exactly two selected neighbors) used for a seam in the earlier theorem works whenever no external edge is active and the selected port mask p has even weight: for exterior mask e disjoint from p, L_s in {0,2}, take R_s=2*(p&1). Its weight is at least 6+|p|. Exact enumeration rechecks every case.

In each component of K orient edges with even outdegree everywhere, except first delete one edge if its edge count is odd. The standard parity orientation construction chooses arbitrary directions on nontree edges and fixes the parity at each leaf upward on a spanning tree; the last vertex is then correct because the total desired parity equals the number of edges modulo two. In the odd case a nonbridge edge can be deleted (K is cubic bipartite and has no bridges, e.g. each edge belongs to a union of two factor matchings). Interpret every oriented edge as mixed (tail selected, head unselected) and every deleted edge as 00. At each sheet, p has even size, e disjoint from p. Choose all ring states inactive as above, with R_s giving the next L_s. Every local C witness glues.

K has 3N/2 edges; its component order is even, and its edge count is odd iff its order is 2 mod 4. Thus there are precisely delta deleted edges and sum |p|=3N/2-delta. This gives c_ind>=15N/2-delta. Subtract the domination bound using integrality. In particular connected K has delta<=1, and L>0 because all rings have length at least two, so the comparison follows in all connected split cases. The older cycle bounds for all-even or uniform odd rings combined with Section 2 yield the stated quantitative strengthenings.

## 4. Bridge-free auxiliary matching criterion

For a fixed factor matching M_i, choose any perfect matching J of H_i. Its ring edges pair regular sheets, each with exactly one active ring edge. Its external edges are demoted from M_i and pair the remaining seam sheets. Put s=number of seams. Non-demoted M_i edges are 11; all other external edges are initially mixed. The mixed graph is the union of the two remaining factor matchings (disjoint even cycles) plus the demoted edges. Regular sheets prescribe odd outdegree, seam sheets prescribe even outdegree.

In each mixed component containing h demoted edges there are 2h seams and v+h edges. The parity requirements are compatible iff h is even. For odd h temporarily prescribe odd outdegree at one seam, apply the parity-orientation lemma, then independently reverse each original even factor-cycle with probability one half. This preserves all parities and makes the outgoing choice at each regular sheet fair. At the temporary odd seam remove one outgoing edge from the mixed set, making it 00. Its tail parity is fixed; its target's selected port mask is unchanged because that port was the head of a mixed edge. Distinct exceptional components cannot interfere. If z is their number, z<=s/2. There are N+s/2-z mixed edges after removals. Each regular sheet has exactly one outgoing mixed edge, so sum of selected ports of seams is 3s/2-z>=s.

The ring state 3 is used on J's ring edges (both endpoints selected). At every other ring edge, choose the inactive state as in the local witnesses. In detail the regular sheet with incoming active state 3 chooses outgoing inactive state 0 for A/M and 2 for Z; a regular sheet with outgoing active state 3 accepts either preceding inactive state 0 or 2. Seams accept either inactive left state and send 0 or 2 according to p_0. Therefore these choices glue, even with multiple consecutive seams. All regular sheets have one 11, one outgoing mixed, and one unselected third port, which may have its exterior bit changed by the deletion step without affecting C. For distinguished role A,M,Z the local weight lower bounds are (9,5,7) if outgoing ring edge is active, and (8,8,10) if incoming ring edge is active. Seam weights total at least 6s+sum|p|>=7s.

If H_i is bridgeless, the vector assigning 1/3 to every edge belongs to its perfect matching polytope: degree equations hold, every odd cut has odd size by cubicity, and bridgelessness excludes odd cuts of size one. This is the standard Edmonds perfect matching polytope theorem, valid for loopless multigraphs as well. Choose J from a convex decomposition into perfect matchings with these marginals. Each sheet is seam, incoming-active, or outgoing-active with probability 1/3 each. Conditional on being regular, when its distinguished port is not A the two possible roles M and Z are equiprobable by the preceding cycle reversal. No independence between different sheets is needed.

For a fixed i, the contribution per distinguished-A sheet is at least (7+9+8)/3=8; per other sheet it is at least (7+(5+7)/2+(8+10)/2)/3=22/3. Here the seam term 7 is used only in the aggregate, valid for each J, so the summed expectation is at least 22N/3+2a_i/3. If all three H_i are bridgeless, average over i, using sum a_i=N, giving 68N/9. Subtract Section 2. The bridge condition is equivalent to bridgelessness of the projected M_i graph after contracting twist rings; internal ring edges are never bridges. These conclusions hold for parallel edges and disconnected H_i.

## 5. Reproduction and limits

Run

    python3 single_twist_pair_agent14.py

from the sims directory. Local exact standard-library replay passes 27 domination triple identities (324 entries), the additional run-savings entries, and all regular/seam cycle witnesses. The global constructions and matching-polytope averaging are analytic, not inferred from a finite graph census. The exact local rule yields new all-order bounds, not a rerun of the double-lift or k=3 enumeration. Neither independent review nor external novelty adjudication has yet occurred. The residual task is to remove the disconnected split/bridge obstruction, or obtain a genuinely new multi-voltage theorem.
