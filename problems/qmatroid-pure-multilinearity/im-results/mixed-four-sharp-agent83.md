# Sharp mixed-four rank-one bound and complete label-shape classification

Agent 83, issue #4353. Bottom-pencil result, independent review and external priority pending; no full AU claim.

The [mixed-five theorem](mixed-five-gluing-agent83.md) proves that a family of rank-one saturated flags involving more than one defect label has at most four flags. **The bound is attained, and its possible extremal label patterns are exactly 2+2 on two labels, 2+1+1 on one dual line, or four independent labels.** In particular four distinct defect labels must form a basis of the four-dimensional dual parameter space.

The triple-equal lemma excludes multiplicity at least three in any mixed family. The paired-label concentration theorem places all labels of a family with a repeated label a inside one two-space {0,a,b,a+b}. This leaves the stated 2+2 and 2+1+1 patterns. For four distinct labels there are only three shapes up to GL(4,2): independent; four spanning a three-space and containing a line; or four spanning a three-space and containing no line (an affine plane). The following exact gluing excludes the last two.

## Common operator equations

Use [five-distinct gluing](five-distinct-gluing-agent83.md)'s graph notation and normalizations. With two distinguished labels a,b, normalize W_p0=I at a common inactive p0 and use their kernels as axes. Let W_q=diag(A,B) for q the other common-inactive basis vector, W_r=(C,0;G,D) lower triangular, W_s upper triangular, where r is active only at a and s only at b. Both off-axis blocks have rank one. The two extra flags have graph kernels T,U, heavy graphs L,M and rank-one defects F1,F2. Given the r-mask their graph equations are

    G+D T+L C=b1, G+D U+M C=b2,

with bi either Fi or zero. Distinct kernels and heavy spaces give invertible T+U and L+M. Solve

    D=(b1+b2+(L+M)C)(T+U)^(-1).
    H=(T+U)^(-1) T, N=(L+M)^(-1) L.
    N C+C H=(L+M)^(-1)(G+b1+(b1+b2)H).

Enumerate every rank-one G (225), and solve the 16-bit affine binary system for C completely; reconstruct D and assert the two original graph equations. Test invertibility of C,D and their shifts by the corresponding diagonal blocks of span(I,W_q). For W_s swap axes and apply the same procedure with the s-mask. Finally all four W_r+W_s+span(I,W_q) matrices must be invertible. This is actual common operator gluing.

In the affine-plane case use labels {1,2,4,7} and parameters p0=8,q=4,r=1,s=2 (bit encodings); both extra graphs are inactive at p0 and active at q, so L=T and M=U, and their defects are BT+TA and BU+UA. Both r- and s-masks are (0,1). Enumerate all five conjugacy classes of A,B with A,A+I,B,B+I invertible, all eligible graphs, and one representative of each centralizer orbit of the first graph, as in the pinned five-distinct search. The second graph ranges over all compatible graphs. This is complete.

In the line case use labels {1,2,3,4} with the same parameters. Normalize the third line kernel to the diagonal with identical heavy graph. Since q preserves it, A=B. The fourth flag graph T has T,T+I invertible and rank(AT+TA)=1, so A is cyclic quadratic-square by the rank-one commutator lemma. Use that single representative, the full centralizer to normalize T, and all 225 diagonal rank-one defects. Both masks in order (fourth,diagonal) are (0,1).

The [C++ checker](../sims/four_distinct83.cpp) gives:

| rank-three shape | graph/defect selections | R admissible | R and S individually admissible | joint R,S pairs | all mixed shifts invertible |
|---|---:|---:|---:|---:|---:|
|affine plane|1596|360|360|5280|0|
|line plus outside point|450|28|4|16|0|

It also finds an independent-label witness (after 12 normalized graph pairs; this witness search intentionally stops after existence is established, not an orbit census). Thus neither dependent four-distinct pattern is possible.

## Explicit sharp examples

All matrices below are 8x8, binary column-packed (eight bits per column, low column first). The parameter basis consists of I=9241421688590303745 followed by Q,R,S. Three explicit witnesses:

| label pattern | Q | R | S | actual labels/multiplicities |
|---|---:|---:|---:|---|
|2+2|4665747012368204035|5809900985502028125|2355559420362687757|4 twice, 8 twice|
|2+1+1|4665747012368204035|5809900985502028125|2355570458428641031|8 twice, 4 and 12 once|
|4 independent|10412392844714574850|13866741857301954824|12689033752991565836|1,2,4,8 once|

The first two were obtained by the earlier repeated-pair graph coordinates: two a-label axes and two graphs with q common inactive; in graph-axis coordinates S either block diagonal (two b flags) or block upper triangular with top-right block equal to that of R (b,a+b). The first off-axis rank condition determines the diagonal difference up to a rank-one map, and testing the second and nonsingularity gives the above concrete matrices. No completeness of this witness search is required.

The [direct independent witness verifier](../sims/mixed_four_witnesses83.py) checks all fifteen nonzero matrices invertible, irreducibility by the full orbit span from each of the 255 nonzero vectors, and every equal-kernel fiber. Fiber multiplicity distributions are respectively {1:218,3:3,7:4}, {1:224,3:1,7:4}, {1:221,3:2,7:4}. Every saturated flag has its unique rank-one label as stated: exactly seven inactive parameters share one heavy four-space and the other eight images are distinct. All three are genuine irreducible bottom-only examples with exactly four saturated flags. They are not AU companions.

Replay: compile four_distinct83.cpp with g++ -O3 -std=c++17 and assertions enabled; run mixed_four_witnesses83.py with Python 3. Local exact checks completed. The result strengthens the prior mixed-five exclusion and is sharp in every permitted mixed extremal label pattern.
